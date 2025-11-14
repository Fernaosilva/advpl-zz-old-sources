#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//==============================================================================
/*/{Protheus.doc} SMTransfer
Criação de serviço Rest para Ações Relacionadas 

@author		Jonatas Martins
@since 		11/12/2015
/*/
//==============================================================================
//Serviço chamando rotina que precisa de posicionamento
WSRESTFUL Transfer DESCRIPTION "Transferência" PATH "/first/api/v1/Transfer" MODULE "003"

WSDATA idUrlParam	as string
WSDATA order		as STRING OPTIONAL
WSDATA max 			as STRING OPTIONAL
WSDATA page 		as STRING OPTIONAL
WSDATA updatedAfter as STRING OPTIONAL
WSDATA branches 	as STRING OPTIONAL
WSDATA model 		as string

WSMETHOD GET DESCRIPTION "Metodo Consulta de Transferência" PATH "";
		PRODUCES APPLICATION_JSON

WSMETHOD GET getUnique DESCRIPTION "Metodo Consulta de Transferência" PATH "{idUrlParam}";
	PRODUCES APPLICATION_JSON

WSMETHOD POST DESCRIPTION "Executa Transfêrencia" PATH "";
		PRODUCES APPLICATION_JSON

WSMETHOD PUT DESCRIPTION "Estorno de Transferência" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON
		
END WSRESTFUL


WSMETHOD GET WSREST Transfer

Return SmFApiGet(self, "Transfer")

WSMETHOD GET getUnique PATHPARAM idUrlParam WSREST Transfer

Return SmFApiGet(self, "Transfer")

//==============================================================================
//	METODO DE POST
//==============================================================================
WSMETHOD POST WSSERVICE Transfer
Return SmActionREST(self, "Transfer", {|| SM3M080(,3) }, .T. /* Exige corpo */)

//==============================================================================
//	METODO DE DELETE (ESTORNO)
//==============================================================================
WSMETHOD PUT WSSERVICE Transfer
Return SmActionREST(self, "Transfer", {|| SM3M080(,4) }, .F. /* Não Exige corpo */)

//==============================================================================
