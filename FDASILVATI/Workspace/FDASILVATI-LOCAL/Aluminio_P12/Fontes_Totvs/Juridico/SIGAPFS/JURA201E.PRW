#INCLUDE "PROTHEUS.CH"


//TIPO EXEC = 1 (EMISSÃO DE PRÉ)
//-------------------------------------------------------------------
/*/{Protheus.doc} JA201ECont(oParams, cCodPre)

Rotina para Totalizar os do Contrato

@author David G. Fernandes
@since 19/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA201ECont(oParams, cCodPre, cCMOEDFT, cNVVCOD, cNW2COD, cCRELAT)

Local aRet 		:= {.F., "JA201ECont"}
Local aArea		:= GetArea()
Local cQueryCont	:= ""
Local cQryRes		:= GetNextAlias()
Local cQueryTS	:= ""
Local cQryResTS	:= GetNextAlias()
//Local cQueryFA	:= ""
//Local cQryResFA	:= GetNextAlias()
Local cQueryFX	:= ""
Local cQryResFX	:= GetNextAlias()
Local cQueryNX5	:= ""
Local cQryResNX5	:= GetNextAlias()

Local cCONTR		:= ""
Local cCLIEN		:= ""
Local cLOJA		:= ""

Local nVDESP		  := 0
Local nVTSTAB		:= 0
Local nVTAB		  := 0
Local nVTS			  := 0
Local nVTSVinc  := 0 //Considerar como valor de TSs vinculados, incluindo não cobráveis
Local nVTSFat   := 0
Local nVLDESC		:= 0
Local nVDESCO		:= 0
Local nVACRES		:= 0
Local nHonFxFat	:= 0

Local aConvLanc	:= {}
Local nVlFAdHon	:= 0
Local nVlFAdTab	:= 0
Local nVlFAdDes	:= 0
Local nVTAXA1		:= 0
Local nVTAXA2		:= 0
Local nVTAXA3		:= 0
Local nVTAXA4		:= 0

Local cMoedaTS	:= ""
Local nTempo		:= 0
Local nDespesas	:= 0
Local nTab			:= 0
Local nTSTab		:= 0
Local nHon			:= 0
Local nHonLim		:= 0
Local nDesp		:= 0
Local nFixo		:= 0

Local nVlLimite	:= 0
Local nHonLimFat	:= 0
Local nSaldoProx	:= 0
Local nSaldoFat	:= 0
Local nUtilFat	:= 0

Local nHonPartFx	:= 0
Local nHonFxExc  := 0      //Fixo sem desconto ou atualização monetária para cálculo do excedente
Local nHoraMedio	:= 0
Local nHonExHora	:= 0
Local nHonExFixo	:= 0

Local nHonLimite	:= 0
Local nSaldoUtil	:= 0
Local nDescLimite	:= 0
Local nVTSFLim      := 0    //Valor de TS que está sendo de fato faturado para cálculo do limite geral

Local cNRACOBRAH	:= ""
Local cNRACOBRAF	:= ""
Local cNRANCOBRA	:= ""
Local cNT0TPCEXC	:= ""
Local nNT0VLRLIF	:= 0
Local cNT0CMOELI	:= ""
Local nNT0PERCD 	:= 0
Local cNT0CMOEF		:= ""
Local nNT0VLRBAS	:= 0
Local nNT0LIMEXH	:= 0
Local nNT0SALDOI	:= 0
Local cNT0TPFX		:= ""
Local nNT0PERFIX	:= 0
Local nNT0PEREX		:= 0
Local cNT0CALFX		:= ""
Local nNT0VLRLI		:= 0
Local cNT0TPDIV		:= ""
Local cCTBCVL		:= ""
Local cCFACVL		:= ""
Local cCFXCVL		:= ""
Local cNT0CPART1	:= ""
Local cNT0CTPHON	:= ""
Local cNT0FIXEXC	:= ""

Local nNT1VALOR		:= 0
Local dNT1DataVe	:= CtoD("")
Local cNT0TpCorr	:= ""
Local cNT0CIndic	:= ""
Local dNT0DTBase	:= CtoD("")
Local cNT0Percor	:= ""
Local nValorFix		:= 0
Local nVlrCorri		:= 0

Local cFlagTS		:= ""
Local cFlagDP		:= ""
Local cFlagLT		:= ""
Local cFlagFX		:= ""

Local cFatura	:= ""
Local cEscr		:= ""
Local cSituac	:= ""
Local cNT1CMOEF	:= ""
Local aLimite	:= {0,0,0,0,.T.,""}
Local nVlTSLim	:= 0
Local nVlLTLim	:= 0
Local nVlFXLim	:= 0
Local nVlFALim	:= 0
Local lFaixa	:= .F. //Indica se o tipo de honorários do contrato é por faixa de faturamento, seja por Hora, Valor ou Quantidade de Casos
Local lExcede	:= .F. //Indica se tem tratamento de excedente (Misto e Mínimo) ou se tem limite. Usado para ajustar o Valor de TS faturado do Caso
Local lTotLimt	:= .F. //Indica se todo o limite foi utilizado (parametro para ajustar o valor dos casos na rotina J203HDivCas() )
Local cMoePag := "", cClienNT0, cLojaNT0
Local lJ170GRAVA  := FindFunction("J170GRAVA")
Local nDecHon   := 0
Local nDecTs    := 0
Local nDecTab   := 0
Local nDecDep   := 0
Local nDecTsTab := 0
Local aFatAdic  := {}


If oParams:GetTpExec() $ "3|4|5|MS" //minuta de Pré / Minuta de Fatura / Emissão de Fatura
	cFatura   := oParams:GetMarkFat()
	cEscr     := oParams:GetMarkEsc()
	nDecHon   := TamSX3('NXB_VLFATH')[2]
	If NXB->(FieldPos('NXB_VTS')) > 0
		nDecTs    := TamSX3('NXB_VTS')[2]
	Else
		nDecTs    := 2
	EndIf
	If NXB->(FieldPos('NXB_VTAB')) > 0
		nDecTab   := TamSX3('NXB_VTAB')[2]
	Else
		nDecTab   := 2
	EndIf
	If NXB->(FieldPos('NXB_VTSTAB')) > 0
		nDecTsTab := TamSX3('NXB_VTSTAB')[2]
	Else
		nDecTsTab := 2
	EndIf
	nDecDep   := TamSX3('NXB_VLFATD')[2]
Else
	cFatura   := ""
	cEscr     := ""
	nDecHon   := TamSX3('NX8_VHON')[2]
	nDecTs    := TamSX3('NX8_VTS')[2]
	nDecTab   := TamSX3('NX8_VTAB')[2]
	nDecDep   := TamSX3('NX8_VDESP')[2]
	nDecTsTab := TamSX3('NX8_VTSTAB')[2]
EndIf


//Soma as informações dos casos e traz as condições
cQueryCont 	:=  "SELECT	NT0.NT0_COD, "+CRLF
cQueryCont 	+=        " NT0.NT0_CCLIEN, "+CRLF
cQueryCont 	+=        " NT0.NT0_CLOJA, "+CRLF
cQueryCont 	+=        " SUM(A.VDESP) VDESP, "+CRLF
cQueryCont 	+=        " SUM(A.VTSTAB) VTSTAB, "+CRLF
cQueryCont 	+=        " SUM(A.VTAB) VTAB, "+CRLF
cQueryCont 	+=        " SUM(A.VTS) VTS, "+CRLF

cQueryCont 	+=        " SUM(A.VTSVINC) VTSVINC, "+CRLF

cQueryCont 	+=        " MIN(A.TEMTS) TEMTS, "+CRLF
cQueryCont 	+=        " MIN(A.TEMDP) TEMDP, "+CRLF
cQueryCont 	+=        " MIN(A.TEMLT) TEMLT, "+CRLF
cQueryCont 	+=        " MIN(A.TEMFX) TEMFX, "+CRLF
cQueryCont 	+=        " MIN(A.TEMFA) TEMFA, "+CRLF
cQueryCont 	+=        " SUM(A.VDESCO)	VDESCO, "+CRLF
cQueryCont 	+=        " SUM(A.VLDESC)	VLDESC, "+CRLF
cQueryCont 	+=        " NRA.NRA_COBRAH, "+CRLF
cQueryCont 	+=        " NRA.NRA_COBRAF, "+CRLF
cQueryCont 	+=        " NRA.NRA_NCOBRA, "+CRLF
cQueryCont 	+=        " NT0.NT0_TPCEXC, "+CRLF
cQueryCont 	+=        " NT0.NT0_VLRLIF, "+CRLF
cQueryCont 	+=        " NT0.NT0_CMOELI, "+CRLF
cQueryCont 	+=        " NT0.NT0_PERCD, "+CRLF
cQueryCont 	+=        " NT0.NT0_CMOEF, "+CRLF
cQueryCont 	+=        " NT0.NT0_VLRBAS, "+CRLF
cQueryCont 	+=        " NT0.NT0_LIMEXH, "+CRLF
cQueryCont 	+=        " NT0.NT0_SALDOI, "+CRLF
cQueryCont 	+=        " NT0.NT0_TPFX, "+CRLF
cQueryCont 	+=        " NT0.NT0_PERFIX, "+CRLF
cQueryCont 	+=        " NT0.NT0_PEREX, "+CRLF
cQueryCont 	+=        " NT0.NT0_CALFX, "+CRLF
cQueryCont 	+=        " NT0.NT0_VLRLI, "+CRLF
cQueryCont 	+=        " NT0.NT0_TPVDIV, "+CRLF
cQueryCont 	+=        " NT0.NT0_CTBCVL, "+CRLF
cQueryCont 	+=        " NT0.NT0_CFACVL, "+CRLF
cQueryCont 	+=        " NT0.NT0_CFXCVL, "+CRLF
cQueryCont 	+=        " NT0.NT0_CPART1, "+CRLF
cQueryCont 	+=        " NT0.NT0_CTPHON, "+CRLF
cQueryCont 	+=        " NT0.NT0_FIXEXC "+CRLF
If oParams:GetTpExec() $ "126"
	cQueryCont 	+=  " FROM ( "+CRLF
	cQueryCont 	+=        " SELECT NX1.NX1_CCONTR CCONTR, NX1.NX1_VDESP VDESP, NX1.NX1_VTSTAB VTSTAB, NX1.NX1_VTAB VTAB, NX1.NX1_VTS VTS, "+CRLF
	If NX1->(FieldPos('NX1_VTSVIN')) > 0
		cQueryCont +=              " NX1.NX1_VTSVIN VTSVINC, "+CRLF
	Else
		cQueryCont +=              " 0 VTSVINC, "+CRLF
	EndIf
	cQueryCont 	+=               " NX1.NX1_VDESCO VDESCO, NX1.NX1_VLDESC VLDESC, NX1.NX1_TS TEMTS, NX1.NX1_DESP TEMDP, NX1.NX1_LANTAB TEMLT, '2' TEMFX, '2' TEMFA "+CRLF
	cQueryCont 	+=          " FROM " + RetSqlName("NX1") + " NX1 (NOLOCK)"+CRLF
	cQueryCont 	+=         " WHERE NX1.NX1_FILIAL = '" + xFilial("NX1") +"' "+CRLF
	cQueryCont 	+=           " AND NX1.NX1_CPREFT = '" + cCodPre +"' "+CRLF
	cQueryCont 	+=           " AND NX1.D_E_L_E_T_ = ' ' "+CRLF
	cQueryCont 	+=         " UNION ALL "+CRLF
	// Se os casos forem incluídos na 201C, não precisa deste bloco para FX e FZ

	If oParams:GetSituac() == "1"  //Conferência
		cQueryCont 	+= " SELECT NT1.NT1_CCONTR CCONTR, 0 VDESP, 0 VTSTAB, 0 VTAB, 0 VTS, 0 VTSVINC,  "+CRLF
		cQueryCont 	+=        " 0 VDESCO, 0 VLDESC, '2' TEMTS, '2' TEMDP, '2' TEMLT, '1' TEMFX, '2' TEMFA "+CRLF
		cQueryCont 	+=   " FROM " + RetSqlName("NT1") + " NT1 (NOLOCK), "+CRLF
		cQueryCont 	+= 		  " " + RetSqlName("NWE") + " NWE (NOLOCK) "+CRLF
		cQueryCont 	+= 	" WHERE NT1.NT1_FILIAL = '" + xFilial("NT1") +"' "+CRLF
		cQueryCont 	+=    " AND	NWE.NWE_FILIAL = '" + xFilial("NWE") +"' "+CRLF
		cQueryCont 	+=    " AND NWE.NWE_CFIXO = NT1.NT1_SEQUEN "+CRLF
		cQueryCont 	+= 	  " AND	NWE.NWE_PRECNF = '" + cCodPre +"' "+CRLF
		cQueryCont 	+= 		" AND	NT1.D_E_L_E_T_ = ' ' "+CRLF
		cQueryCont 	+=    " AND	NWE.D_E_L_E_T_ = ' ' "+CRLF
		cQueryCont 	+= 	" UNION ALL "+CRLF
	Else
		cQueryCont 	+= " SELECT NT1.NT1_CCONTR CCONTR, 0 VDESP, 0 VTSTAB, 0 VTAB, 0 VTS, 0 VTSVINC, "+CRLF
		cQueryCont 	+= 				" 0 VDESCO, 0 VLDESC, '2' TEMTS, '2' TEMDP, '2' TEMLT, '1' TEMFX, '2' TEMFA "+CRLF
		cQueryCont 	+=   " FROM " + RetSqlName("NT1") + " NT1 (NOLOCK) "+CRLF
		cQueryCont 	+= 	" WHERE	NT1.NT1_FILIAL = '" + xFilial("NT1") +"' "+CRLF
		cQueryCont 	+= 		" AND	NT1.NT1_CPREFT = '" + cCodPre +"' "+CRLF
		cQueryCont 	+= 		" AND	NT1.D_E_L_E_T_ = ' ' "+CRLF
		cQueryCont 	+= 	" UNION ALL "+CRLF
	EndIf
	//Seleciona os contratos da pré-fatura sem lançamentos para serem removidos
	cQueryCont 	+= " SELECT NX8.NX8_CCONTR CCONTR, 0 VDESP, 0 VTSTAB, 0 VTAB, 0 VTS, 0 VTSVINC, "+CRLF
	cQueryCont 	+=        " 0 VDESCO, 0 VLDESC, '2' TEMTS, '2' TEMDP, '2' TEMLT, NX8.NX8_FIXO TEMFX, NX8.NX8_FATADC TEMFA "+CRLF
	cQueryCont 	+=        " FROM " + RetSqlName("NX8") + " NX8 (NOLOCK) "+CRLF
	cQueryCont 	+=       " WHERE NX8.NX8_FILIAL = '" + xFilial("NX8") +"' "+CRLF
	cQueryCont 	+=         " AND NX8.NX8_CPREFT = '" + cCodPre +"' "+CRLF
	cQueryCont 	+=         " AND NOT EXISTS (SELECT NX1.R_E_C_N_O_ "+CRLF
	cQueryCont 	+=  		  			        " FROM " + RetSqlName("NX1") + " NX1 (NOLOCK) "+CRLF
	cQueryCont 	+=  						   " WHERE NX1.NX1_FILIAL = '" + xFilial("NX1") +"' "+CRLF
	cQueryCont 	+=  						     " AND NX1.NX1_CCONTR = NX8.NX8_CCONTR "+CRLF
	cQueryCont 	+=  						     " AND NX1.NX1_CPREFT = '" + cCodPre +"' "+CRLF
	cQueryCont 	+=  						     " AND NX1.D_E_L_E_T_ = ' ' ) "+CRLF
	cQueryCont 	+= " AND NX8.D_E_L_E_T_ = ' ' "+CRLF
	cQueryCont 	+= " UNION ALL "+CRLF

	cQueryCont 	+=   " SELECT NVV.NVV_CCONTR CCONTR, 0 VDESP, 0 VTSTAB, 0 VTAB, 0 VTS, 0 VTSVINC, "+CRLF
	cQueryCont 	+=          " 0 VDESCO, 0 VLDESC, '2' TEMTS, '2' TEMDP, '2' TEMLT, '2' TEMFX, '1' TEMFA	 "+CRLF
	cQueryCont 	+=     " FROM " + RetSqlName("NVV") + " NVV (NOLOCK) "+CRLF
	cQueryCont 	+=    " WHERE NVV.NVV_FILIAL = '" + xFilial("NVV") +"' "+CRLF
	cQueryCont 	+=      " AND NVV.NVV_CPREFT = '" + cCodPre +"' "+CRLF
	cQueryCont 	+=      " AND NVV.D_E_L_E_T_ = ' ' "+CRLF
	cQueryCont 	+= 		  " ) A, "+CRLF
Else
	cQueryCont 	+= 	" FROM ( "+CRLF
	cQueryCont 	+= 			  " SELECT NXC.NXC_CCONTR CCONTR, NXC.NXC_VLDESP VDESP, NXC.NXC_VLTSTB VTSTAB, NXC.NXC_VLTAB VTAB, NXC.NXC_VLTS VTS, " + CRLF
	If NXC->(FieldPos('NXC_VTSVIN')) > 0
		cQueryCont +=              " NXC.NXC_VTSVIN VTSVINC, "+CRLF
	Else
		cQueryCont +=              " 0 VTSVINC, "+CRLF
	EndIf
	cQueryCont 	+=               " NXC.NXC_DRATL VDESCO, NXC.NXC_DRATE VLDESC, " + CRLF
	cQueryCont 	+=               " CASE WHEN NXC_VLTS > 0 THEN '1' ELSE '2' END TEMTS, " + CRLF
	cQueryCont 	+=               " CASE WHEN NXC_VLDESP > 0 THEN '1' ELSE '2' END TEMDP, " + CRLF
	cQueryCont 	+=               " CASE WHEN NXC_VLTAB  > 0 THEN '1' ELSE '2' END TEMLT, " + CRLF
	cQueryCont 	+=               " '2' TEMFX, " + CRLF
	cQueryCont 	+=               " '2' TEMFA " + CRLF
	cQueryCont 	+=          " FROM " + RetSqlName("NXC") + " NXC (NOLOCK) " + CRLF
	cQueryCont 	+=         " WHERE NXC.NXC_FILIAL	= '" + xFilial("NXC") +"' "+CRLF
	cQueryCont 	+=           " AND NXC.NXC_CFATUR	= '" + cFatura +"' "+CRLF
	cQueryCont 	+=           " AND NXC.NXC_CESCR	= '" + cEscr +"' "+CRLF
	cQueryCont 	+=           " AND NXC.D_E_L_E_T_ = ' '  " + CRLF
	cQueryCont 	+=         " UNION ALL " + CRLF
	cQueryCont 	+= 				" SELECT NT1.NT1_CCONTR CCONTR, 0 VDESP, 0 VTSTAB, 0 VTAB, 0 VTS, 0 VTSVINC, " + CRLF
	cQueryCont 	+= 				       " 0 VDESCO,  0 VLDESC, '2' TEMTS, '2' TEMDP, '2' TEMLT, '1' TEMFX, '2' TEMFA " + CRLF
	cQueryCont 	+= 				  " FROM " + RetSqlName("NT1") + " NT1 (NOLOCK) " + CRLF
	cQueryCont 	+=         " WHERE NT1.NT1_FILIAL = '" + xFilial("NT1") +"' "+CRLF
	cQueryCont 	+=           " AND NT1.NT1_SEQUEN IN ( SELECT NWE.NWE_CFIXO " + CRLF
	cQueryCont 	+=                                     " FROM " + RetSqlName("NWE") + " NWE (NOLOCK) " + CRLF
	cQueryCont 	+=                                    " WHERE NWE.NWE_FILIAL	= '" + xFilial("NWE") +"' "+CRLF
	cQueryCont 	+=                                      " AND NWE.NWE_CFATUR	= '" + cFatura +"' "+CRLF
	cQueryCont 	+=                                      " AND	NWE.NWE_CESCR	= '" + cEscr +"' "+CRLF
	cQueryCont 	+=                                      " AND	NWE.D_E_L_E_T_ = ' ' " + CRLF
	cQueryCont 	+=                                  " ) " + CRLF
	cQueryCont 	+=          " AND NT1.D_E_L_E_T_ = ' ' " + CRLF
	cQueryCont 	+=        " UNION ALL  " + CRLF
	cQueryCont 	+=       " SELECT NVV.NVV_CCONTR CCONTR, 0 VDESP, 0 VTSTAB, 0 VTAB, 0 VTS, 0 VTSVINC,  " + CRLF
	cQueryCont 	+=              " 0 VDESCO, 0 VLDESC, '2' TEMTS, '2' TEMDP, '2' TEMLT, '2' TEMFX, '1' TEMFA	  " + CRLF
	cQueryCont 	+=         " FROM " + RetSqlName("NVV") + " NVV (NOLOCK) " + CRLF
	cQueryCont 	+=        " WHERE	NVV.NVV_FILIAL = '" + xFilial("NVV") +"' "+CRLF
	cQueryCont 	+=          " AND NVV.NVV_COD IN ( SELECT	NWD.NWD_CFTADC " + CRLF
	cQueryCont 	+=                                 " FROM	" + RetSqlName("NWD") + " NWD (NOLOCK) " + CRLF
	cQueryCont 	+=                                " WHERE NWD.NWD_FILIAL	= '" + xFilial("NWD") +"' "+CRLF
	cQueryCont 	+=                                  " AND NWD.NWD_CFATUR	= '" + cFatura +"' "+CRLF
	cQueryCont 	+=                                  " AND NWD.NWD_CESCR	= '" + cEscr +"' "+CRLF
	cQueryCont 	+=                                  " AND NWD.D_E_L_E_T_ = ' ' " + CRLF
	cQueryCont 	+=                             " ) " + CRLF
	cQueryCont 	+=          " AND NVV.D_E_L_E_T_ = ' '	" + CRLF
	cQueryCont 	+= 		 " ) A, "+CRLF
EndIf
cQueryCont 	+=        " " + RetSqlName("NT0") + " NT0 (NOLOCK), " + CRLF
cQueryCont 	+=        " " + RetSqlName("NRA") + " NRA (NOLOCK) "+CRLF
cQueryCont 	+=  " WHERE NT0.NT0_FILIAL	= '" + xFilial("NT0") +"' "+CRLF
cQueryCont 	+=    " AND NRA.NRA_FILIAL	= '" + xFilial("NRA") +"' "+CRLF
cQueryCont 	+=    " AND	A.CCONTR = NT0.NT0_COD "+CRLF
cQueryCont  +=    " AND NT0.NT0_ATIVO  = '1' "+CRLF
cQueryCont 	+=    " AND	NT0.NT0_CTPHON = NRA.NRA_COD "+CRLF
cQueryCont 	+=    " AND	NT0.D_E_L_E_T_ = ' ' "+CRLF
cQueryCont 	+=    " AND	NRA.D_E_L_E_T_ = ' ' "+CRLF
cQueryCont 	+=  " GROUP BY NT0.NT0_COD, "+CRLF
cQueryCont 	+=           " NT0.NT0_CCLIEN, "+CRLF
cQueryCont 	+=           " NT0.NT0_CLOJA, "+CRLF
cQueryCont 	+=           " NRA.NRA_COBRAH, "+CRLF
cQueryCont 	+=           " NRA.NRA_COBRAF, "+CRLF
cQueryCont 	+=           " NRA.NRA_NCOBRA, "+CRLF
cQueryCont 	+=           " NT0.NT0_TPCEXC, "+CRLF
cQueryCont 	+=           " NT0.NT0_VLRLIF, "+CRLF
cQueryCont 	+=           " NT0.NT0_CMOELI, "+CRLF
cQueryCont 	+=           " NT0.NT0_PERCD, "+CRLF
cQueryCont 	+=           " NT0.NT0_CMOEF, "+CRLF
cQueryCont 	+=           " NT0.NT0_VLRBAS, "+CRLF
cQueryCont 	+=           " NT0.NT0_LIMEXH, "+CRLF
cQueryCont 	+=           " NT0.NT0_SALDOI, "+CRLF
cQueryCont 	+=           " NT0.NT0_TPFX, "+CRLF
cQueryCont 	+=           " NT0.NT0_PERFIX, "+CRLF
cQueryCont 	+=           " NT0.NT0_PEREX, "+CRLF
cQueryCont 	+=           " NT0.NT0_CALFX, "+CRLF
cQueryCont 	+=           " NT0.NT0_VLRLI, "+CRLF
cQueryCont 	+=           " NT0.NT0_TPVDIV, "+CRLF
cQueryCont 	+=           " NT0.NT0_CTBCVL, "+CRLF
cQueryCont 	+=           " NT0.NT0_CFACVL, "+CRLF
cQueryCont 	+=           " NT0.NT0_CFXCVL, "+CRLF
cQueryCont 	+=           " NT0.NT0_CPART1, "+CRLF
cQueryCont 	+=           " NT0.NT0_CTPHON, "+CRLF
cQueryCont 	+=           " NT0.NT0_FIXEXC "+CRLF

cQueryCont := ChangeQuery(cQueryCont, .F.)
DbCommitAll() // Para efetivar a alteração no banco de dados (não impacta no rollback da trasação)
dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQueryCont ), cQryRes, .T., .F. )

//Zerar variáveis

While !(cQryRes)->(EOF())
	//Zera os acumuladore do contrato
	nHon          := 0
	nHonLim       := 0
	nDesp         := 0
	nFixo         := 0
	nDespesas     := 0
	nSaldoProx    := 0
	nUtilFat      := 0
	nSaldoUtil    := 0
	nHonFxFat     := 0
	nHonLimite    := 0
	nHonPartFx    := 0
	nHonFxExc     := 0
	nHonLimFat    := 0
	nHonExFixo    := 0
	nHonExHora    := 0
	nDescLimite   := 0
	nTSTab        := 0
	nTab          := 0
	nTS           := 0
	nVTSFat       := 0

	cCONTR     := (cQryRes)->NT0_COD
	aRet       := {.F., "JA201ECont NT0_COD: " + cCONTR}

	cCLIEN     := (cQryRes)->NT0_CCLIEN
	cLOJA      := (cQryRes)->NT0_CLOJA

	nVDESP     := Round((cQryRes)->VDESP, nDecDep)
	nVTSTAB    := Round((cQryRes)->VTSTAB, nDecTsTab)
	nVTAB      := Round((cQryRes)->VTAB, nDecTab)
	nVTS       := Round((cQryRes)->VTS, nDecTs)
	nVTSVinc   := (cQryRes)->VTSVINC
	cTemTS     := Alltrim((cQryRes)->TEMTS) //Tratamento para banco POSTGRES
	cTemDP     := Alltrim((cQryRes)->TEMDP)
	cTemLT     := Alltrim((cQryRes)->TEMLT)
	cTemFX     := Alltrim((cQryRes)->TEMFX)
	cTemFA     := Alltrim((cQryRes)->TEMFA)
	nVDESCO    := (cQryRes)->VDESCO
	nVLDESC    := (cQryRes)->VLDESC

	cNRACOBRAH := (cQryRes)->NRA_COBRAH
	cNRACOBRAF := (cQryRes)->NRA_COBRAF
	cNRANCOBRA := (cQryRes)->NRA_NCOBRA
	cNT0TPCEXC := (cQryRes)->NT0_TPCEXC
	nNT0VLRLIF := (cQryRes)->NT0_VLRLIF
	nNT0PERCD  := (cQryRes)->NT0_PERCD
	cNT0CMOELI := (cQryRes)->NT0_CMOELI
	cNT0CMOEF  := (cQryRes)->NT0_CMOEF
	nNT0VLRBAS := (cQryRes)->NT0_VLRBAS
	nNT0LIMEXH := (cQryRes)->NT0_LIMEXH
	nNT0SALDOI := (cQryRes)->NT0_SALDOI
	cNT0TPFX   := (cQryRes)->NT0_TPFX
	nNT0PERFIX := (cQryRes)->NT0_PERFIX
	nNT0PEREX  := (cQryRes)->NT0_PEREX
	cNT0CALFX  := (cQryRes)->NT0_CALFX
	nNT0VLRLI  := (cQryRes)->NT0_VLRLI
	cNT0TPDIV  := (cQryRes)->NT0_TPVDIV
	cNT0CPART1 := (cQryRes)->NT0_CPART1
	cNT0CTPHON := (cQryRes)->NT0_CTPHON
	cNT0FIXEXC := (cQryRes)->NT0_FIXEXC

	cCTBCVL    := (cQryRes)->NT0_CTBCVL
	cCFACVL    := (cQryRes)->NT0_CFACVL
	cCFXCVL    := (cQryRes)->NT0_CFXCVL

	// Somar o valor de TS dos Casos do contrato - o limite dos TS será acumulado adiante
	If cTemTS == "1"

		If oParams:GetTpExec() $ "126"
			cQueryTS := "	SELECT NX2.NX2_CMOTBH CMOETHB, SUM(NX2.NX2_TEMPOR  + NX2.NX2_HFCLI) TEMPOR "+CRLF
			cQueryTS += "	FROM " + RetSqlName("NX2") + " NX2 (NOLOCK) "+CRLF
			cQueryTS += "	WHERE	NX2.NX2_FILIAL	= '" + xFilial("NX2") +"' "+CRLF
			cQueryTS += "	AND	NX2.NX2_CCONTR = '" + cCONTR +"' "+CRLF
			cQueryTS += "	AND	NX2.NX2_CPREFT = '" + cCodPre +"' "+CRLF
			cQueryTS += "	AND	NX2.D_E_L_E_T_ = ' ' "+CRLF
			cQueryTS += "	GROUP BY NX2.NX2_CMOTBH "+CRLF
		Else
			cQueryTS := "	SELECT NXD.NXD_CMOEDT CMOETHB, SUM(NXD.NXD_HFREV  + NXD.NXD_HFCLI) TEMPOR "+CRLF
			cQueryTS += "	FROM " + RetSqlName("NXD") + " NXD (NOLOCK) "+CRLF
			cQueryTS += "	WHERE	NXD.NXD_FILIAL	= '" + xFilial("NXD") +"' "+CRLF
			cQueryTS += "	AND	NXD.NXD_CCONTR = '" + cCONTR +"' "+CRLF
			cQueryTS += "	AND	NXD.NXD_CFATUR = '" + cFatura +"' "+CRLF
			cQueryTS += "	AND	NXD.NXD_CESCR	= '" + cEscr +"' "+CRLF
			cQueryTS += "	AND	NXD.D_E_L_E_T_ = ' ' "+CRLF
			cQueryTS += "	GROUP BY NXD.NXD_CMOEDT "+CRLF
		EndIf

		cQueryTS := ChangeQuery(cQueryTS, .F.)
		DbCommitAll() // Para efetivar a alteração no banco de dados (não impacta no rollback da trasação)
		dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQueryTS ), cQryResTS, .T., .F. )

		cMoedaTS	:= (cQryResTS)->CMOETHB
		nTempo		:= (cQryResTS)->TEMPOR


		If (cNRACOBRAH == "1" .AND. cTemTS == "1" .AND. !Empty(cCodPre) ).OR. oParams:GetSituac() == "1"
			nHon := nHon + nVTS
		EndIf

		IF cTEMFA == "2" .AND. cNRANCOBRA == "1"  // Não Cobrável
			IF !oParams:GetSituac() == "1"    // soma se for conferência..
				nHon := 0
			EndIf
		EndIf

		nHonLim 	:= nHonLim + nHon

		(cQryResTS)->(dbCloseArea())

	EndIf

	// Somar o valor de Despesas dos casos
	If cTemDP == "1" .OR. nVDESP <> 0
		nDespesas := nVDESP
	EndIf


	// Somar o valor de Tabelado dos casos
	If cTemLT == "1"
		nTab   := nVTAB
		nTSTab := nVTSTAB
	EndIf

	If cTemFA == "1" //
		aFatAdic   := JurGetDados("NVV", 1 , xFilial("NVV") + cNVVCOD, {"NVV_CMOE1", "NVV_CMOE2", "NVV_CMOE4"})
		If !Empty(aFatAdic)
			aConvLanc := JA201FConv(cCMOEDFT, aFatAdic[1], 1000, oParams:GetTpExec(), oParams:GetDEmi() , oParams:GetCFilaImpr(), cCodPre )
			nVTAXA1   := aConvLanc[2]  // Moeda da Condição (Honorários)
			nVTAXA2   := aConvLanc[3]  // Moeda da Pré
			nVlFAdHon := nVTS

			aConvLanc := JA201FConv(cCMOEDFT, aFatAdic[2], 1000, oParams:GetTpExec(), oParams:GetDEmi() , oParams:GetCFilaImpr(), cCodPre )
			nVTAXA3   := aConvLanc[2] // Moeda da Condição (Despesas)
			nVTAXA2   := aConvLanc[3]
			nVlFAdDes := nDespesas

			aConvLanc := JA201FConv(cCMOEDFT, aFatAdic[3], 1000, oParams:GetTpExec(), oParams:GetDEmi() , oParams:GetCFilaImpr(), cCodPre )
			nVTAXA4   := aConvLanc[2]  // Moeda da Condição (Tabelados)
			nVTAXA2   := aConvLanc[3]  // Moeda da Pré
			nVlFAdTab := nVTAB

			IF ( oParams:GetTpExec() $ "1" .AND. oParams:GetSituac() != "1" ) // Emissão de pré
				J201DCotac(cCodPre, aFatAdic[1], nVTAXA1 ) //Adiciona a cotação Honorários
				J201DCotac(cCodPre, aFatAdic[2], nVTAXA3 ) //Adiciona a cotação Despesas
				J201DCotac(cCodPre, aFatAdic[3], nVTAXA4 ) //Adiciona a cotação Tabelados
			EndIf
		EndIf

		// Se condição NT0_CFACVL - Acumula valor do limite
		If cCFACVL == "1"
			nHonLim  := nHonLim  + nVlFAdHon + nVlFAdTab
		EndIF

		// Insere na NWD
		//Se for Emissão, insere na NWD, se for conferência, atualiza
		If 	( oParams:GetTpExec() $ "1" .AND. oParams:GetSituac() <> "1" )  //   Emissão de pré
			// NWD_SITUAC -> 1=Conferencia;2=Faturado;3=WO;4=Temporario
			RecLock("NWD",.T.)
			NWD->NWD_FILIAL   := xFilial("NWD")
			NWD->NWD_CFTADC   := cNVVCOD
			NWD->NWD_SITUAC   := "1"
			NWD->NWD_PRECNF   := cCodPre
			NWD->NWD_CANC     := "2"
			NWD->NWD_CODUSR   := oParams:GetCodUser()
			NWD->NWD_VALORH   := nVlFAdHon
			NWD->NWD_VALORT   := nVlFAdTab
			NWD->NWD_VALORD   := nVlFAdDes
			NWD->NWD_COTAC1   := nVTAXA1
			NWD->NWD_COTAC2   := nVTAXA2
			NWD->NWD_COTAC3   := nVTAXA3
			NWD->NWD_COTAC4   := nVTAXA4
			NWD->(MsUnlock())
			NWD->(DbCommit())

		Else

			If oParams:GetTpExec() $ "1|5" //Emitir Fatura / pré-fatura
				cSituac := "4"
			Else //Refazer pré
				cSituac := "1"
			EndIf

			NWD->(DbSetOrder(1)) //  NWD_FILIAL+NWD_CTS+NWD_SITUAC+NWD_PRECNF+NWD_CFATUR+NWD_CESCR+NWD_CWO
			If (NWD->(MsSeek( xFilial("NWD") + cNVVCOD + cSituac + cCodPre + cFatura + cEscr ) ))
				RecLock("NWD",.F., .F., .F., .T.)
				NWD->NWD_VALORH  := nVlFAdHon
				NWD->NWD_VALORT  := nVlFAdTab
				NWD->NWD_VALORD  := nVlFAdDes
				NWD->NWD_COTAC1  := nVTAXA1
				NWD->NWD_COTAC2  := nVTAXA2
				NWD->NWD_COTAC3  := nVTAXA3
				NWD->NWD_COTAC4  := nVTAXA4
				NWD->(MsUnlock())
				NWD->(DbCommit())

			EndIf

		EndIf

		nVTAB  := Round(nVlFAdTab, nDecHon)
		nHon   := Round(nVlFAdHon + nVlFAdTab, nDecHon)
		nDesp  := Round(nVlFAdDes , nDecDep)

	Else

		nHon   := Round(nHon + nTab, nDecHon)
		nDesp  := Round(nDesp + nDespesas , nDecDep)
		// SE condição NT0_CTBCVL - Considera Tabelado no valor do limite
		IF cCTBCVL == "1"
			nHonLim := nHonLim + nTab
		EndIf

	EndIf

	If nNT0VLRLIF > 0
		// Verifica se há valores a faturar (saldo prox fat - de fat anteriores) convertidos na moeda da pré
		nSaldoFat := Round(JURA201G( "1", cCMOEDFT, oParams:GetCFilaImpr(), cCONTR, oParams:GetTpExec(), oParams:GetDEmi(), cCodPre), nDecHon)
	EndIf

	// Processa os casos 'Por Hora'
	If (	cNRACOBRAH = "1" .AND. ;
		 (nNT0VLRLIF > 0 .OR. !Empty(cNT0CALFX)) .AND. ;
		 (cTemTS = "1" .OR. nSaldoFat > 0 .OR. nHonLim > 0 ).AND.;
		  cTemFA = "2" ;
		  )

		// Se tiver limite por Fatura ou Faturamento por Faixas  - Hora e Valor
		If nNT0VLRLIF > 0 .Or. !Empty(cNT0CALFX)

			//Processa Faturamento por Faixas  - Hora e Valor
			If !Empty(cNT0CALFX)
				//Rotina para cálculo das faixas por hora e valor, considerando o Tipo de Valor da NTR
				nHon := Round(JFxHrVr(cCodPre, cNT0TPFX, cNT0CALFX, cCONTR, nVTS, nTempo, oParams:GetTpExec()), nDecHon ) + nTab
				If cCTBCVL == "1"
					nHonLim := nHon
				Else
					nHonLim := nHon - nTab
				EndIf
				nHonFxFat := nHon - nTab  //Para alimentar os campos NX8_VFXFAT e NXB_VLHFV quando for faturamento por faixa
				lFaixa := .T.
			EndIf

			If nNT0VLRLIF > 0
				// Calcula o valor de Limite na moeda da pré
				aConvLanc := JA201FConv(cCMOEDFT, cNT0CMOELI, nNT0VLRLIF, oParams:GetTpExec(), oParams:GetDEmi() , oParams:GetCFilaImpr(), cCodPre )
				nVlLimite := Round(aConvLanc[1], nDecHon)

				//Cotação da pré para a moeda do limite
				If ( oParams:GetTpExec() $ "1" .AND. oParams:GetSituac() <> "1" ) // Emissão de pré
					J201DCotac(cCodPre, cNT0CMOELI, aConvLanc[2]   )
				EndIf

				//Se o valor TS > limite, o excedente ficará para a próxima fatura
				If nHonLim > nVlLimite
					nHonLimFat := nVlLimite
					nSaldoProx := nHonLim - nVlLimite
				Else
					///
					If nSaldoFat > 0
						If nHonLim + nSaldoFat <= nVlLimite
							nHonLimFat := nHonLim + nSaldoFat
							nUtilFat   := nSaldoFat
						Else
							nHonLimFat := nVlLimite
							nUtilFat   := nVlLimite - nHonLim
						EndIf

					Else
						nHonLimFat := nHonLim
					EndIf

				EndIf

				nHon      := nHon - nSaldoProx + nUtilFat
				nSaldoFat := nSaldoFat - nUtilFat + nSaldoProx

			EndIf

			nHonLim := nHon
		EndIf

	EndIf

	If 	cNRACOBRAF == "1"

		If cTEMFX == "1"
			If oParams:GetSituac() == "1"  //Conferência
				cQueryFX := "	SELECT NT1.NT1_VALORA, NT1.NT1_VALORB, NT1.NT1_SEQUEN, NT1.R_E_C_N_O_ as NT1_RECNO, "+CRLF
				cQueryFX += "          NT1.NT1_DATAIN, NT1.NT1_DATAFI "+CRLF
				cQueryFX +=   " FROM " + RetSqlName("NT1") + " NT1 (NOLOCK), "+CRLF
				cQueryFX +=            + RetSqlName("NWE") + " NWE (NOLOCK) "+CRLF
				cQueryFX +=  " WHERE NT1.NT1_FILIAL = '" + xFilial("NT1") +"' "+CRLF
				cQueryFX +=    " AND NWE.NWE_FILIAL = '" + xFilial("NWE") +"' "+CRLF
				cQueryFX +=    " AND NWE.NWE_CFIXO = NT1.NT1_SEQUEN "+CRLF
				cQueryFX +=    " AND NT1.NT1_CCONTR	= '" + cCONTR +"' "+CRLF
				cQueryFX +=    " AND NT1.NT1_SITUAC	= '1' "+CRLF
				If !Empty(cCodPre)//Se for pré-fatura
					cQueryFX += " AND NWE.NWE_PRECNF = '" + cCodPre +"' "+CRLF
				Else // Se for Fatura
					cQueryFX += "	AND NWE.NWE_CFATUR = '" + cFatura +"' "+CRLF
					cQueryFX += "	AND NWE.NWE_CESCR = '" +cEscr +"' "+CRLF
				EndIf
				cQueryFX += "	AND NT1.D_E_L_E_T_ = ' ' "+CRLF
				cQueryFX += "	AND NWE.D_E_L_E_T_ = ' ' "+CRLF
			Else
				cQueryFX := "	SELECT NT1.NT1_VALORA, NT1.NT1_VALORB, NT1.NT1_SEQUEN, NT1.R_E_C_N_O_ as NT1_RECNO, "+CRLF
				cQueryFX += "          NT1.NT1_DATAIN, NT1.NT1_DATAFI "+CRLF
				cQueryFX +=   " FROM " + RetSqlName("NT1") + " NT1 (NOLOCK) "+CRLF
				cQueryFX +=  " WHERE NT1.NT1_FILIAL = '" + xFilial("NT1") +"' "+CRLF
				cQueryFX +=    " AND NT1.NT1_CCONTR = '" + cCONTR +"' "+CRLF
				cQueryFX +=    " AND NT1.NT1_SITUAC = '1' "+CRLF
				//Se for pré-fatura
				If !Empty(cCodPre)
					cQueryFX += " AND NT1.NT1_CPREFT = '" + cCodPre +"' "+CRLF
				Else  // Se for fatura
					cQueryFX += "	AND NT1.NT1_SEQUEN IN ( SELECT NWE.NWE_CFIXO  "+CRLF
					cQueryFX +=                           " FROM " + RetSqlName("NWE") + " NWE (NOLOCK) "+CRLF
					cQueryFX +=                          " WHERE NWE.NWE_FILIAL = '" + xFilial("NWE") +"' "+CRLF
					cQueryFX +=                            " AND NWE.NWE_CFATUR = '" + cFatura +"' "+CRLF
					cQueryFX +=                            " AND NWE.NWE_CESCR = '" +cEscr +"' "+CRLF
					cQueryFX +=                            " AND NWE.D_E_L_E_T_ = ' ' "+CRLF
					cQueryFX +=                       " ) "+CRLF
				EndIf
				cQueryFX += " AND NT1.D_E_L_E_T_ = ' ' "+CRLF
			EndIf

			// Verificar: Vincular os TS se for emissão de fatura de fixo.
			// Vincular TS de todos os casos do contrato
			// Somente se o Tp Honorário do Contrato for Cobra H = '2' e Cob F = '1'

			cQueryFX := ChangeQuery(cQueryFX, .F.)
			DbCommitAll() // Para efetivar a alteração no banco de dados (não impacta no rollback da trasação)
			dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQueryFX ), cQryResFX, .T., .F. )

			TcSetField(cQryResFX,'NT1_VALORB','N',TamSX3('NT1_VALORB')[1],TamSX3('NT1_VALORB')[2])
			TcSetField(cQryResFX,'NT1_VALORA','N',TamSX3('NT1_VALORA')[1],TamSX3('NT1_VALORA')[2])
			TcSetField(cQryResFX,'NT1_DATAIN','D',TamSX3('NT1_DATAIN')[1],TamSX3('NT1_DATAIN')[2])
			TcSetField(cQryResFX,'NT1_DATAFI','D',TamSX3('NT1_DATAFI')[1],TamSX3('NT1_DATAFI')[2])
			TcSetField(cQryResFX,'NT1_RECNO','N',12,0)

			While !(cQryResFX)->(EOF())

				nNT1VALOR  := 0
				dNT1DataVe := CtoD("")
				cNT0TpCorr := ""
				cNT0CIndic := ""
				dNT0DTBase := CtoD("")
				cNT0Percor := ""
				nValorFix  := 0
				nVlrCorri  := 0

				NT1->( dbGoto((cQryResFX)->NT1_RECNO) )

				nNT1VALOR  := IIf(Empty(NT1->NT1_VALORA), NT1->NT1_VALORB , NT1->NT1_VALORA )

				If !Empty(NT1->NT1_CMOEDA)       // caso a parcela nao tenha moeda e usada como padra a moeda do contrato
					cNT1CMOEF :=  NT1->NT1_CMOEDA
				Else
					cNT1CMOEF :=  cNT0CMOEF
				EndIF

              // Moeda do agente pagador com base na tabela NT1.
              cClienNT0 := JurGetDados("NT0", 1, xFilial("NT0") + NT1->NT1_CCONTR, "NT0_CCLIEN")
              cLojaNT0  := JurGetDados("NT0", 1, xFilial("NT0") + NT1->NT1_CCONTR, "NT0_CLOJA")
              cMoePag := J201EMPag(NT1->NT1_CPREFT, cClienNT0, cLojaNT0, oParams:GetCFilaImpr(), cCMOEDFT)


				//Recalcula o valor base do fixo quando for Faixa de Faturamento (Quantidade de Casos) considerando os casos vinculados na pré-fatura.
				If !Empty(cNT0TPFX) .And. JUR96FAIXA(cNT0CTPHON)
					nNT1VALOR 	:= Round(JRecQtdCas(cFatura, cCodPre, cNT0TPFX, cCONTR, DtoS(NT1->NT1_DATAIN), DtoS(NT1->NT1_DATAFIN) ), nDecHon)
					lFaixa := .T.
					NT1->( RecLock("NT1", .F., .F., .F., .T.) )
					NT1->NT1_VALORB := nNT1VALOR
					NT1->NT1_VALORA := nNT1VALOR
					NT1->(MsUnlock())
					NT1->(DbCommit())

					nHonFxFat := nNT1VALOR

					//Grava na fila de sincronização
					If lJ170GRAVA
						J170GRAVA("NT0", xFilial("NT0") + cCONTR, "4")
					EndIf
				EndIf

				If (cQryResFX)->NT1_VALORA == 0

					dNT1DataVe := NT1->NT1_DATAVE

					//Converte a parte fixa na moeda da fatura
					aConvLanc 	:= JA201FConv(cCMOEDFT, cNT1CMOEF, nNT1VALOR, oParams:GetTpExec(), oParams:GetDEmi() , oParams:GetCFilaImpr(), cCodPre )
					nVTAXA1		:= aConvLanc[2] // Moeda da Condição (Fixo)
					nVTAXA2		:= aConvLanc[3]	// Moeda da Pré

					//Cotação da pré para a moeda do Fixo
					IF ( oParams:GetTpExec() $ "1" .AND. oParams:GetSituac() <> "1" ) // Emissão de pré
						J201DCotac(cCodPre, cNT1CMOEF, aConvLanc[2]   )
					EndIf

					cNT0TpCorr := JurGetDados("NT0", 1, xFilial("NT0") + (cQryRes)->NT0_COD, "NT0_TPCORR")
					cNT0CIndic := JurGetDados("NT0", 1, xFilial("NT0") + (cQryRes)->NT0_COD, "NT0_CINDIC")
					dNT0DTBase := JurGetDados("NT0", 1, xFilial("NT0") + (cQryRes)->NT0_COD, "NT0_DTBASE")
					cNT0Percor := JurGetDados("NT0", 1, xFilial("NT0") + (cQryRes)->NT0_COD, "NT0_PERCOR")

					If IIf( Empty(cNT0TpCorr), "1" , cNT0TpCorr ) == "1"
						nValorFix := NT1->NT1_VALORB

						NT1->( RecLock("NT1", .F., .F., .F., .T.) )
						NT1->NT1_VALORA := nValorFix
						NT1->NT1_DATAAT := Date()
						NT1->NT1_COTAC1 := nVTAXA1
						NT1->NT1_COTAC2 := nVTAXA2
						If Empty(NT1->NT1_CMOEDA)
							NT1->NT1_CMOEDA := cNT1CMOEF
						EndIf
						NT1->(MsUnlock())
						NT1->(DbCommit())
						//Grava na fila de sincronização
						If lJ170GRAVA
							J170GRAVA("NT0", xFilial("NT0") + (cQryRes)->NT0_COD, "4")
						EndIf
					Else

						nValorFix := NT1->NT1_VALORA
						IF cNT0TpCorr == "2" .And. !Empty(cNT0CIndic)
							nVlrCorri := JCorrIndic(NT1->NT1_VALORB, dNT0DTBase, dNT1DataVe, cNT0Percor, cNT0CIndic, "V")

							IF !nValorFix == Round(nVlrCorri, TamSX3('NT1_VALORA')[2])
								NT1->( RecLock("NT1", .F., .F., .F., .T.) )
								NT1->NT1_VALORA := Round(nVlrCorri , TamSX3('NT1_VALORA')[2])
								NT1->NT1_DATAAT := Date()
								NT1->NT1_COTAC1 := nVTAXA1
								NT1->NT1_COTAC2 := nVTAXA2
								If Empty(NT1->NT1_CMOEDA)
									NT1->NT1_CMOEDA := cNT1CMOEF
								EndIf
								NT1->(MsUnlock())
								NT1->(DbCommit())
								//Grava na fila de sincronização
								If lJ170GRAVA
									J170GRAVA("NT0", xFilial("NT0") + (cQryRes)->NT0_COD, "4")
								EndIf
							EndIf

						EndIf

					EndIf

				Else // grava somente as cotaçoes
				   If Empty(cMoePag)
				      cMoePag := cCMOEDFT
				   EndIf

					//Converte a parte fixa na moeda da fatura
					aConvLanc  := JA201FConv(cMoePag, cNT1CMOEF, nNT1VALOR, oParams:GetTpExec(), oParams:GetDEmi() , oParams:GetCFilaImpr(), cCodPre )
					nVTAXA1    := aConvLanc[2] // Moeda da Condição (Fixo)
					nVTAXA2    := aConvLanc[3] // Moeda da Pré

					//Cotação da pré para a moeda do Fixo
					IF ( oParams:GetTpExec() $ "1" .AND. oParams:GetSituac() <> "1" ) // Emissão de pré
						J201DCotac(cCodPre, cNT1CMOEF, aConvLanc[2]   )
					EndIf

					NT1->( RecLock("NT1", .F., .F., .F., .T.) )
					NT1->NT1_COTAC1 := nVTAXA2 //nVTAXA1
					NT1->NT1_COTAC2 := nVTAXA1 //nVTAXA2
					If Empty(NT1->NT1_CMOEDA)
						NT1->NT1_CMOEDA := cNT1CMOEF
					EndIf
					NT1->(MsUnlock())
					NT1->(DbCommit())
					//Grava na fila de sincronização
					If lJ170GRAVA
						J170GRAVA("NT0", xFilial("NT0") + (cQryRes)->NT0_COD, "4")
					EndIf

				EndIf

				//Converte a parte fixa na moeda da fatura
				aConvLanc  := JA201FConv(cCMOEDFT, cNT1CMOEF, nNT1VALOR, oParams:GetTpExec(), oParams:GetDEmi() , oParams:GetCFilaImpr(), cCodPre )
				nHonPartFx := Round(aConvLanc[1], nDecHon)
				nVTAXA1    := aConvLanc[2]
				nVTAXA2    := aConvLanc[3]

				//Cotação da pré para a moeda do Fixo
				IF ( oParams:GetTpExec() $ "1" .AND. oParams:GetSituac() <> "1" ) // Emissão de pré
					J201DCotac(cCodPre, cNT1CMOEF, nVTAXA1   )
				EndIf

				nHon  := nHon + nHonPartFx
				IF cCFXCVL == "1"
					nHonLim  := nHonLim + nHonPartFx
				EndIf

				nFixo := nFixo + nHonPartFx
				//Atualizar a Cotação na NWE
				//Se for Emissão, insere na NVZ, se for conferência, atualiza
				If 	( oParams:GetTpExec() $ "1" .AND. oParams:GetSituac() <> "1" )   //   Emissão de pré
					// NWD_SITUAC -> 1=Conferencia;2=Faturado;3=WO;4=Temporario
					RecLock("NWE",.T.)
					NWE->NWE_FILIAL    	:= xFilial("NWE")
					NWE->NWE_CFIXO		:= (cQryResFX)->NT1_SEQUEN
					NWE->NWE_SITUAC		:= "1"
					NWE->NWE_PRECNF		:= cCodPre
					NWE->NWE_CANC		:= "2"
					NWE->NWE_CODUSR		:= oParams:GetCodUser()
					NWE->NWE_CMOEDA		:= cNT1CMOEF
					NWE->NWE_COTAC1		:= nVTAXA1
					NWE->NWE_COTAC2		:= nVTAXA2
					If NWE->(FieldPos('NWE_VALORB')) > 0
						NWE->NWE_VALORB := NT1->NT1_VALORB
					EndIf
					If NWE->(FieldPos('NWE_VALORA')) > 0
						NWE->NWE_VALORA := NT1->NT1_VALORA
					EndIf
					If NWE->(FieldPos('NWE_DATAIN')) > 0
						NWE->NWE_DATAIN := (cQryResFX)->NT1_DATAIN
					EndIf
					If NWE->(FieldPos('NWE_DATAFI')) > 0
						NWE->NWE_DATAFI := (cQryResFX)->NT1_DATAFI
					EndIf

					NWE->(MsUnlock())
					NWE->(DbCommit())
					//Grava na fila de sincronização
					If lJ170GRAVA
						J170GRAVA("NT0", xFilial("NT0") + (cQryRes)->NT0_COD, "4")
					EndIf

				Else
					If oParams:GetTpExec() $ "3|4|5|MS" //Minuta de pré fatura / Minuta de Fatura / Fatura
						cSituac	:= "4"
					Else
						cSituac	:= "1"
					EndIf
					NWE->(DbSetOrder(1)) //  NWE_FILIAL+NWE_CFIXO+NWE_SITUAC+NWE_PRECNF+NWE_CFATUR+NWE_CESCR+NWE_CWO
					If (NWE->(MsSeek( xFilial("NWE") + (cQryResFX)->NT1_SEQUEN + cSituac + cCodPre + cFatura + cEscr ) ))
						RecLock("NWE",.F., .F., .F., .T.)
						NWE->NWE_COTAC1		:= nVTAXA1
						NWE->NWE_COTAC2		:= nVTAXA2
						NWE->NWE_CMOEDA		:= cNT1CMOEF
						NWE->(MsUnlock())
						NWE->(DbCommit())
						//Grava na fila de sincronização
						If lJ170GRAVA
							J170GRAVA("NT0", xFilial("NT0") + (cQryRes)->NT0_COD, "4")
						EndIf

					EndIf
				EndIf

				(cQryResFX)->(DbSkip())

			EndDo
			(cQryResFX)->(dbCloseArea())
		EndIf


		IF 	(cNRACOBRAH == "1" .AND. cNRACOBRAF == "1") .AND. ;
			cNT0TPCEXC <> " " .AND. ;
			(cTEMFX == "1" .OR. cTEMTS == "1")  .AND. ;
			cTEMFA == "2" //Casos de Hora e Fixo (Misto / Valor Mínimo)

			If (cNT0TPCEXC == "1")  // Excedente por Hora

				If nTempo <= 0
					nHoraMedio := 0
				Else
					nHoraMedio := nVTS / nTempo
				EndIf

				If nTempo > nNT0LIMEXH
					nHonExHora  := Round(( nTempo - nNT0LIMEXH ) * nHoraMedio, nDecHon)
					nHon  := nHonPartFx + nHonExHora + nTab
				else
					nHon := nHonPartFx + nTab
				EndIf

			Else //cNT0TPCEXC = "2" // Excedente por Valor

				aConvLanc := JA201FConv(cCMOEDFT, cNT0CMOEF, nNT0VLRBAS, oParams:GetTpExec(), oParams:GetDEmi() , oParams:GetCFilaImpr(), cCodPre )
				nHonFxExc := Round(aConvLanc[1], nDecHon)
				If nVTS > nHonFxExc
					nHonExFixo := nVTS - nHonFxExc
				EndIf
				nHon      := nHonPartFx + nHonExFixo + nTab

			EndIf

			//Reajusta o valor de limite geral para considerar o valor após o corte de excedente
			If cCTBCVL == "1" // Se considera tabelado no limite geral
				nHonLim := nHon
			Else
				nHonLim := nHon - nTab
			EndIf

		EndIf

	EndIf


	//Processa o limite geral para o contrato:
	If (nNT0VLRLI > 0) //.AND. (cTEMFA = "2")

		//Converte o valor acumulado para Limite na moeda do limite geral:
		aConvLanc  := JA201FConv(  cNT0CMOELI, cCMOEDFT, nHonLim, oParams:GetTpExec(), oParams:GetDEmi() , oParams:GetCFilaImpr(), cCodPre )
		nHonLimite := Round( aConvLanc[1], nDecHon)

		//Cotação da pré para a moeda do Limite do contrato
		IF ( oParams:GetTpExec() $ "1" .AND. oParams:GetSituac() <> "1" ) // Emissão de pré
			J201DCotac(cCodPre, cNT0CMOELI, aConvLanc[3]    )
		EndIf

		nSaldoUtil	:= Round(JURA201G( "2", cNT0CMOELI, oParams:GetCFilaImpr(), cCONTR,  oParams:GetTpExec(), oParams:GetDEmi(), cCodPre), nDecHon)

		// Se o valor Faturado for maior do limite total, deve aplicar o desconto do limite do excedente
		If ( nHonLimite + nSaldoUtil + nNT0SALDOI > nNT0VLRLI )

			nDescLimite := nHonLimite - ( nNT0VLRLI - nNT0SALDOI - nSaldoUtil )

			//Converte o excedente para a moeda da Fatura:
			aConvLanc   := JA201FConv(  cCMOEDFT, cNT0CMOELI, nDescLimite, oParams:GetTpExec(), oParams:GetDEmi() , oParams:GetCFilaImpr(), cCodPre )
			nDescLimite := Round(aConvLanc[1], nDecHon)

			If oParams:GetSituac() <> "1"  //se não for conferência...
				nHon       := nHonLim - nDescLimite
				nSaldoProx := nSaldoProx + nDescLimite // Acumula o desconto do limite do excedente no saldo próximo
			EndIf
			//adicionar os honorários que não foram considerados no limite:
			IF cCTBCVL == "2"
				nHon 	:= nHon + nTab
			EndIf
			If cCFACVL == "2"
				nHon 	:= nHon  + nVlFAdHon
			EndIF
			IF cCFXCVL == "2"
				nHon  	:= nHon + nHonPartFx
			EndIf

			If nHon < 0
				nHon := 0
			EndIf

		EndIf

		//Ajuste para que seja considerado o valor de TS que de fato vai ser cobrado, para tratar a questão da faixa e do Misto/Mínimo
		If nHonFxFat > 0
			nVTSFLim := nHonFxFat
		ElseIf nHonExHora > 0
			nVTSFLim := nHonExHora
		ElseIf nHonExFixo > 0
			nVTSFLim := nHonExFixo
		Else
			nVTSFLim := nHon - (nTab + nHonPartFx)
			lTotLimt := (nVTSFLim == 0) //Utilizou todo o limite de Faturamento
		EndIf

		//Distribui o valor entre FA, TS, FX, LT
		aLimite := J201EVlLm(nHon,nVTSFLim,nVlFAdHon,cCFACVL,nVTAB,cCTBCVL,nFixo,cCFXCVL)
		If aLimite[5]
			nVlFALim := aLimite[1]
			nVlTSLim := aLimite[2]
			nVlFXLim := aLimite[3]
			nVlLTLim := aLimite[4]
		Else
			aRet := {.F., aLimite[6] }
		EndIf

	EndIf

	//Ajustes para preenchimento dos campos de TSs Vinculados / TSs Faturados
	If cTEMTS == "1" .And. cNRACOBRAH == "1"
		If !(nNT0VLRLI > 0) //Limite Geral
			If nHonFxFat > 0 .And. nNT0VLRLIF <= 0           //Faixa de Faturamento Hora/Valor
				nVTSFat := nHonFxFat
				lExcede := .T.
			ElseIf nNT0VLRLIF > 0                            //Valor limite por fatura
				nVTSFat := nHon - (nTab + nFixo)
				If nVTSFat <> nVTS
					lExcede := .T.
				EndIf
			ElseIf cNRACOBRAF == "1" .AND. cNT0TPCEXC <> " " //Misto e Mínimo
				If cNT0FIXEXC == "2" //Misto
					nVTSFat := nHon - nTab
				Else //Mínimo
					nVTSFat := nHon - nTab - nHonPartFx
				EndIf
				lExcede := .T.
			Else
				nVTSFat := nVTS
			EndIf
		Else
			nVTSFat := nVlTSLim
			lExcede := .T.
		EndIf
	Else
		nVTSFat := 0
	EndIf

	//Calcula o rateio dos Fixo, Excedente e Limite entre os casos.
	If (nFixo != 0 .Or. lFaixa .Or. lExcede .Or. lTotLimt)
		J203HDivCas( cCodPre, cFatura, cEscr, cNVVCOD, cCONTR, nFixo, oParams, lFaixa, nHonFxFat, Iif(lExcede, nVTSFat, 0), lTotLimt)
	Else
		If Empty(cNVVCOD)
			oParams:SetResomaFt(.T.) //Informa que foi feito o rateio a fatura não pode ser sumarisada por buttom up na 203hconv
		EndIf
	EndIf


	If nVTS <= 0 .AND. cTemTS == "2"
		cFlagTS	:= "2"
	Else
		cFlagTS	:= "1"
	EndIf

	If nDesp <= 0  .AND. cTemDP == "2"
		cFlagDP	:= "2"
	Else
		cFlagDP	:= "1"
	EndIf

	If nTab <= 0  .AND. cTemLT == "2"
		cFlagLT	:= "2"
	Else
		cFlagLT	:= "1"
	EndIf

	If nFixo <= 0 .OR. !Empty(cNVVCOD)
		cFlagFX	:= "2"
	Else
		cFlagFX	:= "1"
	EndIf

	If Empty(cNVVCOD)
		cFlagFA	:= "2"
	Else
		cFlagFA	:= "1"
	EndIf

	IF !Empty(oParams:GetCFilaImpr())

		//Se for emitida pela fila de impressão, rateia o desconto / acréscimo:
		cQueryNX5 := " SELECT NX5.NX5_DESCH, NX5.NX5_PDESCH, NX5_ACRESH, NX5_PACREH "+CRLF
		cQueryNX5 +=   " FROM " + RetSqlName("NX5") + " NX5 (NOLOCK) "+CRLF
		cQueryNX5 +=  " WHERE NX5.NX5_FILIAL = '" + xFilial("NT1") +"' "+CRLF
		cQueryNX5 +=    " AND NX5.NX5_CODUSR = '" + oParams:GetCodUser() +"' "+CRLF
		cQueryNX5 +=    " AND NX5.NX5_COD    = '" + oParams:GetCFilaImpr() +"' "+CRLF
		cQueryNX5 +=    " AND NX5.D_E_L_E_T_ = ' ' "+CRLF

		cQueryNX5 := ChangeQuery(cQueryNX5, .F.)
		DbCommitAll() // Para efetivar a alteração no banco de dados (não impacta no rollback da trasação)
		dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQueryNX5 ), cQryResNX5, .T., .F. )
		If Empty (cCodPre)
			nVLDESC	:= (cQryResNX5)->NX5_DESCH
		EndIf
		nVACRES	:= (cQryResNX5)->NX5_ACRESH

		(cQryResNX5)->(dbCloseArea())
	EndIf

	// Insere o Contrato se tiver algum valor
	If 	!(	(nHon == 0 ) ;
		.AND. (nDesp  == 0 ) ;
		.AND. (nTab  == 0 .Or. (nTab > 0 .And. nHon == 0)) ;
		.AND. (nVLDESC  == 0 ) ;
		.AND. (nVACRES  == 0 ) ;
		.AND. (nFixo  == 0 ) ;
		.AND. (nVTS == 0 .Or. (nVTS > 0 .And. nHon == 0)) ;
		.AND. (nTSTab  == 0 ) ;
		.AND. (Iif(nDescLimite > 0, nHon > 0, nHon == 0 ));
		.AND. (nHonExFixo  == 0 ) ;
		.AND. (nHonExHora == 0 ) ;
		.AND. (cFlagFX <> '1' ) ;
		.AND. ( Empty(cNVVCOD) ) ;
		) .OR. (cTemTS == "1" .Or. cTemDP == "1" .OR. cTemLT == "1")

		If oParams:GetTpExec() $ "126"		 //Emissão de pré
			NX8->(dbSetOrder(1))  //NX8_FILIAL+NX8_CPREFT+NX8_CCONTR
			If !(NX8->(DbSeek(xFilial("NX8")+cCodPre+cCONTR)))
				RecLock("NX8",.T.)
				NX8->NX8_FILIAL	:= xFilial("NX8")
				NX8->NX8_CPREFT	:= cCodPre
				NX8->NX8_CCLIEN	:= cCLIEN
				NX8->NX8_CLOJA	:= cLOJA
				NX8->NX8_CCONTR	:= cCONTR
				NX8->NX8_CJCONT	:= cNW2COD
				NX8->NX8_VHON		:= nHon
				NX8->NX8_VDESP	:= nDesp
				NX8->NX8_VTAB		:= nVTAB
				NX8->NX8_VLDESC	:= nVLDESC
				NX8->NX8_VDESCO	:= nVDESCO
				NX8->NX8_VFIXO	:= nFixo
				NX8->NX8_VTS		  := nVTSFat
				If NX8->(FieldPos('NX8_VTSVIN')) > 0
					NX8->NX8_VTSVIN := nVTSVinc
				EndIf
				NX8->NX8_VTSTAB	:= nVTSTAB
				NX8->NX8_VEXLIM	:= nDescLimite
				NX8->NX8_VEXFX	:= nHonExFixo
				NX8->NX8_VEXHR	:= nHonExHora
				NX8->NX8_VFXFAT	:= nHonFxFat
				NX8->NX8_VUTFAT	:= nUtilFat
				NX8->NX8_VSLDPX	:= nSaldoProx
				NX8->NX8_CMOETH	:= cMoedaTS
				NX8->NX8_TSREV	:= "2"
				NX8->NX8_DSPREV	:= "2"
				NX8->NX8_TABREV	:= "2"
				NX8->NX8_CPARFX	:= ""
				NX8->NX8_CFTADC	:= cNVVCOD
				NX8->NX8_FIXO	:= cFlagFX
				NX8->NX8_FATADC	:= cFlagFA
				NX8->NX8_TS		:= cFlagTS
				NX8->NX8_DESP	:= cFlagDP
				NX8->NX8_LANTAB	:= cFlagLT
				NX8->NX8_CPART	:= cNT0CPART1
				NX8->NX8_VDESCT	:= nVLDESC + nVDESCO
				NX8->NX8_VLFALM	:= nVlFALim
				NX8->NX8_VLTSLM	:= nVlTSLim
				NX8->NX8_VLFXLM	:= nVlFXLim
				NX8->NX8_VLLTLM	:= nVlLTLim
				NX8->NX8_CTPHON	:= cNT0CTPHON
				NX8->(MsUnlock())
				NX8->(DbCommit())
			Else
				RecLock("NX8",.F.)
				NX8->NX8_CCLIEN	:= cCLIEN
				NX8->NX8_CLOJA	:= cLOJA
				NX8->NX8_CJCONT	:= cNW2COD
				NX8->NX8_VHON		:= nHon
				NX8->NX8_VDESP	:= nDesp
				NX8->NX8_VTAB		:= nVTAB
				NX8->NX8_VLDESC	:= nVLDESC
				NX8->NX8_VDESCO	:= nVDESCO
				NX8->NX8_VFIXO	:= nFixo
				NX8->NX8_VTS		  := nVTSFat
				If NX8->(FieldPos('NX8_VTSVIN')) > 0
					NX8->NX8_VTSVIN := nVTSVinc
				EndIf
				NX8->NX8_VTSTAB	:= nVTSTAB
				NX8->NX8_VEXLIM	:= nDescLimite
				NX8->NX8_VEXFX	:= nHonExFixo
				NX8->NX8_VEXHR	:= nHonExHora
				NX8->NX8_VFXFAT	:= nHonFxFat
				NX8->NX8_VUTFAT	:= nUtilFat
				NX8->NX8_VSLDPX	:= nSaldoProx
				NX8->NX8_CMOETH	:= cMoedaTS
				NX8->NX8_TSREV	:= "2"
				NX8->NX8_DSPREV	:= "2"
				NX8->NX8_TABREV	:= "2"
				NX8->NX8_CPARFX	:= ""
				NX8->NX8_CFTADC	:= cNVVCOD
				NX8->NX8_FIXO		:= cFlagFX
				NX8->NX8_FATADC	:= cFlagFA
				NX8->NX8_TS		:= cFlagTS
				NX8->NX8_DESP		:= cFlagDP
				NX8->NX8_LANTAB	:= cFlagLT
				NX8->NX8_CPART	:= cNT0CPART1
				NX8->NX8_VDESCT	:= nVLDESC + nVDESCO
				NX8->NX8_VLFALM	:= nVlFALim
				NX8->NX8_VLTSLM	:= nVlTSLim
				NX8->NX8_VLFXLM	:= nVlFXLim
				NX8->NX8_VLLTLM	:= nVlLTLim
				NX8->(MsUnlock())
				NX8->(DbCommit())
			Endif

		EndIf

		If oParams:GetTpExec() $ "3|4|5|MS" // Minuta de Pré / Minuta de Fatura / Emissão de Fatura
			DbSelectArea("NXB")
			NXB->(dbSetOrder(1))  //NXB_FILIAL+NXB_CESCR+NXB_CFATUR+NXB_CCLIEN+NXB_CLOJA+NXB_CCONTR
			If !(DbSeek(xFilial("NXB")+cEscr+cFatura+cCLIEN+cLOJA+cCONTR))
				RecLock("NXB",.T.)
				NXB->NXB_FILIAL := xFilial("NXB")
				NXB->NXB_CESCR	:= cEscr
				NXB->NXB_CFATUR	:= cFatura
				NXB->NXB_CCLIEN	:= cCLIEN
				NXB->NXB_CLOJA	:= cLOJA
				NXB->NXB_CCONTR	:= cCONTR
				NXB->NXB_VLFATH	:= nHon
				If NXB->(FieldPos('NXB_VTS')) > 0
					NXB->NXB_VTS    := nVTSFat
				EndIf
				If NXB->(FieldPos('NXB_VTSVIN')) > 0
					NXB->NXB_VTSVIN	:= nVTSVinc
				EndIf
				If NXB->(FieldPos('NXB_VTSTAB')) > 0
					NXB->NXB_VTSTAB := nVTSTab
				EndIf
				NXB->NXB_VLFATD	:= nDesp
				If NXB->(FieldPos('NXB_VTAB')) > 0
					NXB->NXB_VTAB		:= nVTAB
				EndIf
				NXB->NXB_SLDANT	:= nUtilFat
				NXB->NXB_SLDPRO	:= nSaldoProx
				If NXB->(FieldPos('NXB_VEXFX')) > 0
					NXB->NXB_VEXFX	:= nHonExFixo
				EndIf
				If NXB->(FieldPos('NXB_VEXHR')) > 0
					NXB->NXB_VEXHR	:= nHonExHora
				EndIf
				NXB->NXB_VLHFV	:= nHonFxFat
				NXB->NXB_SLDLF	:= nSaldoFat
				NXB->NXB_DVLLIM	:= 0
//				NXB->NXB_TPREL	:= cCRELAT
				NXB->NXB_CTPHON	:= cNT0CTPHON
				NXB->NXB_DRATF	:= nVLDESC + nVDESCO
				NXB->NXB_DRATL	:= nVDESCO
				NXB->NXB_DRATE	:= nVLDESC
				NXB->NXB_DRATP	:= 0
				NXB->NXB_ARATF	:= 0 ////o acréscimo rateado no contrato é calculado na rotina de rateio (JA203ARat)
				NXB->NXB_VLFALM	:= nVlFALim
				NXB->NXB_VLTSLM	:= nVlTSLim
				NXB->NXB_VLFXLM	:= nVlFXLim
				NXB->NXB_VLLTLM	:= nVlLTLim
				NXB->NXB_VFIXO	:= nFixo
				NXB->(MsUnlock())
				NXB->(DbCommit())
			EndIf
		EndIf
	Else //Remove o caso sem lançamentos da pré-fatura ou sem FA e FX.
		If oParams:GetTpExec() $ "126"
			If NX8->(DbSeek(xFilial("NX8")+cCodPre+cCONTR))
				RecLock("NX8",.F., .F., .F., .T.)
				NX8->(DbDelete())
				NX8->(MsUnlock())
				NX8->(DbCommit())
			EndIf
		EndIf
	EndIf

	(cQryRes)->(DbSkip())
	aRet := {.T., "JA201ECont"}
EndDO
(cQryRes)->(DbCloseArea())
	RestArea(aArea)


Return (aRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} J201EVlLm()

Rotina para distribuir o valor do limite entre os valores de FA,TS,FX,LT.

@Params		nVLimite	Valor limite da pré-fatura / fatura
@Params		nVTS		Valor do Time Sheet
@Params		nVlFadHon	Valor do Honorarios da Fatura Adicional
@Params		cCFACVL		"1" Se a fatura adicional entra no calculo de limite
@Params		nVTAB		Valor do Lançamento tabelado
@Params		cCTBCVL		"1" Se o Lançamento tabelado entra no calculo de limite
@Params		nFixo		Valor da parcela de Fixo
@Params		cCTBCVL		"1" Se a parcela de Fixo entra no calculo de limite

@Return		aReturn[1]	Valor limite de FA
			aReturn[2] 	Valor limite de TS
			aReturn[3] 	Valor limite de FX
			aReturn[4] 	Valor limite de LT
			aReturn[5] 	Retorno logico: Se .T. efetuou a distribuicão correta
			aReturn[6] 	Nome da função

@author Luciano Pereira dos Santos
@since 11/03/12
@version 1.0
/*/
//-------------------------------------------------------------------

