#Include 'Protheus.ch'

Function SmSZFTemplate()
Local aTemplate

If SmCanTemplate("SZF")
	aTemplate := template()
	If !Empty(aTemplate)
		SmArrTemplate("SZF", aTemplate)
	Endif
EndIf

Return

Static Function template()
Local aRet  := {}

aAdd(aRet,{'ZF_ORDEM','ZF_CODIGO','ZF_STATUS','ZF_TABELA','ZF_WEBSERV','ZF_INDICE','ZF_DESCRI','ZF_LISTA','ZF_DETALHE','ZF_CONFIRM'})
aAdd(aRet,{"010","001","1","SC5","activityHistory",1,"Cadastro Pedido de Venda","activityHistory.xml?executionExportStatus=false","activityHistoryHierarchical/<id>.xml","activityHistory/<id>.xml"})

Return aRet
