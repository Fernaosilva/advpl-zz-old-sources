#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"
#INCLUDE "SM2M040.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} InflowInvoicePoParameters

Webservice de alteração dos parâmetros da rotina de Documento de Entrada

@author Allan Constantino Bonfim
@since 02/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
WSRESTFUL InflowInvoiceParameters DESCRIPTION (STR0007+" - "+STR0242) PATH "/first/api/v1/InflowInvoiceParameters" MODULE "002"
 
WSDATA idUrlParam as string

WSMETHOD GET DESCRIPTION ("Metodo de Consulta dos Parametros - "+STR0007) PATH "" ;
PRODUCES APPLICATION_JSON

WSMETHOD PUT DESCRIPTION ("Metodo de Atualizacao dos Parametros - "+STR0007) PATH "" ;
PRODUCES APPLICATION_JSON

END WSRESTFUL

//-------------------------------------------------------------------
/*/{Protheus.doc} InflowInvoiceParameters

Get - Metodo de Consulta dos dos parâmetros da rotina de Documento de Entrada

@author Allan Constantino Bonfim
@since 02/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
WSMETHOD GET PATHPARAM idUrlParam WSREST InflowInvoiceParameters

Return SMACTIONREST(SELF, (STR0007+" - "+STR0242), {|| M040PERG(,1)}, .F. /*Nao precisa do conteudo)*/)

//-------------------------------------------------------------------
/*/{Protheus.doc} InflowInvoiceParameters

Put - Metodo de Atualização dos dos parâmetros da rotina de Documento de Entrada

@author Allan Constantino Bonfim
@since 02/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
WSMETHOD PUT PATHPARAM idUrlParam WSREST InflowInvoiceParameters

Return SMACTIONREST(SELF, (STR0007+" - "+STR0242), {|| M040PERG(,2)}, .T. /*Precisa do conteudo/corpo*/)