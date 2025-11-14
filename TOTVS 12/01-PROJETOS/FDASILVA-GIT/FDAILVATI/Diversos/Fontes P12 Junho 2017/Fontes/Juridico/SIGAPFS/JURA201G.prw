#include "protheus.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA201G
Rotina para calcular o saldo disponivel para os limites por fatura
e geral

@Param    cTipoSld    - Tipo de saldo a calcular: 1 - Limite por Fatura, 2 - Limite Geral
@Param    cMoeLmCntr  - Moeda do limite do contrato
@Param    cCodFilaImp - Cod da Fila de emissao de fatura
@Param    cCodContr   - Cod do Contrato

@Return 	nRet		Float	Valor do saldo

@author Daniel Magalhaes
@since 28/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA201G( cTipoSld, cMoeLmCntr, cCodFilaImp, cCodContr, cTpExec, dDtCotac, cCodPre )
Local cQuery     := ""
Local nValFat	 := 0
Local nI		 := 0

If cTipoSld == "1" //Limite por fatura
	
	cQuery := " select" + CRLF
	cQuery +=     " (NXB.NXB_SLDPRO - NXB.NXB_SLDANT) as SALDODISP, NXA.NXA_CMOEDA " + CRLF
	cQuery += " from " + RetSqlName("NXB") + " NXB (nolock)" + CRLF
	cQuery +=      " inner join " + RetSqlName("NXA") + " NXA (nolock) " + CRLF
	cQuery +=         " on( NXA.NXA_FILIAL = '" + xFilial("NXA") + "'" + CRLF
	cQuery +=             " and NXA.NXA_CESCR = NXB.NXB_CESCR" + CRLF
	cQuery +=             " and NXA.NXA_COD = NXB.NXB_CFATUR" + CRLF
	cQuery +=             " and NXA.NXA_SITUAC = '1'" + CRLF
	cQuery +=             " and NXA.D_E_L_E_T_ = ' ')" + CRLF
	cQuery += " where" + CRLF
	cQuery +=     " NXB.NXB_FILIAL = '" + xFilial("NXB") + "'" + CRLF
	cQuery +=     " and NXB.NXB_CCONTR = '" + cCodContr + "'" + CRLF
	cQuery +=     " and NXB.D_E_L_E_T_ = ' '" + CRLF
		
	aResult := JurSQL(cQuery, {"SALDODISP", "NXA_CMOEDA"})
		
	For nI := 1 To Len(aResult)
		
		nValFat += JA201FConv( cMoeLmCntr, aResult[nI][2], aResult[nI][1], cTpExec, dDtCotac, cCodFilaImp, cCodPre )[1]
		
	Next nI
	
ElseIf cTipoSld == "2" //Limite geral
	
	nValFat := J201GSldLm(cCodContr, '1')
	
EndIf

Return nValFat

