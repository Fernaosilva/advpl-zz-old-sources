#Include "Protheus.ch"

/*/{Protheus.doc} RU09T01I
Function that returns VAT rate, base or value. This function must be called in Variable Taxes (MATA995) by filling the field "Inf. Formula" (FB_FORMENT).
@author felipe.morais
@since 16/05/2017
@version P12.1.16
@param cCalculo, characters, Needs to receive "A" to return rate, "B" to base and "V" to value.
@param nItem, numeric, Number of the line in the Purchase Order or Inflow Invoice.
@param aInfo, array, Array that contains at first position the number of the tax and at second position the tax code.
@type function
/*/

Function RU09T01I(cCalculo as Character, nItem as Numeric, aInfo as Array)
Local xRet as Numeric
Local nBase as Numeric
Local aArea as Array
Local aAreaSFC as Array
Local nAliq as Numeric

xRet := 0
nBase := 0
aArea := GetArea()
aAreaSFC := SFC->(GetArea())
nAliq := 0

If (cCalculo == "A")
	// Needs to return rate.
	xRet := GetBase(MaFisRet(nItem, "IT_CF"))
Elseif (cCalculo == "B")
	// Needs to return base.
	nBase := MaFisRet(nItem, "IT_VALMERC")
	DbSelectArea("SFC")
	SFC->(DbSetOrder(2))
	If (SFC->(DbSeek(xFilial("SFC") + MaFisRet(nItem, "IT_TES") + aInfo[1])))
		If (SFC->FC_LIQUIDO == "S")
			nBase -= MaFisRet(nItem, "IT_DESCONTO")
		Endif
	Endif
	xRet := nBase
Elseif (cCalculo == "V")
	// Needs to return value.
	nAliq := MaFisRet(nItem, "IT_ALIQIV1")
	If (SFC->(DbSeek(xFilial("SFC") + MaFisRet(nItem, "IT_TES"))))
		nBase := MaFisRet(nItem, "IT_VALMERC")//MaRetBasT(aInfo[,2], nItem, nAliq)
	Endif
	xRet := Round((nBase * (nAliq / 100)), 2)
Endif

RestArea(aAreaSFC)
RestArea(aArea)
Return(xRet)

/*/{Protheus.doc} RU09T01I
Function that returns the VAT Rate according to the VAT Code.
@author felipe.morais
@since 16/05/2017
@version P12.1.16
@param cCFO, characters, VAT Code.
@type function
/*/

Function GetBase(cCFO as Character)
Local nRet as Numeric
Local aArea as Array
Local aAreaF30 as Array
Local aAreaF31 as Array
Local aImposto as Array

nRet := 0
aArea := GetArea()
aAreaF30 := F30->(GetArea())
aAreaF31 := F31->(GetArea())

DbSelectArea("F31")
F31->(DbSetOrder(1))
If (F31->(DbSeek(xFilial("F31") + SubStr(cCFO, 1, TamSX3("F31_CODE")[1]))))
	DbSelectArea("F30")
	F30->(DbSetOrder(1))
	// Trying to find VAT Rate.
	If (F30->(DbSeek(xFilial("F30") + F31->F31_RATE)))
		// Needs to check if it is a formula or a rate.
		If ("/" $ F30->F30_RATE)
			aImposto := StrTokArr(F30->F30_RATE, "/")
			nRet := (Val(aImposto[1]) / Val(aImposto[2])) * 100
		Else
			nRet := Val(F30->F30_RATE)
		Endif
	Endif
Endif

RestArea(aAreaF31)
RestArea(aAreaF30)
RestArea(aArea)
Return(nRet)

/*/{Protheus.doc} RU09T01O
Function that returns VAT rate, base or value. This function must be called in Variable Taxes (MATA995) by filling the field "Outf. Formula" (FB_FORMSAI).
@author felipe.morais
@since 16/05/2017
@version P12.1.16
@param cCalculo, characters, Needs to receive "A" to return rate, "B" to base and "V" to value.
@param nItem, numeric, Number of the line in the Purchase Order or Inflow Invoice.
@param aInfo, array, Array that contains at first position the number of the tax and at second position the tax code.
@type function
/*/

Function RU09T01O(cCalculo as Character, nItem as Numeric, aInfo as Array)
Local xRet as Numeric
Local nBase as Numeric
Local aArea as Array
Local aAreaSFC as Array
Local nAliq as Numeric
Local cFunBkp as Character
Local nPosCol as Numeric

