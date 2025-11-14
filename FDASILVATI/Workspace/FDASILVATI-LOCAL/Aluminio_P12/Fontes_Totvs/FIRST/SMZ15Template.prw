#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

Function SmZ15Template()
Local aTemplate
Local lRet

dbSelectArea("Z15")
If lRet := dbSeek(xFilial("Z15"))
	If Empty(Z15_COND) //A tabela foi recém convertida, precisa rodar os templates de novo
		#IFDEF TOP
			SmSQlRun("DELETE FROM Z15 WHERE Z15_FILIAL = '" + xFilial("Z15") +"'", "Z15")
		#ELSE
			DELETE FROM Z15 WHERE Z15_FILIAL == ?xFilial("Z15")? ORDER 1
		#ENDIF
		aTemplate := tempZ14()
		lRet := .F.
	EndIf
Else
	aTemplate := temp()
EndIf

If !lret
	SmArrTemplate("Z15", aTemplate)
EndIf

Return

Static Function temp()
Local cRamo := SmRamoAtiv()
Local aRet
Local nI

If cRamo == "003" //Saúde
	aRet := {{"Z15_CODIGO", "Z15_COND"};
	,	{"001", "001"};
	,	{"004", "001"};
	,	{"005", "001"};
	}
	//Cheque aceita todas as condições de pagamento
	For nI := 1 to 20
		aAdd(aRet, {"002", StrZero(nI, 3)})
	Next
	aAdd(aRet, {"003", "001"})
	//Cartão de crédito tem todas as formas parceladas com entrada, com periodicidade de 30 dias
	For nI := 12 to 20
		aAdd(aRet, {"003", StrZero(nI, 3)})
	Next
	
Else //Padrão
	aRet := {{"Z15_CODIGO", "Z15_COND"};
	,	{"001", "001"};
	,	{"002", "001"};
	,	{"003", "001"};
	,	{"004", "001"};
	,	{"005", "001"};
	}
EndIf

Return aRet

Static Function tempZ14()
Local aRet
#IFDEF TOP
Local aArea := GetArea()

SmSQLExec("SELECT Z14_CODIGO, '001' COND FROM Z14 WHERE " + SmSubRegFil("Z14", xFilial("Z14")))
aRet := {}
SCAN
	aAdd(aRet, {Z14_CODIGO, COND})
ENDSCAN

dbCloseArea()
RestArea(aArea)
#ELSE
aRet := XSELECT #(Z14_CODIGO), #('001') ;
			FROM (TAB Z14 ;
				WHERE Z14_FILIAL == ?xFilial('Z14'))
#ENDIF
Return aRet