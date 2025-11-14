#Include "Average.ch"
#Include "Fileio.ch"

/*
Funcao      : UEINTDESP()
Parametros  : Nenhum
Retorno     : NIL
Objetivos   : Intregação de Despesa com o Financeiro
Autor       : Diogo Felipe dos Santos
Data/Hora   : 11/12/2009
Revisao     :
Obs.        :
*/
User Function UEINTDESP()
Local lExecuta
Local oFont, oMemo, oDlg, oProcess
Private oMainWnd, cFileLog
Private lMsFinalAuto := .F. //usada pela função RpcSetEnv
Private __cInterNet := Nil  //uso interno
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
Data/Hora   : 
*/

Static Function UpdEmpresas(oProcess)
Local cLog     := ""
Local cEmpresa := ""
Local cMask    := "Arquivos Texto (*.TXT) |*.txt|" //usada pela função MemoWrite
Local nCont    := 0
Local nCont2   := 0
Local nPos     := 0
Local aArqUpd  := {"EET", "EXL", "EYB", "EYC", "EYE", "EEU"}
Private aSM0   := {}

Begin Sequence
   
   //armazenando o conteúdo da tabela SM0 (filiais) no array
   If OpenSm0Ex()
	  SM0->(DBGoTop())
      While SM0->(!Eof())
  	     If aScan(aSM0, {|x| x[2] == SM0->M0_CODIGO}) == 0
            AAdd(aSM0, {SM0->(Recno()), SM0->M0_CODIGO})
         EndIf
		 SM0->(DBSkip())
	  EndDo

	  oProcess:SetRegua1(Len(aSM0) + 2)
	  oProcess:IncRegua1("Atualizando...")
   
      For nCont := 1 To Len(aSM0)
         oProcess:IncRegua1("Atualizando a empresa " + aSM0[nCont,2]) //Empresa[2]
         SM0->(DBGoTo(aSM0[nCont][1]))
         RpcSetType(2)
         RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL) //Simula abertura do ambiente na empresa/filial informada
         nModulo := 29 //SIGAEEC
         
         //chamando as funções para atualização dos dicionários
         cLog += "Update para a Empresa " + aSM0[nCont][2] + ENTER //Empresa[2]
         cLog += AtuSx3(oProcess)        
         cLog += AtuSx6(oProcess)
         
         //Atualização da estrutura da tabela
         oProcess:SetRegua2(Len(aArqUpd))
         oProcess:IncRegua2("Atualizando a estrutura das tabelas")
         __SetX31Mode(.F.)
         For nCont2:= 1 To Len(aArqUpd)

            oProcess:IncRegua2("Atualizando a estrutura da tabela " + aArqUpd[nCont])

            If Select(aArqUpd[nCont2]) > 0
               DBSelectArea(aArqUpd[nCont2])
               DBCloseArea()
            EndIf

			X31UpdTable(aArqUpd[nCont2])

            If __GetX31Error()
               Alert(__GetX31Trace())
               MsgInfo("Ocorreu um erro desconhecido durante a atualizacao da tabela " + aArqUpd[nCont2] +;
                       ". Verifique a integridade do dicionario e da tabela.", "Atenção")
               cLog += "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela " + aArqUpd[nCont2] + ENTER
            EndIf
         Next

         RpcClearEnv()
         
         If !OpenSm0Ex()
            Break
         EndIf
      Next

      cLog := "Log da atualização: " + ENTER + cLog
      cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG",cLog)
   
      Define FONT oFont NAME "Mono AS" Size 5,12   //6,15
      Define MsDialog oDlg Title "Atualização concluída." From 3,0 to 340,417 Pixel
      
      @ 5,5 Get oMemo  Var cLog MEMO When .T. Size 200,145 Of oDlg Pixel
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
Funcao      : AtuSX3()
Parametros  : oProcess
Retorno     : cTexto
Objetivos   : Função para criação de campos
Autor       : Wilsimar Fabrício da Silva 
Data/Hora   : 04/11/2009
Revisao     :
Obs.        :
*/

