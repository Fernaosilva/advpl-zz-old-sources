STATIC cSigaadv
STATIC cDiret
STATIC cDiret2
STATIC cDiret2
STATIC aResultado := {}

User Function GeraSxPls()
cDiret   := "\SXPLS\"            
cDiret2  := "\SXPLS"            
cDiret3  := "SXPLS\"            
cSigaadv := Upper(AllTrim(GetPvProfString( GetEnvServer(), "StartPath", "", GetADV97() )))  //Windows

If !File(cSIgaadv+cDiret2)
	makedir(cSigaadv+cDiret2)
EndIf

If ! MsgYesNo("Este programa exporta os arquivos SXS do modulo SIGAPLS para o diretorio "+cDiret+" a partir do "+cSigaadv+". Confirma a execucao ?")
   Return
Endif   

MsAguarde({|| Processa()}, "", "Processando...", .T.)

PLSCRIGEN(aResultado,{ {"Arquivo","@C",100} , {"Diretorio","@C",200 } }, "  Resumo da Geracao  ")

Static Function Processa()

MsProcTXT("Gerando SIX...")
ProcessMessage()
dbSelectArea("SIX")
dbClearFilter()
copy to &(cSigaadv+cDiret3+"SIXPLS.DBF") for substr(SIX->INDICE,1,1) = "B"
aadd(aResultado,{"SIXPLS.DBF",cSigaadv+cDiret3})

MsProcTXT("Gerando SX1...")
ProcessMessage()
dbSelectArea("SX1")
dbClearFilter()
copy to &(cSigaadv+cDiret3+"SX1PLS.DBF") for substr(SX1->X1_GRUPO,1,2) = "PL"
aadd(aResultado,{"SX1PLS.DBF",cSigaadv+cDiret3})

MsProcTXT("Gerando SX2...")
ProcessMessage()
dbSelectArea("SX2")
dbClearFilter()
copy to &(cSigaadv+cDiret3+"SX2PLS.DBF") for substr(SX2->X2_CHAVE,1,1) = "B"
aadd(aResultado,{"SX2PLS.DBF",cSigaadv+cDiret3})
MsProcTXT("Gerando SX3...")
ProcessMessage()

MsProcTXT("Gerando SX3...")
ProcessMessage()
dbSelectArea("SX3")
dbClearFilter()
copy to &(cSigaadv+cDiret3+"SX3PLS.DBF") for substr(SX3->X3_CAMPO,1,1) = "B" .and. substr(SX3->X3_CAMPO,4,1) = "_"
aadd(aResultado,{"SX3PLS.DBF",cSigaadv+cDiret3})
MsProcTXT("Gerando SX7...")
ProcessMessage()

MsProcTXT("Gerando SX7...")
ProcessMessage()
dbSelectArea("SX7")
dbClearFilter()
copy to &(cSigaadv+cDiret3+"SX7PLS.DBF") for substr(SX7->X7_CAMPO,1,1) = "B" .and. substr(SX7->X7_CAMPO,4,1) = "_"
aadd(aResultado,{"SX7PLS.DBF",cSigaadv+cDiret3})
MsProcTXT("Gerando SXA...")
ProcessMessage()

MsProcTXT("Gerando SXA...")
ProcessMessage()
dbSelectArea("SXA")
dbClearFilter()
copy to &(cSigaadv+cDiret3+"SXAPLS.DBF") for substr(SXA->XA_ALIAS,1,1) = "B"
aadd(aResultado,{"SXAPLS.DBF",cSigaadv+cDiret3})
MsProcTXT("Gerando SXB...")
ProcessMessage()

MsProcTXT("Gerando SXB...")
ProcessMessage()
dbSelectArea("SXB")
dbClearFilter()
copy to &(cSigaadv+cDiret3+"SXBPLS.DBF") for substr(SXB->XB_ALIAS,1,1) = "B" .and. ! SXB->XB_ALIAS $ "B00,B01,B02,B03,B04,B05,B06,B07,B08,B09,B10,B11,B12,B13,B14,B15,B16,B17,B18,B19,B1Q,B1q,B1R,B1S,BA1,BC1,BC2,BC3,BC4,BC5,BC6,BC7,BCO,BF1,BM2,BM5,BMS,BOX"
aadd(aResultado,{"SXBPLS.DBF",cSigaadv+cDiret3})
MsProcTXT("Gerando SX6...")
ProcessMessage()

