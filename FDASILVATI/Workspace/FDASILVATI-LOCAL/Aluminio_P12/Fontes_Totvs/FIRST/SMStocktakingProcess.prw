#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//==============================================================================
/*/{Protheus.doc} StocktakingProcess
Criação de serviço REST para processamento do inventário

@author		Jonatas Martins
@since 		17/12/2015
/*/
//==============================================================================
WSRESTFUL StocktakingProcess DESCRIPTION "Processamento de Inventário" PATH "/first/api/v1/StocktakingProcess" MODULE "003" 

WSDATA idUrlParam	as string
WSDATA order		as STRING OPTIONAL
WSDATA max 			as STRING OPTIONAL
WSDATA page 		as STRING OPTIONAL
WSDATA updatedAfter as STRING OPTIONAL
WSDATA branches 	as STRING OPTIONAL
WSDATA model 		as string

WSMETHOD GET DESCRIPTION "Metodo Consulta de Inventário" WSSYNTAX "/first/api/v1/StocktakingProcess";
		PRODUCES APPLICATION_JSON

WSMETHOD POST DESCRIPTION "Metodo processamento do Inventário" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON

WSMETHOD PUT DESCRIPTION "Metodo processamento do Inventário" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON
		
END WSRESTFUL

//==============================================================================
//	INVENTÁRIO (GET)
//==============================================================================
WSMETHOD GET WSSERVICE StocktakingProcess
Return SmFApiGet(self,"Stocktaking")

//==============================================================================
//	INVENTÁRIO (PROCESSAMENTO)
//==============================================================================
WSMETHOD POST PATHPARAM idUrlParam  WSREST StocktakingProcess
Return SmActionREST(self, "Stocktaking", {|| SM3M120(,6) }, .F. /*Não precisa do conteudo/corpo*/)

//==============================================================================
//	INVENTÁRIO (PROCESSAMENTO)
//==============================================================================
WSMETHOD PUT PATHPARAM idUrlParam  WSREST StocktakingProcess
Return SmActionREST(self, "Stocktaking", {|| SM3M120(,6) }, .F. /*Não precisa do conteudo/corpo*/)

//==============================================================================