Static Function AtuSX3(oProcess)

Local nCont
Local nCont2
Local aSX      := {}
Local cTexto   := ""
Local cUsado   := ""
Local cReserv  := ""
Local cObrigat := ""
Local aTabelas := {}
Local lCriatab := .F.
Local nInc     := 1     
Local cRegua2a := "Criando o parâmetro "
Local cRegua2b := "Atualizando o parâmetro "
Local bRegua   := {|| IIf (lInclui, cRegua2a, cRegua2b)} 

Begin Sequence

   SX3->(DBSetOrder(2))
   
   If SX3->(DBSeek("EET_RECEBE"))
      cUsado  := SX3->X3_USADO
      cReserv := SX3->X3_RESERV
      cObrigat:= SX3->X3_OBRIGAT
   EndIf
   
   //                     uReserv,lAtiva,lAltNome,lAltTipo,lAltTam,lAltDec,lAltOrdem,lObrigat,lAltUso 
   cReserv   := Reservado(cReserv,  .F. ,  .F.   ,  .F.   ,  .F.  ,  .F.  ,  .F.    ,  .T.   ,  .F.   )

   //Criação da tabela para armazenar o histórico de geração dos arquivos
   //        "X3_ARQUIVO"  , "X3_ORDEM", "X3_CAMPO"     , "X3_TIPO", "X3_TAMANHO", "X3_DECIMAL", "X3_TITULO"    , "X3_TITSPA"   , "X3_TITENG"   ,      "X3_DESCRIC"            , "X3_DESCSPA"                 , "X3_DESCENG"          , "X3_PICTURE", "X3_VALID" , "X3_USADO"  , "X3_RELACAO"   , "X3_F3"    , "X3_NIVEL", "X3_RESERV" , "X3_CHECK", "X3_TRIGGER", "X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT" ,"X3_VLDUSER","X3_CBOX" ,"X3_CBOXSPA" ,"X3_CBOXENG","X3_PICTVAR" ,"X3_WHEN" ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"  ,"X3_CONDSQL","X3_CHKSQL","X3_IDXSRV","X3_ORTOGRA","X3_IDXFLD","X3_TELA"
   AAdd(aSX, {"EET"        , "26"      , "EET_DTVENC"   , "D"      , 8           , 0           , "Vencimento"   , "Vencimento"  , "Vencimento"  , "Data Vencimento"            , "Data Vencimento"            , "Data Vencimento"     , "@D"        , ""         , cUsado      , ""             , ""         ,  0        , cReserv     , ""        , ""          , ""          ,"N"         ,"A"         ,"R"          , cObrigat   ,""          ,""         ,""           ,""          ,""           ,""       ,""          ,""          ,""          ,""         ,""          ,""         ,""         ,"N"         ,"N"        ,""       })
   AAdd(aSX, {"EET"        , "27"      , "EET_NATURE"   , "C"      , 10          , 0           , "Natureza"     , "Natureza"    , "Natureza"    , "Codigo da Natureza"         , "Codigo da Natureza"         , "Codigo da Natureza"  , ""          , ""         , cUsado      , ""             , "SED"      ,  0        , cReserv     , ""        , ""          , ""          ,"N"         ,"A"         ,"R"          , cObrigat   ,""          ,""         ,""           ,""          ,""           ,""       ,""          ,""          ,""          ,""         ,""          ,""         ,""         ,"N"         ,"N"        ,""       })
   AAdd(aSX, {"EET"        , "28"      , "EET_FINNUM"   , "C"      , 9           , 0           , "Num. Titulo"  , "Num. Titulo" , "Num. Titulo" , "Num. do Titulo no SIGAFIN"  , "Num. do Titulo no SIGAFIN"  , "Codigo da Natureza"  , ""          , ""         , cUsado      , ""             , ""         ,  0        , cReserv     , ""        , ""          , ""          ,"N"         ,"V"         ,"R"          , cObrigat   ,""          ,""         ,""           ,""          ,""           ,".F."    ,""          ,""          ,""          ,""         ,""          ,""         ,""         ,"N"         ,"N"        ,""       })

   AAdd(aSX, {"EXL"        , "93"      , "EXL_TITFR"    , "C"      , 9           , 0           , "Num. Titulo"  , "Num. Titulo" , "Num. Titulo" , "Num. do Titulo no SIGAFIN"  , "Num. do Titulo no SIGAFIN"  , "Codigo da Natureza"  , ""          , ""         , cUsado      , ""             , ""         ,  0        , cReserv     , ""        , ""          , ""          ,"N"         ,"V"         ,"R"          , cObrigat   ,""          ,""         ,""           ,""          ,""           ,".F."    ,""          ,""          ,""          ,""         ,""          ,""         ,""         ,"N"         ,"N"        ,""       })
   AAdd(aSX, {"EXL"        , "94"      , "EXL_TITSE"    , "C"      , 9           , 0           , "Num. Titulo"  , "Num. Titulo" , "Num. Titulo" , "Num. do Titulo no SIGAFIN"  , "Num. do Titulo no SIGAFIN"  , "Codigo da Natureza"  , ""          , ""         , cUsado      , ""             , ""         ,  0        , cReserv     , ""        , ""          , ""          ,"N"         ,"V"         ,"R"          , cObrigat   ,""          ,""         ,""           ,""          ,""           ,".F."    ,""          ,""          ,""          ,""         ,""          ,""         ,""         ,"N"         ,"N"        ,""       })
   AAdd(aSX, {"EXL"        , "95"      , "EXL_TITFA"    , "C"      , 9           , 0           , "Num. Titulo"  , "Num. Titulo" , "Num. Titulo" , "Num. do Titulo no SIGAFIN"  , "Num. do Titulo no SIGAFIN"  , "Codigo da Natureza"  , ""          , ""         , cUsado      , ""             , ""         ,  0        , cReserv     , ""        , ""          , ""          ,"N"         ,"V"         ,"R"          , cObrigat   ,""          ,""         ,""           ,""          ,""           ,".F."    ,""          ,""          ,""          ,""         ,""          ,""         ,""         ,"N"         ,"N"        ,""       })
   AAdd(aSX, {"EXL"        , "96"      , "EXL_TITDI"    , "C"      , 9           , 0           , "Num. Titulo"  , "Num. Titulo" , "Num. Titulo" , "Num. do Titulo no SIGAFIN"  , "Num. do Titulo no SIGAFIN"  , "Codigo da Natureza"  , ""          , ""         , cUsado      , ""             , ""         ,  0        , cReserv     , ""        , ""          , ""          ,"N"         ,"V"         ,"R"          , cObrigat   ,""          ,""         ,""           ,""          ,""           ,".F."    ,""          ,""          ,""          ,""         ,""          ,""         ,""         ,"N"         ,"N"        ,""       })
   AAdd(aSX, {"EXL"        , "97"      , "EXL_NATFR"    , "C"      , 10          , 0           , "Natureza"     , "Natureza"    , "Natureza"    , "Codigo da Natureza"         , "Codigo da Natureza"         , "Codigo da Natureza"  , "@!"        , ""         , cUsado      , ""             , ""         ,  0        , cReserv     , ""        , ""          , ""          ,"N"         ,"A"         ,"R"          , cObrigat   ,""          ,""         ,""           ,""          ,""           ,""       ,""          ,""          ,""          ,""         ,""          ,""         ,""         ,"N"         ,"N"        ,""       })
   AAdd(aSX, {"EXL"        , "98"      , "EXL_NATSE"    , "C"      , 10          , 0           , "Natureza"     , "Natureza"    , "Natureza"    , "Codigo da Natureza"         , "Codigo da Natureza"         , "Codigo da Natureza"  , "@!"        , ""         , cUsado      , ""             , ""         ,  0        , cReserv     , ""        , ""          , ""          ,"N"         ,"A"         ,"R"          , cObrigat   ,""          ,""         ,""           ,""          ,""           ,""       ,""          ,""          ,""          ,""         ,""          ,""         ,""         ,"N"         ,"N"        ,""       })
   AAdd(aSX, {"EXL"        , "99"      , "EXL_NATFA"    , "C"      , 10          , 0           , "Natureza"     , "Natureza"    , "Natureza"    , "Codigo da Natureza"         , "Codigo da Natureza"         , "Codigo da Natureza"  , "@!"        , ""         , cUsado      , ""             , ""         ,  0        , cReserv     , ""        , ""          , ""          ,"N"         ,"A"         ,"R"          , cObrigat   ,""          ,""         ,""           ,""          ,""           ,""       ,""          ,""          ,""          ,""         ,""          ,""         ,""         ,"N"         ,"N"        ,""       })
   AAdd(aSX, {"EXL"        , "A0"      , "EXL_NATDI"    , "C"      , 10          , 0           , "Natureza"     , "Natureza"    , "Natureza"    , "Codigo da Natureza"         , "Codigo da Natureza"         , "Codigo da Natureza"  , "@!"        , ""         , cUsado      , ""             , ""         ,  0        , cReserv     , ""        , ""          , ""          ,"N"         ,"A"         ,"R"          , cObrigat   ,""          ,""         ,""           ,""          ,""           ,""       ,""          ,""          ,""          ,""         ,""          ,""         ,""         ,"N"         ,"N"        ,""       })

   AAdd(aSX, {"EEU"        , "23"      , "EEU_DTVENC"   , "D"      , 8           , 0           , "Vencimento"   , "Vencimento"  , "Vencimento"  , "Data Vencimento"            , "Data Vencimento"            , "Data Vencimento"     , "@D"        , ""         , cUsado      , ""             , ""         ,  0        , cReserv     , ""        , ""          , ""          ,"N"         ,"A"         ,"R"          , cObrigat   ,""          ,""         ,""           ,""          ,""           ,""       ,""          ,""          ,""          ,""         ,""          ,""         ,""         ,"N"         ,"N"        ,""       })
   AAdd(aSX, {"EEU"        , "24"      , "EEU_NATURE"   , "C"      , 10          , 0           , "Natureza"     , "Natureza"    , "Natureza"    , "Codigo da Natureza"         , "Codigo da Natureza"         , "Codigo da Natureza"  , ""          , ""         , cUsado      , ""             , "SED"      ,  0        , cReserv     , ""        , ""          , ""          ,"N"         ,"A"         ,"R"          , cObrigat   ,""          ,""         ,""           ,""          ,""           ,""       ,""          ,""          ,""          ,""         ,""          ,""         ,""         ,"N"         ,"N"        ,""       }) 

   oProcess:SetRegua2(Len(aSX) + 1)
   oProcess:IncRegua2("Atualizando o dicionário SX3")  
   
   For nCont:= 1 To Len(aSX)
      lInclui:= !SX3->(DBSeek(AvKey(aSX[nCont][3], "X3_CAMPO")))
      oProcess:IncRegua2(Eval(bRegua) + AllTrim(aSX[nCont][3]))
      
      SX3->(RecLock("SX3", lInclui))
   
      For nCont2:= 1 To SX3->(FCount())
         If nCont2 > Len(aSX[nCont])
            Exit
         EndIf
         //Se é inclusão, preenche todos os campos.
         If lInclui
            SX3->(FieldPut(nCont2, aSX[nCont][nCont2]))
         Else
            //Se é atualização, preeche os campos informados
            If !Empty(aSX[nCont][nCont2])
               SX3->(FieldPut(nCont2, aSX[nCont][nCont2]))
            EndIf
         EndIf
      Next 
      
      SX3->(MsUnlock())

      If lInclui
         cTexto += "Campos inclusos com sucesso: " + aSX[nCont][3] + chr(13) + chr(10)
      Else
         cTexto += "Campos atualizados com sucesso: " + aSX[nCont][3] + chr(13) + chr(10)
      EndIf
   Next
   
   aTabelas := {"EYB","EYC","EYE"}
   
   lCriatab := .F.
   For nInc:=1 To Len(aTabelas)
      ChkFile(aTabelas[nInc])
      If Select(aTabelas[nInc]) == 0
         lCriatab := .T.
         Exit
      EndIf
   Next
   
   If lCriatab
      EasyLinkAtu()
   EndIf
  
   If !EYE->(DbSeek(xFilial()+AvKey("001", "EYE_CODINT")+AvKey("012", "EYE_CODSRV")))
      EYE->(RecLock("EYE", .T.))
      EYE->EYE_FILIAL := xFilial("EYE")
      EYE->EYE_ARQXML := "AVLINK012.XML"
      EYE->EYE_CODINT := "001"
      EYE->EYE_CODSRV := "012"
      EYE->EYE_DESSRV := "Inclusão de titulo de desp. nacional"
      EYE->(MsUnlock())
      cTexto += "Foi incluso registro na tabela EYE" + CHR(13) + CHR(10)
   EndIf 
   If !EYE->(DbSeek(xFilial()+AvKey("001", "EYE_CODINT")+AvKey("013", "EYE_CODSRV")))
      EYE->(RecLock("EYE", .T.))
      EYE->EYE_FILIAL := xFilial("EYE")
      EYE->EYE_ARQXML := "AVLINK013.XML"
      EYE->EYE_CODINT := "001"
      EYE->EYE_CODSRV := "013"
      EYE->EYE_DESSRV := "Exclusão de titulo de desp. nacional"
      EYE->(MsUnlock())
      cTexto += "Foi incluso registro na tabela EYE" + CHR(13) + CHR(10)
   EndIf 
   If !EYE->(DbSeek(xFilial()+AvKey("001", "EYE_CODINT")+AvKey("014", "EYE_CODSRV")))
      EYE->(RecLock("EYE", .T.))
      EYE->EYE_FILIAL := xFilial("EYE")
      EYE->EYE_ARQXML := "AVLINK014.XML"
      EYE->EYE_CODINT := "001"
      EYE->EYE_CODSRV := "014"
      EYE->EYE_DESSRV := "Inclusão de titulo de desp. internacional"
      EYE->(MsUnlock())
      cTexto += "Foi incluso registro na tabela EYE" + CHR(13) + CHR(10)
   EndIf 
   If !EYE->(DbSeek(xFilial()+AvKey("001", "EYE_CODINT")+AvKey("015", "EYE_CODSRV")))
      EYE->(RecLock("EYE", .T.))
      EYE->EYE_FILIAL := xFilial("EYE")
      EYE->EYE_ARQXML := "AVLINK015.XML"
      EYE->EYE_CODINT := "001"
      EYE->EYE_CODSRV := "015"
      EYE->EYE_DESSRV := "Exclusão de titulo de desp. internacional"
      EYE->(MsUnlock())
      cTexto += "Foi incluso registro na tabela EYE" + CHR(13) + CHR(10)
   EndIf     
   
   If !EYC->(DbSeek(xFilial()+AvKey("014", "EYC_CODAC")+AvKey("001", "EYC_CODINT")+AvKey("001", "EYC_CODEVE")))
      EYC->(RecLock("EYC", .T.))
      EYC->EYC_FILIAL := xFilial("EYC")
      EYC->EYC_CODEVE := "001"
      EYC->EYC_CODINT := "001"
      EYC->EYC_CODAC  := "014"
      EYC->EYC_CODSRV := "011"
      EYC->(MsUnlock())
      cTexto += "Foi incluso registro na tabela EYC" + CHR(13) + CHR(10) 
   EndIf
   If !EYC->(DbSeek(xFilial()+AvKey("015", "EYC_CODAC")+AvKey("001", "EYC_CODINT")+AvKey("001", "EYC_CODEVE")))
      EYC->(RecLock("EYC", .T.))
      EYC->EYC_FILIAL := xFilial("EYC")
      EYC->EYC_CODEVE := "001"
      EYC->EYC_CODINT := "001"
      EYC->EYC_CODAC  := "015"
      EYC->EYC_CODSRV := "012"
      EYC->(MsUnlock())
      cTexto += "Foi incluso registro na tabela EYC" + CHR(13) + CHR(10)
   EndIf
   If !EYC->(DbSeek(xFilial()+AvKey("016", "EYC_CODAC")+AvKey("001", "EYC_CODINT")+AvKey("001", "EYC_CODEVE")))
      EYC->(RecLock("EYC", .T.))
      EYC->EYC_FILIAL := xFilial("EYC")
      EYC->EYC_CODEVE := "001"
      EYC->EYC_CODINT := "001"
      EYC->EYC_CODAC  := "016"
      EYC->EYC_CODSRV := "013"
      EYC->(MsUnlock())
      cTexto += "Foi incluso registro na tabela EYC" + CHR(13) + CHR(10)
   EndIf
   If !EYC->(DbSeek(xFilial()+AvKey("017", "EYC_CODAC")+AvKey("001", "EYC_CODINT")+AvKey("001", "EYC_CODEVE")))
      EYC->(RecLock("EYC", .T.))
      EYC->EYC_FILIAL := xFilial("EYC")
      EYC->EYC_CODEVE := "001"
      EYC->EYC_CODINT := "001"
      EYC->EYC_CODAC  := "017"
      EYC->EYC_CODSRV := "014"
      EYC->(MsUnlock())
      cTexto += "Foi incluso registro na tabela EYC" + CHR(13) + CHR(10)
   EndIf
   If !EYC->(DbSeek(xFilial()+AvKey("018", "EYC_CODAC")+AvKey("001", "EYC_CODINT")+AvKey("001", "EYC_CODEVE")))
      EYC->(RecLock("EYC", .T.))
      EYC->EYC_FILIAL := xFilial("EYC")
      EYC->EYC_CODEVE := "001"
      EYC->EYC_CODINT := "001"
      EYC->EYC_CODAC  := "018"
      EYC->EYC_CODSRV := "015"
      EYC->(MsUnlock())
      cTexto += "Foi incluso registro na tabela EYC" + CHR(13) + CHR(10)
   EndIf  
    If !EYB->(DbSeek(xFilial()+AvKey("014", "EYB_CODAC")))
      EYB->(RecLock("EYB", .T.))
      EYB->EYB_FILIAL := xFilial("EYB")
      EYB->EYB_CODAC  := "014"
      EYB->EYB_DESAC  := "Estorno de baixa de titulo a pagar"
      EYB->(MsUnlock())
      cTexto += "Foi incluso registro na tabela EYB" + CHR(13) + CHR(10)
   EndIf    
   If !EYB->(DbSeek(xFilial()+AvKey("015", "EYB_CODAC")))
      EYB->(RecLock("EYB", .T.))
      EYB->EYB_FILIAL := xFilial("EYB")
      EYB->EYB_CODAC  := "015"
      EYB->EYB_DESAC  := "Inclusao de cambio de desp. nacional"
      EYB->(MsUnlock())
      cTexto += "Foi incluso registro na tabela EYB" + CHR(13) + CHR(10)
   EndIf
   If !EYB->(DbSeek(xFilial()+AvKey("016", "EYB_CODAC")))
      EYB->(RecLock("EYB", .T.))
      EYB->EYB_FILIAL := xFilial("EYB")
      EYB->EYB_CODAC  := "016"
      EYB->EYB_DESAC  := "Estorno de cambio de desp. nacional"
      EYB->(MsUnlock())
      cTexto += "Foi incluso registro na tabela EYB" + CHR(13) + CHR(10)
   EndIf
   If !EYB->(DbSeek(xFilial()+AvKey("017", "EYB_CODAC")))
      EYB->(RecLock("EYB", .T.))
      EYB->EYB_FILIAL := xFilial("EYB")
      EYB->EYB_CODAC  := "017"
      EYB->EYB_DESAC  := "Inclusao de cambio de desp. internacional"
      EYB->(MsUnlock())
      cTexto += "Foi incluso registro na tabela EYB" + CHR(13) + CHR(10)
   EndIf           
   If !EYB->(DbSeek(xFilial()+AvKey("018", "EYB_CODAC")))
      EYB->(RecLock("EYB", .T.))
      EYB->EYB_FILIAL := xFilial("EYB")
      EYB->EYB_CODAC  := "018"
      EYB->EYB_DESAC  := "Estorno de cambio de desp. internacional"
      EYB->(MsUnlock())
      cTexto += "Foi incluso registro na tabela EYB" + CHR(13) + CHR(10)
   EndIf
   