//-------------------------------------------------------------------
/*/{Protheus.doc} J21GSaldLm(cContr, cTipo)
Rotina retornar o saldo do limite geral do contrato para as rotinas JURA201G
e JA096SDLIM

@Param   cContr - Código do contrato
@Param   cTipo  - Se '1' retorna o valor Utilizado, '2' retorna o valor Diponível

@return  nSaldo - Saldo disponivel 

@author Luciano Pereira dos Santos 
@since 31/07/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function J201GSldLm(cContr, cTipo)
Local aArea    	:= GetArea()
Local nSaldo   := 0
Local nVlHonLm := 0
Local nValorLm := 0
Local nSaldIni := 0
Local nValFat  := 0
Local cTpHon   := ''
Local cMoedaLm := ''
Local cQuery   := ''
Local lLimGeral:= .F.
Local aResult  := {}
Local aNT0     := {}
Local nI       := 0
Local oModel   := Nil
	
Default cTipo  := '1'
	
cTpHon     := JurGetDados("NT0",1,xFilial("NT0")+cContr, "NT0_CTPHON")
lLimGeral  := JurGetDados("NTH",1,xFilial("NTH")+cTpHon+"NT0_DISPON", "NTH_VISIV") = "1"

If lLimGeral
aNT0 := JurGetDados("NT0",1,xFilial("NT0")+cContr, {"NT0_VLRLI","NT0_SALDOI","NT0_CMOELI"})
	If !Empty(aNT0[3]) .And. !Empty(aNT0[1]) 
	nValorLm := aNT0[1] //Valor limite do contrato
	nSaldIni := aNT0[2] //Saldo Inicial (Valor Limite usado)
	cMoedaLm := aNT0[3] //Moeda do Limite
Else
	oModel   := FwModelActive()
	If oModel:GetId() == 'JURA096'
		nValorLm := oModel:GetValue('NT0MASTER','NT0_VLRLI' ) //Valor limite do contrato
		nSaldIni := oModel:GetValue('NT0MASTER','NT0_SALDOI') //Saldo Inicial (Valor Limite usado)
		cMoedaLm := oModel:GetValue('NT0MASTER','NT0_CMOELI') //Moeda do Limite
	EndIf
EndIf 
	
	If !Empty(cMoedaLm) .And. nValorLm > 0
cQuery := " SELECT NXA.NXA_CESCR, NXA.NXA_COD, NXA.NXA_CMOEDA, NXA.NXA_DTEMI, "
		cQuery +=        " SUM(CASE WHEN (NXA.NXA_FATADC = '2' OR (NXA.NXA_FATADC = '1' AND NT0.NT0_CFACVL = '1')) THEN (NXB.NXB_VTS) ELSE 0 END) VLTS, " + CRLF
		cQuery +=        " SUM(CASE WHEN ((NT0.NT0_CTBCVL = '1' AND NXA.NXA_TAB = '1' AND NXA.NXA_FATADC = '2') 
		cQuery +=                        " OR (NXA.NXA_FATADC = '1' AND NXA.NXA_TAB = '1' AND NT0.NT0_CFACVL = '1' AND NT0.NT0_CTBCVL = '1')) THEN (NXB.NXB_VTAB) ELSE 0 END) VLTAB, "  + CRLF
		cQuery +=        " SUM(CASE WHEN (NT0.NT0_CFXCVL = '1' AND NXA.NXA_FIXO = '1') THEN (NXB.NXB_VFIXO) ELSE 0 END) VLFIX, "  + CRLF
cQuery +=        " NXA.NXA_VLACRE VLACRE, NXA.NXA_VLDESC VLDESC "  + CRLF
cQuery += " FROM  " + RetSqlName('NXA') + " NXA, " + CRLF
cQuery +=       " " + RetSqlName('NXB') + " NXB, " + CRLF
cQuery +=       " " + RetSqlName('NT0') + " NT0 " + CRLF
cQuery += " WHERE NXA.D_E_L_E_T_ = ' ' " + CRLF
cQuery +=   " AND NXB.D_E_L_E_T_ = ' ' " + CRLF
cQuery +=   " AND NT0.D_E_L_E_T_ = ' ' " + CRLF
cQuery +=   " AND NXA.NXA_FILIAL = '" + xFilial('NXA') + "' " + CRLF
cQuery +=   " AND NXB.NXB_FILIAL = '" + xFilial('NXB') + "' " + CRLF
cQuery +=   " AND NT0.NT0_FILIAL = '" + xFilial('NT0') + "' " + CRLF
cQuery +=   " AND NXA.NXA_COD    = NXB.NXB_CFATUR " + CRLF
cQuery +=   " AND NXA.NXA_CESCR  = NXB.NXB_CESCR " + CRLF
cQuery +=   " AND NXB.NXB_CCONTR = NT0.NT0_COD " + CRLF
cQuery +=   " AND NXA.NXA_TIPO   = 'FT' " + CRLF
cQuery +=   " AND NXA.NXA_CALDIS = '1' "  + CRLF
cQuery +=   " AND NXA.NXA_SITUAC = '1' "  + CRLF
cQuery +=   " AND NXB.NXB_CCONTR = '" + cContr + "' "  + CRLF
cQuery += " GROUP BY NXA.NXA_CESCR, NXA.NXA_COD, NXA.NXA_CMOEDA, NXA.NXA_DTEMI, NXA.NXA_VLACRE, " + CRLF
cQuery +=          " NXA.NXA_VLDESC" + CRLF

aResult := JurSQL(cQuery, {"NXA_CESCR", "NXA_COD", "NXA_CMOEDA",; //3
										"NXA_DTEMI", "VLTS", "VLTAB", "VLFIX", "VLACRE", "VLDESC" })  //9

For nI := 1 To Len(aResult)
								//TS             //TB            //FX          // Acres         //Desc
			nVlHonLm := aResult[nI][5] + aResult[nI][6] + aResult[nI][7] + aResult[nI][8] - aResult[nI][9]

			nValFat += JA201FConv(cMoedaLm, aResult[nI][3], nVlHonLm, "8", StoD(aResult[nI][4]), /*Fila*/, /*Pre*/, /*Filial*/, aResult[nI][1], aResult[nI][2])[1]

Next nI

If cTipo == '1' //Utilizado
	nSaldo := nValFat + nSaldIni
ElseIf cTipo == '2' //Disponivel
	nSaldo := nValorLm - nSaldIni - nValFat
		EndIf
	EndIf
EndIf

RestArea( aArea )

Return (nSaldo)

