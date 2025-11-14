#Include 'Protheus.ch'
#Include 'isamQry.ch'

Function SQLCashFlow(aQuery)
Local cSQL := "(SELECT BRANCH E1_FILIAL, '' D_E_L_E_T_, SUM(1) over (order by BRANCH,PRIORI,DUEDATE"
Local cGroup := GetGroup(aQuery)
Local cIniDate := GetDataIni(aQuery)
Local cEndDate := GetDataFim(aQuery)
Local cDate := "'" + DTOS(DATE()) + "'"
Local cGrpBanco := ""
Local cOver := "over (partition by BRANCH"
Local lHasGroup := HasGroup(cGroup)
Local lError    := .F.
If Empty(cIniDate)
	SmHelp(2, "emptyParameter", "Parâmetro iniDate obrigatório", "Informe iniDate", "iniDate")
	lError := .T.
EndIf

If Empty(cEndDate)
	SmHelp(2, "emptyParameter", "Parâmetro endDate obrigatório", "Informe endDate", "endDate")
	lError := .T.
EndIf

If lError
	SMTHROW TYPE "InvalidRequest" ERROR "Esta requisição não pode ser atendida"
EndIf

If HasGroup(cGroup, "BANKCODE")
	cGrpBanco += ",BANKCODE"
EndIf
If HasGroup(cGroup, "AGENCY")
	cGrpBanco += ",AGENCY"
EndIf
If HasGroup(cGroup, "ACCOUNT")
	cGrpBanco += ",ACCOUNT"
EndIf

If !Empty(cGrpBanco)
	cOver += cGrpBanco
EndIf
cOver += " Order by PRIORI, DUEDATE)"

If !Empty(cGrpBanco)
	cSQL += cGrpBanco
EndIf
cSQL +=		") R_E_C_N_O_, "
cSQL += 	"	((SUM(RECEIPTS)"+cOver+") -"
cSQL +=		"	(SUM(PAYMENTS)"+cOver+")) BALANCE,"
cSQL += 	"	(SUM(RECEIPTS)"+cOver+") BALANCER,"
cSQL +=		"	(SUM(PAYMENTS)"+cOver+") BALANCEP,"
cSQL += 	"	PAYMENTS,"
cSQL += 	"	(CASE WHEN PRIORI = 0 THEN 0 ELSE RECEIPTS END) RECEIPTS,"
cSQL += IIF(lHasGroup, "	A6_NOME BANKNAME,", " '' BANKNAME,")
cSQL += IIF(HasGroup(cGroup, "BANKCODE"),	"	BANKCODE,", "	'' BANKCODE,")
cSQL += IIF(HasGroup(cGroup, "AGENCY"),	"	AGENCY,", "	'' AGENCY,")
cSQL += IIF(HasGroup(cGroup, "ACCOUNT"),	"	ACCOUNT,", "	'' ACCOUNT,")
cSQL += 	"	PRIORI,"
cSQL += 	"	DUEDATE,"
cSQL += 	"	PAYMENTDATE,"
cSQL += 	"	PAYMENTMONTH,"
cSQL += 	"	PAYMENTWEEK, " + SmCtrlFields("SE1", .T.)
cSQL += "	FROM (" + SaldoInicial(cGroup, cDate, cIniDate, aQuery)
cSQL += 		"	UNION"
cSQL += 		movBancario(cGroup, cDate)
cSQL += 		"	UNION"
cSQL += 		Titulos(cGroup, cDate)

IF lhasGroup
	cSQL += "	LEFT JOIN SA6"
	cSQL += "	ON A6_FILIAL = SubString(BRANCH, 1, 2)"
	cSQL += 	"	AND A6_BANCO = BANKCODE"
	cSQL += 	"	AND A6_AGENCIA = AGENCY"
	cSQL += 	"	AND A6_CONTA = ACCOUNT"
	cSQL += 	"	AND SA6.D_E_L_E_T_ = ''"
EndIf
cSQL += ") SE1"

Return Upper(cSQL)

Static Function SaldoInicial(cGroup, cDate, cIniDate, aQuery)
Local cSQL       := "SELECT	A6_FILIAL BRANCH,"
Local cDateSQL   := Iif(Empty(cGroup), "M1.E8_DATA", "MAX(M1.E8_DATA)")
Local cMonthSQL
Local cWeekSQL
Local lCentr     := Len(Alltrim(xFilial("SE5"))) == 2
Local cFilCod    := Iif(lCentr, "XX2_GRUPO+'  '", "XX2_GRUPO+XX2_CODFIL")

