#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"
#INCLUDE "ERROR.CH"

WSRESTFUL PurchaseQuotation DESCRIPTION "Atualiza cotação de compra" PATH "/first/api/v1/PurchaseQuotation" MODULE "002"

WSDATA model as string
WSDATA idUrlParam as string
WSDATA order AS STRING OPTIONAL
WSDATA max as STRING OPTIONAL
WSDATA page as STRING OPTIONAL
WSDATA updatedAfter as STRING OPTIONAL
WSDATA branches as STRING OPTIONAL

WSMETHOD GET DESCRIPTION "get" WSSYNTAX "/first/* || /first?";
		PRODUCES APPLICATION_JSON

WSMETHOD PUT DESCRIPTION "Atualiza cotação de compra" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON

WSMETHOD DELETE DESCRIPTION "Exclui cotação de compra" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON
		
END WSRESTFUL

WSMETHOD GET WSRECEIVE order, max, page, branches, updatedAfter WSSERVICE PurchaseQuotation
Local nLen       := Len(::aUrlParms)
If nLen > 0
	::idUrlParam := ::aUrlParms[1]
EndIf
Return SmFApiGet(self, "purchaseQuotation")

WSMETHOD PUT WSSERVICE PurchaseQuotation
Return SmActionREST(self, "purchaseQuotation", {|| SM2A140(4) }, .T. /* corpo é obrigatório */)
/* Modelo
PUT: http://localhost:8087/cnpj/first/api/v1/PurchaseQuotation/MDAwMDAxLDAwMDAwMg==
[
    {
	  "id": "MDAwMDAxLDAwMDAwMg==",
      "quotation": "000001",
      "issueDate": "20151109",
      "supplier": "000002",
      "supplierName": "MARCELINA DOS SANTOS BEZERRA",
      "contact": "MARCELINA",
      "quantity2Id": 0,
      "conditionId": "", // Obrigatorio
      "expirationDate": "20151121",
      "manufacturingOrder": "",
      "lastPrice": 0,
      "purchaseQuotationItems": [
      		{
		      "id": "MDAwMDAyLDAwMDAwMywwMDAx",
		      "quotationId": "MDAwMDAyLDAwMDAwMw==",
		      "quotationNumber": "000002",
		      "issueDate": "20151109",
		      "supplier": "000003",
		      "contact": "SONIA",
		      "item": "0001",
		      "productId": "00012",
		      "productDescription": "ESP P TOALHA INTERFOLHA  BCO EXT 20X21CM 1X1000",
		      "measureId": "FD",
		      "measure2Id": "",
		      "quantity": 10, // Obrigatorio
		      "unitPrice": 0,
		      "quantity2Id": 0,
		      "amount": 0,
		      "categoryId": "",
		      "conditionId": "",
		      "deliveryTime": 0,
		      "observations": "INCLUSÃO DE FORNECEDOR MANUAL",
		      "ipiRate": 0,
		      "inflowType": "",
		      "icmsRate": 0,
		      "valueFreight": 0,
		      "expirationDate": "20151121",
		      "orderItemId": "",
		      "purchaseRequestId": "MDAwMzk4LDAx",
		      "dateNeed": "20151109",
		      "TrackingId": "0001",
		      "ipiValue": 0,
		      "icmsValue": 0,
		      "icmsBase": 0,
		      "ipiBase": 0,
		      "discountRate": 0,
		      "icmsSolBase": 0,
		      "icmsSolValue": 0,
		      "manufacturingOrderId": "",
		      "lastPrice": 0
		    },
		    {
		      "id": "MDAwMDAyLDAwMDAwMywwMDAy",
		      "quotationId": "MDAwMDAyLDAwMDAwMw==",
		      "quotationNumber": "000002",
		      "issueDate": "20151109",
		      "supplier": "000003",
		      "contact": "SONIA",
		      "item": "0002",
		      "productId": "00015",
		      "productDescription": "ESP P TOALHA INTERFOLHA  VIR 20X21CM 1X1000",
		      "measureId": "FD",
		      "measure2Id": "",
		      "quantity": 10,
		      "unitPrice": 0,
		      "quantity2Id": 0,
		      "amount": 0,
		      "categoryId": "",
		      "conditionId": "",
		      "deliveryTime": 0,
		      "observations": "INCLUSÃO DE FORNECEDOR MANUAL",
		      "ipiRate": 0,
		      "inflowType": "",
		      "icmsRate": 0,
		      "valueFreight": 0,
		      "expirationDate": "20151121",
		      "orderItemId": "",
		      "purchaseRequestId": "MDAwNDAyLDAx",
		      "dateNeed": "20151109",
		      "TrackingId": "0002",
		      "ipiValue": 0,
		      "icmsValue": 0,
		      "icmsBase": 0,
		      "ipiBase": 0,
		      "discountRate": 0,
		      "icmsSolBase": 0,
		      "icmsSolValue": 0,
		      "manufacturingOrderId": "",
		      "lastPrice": 0
		    }
		],
		"totalValueProducts": 300,
      	"totalValueFreight": 1,
      	"totalDiscount": 2,
      	"totalSpending": 3,
      	"totalTaxes": 302,
      	"totalValueFreight+totalSpending": 4,
      	"totalInvoice": 302	
	}
]
*/
WSMETHOD DELETE WSSERVICE PurchaseQuotation
Return SmActionREST(self, "purchaseQuotation", {|| SM2A140(5) }, .F. /* corpo não é obrigatório */)