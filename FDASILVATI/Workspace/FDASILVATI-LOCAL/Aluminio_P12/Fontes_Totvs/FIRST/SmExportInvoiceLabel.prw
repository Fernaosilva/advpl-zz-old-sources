#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//Serviço chamando rotina que não precisa de posicionamento
WSRESTFUL ExportInvoiceLabel DESCRIPTION "Exportação de arq. de Etiqueta para imprimir Argox" PATH "/first/api/v1/exportInvoiceLabel" MODULE "004"

WSDATA idUrlParam as string

WSMETHOD POST DESCRIPTION "Exportação de arq. de Etiqueta para imprimir Argox" PATH "";
		PRODUCES APPLICATION_JSON

END WSRESTFUL

WSMETHOD POST WSSERVICE ExportInvoiceLabel

Return SmActionREST(self, "invoice", {|| SmExpEtNF() }, .T.)