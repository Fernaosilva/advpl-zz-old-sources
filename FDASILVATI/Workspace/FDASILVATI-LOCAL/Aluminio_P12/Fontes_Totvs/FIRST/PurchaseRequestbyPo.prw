#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"
#INCLUDE "SM2M020.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} PurchaseRequestbyPo

Webservice de geração da Solicitação de Compras por Ponto de Pedido

@author Allan Constantino Bonfim
@since 02/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
WSRESTFUL PurchaseRequestbyPo DESCRIPTION (STR0001) PATH "/first/api/v1/PurchaseRequestbyPo" MODULE "002"
 
WSDATA idUrlParam as string

WSMETHOD GET DESCRIPTION ('Metodo de Consulta - '+STR0001) PATH "" PRODUCES APPLICATION_JSON

WSMETHOD POST DESCRIPTION ("Metodo de Geração da "+STR0001) PATH "" PRODUCES APPLICATION_JSON

END WSRESTFUL

//-------------------------------------------------------------------
/*/{Protheus.doc} PurchaseRequestbyPo

Get - Metodo de Consulta dos da execução da rotina de Solicitação de Compras por Ponto de Pedido

@author Allan Constantino Bonfim
@since 02/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
WSMETHOD GET PATHPARAM idUrlParam WSREST PurchaseRequestbyPo

Return SMACTIONREST(SELF, STR0001, {|| SMRESTXGET("SM2M020",, "1")}, .F. /*Nao precisa do conteudo)*/)

//-------------------------------------------------------------------
/*/{Protheus.doc} PurchaseRequestbyPo

Post - Metodo de Inclusão da Solicitação de Compras por Ponto de Pedido

@author Allan Constantino Bonfim
@since 02/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
WSMETHOD POST PATHPARAM idUrlParam WSREST PurchaseRequestbyPo

Return SMACTIONREST(SELF, STR0001, {|| SM2M020()}, .F. /*Nao precisa do conteudo)*/)