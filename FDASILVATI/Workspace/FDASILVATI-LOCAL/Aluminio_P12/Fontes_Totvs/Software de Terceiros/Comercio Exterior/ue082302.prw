#Include "Average.ch"
#Include "Fileio.ch"

/*
Funcao      : UE082302()
Parametros  : Nenhum
Retorno     : NIL
Objetivos   : Atualização da tabela EEA com o registro dos documentos Factura Comercial modelo 2 e Lista de Empaque modelo 2
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 16/07/2010
Revisao     :
Obs.        :
*/
User Function UE082302()
Local lExecuta
Local oFont, oMemo, oDlg, oProcess
Private oMainWnd, cFileLog
Private lMsFinalAuto := .F. //usada pela função RpcSetEnv
Private __cInterNet  := Nil //uso interno
Begin Sequence

   lExecuta := MsgYesNo("Deseja efetuar a atualização da base de dados? Esta rotina deve ser utilizada em modo exclusivo." +;
                        ENTER + "Faça um backup da base de dados antes da atualização para eventuais falhas de " +;
                        "atualização.", "Atenção")
   If lExecuta
      Define Window oMainWnd From 0,0 To 01,30 Title "Atualização de base de dados"
         oProcess := MsNewProcess():New({|| UpdFiliais(oProcess) }, "Aguarde...", "Executando atualização", .F.)

      Activate Window oMainWnd On Init (oProcess:Activate(), Final("Atualização executada."), oMainWnd:End())
   Else
      Final("A atualização não foi executada.")
   EndIf

End Sequence

Return Nil

/*
Funcao      : UpdFiliais(oProcess)
Parametros  : oProcess
Retorno     : Nenhum
Objetivos   : 
Autor       : 
Data/Hora   : 
*/

Static Function UpdFiliais(oProcess)
Local cLog:= ""
Local cMask:= "Arquivos Texto (*.TXT) |*.txt|" //usada pela função MemoWrite
Local nFilial
Private aSM0:= {}

Begin Sequence
   
   //armazenando o conteúdo da tabela SM0 (filiais) no array
   If OpenSm0Ex()
	  SM0->(DBGoTop())
	  While SM0->(!Eof())
	     If SM0->(!Deleted()) //DFS - 14/03/11 - Inclusão de tratamento para não dar error.log caso o sigamat não encontre a empresa 01.
  	        If AScan(aSM0, {|x| x[2] + x[3] == SM0->M0_CODIGO + SM0->M0_CODFIL}) == 0
	           AAdd(aSM0, SM0->({RecNo(), M0_CODIGO, M0_CODFIL}))
		    EndIf
		 EndIf
		 SM0->(DBSkip())
	  EndDo
	  
	  oProcess:SetRegua1(Len(aSM0) + 1)
	  oProcess:IncRegua1("Atualizando as filiais do sistema.")
	  
      oProcess:SetRegua2(Len(aSM0) + 1)
      oProcess:IncRegua2("Atualizando a tabela EEA")      
            
      For nFilial:= 1 To Len(aSM0)

         oProcess:IncRegua1("Atualizando a empresa " + aSM0[nFilial][2])
         oProcess:IncRegua2("Atualizando a tabela EEA na filial " + aSM0[nFilial][3])

         SM0->(DBGoTo(aSM0[nFilial][1]))

         RpcSetType(2)
         RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL) //Simula abertura do ambiente na empresa/ filial informada
         nModulo:= 29 //SIGAEEC
         
         //chamando a função
         cLog += "Update para a Empresa " + aSM0[nFilial][2] + " Filial " + aSM0[nFilial][3] + ENTER
         cLog += AtuEEA(nFilial, oProcess)

         cLog += ENTER

         RpcClearEnv()
         
         If !OpenSm0Ex()
            Break
         EndIf
      Next

      cLog := "Log da atualização: " + ENTER + cLog
      cFileLog := MemoWrite(Criatrab(, .F.) + ".log", cLog)
   
      Define FONT oFont NAME "Mono AS" Size 5, 12
      Define MsDialog oDlg Title "Atualização concluída." From 3,0 to 340,417 Pixel
      
         @ 5,5 Get oMemo  Var cLog MEMO When .T. Size 200,145 Of oDlg Pixel
         oMemo:bRClicked:= {||AllwaysTrue()}
         oMemo:oFont:= oFont
   
         Define SButton From 153,175 Type 1 Action oDlg:End() Enable Of oDlg Pixel
         Define SButton From 153,145 Type 13 Action (cFile:=cGetFile(cMask, ""), If(cFile = "", .T., MemoWrite(cFile, cLog))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
   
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
Funcao      : AtuEEA()
Parametros  : nFilial
Retorno     : cLog: Log com as atualizações realizadas
Objetivos   : Atualização da tabela EEA com o registro dos documentos Factura Comercial modelo 2 e Lista de Empaque modelo 2
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 16/07/2010
Revisao     :
Obs.        :
*/

Static Function AtuEEA(nFilial)
Local aDocs := {}
Local cLog  := ""
Local nCont

Begin Sequence

              //EEA_COD, EEA_FASE, EEA_TIPDOC   , EEA_TITULO                    , EEA_CLADOC      , EEA_IDIOMA       , EEA_ARQUIV  , EEA_RDMAKE                     , EEA_CNTLIM, EEA_ATIVO
   AAdd(aDocs, {"A-146", "3"     , "2-Documento", "LISTA DE EMPAQUE (MODELO 2)" , "3-Packing List", "ESP.  -ESPANHOL", "PEM54E.RPT", 'EXECBLOCK("EECPEM54",.F.,.F.)', "2"       , "1"})
   AAdd(aDocs, {"A-147", "3"     , "2-Documento", "FACTURA COMERCIAL (MODELO 2)", "2-Fatura"      , "ESP.  -ESPANHOL", "PEM50E.RPT", 'EXECBLOCK("EECPEM50",.F.,.F.)', "2"       , "1"})

   EEA->(DBSetOrder(1)) //EEA_FILIAL + EEA_COD + EEA_TIPDOC + EEA_IDIOMA

   For nCont:= 1 To Len(aDocs)
   
      If EEA->(DBSeek(xFilial() + AVKey(aDocs[nCont][1], "EEA_COD") + AVKey(aDocs[nCont][3], "EEA_TIPDOC")))
      
         cLog += "O documento " + aDocs[nCont][1] + " já existe para a empresa " + aSM0[nFilial][2] + " Filial " + aSM0[nFilial][3] + ENTER
      Else
         EEA->(RecLock("EEA", .T.))
         EEA->EEA_COD   := aDocs[nCont][1]
         EEA->EEA_FASE  := aDocs[nCont][2]
         EEA->EEA_TIPDOC:= aDocs[nCont][3]
         EEA->EEA_TITULO:= aDocs[nCont][4]
         EEA->EEA_CLADOC:= aDocs[nCont][5]
         EEA->EEA_IDIOMA:= aDocs[nCont][6]
         EEA->EEA_ARQUIV:= aDocs[nCont][7]
         EEA->EEA_RDMAKE:= aDocs[nCont][8]
         EEA->EEA_CNTLIM:= aDocs[nCont][9]
         EEA->EEA_ATIVO := aDocs[nCont][10]
         EEA->(MsUnlock())

         cLog += "Documento " + aDocs[nCont][1] + " incluído para a empresa " + aSM0[nFilial][2] + " Filial " + aSM0[nFilial][3] + ENTER
      EndIf
   Next

End Sequence

Return cLog
