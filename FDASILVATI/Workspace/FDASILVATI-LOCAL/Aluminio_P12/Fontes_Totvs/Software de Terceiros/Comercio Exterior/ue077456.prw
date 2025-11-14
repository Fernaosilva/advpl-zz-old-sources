#Include "Average.ch"
#Include "Fileio.ch"

/*
Funcao      : UE077456()
Parametros  : Nenhum
Retorno     : NIL
Objetivos   : Atualização dos gatilhos EE8_UNPES e EE9_UNPES, sequência 001.
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 22/04/09
Revisao     :
Obs.        :
*/
User Function UE077456()
Local lExecuta
Local oFont, oMemo, oDlg, oProcess
Private oMainWnd, cFileLog
Private lMsFinalAuto := .F. //usada pela função RpcSetEnv
Private __cInterNet := Nil //uso interno
Begin Sequence

   lExecuta := MsgYesNo("Deseja efetuar a atualização da base de dados? Esta rotina deve ser utilizada em modo exclusivo." +;
                        ENTER + "Faça um backup da base de dados antes da atualização para eventuais falhas de " +;
                        "atualização.", "Atenção")
   If lExecuta
      Define Window oMainWnd From 0,0 To 01,30 Title "Atualização de base de dados"
         oProcess := MsNewProcess():New({|| UpdGatil(oProcess)}, "Aguarde...", "Executando atualização", .F.)
      Activate Window oMainWnd ;
          On Init (oProcess:Activate(), Final("Atualização executada."), oMainWnd:End())
   Else
      Final("A atualização não foi executada.")
   EndIf

End Sequence

Return Nil

/*
Funcao      : UpdGatil(oProcess)
Parametros  : oProcess
Retorno     : Nenhum
Objetivos   : Atualização dos gatilhos para cálculo do peso dos processos de pedido e embarque.
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 22/04/09
*/

Static Function UpdGatil(oProcess)
Local cLog   := "", cEmpresa := ""
Local cMask  := "Arquivos Texto (*.TXT) |*.txt|" //usada pela função MemoWrite
Local nCont
Private aSM0 := {}

Begin Sequence
   
   //armazenando o conteúdo da tabela SM0 no array (empresas)
   If OpenSm0Ex()
	  SM0->(DBGoTop())
	  While SM0->(!Eof())
  	     If aScan(aSM0, {|x| x[2] == SM0->M0_CODIGO}) == 0
			aAdd(aSM0, SM0->({RecNo(), M0_CODIGO}))
		 EndIf
		 SM0->(DBSkip())
	  EndDo
	  
	  oProcess:SetRegua1(Len(aSM0))
      For nCont:= 1 To Len(aSM0)
         oProcess:IncRegua1("Atualizando a empresa " + aSM0[nCont,2]) //Empresa[2]
         SM0->(DBGoTo(aSM0[nCont,1]))
         RpcSetType(2)
         RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)//Simula abertura do ambiente na empresa/ filial informada
         nModulo := 29//SIGAEEC
         
         //chamando a função
         cLog += "Update para a Empresa " + aSM0[nCont,2] + "." + ENTER //Empresa[2]
         If cEmpresa <> aSM0[nCont,2]
            cLog += AtuSx7(oProcess)
         EndIf
         cEmpresa := aSM0[nCont,2]
         cLog += ENTER
         
         RpcClearEnv()
         If !OpenSm0Ex()
            Break
         EndIf
      Next

      cLog := "Log da atualizacao " + ENTER + cLog
      cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG",cLog)
   
      Define FONT oFont NAME "Mono AS" Size 5,12
      Define MsDialog oDlg Title "Atualização concluída." From 3,0 to 340,417 Pixel
      
      @ 5,5 Get oMemo  Var cLog MEMO When .F. Size 200,145 Of oDlg Pixel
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
Data/Hora   : 09/10/2008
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
Funcao      : AtuSX7(oProcess)
Parametros  : oProcess
Retorno     : cTexto
Objetivos   : Atualização de gatilhos
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 
Revisao     :
Obs.        :
*/

Static Function AtuSX7(oProcess)
Local cTexto := ""
Local aSX7   := {}
Local nCont  := 0
                    
//         "X7_CAMPO"  , "X7_SEQUENC", "X7_REGRA"                                                  
AAdd(aSX7,{"EE8_UNPES" ,"001"        , "IF(ALLWAYSTRUE(EECVLEE8('EE8_PSLQUN')),M->EE8_UNPES,NIL)"})
AAdd(aSX7,{"EE9_UNPES" ,"001"        , "IF(ALLWAYSTRUE(EECVLEE9('EE9_PSLQUN')),M->EE9_UNPES,NIL)"})

oProcess:SetRegua2(Len(aSX7))
For nCont:= 1 To Len(aSX7)
   oProcess:IncRegua2("Atualizando os gatilhos")
   If SX7->(DBSeek(AvKey(aSX7[nCont][1],"X7_CAMPO")+AvKey(aSX7[nCont][2],"X7_SEQUENC")))
      SX7->(RecLock("SX7", .F.))
      SX7->X7_REGRA:= aSX7[nCont][3]
      SX7->(MsUnlock())
      cTexto += "O gatilho " + aSX7[nCont][1] + " sequência " + aSX7[nCont][2] + " foi atualizado com sucesso." + chr(10)+ chr(13)
   Else
      cTexto += "O gatilho " + aSX7[nCont][1] + " sequência " + aSX7[nCont][2] + " não foi encontrado no dicionário de dados." + chr(10)+ chr(13)
   EndIf
Next

Return cTexto