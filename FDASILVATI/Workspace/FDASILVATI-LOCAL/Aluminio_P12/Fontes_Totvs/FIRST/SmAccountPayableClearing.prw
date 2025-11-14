#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//--------------------------------------------------------------------------------------------------------------------------

WSRESTFUL AccountPayableClearing DESCRIPTION "Servico Rest de Compensacao de Titulos a Pagar" PATH "/first/api/v1/AccountPayableClearing" MODULE "001" 
	WSDATA idUrlParam as string

	WSMETHOD PUT DESCRIPTION "Metodo Criacao de Compensacao de Titulos a Pagar" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON

	WSMETHOD POST DESCRIPTION "Metodo Criacao de Compensacao de Titulos a Pagar" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON

	WSMETHOD DELETE DESCRIPTION "Metodo Exclusao de Compensacao de Titulos a Pagar" PATH "{idUrlParam}" ;
				PRODUCES APPLICATION_JSON

END WSRESTFUL

//------------------------------------------------

WSMETHOD PUT PATHPARAM idUrlParam WSREST AccountPayableClearing

Return SmActionREST(self, "AccountsPayable", { "SM1M020", {,15} }, .T. /*Precisa do conteudo/corpo*/)

WSMETHOD POST PATHPARAM idUrlParam WSREST AccountPayableClearing

Return SmActionREST(self, "AccountsPayable", { "SM1M020", {,15} }, .T. /*Precisa do conteudo/corpo*/)

/* Modelo
POST: http://localhost:8087/cnpj/first/api/v1/AccountPayableClearing
{
    "accountPayableids": [
        {
            "accountPayableid" : "MDAwMDA5NjEwLCwyLDAwMDAwMywxLDAxMDE=",
            "value"            : 650
        },
        {
            "accountPayableid" : "MDAwMDA5NjExLCwyLDAwMDM2MCwxLDAxMDE=",
            "value"            : 350
        }
    ],
    categoryId: "XXX"
}
*/
//------------------------------------------------

WSMETHOD DELETE PATHPARAM idUrlParam WSREST AccountPayableClearing

Return SmActionREST(self, "AccountsPayable", { "SM1M020", {,16} }, .F. /*Nao precisa do conteudo/corpo*/)

/* Modelo
DELETE: http://localhost:8087/cnpj/first/api/v1/AccountPayableClearing/id
*/
//--------------------------------------------------------------------------------------------------------------------------

