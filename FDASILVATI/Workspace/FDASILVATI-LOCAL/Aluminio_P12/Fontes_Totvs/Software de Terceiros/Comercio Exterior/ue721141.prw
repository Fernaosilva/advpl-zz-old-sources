# Include "Average.ch"
# Include "Fileio.ch"
/*
Funcao      : UE721141
Parametros  : Nenhum
Retorno     : NIL
Objetivos   : Atualização de validação do  campo EEC_EMBARC e retirada do segundo 
            : retorno do consulta, conforme update gerado para a versão P10 UE714838.
Autor       : HFD
Data/Hora   : 22.jun.2009
Revisao     :
Obs.        :
*/
User Function UE721141()
Local lExecuta
Local oFont, oMemo, oDlg, oProcess
Private oMainWnd, cFileLog
Private lMsFinalAuto := .F.  //usada pela fun?ção RpcSetEnv
Private __cInterNet := Nil   //uso interno

Begin Sequence
   lExecuta := MsgYesNo("Deseja efetuar a atualização do dicionário de dados? Esta rotina deve ser utilizada em modo exclusivo." +;
                        ENTER + "Faça um backup do dicionário de dados antes de executar esta rotina, para eventuais falhas de " +;
                        "atualização.", "Atenção")
   If lExecuta
      Define Window oMainWnd From 0,0 To 01,30 Title "Atualização do dicionário de dados"
         oProcess := MsNewProcess():New({|| UpdEmpresas(oProcess) }, "Aguarde...", "Executando atualização", .F.)
      Activate Window oMainWnd ;
          On Init (oProcess:Activate(), Final("Atualização executada."), oMainWnd:End())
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
Autor       : 
Data/Hora   : 
*/
Static Function UpdEmpresas(oProcess)
Local cLog := ""
Local cMask:= "Arquivos Texto (*.TXT) |*.txt|" //usada pela função MemoWrite
Local nEmpresa
Private aSM0 := {}

Begin Sequence
   
   //armazenando o conteúdo da tabela SM0 (empresas) no array
   If OpenSm0Ex()
	  SM0->(DbGoTop())
	  While SM0->(!Eof())
  	     If aScan(aSM0, {|x| x[2] == SM0->M0_CODIGO }) == 0
			aAdd(aSM0, SM0->({Recno(), M0_CODIGO}))
		 EndIf
		 SM0->(DbSkip())
	  EndDo
	  
	  oProcess:SetRegua1(Len(aSM0) + 1)
   
      For nEmpresa := 1 To Len(aSM0)
         oProcess:IncRegua1("Atualizando a empresa " + aSM0[nEmpresa,2])
         SM0->(DbGoTo(aSM0[nEmpresa,1]))
         RpcSetType(2)
         RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)//Simula abertura do ambiente na empresa/filial informada
         cLog += "Atualizações para a Empresa " + aSM0[nEmpresa,2] + ENTER
         nModulo := 29//SIGAEEC
         
         //chamando a função AtuSX3
         If Len(cLog) == Len(cLog += AtuSX3(oProcess))
            cLog += "Não há atualização para a Empresa" + aSM0[nEmpresa,2] + ENTER
         EndIf    
         
         //chamando a função AtuSXB
         If Len(cLog) == Len(cLog += AtuSXB(oProcess))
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
            DbSetIndex("SIGAMAT.IND")
		    DbSelectArea("SM0")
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
Objetivos   : Retirar a Validação de usuário para a tabela de customização (EZ0)
Autor       : HFD
Data/Hora   : 22.jun.2009
Revisao     :
Obs.        : 
*/
Static Function AtuSX3(oProcess)
   Local cTexto:= ""
   Local aCampos:= {"EXA_CODARM"} // campos que a função alterará a propriedade
   Local nCont
   
   oProcess:SetRegua2(Len(aCampos))

   SX3->(DbSetOrder(2))

   For nCont:= 1 to Len(aCampos)
      oProcess:IncRegua2("Atualizando os campos do dicionário de dados.")
      If SX3->(DbSeek(IncSpace (aCampos[nCont], 10, .F.)))
         RecLock("SX3", .F.)   
      
         // Alterar a validação executada.
         SX3->X3_VLDUSER := ''
         SX3->X3_F3 := ''
         SX3->(msUnLock())
         cTexto+= "Atualizado o registro " + aCampos[nCont] + "." + ENTER
      Else 
         cTexto+= "Erro na atualização do registro " + aCampos[nCont] + "." + ENTER
      EndIf
   Next
Return cTexto                 
   

/*
Funcao      : AtuSXB()
Parametros  : 
Retorno     : cTexto: Log com as atualizações realizadas
Objetivos   : Atualizar o dicionário de consultas retirando Tabelas de customização (EZ0 e EZ2)
Autor       : HFD
Data/Hora   : 22.jun.2009 
Revisao     : 
Obs.        : 
*/
Static Function AtuSXB(oProcess)
   Local cTexto:= ""
   Local aCampos:= {"EZ0", "EZ2"}
   Local nCont
   
   oProcess:SetRegua2(Len(aCampos))

   SXB->(DbSetOrder(1))

   For nCont:= 1 to Len(aCampos)
      oProcess:IncRegua2("Atualizando os campos do dicionário de dados (SXB).")
      If SXB->(DbSeek(AvKey(aCampos[nCont], "XB_ALIAS")))
         While SXB->(DbSeek(AvKey(aCampos[nCont], "XB_ALIAS")))
            RecLock("SXB", .F.)
            SXB->(dbDelete())
            SXB->(msUnLock())
            SXB->(dbSkip())
         EndDo
         cTexto+= "Atualizado o registro " + aCampos[nCont] + "." + ENTER
      Else
         cTexto+= "Registro " + aCampos[nCont] + " não encontrado." + ENTER
         exit
      EndIf
   Next
Return cTexto                 