#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"
#INCLUDE "ERROR.CH"

WSRESTFUL AnalyzePurchaseQuotation DESCRIPTION "Analizar cotação de compra" PATH "/first/api/v1/analyzePurchaseQuotation" MODULE "002" 
WSDATA idUrlParam as string
WSDATA order AS STRING OPTIONAL
WSDATA max as STRING OPTIONAL
WSDATA page as STRING OPTIONAL
WSDATA updatedAfter as STRING OPTIONAL
WSDATA branches as STRING OPTIONAL
WSDATA model as string

WSMETHOD GET DESCRIPTION "Obtem as cotações de compra pendentes de análise" WSSYNTAX "/first/* || /first?";
		PRODUCES APPLICATION_JSON

WSMETHOD PUT DESCRIPTION "Confirma Analise da cotação de compra" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON

END WSRESTFUL


WSMETHOD GET WSRECEIVE order, max, page, branches, updatedAfter WSSERVICE AnalyzePurchaseQuotation
Local nLen       := Len(::aUrlParms)
If nLen > 0
	::idUrlParam := ::aUrlParms[1]
EndIf
Return SmFApiGet(self, "analyzePurchaseQuotation")

WSMETHOD PUT WSSERVICE AnalyzePurchaseQuotation
Return SmActionREST(self, "analyzePurchaseQuotation", {|| SM2A150(,,4,.F.) }, .T. /* corpo é obrigatório */)
/* Modelo
PUT: http://localhost:8087/cnpj/first/api/v1/AnalyzePurchaseQuotation/MDAwMDA3LDA0NTcw
[
    {
      "id": "MDAwMDAxLDA0NTUx",
      "quotationNumber": "000001",
      "productId": "04551",
      "productDescription": "BOBINA JUMBO BCA 1 30/32 60 1X1",
      "measureId": "KG",
      "measure2Id": "",
      "quantity": 50,
      "quantity2Id": 0,
      "balanceStock": 18.614,
      "analyzePurchaseQuotationItems": [
      		{
		      "id": "MDAwMDA3LDA0NTcw",
		      "quotationId": "MDAwMDA3LDA0NTcw",
		      "winner": true,
		      "quotationNumber": "000007",
		      "supplierId": "000003",
		      "supplierName": "SONIA VIRGINIA SALES FEITOSA",
		      "proposal": "01",
		      "cost": 26.4,
		      "dateNeed": "20151109",
		      "deliveryTime": "20151117",
		      "observations": "INCLUSAO DE FORNECEDOR MANUAL",
		      "item": "0001",
		      "unitPrice": 3,
		      "icmsValue": 3.6,
		      "ipiValue": 0,
		      "valueFreight": 0,
		      "conditionId": "003",
		      "conditionDescription": "30 DIAS BOLETO",
		      "ipiRate": 0,
		      "inflowType": "001",
		      "icmsRate": 12
		    },
		    {
		      "id": "MDAwMDA3LDA0NTcw",
		      "quotationId": "MDAwMDA3LDA0NTcw",
		      "winner": false,
		      "quotationNumber": "000007",
		      "supplierId": "000202",
		      "supplierName": "INDUSTRIA BRASILEIRA DA EMBALAGEM",
		      "proposal": "01",
		      "cost": 440,
		      "dateNeed": "20151109",
		      "deliveryTime": "20151117",
		      "observations": "",
		      "item": "0001",
		      "unitPrice": 50,
		      "icmsValue": 60,
		      "ipiValue": 0,
		      "valueFreight": 0,
		      "conditionId": "001",
		      "conditionDescription": "A VISTA BOL/CART",
		      "ipiRate": 0,
		      "inflowType": "001",
		      "icmsRate": 12
		    }
		]
	}
]
*/