#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"

Web Function Email()

Local cHtml := ""

WEB EXTENDED INIT cHtml

cHtml += ExecInPage( "EMAIL" )

WEB EXTENDED END

Return cHtml