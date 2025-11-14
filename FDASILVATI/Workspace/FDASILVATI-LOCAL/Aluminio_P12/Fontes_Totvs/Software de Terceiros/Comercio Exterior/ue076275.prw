# Include "Average.ch"
# Include "Fileio.ch"

/*
Funcao      : UE076275()
Parametros  : Nenhum
Retorno     : NIL
Objetivos   : Criação do parâmetro MV_AVG0171, para habilitar a funcionalidade que permite, no agrupamento
              de itens por N.C.M., informar as descrições de todos os itens.
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 18/09/2008
Revisao     :
Obs.        :
*/
User Function UE076275()
Local lExecuta
Local oFont, oMemo, oDlg, oProcess
Private oMainWnd, cFileLog
Private lMsFinalAuto := .F.  //usada pela função RpcSetEnv
Private __cInterNet := Nil //uso interno
Begin Sequence

   lExecuta := MsgYesNo("Deseja efetuar a atualização da base de dados? Esta rotina deve ser utilizada em modo exclusivo." +;
                        ENTER + "Faça um backup da base de dados antes da atualização para eventuais falhas de " +;
                        "atualização.", "Atenção")
   If lExecuta
      Define Window oMainWnd From 0,0 To 01,30 Title "Atualização de base de dados"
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
Objetivos   : 
Autor       : 
Data/Hora   : 09/10/2008
*/

Static Function UpdEmpresas(oProcess)
Local cLog := "", cEmpresa := ""
Local cMask:= "Arquivos Texto (*.TXT) |*.txt|" //usada pela função MemoWrite
Local nCont:= 0
Private aSM0 := {}

Begin Sequence
   
   //armazenando o conteúdo da tabela SM0 (filiais) no array
   If OpenSm0Ex()
	  SM0->(DBGoTop())
	  While SM0->(!Eof())
  	     If aScan(aSM0, {|x| x[2] == SM0->M0_CODIGO}) == 0
			aAdd(aSM0, SM0->({Recno(), M0_CODIGO}))
		 EndIf
		 SM0->(DBSkip())
	  EndDo
	  
	  oProcess:SetRegua1(Len(aSM0) + 1)
	  oProcess:IncRegua1("Atualizando as filiais do sistema.")
   
      For nCont := 1 To Len(aSM0)
         oProcess:IncRegua1("Atualizando a empresa " + aSM0[nCont][2]) //Empresa[2]
         SM0->(DbGoTo(aSM0[nCont,1]))
         RpcSetType(2)
         RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)//Simula abertura do ambiente na empresa/filial informada
         nModulo := 29 //SIGAEEC
         
         //chamando a função
         cLog += "Update para a Empresa " + aSM0[nCont][2] + ENTER //Empresa[2]
         cLog += AtuSX6(oProcess)
         cLog += ENTER

         RpcClearEnv()
         If !OpenSm0Ex()
            Break
         EndIf
      Next

      cLog := "Log da atualização: " + ENTER + cLog
      cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG",cLog)
   
      Define FONT oFont NAME "Mono AS" Size 5,12   //6,15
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
Funcao      : AtuSX6 (oProcess)
Parametros  : oProcess
Retorno     : cTexto
Objetivos   : Função de processamento da gravação do SX6 - Parâmetros
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 21/05/2009
Revisao     :
Obs.        :
*/

Static Function AtuSX6(oProcess)
Local cTexto := "" 
Local lInclui, nInc, nCont, aSX6:= {}
Local cRegua2a:= "Criando o parâmetro ",;
      cRegua2b:= "Atualizando o parâmetro "
Local bRegua:= {|| IIf (lInclui, cRegua2a, cRegua2b)}

//         "X6_FILIAL" ,"X6_VAR"     ,"X6_TIPO" , "X6_DESCRIC"                                        , "X6_DSCSPA"                                         , "X6_DSCENG"                                         , "X6_DESC1"                                          , "X6_DSCSPA1"                                       , "X6_DSCENG1"                                        , "X6_DESC2"                                          , "X6_DSCSPA2"                                        , "X6_DSCENG2"                                        , "X6_CONTEUD" ,"X6_CONTSPA" ,"X6_CONTENG" ,"X6_PROPRI" , "X6_PYME"
Aadd(aSX6,{ "  "       ,"MV_AVG0171" , "L"      , "Define se a integração de R. E. irá agrupar os    ", "Define se a integração de R. E. irá agrupar os    ", "Define se a integração de R. E. irá agrupar os    ", "itens por NCM + Descrição.                        ", "itens por NCM + Descrição.                       ", "itens por NCM + Descrição.                        ", "T=Agrupa; F=Não Agrupa (Somente N.C.M.)           ", "T=Agrupa; F=Não Agrupa (Somente N.C.M.)           ", "T=Agrupa; F=Não Agrupa (Somente N.C.M.)           ", ".F."        , ".F."       , ".F."       , "S"        , "N"       })

oProcess:SetRegua2(Len(aSX6)+1)
oProcess:IncRegua2("Atualizando os parâmetros")

For nInc:= 1 To Len(aSX6)
   lInclui:= !SX6->(DBSeek(xFilial() + AvKey(aSX6[nInc][2], "X6_VAR")))
   oProcess:IncRegua2(Eval(bRegua) + AllTrim(aSX6[nInc][2]))
   RecLock("SX6", lInclui)
   For nCont:= 1 To SX6->(FCount())
      If nCont > Len(aSX6[nInc])
         Exit
      EndIf
      FieldPut(nCont, aSX6[nInc][nCont])
   Next 
   MsUnlock()

   If lInclui
      cTexto += "Parâmetro incluido com sucesso: " + aSX6[nInc][2]+ chr(13)+ chr(10)
   Else
      cTexto += "Parâmetro atualizado com sucesso: " + aSX6[nInc][2]+ chr(13)+ chr(10)
   EndIf
Next

Return cTexto