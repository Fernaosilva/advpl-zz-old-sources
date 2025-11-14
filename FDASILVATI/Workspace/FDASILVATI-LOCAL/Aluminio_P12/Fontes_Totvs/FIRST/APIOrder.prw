#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

WSRESTFUL OrderDeletingResidue DESCRIPTION "Servico Rest de Eliminar Residuo de Pedido de Venda" PATH "/first/api/v1/OrderDeletingResidue" MODULE "004" 
	WSDATA idUrlParam as string


	WSMETHOD PUT DESCRIPTION "Metodo Eliminar Residuo" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON

	WSMETHOD POST DESCRIPTION "Metodo Eliminar Residuo" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON

END WSRESTFUL

//------------------------------------------------

WSMETHOD PUT PATHPARAM idUrlParam WSREST OrderDeletingResidue

Return SmActionREST(self, "order", {|| SM4M010("SC5", 0, 11) }, .F. /*Nao precisa do conteudo/corpo*/)

WSMETHOD POST PATHPARAM idUrlParam WSREST OrderDeletingResidue

Return SmActionREST(self, "order", { "SM4M010", {"SC5", 0, 11} }, .F. /*Nao precisa do conteudo/corpo*/)

/* Modelo
POST: http://localhost:8087/cnpj/first/api/v1/OrderDeletingResidue/024557
*/
//--------------------------------------------------------------------------------------------------------------------------

WSRESTFUL OrderRecalculate DESCRIPTION "Servico Rest de Recalculo de Pedido de Venda" PATH "/first/api/v1/OrderRecalculate" MODULE "004" 
	WSDATA idUrlParam as string

	WSMETHOD PUT DESCRIPTION "Metodo Recalcular" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON

	WSMETHOD POST DESCRIPTION "Metodo Recalcular" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON

END WSRESTFUL

//------------------------------------------------

WSMETHOD PUT PATHPARAM idUrlParam WSREST OrderRecalculate

Return SmActionREST(self, "order", { "SM4M010", {"SC5", 0, 12} }, .F. /*Nao precisa do conteudo/corpo*/)

WSMETHOD POST PATHPARAM idUrlParam WSREST OrderRecalculate

Return SmActionREST(self, "order", { "SM4M010", {"SC5", 0, 12} }, .F. /*Nao precisa do conteudo/corpo*/)

/* Modelo
POST: http://localhost:8087/cnpj/first/api/v1/OrderRecalculate/024560
*/
//--------------------------------------------------------------------------------------------------------------------------

WSRESTFUL OrderAuthorizeQuotation DESCRIPTION "Servico Rest de Liberacao de Orcamento" PATH "/first/api/v1/OrderAuthorizeQuotation" MODULE "004" 
	WSDATA idUrlParam as string

	WSMETHOD PUT DESCRIPTION "Metodo Liberar Orcamento" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON

	WSMETHOD POST DESCRIPTION "Metodo Liberar Orcamento" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON

END WSRESTFUL

//------------------------------------------------

WSMETHOD PUT PATHPARAM idUrlParam WSREST OrderAuthorizeQuotation

Return SmActionREST(self, "order", { "SM4M010", {"SC5", 0, 13} }, .F. /*Nao precisa do conteudo/corpo*/)

WSMETHOD POST PATHPARAM idUrlParam WSREST OrderAuthorizeQuotation

Return SmActionREST(self, "order", { "SM4M010", {"SC5", 0, 13} }, .F. /*Nao precisa do conteudo/corpo*/)

//------------------------------------------------

//WSMETHOD POST PATHPARAM idUrlParam WSREST OrderDeletingQuotation

//Return SmActionREST(self, "order", {|| SM4M010("SC5", 0, 14) }, .F.)
***/
/* Modelo
POST: http://localhost:8087/cnpj/first/api/v1/OrderDeletingQuotation/024558
*/
//--------------------------------------------------------------------------------------------------------------------------

WSRESTFUL OrderCancellingQuotation DESCRIPTION "Servico Rest de Cancelamento de Orcamento" PATH "/first/api/v1/OrderCancellingQuotation" MODULE "004" 
	WSDATA idUrlParam as string

	WSMETHOD PUT DESCRIPTION "Metodo Cancelamento de Orcamento" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON

	WSMETHOD POST DESCRIPTION "Metodo Cancelamento de Orcamento" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON

END WSRESTFUL

//------------------------------------------------

WSMETHOD PUT PATHPARAM idUrlParam WSREST OrderCancellingQuotation

Return SmActionREST(self, "order", { "SM4M010", {"SC5", 0, 15} }, .F. /*Nao precisa do conteudo/corpo*/)

WSMETHOD POST PATHPARAM idUrlParam WSREST OrderCancellingQuotation

Return SmActionREST(self, "order", { "SM4M010", {"SC5", 0, 15} }, .F. /*Nao precisa do conteudo/corpo*/)

/* Modelo
POST: http://localhost:8087/cnpj/first/api/v1/OrderCancellingQuotation/024558
*/
//--------------------------------------------------------------------------------------------------------------------------

