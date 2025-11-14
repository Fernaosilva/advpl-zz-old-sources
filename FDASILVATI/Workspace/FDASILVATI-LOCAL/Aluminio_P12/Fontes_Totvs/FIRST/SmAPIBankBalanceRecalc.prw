#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//--------------------------------------------------------------------------------------------------------------------------

WSRESTFUL BankBalanceRecalc DESCRIPTION "Servico Rest de Bordero" PATH "/first/api/v1/BankBalanceRecalc" MODULE "001" 
	WSDATA idUrlParam as string
	WSDATA order AS STRING OPTIONAL
	WSDATA max as STRING OPTIONAL
	WSDATA page as STRING OPTIONAL
	WSDATA updatedAfter as STRING OPTIONAL
	WSDATA branches as STRING OPTIONAL

	WSMETHOD POST DESCRIPTION "Metodo Criacao de Bordero" PATH "" ;
				PRODUCES APPLICATION_JSON

	WSMETHOD GET DESCRIPTION "Metodo Criacao de Bordero" PATH "" ;
				PRODUCES APPLICATION_JSON
END WSRESTFUL

//------------------------------------------------

WSMETHOD POST WSREST BankBalanceRecalc

Return SmActionREST(self, "", {|| SM1M100() }, .T. /*Precisa do conteudo/corpo*/)

/* Modelo
POST: http://localhost:8087/cnpj/first/api/v1/BankBalanceRecalc
{
   bankIds: ["fsdfsdf", "fksdfçlksdçf", "odfsdf"]
   initialDate              : "20150101",
}
*/
//------------------------------------------------

WSMETHOD GET WSREST BankBalanceRecalc

Return SMACTIONREST(SELF, "", {|| SMRESTXGET("SM1M100")}, .F. /*Nao precisa do conteudo)*/)