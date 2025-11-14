#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

Function SQLBankStatement(aQuery)
Local cSQL := "( "
Local lCentr := Len(Alltrim(xFilial("SE5"))) == 2
Local cDataIni := GetDataIni(aQuery)

If !Empty(cDataIni)
	If Len(cDataIni) == 4
		cDataIni += "0101"
	ElseIf Len(cDataIni) == 6
		cDataIni += "01"
	Elseif Len(cDataIni) != 8
		SMTHROW TYPE "INVALIDREQUEST" ERROR "Valor inválido para iniDate. Informe ano, ano+mês ou ano+mês+dia "
	EndIf
Endif

cSQL+="SELECT CAST(E5_DTCRED+TIPO+RIGHT(1000000 + R_E_C_N_O_, 5) AS NUMERIC) R_E_C_N_O_, '' D_E_L_E_T_," + SmCtrlFields("SE5", .T.) + ","
cSQL+=	"E5_FILIAL, E5_DATA, E5_CODCAT, E5_HISTORI, E5_DTCRED,"
cSQL+=	"E5_VALPAG,"
cSQL+=	"E8_VALOR,"
cSQL+=	"CASE WHEN TIPO = 1 THEN RIGHT(100000000000000 + R_E_C_N_O_, 14) "
cSQL+=	"ELSE null END BANKTRANSACID, "
cSQL+=	"E5_BANCO, E5_AGENCIA, E5_CONTA, E5_NUMCHEQ, E5_RECPAG"
cSQL+=	",E5_PESSOA"
cSQL+=" FROM ( "
cSQL+= SaldoIni(cDataIni, aQuery, lCentr)
//Este select serve para poder gerar os registros de movimentação do extrato (tipo 1)
//Eles são baseados somente na SE5
cSQL+="SELECT '1' TIPO, R_E_C_N_O_, E5_FILIAL, E5_DATA, E5_CODCAT, E5_HISTORI, E5_DTCRED, "
cSQL+=	"(CASE WHEN E5_RECPAG = 'P' THEN -E5_VALPAG "
cSQL+=	"WHEN E5_RECPAG = 'R' THEN E5_VALPAG "
cSQL+=	"ELSE 0 END) E5_VALPAG, 0 E8_VALOR, "
cSQL+=	"E5_BANCO, E5_AGENCIA, E5_CONTA, E5_NUMCHEQ, E5_RECPAG, E5_PESSOA"
cSQL+=" FROM SE5"
cSQL+=" WHERE D_E_L_E_T_ = ''"
cSQL+=" UNION "
//O Select abaixo forja registros a partir dos banco cadastrados para gerar registros de saldo final (tipo 2)
//É preciso fazer um inner join com SE5 para pegar apenas bancos que possuiram algum movimento e gerar um registro por data que teve movimento
//Por isso o select é agrupado por data, banco, agencia e conta.
cSQL+="SELECT '2' TIPO, MAX(SE5.R_E_C_N_O_) R_E_C_N_0_, E5_FILIAL, MAX(E5_DATA) E5_DATA, '' E5_CODCAT, '' HISTORI, E5_DTCRED, 0 E5_VALPAG, "
cSQL+=       "ISNULL((SELECT TOP 1 E8_VALOR FROM SE8 "
cSQL+=       "WHERE SE8.E8_FILIAL = SE5.E5_FILIAL and SE8.D_E_L_E_T_ = '' "
cSQL+=       "AND E8_BANCO = A6_BANCO AND E8_AGENCIA = A6_AGENCIA "
cSQL+=       "AND E8_CONTA = A6_CONTA "
cSQL+=       "AND E8_DATA <= E5_DTCRED "
cSQL+=       "ORDER BY E8_DATA DESC), 0) E8_VALOR, "
cSQL+=       "A6_BANCO E5_BANCO, A6_AGENCIA E5_AGENCIA, A6_CONTA E5_CONTA, '' E5_NUMCHEQ, 'B' E5_RECPAG, '' E5_PESSOA "
cSQL+="FROM SE5 INNER JOIN SA6 ON  SA6.A6_FILIAL = SE5.E5_FILIAL and SA6.D_E_L_E_T_ = '' "
cSQL+="WHERE SE5.D_E_L_E_T_ = '' "
cSQL+="GROUP BY E5_FILIAL, E5_DTCRED, A6_BANCO, A6_AGENCIA, A6_CONTA "
cSQL+=") SE5) SE5 "
cSQL+="&LEFT_SED(SE5, E5_CODCAT) &LEFT_SA1(SE5, E5_PESSOA) "

Return Upper(cSQL)

Static Function GetDataIni(aQuery)
Local cRet := ""
Local nPos := aScan(aQuery, {|a| Upper(a[1]) == "INIDATE" })

If nPos > 0
	cRet := Alltrim(aQuery[nPos, 2])
Endif

Return cRet

Static Function SaldoIni(cDataIni, aQuery, lCentr)
Local cSQL := ""
Local cFilCod := IIF(lCentr, "XX2_GRUPO+'  '", "XX2_GRUPO+XX2_CODFIL")

cDataIni := diaInicial(cDataIni)

cSQL+="SELECT '0' TIPO, SA6.R_E_C_N_O_ R_E_C_N_O_,"
cSQL+= cFilCod + " E5_FILIAL,"
cSQL+= IIF(Empty(cDataIni), "''", Any2DBStr(STOD(cDataIni)))
cSQL+=       " E5_DATA,'' E5_CODCAT,'Saldo Inicial' E5_HISTORI,"
cSQL+= IIF(Empty(cDataIni), "''", Any2DBStr(STOD(cDataIni)))
cSQL += " E5_DTCRED, 0 E5_VALPAG,  "
	cSQL+= "0 E8_VALOR "
cSQL+= ",A6_BANCO E5_BANCO, A6_AGENCIA E5_AGENCIA, A6_CONTA E5_CONTA, '' E5_NUMCHEQ, 'S' E5_RECPAG"
cSQL+=	",'' E5_PESSOA"
cSQL+=" FROM SA6 INNER JOIN XX2 ON XX2.D_E_L_E_T_ = '' and XX2_ACCESS = '1' and XX2_GRUPO = " + Any2DBStr(cEmpAnt)
If aScan(aQuery, {|a| Upper(a[1]) == "BRANCHES" }) == 0
	cSQL+=" and XX2_CODFIL = " + Any2DBStr(SubStr(cFilAnt, 3))
EndIf 
cSQL+=" WHERE SA6.D_E_L_E_T_ = '' and A6_FILIAL = " + cFilCod
cSQL+="UNION "

Return cSQL

/*/{Protheus.doc} diaInicial
Função para tratar o iniDate da API Bank Statement

@param dIniDate, date, data inicial enviada pelo app

@author jefferson.dias
@since 18/07/2017
@version 1.0
/*/
Function diaInicial(dIniDate)
Local dDateRet	:= StoD(dIniDate)
Local nDay			:= Day(dDateRet) - 1
Local nMes			:= Month(dDateRet)
Local nYear		:= Year(dDateRet)

If nDay == 0
	nMes	:= nMes - 1
	If nMes == 0
		nMes		:= 12
		nYear		:= nYear - 1
		dDateRet	:= LastDay(CtoD("01/"+ Str(nMes) +"/"+ Str(nYear)))
	Else
		dDateRet	:= LastDay(CtoD("01/"+ StrZero(nMes,2) +"/"+ Str(nYear)))
	EndIf
Else
	dDateRet	:= CtoD(StrZero(nDay,2)+ "/"+ StrZero(nMes,2) +"/"+ Str(nYear))
EndIf

Return DtoS(dDateRet)