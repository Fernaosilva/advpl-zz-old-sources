#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"
#INCLUDE "SM3M100.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} RecalculationofBalancesinStockParameters

Webservice de alteração dos parâmetros da rotina de Solicitação de Compras por Ponto de Pedido

@author Allan Constantino Bonfim
@since 15/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
WSRESTFUL RecalculationofBalancesinStockParameters DESCRIPTION (STR0001+" - "+STR0006) PATH "/first/api/v1/RecalculationofBalancesinStockParameters" MODULE "002"
 
WSDATA idUrlParam as string

WSMETHOD GET DESCRIPTION ("Metodo de Consulta dos Parametros - "+STR0001) PATH "" ;
PRODUCES APPLICATION_JSON

WSMETHOD PUT DESCRIPTION ("Metodo de Atualizacao dos Parametros - "+STR0001) PATH "" ;
PRODUCES APPLICATION_JSON

END WSRESTFUL

//-------------------------------------------------------------------
/*/{Protheus.doc} RecalculationofBalancesinStockParameters

Get - Metodo de Consulta dos parâmetros da rotina de Solicitação de Compras por Ponto de Pedido

@author Allan Constantino Bonfim
@since 15/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
WSMETHOD GET PATHPARAM idUrlParam WSREST RecalculationofBalancesinStockParameters

Return SMACTIONREST(SELF, (STR0001+" - "+STR0006), { "M3100PERG", {,1} }, .F. /*Nao precisa do conteudo)*/)

//-------------------------------------------------------------------
/*/{Protheus.doc} RecalculationofBalancesinStockParameters

Put - Metodo de Atualização dos parâmetros da rotina de Solicitação de Compras por Ponto de Pedido

@author Allan Constantino Bonfim
@since 15/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
WSMETHOD PUT PATHPARAM idUrlParam WSREST RecalculationofBalancesinStockParameters

Return SMACTIONREST(SELF, (STR0001+" - "+STR0006), { "M3100PERG", {,2} }, .T. /*Precisa do conteudo/corpo*/)