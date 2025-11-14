#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"
#INCLUDE "SM3M090.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} StockClosing

Webservice do fechamento do estoque por período

@author Allan Constantino Bonfim
@since 18/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
WSRESTFUL StockClosing DESCRIPTION (STR0001) PATH "/first/api/v1/StockClosing" MODULE "003"
 
WSDATA idUrlParam as string

WSMETHOD GET DESCRIPTION ('Metodo de Consulta - '+STR0001) PATH "" PRODUCES APPLICATION_JSON

WSMETHOD POST DESCRIPTION ("Metodo de Geração da "+STR0001) PATH "" PRODUCES APPLICATION_JSON

END WSRESTFUL

//-------------------------------------------------------------------
/*/{Protheus.doc} StockClosing

Get - Metodo de Consulta do fechamento do estoque por período

@author Allan Constantino Bonfim
@since 18/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
WSMETHOD GET PATHPARAM idUrlParam WSREST StockClosing

Return SMACTIONREST(SELF, STR0001, { "SMRESTXGET", {"SM3M090",, "1"} }, .F. /*Nao precisa do conteudo)*/)

//-------------------------------------------------------------------
/*/{Protheus.doc} StockClosing

Post - Metodo de Execução do Fechamento do estoque por período

@author Allan Constantino Bonfim
@since 18/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
WSMETHOD POST PATHPARAM idUrlParam WSREST StockClosing

/*
Modelo
{
   	stockClosingDate: "20151130",
   	inflowCost: true,
   	averageCost: true,
	stockClosing: true
}
*/

Return SMACTIONREST(SELF, STR0001, { "SM3M090", {} }, .T. /*Nao precisa do conteudo)*/)

//-------------------------------------------------------------------
/*/{Protheus.doc} StockClosingParameters

Webservice dos parâmetros do fechamento do estoque por período

@author Allan Constantino Bonfim
@since 21/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
WSRESTFUL StockClosingParameters DESCRIPTION (STR0001+" - "+STR0014)  PATH "/first/api/v1/StockClosingParameters" MODULE "003"
 
WSDATA idUrlParam as string

WSMETHOD GET DESCRIPTION ("Metodo de Consulta dos Parametros - "+STR0001) PATH "" ;
PRODUCES APPLICATION_JSON

WSMETHOD PUT DESCRIPTION ("Metodo de Atualizacao dos Parametros - "+STR0001) PATH "" ;
PRODUCES APPLICATION_JSON

END WSRESTFUL

//-------------------------------------------------------------------
/*/{Protheus.doc} StockClosingParameters

Get - Metodo de Consulta dos parâmetros do fechamento do estoque por período

@author Allan Constantino Bonfim
@since 21/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
WSMETHOD GET PATHPARAM idUrlParam WSREST StockClosingParameters

Return SMACTIONREST(SELF, (STR0001+" - "+STR0014), { "M330PERG", {"MTA330", 1} }, .F. /*Nao precisa do conteudo)*/)

//-------------------------------------------------------------------
/*/{Protheus.doc} StockClosingParameters

Put - Metodo de Atualização dos parâmetros do fechamento do estoque por período

@author Allan Constantino Bonfim
@since 21/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
WSMETHOD PUT PATHPARAM idUrlParam WSREST StockClosingParameters

Return SMACTIONREST(SELF, (STR0001+" - "+STR0014), { "M330PERG", {"MTA330", 2} }, .T. /*Precisa do conteudo/corpo*/)