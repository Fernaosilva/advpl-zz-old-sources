#Include 'Protheus.ch'


Function TAFDMA13(aWizard as array, aFiliais  as array)


	Local cTxtSys  	:= CriaTrab( , .F. ) + ".TXT"
	Local nHandle   	:= MsFCreate( cTxtSys )
	Local cStrTxt		:= ""
	Local cData 		:= Substr(aWizard[1][2],4,4) + Substr(aWizard[1][2],1,2)

	Local nCompAtiv	:= 0
	Local nAquisMat	:= 0
	Local nTransAtiv	:= 0
	Local nTransMat	:= 0
	Local nEntRemes	:= 0
	Local nOutrEnt	:= 0
	Local nTotEntSaid	:= 0

	//fnDMAReg13 1 - Objetivo da Natureza
	//fnDMAReg13 2 - CFOP
	//fnDMAReg13 3 - Data
	//fnDMAReg13 4 - Filial

	Begin Sequence
		//ENTRADAS
		nCompAtiv		:= fnDMAReg13("4", "'1552', '2552'", cData, aFiliais)
		nAquisMat		:= fnDMAReg13("1", "'1407', '1556', '2407', '2556', '3556'", cData, aFiliais)
		nTransAtiv		:= fnDMAReg13("4", "'1151', '1152', '1153', '1154', '1408', '1409', '1658', '1659', '2151', '2152', '2153', '2154', '2408', '2409', '2658', '2659'", cData, aFiliais)
		nTransMat		:= fnDMAReg13("4", "'1151', '1152', '1153', '1154', '1408', '1409', '1658', '1659', '2151', '2152', '2153', '2154', '2408', '2409', '2658', '2659'", cData, aFiliais)
		nEntRemes		:= fnDMAReg13("" , "'1414', '1415', '1901', '1902', '1903', '1904', '1915', '1916', '2414', '2415', '2901', '2902', '2903', '2904', '2915', '2916', '3949'", cData, aFiliais)
		nOutrEnt		:= fnDMAReg13("" , "'1406', '1551', '2406', '2551', '3551'", cData, aFiliais)
		nTotEntSaid	:= nCompAtiv + nAquisMat + nTransAtiv + nTransMat + nEntRemes + nOutrEnt

		If (nTotEntSaid > 0)
			cStrTxt += "13"                          	// 	Tipo
			cStrTxt += Substr(cData,1,4) 		 		// 	Ano de Referência
			cStrTxt += Substr(cData,5,2) 		 		// 	Mês de Referência
			cStrTxt += StrZero(VAL(aFiliais[5]),9,0)  // 	Inscrição Estadual
			cStrTxt += "E"								//	Indicador de Operação
			cStrTxt += StrZero(nCompAtiv	* 100, 12)	//	Valor Compras para o Ativo Imobilizado
			cStrTxt += StrZero(nAquisMat	* 100, 12)	//	Valor Aquisição de Material para Uso ou Consumo
			cStrTxt += StrZero(nTransAtiv	* 100, 12)	//	Valor Transferências para o Ativo Imobilizado
			cStrTxt += StrZero(nTransMat	* 100, 12)	//	Valor Transferência de Material para uso ou consumo
			cStrTxt += StrZero(nEntRemes	* 100, 12)	//	Valor Entradas e Retorno e/ou saídas e remessas simbólicas de insumos para industrialização
			cStrTxt += StrZero(nOutrEnt	  	* 100, 12)	//	Valor outras entradas e aquisições de serviços e/ou saídas e prestações de serviços não especificados
			cStrTxt += StrZero(nTotEntSaid	* 100, 12)	//	Valor Total de Entrada ou de Saída
			cStrTxt += CRLF
		EndIf

		//SAÍDAS
		nEntRemes		:= fnDMAReg13("", "'5901', '5902', '5903', '5915', '5916', '6901', '6902', '6903', '6915', '6916', '7949'", cData, aFiliais)
		nOutrEnt		:= fnDMAReg13("", "'5414', '5415', '5904', '6414', '6415', '6904'", cData, aFiliais)
		nTotEntSaid	:= nEntRemes + nOutrEnt

		If (nTotEntSaid > 0)
			cStrTxt += "13"                          	// 	Tipo
			cStrTxt += Substr(cData,1,4) 		 		// 	Ano de Referência
			cStrTxt += Substr(cData,5,2) 		 		// 	Mês de Referência
			cStrTxt += StrZero(VAL(aFiliais[5]),9,0)  // 	Inscrição Estadual
			cStrTxt += "S" 								//	Indicador de Operação
			cStrTxt += StrZero(0				* 100, 12)	// 	Valor Compras para o Ativo Imobilizado
			cStrTxt += StrZero(0				* 100, 12)	//	Valor Aquisição de Material para Uso ou Consumo
			cStrTxt += StrZero(0				* 100, 12)	//	Valor Transferências para o Ativo Imobilizado
			cStrTxt += StrZero(0				* 100, 12)	//	Valor Transferência de Material para uso ou consumo
			cStrTxt += StrZero(nEntRemes	* 100, 12)	//	Valor Entradas e Retorno e/ou saídas e remessas simbólicas de insumos para industrialização
			cStrTxt += StrZero(nOutrEnt	  	* 100, 12)	//	Valor outras entradas e aquisições de serviços e/ou saídas e prestações de serviços não especificados
			cStrTxt += StrZero(nTotEntSaid	* 100, 12)	//	Valor Total de Entrada ou de Saída
			cStrTxt += CRLF
		EndIf

	    IF cStrTxt != ""
			WrtStrTxt( nHandle, cStrTxt )
			GerTxtDMA( nHandle, cTxtSys, aFiliais[1] + "_TIPO13")
		EndIF

		Recover
		lFound := .F.
	End Sequence

