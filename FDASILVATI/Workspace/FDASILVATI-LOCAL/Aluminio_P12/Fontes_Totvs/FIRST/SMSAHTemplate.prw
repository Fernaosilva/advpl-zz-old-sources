#Include 'Protheus.ch'

Function SmSAHTemplate()
Local oLic := SmGetLicense()
Local aTemplate
If SmCanTemplate("SAH")
	aTemplate := template()
	If !Empty(aTemplate)
		SmArrTemplate("SAH", aTemplate)
	Endif
EndIf

If oLic:nProdId == 18
	dbSelectArea("SAH")
	dbSetorder(1)
	If !dbSeek(xFilial("SAH") + "GL")
		RecLock("SAH", .T.)
		AH_FILIAL = xFilial("SAH")
		AH_CODUM = "GL"
		AH_DESCRI = "GALAO"
		AH_ABREV = "99"
		MSUnlock()
	EndIf
EndIf

Return

Static Function template()
Local aRet     := {}

aAdd(aRet,{'AH_CODUM','AH_DESCRI','AH_ABREV'})
aAdd(aRet,{"AR","ARROBA","99"})
aAdd(aRet,{"CX","CAIXA","99"})
aAdd(aRet,{"FL","FOLHAS","99"})
aAdd(aRet,{"G","GRAMA","g"})
aAdd(aRet,{"HR","HORA","h"})
aAdd(aRet,{"KG","QUILOGRAMA","kg"})
aAdd(aRet,{"L","LITRO","l"})
aAdd(aRet,{"LB","LIBRA","99"})
aAdd(aRet,{"M","METRO","m"})
aAdd(aRet,{"M2","METRO QUADRADO","m2"})
aAdd(aRet,{"M3","METRO CUBICO","m3"})
aAdd(aRet,{"MG","MILIGRAMA","mg"})
aAdd(aRet,{"MI","MILHEIRO","99"})
aAdd(aRet,{"ML","MILILITRO","99"})
aAdd(aRet,{"MM","MILIMETRO","mm"})
aAdd(aRet,{"PC","PECA","pç"})
aAdd(aRet,{"SC","SACO","99"})
aAdd(aRet,{"UN","UNIDADE","unid"})
aAdd(aRet,{"YD","JARDA","99"})
aAdd(aRet,{"GL","GALAO","99"})

Return aRet