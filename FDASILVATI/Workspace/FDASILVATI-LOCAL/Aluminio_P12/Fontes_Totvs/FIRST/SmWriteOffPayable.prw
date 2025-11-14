//-------------------------------------------------------------------
/*/{Protheus.doc} WriteOffPayable.prw - Criação de serviço Rest para Ações Relacionadas 
/*                                                     a Contas a pagar
@author Claudio Donizete
@since 30/11/2015
/*/
//-------------------------------------------------------------------

#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//----------------------------------------------------------------------------------------------------
//BAIXA DO CONTAS A PAGAR
	
//Serviço chamando rotina que precisa de posicionamento
WSRESTFUL AccountsPayableWriteOff DESCRIPTION "Baixa de título a pagar" PATH "/first/api/v1/AccountsPayableWriteOff" MODULE "001"

WSDATA idUrlParam as string
WSDATA order AS STRING OPTIONAL
WSDATA max as STRING OPTIONAL
WSDATA page as STRING OPTIONAL
WSDATA updatedAfter as STRING OPTIONAL
WSDATA updatedBefore as STRING OPTIONAL
WSDATA branches as STRING OPTIONAL
WSDATA model as string

WSMETHOD GET DESCRIPTION "Consulta de baixas de título a pagar" ;
		PRODUCES APPLICATION_JSON

WSMETHOD POST DESCRIPTION "Executa a baixa do título a pagar" PATH "" ;
		PRODUCES APPLICATION_JSON

WSMETHOD DELETE DESCRIPTION "Executa a deleção de uma baixa de título a pagar" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON

END WSRESTFUL

WSMETHOD GET WSRECEIVE order, max, page, branches, updatedAfter WSSERVICE AccountsPayableWriteOff

Return SmFApiGet(self, "AccountsPayableWriteOff")
//------------------------------------------------------------------------------------------------

WSMETHOD POST WSSERVICE AccountsPayableWriteOff
Local lRet     := .T.
Local aContent := self:GetContent()
Local oErr
Local nI := 0
Local oItem
Local cPaymentDate
Local nLenaItems
Local cBankId
Local cNote
Local cCheckNumber
Local cCategory
Local aKeys
Local cAux1 := ""
Local cAux2 := ""
Local aHelp

aContent := SmGetJsonObj(aContent)

If Empty(aContent)
	SmRestError(self, @lRet, oErr)