WSRESTFUL OrderAuthorizeOrder DESCRIPTION "Servico Rest de Liberacao de Pedido de Venda" PATH "/first/api/v1/OrderAuthorizeOrder" MODULE "004" 
	WSDATA idUrlParam as string

	WSMETHOD PUT DESCRIPTION "Metodo Liberar Pedido de Venda" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON

	WSMETHOD POST DESCRIPTION "Metodo Liberar Pedido de Venda" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON

END WSRESTFUL

//------------------------------------------------

WSMETHOD PUT PATHPARAM idUrlParam WSREST OrderAuthorizeOrder

Return SmActionREST(self, "order", { "SM4M010", {"SC5", 0, 17} }, .F. /*Nao precisa do conteudo/corpo*/)


WSMETHOD POST PATHPARAM idUrlParam WSREST OrderAuthorizeOrder

Return SmActionREST(self, "order", { "SM4M010", {"SC5", 0, 17} }, .F. /*Nao precisa do conteudo/corpo*/)

//------------------------------------------------

//WSMETHOD POST PATHPARAM idUrlParam WSREST OrderQueryInvoices

//Return SmActionREST(self, "order", {|| SM4M010("SC5", 0, 16) }, .F.)
***/
/* Modelo
POST: http://localhost:8087/cnpj/first/api/v1/OrderQueryInvoices/024558
*/
//--------------------------------------------------------------------------------------------------------------------------

WSRESTFUL OrderAddServiceOrder DESCRIPTION "Servico Rest de Inclusao de Ordem de Servico" PATH "/first/api/v1/OrderAddServiceOrder" MODULE "004" 
	WSDATA idUrlParam as string

	WSMETHOD PUT DESCRIPTION "Metodo Inclusao de Ordem de Servico" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON

	WSMETHOD POST DESCRIPTION "Metodo Inclusao de Ordem de Servico" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON

END WSRESTFUL

//------------------------------------------------

WSMETHOD PUT PATHPARAM idUrlParam WSREST OrderAddServiceOrder

setFunName("SM4M010")

Return SmActionREST(self, "order", { "SM4M010", {"SC5", 0, 18} }, .F. /*Nao precisa do conteudo/corpo*/)

WSMETHOD POST PATHPARAM idUrlParam WSREST OrderAddServiceOrder

setFunName("SM4M010")

Return SmActionREST(self, "order", { "SM4M010", {"SC5", 0, 18} }, .F. /*Nao precisa do conteudo/corpo*/)

/* Modelo
POST: http://localhost:8087/cnpj/first/api/v1/OrderAddServiceOrder/024558
*/
//--------------------------------------------------------------------------------------------------------------------------

WSRESTFUL OrderDeleteServiceOrder DESCRIPTION "Servico Rest de Exclusao de Ordem de Servico" PATH "/first/api/v1/OrderDeleteServiceOrder" MODULE "004" 
	WSDATA idUrlParam as string

	WSMETHOD PUT DESCRIPTION "Metodo Exclusao de Ordem de Servico" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON

	WSMETHOD POST DESCRIPTION "Metodo Exclusao de Ordem de Servico" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON

END WSRESTFUL

//------------------------------------------------

WSMETHOD PUT PATHPARAM idUrlParam WSREST OrderDeleteServiceOrder

setFunName("SM4M010")

Return SmActionREST(self, "order", { "SM4M010", {"SC5", 0, 19} }, .F. /*Nao precisa do conteudo/corpo*/)


WSMETHOD POST PATHPARAM idUrlParam WSREST OrderDeleteServiceOrder

setFunName("SM4M010")

Return SmActionREST(self, "order", { "SM4M010", {"SC5", 0, 19} }, .F. /*Nao precisa do conteudo/corpo*/)

/* Modelo
POST: http://localhost:8087/cnpj/first/api/v1/OrderDeleteServiceOrder/024558
*/
//--------------------------------------------------------------------------------------------------------------------------

WSRESTFUL OrderParameters DESCRIPTION "Servico Rest de Parametros de Pedido de Venda" PATH "/first/api/v1/OrderParameters" MODULE "004" 
	WSDATA idUrlParam as string

	WSMETHOD GET DESCRIPTION "Metodo Consulta dos Parametros de Pedidos de Venda" PATH "" ;
				PRODUCES APPLICATION_JSON

	WSMETHOD POST DESCRIPTION "Metodo de Atualizacao dos Parametros de Pedidos de Venda" PATH "" ;
				PRODUCES APPLICATION_JSON

END WSRESTFUL

//------------------------------------------------

WSMETHOD GET PATHPARAM idUrlParam WSREST OrderParameters

Return SmActionREST(self, "order", { "SM4M010", {"SC5", 0, 20} }, .F. /*Nao precisa do conteudo*/)

/* Modelo
GET: http://localhost:8087/cnpj/first/api/v1/OrderParameters
*/
//------------------------------------------------

WSMETHOD POST PATHPARAM idUrlParam WSREST OrderParameters

Return SmActionREST(self, "order", { "M4M010Rest", {} }, .T. /*Precisa do conteudo/corpo*/)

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

