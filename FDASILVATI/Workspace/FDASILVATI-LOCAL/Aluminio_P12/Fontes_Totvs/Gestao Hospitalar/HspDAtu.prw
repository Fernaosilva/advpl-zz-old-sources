#INCLUDE "HspDAtu.ch"
#include "protheus.ch"
#INCLUDE "TOPCONN.CH"
#INCLUDE "tbiconn.ch"


Function HspDAtu()
 Local cDirHsp     := Space(60), oDlg
 Local aUpdDic := {STR0001, STR0002}, oUpdDic, cUpdDic := Space(1) //"Sim"###"Nao"
 Local aSepDic := {STR0001, STR0002}, oSepDic, cSepDic := Space(1) //"Sim"###"Nao"
 Local cTitulo := OemToAnsi(STR0003) //"Verifica e Atualiza os dicionarios do Módulo de Gestão Hospitalar"
 Local oLstEmp, cLstEmp := Space(40)
 Local nOpca   := 0
 
 Local cEnvSrv     := GetEnvServer()
 Local cLocalFiles := Upper(GetPvProfString(cEnvSrv, "LocalFiles", "ADS", GetADV97()))
 Local cRpoDb      := Upper(GetPvProfString(cEnvSrv, "RpoDb"     , "DBF", GetADV97()))
 Local oDelSx2, lDelSx2 := .T., oLbxSx2, cLbxSx2, aLbxSx2 := {}
 
 Local oTik := LoadBitmap( GetResources(), "LBTIK" )
 Local oNo  := LoadBitmap( GetResources(), "LBNO" )   
 
 Private cLocalDBextension := GetPvProfString(cEnvSrv, "LocalDBextension", ".DBF"     , GetADV97())
 Private cTopDataBase      := GetPvProfString(cEnvSrv, "TopDatabase"     , "MSSQL7"   , GetADV97())
 Private cTopServer        := GetPvProfString(cEnvSrv, "TopServer"       , "LOCALHOST", GetADV97())
 Private cTopAlias         := GetPvProfString(cEnvSrv, "TopAlias"        , "ORFEU"    , GetADV97())
 Private cTopConType       := GetPvProfString(cEnvSrv, "TopConType"      , "TCPIP"    , GetADV97())
 Private cDad_Path         := Space(40)
 Private aRecriaIdx        := {}

 Public __CRDD := "", __CRDDBase := "", cFOpened := "", cArqTab := "", __TTSInUse := .F., __TTSPush := {}, __cLogSiga := "NNNNN"
 Public nModulo := 51
 
 If cLocalFiles == "ADS"
  __CRDD := "DBFCDXTTS"
 ElseIf cLocalFiles == "CTREE" 
  __CRDD := "CTREECDX"
 ElseIf cLocalFiles == "BTRIEVE"
  __CRDD := "BTVCDX"            
 ElseIf cLocalFiles == "TOP"
  __CRDD := "TOPCONN"
 Else
  __CRDD := "DBFCDX"
 EndIf
 
 If cRpoDB == "DBF"
  __CRDDBase := "DBFCDXTTS"
 ElseIf cRpoDB == "CTREE" 
  __CRDDBase := "CTREECDX"
 ElseIf cRpoDB == "BTRIEVE"
  __CRDDBase := "BTVCDX"            
 ElseIf cRpoDB == "TOP"
  __CRDDBase := "TOPCONN"
 Else
  __CRDDBase := "DBFCDX"
 EndIf               
 
 Set Deleted On
                          
 If File("SX2DROP" + cLocalDBextension)
  DbUseArea(.T., __CRDD, "SX2DROP", "SX2DROP", .F., .T.)
 
  While !Eof()
   aAdd(aLbxSx2, {.F., SX2DROP->X2_ARQUIVO, SX2DROP->X2_NOME})
   
   DbSkip()
  End                     

  DbCloseArea()
 EndIf 
 
 If Len(aLbxSx2) == 0
  aAdd(aLbxSx2, {.F., Space(8), Space(30)})
 EndIf
 
 DEFINE MSDIALOG oDlg TITLE cTitulo From 000, 000 To 500, 420 Pixel
  @ 017, 004 SAY OemToAnsi(STR0004 + cEnvSrv)                                    OF oDlg PIXEL COLOR CLR_RED //"Ambiente    "
  @ 027, 004 SAY OemToAnsi(STR0005 + cLocalFiles)                                OF oDlg PIXEL COLOR CLR_RED //"Local Files "
  @ 037, 004 SAY OemToAnsi(STR0026 + cRpoDb)                                     OF oDlg PIXEL COLOR CLR_RED //"Rpo DB      "
  @ 050, 004 SAY OemToAnsi(STR0006)                                              OF oDlg PIXEL COLOR CLR_BLUE //"Informe o diretório do dicionário Padrão do HSP"
  @ 057, 004 SAY OemToAnsi(STR0027)                                              OF oDlg PIXEL COLOR CLR_RED //"Ex.: \SxsHsp"
  @ 064, 004 MSGET oDirHsp VAR cDirHsp PICTURE "@!" SIZE 150,04                  OF oDlg PIXEL COLOR CLR_BLUE
  @ 061, 155 BUTTON oBtn1 PROMPT STR0028 SIZE 50,15 ACTION FS_RetDir(@cDirHsp)   OF oDlg PIXEL //"Dir SxsHsp"
  @ 080, 004 SAY OemToAnsi(STR0007)                                              OF oDlg PIXEL COLOR CLR_BLUE //"Informe o diretório dos Dados do Ap710"
  @ 087, 004 SAY OemToAnsi(STR0029)                                              OF oDlg PIXEL COLOR CLR_RED //"Ex.: \DadosAdv\"
  @ 094, 004 MSGET oDirDad VAR cDad_Path PICTURE "@!" SIZE 150,04                OF oDlg PIXEL COLOR CLR_BLUE
  @ 091, 155 BUTTON oBtn3 PROMPT STR0030 SIZE 50,15 ACTION FS_RetDir(@cDad_Path) OF oDlg PIXEL //"Dir DADOSADV"
  @ 113, 004 SAY OemToAnsi(STR0008)                                              OF oDlg PIXEL COLOR CLR_BLUE //"Atualiza Dicionarios"
  @ 111, 055 MSCOMBOBOX oUpdDic VAR cUpdDic SIZE 44,9                            OF oDlg COLOR CLR_BLACK ITEMS aUpdDic PIXEL
  @ 113, 104 SAY OemToAnsi(STR0031)                                              OF oDlg PIXEL COLOR CLR_BLUE //"Separa dicionarios"
  @ 111, 155 MSCOMBOBOX oSepDic VAR cSepDic SIZE 44,9                            OF oDlg COLOR CLR_BLACK ITEMS aSepDic PIXEL
  @ 125, 004 SAY OemToAnsi("Relacione as empresas que deverão ser atualizadas.") OF oDlg PIXEL COLOR CLR_BLUE
  @ 132, 004 SAY OemToAnsi("Ex.: 01/02/99 ou branco p/ todas")                   OF oDlg PIXEL COLOR CLR_RED
  @ 139, 004 MSGET oLstEmp VAR cLstEmp PICTURE "@!" SIZE 150,04                  OF oDlg PIXEL COLOR CLR_BLUE
  @ 153, 004 CheckBox oDelSx2 Var lDelSx2 Prompt "Exclui registros do GH do SX2" Size 200, 10 Of oDlg PIXEL COLOR CLR_RED

  @ 168, 004 LISTBOX oLbxSx2 VAR cLbxSx2 FIELDS HEADER " ", "Alias", "Nome" COLSIZES 10, 50, 200 SIZE 200, 082 OF oDlg PIXEL ;
             ON DBLCLICK (aLbxSx2[oLbxSx2:nAt, 01] := !aLbxSx2[oLbxSx2:nAt, 01])

  oLbxSx2:SetArray(aLbxSx2)

  oLbxSx2:bLine := {|| {IIf(!aLbxSx2[oLbxSx2:nAt, 01], oNo, oTik), aLbxSx2[oLbxSx2:nAt, 02], aLbxSx2[oLbxSx2:nAt, 03]}}

 ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg, {|| nOpcA := 1, IF(FS_VerDir(cDirHsp  , STR0032) .And. ; //"Dic. do HSP"
                                                                              FS_VerDir(cDad_Path, STR0033), oDlg:End(), nOpcA := 0)}, ;
                                                           {|| nOpca := 0, oDlg:End()}) //"DadosAdv"

 If nOpca == 1 .And. MsgYesNo(STR0009) //"Confirma processamento ?"
  If SubStr(cSepDic, 1, 1) == "S"
   Processa({|| FS_SepDic(cDirHsp)})
  EndIf
  
  Processa({|| FS_UpdDic(cDirHsp, oDlg, IIf(SubStr(cUpdDic, 1, 1) == "S", .T., .F.), AllTrim(cLstEmp), lDelSx2)})
  
  Processa({|| FS_CriaIdx(aRecriaIdx)})
  MsgStop(STR0010) //"Processamento finalizado !!!"
 EndIf
