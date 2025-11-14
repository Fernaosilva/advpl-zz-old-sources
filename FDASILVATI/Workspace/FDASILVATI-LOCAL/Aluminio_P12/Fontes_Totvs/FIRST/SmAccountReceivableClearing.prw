#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//--------------------------------------------------------------------------------------------------------------------------

WSRESTFUL AccountReceivableClearing DESCRIPTION "Servico Rest de Compensacao de Titulos a Receber" PATH "/first/api/v1/AccountReceivableClearing" MODULE "001" 
	WSDATA idUrlParam as string

	WSMETHOD PUT DESCRIPTION "Metodo Criacao de Compensacao de Titulos a Receber" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON

	WSMETHOD POST DESCRIPTION "Metodo Criacao de Compensacao de Titulos a Receber" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON

	WSMETHOD DELETE DESCRIPTION "Metodo Exclusao de Compensacao de Titulos a Receber" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON

END WSRESTFUL

//------------------------------------------------

WSMETHOD POST PATHPARAM idUrlParam WSREST AccountReceivableClearing

Return SmActionREST(self, "AccountsReceivable", { "SM1M010", {,14} }, .T. /*Precisa do conteudo/corpo*/)

WSMETHOD PUT PATHPARAM idUrlParam WSREST AccountReceivableClearing

Return SmActionREST(self, "AccountsReceivable", { "SM1M010", {,14} }, .T. /*Precisa do conteudo/corpo*/)

/* Modelo
POST: http://localhost:8087/cnpj/first/api/v1/AccountReceivableClearing
{
    "accountreceivableids": [
        {
            "accountreceivableid" : "MDAwMDA5NjEwLCwyLDAwMDAwMywxLDAxMDE=",
            "value"               : 650
        },
        {
            "accountreceivableid" : "MDAwMDA5NjExLCwyLDAwMDM2MCwxLDAxMDE=",
            "value"               : 350
        }
    ]
}
*/
//------------------------------------------------

WSMETHOD DELETE PATHPARAM idUrlParam WSREST AccountReceivableClearing

Return SmActionREST(self, "AccountsReceivable", { "SM1M010", {,15} }, .F. /*Nao precisa do conteudo/corpo*/)

/* Modelo
DELETE: http://localhost:8087/cnpj/first/api/v1/AccountReceivableCompensation/000012
*/
//--------------------------------------------------------------------------------------------------------------------------

