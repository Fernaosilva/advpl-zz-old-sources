#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

//==============================================================================
/*/{Protheus.doc} StocktakingParameters
Criação de serviço REST para consulta e alteração do grupo de perguntas "M3M120"

(Mv_Par01) Carrega Produtos ?
(Mv_Par02) Sugere Saldo ?
(Mv_Par03) Considera produtos com saldos 0 ?

@author		Jonatas Martins
@since 		17/12/2015
/*/
//==============================================================================
WSRESTFUL StocktakingParameters DESCRIPTION "Consulta de Parâmetros do Inventário" PATH "/first/api/v1/StocktakingParameters" MODULE "003" 

WSDATA idUrlParam	as string

WSMETHOD GET DESCRIPTION "Metodo Consulta de Parâmetros" PATH "";
		PRODUCES APPLICATION_JSON

WSMETHOD PUT DESCRIPTION "Metodo Alteração dos Parâmtros" PATH "";
		PRODUCES APPLICATION_JSON
		
END WSRESTFUL

//==============================================================================
//	PARAMETROS (GET)
//==============================================================================
WSMETHOD GET PATHPARAM idUrlParam WSREST StocktakingParameters
Return SmActionREST(self, "", { "SM3M120", {,8} }, .F. /*Nao precisa do conteudo)*/)

//==============================================================================
//	PARAMETROS (UPDATE)
//==============================================================================
WSMETHOD PUT PATHPARAM idUrlParam WSREST StocktakingParameters
Return SmActionREST(self, "", { "M3M120Put", {} }, .T. /*Precisa do conteudo/corpo*/)

//==============================================================================
