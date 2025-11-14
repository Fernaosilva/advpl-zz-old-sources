#INCLUDE "PROTHEUS.CH"
#INCLUDE "JURA201D.CH"


//TIPO EXEC = 1 (EMISSÃO DE PRÉ)
//-------------------------------------------------------------------
/*/{Protheus.doc} JA201DCaso(oParams, cCodPre, cMoedPF, cCodFAd, cCodJun, cCodContr)

Rotina para Totalizar os Valores do Caso e Gravar na NX1.

@author David G. Fernandes
@since 19/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA201DCaso(oParams, cCodPre, cMoedPF, cCodFAd, cCodJun, cCodContr)
Local aRet         := {.T., "JA201DCaso"}
Local cQueryCaso   := ""
Local cQuery       := ""
Local aArea        := GetArea()
Local cQryRes      := GetNextAlias()
Local cQryRes2     := GetNextAlias()
Local lAtivNaoC    := SuperGetMV( 'MV_JURTS4',, .F. )

Local cNT0COD      := ""
Local cNT0TPDIV    := ""
Local nNT0VLRBAS   := 0
Local nNT0VTDIV    := 0
Local nVSOMACONT   := 0

Local cNX1TS       := ""
Local cNX1DESP     := ""
Local cNX1LANTA    := ""
Local CNX1CPART    := 0
Local CNX1CTPREL   := 0

//Comuns
Local dDataConv    := CToD('  /  /  ')
Local nVVALORTEMP  := 0
Local nVTAXA1      := 0
Local nVTAXA2      := 0

/* Variáveis para o cálculo do Time-Sheet */
Local cQueryTS     := ""
Local cQryResTS    := GetNextAlias()
Local cAMRec       := SubSTR(SuperGetMV( "MV_JRECTS",, "0000-00" ), 0,4) + SubSTR(SuperGetMV( "MV_JRECTS",, "0000-00" ), 6,2)
Local aRecTS       := {}
Local aConvLanc    := {}
Local nNUEVALOR    := 0
Local nNUEVALORH   := 0
Local cNUEMOEDA    := ""
Local nVSOMATS     := 0
Local nVSOMATSTAB  := 0
Local nVSOMATSVINC := 0
Local nNUECATEG    := ""

//Participante
Local cQueryPar    := ""
Local cQryResPar   := GetNextAlias()

Local nSequencia   := 0
Local nQuantNX2    := 0
Local nValorHora   := 0
Local cCodLTab     := ' '
Local cMoedaTS     := ' '
Local cPart        := ' '
Local cCateg       := ' '
Local nUTCli       := 0
Local nHrFracCli   := 0
Local nUTLanc      := 0
Local nHrFracL     := 0
Local nUTRev       := 0
Local nHrFracRev   := 0
Local cHoraMinC    := '0000:00'
Local cHoraMinL    := '0000:00'
Local cHoraMinR    := '0000:00'
Local nVlMoedaPre  := 0
Local nValorTabH   := 0

/* Variáveis para o cálculo da Despesa */
Local cQueryDP     := ""
Local cQryResDP    := GetNextAlias()
Local nVSOMADESP   := 0

Local cQueryLT     := ""
Local cQryResLT    := GetNextAlias()
Local nVSOMALTAB   := 0
Local nVSOMALTVINC := 0

Local cFatura      := ""
Local cEscr        := ""
Local cTEMTS       := ""
Local cTEMDP       := ""
Local cTEMLT       := ""
Local cTEMFX       := ""
Local cTEMFA       := ""
Local nContaTS     := 0
Local nContaDP     := 0
Local nContaTB     := 0
Local cContr       := ""
Local cSituac      := ""
Local nNVEDESPAD   := 0
Local nPDescLin    := 0
Local nVDescEsp    := 0
Local nPos         := 0
Local nPosCaso     := 0
Local aCasos       := {}
Local aCasosNew    := {}
Local nVDescLin    := 0
Local aTabVinc     := {{"",0}}
Local nCobMaior    := 0
Local cTSREV       := "2"
Local cDPREV       := "2"
Local cTBREV       := "2"

Local lTSData1    := .F.
Local lTSData2    := .F.
Local lDPData1    := .F.
Local lDPData2    := .F.
Local lLTData     := .F.
Local nI          := 0
Local aErrCaso    := {}
Local cRedac      := ''
Local cTpDesc     := ''
Local nPDescEsp   := 0
Local cTpHon      := ""
Local cCobH       := ""
Local cCobF       := ""
Local lVincTS     := .F.
Local cConvLT     := SuperGetMv( "MV_JCONVLT",,"1" )
Local cConvDS     := SuperGetMv( "MV_JCONVDS",,"1" )
Local cCodFImp    := ''
Local cTpExec     := ''

Local nTempoRev   := 0
Local cHoraRev    := ''
Local nUtTsRev    := 0

Local nDecTsCas   := 0
Local nDecValor   := 0
Local nDecValor1  := 0
Local nDecValHr   := 0
Local nDecParAdv  := 0
Local nDecParVlr  := 0
Local nDecDesp    := 0
Local nDecLTCas   := 0
Local nDecTab     := 0

Local cMoeNac     := SuperGetMv('MV_JMOENAC',,'01' )
Local aTotTpDp    := {}
Local nVlTpDesp   := 0
Local nTSCaso     := 0
Local nMaiorPar   := 0
Local nRecnoPar   := 0
Local nTotalPar   := 0

Local lRevisLD    := (SuperGetMV("MV_JREVILD",.F.,'2') == '1' ) //Controla a integracao da revisão de pré-fatura com o Legal Desk
Local aAtivid     := {}
Local cHoraNaoC   := Transform(PADL("0", tamSX3('NUE_HORAR')[1], '0'), PesqPict("NUE", "NUE_HORAR"))
Local lCpoCotac   := NUE->(ColumnPos('NUE_COTAC ')) > 0 //Proteção

Local lDespTrib   := NXC->(ColumnPos('NXC_VLREMB')) > 0
Local nVlDpTrib   := 0
Local nVlDpReemb  := 0
Local cEscrit     := ""

If oParams:GetTpExec() $ "3|4|5|MS"    //Minuta / Emissão de Fatura
	cFatura    := oParams:GetMarkFat()
	cEscr      := oParams:GetMarkEsc()
	nDecTsCas  := TamSX3('NXC_VLTS'  )[2]
	nDecDPCas  := TamSX3('NXC_VLDESP')[2]
	nDecLTCas  := TamSX3('NXC_VLTAB' )[2]

	nDecParAdv := TamSX3('NXD_VLADVG')[2]
	nDecParVlr := TamSX3('NXD_VLCORR')[2]

Else
	cFatura    := IIf(Empty(oParams:GetCodFatur()), Space(TamSX3('NXA_COD')[1])  , oParams:GetCodFatur() ) 
	cEscr      := IIf(Empty(oParams:GetCodEscr()) , Space(TamSX3('NXA_CESCR')[1]), oParams:GetCodEscr()  ) 
	nDecTsCas  := TamSX3('NX1_VTS'  )[2]
	nDecDPCas  := TamSX3('NX1_VDESP')[2]
	nDecLTCas  := TamSX3('NX1_VTAB' )[2]

	nDecParAdv := TamSX3('NX2_VLHTBH')[2]
	nDecParVlr := TamSX3('NX2_VALOR1')[2]
EndIf

nDecValor   := TamSX3('NUE_VALOR' )[2]
nDecValor1  := TamSX3('NUE_VALOR1')[2]
nDecValHr   := TamSX3('NUE_VALORH')[2]
nDecDesp    := TamSX3('NVY_VALOR' )[2]
nDecTab     := TamSX3('NV4_VLHFAT')[2]


If oParams:GetTpExec() $ "2|6"

	oParams:PtInternal("Emitindo - Totaliza Caso - Se for Reimpressão apaga anteriores")
	//Se for reimpressão apaga os anteriores e inclui novamente.

	NX2->(dbSetOrder(1))  //NX2_FILIAL+NX2_CPREFT+NX2_CPART+NX2_CCLIEN+NX2_CLOJA+NX2_CCONTR+NX2_CCASO+NX2_CODSEQ
	If NX2->(DbSeek( xFilial("NX2") +  cCodPre )  )
		While  ( NX2->(NX2_FILIAL + NX2_CPREFT) == xFilial("NX2") +  cCodPre )
			RecLock("NX2",.F., .F., .F., .T.)
			NX2->(DbDelete())
			NX2->(MsUnlock())
			NX2->(DbSkip())
		EndDo
	EndIf

	NX1->(dbSetOrder(1))  //NX1_FILIAL+NX1_CPREFT+NX1_CCLIEN+NX1_CLOJA+NX1_CCONTR+NX1_CCASO
	If NX1->(DbSeek( xFilial("NX1") +  cCodPre ) )
		While  ( NX1->(NX1_FILIAL + NX1_CPREFT) == xFilial("NX1") +  cCodPre )

			aadd(aCasos	, {NX1->(NX1_FILIAL+NX1_CPREFT+NX1_CCLIEN+NX1_CLOJA+NX1_CCONTR+NX1_CCASO), NX1->NX1_PDESCH, NX1->NX1_VLDESC,; //3
								NX1->NX1_REDAC, NX1->NX1_VDESCO, NX1->NX1_TSREV, NX1->NX1_DSPREV, NX1->NX1_TABREV, NX1->NX1_CPART, NX1->NX1_PCDESC } ) //10

			If !(oParams:GetTpExec() $ "2|6") //CH8229 - não apaga a NX1 quando refizer a pré-fatura
				RecLock("NX1",.F., .F., .F., .T.)
				NX1->(DbDelete())
				NX1->(MsUnlock())
			EndIf

			NX1->(DbSkip())
		EndDo
	EndIf

	If oParams:GetTpExec() == "2"
		J201DCotPag(cCodPre, oParams:GetDEmi() )  //Insere as cotações dos pagadores com base na data de emissão
		J201DAtuCot(cCodPre, oParams:GetDEmi() )  //Atualiza as cotações da pré com base na data de emissão
	EndIf

EndIf


