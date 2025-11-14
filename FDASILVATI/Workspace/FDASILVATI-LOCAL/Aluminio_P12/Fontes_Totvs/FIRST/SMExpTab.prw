#Include "Protheus.Ch"

Function SMExpTab(cArqAli, cBufLid, aArrLay, nConImp, cArqTxt, cArqFil)
/****************************************************************************************
* Importa os Clientes
*
***/
Local xValLay
Local cCmpLay
Local bBloLay
Local cLinAtu
Local nConLay := 0
Local cTipPes := ""
Local cCGCCli := ""
Local cRetFun := "3"
Local aArrCT2 := {}

Local cAliExp := cArqAli

Local nHandle := FCreate(cArqTxt, 0)
Local nTamCmp := 0
Local nxI     := 0
Local nNumReg := 0

If nHandle < 0
	cRetFun := "1"
	Return
EndIf

If !Empty(cArqFil)
	dbSelectArea( cAliExp )
	Set Filter To &cArqFil
EndIf

(cAliExp)->(dbGoTop())
While (cAliExp)->( ! EoF() )

	aArrCT2 := {}
	cLinAtu := ""
	nNumReg++	
	
	For nConLay := 1 To Len(aArrLay)
		cCmpLay := AllTrim(aArrLay[nConLay, 1])
		nTamCmp := (aArrLay[nConLay, 3] - aArrLay[nConLay, 2]) + 1
		If At("_", cCmpLay) == 0
			xValLay := aArrLay[nConLay][1]
 		Else
			xValLay := &((cAliExp)+"->"+(aArrLay[nConLay][1]))
 		EndIf
 		bBloLay := aArrLay[nConLay, 4]

 		If ! Empty(bBloLay)
	 		xValLay := Eval(&bBloLay, xValLay)
	 	EndIf
	 	
	 	If At("_", cCmpLay) == 0
	 		&cCmpLay := xValLay
	 	EndIf
 		aAdd(aArrCT2, {AllTrim(cCmpLay), xValLay, Nil})
	Next
	
	For nxI := 1 To Len(aArrCT2)
		cLinAtu += aArrCT2[nxI][2]
	Next nxI

	FWrite(nHandle, cLinAtu +Chr(13)+Chr(10))
			
	(cAliExp)->(dbSkip())	
	
EndDo

FT_FUse ()
FClose (nHandle)

Set Filter To

Return cRetFun