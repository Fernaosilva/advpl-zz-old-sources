#Include 'Protheus.ch'

/*/{Protheus.doc} SmSF5Template
Template interno para SF5

@author thiago.santos
@since 05/10/2016
@version 1.0
/*/
Function SmSF5Template()
Local aTemplate
Local cAux

If SmCanTemplate("SF5")
	aTemplate := template()
	SmArrTemplate("SF5", aTemplate)
	MPSInfoAdd("SF5" + cFilAnt, "***")
	FWFreeObj(aTemplate)
ElseIf Empty(MPSGetInfo("SF51_" + xFilial("SF5")))
	cAux := xFilial("SF5")
	aTemplate := {{'F5_CODTM','F5_TIPO','F5_DESCRI','F5_ATUEMP'}}
	If !SMSeek(cAux + "040")
		aAdd(aTemplate, {"030","3","DEVOLUCAO PRODUCAO","1"})
	EndIf 
	If !SMSeek(cAux + "530")
		aAdd(aTemplate, {"030","3","DEVOLUCAO PRODUCAO","1"})
	EndIf
	If Len(aTemplate) > 1
		SmArrTemplate("SF5", aTemplate)
	EndIf
	FWFreeObj(aTemplate)
	MPSInfoAdd("SF51_" + xFilial("SF5"), "***")
EndIf

Return

//template interno
Static Function template()
Local aRet     := {}

aAdd(aRet,{'F5_CODTM','F5_TIPO','F5_DESCRI','F5_ATUEMP'})
aAdd(aRet,{"010","1","APONTAMENTO PRODUCAO","1"})
aAdd(aRet,{"020","3","DEVOLUCAO CONSUMO","2"})
aAdd(aRet,{"030","3","DEVOLUCAO PRODUCAO","1"})
aAdd(aRet,{"040","3","ENTRADA DE ACERTO","2"})
aAdd(aRet,{"510","2","CONSUMO PROPRIO","2"})
aAdd(aRet,{"520","2","CONSUMO PRODUCAO","1"})
aAdd(aRet,{"530","2","SAIDA DE ACERTO","2"})

Return aRet