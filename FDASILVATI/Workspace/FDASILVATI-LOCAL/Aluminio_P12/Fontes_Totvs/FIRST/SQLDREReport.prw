#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

/*/{Protheus.doc} SQLDREReport
Função que retorna o sql base para DREReport

@param aQuery, array, array de querystring recebida.

@return character, fragmento sql para uso em fromClause

@author thiago.santos
@since 15/09/2016
@version 1.0
/*/
Function SQLDREReport(aQuery)
Local cCodigo, cDtIni, cDtFim
Local cSQL
Local cTmp

GetCodigo(aQuery, @cCodigo, @cDtIni, @cDtFim)
cTmp := DRECateg(cCodigo)

cSQL := "(SELECT (ISNULL((SELECT SUM(E1_SALDO) FROM SE1 WHERE " + SmSubRegFil("SE1",, "Z25")
cSQL += " AND E1_TOTPARC <= 1 AND E1_TIPO <= '9' AND E1_SALDO > 0"
cSQL += " AND EXISTS (SELECT * FROM " + cTmp + " WHERE SEDITEM = Z25_ITEM and E1_CODCAT = SEDCODCAT)"
cSQL += DREData("E1_VENCREA", cDtIni, cDtFim) + "),0)"
cSQL += "-ISNULL((SELECT SUM(E2_SALDO) FROM SE2 WHERE " + SmSubRegFil("SE2",, "Z25")
cSQL += " AND E2_TOTPARC <= 1 AND E2_TIPO <= '9' AND E2_SALDO > 0"
cSQL += " AND EXISTS (SELECT * FROM " + cTmp + " WHERE SEDITEM = Z25_ITEM and E2_CODCAT = SEDCODCAT)"
cSQL += DREData("E2_VENCREA", cDtIni, cDtFim) + "),0)) Z25PEND"
cSQL += "," + SmCtrlFields("Z25", .T.)
cSQL += ",ISNULL((SELECT SUM(CASE WHEN E5_RECPAG = 'R' THEN E5_VALPAG ELSE -E5_VALPAG END)"
cSQL += " FROM SE5 WHERE " + SmSubRegFil("SE5",, "Z25")
cSQL += " AND EXISTS (SELECT * FROM " + cTmp + " WHERE SEDITEM = Z25_ITEM and E5_CODCAT = SEDCODCAT)"
cSQL += DREData("E5_DTCRED", cDtIni, cDtFim) + "),0) Z25REAL"
cSQL += ",Z25.R_E_C_N_O_ R_E_C_N_O_, Z25_CODIGO, Z25_ITEM, Z25_NOME"
cSQL += ",Z25_TIPO, Z25_ORDEM, Z25.D_E_L_E_T_ D_E_L_E_T_, Z25_FILIAL"
cSQL += " FROM Z25 WHERE Z25.D_E_L_E_T_ = '' and Z25_CODIGO = " + Any2DbStr(cCodigo) + ") Z25"

Return cSQL

/*/{Protheus.doc} SQLDRERItem
Função que retorna o sql base para DREReportItem

@param aQuery, array, array de querystring recebida.

@return character, fragmento sql para uso em fromClause

@author thiago.santos
@since 15/09/2016
@version 1.0
/*/
Function SQLDRERItem(aQuery)
Local cCodigo, cDtIni, cDtFim
Local cSQL
Local cTmp

GetCodigo(aQuery, @cCodigo, @cDtIni, @cDtFim)
cTmp := DRECateg(cCodigo)