If Empty(cCodFAd)

	If oParams:GetTpExec() == "1"

		// Query dos Casos
		cQueryCaso := " SELECT NT0.NT0_CESCR CCESC, NT0.NT0_COD CCONTR, A.CCLIEN, A.CLOJA, A.CCASO,  "+CRLF
		cQueryCaso +=            " NT0.NT0_VALDIV VALDIV, NT0.NT0_TPVDIV TPVDIV, NT0.NT0_VLRBAS VLRBAS, "+CRLF
		cQueryCaso +=            " MIN(CASE WHEN NRA.NRA_COBRAH = '1' THEN  A.TEMTS ELSE '2' END) TEMTS, "+CRLF
		cQueryCaso +=            " MIN(CASE WHEN NT0.NT0_DESPES = '1' THEN  A.TEMDP ELSE '2' END) TEMDP, "+CRLF
		cQueryCaso +=            " MIN(CASE WHEN NT0.NT0_SERTAB = '1' THEN  A.TEMLT ELSE '2' END) TEMLT, "+CRLF
		cQueryCaso +=            " MIN(A.TEMFX) TEMFX, "+CRLF
		cQueryCaso +=            " MIN(A.TEMFA) TEMFA  "+CRLF
		cQueryCaso +=     " FROM "+CRLF
		cQueryCaso +=     " ( "+CRLF
		cQueryCaso +=       " SELECT NUE.NUE_CCLIEN CCLIEN, NUE.NUE_CLOJA CLOJA, NUE.NUE_CCASO CCASO, "+CRLF
		cQueryCaso +=       " '1' TEMTS, "+CRLF
		cQueryCaso +=       " '2' TEMDP, "+CRLF
		cQueryCaso +=       " '2' TEMLT, "+CRLF
		cQueryCaso +=       " '2' TEMFX, "+CRLF
		cQueryCaso +=       " '2' TEMFA  "+CRLF
		cQueryCaso +=       " FROM " + RetSqlName("NUE") + " NUE "+CRLF
		cQueryCaso +=       " WHERE NUE.NUE_FILIAL = '" + xFilial("NUE") +"' "+CRLF

		If oParams:GetSituac() <> "1"
			cQueryCaso +=   " AND NUE.NUE_CPREFT = '" + cCodPre +"' "+CRLF
		Else //Conferencia
			cQueryCaso +=   " AND EXISTS ( SELECT NW0a.R_E_C_N_O_ "+CRLF
			cQueryCaso +=                   " FROM " + RetSqlName("NW0") + " NW0a "+CRLF
			cQueryCaso +=                   " WHERE NW0a.NW0_FILIAL = '" + xFilial("NW0") +"' "+CRLF
			cQueryCaso +=                     " AND NW0a.NW0_PRECNF = '" + cCodPre +"' "+CRLF
			cQueryCaso +=                     " AND NW0a.NW0_SITUAC = '1' "+CRLF
			cQueryCaso +=                     " AND NW0a.NW0_CANC = '2' "+CRLF
			cQueryCaso +=                     " AND NW0a.D_E_L_E_T_ = ' ' "+CRLF
			cQueryCaso +=                     " AND NW0a.NW0_CTS = NUE.NUE_COD "+CRLF
			cQueryCaso +=                ")"+CRLF
		EndIF
		cQueryCaso +=       " AND NUE.D_E_L_E_T_ = ' ' "+CRLF
		cQueryCaso += " UNION ALL "+CRLF
		cQueryCaso += " SELECT	NV4.NV4_CCLIEN CCLIEN, NV4.NV4_CLOJA CLOJA, NV4.NV4_CCASO CCASO, "+CRLF
		cQueryCaso +=                " '2' TEMTS, "+CRLF
		cQueryCaso +=                " '2' TEMDP, "+CRLF
		cQueryCaso +=                " '1' TEMLT, "+CRLF
		cQueryCaso +=                " '2' TEMFX, "+CRLF
		cQueryCaso +=                " '2' TEMFA  "+CRLF
		cQueryCaso +=        " FROM " + RetSqlName("NV4") + " NV4 "+CRLF
		cQueryCaso +=        " WHERE NV4.NV4_FILIAL = '" + xFilial("NV4") +"' "+CRLF
		IF  oParams:GetSituac() <> "1"
			cQueryCaso +=      " AND NV4.NV4_CPREFT = '" + cCodPre +"' "+CRLF
		Else
			cQueryCaso +=      " AND EXISTS ( SELECT NW4a.R_E_C_N_O_ "+CRLF
			cQueryCaso +=                   " FROM " + RetSqlName("NW4") + " NW4a "+CRLF
			cQueryCaso +=                   " WHERE NW4a.NW4_FILIAL = '" + xFilial("NW4") +"' "+CRLF
			cQueryCaso +=                     " AND NW4a.NW4_PRECNF = '" + cCodPre +"' "+CRLF
			cQueryCaso +=                     " AND NW4a.NW4_SITUAC = '1' "+CRLF
			cQueryCaso +=                     " AND NW4a.NW4_CANC = '2' "+CRLF
			cQueryCaso +=                     " AND NW4a.D_E_L_E_T_ = ' ' "+CRLF
			cQueryCaso +=                     " AND NW4a.NW4_CLTAB  = NV4.NV4_COD "+CRLF
			cQueryCaso +=                  ")"+CRLF
		EndIf
		cQueryCaso +=         " AND NV4.D_E_L_E_T_ = ' ' "+CRLF
		cQueryCaso += " UNION ALL "+CRLF
		cQueryCaso += " SELECT NVY.NVY_CCLIEN CCLIEN, NVY.NVY_CLOJA CLOJA, NVY.NVY_CCASO CCASO, "+CRLF
		cQueryCaso +=                " '2' TEMTS, "+CRLF
		cQueryCaso +=                " '1' TEMDP, "+CRLF
		cQueryCaso +=                " '2' TEMLT, "+CRLF
		cQueryCaso +=                " '2' TEMFX,  "+CRLF
		cQueryCaso +=                " '2' TEMFA  "+CRLF
		cQueryCaso +=          " FROM " + RetSqlName("NVY") + " NVY "+CRLF
		cQueryCaso +=          " WHERE NVY.NVY_FILIAL = '" + xFilial("NVY") +"' "+CRLF
		IF oParams:GetSituac() <> "1"
			cQueryCaso +=        " AND NVY.NVY_CPREFT = '" + cCodPre +"' "+CRLF
		Else
			cQueryCaso	+=        " AND EXISTS ( SELECT NVZa.R_E_C_N_O_ "+CRLF
			cQueryCaso	+=                     " FROM " + RetSqlName("NVZ") + " NVZa "+CRLF
			cQueryCaso	+=                     " WHERE NVZa.NVZ_FILIAL = '" + xFilial("NVZ") +"' "+CRLF
			cQueryCaso	+=                       " AND NVZa.NVZ_PRECNF = '" + cCodPre +"' "+CRLF
			cQueryCaso	+=                       " AND NVZa.NVZ_SITUAC = '1' "+CRLF
			cQueryCaso	+=                       " AND NVZa.NVZ_CANC   = '2' "+CRLF
			cQueryCaso	+=                       " AND NVZa.D_E_L_E_T_ = ' ' "+CRLF
			cQueryCaso	+=                       " AND NVZa.NVZ_CDESP  = NVY.NVY_COD "+CRLF
			cQueryCaso	+=                     ")"+CRLF
			cQueryCaso	+=        "	AND	NVY.D_E_L_E_T_	= ' ' "+CRLF
		EndIf

		// Incluir os casos dos contratos quando for PF de Fixo
		cQueryCaso	+= " UNION ALL "+CRLF
		cQueryCaso	+= " SELECT NUT.NUT_CCLIEN CCLIEN, NUT.NUT_CLOJA CLOJA, NUT.NUT_CCASO CCASO, "+CRLF
		cQueryCaso	+=                " '2' TEMTS, "+CRLF
		cQueryCaso	+=                " '2' TEMDP, "+CRLF
		cQueryCaso	+=                " '2' TEMLT, "+CRLF
		cQueryCaso	+=                " '1' TEMFX,  "+CRLF
		cQueryCaso	+=                " '2' TEMFA  "+CRLF
		cQueryCaso	+=         " FROM " + RetSqlName("NUT") + " NUT "+CRLF
		cQueryCaso	+=         " WHERE NUT.NUT_FILIAL = '" + xFilial("NUT") +"' "+CRLF
		cQueryCaso	+=         "   AND EXISTS ( SELECT NT1a.R_E_C_N_O_ "+CRLF
		cQueryCaso	+=                        " FROM " + RetSqlName("NT1") + " NT1a "+CRLF
		cQueryCaso	+=                        " WHERE NT1a.NT1_FILIAL = '" + xFilial("NT1") +"' "+CRLF
		IF oParams:GetSituac() <> "1"
			cQueryCaso	+=                      " AND NT1a.NT1_CPREFT = '" + cCodPre +"' "+CRLF
		Else
			cQueryCaso	+=                      " AND EXISTS ( SELECT NWEa.R_E_C_N_O_ "+CRLF
			cQueryCaso	+=                                    " FROM " + RetSqlName("NWE") + " NWEa "+CRLF
			cQueryCaso	+=                                    " WHERE NWEa.NWE_FILIAL = '" + xFilial("NWE") +"' "+CRLF
			cQueryCaso	+=                                      " AND NWEa.NWE_PRECNF = '" + cCodPre +"' "+CRLF
			cQueryCaso	+=                                      " AND NWEa.NWE_SITUAC = '1' "+CRLF
			cQueryCaso	+=                                      " AND NWEa.NWE_CANC   = '2' "+CRLF
			cQueryCaso	+=                                      " AND NWEa.D_E_L_E_T_ = ' ' "+CRLF
			cQueryCaso	+=                                      " AND NWEa.NWE_CFIXO  = NT1a.NT1_SEQUEN "+CRLF
			cQueryCaso	+=                                   ") "+CRLF
		EndIF
		cQueryCaso	+=                          " AND NT1a.D_E_L_E_T_ = ' ' "+CRLF
		cQueryCaso	+=                          " AND NT1a.NT1_CCONTR = NUT.NUT_CCONTR "+CRLF
		cQueryCaso	+=                       " ) "+CRLF
		cQueryCaso	+=           " AND NUT.D_E_L_E_T_ = ' ' "+CRLF

		cQueryCaso	+=     " ) A,  " + CRLF
		cQueryCaso	+=     " " + RetSqlName("NT0") + " NT0, " + CRLF
		cQueryCaso	+=     " " + RetSqlName("NUT") + " NUT, " + CRLF
		cQueryCaso	+=     " " + RetSqlName("NRA") + " NRA " + CRLF
		cQueryCaso	+=     " WHERE NUT.NUT_FILIAL = '" + xFilial("NUT") +"' "+CRLF
		cQueryCaso	+=       " AND NT0.NT0_FILIAL = '" + xFilial("NT0") +"' "+CRLF
		cQueryCaso	+=       " AND NRA.NRA_FILIAL = '" + xFilial("NRA") +"' "+CRLF
		cQueryCaso	+=       " AND NUT.NUT_CCLIEN = A.CCLIEN "+CRLF
		cQueryCaso	+=       " AND NUT.NUT_CLOJA = A.CLOJA "+CRLF
		cQueryCaso	+=       " AND NUT.NUT_CCASO = A.CCASO "+CRLF
		cQueryCaso	+=       " AND NUT.NUT_CCONTR = NT0.NT0_COD "+CRLF
		cQueryCaso	+=       " AND NRA.NRA_COD = NT0.NT0_CTPHON "+CRLF
		If (Empty(cCodFAd) .AND. !Empty(cCodContr)) .AND. Empty(cCodJun)
			cQueryCaso +=   " AND NUT.NUT_CCONTR  = '" + cCodContr +"' "+CRLF
		EndIf
		cQueryCaso	+=   " AND ((A.TEMTS = '1' AND A.TEMTS = NRA.NRA_COBRAH) "+CRLF
		cQueryCaso	+=            " OR (A.TEMDP = '1' AND A.TEMDP = NT0.NT0_DESPES) "+CRLF
		cQueryCaso	+=            " OR (A.TEMLT = '1' AND A.TEMLT = NT0.NT0_SERTAB) "+CRLF
		cQueryCaso	+=       " OR (A.TEMFX = '1' AND A.TEMFX = NRA.NRA_COBRAF))"+CRLF
		cQueryCaso	+=       " AND NT0.NT0_ATIVO = '1' "+CRLF
		cQueryCaso	+=       " AND NT0.D_E_L_E_T_ = ' ' "+CRLF
		cQueryCaso	+=       " AND NUT.D_E_L_E_T_ = ' ' "+CRLF
		cQueryCaso	+=       " AND NRA.D_E_L_E_T_ = ' ' "+CRLF
		cQueryCaso	+= " GROUP BY NT0.NT0_CESCR, NT0.NT0_COD, A.CCLIEN, A.CLOJA, A.CCASO,  "+CRLF
		cQueryCaso	+=          " NT0.NT0_VALDIV, NT0.NT0_TPVDIV, NT0.NT0_VLRBAS,"+CRLF
		cQueryCaso	+=          " NT0.NT0_DESPES, NT0.NT0_SERTAB, NRA.NRA_COBRAH, NRA.NRA_COBRAF "+CRLF

	ElseIf oParams:GetTpExec() $ "2|3|4|5|6|MS"  //CH8229 - Refaz a pré-fatura com base na NX1 para conservar os casos da mesma.

		If !Empty(cCodPre)
			cQueryCaso	:= " SELECT NT0.NT0_CESCR CCESC, NT0.NT0_COD CCONTR, NX1.NX1_CCLIEN CCLIEN , NX1.NX1_CLOJA CLOJA, NX1.NX1_CCASO CCASO, "+CRLF
			cQueryCaso	+=       " NT0.NT0_VALDIV VALDIV, NT0.NT0_TPVDIV TPVDIV, NT0.NT0_VLRBAS VLRBAS, "+CRLF
			cQueryCaso	+=       " NX1.NX1_TS TEMTS, "+CRLF
			cQueryCaso	+=       " NX1.NX1_DESP TEMDP, "+CRLF
			cQueryCaso	+=       " NX1.NX1_LANTAB TEMLT, "+CRLF
			cQueryCaso	+=       " (CASE WHEN ( SELECT COUNT(NT1a.R_E_C_N_O_)  "+CRLF
			cQueryCaso	+=                        " FROM " + RetSqlName("NT1") + " NT1a, "+CRLF
			cQueryCaso	+=                              " " + RetSqlName("NWE") + " NWEa "+CRLF
			cQueryCaso	+=                        " WHERE NT1a.NT1_FILIAL = '" + xFilial("NT1") +"' "+CRLF
			cQueryCaso	+=                          " AND NWEa.NWE_FILIAL = '" + xFilial("NWE") +"' "+CRLF
			cQueryCaso	+=                          " AND NT1a.NT1_CCONTR = NT0.NT0_COD "+CRLF
			cQueryCaso	+=                          " AND NWEa.NWE_CFIXO  = NT1a.NT1_SEQUEN "+CRLF
			If oParams:GetTpExec() $ "2|6" // Pré
				cQueryCaso	+=                      " AND NWEa.NWE_PRECNF = '" + cCodPre +"' "+CRLF
				cQueryCaso	+=                      " AND NWEa.NWE_SITUAC = '1' "+CRLF
			Else //Fatura / Minuta Fatura / Minuta Pré
				cQueryCaso	+=                      " AND NWEa.NWE_CFATUR = '" + cFatura +"' "+CRLF
				cQueryCaso	+=                      " AND NWEa.NWE_CESCR  = '" + cEscr +"' "+CRLF
				cQueryCaso	+=                      " AND NWEa.NWE_SITUAC = '4' "+CRLF
			EndIf
			cQueryCaso +=                          " AND NWEa.NWE_CANC   = '2' "+CRLF
			cQueryCaso +=                          " AND NWEa.D_E_L_E_T_ = ' ' "+CRLF
			cQueryCaso +=                          " AND NT1a.D_E_L_E_T_ = ' ' "+CRLF
			cQueryCaso +=                       " ) >= 1 "+CRLF
			cQueryCaso +=           " THEN '1' ELSE '2' END) TEMFX,"+CRLF
			cQueryCaso +=       " '2' TEMFA  "+CRLF
			cQueryCaso +=       " FROM " + RetSqlName("NX1") + " NX1, "+CRLF
			cQueryCaso +=             " "+ RetSqlName("NT0") + " NT0 " + CRLF
			cQueryCaso +=       " WHERE NX1.NX1_FILIAL	= '" + xFilial("NX1") +"' "+CRLF
			cQueryCaso +=       " AND NT0.NT0_FILIAL	= '" + xFilial("NT0") +"' "+CRLF
			cQueryCaso +=       " AND NX1.NX1_CCONTR = NT0.NT0_COD "+CRLF
			If (Empty(cCodFAd) .AND. !Empty(cCodContr)) .AND. Empty(cCodJun)
				cQueryCaso +=   " AND NT0.NT0_COD = '" + cCodContr +"' "+CRLF
			EndIf
			cQueryCaso	+=       " AND NX1.NX1_CPREFT = '" + cCodPre +"' "+CRLF
			cQueryCaso	+=       " AND NT0.D_E_L_E_T_ = ' ' "+CRLF
			cQueryCaso	+=       " AND NX1.D_E_L_E_T_ = ' ' "+CRLF
		Else //Faura de Fixo

			cQueryCaso	:= " SELECT NT0.NT0_CESCR CCESC, NT0.NT0_COD CCONTR, NUT.NUT_CCLIEN CCLIEN, NUT.NUT_CLOJA CLOJA, NUT.NUT_CCASO CCASO, "+CRLF
			cQueryCaso	+=   	 " NT0.NT0_VALDIV VALDIV, NT0.NT0_TPVDIV TPVDIV, NT0.NT0_VLRBAS VLRBAS, "+CRLF
			cQueryCaso	+=                " '2' TEMTS, "+CRLF
			cQueryCaso	+=                " '2' TEMDP, "+CRLF
			cQueryCaso	+=                " '2' TEMLT, "+CRLF
			cQueryCaso	+=                " '1' TEMFX,  "+CRLF
			cQueryCaso	+=                " '2' TEMFA  "+CRLF
			cQueryCaso	+=      " FROM " + RetSqlName("NT0") + " NT0, " + CRLF
			cQueryCaso	+=            " " + RetSqlName("NUT") + " NUT, "+CRLF
			cQueryCaso	+=            " " + RetSqlName("NRA") + " NRA " + CRLF
			cQueryCaso	+=         " WHERE NT0.NT0_FILIAL = '" + xFilial("NT0") +"' "+CRLF
			cQueryCaso	+=           " AND NUT.NUT_FILIAL = '" + xFilial("NUT") +"' "+CRLF
			cQueryCaso	+=           " AND NRA.NRA_FILIAL = '" + xFilial("NRA") +"' "+CRLF
			cQueryCaso	+=           " AND NUT.NUT_CCONTR = NT0.NT0_COD "+CRLF
			cQueryCaso	+=           " AND NRA.NRA_COD  = NT0.NT0_CTPHON "+CRLF
			cQueryCaso	+=           " AND NRA.NRA_COBRAF = '1' "+CRLF
			cQueryCaso	+=           " AND EXISTS ( SELECT NT1a.R_E_C_N_O_ "+CRLF
			cQueryCaso	+=                           " FROM " + RetSqlName("NT1") + " NT1a, "+CRLF
			cQueryCaso	+=                                " " + RetSqlName("NWE") + " NWEa "+CRLF
			cQueryCaso	+=                                  " WHERE NT1a.NT1_FILIAL = '" + xFilial("NT1") +"' "+CRLF
			cQueryCaso	+=                                  " AND NWEa.NWE_FILIAL = '" + xFilial("NWE") +"' "+CRLF
			cQueryCaso	+=                                  " AND NWEa.NWE_CFATUR = '" + cFatura +"' "+CRLF
			cQueryCaso	+=                                  " AND NWEa.NWE_CESCR  = '" + cEscr +"' "+CRLF
			cQueryCaso	+=                                  " AND NT1a.NT1_CCONTR = NUT.NUT_CCONTR "+CRLF
			cQueryCaso	+=                                  " AND NWEa.NWE_CFIXO  = NT1a.NT1_SEQUEN "+CRLF
			cQueryCaso	+=                                  " AND NWEa.NWE_SITUAC = '4' "+CRLF
			cQueryCaso	+=                                  " AND NWEa.NWE_CANC   = '2' "+CRLF
			cQueryCaso	+=                                  " AND NWEa.D_E_L_E_T_ = ' ' "+CRLF
			cQueryCaso	+=                                  " AND NT1a.D_E_L_E_T_ = ' ' "+CRLF
			cQueryCaso	+=                        " ) "+CRLF
			If (Empty(cCodFAd) .AND. !Empty(cCodContr)) .AND. Empty(cCodJun)
				cQueryCaso	+=   " AND NT0.NT0_COD = '" + cCodContr +"' "+CRLF
			EndIf
			cQueryCaso	+=           " AND NT0.D_E_L_E_T_ = ' ' "+CRLF
			cQueryCaso	+=           " AND NUT.D_E_L_E_T_ = ' ' "+CRLF
			cQueryCaso	+=           " AND NRA.D_E_L_E_T_ = ' ' "+CRLF
			cQueryCaso	+= " GROUP BY NT0.NT0_CESCR, NT0.NT0_COD, NUT.NUT_CCLIEN, NUT.NUT_CLOJA, NUT.NUT_CCASO, "+CRLF
			cQueryCaso	+=          " NT0.NT0_VALDIV, NT0.NT0_TPVDIV, NT0.NT0_VLRBAS, "+CRLF
			cQueryCaso	+=          " NT0.NT0_DESPES, NT0.NT0_SERTAB, NRA.NRA_COBRAH, NRA.NRA_COBRAF "+CRLF

		EndIf
	EndIf