IF HasGroup(cGroup, "BANKCODE")
	cSQL += "	A6_BANCO BANKCODE,"
EndIf
If HasGroup(cGroup, "AGENCY")
	cSQL += "	A6_AGENCIA AGENCY,"
EndIf
IF HasGroup(cGroup, "ACCOUNT")
	cSQL += "	A6_CONTA ACCOUNT,"
Endif
cSQL += "	" + Any2DBStr(cIniDate)+ " DUEDATE,"
cSQL += 				"	" + Any2DBStr(cIniDate)+ " PAYMENTDATE,"
cSQL += 				"	" + Any2DBStr(Left(cIniDate, 6)) + " PAYMENTMONTH,"
cSQL += 				"	" + week(, Any2DBStr(cIniDate), Any2DBStr(cIniDate)) + " PAYMENTWEEK,"
cSQL += 				"	0 PAYMENTS,"
If Empty(cIniDate)
	cSQL += "0 RECEIPTS,"
Else
	cSQL += "ISNULL((SELECT SUM(E8_VALOR) FROM SE8 "
	cSQL += "WHERE SE8.E8_FILIAL = A6_FILIAL" 
	cSQL += 	" AND SE8.D_E_L_E_T_ = ''"
	cSQL += 	" AND E8_DATA < " + Any2DBStr(cIniDate)
	If !Empty(cGroup)
		If HasGroup(cGroup, "BANKCODE")
			cSQL+= " AND SE8.E8_BANCO = A6_BANCO"
		EndIf
		If HasGroup(cGroup, "AGENCY")
			cSQL+= " AND SE8.E8_AGENCIA = A6_AGENCIA"
		EndIf
		If HasGroup(cGroup, "ACCOUNT")
			cSQL += " AND SE8.E8_CONTA = A6_CONTA"
		EndIf
	EndIf
	
	cSQL+= " ), 0) RECEIPTS, "
EndIf
	
cSQL += 				"	'0' PRIORI"
cSQL+=			" FROM SA6 INNER JOIN XX2 ON XX2.D_E_L_E_T_ = '' and XX2_ACCESS = '1' and XX2_GRUPO = " + Any2DBStr(cEmpAnt)
If aScan(aQuery, {|a| Upper(a[1]) == "BRANCHES" }) == 0
	cSQL+=" and XX2_CODFIL = " + Any2DBStr(SubStr(cFilAnt, 3))
EndIf 
cSQL+=			" CROSS APPLY (SELECT TOP 1 E8_VALOR FROM SE8 "
cSQL+= 		"WHERE SE8.E8_FILIAL = " + cFilCod
cSQL+= 		" AND SE8.D_E_L_E_T_ = '' "
cSQL+=			" AND E8_BANCO = A6_BANCO AND E8_AGENCIA = A6_AGENCIA "
cSQL+= 		" AND E8_CONTA = A6_CONTA "
cSQL+= 		" AND E8_DATA < " + Any2DBStr(cIniDate)
cSQL+= 		" ORDER BY E8_DATA DESC) SE8"

cSQL+=" WHERE SA6.D_E_L_E_T_ = '' and A6_FILIAL = " + cFilCod

If !Empty(cGroup)
	cSQL += "	GROUP BY A6_FILIAL"
	If HasGroup(cGroup, "BANKCODE")
		cSQL += ",A6_BANCO"
	EndIf
	If HasGroup(cGroup, "AGENCY")
		cSQL += ",A6_AGENCIA"
	EndIf
	If HasGroup(cGroup, "ACCOUNT")
		cSQL += ",A6_CONTA"
	EndIf
EndIf

Return cSQL

Static Function movBancario(cGroup, cDate, cTab)
Local cSQL := "	SELECT	E5_FILIAL BRANCH,"
lOCAL cWeekSQL := Week(!Empty(cGroup), "E5_DTCRED", "E5_DTCRED")

IF HasGroup(cGroup, "BANKCODE")
	cSQL += "	E5_BANCO BANKCODE,"
