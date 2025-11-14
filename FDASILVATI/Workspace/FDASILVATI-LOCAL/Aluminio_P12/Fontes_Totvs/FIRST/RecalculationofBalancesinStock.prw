#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"
#INCLUDE "SM3M100.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} RecalculationofBalancesinStock

Webservice de geração da Solicitação de Compras por Ponto de Pedido

@author Allan Constantino Bonfim
@since 15/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
WSRESTFUL RecalculationofBalancesinStock DESCRIPTION (STR0001) PATH "/first/api/v1/RecalculationofBalancesinStock" MODULE "002"
 
WSDATA idUrlParam as string

WSMETHOD GET DESCRIPTION ('Metodo de Consulta - '+STR0001) PATH "" PRODUCES APPLICATION_JSON

WSMETHOD POST DESCRIPTION ("Metodo de Geração da "+STR0001) PATH "" PRODUCES APPLICATION_JSON

END WSRESTFUL

//-------------------------------------------------------------------
/*/{Protheus.doc} RecalculationofBalancesinStock

Get - Metodo de Consulta dos da execução da rotina de Solicitação de Compras por Ponto de Pedido

@author Allan Constantino Bonfim
@since 15/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
WSMETHOD GET PATHPARAM idUrlParam WSREST RecalculationofBalancesinStock

Return SMACTIONREST(SELF, STR0001, { "SMRESTXGET", {"SM3M100",, "1"} }, .F. /*Nao precisa do conteudo)*/)

//-------------------------------------------------------------------
/*/{Protheus.doc} RecalculationofBalancesinStock

Post - Metodo de Inclusão da Solicitação de Compras por Ponto de Pedido

@author Allan Constantino Bonfim
@since 15/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
WSMETHOD POST PATHPARAM idUrlParam WSREST RecalculationofBalancesinStock

Return SMACTIONREST(SELF, STR0001, { "SM3M100", {} }, .F. /*Nao precisa do conteudo)*/)