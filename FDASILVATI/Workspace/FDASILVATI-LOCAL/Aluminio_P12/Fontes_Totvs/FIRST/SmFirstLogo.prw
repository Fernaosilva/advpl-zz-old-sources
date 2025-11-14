#Include 'Protheus.ch'
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

WSRESTFUL FirstLogo DESCRIPTION "API de Logotipo da empresa" PATH "first/api/v1/logo" MODULE "005"
WSDATA idUrlParam as string

WSMETHOD GET DESCRIPTION "Consulta o Logotipo da empresa" PATH ""

WSMETHOD POST DESCRIPTION "Altera o Logotipo da empresa" PATH ""

END WSRESTFUL


WSMETHOD GET WSREST FirstLogo

Return SmActionREST(self, "", {|| SmGetLogo() }, .F. /*Não precisa do conteudo/corpo*/)

WSMETHOD POST WSREST FirstLogo

Return SmActionREST(self, "", {|| SmSetLogo() }, .T. /*Precisa de conteúdo/corpo*/)

Function SmSetLogo()
Local aContent := SmRestContent()
Local cLogo    := aContent[#"fileContent"]
Local lRet

If Empty(cLogo)
	SMTHROW TYPE "INVALIDREQUEST" ERROR "Informação de logo não enviada!"
ElseIf Empty(cLogo := Decode64(cLogo))
	SMTHROW TYPE "INVALIDREQUEST" ERROR "Conteúdo inválido!"
Else
	lRet := smSysSet("LGRL0101.BMP", cLogo)
EndIf

Return lRet

Function SmGetLogo()
Local cRet := smSysGet("LGRL0101.BMP")

If Empty(cRet)
	SMTHROW TYPE "INVALIDREQUEST" ERROR "Cadastro de logo não encontrado!"
EndIf

SmRestResponse('{"fileName":"logo.bmp","fileContent":"' + Encode64(cRet) + '"}')

Return .T.