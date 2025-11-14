#Include 'Protheus.ch'


Function TAFDMA3031(aWizard as array, aFiliais as array)

	Local cTxtSys  	:= CriaTrab( , .F. ) + ".TXT"
	Local nHandle   	:= MsFCreate( cTxtSys )
	Local cStrTxt		:= ""
	Local lInscrUnic	:= (If (("1" $ aWizard[2][3]),.T.,.F.))
	Local cData 	   	:= ""

	Begin Sequence

		cData := Substr(aWizard[1][2],4,4) + Substr(aWizard[1][2],1,2)

		If(!lInscrUnic)
			Return
		EndIf

		cStrTxt		:= DMAReg3031("0", cData, aFiliais)
		cStrTxt		+= DMAReg3031("1", cData, aFiliais)

		If cStrTxt != ""
			WrtStrTxt( nHandle, cStrTxt )
			GerTxtDMA( nHandle, cTxtSys, aFiliais[1] + "_TIPO3031")
		EndIf
		Recover
		lFound := .F.
	End Sequence

Return

Static Function DMAReg3031(cIndOper as char, cPeriodo as char, aFiliais as array)

Local cStrQuery	:= ""
Local cAlias1		:= GetNextAlias()
Local cStrTxt		:= ""

Local aArray := {}

	cStrQuery += " SELECT T2D_CODMUN CODMUN, SUM(C2F_BASE) BASE, SUM(C2F_VLISEN) VLISEN "
	cStrQuery += "   FROM " + 	RetSqlName('C20') + ' C20,'
	cStrQuery +=  		     	RetSqlName('C2F') + ' C2F,'
	cStrQuery +=  		     	RetSqlName('T2D') + ' T2D,'
	cStrQuery += 				  	RetSqlName('C1H') + ' C1H '
	cStrQuery += "  WHERE C20.C20_FILIAL  = '" + aFiliais[1] + "' "
	cStrQuery += "    AND C20.C20_INDOPE  = '" + cIndOper + "' "
	cStrQuery += "    AND SUBSTRING(C20.C20_DTDOC,1,6)	= '" + cPeriodo + "' "
	cStrQuery += "    AND C1H.C1H_ID     = C20.C20_CODPAR "
	cStrQuery += "    AND C1H.C1H_FILIAL = C20.C20_FILIAL "
	cStrQuery += "    AND C1H.C1H_UF     =	'" + aFiliais[6] + "' "

	cStrQuery += "    AND T2D.T2D_IDMUN  = C1H_CODMUN "
	cStrQuery += "    AND T2D_TPCLAS     = 'DMABA' "

	cStrQuery += "    AND C2F.C2F_FILIAL = C20.C20_FILIAL "
	cStrQuery += "    AND C2F.C2F_CHVNF  = C20.C20_CHVNF "
	cStrQuery += "    AND C2F.C2F_CODTRI = '000002' "

	cStrQuery += "   	AND C20.D_E_L_E_T_ = '' "
	cStrQuery += "   	AND T2D.D_E_L_E_T_ = '' "
	cStrQuery += "   	AND C1H.D_E_L_E_T_ = '' "
	cStrQuery += "   	AND C2F.D_E_L_E_T_ = '' "
	cStrQuery += " GROUP BY T2D_CODMUN "

	cStrQuery := ChangeQuery(cStrQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cStrQuery),cAlias1,.T.,.T.)
	DbSelectArea(cAlias1)

	While (cAlias1)->(!Eof())

		If (cAlias1)->BASE > 0 .OR. (cAlias1)->VLISEN > 0
			cStrTxt += (If ((cIndOper == "0"),"30","31"))
			cStrTxt += Substr(cPeriodo,1,4) //Ano de Referência
			cStrTxt += Substr(cPeriodo,5,2) //Mês de Referência
			cStrTxt += StrZero(VAL(aFiliais[5]),9,0)
			cStrTxt += (If ((cIndOper == "0"),"E","S"))
			cStrTxt += StrZero(VAL((cAlias1)->CODMUN),5,0)
			cStrTxt += StrZero((cAlias1)->BASE		* 100, 12)
			cStrTxt += StrZero((cAlias1)->VLISEN	* 100, 12)
			cStrTxt += StrZero((cAlias1)->VLISEN	* 100, 12)
			cStrTxt += CRLF
		EndIf
		(cAlias1)->(DbSkip())
	EndDo

Return cStrTxt

