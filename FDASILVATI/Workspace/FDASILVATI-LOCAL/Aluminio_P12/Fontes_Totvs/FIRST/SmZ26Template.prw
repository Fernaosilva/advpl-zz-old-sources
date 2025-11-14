#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

Function SmZ26Template()
#IFDEF TOP
Local aTemplate

dbSelectArea("Z26")
dbSetOrder(1)
If !SMSeek(xFilial("Z26") + Repl("0", Len(Z26_CODIGO)))
	//Garantir que existam categorias
	ChkFile("SED")
	SmSEDTemplate()
	aTemplate := temp()
	SmArrTemplate("Z26", aTemplate, .T.)
EndIf

#ENDIF

Return

#IFDEF TOP
Static Function temp()
Local nSelect := Select()
Local cCodigo := Repl("0", Len(Z26->Z26_CODIGO))
Local aRet := {{"Z26_CODIGO", "Z26_CODCAT", "Z26_ITEM"}}
Local cSQL := "SELECT ED_CODCAT, ED_TPCART FROM SED WHERE " + SmSubRegFil("SED", xFilial("SED"))
Local aLin

SmSQLExec(cSQL)
SCAN
	aLin := {cCodigo, ED_CODCAT}
	If ED_TPCART <> "1" .And. ED_TPCART <> "7"
		aAdd(aLin, "0002")
	Else
		aAdd(aLin, "0001")
	EndIf
	aAdd(aRet, aLin)
	aLin := aClone(aLin)
	aLin[3] := "0003"
	aAdd(aRet, aLin)
ENDSCAN
dbCloseArea()
dbSelectAreA(nSelect)

Return aRet
#ENDIF