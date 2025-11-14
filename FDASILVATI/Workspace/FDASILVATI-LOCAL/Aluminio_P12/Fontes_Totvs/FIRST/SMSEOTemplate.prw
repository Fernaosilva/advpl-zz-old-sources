#Include 'Protheus.ch'

Function SmSEOTemplate()
Local oLic     := SmGetLicense()
Local aTemplate

//Banco caixa só entra em bases fly01
If SmCanTemplate("SEO")
	aTemplate := template()
	If !Empty(aTemplate)
		SmArrTemplate("SEO", aTemplate)
	Endif
EndIf

Return

Static Function template()
Local aRet     := {}

aAdd(aRet,{'EO_CODSIT','EO_DESCSIT','EO_TPBORD','EO_DESCONT'})
aAdd(aRet,{"0","CARTEIRA","0","0"})
aAdd(aRet,{"1","COBRANCA SIMPLES","1","0"})
aAdd(aRet,{"2","COBRANCA DESCONTADA","1","1"})
aAdd(aRet,{"3","COBRANCA CAUCIONADA","1","0"})
aAdd(aRet,{"4","COBRANCA VINCULADA","1","0"})
aAdd(aRet,{"5","COBRANCA C/ADVOGADO","1","0"})
aAdd(aRet,{"6","COBRANCA JUDICIAL","1","0"})
aAdd(aRet,{"7","COB CAUCAO DESCONT","1","1"})

Return aRet