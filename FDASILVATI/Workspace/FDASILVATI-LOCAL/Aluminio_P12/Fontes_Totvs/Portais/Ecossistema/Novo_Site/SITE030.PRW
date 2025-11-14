#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"

Web Function SITE030()

Local cHtml := ""

WEB EXTENDED INIT cHtml

cHtml += ExecInPage( "SITE030" )

WEB EXTENDED END

Return cHtml