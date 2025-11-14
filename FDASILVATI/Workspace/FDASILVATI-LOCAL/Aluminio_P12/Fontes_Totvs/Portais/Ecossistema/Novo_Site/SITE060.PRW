#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"

Web Function SITE060()

Local cHtml := ""

WEB EXTENDED INIT cHtml

cHtml += ExecInPage( "SITE060" )

WEB EXTENDED END

Return cHtml