#Include 'Protheus.ch'
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"
#INCLUDE "FWMVCDEF.CH"

WSRESTFUL TaxParameters DESCRIPTION "API de Parâmetros Tributários" PATH "first/api/v1/taxParameters" MODULE "005"
WSDATA idUrlParam as string

WSMETHOD GET DESCRIPTION "Consulta os Parâmetros Tributários" PATH "";
			PRODUCES APPLICATION_JSON
			
WSMETHOD POST DESCRIPTION "Altera os Parâmetros Tributários" PATH "";
			PRODUCES APPLICATION_JSON

END WSRESTFUL


WSMETHOD GET WSREST TaxParameters

Return SmActionREST(self, "", { "SmGetTaxParameters", {} }, .F. /*Não precisa do conteudo/corpo*/)

WSMETHOD POST WSREST TaxParameters

Return SmFApiMVC(self, "put", "TaxParameters")

Function SmSetTaxParameters()
Local aLayout    := SmJsonLayout("TAXPARAMETERS", "MVC")
Local oLayout    := aLayout[1]
Local aFormModel := .oLayout[#"formModel"]
Local oModel     := FWLoadModel("SMFISTRIB")
Local uRet

oModel:SetOperation(MODEL_OPERATION_VIEW)
oModel:Activate()

uRet := SmMVC2Json(oModel, aFormModel, "MVMASTER", "")
oModel:Deactivate()
uRet := SmAS2Json(uRet)

SmRESTResponse(uRet)

SmMVCJson(cModel, cContent, cOper, aContent)

Return SmFApiMVC(self, cOper, cModel, aContent, nTypeError)

Function SmGetTaxParameters()
Local aLayout    := SmJsonLayout("TAXPARAMETERS", "MVC")
Local oLayout    := aLayout[1]
Local aFormModel := .oLayout[#"formModel"]
Local oModel     := FWLoadModel("SMFISTRIB")
Local uRet
Private cJustFields  := ""
Private cExclFields  := ""

oModel:SetOperation(MODEL_OPERATION_VIEW)
oModel:Activate()

uRet := SmMVC2Json(oModel, aFormModel, "MVMASTER", "")
oModel:Deactivate()
uRet := SmAS2Json(uRet)

SmRESTResponse(uRet)

Return .T.