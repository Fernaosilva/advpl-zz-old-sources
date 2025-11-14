#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//Serviço chamando rotina que precisa de posicionamento
WSRESTFUL transmitInvoice DESCRIPTION "Transmite uma NFS ao SEFAZ" PATH "/first/api/v1/transmitInvoice" MODULE "004"

WSDATA idUrlParam as string

WSMETHOD POST DESCRIPTION "Transmite uma NFS ao SEFAZ" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON

WSMETHOD PUT DESCRIPTION "Transmite uma NFS ao SEFAZ" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON

END WSRESTFUL

WSMETHOD POST WSSERVICE transmitInvoice
Return SmActionREST(self, "invoice", {|| EnviaNF("SF2") }, .F. /* o corpo NÃO é obrigatório */)

WSMETHOD PUT WSSERVICE transmitInvoice
Return SmActionREST(self, "invoice", {|| EnviaNF("SF2") }, .F. /* o corpo NÃO é obrigatório */)

// Faz o tratamento para envio de uma NFe ou NFSe 
Static Function EnviaNF(cAlias)
Local lRet

If Alltrim((cAlias)->&(FPrefix(cAlias)+"_ESPECIE")) == "RPS" // NOTAS DE SERVIÇO
	lRet := Fisa022Rem()
Else
	lRet := SM4M030(cAlias,, 10)
Endif	

Return lRet

//Serviço chamando rotina que precisa de posicionamento
/*
{
	"series": "1",
	"documentNumber": "000000001"
}
*/
WSRESTFUL disableInvoiceNumber DESCRIPTION "Inutilização de numeração para NFe" PATH "/first/api/v1/disableInvoiceNumber" MODULE "004"
WSDATA idUrlParam as string
WSDATA order AS STRING OPTIONAL
WSDATA max as STRING OPTIONAL
WSDATA page as STRING OPTIONAL
WSDATA updatedAfter as STRING OPTIONAL
WSDATA branches as STRING OPTIONAL
WSDATA model as string

WSMETHOD GET DESCRIPTION "Inutilização de numeração para NFe" WSSYNTAX "/first/api/v1/disableInvoiceNumber/{id} || /first/api/v1/disableInvoiceNumber?";
		PRODUCES APPLICATION_JSON

WSMETHOD POST DESCRIPTION "Inutilização de numeração para NFe" PATH "";
		PRODUCES APPLICATION_JSON


END WSRESTFUL

WSMETHOD GET WSRECEIVE order, max, page, branches, updatedAfter WSSERVICE disableInvoiceNumber
Local nLen       := Len(::aUrlParms)
If nLen > 0
	::idUrlParam := ::aUrlParms[1]
EndIf
Return SmFApiGet(self, "disableInvoiceNumber")

WSMETHOD POST WSSERVICE disableInvoiceNumber
Return SmActionREST(self, "", {|| SpedInutil() }, .T. /* o corpo É obrigatório */)