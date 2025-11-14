#Include 'Protheus.ch'

/*/{Protheus.doc} SmSZSTemplate
Programa que executa template da tabela SZT - Template de exportação de registros - Integração PDV.

@author paulo.barbosa
@since 30/11/2016
@version 1.0
/*/
Function SmSZSTemplate()
Local oLic := SmGetLicense()
Local aTemplate

If oLic:nProdId == 18
	If SmCanTemplate("SZS")
		aTemplate := template()
		If !Empty(aTemplate)
			SmArrTemplate("SZS", aTemplate)
		Endif
	EndIf
EndIf


Return .T.

Static Function template()
Local aRet       := {}

aAdd(aRet,{'ZS_ORDEM','ZS_CODIGO','ZS_STATUS','ZS_TABELA','ZS_CLASSE','ZS_INDICE','ZS_DESCRI','ZS_ROTINA'})
aAdd(aRet,{"001","008","1","SF2","VENDAS",1,"Documento de Saida","SmIPDV534"})

Return aRet