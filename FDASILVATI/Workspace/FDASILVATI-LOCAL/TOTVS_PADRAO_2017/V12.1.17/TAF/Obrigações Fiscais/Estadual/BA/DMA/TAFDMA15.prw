#Include 'Protheus.ch'


Function TAFDMA15(aWizard as array, aFiliais as array)


	Local cTxtSys  	    := CriaTrab( , .F. ) + ".TXT"
	Local nHandle   	:= MsFCreate( cTxtSys )
	Local cStrTxt		:= ""
	Local cData 		:= Substr(aWizard[1][2],4,4) + Substr(aWizard[1][2],1,2)

	Local nValCtaDed	:= 0
	Local nValImpRec	:= 0
	Local nValTotDeb	:= 0
	Local nValTotCre	:= 0
	Local nValSdoDev	:= 0
	Local nValSdoCre	:= 0
	Local nValDifAlq	:= 0

	Begin Sequence

		DbSelectArea("C2S")
		C2S->(DbSetOrder(2))
		If C2S->(DbSeek(xFilial("C2S")))
		 	While C2S->(!EOF()) .AND. xFilial("C2S") == aFiliais[1]

		 		If (!(	Substr(DtoS(C2S->C2S_DTINI),1,6) == cData .AND. ;
		 			  	Substr(DtoS(C2S->C2S_DTFIN),1,6) == cData))
	 				C2S->(dbSkip())
		 			Loop
		 		Endif

		 		nValCtaDed := C2S->C2S_TOTDED
		 	C2S->(dbSkip())
			EndDo
		EndIf

		nValTotDeb := fnDMAReg15("1", cData, aFiliais)
		nValTotCre := fnDMAReg15("0", cData, aFiliais)

		If nValTotDeb > 0 .OR. nValTotCre > 0
			nValSdoDev := (If((nValTotDeb > nValTotCre), nValTotDeb - nValTotCre, 0))
			nValSdoCre := (If((nValTotCre > nValTotDeb), nValTotCre - nValTotDeb, 0))

			nValImpRec := nValSdoDev - nValCtaDed
			nValDifAlq := fnDMAAlqDf(cData, aFiliais)

	 		cStrTxt += "15"                          				// 	Tipo
			cStrTxt += Substr(cData,1,4) 		 					// 	Ano de Referência
			cStrTxt += Substr(cData ,5,2) 		 					// 	Mês de Referência
			cStrTxt += StrZero(VAL(aFiliais[5]),9,0)  			// 	Inscrição Estadual
			cStrTxt += StrZero(nValCtaDed * 100, 12)				//	Valor Conta Corrente Deduções
			cStrTxt += StrZero(fnValNegt(nValImpRec) * 100, 12)	//	Valor Conta Corrente Imposto a Recolher
			cStrTxt += StrZero(nValTotDeb * 100, 12)				//	Valor Total do Débito
			cStrTxt += StrZero(nValTotCre * 100, 12)				//	Valor Total de Crédito
			cStrTxt += StrZero(fnValNegt(nValSdoDev) * 100, 12)	//	Valor do saldo Devedor
			cStrTxt += StrZero(fnValNegt(nValSdoCre) * 100, 12)	//	Valor do saldo Credor
			cStrTxt += StrZero(nValDifAlq * 100, 12)				//	Valor de Diferencial de Alíquota
			cStrTxt += CRLF

			WrtStrTxt( nHandle, cStrTxt )
			GerTxtDMA( nHandle, cTxtSys, aFiliais[1] + "_TIPO15")
		EndIf
		Recover
		lFound := .F.
	End Sequence

Return

Static Function fnValNegt(nValor as numeric)

	If nValor < 0
		Return nValor * -1
	EndIf

return nValor

Static Function fnDMAReg15(cIndOper as char, cPeriodo as char, aFiliais as array)

Local cStrQuery	:= ""
Local cAlias1	:= GetNextAlias()

Local aArray := {}

	cStrQuery += " SELECT SUM(C20_VLDOC) VLDOC "
	cStrQuery += "   FROM " + 	RetSqlName('C20') + ' C20,'
	cStrQuery +=  		     	RetSqlName('C2F') + ' C2F '
	cStrQuery += "  WHERE C20.C20_FILIAL  = '" + aFiliais[1] + "' "
	cStrQuery += " 	 AND SUBSTRING(C20.C20_DTDOC,1,6)	= '" + cPeriodo + "' "
	cStrQuery += "    AND C20.C20_INDOPE = '" + cIndOper + "' "
	cStrQuery += "    AND C2F.C2F_FILIAL = C20.C20_FILIAL "
	cStrQuery += "    AND C2F.C2F_CHVNF  = C20.C20_CHVNF "
	cStrQuery += "    AND C2F.C2F_CODTRI = '000017' "

	cStrQuery += "   	AND C20.D_E_L_E_T_ = '' "
	cStrQuery += "   	AND C2F.D_E_L_E_T_ = '' "

	cStrQuery := ChangeQuery(cStrQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cStrQuery),cAlias1,.T.,.T.)
	DbSelectArea(cAlias1)

	Return (cAlias1)->VLDOC

	(cAlias1)->(DbCloseArea())

Return 0

Static Function fnDMAAlqDf(cPeriodo as char, aFiliais as array)
	Local cStrQuery	:= ""
	Local cNovoAlias  := GetNextAlias()
	Local nValor := 0

	cStrQuery := " SELECT SUM(C2T.C2T_VLRAJU)  C2T_VLRAJU"
	cStrQuery += "   FROM " + RetSqlName('C2S') + " C2S, "
	cStrQuery +=              RetSqlName('C2T') + " C2T "
	cStrQuery += "  WHERE C2S.C2S_FILIAL                = '" + aFiliais[1] + "' "
	cStrQuery += "    AND SUBSTRING(C2S.C2S_DTFIN,1,6)  = '" + cPeriodo + "' "
	cStrQuery += "    AND C2T.C2T_FILIAL = C2S.C2S_FILIAL"
	cStrQuery += "    AND C2T.C2T_ID     = C2S.C2S_ID"
	cStrQuery += "    AND C2T.C2T_IDSUBI = 'DMA01'"
	cStrQuery += "    AND C2S.D_E_L_E_T_ = '' "
	cStrQuery += "    AND C2T.D_E_L_E_T_ = '' "

	cStrQuery := ChangeQuery(cStrQuery)

	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cStrQuery),cNovoAlias,.T.,.T.)
	DbSelectArea(cNovoAlias)

	While (cNovoAlias)->(!Eof())
		nValor += (cNovoAlias)->C2T_VLRAJU
		(cNovoAlias)->(DbSkip())
	EndDo

Return nValor

