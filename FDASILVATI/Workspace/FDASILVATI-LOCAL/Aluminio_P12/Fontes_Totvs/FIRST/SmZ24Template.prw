#Include 'Protheus.ch'

Function SmZ24Template()
#IFDEF TOP
Local aTemplate

dbSelectArea("Z24")
dbSetOrder(1)
If !dbSeek(xFilial("Z24") + Repl("0", Len(Z24_CODIGO)))
	aTemplate := temp()
	SmArrTemplate("Z24", aTemplate, .T.)
	ChkFile("Z25")
	SmZ25Template()
EndIf

#ENDIF

Return

#IFDEF TOP
Static Function temp()
Local aRet := {{"Z24_CODIGO", "Z24_DESCRI"} ;
			,{Repl("0", Len(Z24_CODIGO)), "DRE PADRAO"}}
Return aRet
#ENDIF