End Sequence
Return cTexto

/*
Funcao      : AtuSX6 (oProcess)
Parametros  : oProcess
Retorno     : cTexto
Objetivos   : Função de processamento da gravação do SX6 - Parâmetros.
              Criação do parâmetro para informar a natureza dos adiantamentos
              gerados a partir da rotina de numerários, quando houver integração
              com o módulo Financeiro.
Autor       : Wilsimar Fabrício da Silva
Data/Hora   : 02/01/2010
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
          Aadd(aSX6,{ "  "       ,"MV_AVG0187" , "C"      , "Natureza a ser usada para a geracao do titulo de  ", ""                                                  , ""                                            , "adiantamento a partir da rotina de numerarios     ",""          , ""         , "quando integrado os modulos SigaEEC e SigaFin."    , "                                                  ", "                                                  ", ""           , ""          , ""          , "S"        , "N"       })

oProcess:SetRegua2(Len(aSX6) + 1)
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


/*
Funcao      : Reservado(uReserv,lAtiva,lAltNome,lAltTipo,lAltTam,lAltDec,lAltOrdem,lObrigat,lAltUso)
Parametros  : uReserv,lAtiva,lAltNome,lAltTipo,lAltTam,lAltDec,lAltOrdem,lObrigat,lAltUso
Retorno     : cReserv
Objetivos   : Redefinição das propriedades do campo SX3_RESERV
Autor       : 
Data/Hora   : 
Revisao     :
Obs.        :
*/

