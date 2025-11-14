#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "RPTDEF.CH"
#Include "fileio.ch"

WSRESTFUL Boleto DESCRIPTION "Obtem o boleto de um titulo" PATH "/first/api/v1/Boleto" MODULE "004"

WSDATA idUrlParam as string

WSMETHOD GET DESCRIPTION "Obtem o boleto de um titulo" PATH "{idUrlParam}";
		PRODUCES APPLICATION_JSON

END WSRESTFUL

WSMETHOD GET PATHPARAM idUrlParam WSREST Boleto

Return SmActionREST(self, "AccountsReceivable", {|| SmPrtBol("SE1", 0) }, .f.)
