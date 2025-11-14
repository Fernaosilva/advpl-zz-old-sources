#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"

Web Function SITE020()

Local cHtml := ""

WEB EXTENDED INIT cHtml

cHtml += ExecInPage( "SITE020" )

WEB EXTENDED END

Return cHtml