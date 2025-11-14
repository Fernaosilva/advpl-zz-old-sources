#Include 'Protheus.ch'

Function SmSA6Template()
Local oLic     := SmGetLicense()
Local aTemplate

//Banco caixa só entra em bases fly01
If oLic:nProdId == 18
	If SmCanTemplate("SA6")
		aTemplate := template()
		If !Empty(aTemplate)
			SmArrTemplate("SA6", aTemplate)
		Endif
	Else
		dbSelectArea("SA6")
		dbSetOrder(1)
		If !dbSeek(xFilial("SA6") + "XXX" + "XXXXX" + "XXXXXXXXXX")
			SmArrTemplate("SA6", template(), .T.)
		EndIf
	EndIf
EndIf

Return

Static Function template()
Local aRet     := {}

aAdd(aRet,{'A6_BANCO','A6_AGENCIA','A6_CONTA','A6_NOME','A6_FLUXO','A6_MOEDA','A6_GESTAO','A6_FILORIG','A6_PADRAO'})
aAdd(aRet,{"XXX","XXXXX","XXXXXXXXXX","CAIXA","2","1","2",cFilAnt,"1"})

Return aRet