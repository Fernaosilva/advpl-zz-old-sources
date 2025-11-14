#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

WSRESTFUL transmitCCe DESCRIPTION "Transmite uma carta de correção de uma NFS ao SEFAZ" PATH "/first/api/v1/transmitCCe" MODULE "004" 

WSDATA idUrlParam as string

WSMETHOD PUT DESCRIPTION "Transmite uma carta de correção de uma NFS ao SEFAZ" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON

WSMETHOD POST DESCRIPTION "Transmite uma carta de correção de uma NFS ao SEFAZ" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON

END WSRESTFUL

/*JSON ESPERADO:
	{
		"text": "conteúdo da carta"
	}
*/
WSMETHOD PUT WSSERVICE transmitCCe
Return SmActionREST(self, "invoice", {|| SM4A030("SF2",SF2->(Recno()), 13) }, .T. /* o corpo é obrigatório */)

/*JSON ESPERADO:
	{
		"text": "conteúdo da carta"
	}
*/
WSMETHOD POST WSSERVICE transmitCCe
Return SmActionREST(self, "invoice", {|| SM4A030("SF2",SF2->(Recno()), 13) }, .T. /* o corpo é obrigatório */)