Else
	// Query dos Casos - Fatura Adicional
	cQueryCaso := " SELECT NVV.NVV_CESCR CCESC, NVV.NVV_CCONTR CCONTR, NVW.NVW_CCLIEN CCLIEN, NVW.NVW_CLOJA CLOJA, NVW.NVW_CCASO CCASO, "+CRLF
	cQueryCaso +=        " 0 VALDIV, '' TPVDIV, 0 VLRBAS, "+CRLF
	cQueryCaso +=       " MIN(NVV.NVV_TRATS) TEMTS, "+CRLF
	cQueryCaso +=       " MIN(NVV.NVV_TRALT) TEMLT, "+CRLF

	cQueryCaso +=         " CASE WHEN NVW.NVW_VALORD > 0 THEN '1' ELSE "+CRLF
	cQueryCaso +=         " (CASE WHEN NVV.NVV_TRADSP = '1' AND (SELECT COUNT(NVY.R_E_C_N_O_) "+CRLF //Verifica se existe despesa para emitir no caso da FA
	cQueryCaso +=                      " FROM " + RetSqlName("NVY") + " NVY "+CRLF
	cQueryCaso +=                      " WHERE NVY.NVY_FILIAL = '" + xFilial("NVY") +"' "+CRLF

	IF ( oParams:GetTpExec() $ "1|2|6" .AND. oParams:GetSituac() != "1" ) // Emissão de Pré / Reemissão de Pré
		cQueryCaso +=                  " AND NVY.NVY_CPREFT = '" + cCodPre +"' "+CRLF
	Else
		cQueryCaso +=                  " AND EXISTS ( SELECT NVY.R_E_C_N_O_ "+CRLF
		cQueryCaso +=                                " FROM " + RetSqlName("NVZ") + " NVZ  "+CRLF
		cQueryCaso +=                                " WHERE NVZ.NVZ_FILIAL = '" + xFilial("NVZ") +"' "+CRLF
		cQueryCaso +=                                  " AND NVZ.NVZ_CDESP = NVY.NVY_COD "+CRLF
		cQueryCaso +=                                  " AND NVZ.NVZ_CANC = '2' "+CRLF
		If oParams:GetTpExec() $ "1" .AND. oParams:GetSituac() == "1" //Conferência de Pré
			cQueryCaso +=                               " AND NVZ.NVZ_PRECNF = '" + cCodPre +"' "+CRLF
			cQueryCaso +=                               " AND NVZ.NVZ_SITUAC = '1' "+CRLF
		Else //Fatura / Minuta Fatura / Minuta Pré
			cQueryCaso +=                               " AND NVZ.NVZ_CFATUR = '" + cFatura +"' "+CRLF
			cQueryCaso +=                               " AND NVZ.NVZ_CESCR = '" + cEscr +"' "+CRLF
			cQueryCaso +=                               " AND NVZ.NVZ_SITUAC = '4' "+CRLF
		EndIf
		cQueryCaso +=                                  " AND NVZ.D_E_L_E_T_ = ' ' )"+CRLF
	EndIf
	cQueryCaso +=                     " AND NVY.NVY_CCLIEN = NVW.NVW_CCLIEN "+CRLF
	cQueryCaso +=                     " AND NVY.NVY_CLOJA = NVW.NVW_CLOJA "+CRLF
	cQueryCaso +=                     " AND NVY.NVY_CCASO = NVW.NVW_CCASO "+CRLF
	cQueryCaso +=                     " AND NVY.D_E_L_E_T_ = ' ' "+CRLF
	cQueryCaso +=                     " ) > 0 THEN '1' ELSE '2' END) "+CRLF
	cQueryCaso +=    " END TEMDP, "+CRLF
	cQueryCaso +=       " '2' TEMFX,"+CRLF
	cQueryCaso +=       " '1' TEMFA, "+CRLF

	cQueryCaso +=       " NVW.NVW_VALORH," + CRLF
	cQueryCaso +=       " NVW.NVW_VALORD," + CRLF

	If lDespTrib
		cQueryCaso +=       " NVW.NVW_VALDTR," + CRLF
	EndIf

	cQueryCaso +=       " NVW.NVW_VALORT," + CRLF
	cQueryCaso +=       " NVV.NVV_CMOE1," + CRLF
	cQueryCaso +=       " NVV.NVV_CMOE2," + CRLF
	cQueryCaso +=       " NVV.NVV_CMOE4," + CRLF
	cQueryCaso +=       " NVV.NVV_VALORH," + CRLF
	cQueryCaso +=       " NVV.NVV_VALORD," + CRLF
	If lDespTrib
		cQueryCaso +=       " NVV.NVV_VALDTR," + CRLF
	EndIf
	cQueryCaso +=       " NVV.NVV_VALORT," + CRLF
	cQueryCaso +=       " NVV.NVV_DSPCAS," + CRLF
	cQueryCaso +=       " NVV.NVV_TPRAT " + CRLF

	cQueryCaso +=   " FROM " + RetSqlName("NVV") + " NVV, "+CRLF
	cQueryCaso +=        " " + RetSqlName("NVW") + " NVW "+CRLF

	cQueryCaso +=   " WHERE NVW.NVW_FILIAL = '" + xFilial("NVW") +"' "+CRLF
	cQueryCaso +=     " AND NVV.NVV_FILIAL = '" + xFilial("NVV") +"' "+CRLF
	IF ( oParams:GetTpExec() $ "1|6" .AND. oParams:GetSituac() != "1" )// Emissão de Pré / Reemissão de Pré
		cQueryCaso +=  " AND NVV.NVV_CPREFT = '" + cCodPre +"' "+CRLF
	Else
		cQueryCaso +=  " AND EXISTS ( SELECT NWD.R_E_C_N_O_ "+CRLF
		cQueryCaso +=               " FROM " + RetSqlName("NWD") + " NWD "+CRLF
		cQueryCaso +=              " WHERE NWD.NWD_FILIAL = '" + xFilial("NWD") +"' "+CRLF
		If oParams:GetTpExec() $ "1|2" //Conferência de Pré
			cQueryCaso +=            " AND NWD.NWD_PRECNF = '" + cCodPre +"' "+CRLF
			cQueryCaso +=            " AND NWD.NWD_SITUAC = '1' "+CRLF
		Else //Fatura / Minuta Fatura / Minuta Pré
			cQueryCaso +=            " AND NWD.NWD_CFATUR = '" + cFatura +"' "+CRLF
			cQueryCaso +=            " AND NWD.NWD_CESCR = '" + cEscr +"' "+CRLF
			cQueryCaso +=            " AND NWD.NWD_SITUAC = '4' "+CRLF
		EndIf
		cQueryCaso +=                " AND NWD.NWD_CANC = '2' "+CRLF
		cQueryCaso +=                " AND NWD.D_E_L_E_T_ = ' ' "+CRLF
		cQueryCaso +=                " AND NWD.NWD_CFTADC = NVV.NVV_COD "+CRLF
		cQueryCaso +=              " ) "+CRLF
	EndIF
	cQueryCaso +=     " AND NVV.NVV_COD = NVW.NVW_CODFAD "+CRLF
	cQueryCaso +=     " AND NVV.D_E_L_E_T_ = ' ' "+CRLF
	cQueryCaso +=     " AND NVW.D_E_L_E_T_ = ' ' "+CRLF
	cQueryCaso +=     " GROUP BY NVV.NVV_CESCR, NVV.NVV_CCONTR, NVW.NVW_CCLIEN, NVW.NVW_CLOJA, NVW.NVW_CCASO, "+CRLF
	cQueryCaso +=              " NVV.NVV_DSPCAS, NVV.NVV_TRADSP, NVW.NVW_VALORD, NVW.NVW_VALORH, NVW.NVW_VALORT, "+CRLF
	cQueryCaso +=              " NVV.NVV_CMOE1, NVV.NVV_CMOE2, NVV.NVV_CMOE4, NVV.NVV_VALORH, NVV.NVV_VALORD, "+CRLF
	If lDespTrib
		cQueryCaso += " NVW.NVW_VALDTR, NVV.NVV_VALDTR, "
	EndIf
	cQueryCaso +=              " NVV.NVV_VALORT, NVV.NVV_TPRAT  "+CRLF
EndIf


oParams:PtInternal("Emitindo - Totaliza Caso - Abrir Query")
cQueryCaso := ChangeQuery(cQueryCaso, .F.)
DbCommitAll() // Para efetivar a alteração no banco de dados (não impacta no rollback da trasação)
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQueryCaso ), cQryRes, .T., .F. )