Return(Nil)

Static Function FS_VerDir(cDir, cDescr)
 Local lRet := lIsDir(cDir)
 If !lRet
  MsgStop(OemToAnsi(STR0011 + cDescr + " " + AllTrim(cDir) + STR0012)) //"Diretório de "###", inválido"
 EndIf 
Return(lRet)

Static Function FS_RetDir(cDir, cDescr)
 cDir := PADR(cGetFile(OemToAnsi(cDescr) + " | ",OemToAnsi(STR0013),,"",.F.,GETF_RETDIRECTORY), Len(cDir)) //"Selecione Diretório"
Return(.T.)

Static Function FS_UpdDic(cDir, oDlg, lUpdDic, cLstEmp, lDelSx2)
 Local nCon := 0, nArq := 0, nField := 0, cChave := "", nHandle := 0, cLinha := "", nSpace := 0, cSx3Atu := "", cCodEmp := "@@", cCodFil := "@@"
 Local cArqUpd := "", lDifSx3 := .F., aDifSix := {}, aSx3Cops := {}
 Local aDic := {{"SIX", "INDICE + ORDEM"                         , {|| INDICE + ORDEM}                         }, ;
                {"SX1", "X1_GRUPO + X1_ORDEM"                    , {|| X1_GRUPO + X1_ORDEM}                    }, ;
                {"SX2", "X2_CHAVE"                               , {|| X2_CHAVE}                               }, ;
                {"SX3", "X3_CAMPO"                               , {|| X3_CAMPO}                               }, ;
                {"SX6", "X6_FIL + X6_VAR"                        , {|| X6_FIL + X6_VAR}                        }, ;
                {"SX7", "X7_CAMPO + X7_SEQUENC"                  , {|| X7_CAMPO + X7_SEQUENC}                  }, ;
                {"SXA", "XA_ALIAS + XA_ORDEM"                    , {|| XA_ALIAS + XA_ORDEM}                    }, ;
                {"SXB", "XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA", {|| XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA}}}
                
 Private cVarAtu := "", cVarPad := "", cArqPad := "", lDeletado := .F.
 
 lUpdDic := IIf(lUpdDic == Nil, .T., lUpdDic)
 
 QOut("TopDataBase = " + cTopDataBase)
 QOut("TopServer   = " + cTopServer  )
 QOut("TopAlias    = " + cTopAlias   )
 QOut("TopConType  = " + cTopConType )
 
 TCConType(cTopConType)
 nCon := TCLink(cTopDataBase + "/" + cTopAlias, cTopServer)
 If nCon < 0
  qOut(STR0014) //"Falha de conexão com o TOPConnect"
  MsgStop(STR0015) //"Falha de conexão TopConnect"
  Return(Nil)
 EndIf 
 
 cDir := AllTrim(cDir)
 
 nHandle := fCreate("HspDAtu.Log", 0)                  
                                        
 If (lDeletado := File(cDir + "DELETADO" + cLocalDBextension))
  DbUseArea(.T., __CRDD, cDir + "DELETADO" + cLocalDBextension, "UDICDEL", .F., .T.)
  If !File(AllTrim(cDir) + "DELETADO.CDX")
   DbCreateIndex(cDir + "DELETADO", "DICIONARIO + CHAVE", {|| DICIONARIO + CHAVE})
  Else
   DbSetIndex(cDir + "DELETADO")
  EndIf 
 EndIf 
  
 DbUseArea(.T., __CRDD, "SIGAMAT.EMP", "SM0", .T., .T.)
 DbSetIndex("SIGAMAT.IND")
 
 DbSelectArea("SM0")
 DbSetorder(1)

 cCodEmp := "@@"
 cCodFil := "@@"
 
 While !EOF()
  If cCodEmp == SM0->M0_CODIGO .Or. Deleted() .Or. (!Empty(cLstEmp) .And. !(SM0->M0_CODIGO $ cLstEmp))
   DbSkip()
   Loop
  Else 
   IF Type("SX2->X2_CHAVE") == "C"
    DbSelectArea("SX2")
    DbCloseArea()
   EndIf                         
   
   cCodEmp := SM0->M0_CODIGO
   cCodFil := SM0->M0_CODFIL
   DbUseArea(.T., __CRDD, "SX2" + cCodEmp + "0", "SX2", .F., .F.)
   DbSetIndex("SX2" + cCodEmp + "0")
  EndIf                                  
  
  cLinha := STR0034 + SM0->M0_CODIGO + " " + AllTrim(SM0->M0_NOME) + "/" + AllTrim(SM0->M0_FILIAL) + Chr(13) + Chr(10) //"Ocorrecias da Empresa "
  fWrite(nHandle, cLinha, Len(cLinha))
   
  For nArq := 1 To Len(aDic)
   If aDic[nArq, 1] == "SIX"
    If !File("SINDEX" + cLocalDBextension) // Caso  não exista o arquivo SINDEX abre o SIX +  Codigo da Empresa + 0
     DbUseArea(.T., __CRDD, aDic[nArq, 1] + SM0->M0_CODIGO + "0", aDic[nArq, 1], .F., .F.)
     DbSetIndex(aDic[nArq, 1] + SM0->M0_CODIGO + "0")
    Else                 
     DbUseArea(.T., __CRDD, "SINDEX", aDic[nArq, 1], .F., .F.)
     DbSetIndex("SINDEX")
    EndIf                  
   Else
    If aDic[nArq, 1] <> "SX2"
     DbUseArea(.T., __CRDD, aDic[nArq, 1] + SM0->M0_CODIGO + "0", aDic[nArq, 1], .F., .F.)
     DbSetIndex(aDic[nArq, 1] + SM0->M0_CODIGO + "0")
    EndIf
   EndIf
   
   DbSelectArea(aDic[nArq, 1])                             
         
   If lUpdDic .And. lDeletado .And. IIf(aDic[nArq, 1] == "SX2", lDelSx2, .T.)
    FS_DelDic(aDic[nArq,1])
   EndIf 
   
   DbSetOrder(IIF(aDic[nArq, 1] == "SX3", 2, 1))
   aDic[nArq, 2] := IndexKey()
   aDic[nArq, 3] := {|| IndexKey()}
   
   DbUseArea(.T., __CRDD, cDir + aDic[nArq, 1], aDic[nArq, 1] + "UDIC", .F., .F.)
   
   If !File(cDir + aDic[nArq, 1] + ".CDX")
    DbCreateIndex(cDir + aDic[nArq, 1], aDic[nArq, 2], aDic[nArq, 3])
   Else
    DbSetIndex(cDir + aDic[nArq, 1])
   EndIf 
      
   ProcRegua(&(aDic[nArq, 1] + "UDIC->(RecCount())"))
   
   If aDic[nArq, 1] == "SX3"
    cSx3Atu := "@@@"        
    lDifSx3 := .F.
   ElseIf aDic[nArq, 1] == "SIX"
    aDifSix := {} 
   EndIf 
  
   While !Eof()
    IncProc(STR0017 + SM0->M0_CODIGO + STR0036 + aDic[nArq, 1] + " - " + FS_RetVal(FieldName(1)) + " - " + FS_RetVal(FieldName(2))) //"Empresa " //" Proc. "
    
    If aDic[nArq, 1] == "SX3" .And. cSx3Atu <> SX3UDIC->X3_ARQUIVO
     cSx3Atu := SX3UDIC->X3_ARQUIVO
     lDifSx3 := .F.
    EndIf  
        
    cChave := FS_MChave(aDic[nArq, 2], aDic[nArq, 1], aDic[nArq, 1] + "UDIC")
    DbSelectArea(aDic[nArq, 1])
    DbSetOrder(IIF(aDic[nArq, 1] == "SX3", 2, 1))
    DbSeek(cChave)
       
    If !Found() // Acerta dicionários
     If aDic[nArq, 1] == "SX3"
      lDifSx3 := .T.
     ElseIf aDic[nArq, 1] == "SIX" 
      SX2->(DbSeek(SIXUDIC->INDICE))
      aAdd(aDifSix, {Upper(SX2->X2_CHAVE), Upper(SX2->X2_ARQUIVO)})
     EndIf                                  
     
     If lUpdDic 
      RecLock(aDic[nArq, 1], .T.)
     EndIf 
     For nField := 1 To fCount()
      If Type(aDic[nArq, 1] + "UDIC->" + FieldName(nField)) <> "U"
       cVarAtu := aDic[nArq, 1] + "->" + FieldName(nField)
       If     aDic[nArq, 1] == "SX2" .And. AllTrim(FieldName(nField)) == "X2_PATH"
        cVarPad := "cDad_Path"
       ElseIf aDic[nArq, 1] == "SX2" .And. AllTrim(FieldName(nField)) == "X2_ARQUIVO"
        cArqPad := SubStr(&(aDic[nArq, 1] + "UDIC" + "->" + FieldName(nField)), 1, 3) + SM0->M0_CODIGO + "0"
        cVarPad := "cArqPad"
       Else
        cVarPad := aDic[nArq, 1] + "UDIC" + "->" + FieldName(nField)
       EndIf 
       If lUpdDic  
        &(cVarAtu) := &(cVarPad)
       EndIf 
      EndIf 
     Next   
     If lUpdDic 
      MsUnLock()
     EndIf 
     cLinha := aDic[nArq, 1] + " - " + cChave + STR0018 + Chr(13) + Chr(10) //" Incluido"
     fWrite(nHandle, cLinha, Len(cLinha))
    Else // Verifica se o registro esta exatamente igual ao padrão, caso contrário acerta de acordo com o padrão
     For nField := 1 To fCount()                                              

      If !(aDic[nArq, 1] $ "SX1/SX2/SX3/SX5/SX6/SXA/SXB/SIX") .Or. ;
         (aDic[nArq, 1] == "SX1" .And. !(PadR(FieldName(nField), 10) $ "X1_CNT01  /X1_CNT02  /X1_CNT03  /X1_CNT04  /X1_CNT05  /X1_PERSPA /X1_PERENG /X1_PYME   /X1_PRESEL /X1_DEF01  /X1_DEFSPA1/X1_DEFENG1/X1_DEFSPA2/X1_DEFENG2")) .Or. ;
         (aDic[nArq, 1] == "SX2" .And. !(PadR(FieldName(nField), 10) $ "X2_PATH   /X2_ARQUIVO/X2_NOMESPA/X2_NOMEENG/X2_MODO    ")) .Or. ;
         (aDic[nArq, 1] == "SX3" .And. !(PadR(FieldName(nField), 10) $ "X3_TITSPA /X3_TITENG /X3_DESCSPA/X3_DESCENG/X3_PROPRI /X3_CBOXSPA/X3_CBOXENG/X3_DESCRIC/X3_OBRIGAT/X3_USADO  /X3_RESERV /X3_VISUAL /X3_PYME   ")) .Or. ; 
         (aDic[nArq, 1] == "SX5" .And. !(PadR(FieldName(nField), 10) $ "X5_DESCSPA/X5_DESCENG")) .Or. ;
         (aDic[nArq, 1] == "SX6" .And. !(PadR(FieldName(nField), 10) $ "X6_CONTEUD/X6_DSCSPA /X6_DSCENG /X6_DSCSPA1/X6_DSCENG1/X6_DSCSPA2/X6_DSCENG2/X6_CONTSPA/X6_CONTENG/X6_PYME   ")) .Or. ;
         (aDic[nArq, 1] == "SXA" .And. !(PadR(FieldName(nField), 10) $ "XA_DESCSPA/XA_DESCENG")) .Or. ;
         (aDic[nArq, 1] == "SXB" .And. !(PadR(FieldName(nField), 10) $ "XB_DESCSPA/XB_DESCENG")) .Or. ;
         (aDic[nArq, 1] == "SIX" .And. !(PadR(FieldName(nField), 10) $ "DESCRICAO /DESCSPA   /DESCENG   "))
        
       If Type(aDic[nArq, 1] + "UDIC->" + FieldName(nField)) <> "U"
        If Type(aDic[nArq, 1] + "->" + FieldName(nField)) == "C"
         If aDic[nArq, 1] == "SX1" .And. FieldName(nField) == "X1_PERGUNT"
          cVarAtu := StrTran(Upper(&(aDic[nArq, 1] + "->" + FieldName(nField))), "?", " ")
          cVarPad := StrTran(Upper(&(aDic[nArq, 1] + "UDIC->" + FieldName(nField))), "?", " ")
         Else 
          cVarAtu := Upper(&(aDic[nArq, 1] + "->" + FieldName(nField)))
          cVarPad := Upper(&(aDic[nArq, 1] + "UDIC->" + FieldName(nField)))
         EndIf 
        Else                                                              
         cVarAtu := &(aDic[nArq, 1] + "->" + FieldName(nField))
         cVarPad := &(aDic[nArq, 1] + "UDIC->" + FieldName(nField))
        EndIf 
        
        If cVarAtu <> cVarPad
         If aDic[nArq, 1] == "SX3"
          lDifSx3 := .T.
         ElseIf aDic[nArq, 1] == "SIX"
          SX2->(DbSeek(SIXUDIC->INDICE))
          aAdd(aDifSix, {Upper(SX2->X2_CHAVE), Upper(SX2->X2_ARQUIVO)})
         EndIf 
         
         cLinha := aDic[nArq, 1] + " - " + cChave + STR0019 + aDic[nArq, 1] + "->" + FieldName(nField) + STR0020 //" Campo "###" Alterado De "
         nSpace := Len(cLinha) - 6
         fWrite(nHandle, cLinha, Len(cLinha))
         If Type(aDic[nArq, 1] + "->" + FieldName(nField)) == "C"
          cLinha := Upper(AllTrim(&(aDic[nArq, 1] + "->" + FieldName(nField)))) + Chr(13) + Chr(10)
         Else                                                    
          If Type(aDic[nArq, 1] + "->" + FieldName(nField)) == "D" 
           cLinha := DTOC(&(aDic[nArq, 1] + "->" + FieldName(nField))) + Chr(13) + Chr(10)
          Else       
           If Type(aDic[nArq, 1] + "->" + FieldName(nField)) == "N" 
            cLinha := AllTrim(Str(&(aDic[nArq, 1] + "->" + FieldName(nField)))) + Chr(13) + Chr(10)
           ELSE
            cLinha := Upper(AllTrim(&(aDic[nArq, 1] + "->" + FieldName(nField)))) + Chr(13) + Chr(10)   
           EndIf 
          EndIf
         EndIf 
         
         fWrite(nHandle, cLinha, Len(cLinha))
         cLinha := Space(nSpace) + STR0021 //" Para "
         fWrite(nHandle, cLinha, Len(cLinha))                    
         If Type(aDic[nArq, 1] + "->" + FieldName(nField)) == "C"
          cLinha := Upper(AllTrim(&(aDic[nArq, 1] + "UDIC->" + FieldName(nField)))) + Chr(13) + Chr(10)
         Else 
          If Type(aDic[nArq, 1] + "->" + FieldName(nField)) == "D" 
           cLinha := DTOC(&(aDic[nArq, 1] + "UDIC->" + FieldName(nField))) + Chr(13) + Chr(10)
          Else       
           If Type(aDic[nArq, 1] + "->" + FieldName(nField)) == "N" 
            cLinha := AllTrim(Str(&(aDic[nArq, 1] + "UDIC->" + FieldName(nField)))) + Chr(13) + Chr(10)
           ELSE
            cLinha := Upper(AllTrim(&(aDic[nArq, 1] + "UDIC->" + FieldName(nField)))) + Chr(13) + Chr(10)   
           EndIf 
          EndIf
         EndIf 
         
         fWrite(nHandle, cLinha, Len(cLinha))
         If lUpdDic 
          RecLock(aDic[nArq, 1], .F.)
          &(aDic[nArq, 1] + "->" + FieldName(nField)) := &(aDic[nArq, 1] + "UDIC->" + FieldName(nField))
          MsUnLock()
         EndIf 
         
        EndIf
       EndIf 
      EndIf
     Next
    EndIf                                      
    
    DbSelectArea(aDic[nArq, 1] + "UDIC")
    DbSkip()

    If aDic[nArq, 1] == "SX3" .And. cSx3Atu <> SX3UDIC->X3_ARQUIVO .And. (lDifSx3 .Or. (aScan(aDifSix, {| aVet | aVet[1] == PadR(Upper(SX3->X3_ARQUIVO), Len(aVet[1]))}) > 0))
     If lUpdDic           
      FS_OrdSx3(SX3->X3_ARQUIVO)
      cArqUpd := FS_Ajusta(SX3->X3_ARQUIVO, HS_AddCpos(SX3->X3_ARQUIVO), aDifSix, cCodEmp, cCodFil)
     EndIf  
     cSx3Atu := SX3UDIC->X3_ARQUIVO
     cLinha := cArqUpd
     fWrite(nHandle, cLinha, Len(cLinha))
     lDifSx3 := .F.
    EndIf
   End 
   DbCloseArea()
   If aDic[nArq, 1] <> "SX2"
    DbSelectArea(aDic[nArq, 1])
    DbCloseArea()
   EndIf 
  Next
  
  DbSelectArea("SM0")
  DbSkip()
 End           
 
 DbCloseAll()

 fClose(nHandle)

 TCUnLink(nCon)
