#include "protheus.ch"

//------------------------------------------------------------------------------
Function WmsCalcEnd(cArmazem,cEndereco,cIdUnitiz,lExeMovto)
Local aAreaAnt  := GetArea()
Local cQuery    := ""
Local cAliasQry := ""
Local aTamSx3   := {}
Local aCalcOcup := {0,0}
Default cIdUnitiz := ""
Default lExeMovto := .F.

	// Realiza o cálculo do peso dos produtos que já estão no endereço destino
	cQuery := " SELECT SUM ( ( SB1.B1_PESO + ("
	cQuery +=               " CASE WHEN (SB1.B1_CONV > 0 AND SB1.B1_TIPCONV = 'D')"
	cQuery +=                    " THEN (SB5.B5_ECPESOE / SB1.B1_CONV)"
	cQuery +=                    " ELSE  SB5.B5_ECPESOE"
	cQuery +=                " END ) ) * ( D14.D14_QTDEST + D14.D14_QTDEPR ) ) D14_PESUNI,"
	// Se o unitizador que está no endereço controla altura pelo unitizador, não calcula o volume dos itens
	cQuery +=        " SUM( CASE WHEN D0T.D0T_CTRALT = '2' THEN 0 ELSE "
	cQuery +=         " ( ( B5_COMPRLC * B5_LARGLC * B5_ALTURLC ) * ("
	cQuery +=             " CASE WHEN (SB1.B1_CONV > 0 AND SB1.B1_TIPCONV = 'D')"
	cQuery +=                   " THEN ( ( D14.D14_QTDEST + D14.D14_QTDEPR ) / SB1.B1_CONV)"
	cQuery +=                   " ELSE   ( D14.D14_QTDEST + D14.D14_QTDEPR )"
	cQuery +=               "END ) ) END ) D14_VOLUNI"
	cQuery +=   " FROM "+RetSqlName("D14")+" D14"
	cQuery +=  " INNER JOIN "+RetSqlName("SB1")+" SB1"
	cQuery +=     " ON SB1.B1_FILIAL = '"+xFilial("SB1")+"'"
	cQuery +=    " AND SB1.B1_COD = D14.D14_PRODUT"
	cQuery +=    " AND SB1.D_E_L_E_T_ = ' '"
	cQuery +=  " INNER JOIN "+RetSqlName("SB5")+" SB5"
	cQuery +=     " ON SB5.B5_FILIAL = '"+xFilial("SB5")+"'"
	cQuery +=    " AND SB5.B5_COD = SB1.B1_COD"
	cQuery +=    " AND SB5.D_E_L_E_T_ = ' '"
	cQuery +=   " LEFT JOIN "+RetSqlName("D0T")+" D0T"
	cQuery +=     " ON D0T.D0T_FILIAL = '"+xFilial("D0T")+"'"
	cQuery +=    " AND D0T.D0T_CODUNI = D14.D14_CODUNI"
	cQuery +=    " AND D0T.D_E_L_E_T_ = ' '"
	cQuery +=  " WHERE D14.D14_FILIAL = '"+xFilial("D14")+"'"
	cQuery +=    " AND D14.D14_LOCAL = '"+cArmazem+"'"
	cQuery +=    " AND D14.D14_ENDER = '"+cEndereco+"'"
	// Se estiver executando o movimento, não deve considerar o unitizador movimentado
	If !Empty(cIdUnitiz)
		If lExeMovto
			cQuery += " AND D14.D14_IDUNIT <> '"+cIdUnitiz+"'"
		Else
			cQuery += " AND D14.D14_IDUNIT = '"+cIdUnitiz+"'"
		EndIf
	EndIf
	cQuery +=    " AND D14.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasQry:= GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	aTamSx3 := TamSx3("B1_PESO"); TcSetField(cAliasQry,'D14_PESUNI','N',aTamSx3[1],aTamSx3[2])
	TcSetField(cAliasQry,'D14_VOLUNI','N',16,6)
	If (cAliasQry)->(!Eof())
		aCalcOcup[1] := (cAliasQry)->D14_PESUNI
		aCalcOcup[2] := (cAliasQry)->D14_VOLUNI
	EndIf
	(cAliasQry)->(DbCloseArea())

	// Realiza o cálculo do peso dos unitizadores que já estão no endereço destino
	cQuery := " SELECT SUM (D0T_TARA * NRU.D14_NRUNIT) D0T_PESUNI,"
	cQuery +=        " SUM ((D0T_ALTURA * D0T_LARGUR * D0T_COMPRI) * NRU.D14_NRUNIT) D0T_VOLUNI"
	cQuery +=   " FROM "+RetSqlName("D0T")+" D0T"
	cQuery +=  " INNER JOIN (SELECT COUNT(DISTINCT D14.D14_IDUNIT) D14_NRUNIT,"
	cQuery +=                     " D14.D14_CODUNI"
	cQuery +=                " FROM "+RetSqlName("D14")+" D14"
	cQuery +=               " WHERE D14.D14_FILIAL = '"+xFilial("D14")+"'"
	cQuery +=                 " AND D14.D14_LOCAL = '"+cArmazem+"'"
	cQuery +=                 " AND D14.D14_ENDER = '"+cEndereco+"'"
	// Se estiver executando o movimento, não deve considerar o unitizador movimentado
	If !Empty(cIdUnitiz)
		If lExeMovto
			cQuery +=         " AND D14.D14_IDUNIT <> '"+cIdUnitiz+"'"
		Else
			cQuery +=         " AND D14.D14_IDUNIT = '"+cIdUnitiz+"'"
		EndIf
	EndIf
	cQuery +=                 " AND D14.D_E_L_E_T_ = ' '
	cQuery +=               " GROUP BY D14.D14_CODUNI) NRU"
	cQuery +=     " ON D0T.D0T_CODUNI = NRU.D14_CODUNI"
	cQuery +=  " WHERE D0T.D0T_FILIAL = '"+xFilial("D0T")+"'"
	cQuery +=    " AND D0T.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasQry:= GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	aTamSx3 := TamSx3("D0T_TARA"); TcSetField(cAliasQry,'D0T_PESUNI','N',aTamSx3[1],aTamSx3[2])
	TcSetField(cAliasQry,'D0T_VOLUNI','N',16,6)
	If (cAliasQry)->(!Eof())
		aCalcOcup[1] += (cAliasQry)->D0T_PESUNI
		aCalcOcup[2] += (cAliasQry)->D0T_VOLUNI
	EndIf
	(cAliasQry)->(DbCloseArea())

	RestArea(aAreaAnt)
