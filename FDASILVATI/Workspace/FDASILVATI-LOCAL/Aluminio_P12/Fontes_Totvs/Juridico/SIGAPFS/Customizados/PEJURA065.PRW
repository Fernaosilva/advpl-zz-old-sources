#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'

//----------------------------------------------------------------------
/*/{Protheus.doc} J065MENU()
Cria o botão no MenuDef referente a SM PFS121 que mostra o total de
adiantamento por cleinte / loja /caso.

@author TOTVS

@since 29/06/2016
@version 1.0
/*/
//----------------------------------------------------------------------
User Function J065MENU()
Local aRotina  := {}

	aAdd( aRotina, {'Tot. por ' +AllTrim(RetTitle("E1_CLIENTE")) , "U_JA065TOT('1')"  , 0, 2, 0, NIL } )
	aAdd( aRotina, {'Tot. por ' +AllTrim(RetTitle("E1_LOJA"))    , "U_JA065TOT('2')"  , 0, 2, 0, NIL } )
	aAdd( aRotina, {'Tot. por ' +AllTrim(RetTitle("E1__CCASO"))  , "U_JA065TOT('3')"  , 0, 2, 0, NIL } )

Return aRotina

//----------------------------------------------------------------------
/*/{Protheus.doc} JA065TOT()
Mostra Saldo geral por cliente, loja ou caso
@author TOTVS
@since 29/06/2016
@version 1.0
/*/
//----------------------------------------------------------------------
User Function JA065TOT(cTipo)

Local aArea     := GetArea()
Local cPref     := Alltrim(GETMV("MV_JADTPRF"))
Local cTip      := Alltrim(GETMV("MV_JADTTP"))
Local cQuery    := ""
Local cQryRes   := GetNextAlias()

//--- Objetos do ListBox
Local oDlgRes   := Nil
Local oLbx      := Nil
Local cTitle    := ""
Local oFont     := Nil

Local aLinha    := {}
Local aColuna   := {}
Local aCabec    := {}
Local xValor    := Nil
Local nI        := 0

Default cTipo   := '1'

Do Case
	Case cTipo == '1' //Cliente
		cQuery := " SELECT SE1.E1_CLIENTE, SE1.E1_MOEDA, SUM(SE1.E1_SALDO) AS E1_SALDO " + CRLF
		cTitle   := "Saldo por " +AllTrim(RetTitle("E1_CLIENTE"))
	Case cTipo == '2' //Cliente e loja
		cQuery := " SELECT SE1.E1_CLIENTE, SE1.E1_LOJA, SE1.E1_NOMCLI, SE1.E1_MOEDA, SUM(SE1.E1_SALDO) AS E1_SALDO "  + CRLF
		cTitle   := "Saldo por " +AllTrim(RetTitle("E1_CLIENTE")) + " e " +AllTrim(RetTitle("E1_LOJA"))
	Case cTipo == '3' //Caso
		cQuery := " SELECT SE1.E1__CCASO, SE1.E1__DCASO, SE1.E1_MOEDA, SUM(SE1.E1_SALDO) AS E1_SALDO " + CRLF
		cTitle   := "Saldo por " +AllTrim(RetTitle("E1__CCASO"))
End Case
cQuery +=         " FROM " + RetSqlName('SE1') + " SE1 " + CRLF
cQuery +=         " WHERE SE1.D_E_L_E_T_ = ' ' " + CRLF
Do Case
	Case cTipo == '1' //Cliente
		cQuery += " AND SE1.E1_CLIENTE = '" +SE1->E1_CLIENTE+"' " + CRLF
	Case cTipo == '2' //Cliente e loja
		cQuery += " AND SE1.E1_CLIENTE = '" +SE1->E1_CLIENTE+"' " + CRLF
		cQuery += " AND SE1.E1_LOJA = '"+SE1->E1_LOJA+"' " + CRLF
	Case cTipo == '3' //Caso
		cQuery += " AND SE1.E1__CCASO = '"+SE1->E1__CCASO+"' " + CRLF
End Case
cQuery +=         " AND SE1.E1_PREFIXO = '" +cPref+ "' " + CRLF
cQuery +=         " AND SE1.E1_TIPO ='" +cTip+ "' " + CRLF
cQuery +=         " AND SE1.E1_SALDO > 0  " + CRLF

Do Case
	Case cTipo == '1' //Cliente
		cQuery += " GROUP BY SE1.E1_CLIENTE, SE1.E1_MOEDA " + CRLF
	Case cTipo == '2' //Cliente e loja
		cQuery += " GROUP BY SE1.E1_CLIENTE, SE1.E1_LOJA, SE1.E1_NOMCLI, SE1.E1_MOEDA "  + CRLF
	Case cTipo == '3' //Caso
		cQuery += " GROUP BY SE1.E1__CCASO, SE1.E1__DCASO, SE1.E1_MOEDA " + CRLF
End Case

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cQryRes, .F., .T.)

aStruct := (cQryRes)->(DbStruct())

For nI := 1 to Len(aStruct)
	Aadd(aCabec, RetTitle(aStruct[nI,1]) )
Next nI

While !(cQryRes)->(Eof())

	For nI := 1 to Len(aStruct)
		If aStruct[nI,2] == "C"
			xValor  := Alltrim(&((cQryRes)->(aStruct[nI,1])) )
		ElseIf aStruct[nI,1] == "E1_SALDO"
			xValor  := Transform( &((cQryRes)->(aStruct[nI,1])), "@E 999,999,999.99" )
		ElseIf aStruct[nI,1] == "E1_MOEDA"
			xValor  := JurGetDados('CTO',1,xFilial('CTO')+ StrZero(&((cQryRes)->(aStruct[nI,1])), 2), 'CTO_SIMB' )
		EndIf
		aAdd(aLinha, xValor)

	Next nI

	aAdd(aColuna, aLinha)
	aLinha := {}

	(cQryRes)->(dbSkip())
EndDo

(cQryRes)->(dbCloseArea())

DEFINE FONT oFont NAME "Ms Sans Serif" BOLD

DEFINE MSDIALOG oDlgRes FROM 0,0 TO 378,844 TITLE cTitle PIXEL

oLbx := RDListBox(0.5, 0.5, 410 , 165, aColuna, aCabec, /*aTamanho*/, /*aPicture*/,, /*{||Dobleclick()}*/ )


ACTIVATE MSDIALOG oDlgRes CENTERED ON INIT ( EnchoiceBar( oDlgRes, {|| oDlgRes:End() }, {|| oDlgRes:End() },,;
															/*aButtons*/,/*nRecno*/,/*cAlias*/, .F., .F.,.T.,.F.,.F. ) )

oFont:End()
DeleteObject( oDlgRes )
DeleteObject( oLbx )

RestArea( aArea )

Return Nil