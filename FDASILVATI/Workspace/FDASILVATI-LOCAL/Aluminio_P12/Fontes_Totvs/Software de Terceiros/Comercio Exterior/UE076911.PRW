# Include "Average.ch"
# Include "Fileio.ch"

/*
Funcao      : UE076911()
Parametros  : Nenhum
Retorno     : NIL
Objetivos   : Alterar o inicializador padrão dos campos EEC_USUDIG e EEC_EMAIL da tabela EEC
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 21/01/2009
Revisao     :
Obs.        :
*/
User Function UE076911()
Local lExecuta
Local oFont, oMemo, oDlg, oProcess
Private oMainWnd, cFileLog
Private lMsFinalAuto := .F.  //usada pela função RpcSetEnv
Private __cInterNet := Nil //uso interno

Begin Sequence
   lExecuta := MsgYesNo("Deseja efetuar a atualização do dicionário de dados? Esta rotina deve ser utilizada " +;
                        "em modo exclusivo." + ENTER +;
                        "Faça um backup do dicionário de dados antes de executar esta rotina.", "Atenção")
   If lExecuta
      Define Window oMainWnd From 0,0 To 01,30 Title "Atualização do dicionário de dados"
      
      Activate Window oMainWnd;
          On Init (Processa({|oProcess| UpdEmpresas(@oProcess)}, "Aguarde...", "Executando a atualização", .F.),;
                   Final("Atualização executada."), oMainWnd:End())
   Else
      Final("A atualização não foi executada.")
   EndIf
End Sequence

Return Nil

/*
Funcao      : UpdEmpresas(oProcess)
Parametros  : oProcess
Retorno     : Nenhum
Objetivos   : Aplicar a atualização em todas as empresas
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 21/01/2009
*/

Static Function UpdEmpresas(oProcess)
Local cLog := ""
Local cMask:= "Arquivos Texto (*.TXT) |*.txt|" //usada pela função MemoWrite
Local nEmpresa
Private aSM0 := {}

Begin Sequence
   
   //armazenando o conteúdo da tabela SM0 (empresas) no array
   If OpenSm0Ex()
	  SM0->(DBGoTop())
	  While SM0->(!Eof())
  	     If aScan(aSM0, {|x| x[2] == SM0->M0_CODIGO }) == 0
			aAdd(aSM0, SM0->({RecNo(), M0_CODIGO}))
		 EndIf
		 SM0->(DBSkip())
	  EndDo
	  
	  ProcRegua(Len(aSM0) + 1)
   
      For nEmpresa := 1 To Len(aSM0)
         IncProc("Atualizando a empresa " + aSM0[nEmpresa,2])
         SM0->(DBGoTo(aSM0[nEmpresa,1]))
         RpcSetType(2)
         RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)//Simula abertura do ambiente na empresa/ filial informada
         cLog += "Atualizações para a Empresa " + aSM0[nEmpresa,2] + ENTER
         //chamando a função AtuSX3
         If Len(cLog) == Len(cLog += AtuSX3())
            cLog += "Não há atualização para a Empresa" + aSM0[nEmpresa,2] + ENTER
         EndIf

         cLog += ENTER

         RpcClearEnv()
         If !OpenSm0Ex()
            Break
         EndIf
      Next

      cLog := "Log da atualização " + ENTER + cLog
      cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG",cLog)
   
      Define FONT oFont NAME "Mono AS" Size 5,12   //6,15
      Define MsDialog oDlg Title "Atualização concluída." From 3,0 to 340,417 Pixel
      
      @ 5,5 Get oMemo  Var cLog MEMO Size 200,145 Of oDlg Pixel
      oMemo:bRClicked := {||AllwaysTrue()}
      oMemo:oFont:=oFont
   
      Define SButton  From 153,175 Type 1 Action oDlg:End() Enable Of oDlg Pixel //Apaga
      Define SButton  From 153,145 Type 13 Action (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cLog))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
   
      Activate MsDialog oDlg Center	
   EndIf

End Sequence

Return

/*
Funcao      : OpenSM0Ex
Parametros  : 
Retorno     : lOpen
Objetivos   : Abertura da tabela SM0 (SigaMat)
Autor       : 
Data/Hora   : 
*/

Static Function OpenSM0Ex()
Local lOpen := .F.
Local nLoop := 0 
   
   If !(lOpen := Select("SM0") > 0)
      For nLoop := 1 To 20
          DbUseArea(.T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
	     If Select("SM0") > 0
            lOpen := .T.
            DBSetIndex("SIGAMAT.IND")
		    DBSelectArea("SM0")
		    Exit
         EndIf
         Sleep(500)
      Next nLoop
      If !lOpen
         Aviso("Atenção", "Não foi possível a abertura da tabela de empresas de forma exclusiva.", {"Sair"}, 2)
         Final("A atualização não foi executada.")
      EndIf
   EndIf

Return lOpen

/*
Funcao      : AtuSX3()
Parametros  : 
Retorno     : cTexto: Log com as atualizações realizadas
Objetivos   : Alterar o inicializador padrão dos campos EEC_USUDIG e EEC_EMAIL da tabela EEC
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 21/01/2009
Revisao     :
Obs.        :
*/

Static Function AtuSX3()
Local cTexto:= ""
Local aCampos:= {"EEC_USUDIG", "EEC_EMAIL"} // campos que a função alterará o inicializador padrão
Local nCont
//Conteúdo recebido pelo campo X3_RELACAO
Local cRelacao:= 'If(!Empty(M->EEC_CODUSU),Eval({|X| PSWOrder(1),If(PSWSeek(M->EEC_CODUSU,.T.),PSWRet()[1][X],"")}, 4),"")'

SX3->(DBSetOrder(2))

For nCont:= 1 to Len(aCampos)
   If SX3->(DBSeek(IncSpace(aCampos[nCont], 10, .F.)))
      SX3->(RecLock("SX3", .F.))
      SX3->X3_RELACAO:= cRelacao
      SX3->(MsUnlock())
      cTexto+= "O registro " + aCampos[nCont] + " foi atualizado com sucesso." + ENTER
   Else 
      cTexto+= "Erro na atualização do registro " + aCampos[nCont] + "." + ENTER
   EndIf
Next

Return cTexto