ElseIf VALTYPE(aContent[#"items"]) == 'A' .AND. LEN(aContent[#"items"]) > 0//Baixa Múltipla
	nLenaItems := Len(aContent[#"items"])
	cPaymentDate := NVL(aContent[#"paymentDate"],aContent[#"payDay"])
	cBankId := aContent[#"bankId"]
	cNote := aContent[#"note"]
	cCheckNumber := aContent[#"checkNumber"]
	cCategory := aContent[#"category"]
	SmRestObject(self)

	For nI := 1 to nLenaItems
		oItem := aContent[#"items"][nI]
		If Empty(oItem[#"paymentDate"]) .And. Empty(oItem[#"payday"])
			oItem[#"paymentDate"] := cPaymentDate
		EndIf
		If Empty(oItem[#"bankId"])
			oItem[#"bankId"] := cBankId
		EndIf
		If Empty(oItem[#"note"])
			oItem[#"note"] := cNote
		EndIf
		If Empty(oItem[#"checkNumber"])
			oItem[#"checkNumber"] := cCheckNumber
		EndIf
		If Empty(oItem[#"category"])
			oItem[#"category"] := cCategory
		EndIf
		oItem[#"singleWriteOff"] := "false"
		If nI == 1
			SmRestResponse('{"details":[')
		EndIf
		::idUrlParam := oItem[#"accountPayableId"]		
		TRY
			If !Empty(::idUrlParam)
				Private ENTITY_ID := ::idUrlParam
				oLayout := SmJsonLayout("AccountPayable", "GET")
				oLayout := oLayout[1]
				SmSkLayout(oLayout, @aKeys, "put", "SE2", 1)
				FWFreeObj(aKeys)
			EndIf
			SmRestContent(oItem)
			SmRestResponse(IIF(nI > 1, ',', '') + '{"accountPayableId":' + SmTrimJson(oItem[#"accountPayableId"]) + ',')
			If SM1M020(,5)
				SmRestResponse(',"status":200}')
			Else
				aHelp := FWGetUltHlp()
				If Empty(aHelp) .or. Len(aHelp) < 3
					SmRestResponse('"result":"Erro Desconhecido","status":400}')
				Else
					aEval(aHelp[2],{|x|cAux1+= " " + Alltrim(x)})
					aEval(aHelp[3],{|x|cAux2+= x + CRLF})
					SmRestResponse('"result":' + SmTrimJson(cAux1 + ". " + cAux2) + ',"status":400}')
				EndIf
				FWFreeObj(aHelp)
			EndIf
		CATCH TO oErr
			ConOut(oErr:ErrorStack)
			If nI > 1
				SmRestResponse(',')
			EndIf
			SmRestResponse('{"result":"Erro interno do servidor","status":500}')
		ENDTRY
		If nI == nLenaItems
			SmRestResponse(']}')
		EndIF
	Next
Else
	::idUrlParam := aContent[#"accountPayableId"]
	lRet := SmActionREST(self, "AccountsPayable", {|| SM1M020(,5) }, .T., aContent)
EndIf

Return lRet
//------------------------------------------------------------------------------------------------

WSMETHOD DELETE WSSERVICE AccountsPayableWriteOff
Return SmActionREST(self, "AccountsPayableWriteOff", { "SM1M020", {,7} }, .F.)
//*******************************************************************************************************************


//Serviço chamando rotina que precisa de posicionamento
WSRESTFUL AccountsPayableRelease DESCRIPTION "Liberação de título a pagar" PATH "/first/api/v1/AccountsPayableRelease" MODULE "001"

WSDATA idUrlParam as string

WSMETHOD PUT DESCRIPTION "Executa a liberação para baixa do título a pagar" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON

END WSRESTFUL

WSMETHOD PUT WSSERVICE AccountsPayableRelease
Return SmActionREST(self, "AccountsPayable", { "SM1M020", {,14} }, .F. /* Não Exige corpo no json*/)

//----------------------------------------------------------------------------------------------------
//CANCELAMENTO DAS BAIXAS DO TÍTULO

//Serviço chamando rotina que precisa de posicionamento
WSRESTFUL CancelOffPayable DESCRIPTION "Cancelamento da Baixa de Título" PATH "/first/api/v1/CancelOffPayable" MODULE "001"

WSDATA idUrlParam as string

WSMETHOD POST DESCRIPTION "Executa Cancelamento da baixa do título a pagar" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON
				
END WSRESTFUL

WSMETHOD POST PATHPARAM idUrlParam WSREST CancelOffPayable
Return SmActionREST(self, "AccountsPayableWriteOff", { "SM1M020", {,7} }, .F.)



//--------------------------------------------------------------------------------------------

//RENEGOCIAÇÃO DE DO TÍTULOS

//Serviço chamando rotina que NÃO precisa de posicionamento
WSRESTFUL RenegotiationOfBillsPayable DESCRIPTION "Renegociação de Título a pagar" PATH "/first/api/v1/RenegotiationOfBillsPayable" MODULE "001"

WSDATA idUrlParam as string

WSMETHOD POST DESCRIPTION "Executa Renegociação de Títulosa a pagar" PATH "";
		PRODUCES APPLICATION_JSON
				
END WSRESTFUL

WSMETHOD POST PATHPARAM idUrlParam WSREST RenegotiationOfBillsPayable
Return SmActionREST(self, "AccountsPayable", { "SM1M020", {,13} }, .T.) //EXIGE CORPO DA API
/*
{ 
    "accountPayableIds" : ["QVQwMDAxLDI5LDUs","UEFHMDA3LCw0LA=="],
                               "paymentDate": "AAAAMMDD", 
                               "category": "010202", 
                               "discount": 0,                                                                                             
                               "higher": 0, 
                               "rebate": 0,
                               "description": "TESTE 70000161 70000162", 
                               "paymentCondition": "001", 
                               "billsGenerated": [{"installment": "99",
                               					   "dueDate": "AAAMMDD",
                               					   "value": 99999.99,
                               					   "description": "XXXXXXXXX",
                               					   "checkNumber": 9999999,
                               					   "bankId": "MzQxLDEwMjQsMDcwMTY=",
                               					   "note": "XXXXXXXX"}]
}

OBS: O CAMPO billsGenerated não é obrigatório, porém quando enviado, deve ter a mesma quantidade de linhas da condição de pagamento
     gerada pela API PaymentconditionCalc 
*/

//--------------------------------------------------------------------------------------------

//Serviço chamando rotina que precisa de posicionamento
WSRESTFUL AccountsPayableCheck DESCRIPTION "Cheque contas a pagar" PATH "/first/api/v1/AccountsPayableCheck" MODULE "001" 
WSDATA idUrlParam as string
WSDATA order AS STRING OPTIONAL
WSDATA max as STRING OPTIONAL
WSDATA page as STRING OPTIONAL
WSDATA updatedAfter as STRING OPTIONAL
WSDATA branches as STRING OPTIONAL
WSDATA model as string

WSMETHOD GET DESCRIPTION "Metodo Consulta de cheques a pagar" WSSYNTAX "/first/api/v1/AccountsPayableCheck/{id} || /first/api/v1/AccountsPayableCheck?";
		PRODUCES APPLICATION_JSON
		
WSMETHOD POST DESCRIPTION "Gerar cheque contas a pagar" PATH "";
		PRODUCES APPLICATION_JSON

WSMETHOD PUT DESCRIPTION "Compensar ou liberar cheque contas a pagar" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON

WSMETHOD DELETE DESCRIPTION "Excluir cheque contas a pagar" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON
		
END WSRESTFUL

WSMETHOD GET WSRECEIVE order, max, page, branches, updatedAfter WSSERVICE AccountsPayableCheck
Local nLen       := Len(::aUrlParms)
If nLen > 0
	::idUrlParam := ::aUrlParms[1]
EndIf
Return SmFApiGet(self, "AccountsPayableCheck")
//--------------------------------------------------------------------------------------------
WSMETHOD POST WSSERVICE AccountsPayableCheck
Return SmActionREST(self, "AccountsPayableCheck", { "SM1M020", {,10,3} }, .T. /* Exige corpo */)
/*

{
"agglutinationMethod": 1, 2 ou 3,
"AccountsPayableIds": [ { "AccountsPayableId": "", se aglutinationMethod = 3, "checkData": { "documentNumber": "", "bankid": "", "checkNumber": "", "date": "AAAAMMDD", "value": , "personId": "", "cityName": "", "payableTo": "", "history": "" } },
                        { "AccountsPayableId": "", se aglutinationMethod = 3, "checkData": { "documentNumber": "", "bankid": "", "checkNumber": "", "date": "AAAAMMDD", "value": , "personId": "", "cityName": "", "payableTo": "", "history": "" } }],

Se aglutinationMethod = 1 (um cheque para todos os titulos)
"checkData": { "documentNumber": "", "bankid": "", "checkNumber": "", "date": "AAAAMMDD", "value": , "personId": "", "cityName": "", "payableTo": "", "history": "" }, 

Se agglutinationMethod = 2
"supplierIds": [ { "supplierId", "checkData": [{ "documentNumber": "", "bankid": "", "checkNumber": "", "date": "AAAAMMDD", "value": , "personId": "", "cityName": "", "payableTo": "", "history": "" } ] } ],

"Billoff": "1=baixar, "2=não baixar", "3=cheque em trânsito"

}

*/
WSMETHOD PUT WSSERVICE AccountsPayableCheck
Return SmActionREST(self, "AccountsPayableCheck", {|| CompLibCheck() }, .T. /* Exige corpo */)
/*
{
   "clearCheck": 1 para compensar o cheque ou
   "releaseCheck: 1 para liberar o cheque
}
*/

WSMETHOD DELETE WSSERVICE AccountsPayableCheck
Return SmActionREST(self, "AccountsPayableCheck", { "SM1M020", {,10,6} }, .F. /* Exige corpo */)

// Rotina para liberar ou compensar um cheque a pagar
Static Function CompLibCheck
Local lRet := .F.
Local lLib	:= .F.
Local lComp := .F.
Local oDados     := If(Type("__xDados") <> "U", __xDados, SmRestContent())

// Valida os parâmetros enviados no corpo do json
If !(ValType(oDados[#"clearCheck"]) $ "CN") 
	If !(ValType(oDados[#"releaseCheck"]) $ "CN")
		SMTHROW TYPE "INVALIDREQUEST" ERROR "Verifique os parâmetros enviados (releaseCheck ou clearCheck deve ser enviado)"	
	Else
		lLib := Val(cValToChar(oDados[#"releaseCheck"])) == 1
	Endif	
Else
	lComp := Val(cValToChar(oDados[#"clearCheck"])) == 1
Endif	 

If lComp
	lRet := SM1M020(,10,4)
ElseIf lLib
	lRet := SM1M020(,10,5)
Endif

Return lRet

/*****************************
******************************
*----------------------------*
* AJUSTE Accounts -> Account *
*----------------------------*
******************************
******************************/

WSRESTFUL AccountPayableWriteOff DESCRIPTION "Baixa de título a pagar" PATH "/first/api/v1/AccountPayableWriteOff" MODULE "001"

WSDATA idUrlParam as string
WSDATA order AS STRING OPTIONAL
WSDATA max as STRING OPTIONAL
WSDATA page as STRING OPTIONAL
WSDATA updatedAfter as STRING OPTIONAL
WSDATA updatedBefore as STRING OPTIONAL
WSDATA branches as STRING OPTIONAL
WSDATA model as string

WSMETHOD GET DESCRIPTION "Consulta de baixas de título a pagar" ;
		PRODUCES APPLICATION_JSON

WSMETHOD POST DESCRIPTION "Executa a baixa do título a pagar" PATH "" ;
		PRODUCES APPLICATION_JSON

WSMETHOD DELETE DESCRIPTION "Executa a deleção de uma baixa de título a pagar" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON

END WSRESTFUL

WSMETHOD GET WSRECEIVE order, max, page, branches, updatedAfter WSSERVICE AccountPayableWriteOff

Return SmFApiGet(self, "AccountPayableWriteOff")

//------------------------------------------------------------------------------------------------

WSMETHOD POST WSSERVICE AccountPayableWriteOff
Local lRet     := .T.
Local aContent := self:GetContent()
Local oErr
Local nI := 0
Local oItem
Local cPaymentDate
Local nLenaItems
Local cBankId
Local cNote
Local cCheckNumber
Local cCategory
Local aKeys
Local cAux1 := ""
Local cAux2 := ""
Local aHelp

aContent := SmGetJsonObj(aContent)

If Empty(aContent)
	SmRestError(self, @lRet, oErr)
ElseIf VALTYPE(aContent[#"items"]) == 'A' .AND. LEN(aContent[#"items"]) > 0//Baixa Múltipla
	nLenaItems := Len(aContent[#"items"])
	cPaymentDate := NVL(aContent[#"paymentDate"],aContent[#"payDay"])
	cBankId := aContent[#"bankId"]
	cNote := aContent[#"note"]
	cCheckNumber := aContent[#"checkNumber"]
	cCategory := aContent[#"category"]
	SmRestObject(self)

	For nI := 1 to nLenaItems
		oItem := aContent[#"items"][nI]
		If Empty(oItem[#"paymentDate"]) .And. Empty(oItem[#"payday"])
			oItem[#"paymentDate"] := cPaymentDate
		EndIf
		If Empty(oItem[#"bankId"])
			oItem[#"bankId"] := cBankId
		EndIf
		If Empty(oItem[#"note"])
			oItem[#"note"] := cNote
		EndIf
		If Empty(oItem[#"checkNumber"])
			oItem[#"checkNumber"] := cCheckNumber
		EndIf
		If Empty(oItem[#"category"])
			oItem[#"category"] := cCategory
		EndIf
		oItem[#"singleWriteOff"] := "false"
		If nI == 1
			SmRestResponse('{"details":[')
		EndIf
		::idUrlParam := oItem[#"accountPayableId"]		
		TRY
			If !Empty(::idUrlParam)
				Private ENTITY_ID := ::idUrlParam
				oLayout := SmJsonLayout("AccountPayable", "GET")
				oLayout := oLayout[1]
				SmSkLayout(oLayout, @aKeys, "put", "SE2", 1)
				FWFreeObj(aKeys)
			EndIf
			SmRestContent(oItem)
			SmRestResponse(IIF(nI > 1, ',', '') + '{"accountPayableId":' + SmTrimJson(oItem[#"accountPayableId"]) + ',')
			If SM1M020(,5)
				SmRestResponse(',"status":200}')
			Else
				aHelp := FWGetUltHlp()
				If Empty(aHelp) .or. Len(aHelp) < 3
					SmRestResponse('"result":"Erro Desconhecido","status":400}')
				Else
					aEval(aHelp[2],{|x|cAux1+= " " + Alltrim(x)})
					aEval(aHelp[3],{|x|cAux2+= x + CRLF})
					SmRestResponse('"result":' + SmTrimJson(cAux1 + ". " + cAux2) + ',"status":400}')
				EndIf
				FWFreeObj(aHelp)
			EndIf
		CATCH TO oErr
			ConOut(oErr:ErrorStack)
			If nI > 1
				SmRestResponse(',')
			EndIf
			SmRestResponse('{"result":"Erro interno do servidor","status":500}')
		ENDTRY
		If nI == nLenaItems
			SmRestResponse(']}')
		EndIF
	Next
Else
	::idUrlParam := aContent[#"accountPayableId"]
	lRet := SmActionREST(self, "AccountPayable", {|| SM1M020(,5) }, .T., aContent)
EndIf

Return lRet

//------------------------------------------------------------------------------------------------

WSMETHOD DELETE WSSERVICE AccountPayableWriteOff
Return SmActionREST(self, "AccountPayableWriteOff", { "SM1M020", {,7} }, .F.)

//------------------------------------------------------------------------------------------------

WSRESTFUL AccountPayableRelease DESCRIPTION "Liberação de título a pagar" PATH "/first/api/v1/AccountPayableRelease" MODULE "001"

WSDATA idUrlParam as string

WSMETHOD PUT DESCRIPTION "Executa a liberação para baixa do título a pagar" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON

END WSRESTFUL

WSMETHOD PUT WSSERVICE AccountPayableRelease
Return SmActionREST(self, "AccountPayable", { "SM1M020", {,14} }, .F. /* Não Exige corpo no json*/)

//------------------------------------------------------------------------------------------------

WSRESTFUL AccountPayableCheck DESCRIPTION "Cheque contas a pagar" PATH "/first/api/v1/AccountPayableCheck" MODULE "001" 
WSDATA idUrlParam as string
WSDATA order AS STRING OPTIONAL
WSDATA max as STRING OPTIONAL
WSDATA page as STRING OPTIONAL
WSDATA updatedAfter as STRING OPTIONAL
WSDATA branches as STRING OPTIONAL
WSDATA model as string

WSMETHOD GET DESCRIPTION "Metodo Consulta de cheques a pagar" WSSYNTAX "/first/api/v1/AccountPayableCheck/{id} || /first/api/v1/AccountPayableCheck?";
		PRODUCES APPLICATION_JSON
		
WSMETHOD POST DESCRIPTION "Gerar cheque contas a pagar" PATH "";
		PRODUCES APPLICATION_JSON

WSMETHOD PUT DESCRIPTION "Compensar ou liberar cheque contas a pagar" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON

WSMETHOD DELETE DESCRIPTION "Excluir cheque contas a pagar" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON
		
END WSRESTFUL

WSMETHOD GET WSRECEIVE order, max, page, branches, updatedAfter WSSERVICE AccountPayableCheck
Local nLen       := Len(::aUrlParms)
If nLen > 0
	::idUrlParam := ::aUrlParms[1]
EndIf
Return SmFApiGet(self, "AccountPayableCheck")

//------------------------------------------------------------------------------------------------

WSMETHOD POST WSSERVICE AccountPayableCheck
Return SmActionREST(self, "AccountPayableCheck", { "SM1M020", {,10,3} }, .T. /* Exige corpo */)

//--------------------------------------------------------------------------------------------

WSMETHOD PUT WSSERVICE AccountPayableCheck
Return SmActionREST(self, "AccountPayableCheck", {|| CompLibCheck() }, .T. /* Exige corpo */)

//--------------------------------------------------------------------------------------------

WSMETHOD DELETE WSSERVICE AccountPayableCheck
Return SmActionREST(self, "AccountPayableCheck", { "SM1M020", {,10,6} }, .F. /* Exige corpo */)

Function WriteOffPay()
//Listar no RPO
Return