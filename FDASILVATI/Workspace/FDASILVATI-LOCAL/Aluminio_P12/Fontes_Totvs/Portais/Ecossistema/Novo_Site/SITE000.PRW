#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"

Web Function SITE000()

Local cHtml	:= ""

WEB EXTENDED INIT cHtml

cHtml := ExecInPage( "SITE000" )

WEB EXTENDED END

Return cHtml