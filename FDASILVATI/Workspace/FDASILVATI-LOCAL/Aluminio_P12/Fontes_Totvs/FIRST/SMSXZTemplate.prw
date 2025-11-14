#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

/*/{Protheus.doc} SmSXZTemplate
Template automático da tabela SXZ

@author thiago.santos
@since 25/10/2016
@version 1.0
/*/
Function SmSXZTemplate()

//Banco caixa só entra em bases fly01
If SmCanTemplate("SXZ")
	aTemplate := template()
	If !Empty(aTemplate)
		SmArrTemplate("SXZ", aTemplate)
	Endif
EndIf

Return

Static Function template()
Local aRet     := {}
Local oLic     := SmGetLicense()
Local aInfo    := oLic:GlobalNeeded()
Local aTemplate

aTemplate := { ;
	aInfo[#"stockControl"] ;
,	aInfo[#"warehouseControl"] ;
,	aInfo[#"batchControl"] ;
}

aAdd(aRet,{'XZ_ESTOQUE', 'XZ_ARMAZEM', 'XZ_LOTE'})
aAdd(aRet, aTemplate)

Return aRet