EndIf
IF HasGroup(cGroup, "AGENCY")
	cSQL += "	E5_AGENCIA AGENCY,"
EndIf
IF HasGroup(cGroup, "ACCOUNT")
	cSQL += "	E5_CONTA ACCOUNT,"
EndIf

cSQL += "	E5_DTCRED DUEDATE,"
cSQL += "	E5_DTCRED PAYMENTDATE,"
cSQL += "	LEFT(E5_DTCRED, 6) PAYMENTMONTH,"
cSQL += "	" + cWeekSQL + " PAYMENTWEEK,"
cSQL += "	SUM(CASE WHEN E5_RECPAG = 'P' THEN E5_VALPAG ELSE 0 END) PAYMENTS,"
cSQL += "	SUM(CASE WHEN E5_RECPAG = 'R' THEN E5_VALPAG ELSE 0 END) RECEIPTS,"
cSQL += "	'1' PRIORI"
cSQL += "	FROM SE5"
cSQL += "	WHERE D_E_L_E_T_ = ''"
cSQL += "	GROUP BY E5_FILIAL"

If HasGroup(cGroup, "BANKCODE")
	cSQL += ",E5_BANCO"
EndIf
If HasGroup(cGroup, "AGENCY")
	cSQL += ",E5_AGENCIA"
EndIf
If HasGroup(cGroup, "ACCOUNT")
	cSQL += ",E5_CONTA"
EndIf
cSQL += ",E5_DTCRED"

Return cSQL

Static Function Titulos(cGroup, cDate, cTab)
Local cSQL := "	SELECT	BRANCH,"

IF HasGroup(cGroup, "BANKCODE")
	cSQL += "	BANKCODE,"
EndIf
IF HasGroup(cGroup, "AGENCY")
	cSQL += "	AGENCY,"
EndIf
IF HasGroup(cGroup, "ACCOUNT")
	cSQL += "	ACCOUNT,"
EndIf
cSQL += "	DUEDATE,"
cSQL += "	MAX(PAYMENTDATE) PAYMENTDATE,"
cSQL += "	MAX(PAYMENTMONTH) PAYMENTMONTH,"
cSQL += "	MAX(PAYMENTWEEK) PAYMENTWEEK,"
cSQL += "	SUM(PAYMENTS) PAYMENTS,"
cSQL += "	SUM(RECEIPTS) RECEIPTS,"
cSQL += "	(CASE WHEN DUEDATE < " + Any2DbStr(dDataBase) + "THEN '2' ELSE '3' END) PRIORI"
cSQL += "	FROM "
cSQL += "(" + Titulo(cGroup, cDate, "SE1") + " UNION " + Titulo(cGroup, cDate, "SE2") + ") TITULOS"
cSQL += "	GROUP BY BRANCH"

If HasGroup(cGroup, "BANKCODE")
	cSQL += ",BANKCODE"
EndIf
If HasGroup(cGroup, "AGENCY")
	cSQL += ",AGENCY"
EndIf
If HasGroup(cGroup, "ACCOUNT")
	cSQL += ",ACCOUNT"
EndIf
cSQL += ",DUEDATE"
cSQL += ") SE1"

Return cSQL

Static Function Titulo(cGroup, cDate, cTab)
Local cPrf := FPrefix(cTab) + "_"
Local cSQL := "	SELECT	"+cPrf+"FILIAL BRANCH,"
Local cDateSQL := cPrf+"VENCREA"
Local cMonthSQL
Local cWeekSQL

cMonthSQL := IIF(Empty(cGroup), "LEFT("+cDateSQL+", 6)", "LEFT(MAX("+cDateSQL+"), 6)")
cMonthSQL := "	(CASE WHEN " + cDateSQL + "<" + cDate + " THEN '" + SubStr(cDate, 2, 6) + "' ELSE " + cMonthSQL + " END)"
cWeekSQL := Week(!Empty(cGroup), cDateSQL, cDate)
cDateSQL := "	(CASE WHEN " + cDateSQL + "<" + cDate + " THEN " + cDate + " ELSE " + cDateSQL + " END)"

IF HasGroup(cGroup, "BANKCODE")
	cSQL += "	"+cPrf+"BANCO BANKCODE,"
EndIf
IF HasGroup(cGroup, "AGENCY")
	cSQL += "	"+cPrf+"AGENCIA AGENCY,"
