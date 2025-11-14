#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//--------------------------------------------------------------------------------------------------------------------------

WSRESTFUL GeneratePurchaseQuotation DESCRIPTION "Servico para gerar cotação de compra" PATH "/first/api/v1/generatePurchaseQuotation" MODULE "002" 
	WSDATA idUrlParam as string

	WSMETHOD POST DESCRIPTION "Metodo para gerar cotação de compra" PATH "" ;
				PRODUCES APPLICATION_JSON

END WSRESTFUL

//------------------------------------------------

WSMETHOD POST WSREST generatePurchaseQuotation

Return SmActionREST(self, "", {|| SM2A130() }, .T. /*Precisa do conteudo/corpo*/)

/* Modelo
POST: http://localhost:8087/cnpj/first/api/v1/generatePurchaseQuotation
{
	"iniIssueDate": "AAAAMMDD",
	"endIssueDate": "AAAAMMDD",
	"daysToExpiration": 99,
	"iniPurchaseRequestId": "",
	"endPurchaseRequestId": "ZZZZZZZZ",
    "purchaseRequestItemIds": [
        {
            "purchaseRequestItemId" : "MDAwMzk4LDAxLDAwMDEy",
            "SupplierId": [ 
            				{ "SupplierId": "" },
            				{ "SupplierId": "" } ]
        },
        {
            "purchaseRequestItemId" : "MDAwMzk5LDAxLDA0NTcw",
            "SupplierId": [ 
            				{ "SupplierId": "" },
            				{ "SupplierId": "" } ]
        } 
    ],
    "changeBindingProductxSupplier": 1=Sim, 2=Não    
}
*/