Return(Nil)            

Static Function FS_CriaIdx(aRecriaIdx)
 Local nArqIdx := 0, nEmpIdx := 0
 
 For nEmpIdx := 1 To Len(aRecriaIdx)
                                        
  QOut("Preparando ambiente [" + aRecriaIdx[nEmpIdx][1] + "-" + aRecriaIdx[nEmpIdx][2] + "]")
  
  RpcSetEnv(aRecriaIdx[nEmpIdx][1], aRecriaIdx[nEmpIdx][2])
  
  __cinternet := "" // Alterado para branco para habilitar a atualizacao da procregua e incproc, a funcao RpcSetEnv declara essa variavel com o 
                    // conteudo "AUTOMATICA".
  
  ProcRegua(Len(aRecriaIdx[nEmpIdx][3]))
  
  For nArqIdx := 1 To Len(aRecriaIdx[nEmpIdx][3])
   IncProc("Recriando indices do arquivo " + aRecriaIdx[nEmpIdx][3][nArqIdx])               
   
   QOut("Recriando indice do arquivo [" + aRecriaIdx[nEmpIdx][3][nArqIdx] + "]")
   
   ChkFile(aRecriaIdx[nEmpIdx][3][nArqIdx])
  Next 
   
  RpcClearEnv()
  
 Next