If !(cQryRes)->(EOF())
	oParams:PtInternal("Emitindo - Totaliza Caso - Abrir Query (Abriu)")
	While !(cQryRes)->(EOF())
		aRet         := {.F., "JA201DCaso"}
		//comuns
		nVVALORTEMP  := 0
		//Time-Sheet
		nVSOMATS     := 0
		nVSOMATSTAB  := 0
		nVSOMACONT   := 0
		nVSOMATSVINC := 0

		//Acerto no Participante
		nTSCaso      := 0
		nMaiorPar    := 0
		nRecnoPar    := 0
		nTotalPar    := 0

		//Despesas
		nVSOMADESP   := 0
		nVlDpTrib    := 0
		nVlDpReemb   := 0
		
		//Tabelado
		nVSOMALTAB   := 0
		nVSOMALTVINC := 0

		cNT0COD      := (cQryRes)->CCONTR
		cEscrit      := (cQryRes)->CCESC
		cNT0TPDIV    := (cQryRes)->TPVDIV
		nNT0VLRBAS   := (cQryRes)->VLRBAS
		nNT0VTDIV    := (cQryRes)->VALDIV

		cCCLIEN      := (cQryRes)->CCLIEN
		cCLOJA       := (cQryRes)->CLOJA
		cCCASO       := (cQryRes)->CCASO

		cTEMTS       := AllTrim((cQryRes)->TEMTS) //Tratamento para banco POSTGRES
		cTEMDP       := AllTrim((cQryRes)->TEMDP)
		cTEMLT       := AllTrim((cQryRes)->TEMLT)

		cTEMFX       := AllTrim((cQryRes)->TEMFX)
		cTEMFA       := AllTrim((cQryRes)->TEMFA)

		lTSData1     := .F.
		lTSData2     := .F.

		lDPData1     := .F.
		lDPData2     := .F.

		lLTData      := .F.

		nPosCaso     := 0
		nPos         := 0

		//Verifica Tipo de Divisão do Contrato
		If cNT0TPDIV == "2" .AND. nNT0VLRBAS == 0
			nVSOMACONT := nVSOMACONT + nNT0VTDIV
		EndIf

		//NRA_COBRAF, NRA_COBRAH, NRA_NCOBRA
		cTpHon  := JurGetDados("NT0",1,xFilial("NT0")+cNT0COD, "NT0_CTPHON")
		cCobH   := JurGetDados("NRA",1,xFilial("NRA")+cTpHon, "NRA_COBRAH")
		cCobF   := JurGetDados("NRA",1,xFilial("NRA")+cTpHon, "NRA_COBRAF")
		lVincTS := J201DVinc(cCCLIEN, cCLOJA, cCCASO, cNT0COD, cCodJun)

		If cTEMTS == "1" .OR. lVincTS
			// Seleciona Time-Sheets

			cQueryTS := "	SELECT NUE.R_E_C_N_O_ RECNONUE, NUE.NUE_COD, NUE.NUE_TEMPOR, NUE.NUE_VALORH, NUE.NUE_VALOR,  "+CRLF
			cQueryTS +=        " NUE.NUE_CMOEDA, NUE.NUE_CLTAB, NUE.NUE_DATATS, NUE.NUE_ANOMES, NRC.NRC_TEMPOZ, NUE_CATIVI, "+CRLF
			cQueryTS +=        " NUE.NUE_CCATEG, NUE.NUE_TEMPOL, NUE.NUE_CPART1, NUE.NUE_DATATS, NUE.NUE_HORAR, NUE.NUE_UTR, "+CRLF
			cQueryTS +=        " NUE.NUE_CPART2, NUE.NUE_CCLIEN, NUE.NUE_CLOJA, NUE.NUE_CCASO, NUE.NUE_ANOMES, NUE.NUE_COBRAR "+CRLF
			cQueryTS +=   " FROM " + RetSqlName("NUE") + " NUE  "+CRLF
			cQueryTS +=        " INNER JOIN " + RetSqlName("NRC") + " NRC  ON (NRC.NRC_FILIAL = '" + xFilial("NRC") +"' AND "+CRLF
			cQueryTS +=                                                              " NRC.NRC_COD = NUE.NUE_CATIVI AND "+CRLF
			cQueryTS +=                                                              " NRC.D_E_L_E_T_ = ' ') "+CRLF

			If ( oParams:GetTpExec() $ "1|2|6" .AND. oParams:GetSituac() <> "1" )  // Emissão de Pré / Reemissão de Pré
				//
			Else
				cQueryTS +=       " INNER JOIN " + RetSqlName("NW0") + " NW0A ON (NW0A.NW0_FILIAL = '" + xFilial("NW0") + "' AND "+CRLF
				cQueryTS +=                                           " NW0A.NW0_CTS = NUE.NUE_COD AND "+CRLF
				If oParams:GetTpExec() $ "1" .AND. oParams:GetSituac() == "1"  //Conferência de Pré
					cQueryTS +=                                           " NW0A.NW0_PRECNF = '" + cCodPre +"' AND "+CRLF
					cQueryTS +=                                           " NW0A.NW0_SITUAC = '1' AND "+CRLF
				Else //Fatura / Minuta Fatura / Minuta Pré
					cQueryTS +=                                           " NW0A.NW0_CFATUR = '" + cFatura +"' AND "+CRLF
					cQueryTS +=                                           " NW0A.NW0_CESCR  = '" + cEscr +"' AND "+CRLF
					cQueryTS +=                                           " NW0A.NW0_SITUAC = '4' AND "+CRLF
				EndIf
				cQueryTS +=                                           " NW0A.NW0_CANC = '2' AND "+CRLF
				cQueryTS +=                                           " NW0A.D_E_L_E_T_ = ' ') "+CRLF
			EndIF
			cQueryTS += " WHERE NUE.NUE_FILIAL = '" + xFilial("NUE") +"' "+CRLF
			If !lAtivNaoC
				cQueryTS += " AND NRC.NRC_TEMPOZ = '1' "+CRLF
			EndIf
			If ( oParams:GetTpExec() $ "1|2|6" .AND. oParams:GetSituac() <> "1" )  // Emissão de Pré / Reemissão de Pré
				cQueryTS += " AND NUE.NUE_CPREFT = '" + cCodPre +"' "+CRLF
			EndIf
			cQueryTS +=     " AND NUE.NUE_CCLIEN = '" + cCCLIEN +"' "+CRLF
			cQueryTS +=     " AND NUE.NUE_CLOJA = '" + cCLOJA  +"' "+CRLF
			cQueryTS +=     " AND NUE.NUE_CCASO = '" + cCCASO  +"' "+CRLF
			cQueryTS +=     " AND NUE.D_E_L_E_T_ = ' ' "+CRLF

			oParams:PtInternal("Emitindo - Totaliza Caso - Abrir Query TS")
			cQueryTS := ChangeQuery(cQueryTS, .F.)
			DbCommitAll() // Para efetivar a alteração no banco de dados (não impacta no rollback da trasação)
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQueryTS ), cQryResTS, .T., .F. )

			oParams:PtInternal("Emitindo - Totaliza Caso - Abrir Query TS(Abriu)")

			lTSData1 := !(cQryResTS)->(EOF())
			nContaTS := 0

			While !(cQryResTS)->(EOF())
				nContaTS += 1

				oParams:PtInternal("Emitindo - Totaliza Caso - Abrir Query TS(Abriu) "+AllTrim(Str(nContaTS)))

				If lAtivNaoC

					If !J201DAtivC((cQryResTS)->NUE_CATIVI, aAtivid)
						nTempoRev := 0
						cHoraRev  := cHoraNaoC
						nUtTsRev  := 0
					Else
						nTempoRev := (cQryResTS)->NUE_TEMPOR
						cHoraRev  := (cQryResTS)->NUE_HORAR
						nUtTsRev  := (cQryResTS)->NUE_UTR
					EndIF
				Else
					nTempoRev := (cQryResTS)->NUE_TEMPOR
					cHoraRev  := (cQryResTS)->NUE_HORAR
					nUtTsRev  := (cQryResTS)->NUE_UTR
				EndIf

				oParams:PtInternal("Emitindo - Totaliza Caso - Abrir Query TS(Abriu) "+AllTrim(Str(nContaTS))+" - Recalcula")
				//Recalcula o Time-Sheet
				If (oParams:GetTpExec() == "1" .AND.  (cQryResTS)->NUE_ANOMES >= cAMRec)
					aRecTS := JURA200((cQryResTS)->NUE_COD, (cQryResTS)->NUE_CPART2, (cQryResTS)->NUE_CCLIEN, (cQryResTS)->NUE_CLOJA, (cQryResTS)->NUE_CCASO, (cQryResTS)->NUE_ANOMES)
					nNUEVALORH := Round(aRecTS[2], nDecValHr)
					cNUEMOEDA  := aRecTS[1]
					nNUECATEG  := aRecTS[3]
					nNUEVALOR  := Round(nNUEVALORH * nTempoRev, nDecValor)
				Else
					nNUEVALORH := (cQryResTS)->NUE_VALORH
					cNUEMOEDA  := (cQryResTS)->NUE_CMOEDA
					nNUEVALOR  := Iif(nUtTsRev > 0, (cQryResTS)->NUE_VALOR, 0)
					nNUECATEG  := (cQryResTS)->NUE_CCATEG

					If Empty(nNUECATEG)
						aRecTS    := JURA200((cQryResTS)->NUE_COD, (cQryResTS)->NUE_CPART2, (cQryResTS)->NUE_CCLIEN, (cQryResTS)->NUE_CLOJA, (cQryResTS)->NUE_CCASO, (cQryResTS)->NUE_ANOMES)
						nNUECATEG := aRecTS[3]
					EndIf
				EndIf

				oParams:PtInternal("Emitindo - Totaliza Caso - Abrir Query TS(Abriu) "+AllTrim(Str(nContaTS))+" - Verif. Cotação")

				// Verifica cotação do Time-Sheets
				aConvLanc   := JA201FConv(cMoedPF, cNUEMOEDA, nNUEVALOR, oParams:GetTpExec(), oParams:GetDEmi(), oParams:GetCFilaImpr(), cCodPre )
				nVVALORTEMP := Round(aConvLanc[1], nDecValor1)
				nVTAXA1     := aConvLanc[2] // Moeda da condição (TS)
				nVTAXA2     := aConvLanc[3] // Moeda da pré

				oParams:PtInternal("Emitindo - Totaliza Caso - Abrir Query TS(Abriu) "+AllTrim(Str(nContaTS))+" - Separa valor á Serv. Tab Vinc")
				// Separar o valor correspondente à Serviços Tabelados Vinculados
				If (cQryResTS)->NUE_COBRAR == "1"
					If Empty((cQryResTS)->NUE_CLTAB)
						nVSOMATS    := nVSOMATS + nVVALORTEMP //Não arredonda para nao perder a precisão das 8 casas decimais
					Else
						nVSOMATSTAB := nVSOMATSTAB + nVVALORTEMP

						nPos := aScan( aTabVinc, { | ax | ax[1] == (cQryResTS)->NUE_CLTAB } )

						If nPos > 0
							aTabVinc[nPos][2] := aTabVinc[nPos][2] + nVVALORTEMP
						Else
							aAdd(aTabVinc,{(cQryResTS)->NUE_CLTAB, nVVALORTEMP})   //guarda os valores do TS para verificar com o seu respectivo tabelado
						EndIf
					EndIf
				EndIf

				oParams:PtInternal("Emitindo - Totaliza Caso - Abrir Query TS(Abriu) "+AllTrim(Str(nContaTS))+" - Atualizar o Valor do TS / Moeda da Pré (NUE_VALOR1 / NUE_CMOED1)")

				//Atualizar o Valor do TS / Moeda da Pré (NUE_VALOR1 / NUE_CMOED1)
				NUE->(DbGoto((cQryResTS)->RECNONUE))
				If RecLock("NUE",.F., .F., .F., .T.)
					NUE->NUE_TEMPOR    := nTempoRev
					NUE->NUE_HORAR     := cHoraRev
					NUE->NUE_UTR       := nUtTsRev
					NUE->NUE_CMOEDA    := cNUEMOEDA
					NUE->NUE_VALOR     := nNUEVALOR
					NUE->NUE_VALORH    := nNUEVALORH
					NUE->NUE_VALOR1    := nVVALORTEMP
					NUE->NUE_CMOED1    := cMoedPF
					NUE->NUE_COTAC1    := nVTAXA1
					NUE->NUE_COTAC2    := nVTAXA2
					If lCpoCotac
						NUE->NUE_COTAC := JurCotac(nVTAXA1, nVTAXA2)
					EndIf
					NUE->NUE_CCATEG    := nNUECATEG
					NUE->NUE_ANOMES    := SubSTR((cQryResTS)->NUE_DATATS , 1, 6)
					NUE->(MsUnlock())
					NUE->(DbCommit())
				EndIf

				oParams:PtInternal("Emitindo - Totaliza Caso - Abrir Query TS(Abriu) "+AllTrim(Str(nContaTS))+" - Atualizar a Cotação na NW0")
				//Atualizar a Cotação na NW0
				//Se for Emissão, insere na NW0, se for conferência, atualiza
				If ( oParams:GetTpExec() $ "1" .AND. oParams:GetSituac() <> "1" )   //   Emissão de pré
					RecLock("NW0",.T.)
					NW0->NW0_FILIAL    := xFilial("NW0")
					NW0->NW0_CTS       := (cQryResTS)->NUE_COD
					NW0->NW0_SITUAC    := "1"
					NW0->NW0_PRECNF    := cCodPre
					NW0->NW0_CANC      := "2"
					NW0->NW0_CODUSR    := oParams:GetCodUser()
					NW0->NW0_COTAC1    := nVTAXA1
					NW0->NW0_COTAC2    := nVTAXA2
					If lCpoCotac
						NW0->NW0_COTAC := JurCotac(nVTAXA1, nVTAXA2)
					EndIf
					NW0->NW0_CCLIEN    := cCCLIEN
					NW0->NW0_CLOJA     := cCLOJA
					NW0->NW0_CCASO     := cCCASO
					NW0->NW0_CPART1    := (cQryResTS)->NUE_CPART1
					NW0->NW0_TEMPOL    := (cQryResTS)->NUE_TEMPOL
					NW0->NW0_TEMPOR    := (cQryResTS)->NUE_TEMPOR
					NW0->NW0_VALORH    := (cQryResTS)->NUE_VALORH
					NW0->NW0_CMOEDA    := (cQryResTS)->NUE_CMOEDA
					NW0->NW0_DATATS    := StoD((cQryResTS)->NUE_DATATS)
					NW0->(MsUnlock())
					NW0->(DbCommit())
				Else  //Emissão de Conferência de pré / Reemissão de pré / Emissão de Fatura / Minuta de Fatura / Minuta de pré
					If oParams:GetTpExec() $ "3|4|5|MS"// Minutas / Fatura
						cSituac := "4"
					Else
						cSituac := "1"
					EndIf
					NW0->(DbSetOrder(1)) //  NW0_FILIAL+NW0_CTS+NW0_SITUAC+NW0_PRECNF+NW0_CFATUR+NW0_CESCR+NW0_CWO
					If (NW0->(MsSeek( xFilial("NW0") + (cQryResTS)->NUE_COD + cSituac + cCodPre + cFatura + cEscr ) ))
						RecLock("NW0",.F., .F., .F., .T.)
						NW0->NW0_COTAC1    := nVTAXA1
						NW0->NW0_COTAC2    := nVTAXA2
						If lCpoCotac
							NW0->NW0_COTAC := JurCotac(nVTAXA1, nVTAXA2)
						EndIf
						NW0->NW0_CCLIEN    := cCCLIEN
						NW0->NW0_CLOJA     := cCLOJA
						NW0->NW0_CCASO     := cCCASO
						NW0->NW0_CPART1    := (cQryResTS)->NUE_CPART1
						NW0->NW0_TEMPOL    := (cQryResTS)->NUE_TEMPOL
						NW0->NW0_TEMPOR    := (cQryResTS)->NUE_TEMPOR
						NW0->NW0_VALORH    := (cQryResTS)->NUE_VALORH
						NW0->NW0_CMOEDA    := (cQryResTS)->NUE_CMOEDA
						NW0->NW0_DATATS    := StoD((cQryResTS)->NUE_DATATS)
						NW0->(MsUnlock())
						NW0->(DbCommit())

					EndIf
				EndIf

				//Grava na fila de sincronização
				If !lRevisLD
					J170GRAVA("NUE", xFilial("NUE") + (cQryResTS)->NUE_COD, "4")
				EndIf

				IF ( oParams:GetTpExec() $ "1" .AND. oParams:GetSituac() <> "1" ) // Emissão de pré
					oParams:PtInternal("Emitindo - Totaliza Caso - Abrir Query TS(Abriu) - Atualizar a Cotação na NXR")
				EndIf

				J201DCotac(cCodPre, cNUEMOEDA, nVTAXA1 )

				(cQryResTS)->(DbSkip())

			EndDo
			(cQryResTS)->(DbCloseArea())

			// Totaliza Advg -- se tiver TS vinculado, totaliza.
			If (nContaTS > 0) .Or. oParams:GetTsZero()

				cQueryPar := " SELECT NUE.NUE_CPART2, NUE.NUE_CCATEG, "+CRLF
				cQueryPar +=        " NUE.NUE_CCLIEN, NUE.NUE_CLOJA,  "+CRLF
				cQueryPar +=        " NUE.NUE_CCASO, NRC.NRC_PART, SUM(CASE WHEN NUE.NUE_COBRAR = '2' THEN 0 ELSE NUE_UTL END) NUE_UTL, "+CRLF

				cQueryPar +=        " SUM(NUE.NUE_TEMPOL) NUE_TEMPOL, "+CRLF
				cQueryPar +=        " SUM(NUE.NUE_UTR) NUE_UTR, "+CRLF
				cQueryPar +=        " SUM(NUE.NUE_TEMPOR) NUE_TEMPOR, "+CRLF
				cQueryPar +=        " SUM(NUE.NUE_VALOR) NUE_VALOR, "+CRLF
				cQueryPar +=        " SUM(NUE.NUE_VALOR1) NUE_VALOR1, "+CRLF
				cQueryPar +=        " NUE.NUE_VALORH, NUE.NUE_CLTAB, NUE.NUE_CMOEDA, NUE.NUE_COBRAR  "+CRLF
				cQueryPar +=  " FROM " + RetSqlName("NRC") + " NRC   "+CRLF
				cQueryPar +=       " INNER JOIN "+ RetSqlName("NUE") + " NUE  ON (NUE.NUE_FILIAL = '" + xFilial("NUE") +"' AND "+CRLF
				cQueryPar +=                                                            " NUE.NUE_CATIVI = NRC.NRC_COD AND "+CRLF
				cQueryPar +=                                                            " NUE.NUE_CCLIEN = '" + cCCLIEN +"' AND "+CRLF
				cQueryPar +=                                                            " NUE.NUE_CLOJA = '" + cCLOJA  +"' AND "+CRLF
				cQueryPar +=                                                            " NUE.NUE_CCASO = '" + cCCASO  +"' AND "+CRLF
				If !oParams:GetTsZero()
					cQueryPar +=                                                            " NUE.NUE_CMOEDA > '" + Space(TamSx3('NUE_CMOEDA')[1]) +"' AND "+CRLF
				EndIf
				cQueryPar +=                                                            " NUE.D_E_L_E_T_ = ' ') "+CRLF
				IF ( oParams:GetTpExec() $ "1|2|6" .AND. oParams:GetSituac() <> "1" )  // Emissão de Pré / Reemissão de Pré
					//
				Else
					cQueryPar +=   " INNER JOIN "+ RetSqlName("NW0") + " NW0a  ON (NW0a.NW0_FILIAL = '" + xFilial("NW0") +"' AND "+CRLF
					cQueryPar +=                                                              " NW0a.NW0_CTS = NUE.NUE_COD AND "+CRLF
					cQueryPar +=                                                              " NW0a.NW0_CANC = '2' AND "+CRLF
					If oParams:GetTpExec() $ "1" .AND. oParams:GetSituac() = "1"  //Conferência de Pré
						cQueryPar +=                                                              " NW0a.NW0_PRECNF	= '" + cCodPre +"' AND "+CRLF
						cQueryPar +=                                                              " NW0a.NW0_SITUAC = '1' AND "+CRLF
					Else //Fatura / Minuta Fatura / Minuta Pré
						cQueryPar +=                                                              " NW0a.NW0_CFATUR = '" + cFatura +"' AND "+CRLF
						cQueryPar +=                                                              " NW0a.NW0_CESCR = '" + cEscr +"' AND "+CRLF
						cQueryPar +=                                                              " NW0a.NW0_SITUAC = '4' AND "+CRLF
					EndIf
					cQueryPar +=                                                              " NW0a.D_E_L_E_T_ = ' ' )"+CRLF
				EndIf
				If !oParams:GetTsZero()
					cQueryPar +=       " LEFT OUTER JOIN "+ RetSqlName("NV0") + " NV0 (NOLOCK) ON (NV0.NV0_FILIAL = '" + xFilial("NV0") +"' AND "+CRLF
					cQueryPar +=                                                             " NV0.NV0_CCLIEN = NUE.NUE_CCLIEN AND "+CRLF
					cQueryPar +=                                                             " NV0.NV0_CLOJA = NUE.NUE_CLOJA AND "+CRLF
					cQueryPar +=                                                             " NV0.NV0_CCASO = NUE.NUE_CCASO AND "+CRLF
					cQueryPar +=                                                             " NV0.NV0_CPART = NUE.NUE_CPART2 AND "+CRLF
					cQueryPar +=                                                             " NUE.NUE_ANOMES BETWEEN NV0.NV0_AMINI AND  "+CRLF
					cQueryPar +=                                                                           " (CASE WHEN NV0.NV0_AMFIM = '"+ Space(TamSx3('NV0_AMFIM')[1])+"' THEN  "+CRLF
					cQueryPar +=                                                                                 " '"+ SubString(DtoS(Date()),1,6) +"' ELSE  "+CRLF
					cQueryPar +=                                                                                 " NV0.NV0_AMFIM END) AND "+CRLF
					cQueryPar +=                                                             " NV0.D_E_L_E_T_ = ' ') "+CRLF
				EndIf
				cQueryPar += " WHERE NRC.NRC_FILIAL = '" + xFilial("NRC") +"' "+CRLF
				If !lAtivNaoC
					cQueryPar +=   " AND NRC.NRC_TEMPOZ = '1' "+CRLF
				EndIf
				IF ( oParams:GetTpExec() $ "1|2|6" .AND. oParams:GetSituac() <> "1" )  // Emissão de Pré / Reemissão de Pré
					cQueryPar += " AND NUE.NUE_CPREFT = '" + cCodPre +"' "+CRLF
				EndIF
				cQueryPar +=   " AND NRC.D_E_L_E_T_ = ' ' "+CRLF
				cQueryPar += " GROUP BY NUE.NUE_CPART2, NUE.NUE_CCATEG, NUE.NUE_CCLIEN, NUE.NUE_CLOJA,  "+CRLF
				cQueryPar +=          " NUE.NUE_CCASO, NRC.NRC_PART, NUE.NUE_VALORH, NUE.NUE_CLTAB, NUE.NUE_CMOEDA, NUE.NUE_COBRAR "+CRLF
				cQueryPar += " ORDER BY NUE.NUE_CPART2, NUE.NUE_CCATEG, NUE.NUE_CCLIEN, NUE.NUE_CLOJA,  "+CRLF
				cQueryPar +=          " NUE.NUE_CCASO, NUE.NUE_VALORH, NUE.NUE_CLTAB, NUE.NUE_CMOEDA, NUE.NUE_COBRAR "+CRLF


				oParams:PtInternal("Emitindo - Totaliza Caso - Abrir Query TS(Abriu) "+AllTrim(Str(nContaTS))+" - Totaliza Advg")

				cQueryPar := ChangeQuery(cQueryPar, .F.)
				DbCommitAll() // Para efetivar a alteração no banco de dados (não impacta no rollback da trasação)
				dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQueryPar ), cQryResPar, .T., .F. )

				oParams:PtInternal("Emitindo - Totaliza Caso - Abrir Query TS(Abriu) "+AllTrim(Str(nContaTS))+" - Totaliza Advg(Abriu)")

				nQuantNX2  := 0
				nTSCaso    := 0
				nSequencia := 0
				nQuantNX2  := 0
				nValorHora := 0
				cCodLTab   := ' '
				cMoedaTS   := ' '
				cPart      := ' '
				cCateg     := ' '
				nUTCli     := 0
				nHrFracCli := 0
				nUTLanc    := 0
				nHrFracL   := 0
				nUTRev     := 0
				nHrFracRev := 0
				cHoraMinC  := '0000:00'
				cHoraMinL  := '0000:00'
				cHoraMinR  := '0000:00'

				lTSData2   := !(cQryResPar)->(EOF())

				While !(cQryResPar)->(EOF())
					If (cQryResPar)->NUE_COBRAR == "1"

						oParams:PtInternal("Emitindo - Totaliza Caso - Abrir Query TS(Abriu) "+AllTrim(Str(nContaTS))+" - Totaliza Advg - Mesmo part. com valor hora dif.")

						// Verificar se há o mesmo participante com valores hora diferentes e incrementar a sequência
						If (nQuantNX2 == 0)

							nSequencia  := 1
							nValorHora  := Round((cQryResPar)->NUE_VALORH, nDecValHr)
							cCodLTab    := (cQryResPar)->NUE_CLTAB
							cPart       := (cQryResPar)->NUE_CPART2
							cCateg      := (cQryResPar)->NUE_CCATEG
							cMoedaTS    := (cQryResPar)->NUE_CMOEDA
							nVlMoedaPre := 0
							nValorTabH  := 0
						EndIf

						nQuantNX2 := nQuantNX2 + 1

						oParams:PtInternal("Emitindo - Totaliza Caso - Abrir Query TS(Abriu) "+AllTrim(Str(nContaTS))+" - Totaliza Advg - Part. dif. com Vl hora dif.")

						//Se for part diferente ou com vlHora diferente, insere o anterior
						If ( nValorHora <> Round( (cQryResPar)->NUE_VALORH, nDecValHr) .OR. ;
								cCodLTab <> (cQryResPar)->NUE_CLTAB .OR. ;
								cPart <> (cQryResPar)->NUE_CPART2 .OR. ;
								cCateg <> (cQryResPar)->NUE_CCATEG .OR. ;
								cMoedaTS <> (cQryResPar)->NUE_CMOEDA ;
								) .AND. ( nQuantNX2 > 0 )

							If oParams:GetTpExec() $ "1|2|6" //Emissão / Reemissão de pré-Fatura ou conferência

								oParams:PtInternal("Emitindo - Totaliza Caso - Abrir Query TS(Abriu) "+AllTrim(Str(nContaTS))+" - Totaliza Advg - Part. dif. com Vl hora dif. - Insere na NX2")

								//Insere na NX2 e atualiza as variáveis

								RecLock("NX2",.T.)
								NX2->NX2_FILIAL  := xFilial("NX2")
								NX2->NX2_CPREFT  := cCodPre
								NX2->NX2_CPART   := cPart
								NX2->NX2_CCATEG  := cCateg
								NX2->NX2_CCLIEN  := cCCLIEN
								NX2->NX2_CLOJA   := cCLOJA
								NX2->NX2_CCONTR  := cNT0COD
								NX2->NX2_CCASO   := cCCASO
								NX2->NX2_UTCLI   := nUTCli
								NX2->NX2_HRCLI   := PADL(cHoraMinC, tamSX3('NX2_HRCLI')[1], '0')   //cHoraMinC	//0000:00
								NX2->NX2_HFCLI   := nHrFracCli
								NX2->NX2_UTLANC  := nUTLanc
								NX2->NX2_HRLANC  := PADL(cHoraMinL, tamSX3('NX2_HRLANC')[1], '0')  //cHoraMinL	//0000:00
								NX2->NX2_HFLANC  := nHrFracL
								NX2->NX2_UTR     := nUTRev
								NX2->NX2_HORAR   := PADL(cHoraMinR, tamSX3('NX2_HORAR')[1], '0')  //cHoraMinR	//0000:00
								NX2->NX2_TEMPOR  := nHrFracRev
								NX2->NX2_VALORH  := nValorHora
								NX2->NX2_VALOR1  := Round(nVlMoedaPre, nDecParVlr)
								NX2->NX2_CMOTBH  := cMoedaTS
								NX2->NX2_VLHTBH  := Round(nValorTabH , nDecParAdv)
								NX2->NX2_CLTAB   := cCodLTab
								NX2->NX2_CMOPRE  := cMoedPF
								NX2->NX2_CODSEQ  := PADL(AllTrim(str(nSequencia)), tamSX3('NX2_CODSEQ')[1], '0')
								NX2->(MsUnlock())
								NX2->(DbCommit())

								If NX2->NX2_VALOR1 > nMaiorPar
									nMaiorPar := NX2->NX2_VALOR1
									nRecnoPar := NX2->(Recno())
								EndIf

							Else

								oParams:PtInternal("Emitindo - Totaliza Caso - Abrir Query TS(Abriu) "+AllTrim(Str(nContaTS))+" - Totaliza Advg - Insere na NXD")

								RecLock("NXD",.T.)
								NXD->NXD_FILIAL  := xFilial("NXD")
								NXD->NXD_CFATUR  := cFatura
								NXD->NXD_CESCR   := cEscr
								NXD->NXD_CPART   := cPart
								NXD->NXD_CCATEG  := cCateg
								NXD->NXD_CCLIEN  := cCCLIEN
								NXD->NXD_CLOJA   := cCLOJA
								NXD->NXD_CCONTR  := cNT0COD
								NXD->NXD_CCASO   := cCCASO
								NXD->NXD_UTCLI   := nUTCli
								NXD->NXD_HRCLI   := PADL(cHoraMinC, tamSX3('NXD_HRCLI')[1], '0')
								NXD->NXD_HFCLI   := nHrFracCli
								NXD->NXD_UTLANC  := nUTLanc
								NXD->NXD_HRLANC  := PADL(cHoraMinL, tamSX3('NXD_HRLANC')[1], '0')
								NXD->NXD_HFLANC  := nHrFracL
								NXD->NXD_UTREV   := nUTRev
								NXD->NXD_HRREV   := PADL(cHoraMinR, tamSX3('NXD_HRREV')[1], '0')
								NXD->NXD_HFREV   := nHrFracRev
								NXD->NXD_VLHORA  := nValorHora
								NXD->NXD_VLCORR  := Round(nVlMoedaPre, nDecParVlr)
								NXD->NXD_CMOEDT  := cMoedaTS
								NXD->NXD_VLADVG  := Round(nValorTabH, nDecParAdv)
								NXD->NXD_CODTAB  := cCodLTab
								NXD->NXD_CMOEDF  := cMoedPF
								NXD->NXD_DESCTO  := 0
								NXD->NXD_CSEQ    := PADL(AllTrim(str(nSequencia)), tamSX3('NXD_CSEQ')[1], '0')
								NXD->(MsUnlock())
								NXD->(DbCommit())

								If NXD->NXD_VLCORR > nMaiorPar
									nMaiorPar := NXD->NXD_VLCORR
									nRecnoPar := NXD->(Recno())
								EndIf

							EndIf

							nSequencia  := nSequencia + 1
							nValorHora  := Round( (cQryResPar)->NUE_VALORH ,nDecValHr)
							cCodLTab    := (cQryResPar)->NUE_CLTAB
							nVlMoedaPre := 0
							nValorTabH  := 0
							nUTCli      := 0
							nHrFracCli  := 0
							nUTLanc     := 0
							nHrFracL    := 0
							nUTRev      := 0
							nHrFracRev  := 0
							cHoraMinC   := '0000:00'
							cHoraMinL   := '0000:00'
							cHoraMinR   := '0000:00'

						EndIf
						If ( nValorHora <> Round( (cQryResPar)->NUE_VALORH ,nDecValHr) .OR. ;
								cCodLTab <> (cQryResPar)->NUE_CLTAB .OR. ;
								cPart <> (cQryResPar)->NUE_CPART2 .OR. ;
								cCateg <> (cQryResPar)->NUE_CCATEG .OR. ;
								cMoedaTS <> (cQryResPar)->NUE_CMOEDA ;
								)

							If (cPart <> (cQryResPar)->NUE_CPART2 )
								nSequencia := 1
							EndIF
							nValorHora := Round( (cQryResPar)->NUE_VALORH ,nDecValHr)
							cCodLTab   := (cQryResPar)->NUE_CLTAB
							cPart      := (cQryResPar)->NUE_CPART2
							cCateg     := (cQryResPar)->NUE_CCATEG
							cMoedaTS   := (cQryResPar)->NUE_CMOEDA

						EndIf

						nVlMoedaPre := nVlMoedaPre  + (cQryResPar)->NUE_VALOR1
						nValorTabH  := nValorTabH   + (cQryResPar)->NUE_VALOR

						//Verifica se a atividade possui participação do cliente para acumular as horas alteráveis
						If (cQryResPar)->NRC_PART == '1'
							nUTCli      := nUTCli      + (cQryResPar)->NUE_UTR
							nHrFracCli  := nHrFracCli  + (cQryResPar)->NUE_TEMPOR
						Else
							nUTLanc     := nUTLanc     + (cQryResPar)->NUE_UTL
							nHrFracL    := nHrFracL    + (cQryResPar)->NUE_TEMPOL
							nUTRev      := nUTRev      + (cQryResPar)->NUE_UTR
							nHrFracRev  := nHrFracRev  + (cQryResPar)->NUE_TEMPOR
						EndIf

						//Converte os Tempos em 0000:00
						If nHrFracCli > 0
							cHoraMinC := JURA144C1(2, 3, str(nHrFracCli))
						EndIf


						If nHrFracL > 0
							cHoraMinL := JURA144C1(2, 3, str(nHrFracL))
						EndIf

						If nHrFracRev > 0
							cHoraMinR := JURA144C1(2, 3, str(nHrFracRev))
						EndIf

						If Empty((cQryResPar)->NUE_CLTAB)
							nTSCaso := nTSCaso + (cQryResPar)->NUE_VALOR1 //Acumula o total do valor de TimeSheet Cobravel para verificão de arredondanemnto
						EndIf
					EndIf

					nVSOMATSVINC := nVSOMATSVINC + (cQryResPar)->NUE_VALOR1 //Variável para possibilitar a somatória de todos os TSs vinculados, inclusive não cobráveis

					(cQryResPar)->(DbSkip())
				EndDo

				If nQuantNX2 > 0
					If oParams:GetTpExec() $ "1|2|6" //Emissão de Pré-Fatura ou conferência

						oParams:PtInternal("Emitindo - Totaliza Caso - Abrir Query TS(Abriu) "+AllTrim(Str(nContaTS))+" - Totaliza Advg - Insere na NX2")

						RecLock("NX2",.T.)
						NX2->NX2_FILIAL := xFilial("NX2")
						NX2->NX2_CPREFT := cCodPre
						NX2->NX2_CPART  := cPart
						NX2->NX2_CCATEG := cCateg
						NX2->NX2_CCLIEN := cCCLIEN
						NX2->NX2_CLOJA  := cCLOJA
						NX2->NX2_CCONTR := cNT0COD
						NX2->NX2_CCASO  := cCCASO
						NX2->NX2_UTCLI  := nUTCli
						NX2->NX2_HRCLI  := PADL(cHoraMinC, tamSX3('NX2_HRCLI')[1], '0')   //cHoraMinC	//0000:00
						NX2->NX2_HFCLI  := nHrFracCli
						NX2->NX2_UTLANC := nUTLanc
						NX2->NX2_HRLANC := PADL(cHoraMinL, tamSX3('NX2_HRLANC')[1], '0')  //cHoraMinL	//0000:00
						NX2->NX2_HFLANC := nHrFracL
						NX2->NX2_UTR    := nUTRev
						NX2->NX2_HORAR  := PADL(cHoraMinR, tamSX3('NX2_HORAR')[1], '0')  //cHoraMinR	//0000:00
						NX2->NX2_TEMPOR := nHrFracRev
						NX2->NX2_VALORH := nValorHora
						NX2->NX2_VALOR1 := Round(nVlMoedaPre, nDecParVlr)
						NX2->NX2_CMOTBH := cMoedaTS
						NX2->NX2_VLHTBH := Round(nValorTabH, nDecParAdv)
						NX2->NX2_CLTAB  := cCodLTab
						NX2->NX2_CMOPRE := cMoedPF
						NX2->NX2_CODSEQ := PADL(AllTrim(str(nSequencia)), tamSX3('NX2_CODSEQ')[1], '0')

						NX2->(MsUnlock() )
						NX2->(DbCommit())

						If NX2->NX2_VALOR1 > nMaiorPar
							nMaiorPar := NX2->NX2_VALOR1
							nRecnoPar := NX2->(Recno())
						EndIf
					Else

						oParams:PtInternal("Emitindo - Totaliza Caso - Abrir Query TS(Abriu) "+AllTrim(Str(nContaTS))+" - Totaliza Advg - Insere na NXD")

						RecLock("NXD",.T.)
						NXD->NXD_FILIAL := xFilial("NXD")
						NXD->NXD_CFATUR := cFatura
						NXD->NXD_CESCR  := cEscr
						NXD->NXD_CPART  := cPart
						NXD->NXD_CCATEG := cCateg
						NXD->NXD_CCLIEN := cCCLIEN
						NXD->NXD_CLOJA  := cCLOJA
						NXD->NXD_CCONTR := cNT0COD
						NXD->NXD_CCASO  := cCCASO
						NXD->NXD_UTCLI  := nUTCli
						NXD->NXD_HRCLI  := PADL(cHoraMinC, tamSX3('NX2_HRCLI')[1], '0')   //cHoraMinC	//0000:00
						NXD->NXD_HFCLI  := nHrFracCli
						NXD->NXD_UTLANC := nUTLanc
						NXD->NXD_HRLANC := PADL(cHoraMinL, tamSX3('NX2_HRLANC')[1], '0')  //cHoraMinL	//0000:00
						NXD->NXD_HFLANC := nHrFracL
						NXD->NXD_UTREV  := nUTRev
						NXD->NXD_HRREV  := PADL(cHoraMinR, tamSX3('NX2_HORAR')[1], '0')  //cHoraMinR	//0000:00
						NXD->NXD_HFREV  := nHrFracRev
						NXD->NXD_VLHORA := nValorHora
						NXD->NXD_VLCORR := Round(nVlMoedaPre, nDecParVlr)
						NXD->NXD_CMOEDT := cMoedaTS
						NXD->NXD_VLADVG := Round(nValorTabH, nDecParAdv)
						NXD->NXD_CODTAB := cCodLTab
						NXD->NXD_CMOEDF := cMoedPF
						NXD->NXD_DESCTO := 0
						NXD->NXD_CSEQ   := PADL(AllTrim(str(nSequencia)), tamSX3('NXD_CSEQ')[1], '0')
						NXD->(MsUnlock())
						NXD->(DbCommit())

						If NXD->NXD_VLCORR > nMaiorPar
							nMaiorPar := NXD->NXD_VLCORR
							nRecnoPar := NXD->(Recno())
						EndIf

					EndIf

				EndIf

				(cQryResPar)->(DbCloseArea())

			EndIf
		Else
			nContaTS := 0
		EndIF

		If cTEMDP == "1" .Or. (cTEMFX == "1" .And. Empty(cCodPre))
			nDecDesp      := TamSX3('NVY_VALOR')[2]

			// Seleciona Despesas
			cQueryDP := " SELECT NVY.R_E_C_N_O_ RECNONVY,  NVY.NVY_COD, NVY.NVY_VALOR, NVY.NVY_CMOEDA, NVY.NVY_DATA, NVY.NVY_CTPDSP "+CRLF
			cQueryDP +=   " FROM " + RetSqlName("NVY") + " NVY  "+CRLF
			IF ( oParams:GetTpExec() $ "1|2|6" .AND. oParams:GetSituac() <> "1" ) // Emissão de Pré / Reemissão de Pré
				//
			Else
				cQueryDP +=     " INNER JOIN " + RetSqlName("NVZ") + " NVZa  ON (NVZa.NVZ_FILIAL = '" + xFilial("NVZ") +"' AND "+CRLF
				cQueryDP +=                                                            " NVZa.NVZ_CDESP  = NVY.NVY_COD AND "+CRLF
				cQueryDP +=                                                            " NVZa.NVZ_CANC   = '2' AND "+CRLF
				If oParams:GetTpExec() $ "1" .AND. oParams:GetSituac() = "1" //Conferência de Pré
					cQueryDP +=                                                            " NVZa.NVZ_PRECNF = '" + cCodPre +"' AND "+CRLF
					cQueryDP +=                                                            " NVZa.NVZ_SITUAC = '1' AND "+CRLF
				Else //Fatura / Minuta Fatura / Minuta Pré
					cQueryDP +=                                                            " NVZa.NVZ_CFATUR = '" + cFatura +"' AND "+CRLF
					cQueryDP +=                                                            " NVZa.NVZ_CESCR  = '" + cEscr +"' AND "+CRLF
					cQueryDP +=                                                            " NVZa.NVZ_SITUAC = '4' AND "+CRLF
				EndIf
				cQueryDP +=                                                            " NVZa.D_E_L_E_T_ = ' ' )"+CRLF
			EndIf
			cQueryDP +=  " WHERE NVY.NVY_FILIAL = '" + xFilial("NVY") +"' "+CRLF
			IF ( oParams:GetTpExec() $ "1|2|6" .AND. oParams:GetSituac() <> "1" ) // Emissão de Pré / Reemissão de Pré
				cQueryDP += " AND NVY.NVY_CPREFT = '" + cCodPre +"' "+CRLF
			EndIf
			cQueryDP +=        " AND NVY.NVY_CCLIEN = '" + cCCLIEN +"' "+CRLF
			cQueryDP +=        " AND NVY.NVY_CLOJA = '" + cCLOJA  +"' "+CRLF
			cQueryDP +=        " AND NVY.NVY_CCASO = '" + cCCASO  +"' "+CRLF
			cQueryDP +=        " AND NVY.D_E_L_E_T_ = ' ' "+CRLF
			If oParams:GetTpExec() $ "3|4|5|MS"
				cQueryDP +=  " ORDER BY NVY.NVY_CTPDSP "+CRLF
			EndIf

			oParams:PtInternal("Emitindo - Totaliza Caso - Abrir Query Despesa")

			cQueryDP := ChangeQuery(cQueryDP, .F.)
			DbCommitAll() // Para efetivar a alteração no banco de dados (não impacta no rollback da trasação)
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQueryDP ), cQryResDP, .T., .F. )

			oParams:PtInternal("Emitindo - Totaliza Caso - Abrir Query Despesa (Abriu)")

			lDPData1 := !(cQryResDP)->(EOF())
			nContaDP := 0
			If lDPData1
				aTotTpDp := {{(cQryResDP)->NVY_CTPDSP, 0}}
			EndIf
			While !(cQryResDP)->(EOF())
				nContaDP := nContaDP + 1

				// Verifica a cotação da Despesa (data pelo MV_JCONVDS )
				If cConvDS == "1"
					dDataConv := oParams:GetDEmi()
					cCodFImp  := oParams:GetCFilaImpr()
					cTpExec   := oParams:GetTpExec()
				ElseIf cConvDS == "2"
					dDataConv := StoD((cQryResDP)->NVY_DATA)
					cCodFImp  := ""
					cTpExec   := "1"
				EndIf

				// Atualizar a cotação na NVZ
				// Verifica cotação do Time-Sheets (data do TS)
				aConvLanc    := JA201FConv(cMoedPF, (cQryResDP)->NVY_CMOEDA, (cQryResDP)->NVY_VALOR, cTpExec, dDataConv , cCodFImp, cCodPre )
				nVVALORTEMP  := Round(aConvLanc[1], nDecDesp)
				nVTAXA1      := aConvLanc[2] // Moeda da Condição (DP)
				nVTAXA2      := aConvLanc[3] // Moeda da Pré

				nVSOMADESP  := nVSOMADESP + nVVALORTEMP
				
				If lDespTrib
					If JurDspTrib((cQryResDP)->NVY_CTPDSP, cEscrit)
						nVlDpTrib   += nVVALORTEMP
					Else
						nVlDpReemb  += nVVALORTEMP
					EndIf
				EndIf

				NVY->(DbGoto((cQryResDP)->RECNONVY))
				If RecLock("NVY",.F., .F., .F., .T.)
					NVY->NVY_COTAC1    := nVTAXA1
					NVY->NVY_COTAC2    := nVTAXA2
					If lCpoCotac
						NVY->NVY_COTAC := JurCotac(nVTAXA1, nVTAXA2)
					EndIf
					NVY->(MsUnlock())
					NVY->(DbCommit())
				EndIf

				//Atualizar a Cotação na NVZ
				//Se for Emissão, insere na NVZ, se for conferência, atualiza
				If 	( oParams:GetTpExec() $ "1" .AND. oParams:GetSituac() <> "1" )   //   Emissão de pré
					RecLock("NVZ",.T.)
					NVZ->NVZ_FILIAL    := xFilial("NVY")
					NVZ->NVZ_CDESP     := (cQryResDP)->NVY_COD
					NVZ->NVZ_SITUAC    := "1"
					NVZ->NVZ_PRECNF    := cCodPre
					NVZ->NVZ_CANC      := "2"
					NVZ->NVZ_CODUSR    := oParams:GetCodUser()
					NVZ->NVZ_COTAC1    := nVTAXA1
					NVZ->NVZ_COTAC2    := nVTAXA2
					If lCpoCotac
						NVZ->NVZ_COTAC := JurCotac(nVTAXA1, nVTAXA2)
					EndIf
					NVZ->NVZ_CCLIEN    := cCCLIEN
					NVZ->NVZ_CLOJA     := cCLOJA
					NVZ->NVZ_CCASO     := cCCASO
					NVZ->NVZ_DTDESP    := sToD((cQryResDP)->NVY_DATA)
					NVZ->NVZ_CTPDSP    := (cQryResDP)->NVY_CTPDSP
					NVZ->NVZ_CMOEDA    := (cQryResDP)->NVY_CMOEDA
					NVZ->NVZ_VALORD    := (cQryResDP)->NVY_VALOR
					NVZ->(MsUnlock())
					NVZ->(DbCommit())
				Else  //Emissão de Conferência de pré / Reemissão de pré / Emissão de Fatura / Minuta de Fatura / Minuta de pré
					If oParams:GetTpExec()  $ "3|4|5|MS"// Minutas
						cSituac := "4"
					Else
						cSituac := "1"
					EndIf
					NVZ->(DbSetOrder(1)) //  NVZ_FILIAL+NVZ_CDESP+NVZ_SITUAC+NVZ_PRECNF+NVZ_CFATUR+NVZ_CESCR+NVZ_CWO
					If (NVZ->(MsSeek( xFilial("NVZ") + (cQryResDP)->NVY_COD + cSituac + cCodPre ) ))
						RecLock("NVZ",.F., .F., .F., .T.)
						NVZ->NVZ_COTAC1    := nVTAXA1
						NVZ->NVZ_COTAC2    := nVTAXA2
						If lCpoCotac
							NVZ->NVZ_COTAC := JurCotac(nVTAXA1, nVTAXA2)
						EndIf
						NVZ->NVZ_CCLIEN    := cCCLIEN
						NVZ->NVZ_CLOJA     := cCLOJA
						NVZ->NVZ_CCASO     := cCCASO
						NVZ->NVZ_DTDESP    := sToD((cQryResDP)->NVY_DATA)
						NVZ->NVZ_CTPDSP    := (cQryResDP)->NVY_CTPDSP
						NVZ->NVZ_CMOEDA    := (cQryResDP)->NVY_CMOEDA
						NVZ->NVZ_VALORD    := (cQryResDP)->NVY_VALOR
						NVZ->(MsUnlock())
						NVZ->(DbCommit())
					EndIf
				EndIf

				//Grava na fila de sincronização
				J170GRAVA("NVY", xFilial("NVY") + (cQryResDP)->NVY_COD, "4")

				IF ( oParams:GetTpExec() $ "1" .AND. oParams:GetSituac() <> "1" ) // Emissão de pré
					oParams:PtInternal("Emitindo - Totaliza Caso - Abrir Query Despesa - Atualizar a Cotação na NXR")
				EndIf

				If cConvDS == "1" //Só grava a cotação se ela não vir da data do lançamento
					J201DCotac(cCodPre, (cQryResDP)->NVY_CMOEDA, nVTAXA1 )
				EndIf

				If oParams:GetTpExec()  $ "3|4|5|MS" // Totaliza Despesas por tipo (somente para fatura )
					nVlTpDesp := Round(JA201FConv(cMoeNac, (cQryResDP)->NVY_CMOEDA, (cQryResDP)->NVY_VALOR, oParams:GetTpExec(), dDataConv , oParams:GetCFilaImpr(), cCodPre )[1], nDecDesp)
					If nVlTpDesp > 0
						If (nPos := aScan( aTotTpDp, { |aX| aX[1] == (cQryResDP)->NVY_CTPDSP} )) > 0
							aTotTpDp[nPos,2] := aTotTpDp[nPos,2] + nVlTpDesp
						Else
							Aadd(aTotTpDp, {(cQryResDP)->NVY_CTPDSP, nVlTpDesp})
						EndIf
					EndIf
				EndIf

				(cQryResDP)->(DbSkip())

			EndDo
			(cQryResDP)->(DbCloseArea())

			If oParams:GetTpExec()  $ "3|4|5|MS"
				For nI := 1 To Len(aTotTpDp)
					RecLock("NXE", .T.)
					NXE->NXE_FILIAL := xFilial("NXE")
					NXE->NXE_CFATUR := cFatura
					NXE->NXE_CESCR  := cEscr
					NXE->NXE_FILIAD := xFilial("NVY")
					NXE->NXE_CCLIEN := cCCLIEN
					NXE->NXE_CLOJA  := cCLOJA
					NXE->NXE_CCASO  := cCCASO
					NXE->NXE_CTPDSP := aTotTpDp[nI,1]
					NXE->NXE_CMOEDE := cMoeNac
					NXE->NXE_VLDESP := aTotTpDp[nI,2]
					NXE->(MsUnlock())
					NXE->(DbCommit())
				Next nI
			EndIf

		Else
			nContaDP := 0
		EndIf

		If cTEMLT == "1"
			// Seleciona Tabelados
			nDecTab      := TamSX3('NV4_VLHFAT')[2]

			cQueryLT := " SELECT NV4.R_E_C_N_O_ RECNONV4, NV4.NV4_COD, NV4.NV4_VLHFAT, NV4.NV4_CMOEH, "+CRLF
			cQueryLT +=        " NV4.NV4_DTLANC, NV4.NV4_DTCONC, NRD.NRD_COBMAI, NV4.NV4_CPART "+CRLF
			cQueryLT +=   " FROM " + RetSqlName("NV4") + " NV4 "+CRLF
			cQueryLT +=        " INNER JOIN " + RetSqlName("NRD") + " NRD ON (NRD.NRD_FILIAL = '" + xFilial("NRD") +"' AND "+CRLF
			cQueryLT +=                                                     " NRD.NRD_COD = NV4.NV4_CTPSRV AND "+CRLF
			cQueryLT +=                                                     " NRD.D_E_L_E_T_ = ' ') "+CRLF
			If oParams:GetSituac() == "1"  // Se for conferência, traz os Lanctos da temp
				cQueryLT +=        " INNER JOIN " + RetSqlName("NW4") + " NW4a ON (NW4a.NW4_FILIAL = '" + xFilial("NW4") +"' AND "+CRLF
				cQueryLT +=                                                      " NW4a.NW4_CLTAB = NV4.NV4_COD AND "+CRLF
				cQueryLT +=                                                      " NW4a.NW4_PRECNF = '" + cCodPre +"' AND "+CRLF
				cQueryLT +=                                                      " NW4a.NW4_SITUAC = '1' AND "+CRLF
				cQueryLT +=                                                      " NW4a.NW4_CANC = '2' AND "+CRLF
				cQueryLT +=                                                      " NW4a.D_E_L_E_T_ = ' ') "+CRLF
			EndIf
			cQueryLT += " WHERE NV4.NV4_FILIAL = '" + xFilial("NV4") +"' "+CRLF
			If !oParams:GetSituac() == "1"  // Se não for emissão, tras os separados para a pré
				cQueryLT += " AND NV4.NV4_CPREFT = '" + cCodPre +"' "+CRLF
			EndIf
			cQueryLT +=     " AND NV4.NV4_CCLIEN = '" + cCCLIEN +"' "+CRLF
			cQueryLT +=     " AND NV4.NV4_CLOJA = '" + cCLOJA +"' "+CRLF
			cQueryLT +=     " AND NV4.NV4_CCASO = '" + cCCASO +"' "+CRLF
			cQueryLT +=     " AND NV4.D_E_L_E_T_ = ' ' "+CRLF

			oParams:PtInternal("Emitindo - Totaliza Caso - Abrir Query Tabelado")

			cQueryLT := ChangeQuery(cQueryLT, .F.)
			DbCommitAll() // Para efetivar a alteração no banco de dados (não impacta no rollback da trasação)
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQueryLT ), cQryResLT, .T., .F. )

			oParams:PtInternal("Emitindo - Totaliza Caso - Abrir Query Tabelado (Abriu)")

			lLTData := !(cQryResLT)->(EOF())
			nContaTB := 0
			While !(cQryResLT)->(EOF())
				nContaTB := nContaTB + 1
				// Verifica a cotação do Serviço (data pelo MV_JCONVLT )
				// Atualizar a cotação na NW4
				If cConvLT == "1" // Data Emissão
					dDataConv := oParams:GetDEmi()
					cCodFImp  := oParams:GetCFilaImpr()
					cTpExec   := oParams:GetTpExec()
				ElseIf cConvLT == "2" //Data de inclusão
					dDataConv := StoD((cQryResLT)->NV4_DTLANC)
					cCodFImp  := ""
					cTpExec   := "1"
				ElseIf cConvLT == "3" //Data de Conclusão
					dDataConv := StoD((cQryResLT)->NV4_DTCONC)
					cCodFImp  := ""
					cTpExec   := "1"
				EndIf

				// Atualizar a cotação na NW4
				// Verifica cotação dos Tabelados
				aConvLanc   := JA201FConv(cMoedPF, (cQryResLT)->NV4_CMOEH, (cQryResLT)->NV4_VLHFAT, cTpExec, dDataConv, cCodFImp, cCodPre)
				nVVALORTEMP := Round(aConvLanc[1], nDecTab)
				nVTAXA1     := aConvLanc[2] // Moeda da Condição (TB)
				nVTAXA2     := aConvLanc[3] // Moeda da Pré
				nCobMaior   := nVVALORTEMP

				IF (cQryResLT)->NRD_COBMAI == "1"   // verifica a regra do cobra maior entre Lançamento Tabelado e Time Sheet
					If (nPos := aScan( aTabVinc, { |ax| ax[1] == (cQryResLT)->NV4_COD } )) > 0
						If aTabVinc[nPos][2] > nVVALORTEMP
							nCobMaior := aTabVinc[nPos][2]
						EndIF
					EndIf
				EndIF

				nVSOMALTAB   := nVSOMALTAB + nCobMaior
				nVSOMALTVINC := nVSOMALTVINC + nVVALORTEMP

				NV4->(DbGoto((cQryResLT)->RECNONV4))
				If RecLock("NV4",.F., .F., .F., .T.)
					NV4->NV4_COTAC1 := nVTAXA1
					NV4->NV4_COTAC2 := nVTAXA2
					If lCpoCotac
						NV4->NV4_COTAC  := JurCotac(nVTAXA1, nVTAXA2)
					EndIf
					NV4->(MsUnlock())
				EndIf

				//Atualizar a Cotação na NW4
				//Se for Emissão, insere na NW4, se for conferência, atualiza
				If 	( oParams:GetTpExec() $ "1" .AND. oParams:GetSituac() <> "1" )  //   Emissão de pré
					RecLock("NW4",.T.)
					NW4->NW4_FILIAL    := xFilial("NW4")
					NW4->NW4_CLTAB     := (cQryResLT)->NV4_COD
					NW4->NW4_SITUAC    := "1"
					NW4->NW4_PRECNF    := cCodPre
					NW4->NW4_CANC      := "2"
					NW4->NW4_CODUSR    := oParams:GetCodUser()
					NW4->NW4_COTAC1    := nVTAXA1
					NW4->NW4_COTAC2    := nVTAXA2
					If lCpoCotac
						NW4->NW4_COTAC := JurCotac(nVTAXA1, nVTAXA2)
					EndIf
					NW4->NW4_CCLIEN    := cCCLIEN
					NW4->NW4_CLOJA     := cCLOJA
					NW4->NW4_CCASO     := cCCASO
					NW4->NW4_CPART1    := (cQryResLT)->NV4_CPART
					NW4->NW4_DTCONC    := SToD((cQryResLT)->NV4_DTCONC)
					NW4->NW4_VALORH    := (cQryResLT)->NV4_VLHFAT
					NW4->NW4_CMOEDH    := (cQryResLT)->NV4_CMOEH
					NW4->(MsUnlock())
					NW4->(DbCommit())
					//Grava na fila de sincronização
					J170GRAVA("NV4", xFilial("NV4") + (cQryResLT)->NV4_COD, "4")
				Else  //Emissão de Conferência de pré / Reemissão de pré / Emissão de Fatura / Minuta de Fatura / Minuta de pré
					If oParams:GetTpExec()  $ "3|4|5|MS"// Minutas
						cSituac := "4"
					Else
						cSituac := "1"
					EndIf
					NW4->(DbSetOrder(1))  // NW4_FILIAL+NW4_CLTAB+NW4_CWO+NW4_CFATUR+NW4_CESCR+NW4_PRECNF+NW4_SITUAC
					If (NW4->(MsSeek( xFilial("NW4") + (cQryResLT)->NV4_COD + Space(TamSX3('NW4_CWO')[1]) + cFatura + cEscr + cCodPre + cSituac ) ))
						RecLock("NW4",.F., .F., .F., .T.)
						NW4->NW4_COTAC1    := nVTAXA1
						NW4->NW4_COTAC2    := nVTAXA2
						If lCpoCotac
							NW4->NW4_COTAC := JurCotac(nVTAXA1, nVTAXA2)
						EndIf
						NW4->NW4_CCLIEN    := cCCLIEN
						NW4->NW4_CLOJA     := cCLOJA
						NW4->NW4_CCASO     := cCCASO
						NW4->NW4_CPART1    := (cQryResLT)->NV4_CPART
						NW4->NW4_DTCONC    := SToD((cQryResLT)->NV4_DTCONC)
						NW4->NW4_VALORH    := (cQryResLT)->NV4_VLHFAT
						NW4->NW4_CMOEDH    := (cQryResLT)->NV4_CMOEH
						NW4->(MsUnlock())
						NW4->(DbCommit())
						//Grava na fila de sincronização
						J170GRAVA("NV4", xFilial("NV4") + (cQryResLT)->NV4_COD, "4")
					EndIf
				EndIf

				IF ( oParams:GetTpExec() $ "1" .AND. oParams:GetSituac() <> "1" ) // Emissão de pré
					oParams:PtInternal("Emitindo - Totaliza Caso - Abrir Query Tabelado - Atualizar a Cotação na NXR")
				EndIf

				If cConvLT == "1" //Só grava a cotação se ela não vir da data do lançamento
					J201DCotac(cCodPre, (cQryResLT)->NV4_CMOEH, nVTAXA1 )
				EndIf

				(cQryResLT)->(DbSkip())

			EndDo
			(cQryResLT)->(DbCloseArea())

		Else
			nContaTB := 0
		EndIF

		// Verificar e aplicar tipo de desconto no Caso e percentual de desconto ( NVE.NVE_TPERCD / NVE_DESPAD

		If oParams:GetTpExec() $ "1|2|6"  // Emissão de Pré / Reemissão de Pré / Cancelamento de Fatura e Reemisão de Pré
			cQueryPar := " select" + CRLF
			cQueryPar +=    " SUM(case when NX2.NX2_CLTAB = '"+Space(TamSX3("NX2_CLTAB")[1])+"' " + CRLF
			cQueryPar +=     	 " then NX2.NX2_VALOR1 else 0 end) as VTS " + CRLF
			cQueryPar += " from " + RetSqlName("NX2") + " NX2  " + CRLF
			cQueryPar += " where" + CRLF
			cQueryPar +=    " NX2.NX2_FILIAL = '" + xFilial("NX2") +"'" + CRLF
			cQueryPar +=    " and NX2.NX2_CCLIEN = '" + cCCLIEN +"'" + CRLF
			cQueryPar +=    " and NX2.NX2_CLOJA = '" + cCLOJA  +"'" + CRLF
			cQueryPar +=    " and NX2.NX2_CCASO = '" + cCCASO  +"'" + CRLF
			cQueryPar +=    " and NX2.NX2_CPREFT = '" + cCodPre +"'" + CRLF
			cQueryPar +=    " and NX2.NX2_CCONTR = '"+ cNT0COD +"'" + CRLF
			cQueryPar +=    " and NX2.D_E_L_E_T_ = ' '" + CRLF
		Else //Fatura / Minuta Fatura / Minuta Pré
			cQueryPar := " select"+CRLF
			cQueryPar +=    " SUM(case when NXD.NXD_CODTAB = '"+Space(TamSX3("NXD_CODTAB")[1])+"' " + CRLF
			cQueryPar +=    " then NXD.NXD_VLCORR else 0 end) as VTS " + CRLF
			cQueryPar += " from " + RetSqlName("NXD") + " NXD " + CRLF
			cQueryPar +=  " where "+CRLF
			cQueryPar +=    " NXD.NXD_FILIAL = '" + xFilial("NXD") +"' "+CRLF
			cQueryPar +=    " and NXD.NXD_CCLIEN = '" + cCCLIEN +"' "+CRLF
			cQueryPar +=    " and NXD.NXD_CLOJA = '" + cCLOJA  +"' "+CRLF
			cQueryPar +=    " and NXD.NXD_CCASO = '" + cCCASO  +"' "+CRLF
			cQueryPar +=    " and NXD.NXD_CCONTR = '"+ cNT0COD +"'" + CRLF
			cQueryPar +=    " and NXD.NXD_CFATUR = '" + cFatura +"' "+CRLF
			cQueryPar +=    " and NXD.NXD_CESCR = '" + cEscr +"' "+CRLF
			cQueryPar +=    " and NXD.D_E_L_E_T_ = ' ' "+CRLF
		EndIf

		cQueryPar := ChangeQuery(cQueryPar, .F.)
		DbCommitAll() // Para efetivar a alteração no banco de dados (não impacta no rollback da trasação)
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQueryPar ), cQryResPar, .T., .F. )

		nTotalPar := Round((cQryResPar)->VTS, nDecTsCas)

		If (nTSCaso != nTotalPar) .And. nRecnoPar > 0  //Ajusta o saldo da mudança de casas decimais
			nVSOMATS   := nTSCaso
			nSaldoPart := nVSOMATS - nTotalPar

			If oParams:GetTpExec() $ "1|2|6"
				NX2->(DbGoTo(nRecnoPar))
				If !NX2->(EOF())
					RecLock("NX2",.F.)
					NX2->NX2_VALOR1 := Round( NX2->NX2_VALOR1 + nSaldoPart , nDecParVlr)
					NX2->(MsUnlock())
					NX2->(DbCommit())
				EndIf
			Else
				NXD->(DbGoTo(nRecnoPar))
				If !NXD->(EOF())
					RecLock("NXD",.F.)
					NXD->NXD_VLCORR := Round( NXD->NXD_VLCORR + nSaldoPart , nDecParVlr)
					NXD->(MsUnlock())
					NXD->(DbCommit())
				EndIf
			EndIf
		Else
			nVSOMATS := nTotalPar
		EndIf

		(cQryResPar)->(DbCloseArea())


		If !oParams:GetFltrFA()
			nNVEDESPAD := JurGetDados("NVE", 1 , xFilial("NVE") + cCCLIEN + cCLOJA + cCCASO , "NVE_DESPAD")  //
		Else
			nNVEDESPAD	:= 0
		EndIf

		If oParams:GetTpExec() $ "1" // Emissão da pré:

			If nNVEDESPAD > 0  .and. nVSOMATS > 0
				nVDescLin := Round((nVSOMATS * nNVEDESPAD / 100.00), TamSX3('NX1_VDESCO')[2])
			Else
				nVDescLin := 0
			EndIf
			If cCobH == "1"
				nPDescLin := nNVEDESPAD
			Else
				nPDescLin := 0
				nVDescLin	:= 0
			EndIf

			cRedac  := JurGetDados("NVE", 1 , xFilial("NVE") + cCCLIEN + cCLOJA + cCCASO , "NVE_REDFAT")

		ElseIF oParams:GetTpExec() $ "2|6"  //Reemissão da pré:
			//NX1_FILIAL+NX1_CPREFT+NX1_CCLIEN+NX1_CLOJA+NX1_CCONTR+NX1_CCASO
			nPosCaso  := ascan( aCasos , { |ax| ax[1] == xFilial("NX1")+cCodPre+cCCLIEN+cCLOJA+cNT0COD+cCCASO } )

			If nPosCaso > 0
				cTpDesc := JurGetDados("NX0", 1 , xFilial("NX0") + cCodPre , "NX0_TPDESC")  //Tipo de Desconto na Pré-fatura (1=Valor / 2=Percentual )

				nPDescLin := aCasos[nPosCaso][2]
				nVDescLin :=  Round((nVSOMATS * nPDescLin / 100.00), TamSX3('NX1_VDESCO')[2])

				//Se for reemissão, usa os valores desconto especial que estão na pré se for por valor.
				If cTpDesc == "1" // desconto por Valor (atualiza o percentual)
					nVDescEsp := aCasos[nPosCaso][3]
					nPDescEsp := nVDescEsp * 100.00 / nVSOMATS
				Else
					nPDescEsp := aCasos[nPosCaso][10] //% Desc. Especial
					nVDescEsp := Round((nVSOMATS * nPDescEsp / 100.00), TamSX3('NX1_VLDESC')[2])
				EndIf

				cTSREV := aCasos[nPosCaso][6]
				cDPREV := aCasos[nPosCaso][7]
				cTBREV := aCasos[nPosCaso][8]
				cRedac := aCasos[nPosCaso][4]
			Else
				nPDescLin   := 0
				nVDescEsp   := 0
				nPDescEsp   := 0
			EndIF

		ElseIf oParams:GetTpExec() $ "3|4|5|MS"

			If Empty(cCodPre)
				nPDescLin := JurGetDados("NVE", 1 , xFilial("NVE") + cCCLIEN + cCLOJA + cCCASO , "NVE_DESPAD")  //
				cRedac    := JurGetDados("NVE", 1 , xFilial("NVE") + cCCLIEN + cCLOJA + cCCASO , "NVE_REDFAT")  //
			Else
				cTpDesc   := JurGetDados("NX0", 1 , xFilial("NX0") + cCodPre , "NX0_TPDESC")  //Tipo de Desconto na Pré-fatura (1=Valor / 2=Percentual )

				If cTpDesc == "1" // desconto por Valor (atualiza o percentual)
					nVDescEsp := JurGetDados("NX1", 1 , xFilial("NX1") + cCodPre + cCCLIEN + cCLOJA + cNT0COD + cCCASO , "NX1_VLDESC")
					nPDescEsp := nVDescEsp * 100.00 / nVSOMATS
				Else
					nPDescEsp := JurGetDados("NX1", 1 , xFilial("NX1") + cCodPre + cCCLIEN + cCLOJA + cNT0COD + cCCASO , "NX1_PCDESC" ) //% Desc. Especial
					nVDescEsp := Round((nVSOMATS * nPDescEsp / 100.00), TamSX3('NX1_VLDESC')[2])
				EndIf

				nPDescLin := JurGetDados("NX1", 1 , xFilial("NX1") + cCodPre + cCCLIEN + cCLOJA + cNT0COD + cCCASO , "NX1_PDESCH")  //% Desc. Linear
				nVDescLin := Round((nVSOMATS * nPDescLin / 100.00), TamSX3('NX1_VDESCO')[2])
				cRedac    := JurGetDados("NX1", 1 , xFilial("NX1") + cCodPre + cCCLIEN + cCLOJA + cNT0COD + cCCASO , "NX1_REDAC" )

			EndIf

		EndIF

		If cTEMFA == "1"

			// Honoráios
			nVSOMATSVINC := nVSOMATS
			If (cQryRes)->NVV_TPRAT == "2" //Faz o reteio por percentual
				aConvLanc := JA201FConv(cMoedPF, (cQryRes)->NVV_CMOE1, (cQryRes)->NVV_VALORH, oParams:GetTpExec(), oParams:GetDEmi(), oParams:GetCFilaImpr(), cCodPre )
				nVSOMATS := Round(aConvLanc[1]*((cQryRes)->NVW_VALORH/100.00), TamSX3('NVW_VALORH')[2])
			Else
				aConvLanc := JA201FConv(cMoedPF, (cQryRes)->NVV_CMOE1, (cQryRes)->NVW_VALORH, oParams:GetTpExec(), oParams:GetDEmi(), oParams:GetCFilaImpr(), cCodPre )
				nVSOMATS := Round(aConvLanc[1], TamSX3('NVW_VALORH')[2])
			EndIf


			// Despesas
			If (cQryRes)->NVV_DSPCAS == "2" //Não utiliza o valor de despesas do caso
				If (cQryRes)->NVV_TPRAT == "2"
					aConvLanc  := JA201FConv(cMoedPF, (cQryRes)->NVV_CMOE2, (cQryRes)->NVV_VALORD, oParams:GetTpExec(), oParams:GetDEmi(), oParams:GetCFilaImpr(), cCodPre)
					nVlDpReemb := Round(aConvLanc[1]*((cQryRes)->NVW_VALORD/100.00), TamSX3('NVW_VALORD')[2])

					If lDespTrib
						aConvLanc  := JA201FConv(cMoedPF, (cQryRes)->NVV_CMOE2, (cQryRes)->NVV_VALDTR, oParams:GetTpExec(), oParams:GetDEmi(), oParams:GetCFilaImpr(), cCodPre)
						nVlDpTrib  := Round(aConvLanc[1]*((cQryRes)->NVW_VALDTR/100.00), TamSX3('NVW_VALDTR')[2])
					EndIf

					nVSOMADESP := nVlDpReemb + nVlDpTrib
				Else
					aConvLanc  := JA201FConv(cMoedPF, (cQryRes)->NVV_CMOE2, (cQryRes)->NVW_VALORD, oParams:GetTpExec(), oParams:GetDEmi(), oParams:GetCFilaImpr(), cCodPre)
					nVlDpReemb := Round(aConvLanc[1], TamSX3('NVW_VALORD')[2])

					If lDespTrib
						aConvLanc  := JA201FConv(cMoedPF, (cQryRes)->NVV_CMOE2, (cQryRes)->NVW_VALDTR, oParams:GetTpExec(), oParams:GetDEmi(), oParams:GetCFilaImpr(), cCodPre)
						nVlDpTrib  := Round(aConvLanc[1], TamSX3('NVW_VALDTR')[2])
					EndIf

					nVSOMADESP := nVlDpReemb + nVlDpTrib
				EndIf
			EndIf

			//Tabelado
			nVSOMALTVINC := nVSOMALTAB
			If (cQryRes)->NVV_TPRAT == "2"
				aConvLanc  := JA201FConv(cMoedPF, (cQryRes)->NVV_CMOE4, (cQryRes)->NVV_VALORT, oParams:GetTpExec(), oParams:GetDEmi(), oParams:GetCFilaImpr(), cCodPre)
				nVSOMALTAB  := Round(aConvLanc[1]*((cQryRes)->NVW_VALORT/100.00), TamSX3('NVW_VALORT')[2])
			Else
				aConvLanc  := JA201FConv(cMoedPF, (cQryRes)->NVV_CMOE4, (cQryRes)->NVW_VALORT, oParams:GetTpExec(), oParams:GetDEmi(), oParams:GetCFilaImpr(), cCodPre)
				nVSOMALTAB  := Round(aConvLanc[1], TamSX3('NVW_VALORT')[2])
			EndIf

		EndIf

		If (cTEMTS == "1" ) .OR. (nVSOMATS > 0  .OR. nContaTS > 0)
			cNX1TS := "1"
		Else
			cNX1TS := "2"
		EndIf

		If (cTEMDP == "1" )  .AND. (nVSOMADESP > 0 .OR. nContaDP > 0)
			cNX1DESP := "1"
		Else
			cNX1DESP := "2"
		EndIf

		If (cTEMLT == "1" )  .AND. (nVSOMALTAB > 0 .OR. nContaTB > 0 )
			cNX1LANTA := "1"
		Else
			cNX1LANTA := "2"
		EndIf

		If (nVSOMADESP + nVSOMATS + nVSOMATSTAB + nVSOMACONT) > 0 .OR.; //Se tiver algum valor à faturar ou
			(nContaTS + nContaDP + nContaTB) > 0 .OR.; // Se tiver algum lançamento vinculado ou
			(cTEMFX == "1") //Se for parcela de fixo (O contrato pode ter apenas a parcelas de fixo)

			//Buscar o Revisor e tipo de Relatório:
			If oParams:GetTpExec() $ "2|6" .AND. nPosCaso > 0   // Reemissão de pré
				CNX1CPART := aCasos[nPosCaso][9]
			Else
				CNX1CPART := JurGetDados("NVE", 1 , xFilial("NVE") + cCCLIEN + cCLOJA + cCCASO , "NVE_CPART1")
			EndIf
			CNX1CTPREL := JurGetDados("NT0", 1 , xFilial("NT0") + cNT0COD, "NT0_CRELAT")

			oParams:PtInternal("Emitindo - Totaliza Caso - Gravando o Caso (NX1)")

			//Se for emissão de Pré-Fatura, Grava na NX1
			If oParams:GetTpExec() $ "1|2|6"

				NX1->(dbSetOrder(1))  //NX1_FILIAL+NX1_CPREFT+NX1_CCLIEN+NX1_CLOJA+NX1_CCONTR+NX1_CCASO
				//Grava os Totais na NX1
				If !NX1->(MsSeek(xFilial("NX1")+cCodPre+cCCLIEN+cCLOJA+cNT0COD+cCCASO))
					RecLock("NX1",.T.)
					NX1->NX1_FILIAL := xFilial("NX1")
					NX1->NX1_CPREFT := cCodPre
					NX1->NX1_CCLIEN := cCCLIEN
					NX1->NX1_CLOJA  := cCLOJA
					NX1->NX1_CCONTR := cNT0COD
					NX1->NX1_CCASO  := cCCASO
					NX1->NX1_CJCONT := cCodJun
					NX1->NX1_VDESP  := Round(nVSOMADESP, nDecDPCas)
					NX1->NX1_VTAB   := Round(nVSOMALTAB, nDecLTCas)
					If NX1->(ColumnPos("NX1_VTBVIN")) > 0 //Proteção
						NX1->NX1_VTBVIN := Round(nVSOMALTVINC, nDecLTCas)
					EndIf
					NX1->NX1_PDESCH := nPDescLin
					NX1->NX1_VLDESC := nVDescEsp
					NX1->NX1_PCDESC := nPDescEsp
					NX1->NX1_VDESCO := nVDescLin
					NX1->NX1_VDESCT := nVDescEsp + nVDescLin
					NX1->NX1_VTS    := Round(nVSOMATS, nDecTsCas)
					NX1->NX1_VTSVIN := Round(nVSOMATSVINC, nDecTsCas)
					NX1->NX1_VHON   := NX1->(NX1_VTS+NX1_VTAB)
					NX1->NX1_VTSTAB := nVSOMATSTAB
					NX1->NX1_CMOETH := cNUEMOEDA
					NX1->NX1_REDAC  := cRedac
					NX1->NX1_TSREV  := Iif(cNX1TS    == "2", "1", cTSREV)
					NX1->NX1_DSPREV := Iif(cNX1DESP  == "2", "1", cDPREV)
					NX1->NX1_TABREV := Iif(cNX1LANTA == "2", "1", cTBREV)
					NX1->NX1_TS     := cNX1TS
					NX1->NX1_DESP   := cNX1DESP
					NX1->NX1_LANTAB := cNX1LANTA
					NX1->NX1_CPART  := CNX1CPART
					NX1->NX1_CTPREL := CNX1CTPREL
					If NX1->(FieldPos('NX1_DESCEX')) > 0
						NX1->NX1_DESCEX := "2"
					EndIf
					If NX1->(FieldPos('NX1_SITREV')) > 0
						NX1->NX1_SITREV := "2"
					EndIf
					If lDespTrib
						NX1->NX1_VLTRIB := Round(nVlDpTrib, TamSX3('NX1_VLTRIB')[2])
						NX1->NX1_VLREMB := Round(nVlDpReemb, TamSX3('NX1_VLREMB')[2])
					EndIf
					NX1->(MsUnlock())
					NX1->(DbCommit())
				Else
					RecLock("NX1",.F., .F., .F., .T.)
					NX1->NX1_CJCONT := cCodJun
					NX1->NX1_VDESP  := Round(nVSOMADESP, nDecDPCas)
					
					If lDespTrib
						NX1->NX1_VLTRIB := Round(nVlDpTrib, TamSX3('NX1_VLTRIB')[2])
						NX1->NX1_VLREMB := Round(nVlDpReemb, TamSX3('NX1_VLREMB')[2])
					EndIf
					
					NX1->NX1_VTAB   := Round(nVSOMALTAB, nDecLTCas)
					If NX1->(ColumnPos("NX1_VTBVIN")) > 0 //Proteção
						NX1->NX1_VTBVIN := Round(nVSOMALTVINC, nDecLTCas)
					EndIf
					NX1->NX1_PDESCH := nPDescLin
					NX1->NX1_VLDESC := nVDescEsp
					NX1->NX1_PCDESC := nPDescEsp
					NX1->NX1_VDESCO := nVDescLin
					NX1->NX1_VDESCT := nVDescEsp + nVDescLin
					NX1->NX1_VTS    := Round(nVSOMATS, nDecTsCas)
					NX1->NX1_VTSVIN := Round(nVSOMATSVINC, nDecTsCas)
					NX1->NX1_VHON   := NX1->(NX1_VTS+NX1_VTAB)
					NX1->NX1_VTSTAB := nVSOMATSTAB
					NX1->NX1_CMOETH := cNUEMOEDA
					NX1->NX1_REDAC  := cRedac
					NX1->NX1_TSREV  := Iif( cNX1TS    == "2", "1", cTSREV)
					NX1->NX1_DSPREV := Iif( cNX1DESP  == "2", "1", cDPREV)
					NX1->NX1_TABREV := Iif( cNX1LANTA == "2", "1", cTBREV)
					NX1->NX1_TS     := cNX1TS
					NX1->NX1_DESP   := cNX1DESP
					NX1->NX1_LANTAB := cNX1LANTA
					NX1->NX1_CPART  := CNX1CPART
					NX1->NX1_CTPREL := CNX1CTPREL
					NX1->(MsUnlock())
					NX1->(DbCommit())
				EndIf
				aAdd(aCasosNew, {NX1->(NX1_FILIAL+NX1_CPREFT+NX1_CCLIEN+NX1_CLOJA+NX1_CCONTR+NX1_CCASO)}) //Guarda os caso válido na pré para a remoção dos inválidos
			Else

				NXC->(dbSetOrder(1))  //NXC_FILIAL+NXC_CESCR+NXC_CFATUR+NXC_CCLIEN+NXC_CLOJA+NXC_CCONTR+NXC_CCASO
				If !NXC->(MsSeek(xFilial("NXC")+cEscr+cFatura+cCCLIEN+cCLOJA+cNT0COD+cCCASO))
					RecLock("NXC",.T.)
					NXC->NXC_FILIAL := xFilial("NXC")
					NXC->NXC_CFATUR := cFatura
					NXC->NXC_CESCR  := cEscr
					NXC->NXC_CCLIEN := cCCLIEN
					NXC->NXC_CLOJA  := cCLOJA
					NXC->NXC_CCONTR := cNT0COD
					NXC->NXC_CCASO  := cCCASO
					NXC->NXC_VLTS   := Round(nVSOMATS, nDecTsCas)
					NXC->NXC_VTSVIN := Round(nVSOMATSVINC, nDecTsCas)
					NXC->NXC_VLDESP := Round(nVSOMADESP, nDecDPCas)

					If lDespTrib
						NXC->NXC_VLTRIB := Round(nVlDpTrib, TamSX3('NXC_VLTRIB')[2])
						NXC->NXC_VLREMB := Round(nVlDpReemb, TamSX3('NXC_VLREMB')[2])
					EndIf

					NXC->NXC_VLTAB  := Round(nVSOMALTAB, nDecLTCas)
					If NXC->(ColumnPos("NXC_VTBVIN")) > 0 //Proteção
						NXC->NXC_VTBVIN := Round(nVSOMALTVINC, nDecLTCas)
					EndIf
					NXC->NXC_VLDFAT := NXC->NXC_VLDESP
					NXC->NXC_VLHFAT := NXC->(NXC_VLTS+NXC_VLTAB)
					NXC->NXC_DRATF  := nVDescEsp + nVDescLin
					NXC->NXC_DRATL  := nVDescLin
					NXC->NXC_DRATE  := nVDescEsp
					NXC->NXC_DRATP  := 0
					NXC->NXC_REDAC  := cRedac
					NXC->NXC_VLTSTB := nVSOMATSTAB
					NXC->NXC_PDESCH := nPDescLin
					//o acréscimo rateado no caso é calculado na rotina de rateio (JA203ARat)
					NXC->(MsUnlock())
					NXC->(DbCommit())
				EndIf
			EndIf

			aRet := {.T., "JA201DCaso"}

		Else //Remove o caso sem lançamentos da pré-fatura ou sem FA e FX.
			If oParams:GetTpExec() $ "1|2|6"
				If NX1->(DbSeek(xFilial("NX1")+cCodPre+cCCLIEN+cCLOJA+cNT0COD+cCCASO))
					RecLock("NX1",.F., .F., .F., .T.)
					NX1->(DbDelete())
					NX1->(MsUnlock())
					NX1->(DbCommit())
				EndIf
			EndIf
			aRet := {.T., "JA201DCaso"}
		EndIf

		(cQryRes)->(DbSkip())
	EndDo

	If oParams:GetTpExec() $ "2|6"
		J201DVldCs(aCasosNew, aCasos) //Remove os casos que não tiveram processamento na reemissão
	EndIf