Return

Static Function fnDMAReg13(cObjNat as char, cCfop as char, cPeriodo as char, aFiliais as array)

Local cStrQuery	:= ""
Local cAlias1	:= GetNextAlias()

Local aArray := {}

	cStrQuery += " SELECT SUM(C30_VLOPER) VLOPER "
	cStrQuery += "   FROM " + 	RetSqlName('C20') + ' C20, '
	cStrQuery +=  		     	RetSqlName('C30') + ' C30, '

	If (cObjNat != "")
		cStrQuery +=				 	RetSqlName('C1N') + ' C1N, '
	EndIf

	cStrQuery += 					RetSqlName('C0Y') + ' C0Y  '
	cStrQuery += "  WHERE C20.C20_FILIAL  = '" + aFiliais[1] + "' "
	cStrQuery += "   AND SUBSTRING(C20.C20_DTDOC,1,6)	= '" + cPeriodo + "' "
	cStrQuery += "   	AND C30.C30_FILIAL  = C20.C20_FILIAL "
	cStrQuery += "   	AND C30.C30_CHVNF   = C20.C20_CHVNF  "

	If (cObjNat != "")
		cStrQuery += " 	AND C1N.C1N_ID      = C30.C30_NATOPE "
		cStrQuery += " AND C1N.C1N_OBJOPE  = '" + cObjNat + "'"
	Endif

	cStrQuery += "   	AND C0Y.C0Y_ID      = C30.C30_CFOP"
	cStrQuery += "   	AND C0Y.C0Y_CODIGO  IN (" + cCfop + ") "
	cStrQuery += "   	AND C20.D_E_L_E_T_ = '' "
	cStrQuery += "   	AND C30.D_E_L_E_T_ = '' "
	If (cObjNat != "")
		cStrQuery += "   	AND C1N.D_E_L_E_T_ = '' "
	EndIf
	cStrQuery += "   	AND C0Y.D_E_L_E_T_ = '' "

	cStrQuery := ChangeQuery(cStrQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cStrQuery),cAlias1,.T.,.T.)
	DbSelectArea(cAlias1)

	Return (cAlias1)->VLOPER

	(cAlias1)->(DbCloseArea())

Return 0