Static function J201EVlLm(nVHon,nVTS,nVlFAdHon,cCFACVL,nVTAB,cCTBCVL,nFixo,cCFXCVL)
Local aReturn   := {}
Local nSaldo    := 0
Local nVLimHon  := 0

Default nVHon     := 0
Default nVlFAdHon := 0
Default nVTS      := 0
Default nFixo     := 0
Default nVTAB     := 0
Default cCFACVL   := "2"
Default cCTBCVL   := "2"
Default cCFXCVL   := "2"

aReturn  := {nVlFAdHon, nVTS, nFixo, nVTAB, .T., "J201EVlLm"}

If (nVHon > 0)
	If !Empty(nVlFAdHon) .and. cCFACVL == "1"
		If (nVlFAdHon - nVHon) <= 0
			aReturn[1] := nVlFAdHon
		Else
			aReturn[1] := nVHon   //FA
			aReturn[2] := 0       //TS
			aReturn[3] := 0       //FX
			aReturn[4] := 0       //LT
		EndIf
	Else
		aReturn[1] := 0

		nVLimHon  := nVHon

		If cCFXCVL != "1"
			nVLimHon := (nVLimHon - nFixo)
		EndIf

		If cCTBCVL != "1"
			nVLimHon := (nVLimHon - nVTAB)
		EndIf

 		If (nVTS - nVLimHon ) < 0  // Credita o Time Sheet
			aReturn[2] := nVTS
			nSaldo     := nVLimHon - nVTS
		Else
			aReturn[2] := nVLimHon
			nSaldo     := 0
		EndIf

		If cCFXCVL == "1"  // Credita o Fixo
			If (nFixo - nSaldo) < 0
				aReturn[3] := nFixo
				nSaldo    := nSaldo - nFixo
			Else
				If cCTBCVL == "1"  .and. (nFixo < nSaldo)
					aReturn[3] := nFixo
					nSaldo    := nSaldo - nFixo
				Else
					aReturn[3] := nSaldo
					nSaldo    := 0
				EndIf
			EndIf
		Else
			aReturn[3] := nFixo
		EndIf

		If cCTBCVL == "1"  // Credita o Tabelado
			If (nVTAB - nSaldo) < 0
				aReturn[4] := nVTAB
				nSaldo    := nSaldo - nVTAB
			Else
				aReturn[4] := nSaldo
				nSaldo    := 0
			EndIf
		Else
			aReturn[4] := nVTAB
		EndIf

		If (nSaldo != 0) .Or. (aReturn[1] + aReturn[2] + aReturn[3] + aReturn[4]) != nVHon
			aReturn  := {nVlFAdHon,nVTS,nFixo,nVTAB,.F.,"J201EVlLm"}
		EndIf

	EndIf