Static Function Reservado(uReserv,lAtiva,lAltNome,lAltTipo,lAltTam,lAltDec,lAltOrdem,lObrigat,lAltUso)

Local cReserv    := ""  ,;
      cReservAx1 := ""  ,;
      cReservAx2 := ""  ,;
      cChar      := ""
 
Default lAtiva    := .T.
Default lAltNome  := .F.
Default lAltTipo  := .F.
Default lAltTam   := .F.
Default lAltDec   := .F.
Default lAltOrdem := .F.
Default lObrigat  := .F.
Default lAltUso   := .F.
    
cReservAx1 := Left(Bin2Str(uReserv),16)

If lAtiva
   cChar := "x"
Else
   cChar := " "
EndIf

cReservAx2 += SubStr(cReservAx1,1,1)
cReservAx2 += IIF(lAltNome,  cChar, SubStr(cReservAx1,2,1))
cReservAx2 += IIF(lAltTipo,  cChar, SubStr(cReservAx1,3,1))
cReservAx2 += IIF(lAltTam,   cChar, SubStr(cReservAx1,4,1))
cReservAx2 += IIF(lAltDec,   cChar, SubStr(cReservAx1,5,1))
cReservAx2 += SubStr(cReservAx1,6,1)
cReservAx2 += IIF(lAltOrdem, cChar, SubStr(cReservAx1,7,1))
cReservAx2 += IIF(lObrigat,  cChar, SubStr(cReservAx1,8,1))
cReservAx2 += SubStr(cReservAx1,9,1)
cReservAx2 += IIF(lAltUso,   cChar, SubStr(cReservAx1,10,1))
cReservAx2 += SubStr(cReservAx1,11,6)
   
cReservAx2 := Left(FirstBitOff(cReservAx2),8)
cReserv := X3Reserv(cReservAx2)

Return cReserv