Return(Nil)

Static Function FS_RetVal(cValor)
 Local cRet := ""
 If     Type(cValor) == "N"
  cRet := AllTrim(Str(&(cValor)))
 ElseIf Type(cValor) == "D"
  cRet := DToC(&(cValor))
 ElseIf Type(cValor) == "C"
  cRet := AllTrim(&(cValor))
 Else
  cRet := 'STR0037' + '"' + Type(cValor) + '"' //"Erro C - "
 EndIf
Return(cRet)

Static Function FS_Ajusta(cAlias, aStruSX3, aDifSix, cCodEmp, cCodFil)
 Local aStruOld   := {}
 Local cDriver    := __cRDDBase
 Local nPos       :=0
 Local cCaminho   :=''
 Local cNomeArq   :=''                        
 Local cNomeAlias :=''
 Local cOldAlias  := Alias()    
 Local cArquivo   := ""
 Local lCriateArq := .F.
 Local cError     := ""
 Local nEmpIdx    := 0
 Local nArqIdx    := 0

 DbSelectArea("SX2")                                                  
 DbSeek(cAlias)

 cArquivo := AllTrim(SX2->X2_ARQUIVO)

 //Descubrir o cCaminho, cNomeArq e cNomeAlias
 nPos     := RAT('\', cArquivo)          
 cCaminho := Left(cArquivo, nPos)    
 cNomeArq := cArquivo 
 While .T.                                             
  nPos := RAT('\', cNomeArq)
  If Empty(nPos)
   Exit
  EndIf   
  cNomeArq := SubStr(cNomeArq, nPos + 1)
 End   
  
 nPos := AT('.', cNomeArq)
 If !Empty(nPos)
  cNomeArq := Subs(cNomeArq, 1, nPos - 1)
 EndIf
 cNomeAlias := Left(cNomeArq,5) + "BKP"
 
 If TCCanOpen(cNomeAlias)
  TCDelFile(cNomeAlias)
 EndIf

 If !TCCanOpen(cArquivo) 
  DbCreate(cArquivo, aStruSX3, cDriver)
  lCriateArq := .T.
 EndIf
 
 dbUseArea(.T., cDriver, cArquivo, 'ARQOLD')
 aStruOld := ARQOLD->(DbStruct())
 
 ARQOLD->(DbCloseArea())
 
 If !lCriateArq
  If (nArqIdx := aScan(aDifSix, {| aVet | aVet[2] == PadR(Upper(cArquivo), Len(aVet[2]))})) > 0
   TCInternal(69, cArquivo) // Drop todos os indices do arquivo menos a chave primaria.
   If (nEmpIdx := aScan(aRecriaIdx, {| aVet | aVet[1] == cCodEmp})) == 0
    aAdd(aRecriaIdx, {cCodEmp, cCodFil, {}})
    nEmpIdx := Len(aRecriaIdx)
   EndIf
   
   aAdd(aRecriaIdx[nEmpIdx][3], aDifSix[nArqIdx][1])
  EndIf
   
  If FS_ComStru(aStruOld, aStruSx3) 
   If TCAlter(cArquivo, aStruOld, aStruSX3)
    cError := STR0022 + cArquivo + STR0023 //"OK   - Arquivo "###", atualizado com sucesso"
   Else
    cError := "Erro - Falha na alteração da estrutura do arquivo " + cArquivo
   EndIf 
  Else
   cError := "OK   - Sem alteração na estrutura do arquivo " + cArquivo
  EndIf 
 Else
  cError := STR0024 + cArquivo + STR0025 //"ERRO - Arquivo "###", não encontrado e foi criado com sucesso" 
 EndIf 
 
 DbSelectArea(cOldAlias)
Return(cError + Chr(13) + Chr(10))                            

Static Function FS_ComStru(aStruOld, aStruNew)                           
 Local nForStru := 0, lRet := .F., nPosNew := 0
 
 If !(lRet := Len(aStruOld) <> Len(aStruNew))
 
  //1 cName     DBS_NAME
  //2 cType     DBS_TYPE
  //3 nLength   DBS_LEN
  //4 nDecimals DBS_DEC
        
  // Verificar se todos campos existem na nova estrutura
  For nForStru := 1 To Len(aStruOld)
   If (lRet := (aScan(aStruNew, {| aNew | aNew[1] == PadR(aStruOld[nForStru, 1], 10) .And. ;
                                          aNew[2] ==      aStruOld[nForStru, 2]      .And. ;
                                          aNew[3] ==      aStruOld[nForStru, 3]      .And. ;
                                          aNew[4] ==      aStruOld[nForStru, 4]}) == 0))
    Exit
   EndIf
  Next
  
  If !lRet
   // Verificar se todos campos existem na nova estrutura
   For nForStru := 1 To Len(aStruNew)
    If (lRet := (aScan(aStruOld, {| aOld | PadR(aOld[1], 10) == aStruNew[nForStru, 1] .And. ;
                                                aOld[2]      == aStruNew[nForStru, 2] .And. ;
                                                aOld[3]      == aStruNew[nForStru, 3] .And. ;
                                                aOld[4]      == aStruNew[nForStru, 4]}) == 0))
     Exit
    EndIf
   Next
  Endif
 Endif 
Return(lRet)

Function HS_AddCpos(cAlias)
 Local aStruct    := {}
 Local cOldAlias  := Alias()
 Local cSx3_Chave := SX3->X3_CAMPO
 Local nOrdSx3    := ""
 DbSelectArea("SX3")
 nOrdSx3 := IndexOrd()
 DbSetOrder(1)
 DbSeek(cAlias)
 While !Eof() .And. cAlias == SX3->X3_ARQUIVO
  If SX3->X3_CONTEXTO <> "V" .And. !Deleted()
   aAdd(aStruct, {SX3->X3_CAMPO, SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL})
  EndIf 
  DbSkip()
 End      
 DbSetOrder(nOrdSx3)
 DbSeek(cSx3_Chave)
 DbSelectArea(cOldAlias)
Return(aStruct)

Static Function FS_MChave(cChave, cAliasDes, cAliasOri)
 Local rChave := "", nCpo := 0, cCpo := "", cCpoOri := "", cCpoDes := "", cChaveOri := ""
 cChaveOri := cChave
 While !Empty(AllTrim(cChaveOri))  
  If At("+", cChaveOri) > 0
   cCpo := SubStr(cChaveOri, 1, At("+", cChaveOri) - 1)
  Else
   cCpo := SubStr(cChaveOri, 1)
  EndIf 
  
  cCpoOri := cAliasOri + "->" + AllTrim(cCpo)
  cCpoDes := cAliasDes + "->" + AllTrim(cCpo)
  rChave  += PadR(&(cCpoOri), Len(&cCpoDes))
  
  If At("+", cChaveOri) > 0
   cChaveOri := SubStr(cChaveOri, At("+", cChaveOri) + 1)
  Else                                                   
   cChaveOri := ""
  EndIf 
 End
Return(rChave)

Static Function FS_DelDic(cDic)
 Local cAliasOld := Alias(), nRecOld := RecNo(), cMacro := ""
 
 DbSelectArea("UDICDEL")
 DbSetOrder(1)
 DbSeek(cDic) 
 While !Eof() .And. cDic == UDICDEL->DICIONARIO
  cMacro := AllTrim(UDICDEL->COMPARA)
  
  DbSelectArea(cDic)
  DbSetOrder(1)
  DbSeek(AllTrim(UDICDEL->CHAVE))        
  
  While !Eof() .And. SubStr(&(cMacro), 1, Len(AllTrim(UDICDEL->CHAVE))) == AllTrim(UDICDEL->CHAVE)
   If !(cDic == "SX3" .And. SX3->X3_PROPRI == "U")
    RecLock(cDic, .F.)
    DbDelete()
    MsUnLock()
   EndIf 
  
   DbSkip()
  End
   
  DbSelectArea("UDICDEL")
  DbSkip()
 End  
  
 DbSelectArea(cAliasOld)     
 Pack
 DbGoTop()
Return(Nil)
                        
Static Function FS_SepDic(cDirHsp)
 Local nForDic := 0, nRecAtu := 0, nRecCnt := 0, nPosDel := 0
 Local cDicVei := "VE1/VH0/VH1/VH2/VH3/VH4/VH5/VH6/VH7/VIM"
 Local aDic := {{"SIX", "SUBSTR(SIXUDIC->INDICE    , 1, 1) # 'G' .And. !(SIXUDIC->INDICE $ '" + cDicVei + "')"}, ;
                {"SX1", "SUBSTR(SX1UDIC->X1_GRUPO  , 1, 2) # 'HS'"}, ;
                {"SX2", "SUBSTR(SX2UDIC->X2_CHAVE  , 1, 1) # 'G' .And. !(SX2UDIC->X2_CHAVE $ '" + cDicVei + "')"}, ;
                {"SX3", "SUBSTR(SX3UDIC->X3_ARQUIVO, 1, 1) # 'G' .And. !(SX3UDIC->X3_ARQUIVO $ '" + cDicVei + "')"}, ;
                {"SX5", "(SX5UDIC->X5_TABELA == '00' .And. aScan(aSx5, SUBSTR(SX5UDIC->X5_CHAVE, 1, 2)) == 0) .Or. " + ;
                        "(SX5UDIC->X5_TABELA != '00' .And. aScan(aSx5, SX5UDIC->X5_TABELA) == 0)"}, ;
                {"SX6", "SUBSTR(SX6UDIC->X6_DESCRIC, 1, 4) # 'HSP-'"}, ;
                {"SX7", "SUBSTR(SX7UDIC->X7_CAMPO  , 1, 1) # 'G'"   }, ;
                {"SXA", "SUBSTR(SXAUDIC->XA_ALIAS  , 1, 1) # 'G'"   }, ;
                {"SXB", "aScan(aSxb, {| cSxb | PadR(cSxb, Len(SXBUDIC->XB_ALIAS)) == SXBUDIC->XB_ALIAS}) == 0"}, ;
                {"SXG", ".T."}}           
                
 Private aSxb := {"CIR", "CXA", "DGA", "DRZ", "G1Q", "G1R", "G1S", "GA0", "GA1", "GA3", "GA7", "GA9", "GAA", "GAB", ;
                  "GAE", "GAF", "GAI", "GAJ", "GAM", "GAN", "GAQ", "GAR", "GAS", "GAT", "GAV", "GAW", "GAZ", "GB3", ;
                  "GBD", "GBH", "GBI", "GBJ", "GBX", "GCA", "GCH", "GCJ", "GCK", "GCM", "GCO", "GCQ", "GCS", "GCT", ;
                  "GCU", "GCV", "GCW", "GCX", "GD0", "GD1", "GD2", "GM2", "GMC", "GO0", "GSA", "GSB", "GSC", "GSD", ;
                  "GSF", "GV1", "GV2", "GXB", "MED", "PAC", "PCT", "PRC", "R0Z", "RAT", "RGP", "RSO", "SF2", "Z1R", ;
                  "ZA2", "ZAU", "ZDR", "ZMR", "ZRB", "ZTR", "ZVR", "GM7", "GH1", "GH2", "GDJ", "GDH", "GDK", "GM8", ;
                  "GDB", "GDI", "GCY", "GDM", "GED", "GH3", "GE4", "GD7", "HCR", "GE0", "GCZ", "GEM", "SE1", "GEN", ;
                  "GEK", "GEL", "GF0", "GEY", "GER", "GES", "GET", "GEV", "GF1", "GD4", "GF2", "HSP001", "HSP002",  ;
                  "HSP003", "GF3001", "GH4", "GDL001", "GF4", "GFD", "GAM001", "GF9", "GFJ001", "GFR001", ;
                  "GFF001", "GFL001", "GFM001", "GFN", "GEC", "GP0001", "GP0002", "GCZ001","GEW", "GHD001", "GH1001",;
                  "GH7001", "GHH001", ;
                  "GH3001", "GHF001", "GH4001", "GHG001", "GH2001", "GH5001", "GH6001", "GH8001", "GH9001", "GHA001",;
                  "GHE001", "GER001", "GAV001", "GFV001", "GHB001", "GSG", "GSA001", "GSA002"}
                
 Private aSx5 := {"AL", "BI", "CA", "CQ", "CT", "EM", "GA", "GC", "GD", "JV", "LA", ;
                  "LI", "PA", "PC", "PL", "PR", "TE", "YZ"}
                  
 Private aDel := {{"SIX", "SIXUDIC->INDICE"    }, ;
                  {"SX1", "SX1UDIC->X1_GRUPO"  }, ;
                  {"SX2", "SX2UDIC->X2_CHAVE"  }, ;
                  {"SX3", "SX3UDIC->X3_ARQUIVO"}, ;
                  {"SX6", "SX6UDIC->X6_VAR"    }, ;
                  {"SX7", "SX7UDIC->X7_CAMPO"  }, ;
                  {"SXA", "SXAUDIC->XA_ALIAS"  }, ;
                  {"SXB", "SXBUDIC->XB_ALIAS"  }, ;
                  {"SXG", "SXGUDIC->XG_GRUPO"  }}
              
 If (lDeletado := File(AllTrim(cDirHsp) + "DELETADO" + cLocalDBextension))
  DbUseArea(.T., __CRDD, AllTrim(cDirHsp) + "DELETADO" + cLocalDBextension, "DELUDIC", .F., .F.)
  If !File(AllTrim(cDirHsp) + "DELETADO.CDX")
   DbCreateIndex(AllTrim(cDirHsp) + "DELETADO", "DICIONARIO + CHAVE", {|| DICIONARIO + CHAVE})
  Else
   DbSetIndex(AllTrim(cDirHsp) + "DELETADO")
  EndIf 
 EndIf 
                
 For nForDic := 1 To Len(aDic)
  DbUseArea(.T., __CRDD, AllTrim(cDirHsp) + aDic[nForDic, 1], aDic[nForDic, 1] + "UDIC", .F., .F.)
  DbSelectArea(aDic[nForDic, 1] + "UDIC")
  DbGoTop()

  nRecCnt := RecCount()
  nRecAtu := 0
  ProcRegua(nRecCnt)
  
  nPosDel := aScan(aDel, {| aVet | aVet[1] == aDic[nForDic, 1]})
  
  While !Eof()
   IncProc(STR0040 + aDic[nForDic, 1] + " -- " + AllTrim(Str(nRecAtu++)) + "/" + AllTrim(Str(nRecCnt))) //"Excluindo registros não GH -- "
   If &(aDic[nForDic, 2])
    RecLock(aDic[nForDic, 1] + "UDIC", .F., .F.)
     DbDelete()
    MsUnLock()
   Else
    If nPosDel > 0 .And. lDeletado
     DbSelectArea("DELUDIC")
     If !DbSeek(aDel[nPosDel, 1] + &(aDel[nPosDel, 2]))
      RecLock("DELUDIC", .T.)
       DELUDIC->DICIONARIO := aDel[nPosDel, 1]
       DELUDIC->CHAVE      := &(aDel[nPosDel, 2])
       DELUDIC->COMPARA    := StrTran(aDel[nPosDel, 2], "UDIC", "")
      MsUnLock()
     EndIf 
     DbSelectArea(aDic[nForDic, 1] + "UDIC")
    EndIf 
   EndIf      
   DbSkip()
  End
  Pack
  DbCloseArea()
 Next
 
 If lDeletado
  DbSelectArea("DELUDIC")
  DbCloseArea()
 EndIf 
Return(Nil)

Static Function FS_OrdSx3(cSx3Arq)
 Local cAliasOld := Alias(), aArea := HS_SavArea({{"SX3", 0, 0}}), aSx3Padr := {}, aSx3User := {}
 Local nCpos := 0, nOrdem := 0
 
 DbSelectArea("SX3")
 DbSetOrder(1)                                
 DbSeek(cSx3Arq)
 While !Eof() .And. SX3->X3_ARQUIVO == cSx3Arq
  
  If SX3->X3_PROPRI == "U"
   aAdd(aSx3User, {SX3->X3_ARQUIVO, SX3->X3_ORDEM, SX3->X3_CAMPO})
  Else                                                                           
   aAdd(aSx3Padr, {SX3->X3_ARQUIVO, SX3->X3_ORDEM, SX3->X3_CAMPO})
  EndIf 
 
  DbSkip()
 End 
                              
 If Len(aSx3User) > 0 
  DbSelectArea("SX3")
  DbSetOrder(2)
  For nCpos := 1 To Len(aSx3Padr)
   If DbSeek(aSx3Padr[nCpos][3])
    RecLock("SX3", .F.)
     SX3->X3_ORDEM := StrZero(++nOrdem, Len(SX3->X3_ORDEM))
    MsUnLock()
   EndIf
  Next
  
  For nCpos := 1 To Len(aSx3User)
   If DbSeek(aSx3User[nCpos][3])
    RecLock("SX3", .F.)
     SX3->X3_ORDEM := StrZero(++nOrdem, Len(SX3->X3_ORDEM))
    MsUnLock()
   EndIf
  Next
 EndIf 
 
 HS_ResArea(aArea)
 DbSelectArea(cAliasOld)
Return(Nil)