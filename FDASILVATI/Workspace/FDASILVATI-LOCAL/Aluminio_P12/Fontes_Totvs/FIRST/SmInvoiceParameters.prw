#Include 'Protheus.ch'
#Include 'RESTFUL.ch'

WSRESTFUL InvoiceParameters DESCRIPTION "Servico Rest de Parametros de Pedido de Venda" PATH "/first/api/v1/InvoiceParameters" MODULE "004" 
	WSDATA idUrlParam as string

	WSMETHOD GET DESCRIPTION "Metodo Consulta dos Parametros de Pedidos de Venda" PATH "" ;
				PRODUCES APPLICATION_JSON

	WSMETHOD POST DESCRIPTION "Metodo de Atualizacao dos Parametros de Pedidos de Venda" PATH "" ;
				PRODUCES APPLICATION_JSON

END WSRESTFUL

//------------------------------------------------

WSMETHOD GET WSREST InvoiceParameters

Return SmActionREST(self, "order", {|| SM4M030("SC5", 0, 11) }, .F. /*Nao precisa do conteudo*/)

/* Modelo
GET: http://localhost:8087/cnpj/first/api/v1/OrderParameters
*/
//------------------------------------------------

WSMETHOD POST PATHPARAM idUrlParam WSREST InvoiceParameters

Return SmActionREST(self, "order", {|| M4M030Rest() }, .T. /*Precisa do conteudo/corpo*/)

/* Modelo
POST: http://localhost:8087/cnpj/first/api/v1/OrderParameters
{
   "GroupInvoicesItems" : "1",
   "Filter"             : "3",
   "StandartEntryid"    : "",
   "TESid"              : "",
   "Categoryid"         : "0101",
   "PaymentConditionid" : "001"
}
*/
//--------------------------------------------------------------------------------------------------------------------------