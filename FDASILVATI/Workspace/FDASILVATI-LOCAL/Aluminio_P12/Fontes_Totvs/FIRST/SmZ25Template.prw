#Include 'Protheus.ch'

Function SmZ25Template()
#IFDEF TOP
Local aTemplate

dbSelectArea("Z25")
dbSetOrder(1)
If !dbSeek(xFilial("Z25") + Repl("0", Len(Z25_CODIGO)))
	aTemplate := temp()
	SmArrTemplate("Z25", aTemplate, .T.)
	ChkFile("Z26")
	SmZ26Template()
EndIf

#ENDIF

Return

#IFDEF TOP
Static Function temp()
Local cCodigo := Repl("0", Len(Z25_CODIGO))
Local aRet := {{"Z25_CODIGO", "Z25_ITEM", "Z25_NOME", "Z25_TIPO", "Z25_ORDEM", "Z25_ITEANT"} ;
			,{cCodigo, "0001", "RECEITAS", "1", "0001", ""} ;
			,{cCodigo, "0002", "DESPESAS", "2", "0002", "0001"} ;
			,{cCodigo, "0003", "TOTAL", "3", "0003", "0002"} ;
			}
Return aRet
#ENDIF