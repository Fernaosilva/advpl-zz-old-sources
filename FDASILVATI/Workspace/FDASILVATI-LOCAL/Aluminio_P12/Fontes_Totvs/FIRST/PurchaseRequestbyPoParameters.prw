#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"
#INCLUDE "SM2M020.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} PurchaseRequestbyPoParameters

Webservice de alteração dos parâmetros da rotina de Solicitação de Compras por Ponto de Pedido

@author Allan Constantino Bonfim
@since 02/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
WSRESTFUL PurchaseRequestbyPoParameters DESCRIPTION (STR0001+" - "+STR0008) PATH "/first/api/v1/PurchaseRequestbyPoParameters" MODULE "002"
 
WSDATA idUrlParam as string

WSMETHOD GET DESCRIPTION ("Metodo de Consulta dos Parametros - "+STR0024) PATH "" ;
PRODUCES APPLICATION_JSON

WSMETHOD PUT DESCRIPTION ("Metodo de Atualizacao dos Parametros - "+STR0024) PATH "" ;
PRODUCES APPLICATION_JSON

END WSRESTFUL

//-------------------------------------------------------------------
/*/{Protheus.doc} PurchaseRequestbyPoParameters

Get - Metodo de Consulta dos parâmetros da rotina de Solicitação de Compras por Ponto de Pedido

@author Allan Constantino Bonfim
@since 02/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
WSMETHOD GET PATHPARAM idUrlParam WSREST PurchaseRequestbyPoParameters

Return SMACTIONREST(SELF, (STR0001+" - "+STR0008), {|| M020PERG(,1)}, .F. /*Nao precisa do conteudo)*/)

//-------------------------------------------------------------------
/*/{Protheus.doc} PurchaseRequestbyPoParameters

Put - Metodo de Atualização dos parâmetros da rotina de Solicitação de Compras por Ponto de Pedido

@author Allan Constantino Bonfim
@since 02/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
WSMETHOD PUT PATHPARAM idUrlParam WSREST PurchaseRequestbyPoParameters

Return SMACTIONREST(SELF, (STR0001+" - "+STR0008), {|| M020PERG(,2)}, .T. /*Precisa do conteudo/corpo*/)