EndIf
IF HasGroup(cGroup, "ACCOUNT")
	cSQL += "	"+cPrf+"CONTA ACCOUNT,"
Endif
cSQL += 				"	"+cPrf+"VENCREA DUEDATE,"
cSQL += 				"	" + cDateSQL + " PAYMENTDATE,"
cSQL += 				"	" + cMonthSQL + " PAYMENTMONTH,"
cSQL += 				"	" + cWeekSQL + " PAYMENTWEEK,"
cSQL += IIF(cTab=="SE1", "	0 PAYMENTS,"					, "	SUM("+cPrf+"SALDO) PAYMENTS,")
cSQL += IIF(cTab=="SE1", "	SUM("+cPrf+"SALDO) RECEIPTS"	, "	0 RECEIPTS")
cSQL += 			"	FROM " + cTab
cSQL += 			"	WHERE D_E_L_E_T_ = ''"
cSQL += 				"	AND "+cPrf+"SALDO > 0"
cSQL += 			"	GROUP BY "+cPrf+"FILIAL"

If HasGroup(cGroup, "BANKCODE")
	cSQL += ","+cPrf+"BANCO"
EndIf
If HasGroup(cGroup, "AGENCY")
	cSQL += ","+cPrf+"AGENCIA"
EndIf
If HasGroup(cGroup, "ACCOUNT")
	cSQL += ","+cPrf+"CONTA"
EndIf
cSQL += ","+cPrf+"VENCREA"

Return cSQL

Static Function GetGroup(aQuery)
Local cRet := ""
Local nPos := aScan(aQuery, {|a| Upper(a[1]) == "GROUPBY" })

If nPos > 0
	cRet := Upper(StrTran(aQuery[nPos, 2], " ", ""))
Endif

Return cRet

Static Function HasGroup(cGroup, cField)
Local lRet := Empty(cGroup)

If !lRet
	If Empty(cField)
		lRet := ("BANKCODE" $ cGroup) .And. ("AGENCY" $ cGroup) .And. ("ACCOUNT" $ cGroup)
	Else
		lRet := (cField $ cGroup)
	EndIf
EndIf

Return lRet

Static Function Week(lGroup, cField, cDate)
Local cRet := "	(CASE WHEN " + cField + "<" + cDate + " THEN "

cRet += "'" + SubStr(cDate, 2, 4)+"'+RIGHT('0' + RTRIM(CONVERT(VARCHAR(2), DATEPART(wk, "+cDate+"))),2)"
cRet += " ELSE "
cRet += "Left("+cField+", 4) + RIGHT('0' + RTRIM(CONVERT(VARCHAR(2), DATEPART(wk, "+cField+"))),2)"
cRet += " END)"

Return cRet

Function SMSQLSE8Last()
Local cSQL := "(E8_DATA = (SELECT MAX(E8_DATA) E8_DATA"
cSQL += 			"	FROM SE8 M1"
cSQL += 			"	WHERE D_E_L_E_T_ = SE8.D_E_L_E_T_"
cSQl +=					"	AND M1.E8_FILIAL = SE8.E8_FILIAL"
cSQl += 				"	AND M1.E8_BANCO = SE8.E8_BANCO"
cSQl +=					"	AND M1.E8_AGENCIA = SE8.E8_AGENCIA"
cSQl +=					"	AND M1.E8_CONTA = SE8.E8_CONTA))"

Return cSQL

Static Function GetDataIni(aQuery)
Local cRet := ""
Local nPos := aScan(aQuery, {|a| Upper(a[1]) == "INIDATE" })

If nPos == 0
	nPos := aScan(aQuery, {|a| Upper(a[1]) == "INIPAYMENTDATE" })
EndIf

If nPos > 0
	cRet := Alltrim(aQuery[nPos, 2])
Endif

Return cRet

Static Function GetDataFim(aQuery)
Local cRet := ""
Local nPos := aScan(aQuery, {|a| Upper(a[1]) == "ENDDATE" })

If nPos == 0
	nPos := aScan(aQuery, {|a| Upper(a[1]) == "ENDPAYMENTDATE" })
EndIf

If nPos > 0
	cRet := Alltrim(aQuery[nPos, 2])
Endif

Return cRet