cSQL := "(SELECT (ISNULL((SELECT SUM(E1_SALDO) FROM SE1 WHERE " + SmSubRegFil("SE1",, "Z26")
cSQL += " AND E1_TOTPARC <= 1 AND E1_TIPO <= '9' AND E1_SALDO > 0"
cSQL += " AND EXISTS (SELECT * FROM " + cTmp + " WHERE SEDITEM = Z26_ITEM and E1_CODCAT = SEDCODCAT and SEDCATPAI = Z26_CODCAT)"
cSQL += DREData("E1_VENCREA", cDtIni, cDtFim) + "),0)"
cSQL += "-ISNULL((SELECT SUM(E2_SALDO) FROM SE2 WHERE " + SmSubRegFil("SE2",, "Z26")
cSQL += " AND E2_TOTPARC <= 1 AND E2_TIPO <= '9' AND E2_SALDO > 0"
cSQL += " AND EXISTS (SELECT * FROM " + cTmp + " WHERE SEDITEM = Z26_ITEM and E2_CODCAT = SEDCODCAT and SEDCATPAI = Z26_CODCAT)"
cSQL += DREData("E2_VENCREA", cDtIni, cDtFim) + "),0)) Z26PEND"
cSQL += "," + SmCtrlFields("Z26", .T.)
cSQL += ",(ISNULL((SELECT SUM(E1_SALDO) FROM SE1 WHERE " + SmSubRegFil("SE1",, "Z26")
cSQL += " AND E1_TOTPARC <= 1 AND E1_TIPO <= '9' AND E1_SALDO > 0 AND E1_CODCAT = Z26_CODCAT"
cSQL += DREData("E1_VENCREA", cDtIni, cDtFim) + "),0)"
cSQL += "-ISNULL((SELECT SUM(E2_SALDO) FROM SE2 WHERE " + SmSubRegFil("SE2",, "Z26")
cSQL += " AND E2_TOTPARC <= 1 AND E2_TIPO <= '9' AND E2_SALDO > 0 AND E2_CODCAT = Z26_CODCAT"
cSQL += DREData("E2_VENCREA", cDtIni, cDtFim) + "),0)) Z26PENDDIR"
cSQL += ",ISNULL((SELECT SUM(CASE WHEN E5_RECPAG = 'R' THEN E5_VALPAG ELSE -E5_VALPAG END) FROM SE5 WHERE "
cSQL += SmSubRegFil("SE5",, "Z26")
cSQL += " AND EXISTS (SELECT * FROM " + cTmp + " WHERE SEDITEM = Z26_ITEM and E5_CODCAT = SEDCODCAT and SEDCATPAI = Z26_CODCAT)"
cSQL += DREData("E5_DTCRED", cDtIni, cDtFim) + "),0) Z26REAL"
cSQL += ",ISNULL((SELECT SUM(CASE WHEN E5_RECPAG = 'R' THEN E5_VALPAG ELSE -E5_VALPAG END) FROM SE5 WHERE "
cSQL += SmSubRegFil("SE5",, "Z26") + " AND E5_CODCAT = Z26_CODCAT"
cSQL += DREData("E5_DTCRED", cDtIni, cDtFim) + "),0) Z26REALDIR"
cSQL += ",Z26_CODIGO,Z26_ITEM, Z26_CODCAT, Z26_FILIAL, Z26.D_E_L_E_T_, Z26.R_E_C_N_O_"
cSQL += " FROM Z26 WHERE Z26.D_E_L_E_T_ = '' and Z26_CODIGO = " + Any2DbStr(cCodigo)
cSQL += " GROUP BY Z26_FILIAL,Z26_CODIGO, Z26_ITEM, Z26_CODCAT, Z26.D_E_L_E_T_, Z26.R_E_C_N_O_"
cSQL += ") Z26"

Return cSQL

//Função que obtém o valor das querystrings DREID, INIDATE e ENDDATE. Caso um deles esteja vazio
//um erro é lançado, pois os mesmos são obrigatórios para DREReport E DREReportItem
Static Function GetCodigo(aQuery, cDREid, cDtIni, cDtFim)
cDREId := SmArrPesq(aQuery, {|a| Upper(a[1]) == "DREID"},, 2, "")
cDtIni := SmArrPesq(aQuery, {|a| Upper(a[1]) == "INIDATE"},, 2, "")
cDtFim := SmArrPesq(aQuery, {|a| Upper(a[1]) == "ENDDATE"},, 2, "")

If Empty(cDREId) .Or. Empty(cDtIni) .Or. Empty(cDtFim)
	SMTHROW TYPE "INVALIDREQUEST" ERROR "Os parâmetros DREId, iniDate e endDate são obrigatórios"
EndIf

Return

//Função que monta um temporário com todas as categorias a filtrar levantadas recursivamente
Static Function DRECateg(cCodigo)
Local cBuff := SmRestTmp("RECURSED")
Local cWhere
Local cSQL

If cBuff == nil .Or. !TCCanOpen(cBuff)
	cBuff := SmRestTmp("RECURSED", .T.)
	cWhere := " WHERE " + SmSubRegFil("SED", xFilial("SED"))

	cSQL := "WITH SEDREC AS ("
	cSQL += "SELECT ED_CODCAT SEDCODCAT, Z26_ITEM SEDITEM, ED_CODCAT SEDCATPAI"
	cSQL += " FROM SED INNER JOIN Z26 ON " + SmSubRegFil("Z26", xFilial("Z26"))
	cSQL += " and ED_CODCAT = Z26_CODCAT" + cWhere
	cSQL += " and Z26_CODIGO = " + Any2DbStr(cCodigo)
	cSQL += " UNION ALL"
	cSQL += " SELECT ED_CODCAT, SEDITEM, SEDCATPAI"
	cSQL += " FROM SED INNER JOIN SEDREC ON ED_CATSUP = SEDCODCAT" + cWhere
	cSQL += ") SELECT SEDCODCAT, SEDITEM, SEDCATPAI INTO " + cBuff + " FROM SEDREC"
	cSQL += " ORDER BY SEDITEM"

	TRY
		SmSQLRun(cSQL)
	ENDTRY
	/*cBuff := ""
	SCAN
		If !Empty(cBuff)
			cBuff += ","
		EndIf

		cBuff += "(" + Any2dbStr(Alltrim(SEDCODCAT)) + "," + Any2DbStr(Alltrim(SEDITEM))
		cBuff += "," + Any2dbStr(Alltrim(SEDCATPAI)) + ")"
	ENDSCAN

	cBuff := "SELECT * FROM (values " + cBuff + ") RECURSED(SEDCODCAT, SEDITEM, SEDCATPAI)"
	SmRestBuff("RECURSED", cBuff)*/
EndIf

Return cBuff

//Função que monta a condição de filtro por código e data, obrigatória para DREReport e DREReportItem
Static Function DREData(cCpoData, cDtIni, cDtFim)
Local cRet := " and " + cCpoData + ">=" + Any2DbStr(cDtIni)

cRet += " and " + cCpoData + "<=" + Any2DbStr(cDtFim)

Return cRet