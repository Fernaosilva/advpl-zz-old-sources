#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"
#INCLUDE "FWMVCDEF.CH"

//Serviço chamando rotina que precisa de posicionamento
WSRESTFUL CancelInvoice DESCRIPTION "Cancela uma Nota Fiscal" PATH "/first/api/v1/CancelInvoice" MODULE "004"

WSDATA idUrlParam as string

WSMETHOD PUT DESCRIPTION "Cancela uma Nota Fiscal" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON

WSMETHOD POST DESCRIPTION "Cancela uma Nota Fiscal" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON

END WSRESTFUL

WSMETHOD PUT WSSERVICE CancelInvoice

Return SmActionREST(self, "invoice", {|| SM4M030("SF2",, 4) }, .f.)

WSMETHOD POST WSSERVICE CancelInvoice

Return SmActionREST(self, "invoice", {|| SM4M030("SF2",, 4) }, .f.)

WSRESTFUL CancelInflowInvoice DESCRIPTION "Cancela uma Nota Fiscal" PATH "/first/api/v1/CancelInflowInvoice" MODULE "004"

WSDATA idUrlParam as string

WSMETHOD PUT DESCRIPTION "Cancela uma Nota Fiscal" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON

END WSRESTFUL

WSMETHOD PUT WSSERVICE CancelInflowInvoice

Return SmActionREST(self, "inflowInvoice", {|| _cancelEnt() }, .f.)

Static function _cancelEnt()
Local oModel := FWLoadModel("SM2M040MVC")

Private cPerg := 'M2M040'
Private aPerg := M040PERG(cPerg)
Private aRelImp := MaFisRelImp('MT100', {'SF1', 'SD1', 'SWN'})
Private cCliente := ''
Private cNumOS := ''
Private lPedSelec := .F.
Private aIteOS := {}
Private aHeadSDE := CriaAhead('SDE','DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5')
Private aColsSDE := {}
Private MVCRNEG := ''
Private cLocPad := SPACE(TamSX3('F1_LANPAD')[1])
Private cMoedaCor := '1'
Private aCabPed := {}
Private bGDRefresh := {|| (oView:Refresh()) }
Private bDoRefresh := {|| }
Private bListRefresh := {|| }
Private bRefresh := {|| (M2M040RFSH()),Eval(bDoRefresh)}
Private aColsSWN := {}
Private aHeadSWN := CriaAhead('SWN', 'WN_DOC/WN_ITEM/WN_SERIE/WN_PESSOA/WN_TIPODOC')
Private lGerOs := .F.
Private aRecSE1 := {}
Private aCpoSF1 := {}
Private aCpoSD1 := {}
Private lCancela := .F.
Private lUseRest := .T.

oModel:SetOperation(MODEL_OPERATION_UPDATE)

If !oModel:Activate()
	SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel)
EndIf

If !oModel:SetValue("SF1MASTER", "F1_STATUS", "2")
	SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel)
Endif

If !oModel:VldData() .Or. !oModel:CommitData()
	SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel)
EndIf

SmRestResponse('{"message": "Cancelamento efetuado com sucesso!"}')

Return .T.