Return aCalcOcup

//------------------------------------------------------------------------------
Function WmsCalcIt(cProduto,nQtde)
Local aAreaAnt  := GetArea()
Local cQuery    := ""
Local cAliasQry := ""
Local aTamSx3   := {}
Local aCalcItem := {0,0}

	// Realiza o cálculo do peso do produto que está sendo movimentado
	cQuery := " SELECT SUM ( ( SB1.B1_PESO + ("
	cQuery +=               " CASE WHEN (SB1.B1_CONV > 0 AND SB1.B1_TIPCONV = 'D')"
	cQuery +=                    " THEN (SB5.B5_ECPESOE / SB1.B1_CONV)"
	cQuery +=                    " ELSE  SB5.B5_ECPESOE"
	cQuery +=                " END ) ) * "+cValtoChar(nQtde)+" ) PESOITEM,"
	// Realiza o cálculo do volume do produto que está sendo movimentado
	cQuery +=        " SUM( ( B5_COMPRLC * B5_LARGLC * B5_ALTURLC ) * ("
	cQuery +=             " CASE WHEN (SB1.B1_CONV > 0 AND SB1.B1_TIPCONV = 'D')"
	cQuery +=                   " THEN ( "+cValtoChar(nQtde)+" / SB1.B1_CONV)"
	cQuery +=                   " ELSE   "+cValtoChar(nQtde)+""
	cQuery +=               " END ) ) VOLITEM"
	cQuery +=   " FROM "+RetSqlName("SB1")+" SB1"
	cQuery +=  " INNER JOIN "+RetSqlName("SB5")+" SB5"
	cQuery +=     " ON SB5.B5_FILIAL  = '"+xFilial("SB5")+"'"
	cQuery +=    " AND SB5.B5_COD     = SB1.B1_COD"
	cQuery +=    " AND SB5.D_E_L_E_T_ = ' '"
	cQuery +=  " WHERE SB1.B1_FILIAL  = '"+xFilial("SB1")+"'"
	cQuery +=    " AND SB1.B1_COD     = '"+cProduto+"'"
	cQuery +=    " AND SB1.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasQry:= GetNextAlias()
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	aTamSx3 := TamSx3("B1_PESO"); TcSetField(cAliasQry,"PESOITEM","N",aTamSx3[1],aTamSx3[2])
	TcSetField(cAliasQry,"VOLITEM",'N',16,6)
	If (cAliasQry)->(!Eof())
		aCalcItem[1] := (cAliasQry)->PESOITEM
		aCalcItem[2] := (cAliasQry)->VOLITEM
	EndIf
	(cAliasQry)->(DbCloseArea())

	RestArea(aAreaAnt)
Return aCalcItem
