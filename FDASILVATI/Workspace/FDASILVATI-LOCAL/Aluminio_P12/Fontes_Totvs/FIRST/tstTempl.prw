#Include 'Protheus.ch'

Function tstTempl(cTable)
Local aStru := (cTable)->(dbStruct())
Local cRet  := "aAdd(aRet,{"
Local aExcl := { FPrefix(cTable) + "_FILIAL" ;
			,	FPrefix(cTable) + "_MSDT" ;
			,	FPrefix(cTable) + "_ICSHOP" ;
			,	FPrefix(cTable) + "_ATVCSHP" ;
			,	FPrefix(cTable) + "_CSHPUTC" ;
			,	FPrefix(cTable) + "_IPDVATV" ;
			,	FPrefix(cTable) + "_IPDVID" ;
			,	FPrefix(cTable) + "_IPDVINT" ;
			,	FPrefix(cTable) + "_MSUSRI" ;
			,	FPrefix(cTable) + "_MSUSRA" ;
			,	FPrefix(cTable) + "_MSAPPI" ;
			,	FPrefix(cTable) + "_MSAPPA" ;
}
Local cFil  := aExcl[1]
Local lVirg := .F.
Local uValue
Local nI

For nI := 1 To Len(aStru)
	If aScan(aExcl, aStru[nI, 1]) == 0
		If lVirg
			cRet += ","
		Else
			lVirg := .T.
		EndIf
		cRet += "'" + aStru[nI, 1] + "'"
	EndIf
Next

cRet += "})"

dbSelectArea(cTable)
dbSetOrder(1)
If SMSeek(xFilial(cTable))
	While !Eof() .and. SmField(cFil) == xFilial(cTable)
		lVirg := .F.
		cRet += CRLF + "aAdd(aRet,{"
		For nI := 1 To Len(aStru)
			If aScan(aExcl, aStru[nI, 1]) == 0
				If lVirg
					cRet += ","
				Else
					lVirg := .T.
				EndIf
				uValue := SmField(aStru[nI, 1])
				If ValType(uValue) == "C"
					cRet += Any2Str(Alltrim(uValue))
				Else
					cRet += Any2Str(uValue)
				EndIf
			EndIf
		Next
		cRet += "})"
		dbSkip()
	EndDo
Endif


VisLog("codigo", cRet)

Return