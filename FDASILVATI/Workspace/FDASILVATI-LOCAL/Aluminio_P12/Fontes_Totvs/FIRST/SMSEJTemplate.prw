#Include 'Protheus.ch'

Function SmSEJTemplate()
Local oLic := SmGetLicense()
Local aTemplate

If oLic:nProdId == 18
	If SmCanTemplate("SEJ")
		aTemplate := template()
		If !Empty(aTemplate)
			SmArrTemplate("SEJ", aTemplate)
		Endif
	EndIf
EndIf

Return

Static Function template()
Local aRet := {}

aAdd(aRet,{'EJ_CODTIP','EJ_DESCRI','EJ_CDCNAB'})
aAdd(aRet,{"1","NOTA FISCAL DE ENTRADA","01"})
aAdd(aRet,{"2","NOTA FISCAL DE SAIDA","01"})
aAdd(aRet,{"3","DUPLICATA","01"})
aAdd(aRet,{"4","CARNET","01"})
aAdd(aRet,{"5","FATURA","01"})
aAdd(aRet,{"6","NOTA PROMISSORIA","02"})
aAdd(aRet,{"7","CHEQUE","01"})
aAdd(aRet,{"8","DOCUMENTO","05"})

Return aRet