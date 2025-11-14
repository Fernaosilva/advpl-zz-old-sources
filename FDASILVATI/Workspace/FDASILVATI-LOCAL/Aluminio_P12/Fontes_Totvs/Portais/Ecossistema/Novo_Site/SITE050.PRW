#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"

Web Function SITE050()

Local cHtml := ""

WEB EXTENDED INIT cHtml

cHtml += ExecInPage( "SITE050" )

WEB EXTENDED END

Return cHtml