Else
	cMsgErrCaso	:=  AllTrim(RetTitle("NX5_COD")) + ": " + oParams:GetCFilaImpr() + CRLF
	If !Empty(cCodPre)

		cQuery := " SELECT 'TS' TIPO, COUNT(1) LANCS " + CRLF
		cQuery += " FROM " + RetSqlName("NW0") + "  " + CRLF
		cQuery += " WHERE NW0_FILIAL = '" + xFilial("NW0") +"' " + CRLF
		cQuery += " AND NW0_CESCR||NW0_CFATUR IN ( SELECT NXA_CESCR||NXA_COD " + CRLF
		cQuery += 									" FROM " + RetSqlName("NXA") + "  " + CRLF
		cQuery += 									" WHERE NXA_FILIAL = '" + xFilial("NXA") +"' " + CRLF
		cQuery += 									" AND NXA_CPREFT = '" + cCodPre + "' " + CRLF
		cQuery += 									" AND NXA_SITUAC = '2' " + CRLF
		cQuery += 									" AND NXA_TIPO = 'FT' " + CRLF
		cQuery += 									" AND D_E_L_E_T_ = ' ' " + CRLF
		cQuery += 									" ) " + CRLF
		cQuery += " AND NW0_CANC = '2' " + CRLF
		cQuery += " AND D_E_L_E_T_ = ' ' " + CRLF
		cQuery += " HAVING COUNT(1) > 0  " + CRLF
		cQuery += " UNION ALL " + CRLF
		cQuery += " SELECT 'TAB' TIPO, COUNT(1) LANCS " + CRLF
		cQuery += " FROM " + RetSqlName("NW4") + "  " + CRLF
		cQuery += " WHERE NW4_FILIAL = '" + xFilial("NW4") +"' " + CRLF
		cQuery += " AND NW4_CESCR||NW4_CFATUR IN ( SELECT NXA_CESCR||NXA_COD " + CRLF
		cQuery += 									" FROM " + RetSqlName("NXA") + "  " + CRLF
		cQuery += 									" WHERE NXA_FILIAL = '" + xFilial("NXA") +"' " + CRLF
		cQuery += 									" AND NXA_CPREFT = '" + cCodPre + "' " + CRLF
		cQuery += 									" AND NXA_SITUAC = '2' " + CRLF
		cQuery += 									" AND NXA_TIPO = 'FT' " + CRLF
		cQuery += 									" AND D_E_L_E_T_ = ' ' " + CRLF
		cQuery += 									" ) " + CRLF
		cQuery += " AND NW4_CANC = '2' " + CRLF
		cQuery += " AND D_E_L_E_T_ = ' ' " + CRLF
		cQuery += " HAVING COUNT(1) > 0  " + CRLF
		cQuery += " UNION ALL " + CRLF
		cQuery += " SELECT 'DESP' TIPO, COUNT(1) LANCS " + CRLF
		cQuery += " FROM " + RetSqlName("NVZ") + "  " + CRLF
		cQuery += " WHERE NVZ_FILIAL = '" + xFilial("NVZ") +"' " + CRLF
		cQuery += " AND NVZ_CESCR||NVZ_CFATUR IN ( SELECT NXA_CESCR||NXA_COD " + CRLF
		cQuery += 									" FROM " + RetSqlName("NXA") + "  " + CRLF
		cQuery += 									" WHERE NXA_FILIAL = '" + xFilial("NXA") +"' " + CRLF
		cQuery += 									" AND NXA_CPREFT = '" + cCodPre + "' " + CRLF
		cQuery += 									" AND NXA_SITUAC = '2' " + CRLF
		cQuery += 									" AND NXA_TIPO = 'FT' " + CRLF
		cQuery += 									" AND D_E_L_E_T_ = ' ' " + CRLF
		cQuery += 									" ) " + CRLF
		cQuery += " AND NVZ_CANC = '2' " + CRLF
		cQuery += " AND D_E_L_E_T_ = ' ' " + CRLF
		cQuery += " HAVING COUNT(1) > 0  " + CRLF

		cQuery := ChangeQuery(cQuery, .F.)
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQryRes2, .T., .F. )

		If !(cQryRes2)->(EOF())
			cMsgErrCaso := STR0001 + cCodPre  + ": " + CRLF //"Lançamentos concluídos vinculados à pré-fatura "
			While !(cQryRes2)->(EOF())
				If (cQryRes2)->LANCS > 0
					cMsgErrCaso +=  (cQryRes2)->TIPO + ": " + str((cQryRes2)->LANCS) + CRLF
				EndIf
				(cQryRes2)->(DbSkip())
			Enddo
		EndIf

		(cQryRes2)->(DbCloseArea())

		If oParams:GetTpExec() $ "3|4|5|MS"    //Minuta / Emissão de Fatura
			aRet := {.F., "JA201DCaso -"+ STR0002 + CRLF + cMsgErrCaso }  //"Não foram encontrados lançamentos para os casos da fatura/minuta!"
		Else
			aRet := {.F., "JA201DCaso -"+ STR0003 + cCodPre + CRLF + cMsgErrCaso } //"Não foram encontrados lançamentos para os casos da pré-fatura: "
		EndIf

	EndIf

