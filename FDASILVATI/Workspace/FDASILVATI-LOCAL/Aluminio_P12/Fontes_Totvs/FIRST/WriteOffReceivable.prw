//-------------------------------------------------------------------
/*/{Protheus.doc} WriteOffReceivable.prw - Criação de serviço Rest para Ações Relacionadas 
/*                                                     a Contas a Receber
@author Alessandro Figueiredo
@since 30/09/2015
/*/
//-------------------------------------------------------------------

#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//----------------------------------------------------------------------------------------------------
//BAIXA DO CONTAS A RECEBER

//Serviço chamando rotina que precisa de posicionamento
WSRESTFUL AccountsReceivableWriteOff DESCRIPTION "Baixa de título a receber" PATH "/first/api/v1/AccountsReceivableWriteOff" MODULE "001"

WSDATA idUrlParam as string
WSDATA order AS STRING OPTIONAL
WSDATA max as STRING OPTIONAL
WSDATA page as STRING OPTIONAL
WSDATA updatedAfter as STRING OPTIONAL
WSDATA updatedBefore as STRING OPTIONAL
WSDATA branches as STRING OPTIONAL
WSDATA model as string

WSMETHOD GET DESCRIPTION "Consulta de baixas de título a receber" ;
		PRODUCES APPLICATION_JSON

WSMETHOD POST DESCRIPTION "Executa a baixa do título a receber" PATH "";
		PRODUCES APPLICATION_JSON

WSMETHOD DELETE DESCRIPTION "Executa a deleção da baixa do título a receber" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON

END WSRESTFUL


WSMETHOD GET WSRECEIVE order, max, page, branches, updatedAfter WSSERVICE AccountsReceivableWriteOff

Return SmFApiGet(self, "AccountsReceivableWriteOff")

//----------------------------------------------------------------------------------------------------