MsProcTXT("Gerando SX6...")
ProcessMessage()
dbSelectArea("SX6")
dbClearFilter()
copy to &(cSigaadv+cDiret3+"SX6PLS.DBF") for ("MV_PL" $ SX6->X6_VAR) .And. ! Alltrim(SX6->X6_VAR) $ "MV_PLANPAR,MV_PLANTAG,MV_PLAPAD,MV_PLATAXP,MV_PLATCE"
aadd(aResultado,{"SX6PLS.DBF",cSigaadv+cDiret3})                             

MsProcTXT("Gerando Campos do ERP criados pelo SIGAPLSPLS...")
ProcessMessage()
dbSelectArea("SX3")
dbClearFilter()
copy to &(cSigaadv+cDiret3+"SX3ERP.DBF") for ValidaSX3(SX3->X3_CAMPO)
aadd(aResultado,{"SX3ERP.DBF",cSigaadv+cDiret3})


MsProcTXT("Gerando Indices do ERP criados pelo SIGAPLSPLS...")
ProcessMessage()
dbSelectArea("SIX")
dbClearFilter()
DbGoTop()
copy to &(cSigaadv+cDiret3+"SIXERP.DBF") for ValidaSIX(SIX->(INDICE+ORDEM))
aadd(aResultado,{"SIXERP.DBF",cSigaadv+cDiret3})


MsProcTXT("Gerando SX5...")
ProcessMessage()
dbSelectArea("SX5")
dbClearFilter()
DbGoTop()
copy to &(cSigaadv+cDiret3+"SX5PLS.DBF") for ;
( SX5->X5_TABELA == "00" .And. AllTrim(SX5->X5_CHAVE) $ "B2,B3,B4,B5,B7,B9,BB,BE,BF,BI,BN,BO,BP,BQ,BR,BY,BW" ) .Or. ;
( AllTrim(SX5->X5_TABELA) $ "B2,B3,B4,B5,B7,B9,BB,BE,BF,BI,BN,BO,BP,BQ,BR,BY,BW" )
aadd(aResultado,{"SX5PLS.DBF",cSigaadv+cDiret3})

Return



Static Function ValidaSX3(cCampo)
Local aCampos := {}

aadd(aCampos,"E1_MESBASE")
aadd(aCampos,"E1_ANOBASE")
aadd(aCampos,"E1_PLNUCOB")
aadd(aCampos,"E1_CODINT ")
aadd(aCampos,"E1_CODEMP ")
aadd(aCampos,"E1_TIPREG ")
aadd(aCampos,"E1_MATRIC ")
aadd(aCampos,"E1_PLCOEMP")
aadd(aCampos,"E1_PLTPCOE")
aadd(aCampos,"E1_CONEMP ")
aadd(aCampos,"E1_VERCON ")
aadd(aCampos,"E1_SUBCON ")
aadd(aCampos,"E1_VERSUB ")
aadd(aCampos,"E1_PLLOTE ")
aadd(aCampos,"E1_PLOPELT")
aadd(aCampos,"E1_CODRDA ")
aadd(aCampos,"E1_NUMCON ")
aadd(aCampos,"E2_ANOBASE")
aadd(aCampos,"E2_MESBASE")
aadd(aCampos,"E2_PLLOTE ")
aadd(aCampos,"E2_CODRDA ")
aadd(aCampos,"E2_PLNUCOB")
aadd(aCampos,"E2_CODINT ")
aadd(aCampos,"E2_CODEMP ")
aadd(aCampos,"E2_MATRIC ")
aadd(aCampos,"E2_TIPREG ")
aadd(aCampos,"E2_CONEMP ")
aadd(aCampos,"E2_VERCON ")
aadd(aCampos,"E2_SUBCON ")
aadd(aCampos,"E2_VERSUB ")
aadd(aCampos,"E2_PLOPELT")
aadd(aCampos,"E3_PREFIXO")
aadd(aCampos,"E3_PARCELA")
aadd(aCampos,"E3_TIPO   ")
aadd(aCampos,"E3_PRESE2 ")
aadd(aCampos,"E3_NUMSE2 ")
aadd(aCampos,"E3_PARSE2 ")
aadd(aCampos,"E3_TIPSE2 ")
aadd(aCampos,"E1_FORMREC")
aadd(aCampos,"E1_BCOCLI ")
aadd(aCampos,"E1_AGECLI ")
aadd(aCampos,"E1_CTACLI ")      
aadd(aCampos,"RC_PLNUCO ")      

Return(Ascan(aCampos,cCampo)>0)


Static Function ValidaSIX(cChave)
Local aIndices := {}

aadd(aIndices,"SE2A")
aadd(aIndices,"SE2C")

Return(Ascan(aIndices,cChave)>0)