EndIf

(cQryRes)->(DbCloseArea())

RestArea(aArea)

If Len(aErrCaso) > 0
	cMsgErrCaso := "JA201DCaso" + CRLF + CRLF

	For nI := 1 To Len(aErrCaso)
		cMsgErrCaso += "Cli.: " + aErrCaso[nI][1] + " "
		cMsgErrCaso += "Loja: " + aErrCaso[nI][2] + " "
		cMsgErrCaso += "Caso: " + aErrCaso[nI][3] + CRLF
		cMsgErrCaso += "Erro: " + aErrCaso[nI][4] + CRLF + CRLF
	Next nI

	aRet := {.F., cMsgErrCaso }
EndIf

Return(aRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} J201DCotac(cCodPre, cMoeda, nCotac, cOrigem)

Rotina para insere as cotações das moedas.

@Params		cCodPre - Codigo da pré-fatura
@Params		cMoeda	- Codido da moeda
@Params		nCotac	- Cotação da moeda
@Params		cOrigem	- Origem da cotaçao

@author Luciano Pereira dos Santos
@since 19/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function J201DCotac(cCodPre, cMoeda, nCotac, cOrigem)
Local lRet       := .T.
Local aArea      := GetArea()
Local cMoedaNac  := SuperGetMv('MV_JMOENAC',,'01' )

