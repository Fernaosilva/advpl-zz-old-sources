#Include 'Protheus.ch'

Function SmSBMTemplate()
Local aTemplate
If SmCanTemplate("SBM")
	aTemplate := template()
	If !Empty(aTemplate)
		SmArrTemplate("SBM", aTemplate)
	Endif
EndIf

Return

Static Function template()
Local cRamo    := SmRamoAtiv()
Local aRet     := {}

If cRamo == "003" //Saúde
	aAdd(aRet,{'BM_CODGRP','BM_DESCRI'})
	aAdd(aRet,{"0001","PROCEDIMENTOS"})
	aAdd(aRet,{"0002","MATERIAIS"})
	aAdd(aRet,{"0003","MEDICAMENTOS"})
EndIf

Return aRet