xRet := 0
nBase := 0
aArea := GetArea()
aAreaSFC := SFC->(GetArea())
nAliq := 0
nPosCol := 0

// Needs to check if it is called by Sales Order or Outflow Document.
// If ValType returns "U" it means that is called by Outflow Document.
If (ValType(cCalculo) == "U")
	MaFisSave() // Saves the actual status. Created by MATXFIS.
	MaFisEnd() // Clears all references of tax calculation. Created by MATXFIS.
	// Starts the header of tax calculation. Created by MATXFIS.
	MaFisIni(SC5->C5_CLIENTE,; // Customer Code
	SC5->C5_LOJAENT,; // Customer´s Branch Code
	"C",;
	SC5->C5_TIPO,; // Sales Order Type
	SC5->C5_TIPOCLI,; // Customer Type
	Nil,;
	Nil,;
	Nil,;
	Nil,;
	"MATA461",; // Source Code Name
	Nil,;
	Nil,;
	Nil,;
	Nil,;
	Nil,;
	Nil,;
	Nil,;
	{"", ""},,,SC5->C5_NUM,SC5->C5_CLIENTE,SC5->C5_LOJACLI,(SC6->C6_QTDVEN*SC6->C6_PRCVEN),,SC5->C5_TPFRETE)
	// Alters values or base of item. Created by MATXFIS.
	MaFisAlt('NF_MOEDA',M->C5_MOEDA)
	// Starts the items of tax calculation. Created by MATXFIS.
	MaFisAdd(SC6->C6_PRODUTO,; // Product Code
				SC6->C6_TES,; // Inflow Type
				SC6->C6_QTDVEN,; // Quantity
				SC6->C6_PRCVEN,; // Price
				SC6->C6_DESCONT,; // Discount
				"",;
				"",;
				0,;
				0,;
				0,;
				0,;
				0,;
				(SC6->C6_QTDVEN*SC6->C6_PRCVEN),; // Total
				0,;	
				,;
				,;
				SC6->C6_ITEM,; // Item
				0,;
				0,;
				SC6->C6_CF,; // Tax Operation
				{},;	
				"",;
				0,;
				"",;
				"",;
            	,;
            	,;
            	"")
    MaFisWrite(1) // Writes the values after started the process of tax calculation. Created by MATXFIS.
	xRet := ParamIXB[2] // Receives all tax calculation by parameter and redo tax calculation.
	xRet[2] := GetBase(MaFisRet(1, "IT_CF"))
	nBase := MaFisRet(1, "IT_VALMERC")
	DbSelectArea("SFC")
	SFC->(DbSetOrder(2))
	If (SFC->(DbSeek(xFilial("SFC") + MaFisRet(1, "IT_TES"))))
		If (SFC->FC_LIQUIDO == "S")
			nBase -= MaFisRet(1, "IT_DESCONTO")
		Endif
	Endif
	xRet[3] := nBase
	nAliq := xRet[2]
	If (SFC->(DbSeek(xFilial("SFC") + MaFisRet(1, "IT_TES"))))
		nBase := xRet[3]
	Endif
	xRet[4] := Round((nBase * (nAliq / 100)), 2)
	MaFisEnd() // Clears all references of tax calculation. Created by MATXFIS.
Else
	// If ValType returns "C" it means that is called by Sales Order.
	If (cCalculo == "A")
		// Needs to return rate.
		xRet := GetBase(MaFisRet(nItem, "IT_CF"))
	Elseif (cCalculo == "B")
		// Needs to return base.
		nBase := MaFisRet(nItem, "IT_VALMERC")
		DbSelectArea("SFC")
		SFC->(DbSetOrder(2))
		If (SFC->(DbSeek(xFilial("SFC") + MaFisRet(nItem, "IT_TES") + aInfo[1])))
			If (SFC->FC_LIQUIDO == "S")
				nBase -= MaFisRet(nItem, "IT_DESCONTO")
			Endif
		Endif
		xRet := nBase
	Elseif (cCalculo == "V")
		// Needs to return value.
		nAliq := MaFisRet(nItem, "IT_ALIQIV1")
		If (SFC->(DbSeek(xFilial("SFC") + MaFisRet(nItem, "IT_TES"))))
			nBase := MaFisRet(nItem, "IT_VALMERC")//MaRetBasT(aInfo[2], nItem, nAliq)
		Endif
		xRet := Round((nBase * (nAliq / 100)), 2)
	Endif
Endif

RestArea(aAreaSFC)
RestArea(aArea)
Return(xRet)
//merge branch 12.1.19