Default cOrigem := "2"

NXR->(DBSetOrder(1)) //NXR_FILIAL + NXR_CPREFT + NXR_CMOEDA
If !Empty(cCodPre) .AND. !Empty(cMoeda) .AND. cMoeda != cMoedaNac
	If !NXR->(DbSeek( xFilial("NXR") + cCodPre + cMoeda) )
		RecLock("NXR",.T.)
		NXR->NXR_FILIAL := xFilial("NXR")
		NXR->NXR_CPREFT := cCodPre
		NXR->NXR_CMOEDA := cMoeda
		NXR->NXR_COTAC  := nCotac
		NXR->NXR_ORIGEM := cOrigem
		NXR->NXR_ALTCOT := "2"
		NXR->(MsUnlock())
		NXR->(DbCommit())
	EndIf
EndIf

RestArea(aArea)

Return lRet



//-------------------------------------------------------------------
/*/{Protheus.doc} J201DAtuCot(cCodPre)

Rotina para atualizar as cotações na NXR com base na data de Reemissão da Pré

@Params		cCodPre - Codigo da pré-fatura
@Params		dDtEmi	- Data de emissão da Pré

@author Luciano Pereira dos Santos
@since 19/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function J201DAtuCot(cCodPre, dDtEmi )
Local lRet       := .T.
Local aArea      := GetArea()
Local cMoedaNac  := SuperGetMv('MV_JMOENAC',,'01' )
Local nCotac     := 0

NXR->(DbSetOrder(1))

If NXR->(DbSeek( xFilial("NXR") + cCodPre))
	While !NXR->(Eof()) .and. NXR->NXR_FILIAL + NXR->NXR_CPREFT == xFilial('NXR') + cCodPre
		If NXR->NXR_ALTCOT == '2' // Se a cotação não foi alterada pelo usário na pré-fatura, é atualizada para a data de emissão da fatura com base nas regars de abertura de período.
			nCotac := JA201FConv(cMoedaNac, NXR->NXR_CMOEDA, 1000, '1', dDtEmi)[2]

			RecLock("NXR",.F.)
			NXR->NXR_COTAC := nCotac
			NXR->(MsUnlock())
			NXR->(DbCommit())
		EndIf

		NXR->(DbSkip())
	EndDo
Else
	lRet := .F.
EndIf

RestArea(aArea)

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J201DCotPag(cCodPre, dDtEmi )
Rotina para inserir as cotações do pagador na NXR com base na data de Reemissão da Pré.

@Params		cCodPre - Codigo da pré-fatura
@Params		dDtEmi	- Data de emissão da Pré

@author Luciano Pereira dos Santos
@since 26/11/12
@version 1.0
/*/
//-------------------------------------------------------------------
Function J201DCotPag(cCodPre, dDtEmi )
Local lRet      := .T.
Local cMoedaNac := SuperGetMv('MV_JMOENAC',,'01' )
Local aArea     := GetArea()
Local nCotac    := 0