Endif


Return aReturn

/*/{Protheus.doc} J201EMPag()

Rotina para retornar a moeda do cliente pagador, com base na tabela NT1 e na fila de impressão.

@Params		cPreFatNT1 Código da pré fatura
                cClienteNT1 Código do cliente
                cLojaNT1 Numero da Loja
                cFilaImpr Numero da fila de impressão.
                cMoedaNT1 Código da moeda no registro da tabela NT1.


@Return		cMoedaPag Código da moeda do agente pagador

@author Julio de Paula Paz
@since 21/07/2015
@version 1.0
/*/
//-------------------------------------------------------------------

Static function J201EMPag(cPreFatNT1, cClienteNT1, cLojaNT1, cFilaImpr, cMoedaNT1)
Local nOldArea := Select()
Local cQry
Local cMoedaPag

Begin Sequence
   cMoedaPag := cMoedaNT1  // Mantem como default a própria moeda da tabela NT1.

   If Select("J201EMPAG") > 0
      J201EMPAG->(DbCloseArea())
   EndIf
   cQry := " SELECT NXG_CMOE " + CRLF
   cQry += " FROM " + RetSqlName("NXG") + " NXG (NOLOCK) " + CRLF
   cQry += " WHERE NXG.NXG_FILIAL = '" + xFilial("NXG") +"' "+CRLF
   cQry += " AND NXG.NXG_CPREFT = '" + cPreFatNT1 + "' " + CRLF
   cQry += " AND NXG.NXG_CLIPG = '" + cClienteNT1 + "' " + CRLF
   cQry += " AND NXG.NXG_LOJAPG = '" + cLojaNT1 + "' " + CRLF
   cQry += " AND NXG.NXG_FILA = '" + cFilaImpr + "' " + CRLF
   cQry += " AND NXG.D_E_L_E_T_ = ' ' " + CRLF

   cQry := ChangeQuery(cQry, .F.)
   dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQry ), "J201EMPAG", .T., .F. )
   If ! J201EMPAG->(Eof()) .Or. ! J201EMPAG->(Bof())
      cMoedaPag := J201EMPAG->NXG_CMOE
      Break // Achou a moeda e vai para a primeira linha após a instrução End Sequence.
   EndIf

   // Não achou a moeda e tenta localiza-la com o codigo da fila de impressão e o código da pré fatura.
   If Select("J201EMPAG") > 0
      J201EMPAG->(DbCloseArea())
   EndIf
   cQry := " SELECT NXG_CMOE " + CRLF
   cQry += " FROM " + RetSqlName("NXG") + " NXG (NOLOCK) " + CRLF
   cQry += " WHERE NXG.NXG_FILIAL = '" + xFilial("NXG") +"' "+CRLF
   cQry += " AND NXG.NXG_CPREFT = '" + cPreFatNT1 + "' " + CRLF
   cQry += " AND NXG.NXG_FILA = '" + cFilaImpr + "' " + CRLF
   cQry += " AND NXG.D_E_L_E_T_ = ' ' " + CRLF

   cQry := ChangeQuery(cQry, .F.)
   dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQry ), "J201EMPAG", .T., .F. )
   If ! J201EMPAG->(Eof()) .Or. ! J201EMPAG->(Bof())
      cMoedaPag := J201EMPAG->NXG_CMOE
      Break // Achou a moeda e vai para a primeira linha após a instrução End Sequence.
   EndIf

End Sequence

If Select("J201EMPAG") > 0
   J201EMPAG->(DbCloseArea())
EndIf

DbSelectArea(nOldArea)

Return cMoedaPag