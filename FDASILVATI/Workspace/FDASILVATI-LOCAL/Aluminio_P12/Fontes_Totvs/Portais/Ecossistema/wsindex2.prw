#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"

Web Function wsindex2

Local cHtml := ""

WEB EXTENDED INIT cHtml

cHtml += ExecInPage( "wsindex2" )

WEB EXTENDED END

Return cHtml