NXG->(DbSetOrder(2)) // NXG_FILIAL+NXG_CPREFT
If NXG->( DbSeek( xFilial('NXG') + cCodPre ) )
	While !NXG->(Eof()) .and. NXG->NXG_FILIAL + NXG->NXG_CPREFT  == xFilial('NXG') + cCodPre
		nCotac := JA201FConv(cMoedaNac, NXG->NXG_CMOE, 1000, '2', dDtEmi,,cCodPre)[2]
		J201DCotac(cCodPre, NXG->NXG_CMOE, nCotac, "1" )
		NXG->(DbSkip())
	EndDo
Else
	lRet := .F.
EndIf

RestArea(aArea)

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J201DVinc(cClien, cloja, cCaso, cContr, cJunc)
Rotina para verificar se o caso esta vinculado a contratos de fixo e hora em uma mesma junção.
Caso esteja, os timesheets serão vinculados somente no contrato que cobre hora.

@Params		cClien	- Cliente do Caso
@Params		cloja	- Loja do Caso
@Params		cCaso	- Número do Caso
@Params		cCaso	- Contrato vinculado ao Caso
@Params		cJunc	- Código da Junção do contrato

@author Luciano Pereira dos Santos
@since 28/04/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J201DVinc(cClien, cloja, cCaso, cContr, cJunc)
Local lRet      := .F.
Local aArea	    := GetArea()
Local cTpHon    := JurGetDados("NT0",1,xFilial("NT0")+cContr, "NT0_CTPHON")
Local cCobH	    := JurGetDados("NRA",1,xFilial("NRA")+cTpHon, "NRA_COBRAH")
Local cCobF	    := JurGetDados("NRA",1,xFilial("NRA")+cTpHon, "NRA_COBRAF")
Local lVincTS   := SuperGetMv('MV_JVINCTS ',,.T.)
Local cQuery    := ""
Local cQryRes   := ""

If (cCobH == "2" .AND. cCobF == "1" .AND. lVincTS) // é um contrato de fixo e vincula TS

	//Verifica se o caso esta em um outro contrato cobre hora e pertencente a mesma junção
	cQuery := "SELECT NUT.R_E_C_N_O_ " + CRLF
	cQuery +=     " FROM " + RetSqlName("NUT") + " NUT, " + CRLF
	cQuery +=          " " + RetSqlName("NT0") + " NT0, " + CRLF
	cQuery +=          " " + RetSqlName("NRA") + " NRA, " + CRLF
	cQuery +=          " " + RetSqlName("NW3") + " NW3  " + CRLF
	cQuery +=    " WHERE NUT.NUT_FILIAL = '" + xFilial("NUT") +"' " + CRLF
	cQuery +=      " AND NT0.NT0_FILIAL = '" + xFilial("NT0") +"' " + CRLF
	cQuery +=      " AND NW3.NW3_FILIAL = '" + xFilial("NW3") +"' " + CRLF
	cQuery +=      " AND NRA.NRA_FILIAL = '" + xFilial("NRA") +"' " + CRLF
	cQuery +=      " AND NUT.NUT_CCLIEN = '"+cClien+"' " + CRLF
	cQuery +=      " AND NUT.NUT_CLOJA  = '"+cloja+"' " + CRLF
	cQuery +=      " AND NUT.NUT_CCASO  = '"+cCaso+"' " + CRLF
	cQuery +=      " AND NUT.NUT_CCONTR = NT0.NT0_COD " + CRLF
	cQuery +=      " AND NRA.NRA_COD    = NT0.NT0_CTPHON " + CRLF
	cQuery +=      " AND NW3.NW3_CCONTR = NUT.NUT_CCONTR " + CRLF
	cQuery +=      " AND NW3.NW3_CJCONT = '"+cJunc+"' " + CRLF
	cQuery +=      " AND NRA.NRA_COBRAH = '1' " + CRLF
	cQuery +=      " AND NRA.NRA_COBRAF = '2' " + CRLF
	cQuery +=      " AND NUT.D_E_L_E_T_ = ' ' " + CRLF
	cQuery +=      " AND NT0.D_E_L_E_T_ = ' ' " + CRLF
	cQuery +=      " AND NW3.D_E_L_E_T_ = ' ' " + CRLF
	cQuery +=      " AND NRA.D_E_L_E_T_ = ' ' " + CRLF

	cQuery  := ChangeQuery(cQuery, .F.)
	cQryRes := GetNextAlias()

	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQryRes, .T., .F. )

	lRet := (cQryRes)->(EOF())

	(cQryRes)->(DbCloseArea())

Else
	lRet 	:= .F.
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J201DVldCs(aCasosNew, aCasos )
Rotina para verificar e remover casos que estavam vinculados à pré-fatura
que não foram processados na reemissão.

@Param   aCasosNew - Casos processados pela reemissão da pré-fatura
@Param   aCasos    - Casos da pré-fatura original

@Example Um caso que foi removido de uma fatura adicional e não tem mais ligação
com a pré-fatura.

@author Luciano Pereira dos Santos
@since 28/04/16
@version 1.0
/*/
//-------------------------------------------------------------------
Function J201DVldCs(aCasosNew, aCasos)
Local nI := 0

For nI := 1 to Len(aCasos)

	If aScan( aCasosNew , {|ax| ax[1]==aCasos[nI][1]} ) == 0

		If NX1->(DbSeek(aCasos[nI][1]))
			RecLock("NX1",.F., .F., .F., .T.)
			NX1->(DbDelete())
			NX1->(MsUnlock())
			NX1->(DbCommit())
		EndIf

	EndIf

Next nI

Return



//-------------------------------------------------------------------
/*/{Protheus.doc} J201DAtivC(cCodAtiv, aAtivid)
Rotina pra retornar se a atividadde do timeSheet é não cobravel fazendo
cache no array aAtivid
Melhoria de performace para emissão de pré-fatura.

@Param cCodAtiv codigo da atividade
@Param aAtivid  array com o cache da tabela

@Return lCobra .T. atividade cobrável

@author Luciano Pereira dos Santos
@since 30/01/17
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J201DAtivC(cCodAtiv, aAtivid)
Local lCobra := .T.
Local nPos   := 0

Default cCodAtiv := ""
Default aAtivid  := {}

If !Empty(cCodAtiv)
	If Len(aAtivid) > 0 .And. ( ( nPos := aScan(aAtivid, {|aX| aX[1] == cCodAtiv}) ) > 0 )
		lCobra := aAtivid[nPos][2]
	Else
		lCobra := JurGetDados('NRC', 1, xFilial('NRC') + cCodAtiv, 'NRC_TEMPOZ') == '1'
		aAdd(aAtivid, {cCodAtiv, lCobra})
	EndIf
EndIf

Return lCobra

