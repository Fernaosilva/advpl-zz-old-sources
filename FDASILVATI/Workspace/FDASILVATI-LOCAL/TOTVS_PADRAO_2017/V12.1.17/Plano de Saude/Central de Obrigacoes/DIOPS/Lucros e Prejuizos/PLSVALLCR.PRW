#Include 'totvs.ch'

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} LucrPrej01

Validação de Lucros e Prejuízos

@author Roger C
@since 06/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function LucrPrej01()
	Local lRet		:= .T.
	Local cSql		:= ""
	Local nNAlia1	:= GetNextAlias()
	Local nNAlia2	:= GetNextAlias()
	Local nSoma		:= 0
	Local nDebCre	:= 0

	//Soma de CREDITO + DEBITO da conta 256 do Balancete
	cSql := "SELECT B8A_CREDIT + (-B8A_DEBITO) B8A_CREDEB FROM " + RetSqlName("B8A") + " WHERE B8A_FILIAL = '" + xFilial("B8A") + "' AND B8A_CODOPE = '" + B8E->B8E_CODOPE + "' AND B8A_CODOBR = '" + B8E->B8E_CODOBR + "' "
	cSql += "AND B8A_ANOCMP = '" + B8E->B8E_ANOCMP + "' AND B8A_CDCOMP = '" + B8E->B8E_CDCOMP + "' AND B8A_CONTA = '256' AND D_E_L_E_T_ = ' '"
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),nNAlia1,.F.,.T.)

	If !(nNAlia1)->(Eof())
		nDebCre := (nNAlia1)->B8A_CREDEB
	EndIf
	
	(nNAlia1)->(dbCloseArea())
	
	//Somatoria do quadro
	cSql := "SELEC SUM(B8E_VLRCON) B8E_VLRCON FROM " + RetSqlName("B8E") + " WHERE B8E_FILIAL = '" + xFilial("B8E") + "' AND B8E_CODOPE = '" + B8E->B8E_CODOPE + "' AND B8E_CODOBR = '" + B8E->B8E_CODOBR + "' "
	cSql += "AND B8E_ANOCMP = '" + B8E->B8E_ANOCMP + "' AND B8E_CDCOMP = '" + B8E->B8E_CDCOMP + "' AND D_E_L_E_T_ = ' '"
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),nNAlia2,.F.,.T.)

	If !(nNAlia1)->(Eof())
		nSoma := (nNAlia2)->B8E_VLRCON
	EndIf
	
	(nNAlia2)->(dbCloseArea())
	
	If nSoma <> nDebCre
		lRet := .F.
	EndIf

Return lRet