WSMETHOD POST WSSERVICE AccountsReceivableWriteOff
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
		::idUrlParam := oItem[#"accountReceivableId"]		
		TRY
			If !Empty(::idUrlParam)
				Private ENTITY_ID := ::idUrlParam
				oLayout := SmJsonLayout("AccountReceivable", "GET")
				oLayout := oLayout[1]
				SmSkLayout(oLayout, @aKeys, "put", "SE1", 1) //put Para poder fazer posicionamento
				FWFreeObj(aKeys)
			EndIf
			SmRestContent(oItem)
			SmRestResponse(IIF(nI > 1, ',', '') + '{"accountReceivableId":' + SmTrimJson(oItem[#"accountReceivableId"]) + ',')
			If SM1M010(,5)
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
Else //Baixa Posicionada
	::idUrlParam := aContent[#"accountReceivableId"]
	lRet := SmActionREST(self, "AccountsReceivable", { "SM1M010", {,5} }, .T., aContent)
EndIf

Return lRet

//----------------------------------------------------------------------------------------------------

WSMETHOD DELETE PATHPARAM idUrlParam WSREST AccountsReceivableWriteOff

Return SmActionREST(self, "AccountsReceivableWriteOff", { "SM1M010", {,7} }, .F.)
//*****************************************************************************************************


//----------------------------------------------------------------------------------------------------
//CANCELAMENTO DAS BAIXAS DO TÍTULO

//Serviço chamando rotina que precisa de posicionamento
WSRESTFUL CancelOffReceivable DESCRIPTION "Cancelamento da Baixa de Título" PATH "/first/api/v1/CancelOffReceivable" MODULE "001"

WSDATA idUrlParam as string

WSMETHOD POST DESCRIPTION "Executa Cancelamento da baixa do título a receber" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON
				
END WSRESTFUL



WSMETHOD POST PATHPARAM idUrlParam WSREST CancelOffReceivable
//WSMETHOD POST WSSERVICE CancelOffReceivable

Return SmActionREST(self, "AccountsReceivableWriteOff", { "SM1M010", {,7} }, .F.)
/*
{
  "idRecno": 9999
}
*/

//--------------------------------------------------------------------------------------------
//TRANSFERÊNCIA PARA COBRANÇA DESCONTADA

//Serviço chamando rotina que precisa de posicionamento
WSRESTFUL AccountReceivableTransfer DESCRIPTION "Transferência para Cobrança Descontada" PATH "/first/api/v1/AccountReceivableTransfer" MODULE "001"

WSDATA idUrlParam as string

WSMETHOD POST DESCRIPTION "Executa Transferência para Cobrança Descontada" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON
				
END WSRESTFUL



WSMETHOD POST PATHPARAM idUrlParam WSREST AccountReceivableTransfer
//WSMETHOD POST WSSERVICE CancelOffReceivable

Return SmActionREST(self, "AccountsReceivable", { "SM1M010", {,8} }, .T.)


//--------------------------------------------------------------------------------------------

//RENEGOCIAÇÃO DE DO TÍTULOS

//Serviço chamando rotina que NÃO precisa de posicionamento
WSRESTFUL RenegotiationOfBillsReceivable DESCRIPTION "Renegociação de Título" PATH "/first/api/v1/RenegotiationOfBillsReceivable" MODULE "001"

WSDATA idUrlParam as string

WSMETHOD POST DESCRIPTION "Executa Renegociação de Títulos" PATH "";
		PRODUCES APPLICATION_JSON
				
END WSRESTFUL



WSMETHOD POST PATHPARAM idUrlParam WSREST RenegotiationOfBillsReceivable


Return SmActionREST(self, "AccountsReceivable", { "SM1M010", {,13} }, .T.) //EXIGE CORPO DA API


//--------------------------------------------------------------------------------------------

// PARAMETROS


WSRESTFUL AccountReceivableParameters DESCRIPTION "Servico Rest de Parametros de Pedido de Venda" PATH "/first/api/v1/AccountReceivableParameters" MODULE "001"
	WSDATA idUrlParam as string

	WSMETHOD GET DESCRIPTION "Metodo Consulta dos Parametros de Pedidos de Venda" PATH "" ;
				PRODUCES APPLICATION_JSON

	WSMETHOD PUT DESCRIPTION "Metodo de Atualizacao dos Parametros de Pedidos de Venda" PATH "" ;
				PRODUCES APPLICATION_JSON

END WSRESTFUL


//PARAMETROS (GET)

WSMETHOD GET PATHPARAM idUrlParam WSREST AccountReceivableParameters

Return SmActionREST(self, "", { "SM1M010", {,20} }, .F. /*Nao precisa do conteudo)*/)

//Modelo
//GET: http://localhost:8087/cnpj/first/api/v1/OrderParameters



//PARAMETROS (UPDATE)

WSMETHOD PUT PATHPARAM idUrlParam WSREST AccountReceivableParameters

Return SmActionREST(self, "", { "M1M010Rest", {} }, .T. /*Precisa do conteudo/corpo*/)


//--------------------------------------------------------------------------------------------

//--------------------------------------------------------------------------------------------

// BAIXA DE TÍTULOS COM CHEQUES

//BAIXA DO CONTAS A RECEBER

//Serviço chamando rotina que precisa de posicionamento
WSRESTFUL WriteOffReceivableCheck DESCRIPTION "Baixa de título com cheque" PATH "/first/api/v1/WriteOffReceivableCheck" MODULE "001"

WSDATA idUrlParam as string

WSMETHOD POST DESCRIPTION "Baixa de título com cheque" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON

END WSRESTFUL

WSMETHOD POST WSSERVICE WriteOffReceivableCheck

Return SmActionREST(self, "AccountsReceivable", { "SM1M010", {,55} } )


/*****************************
******************************
*----------------------------*
* AJUSTE Accounts -> Account *
*----------------------------*
******************************
******************************/

WSRESTFUL AccountReceivableWriteOff DESCRIPTION "Baixa de título a receber" PATH "/first/api/v1/AccountReceivableWriteOff" MODULE "001"

WSDATA idUrlParam as string
WSDATA order AS STRING OPTIONAL
WSDATA max as STRING OPTIONAL
WSDATA page as STRING OPTIONAL
WSDATA updatedAfter as STRING OPTIONAL
WSDATA updatedBefore as STRING OPTIONAL
WSDATA branches as STRING OPTIONAL
WSDATA model as string

WSMETHOD GET DESCRIPTION "Consulta de baixas de título a receber" ;
		PRODUCES APPLICATION_JSON

WSMETHOD POST DESCRIPTION "Executa a baixa do título a receber" PATH "";
		PRODUCES APPLICATION_JSON

WSMETHOD DELETE DESCRIPTION "Executa a deleção da baixa do título a receber" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON

END WSRESTFUL


WSMETHOD GET WSRECEIVE order, max, page, branches, updatedAfter WSSERVICE AccountReceivableWriteOff

Return SmFApiGet(self, "AccountReceivableWriteOff")

//--------------------------------------------------------------------------------------------

WSMETHOD POST WSSERVICE AccountReceivableWriteOff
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
		::idUrlParam := oItem[#"accountReceivableId"]		
		TRY
			If !Empty(::idUrlParam)
				Private ENTITY_ID := ::idUrlParam
				oLayout := SmJsonLayout("AccountReceivable", "GET")
				oLayout := oLayout[1]
				SmSkLayout(oLayout, @aKeys, "put", "SE1", 1) //put Para poder fazer posicionamento
				FWFreeObj(aKeys)
			EndIf
			SmRestContent(oItem)
			SmRestResponse(IIF(nI > 1, ',', '') + '{"accountReceivableId":' + SmTrimJson(oItem[#"accountReceivableId"]) + ',')
			If SM1M010(,5)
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
Else //Baixa Posicionada
	::idUrlParam := aContent[#"accountReceivableId"]
	lRet := SmActionREST(self, "AccountReceivable", { "SM1M010", {,5} }, .T., aContent)
EndIf

Return lRet

//--------------------------------------------------------------------------------------------

WSMETHOD DELETE PATHPARAM idUrlParam WSREST AccountReceivableWriteOff

Return SmActionREST(self, "AccountReceivableWriteOff", { "SM1M010", {,7} }, .F.)

//--------------------------------------------------------------------------------------------

Function WriteOffRe()
//Listar no RPO
Return

//--------------------------------------------------------------------------------------------

