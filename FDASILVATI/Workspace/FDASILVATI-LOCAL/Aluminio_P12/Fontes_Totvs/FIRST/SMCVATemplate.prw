#Include 'Protheus.ch'

Function SmCVATemplate()
/*Local oLic := SmGetLicense()
Local aTemplate

If oLic:nProdId == 18 .And. SmCanTemplate("CVA")
	aTemplate := template()
	If !Empty(aTemplate)
		SmArrTemplate("CVA", aTemplate)
	Endif
EndIf
*/
Return

Static Function template()
Local cRamo := SmRamoAtiv()
Local aRet  := {}

aAdd(aRet,{'CVA_CODIGO','CVA_DESCRI','CVA_TIPO','CVA_ATIVO'})
aAdd(aRet,{"001","NOTA FISCAL ENTRADA","1","S"})
aAdd(aRet,{"002","NOTA FISCAL DE SAIDA","2","S"})
aAdd(aRet,{"003","CONTAS A PAGAR","3","S"})
aAdd(aRet,{"004","CONTAS A RECEBER","4","S"})
aAdd(aRet,{"005","BAIXAS DE TITULOS A PAGAR","5","S"})
aAdd(aRet,{"006","BAIXAS DE TITULO A RECEBER","5","S"})

Return aRet
