#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"

Web Function SITE010()

Local cHtml := ""

WEB EXTENDED INIT cHtml

cHtml += ExecInPage( "SITE010" )

WEB EXTENDED END

Return cHtml