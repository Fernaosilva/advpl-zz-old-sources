#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"
#INCLUDE "AP5MAIL.CH"

Web Function SITE070()

Local cHtml := ""

WEB EXTENDED INIT cHtml

cHtml += ExecInPage( "SITE070" )

WEB EXTENDED END

Return cHtml

/**********************************************************************/
Web Function SITE071()

Local cHtml 	:= ""
Local lOk 		:= .T.
Local cSMTP 	:= "smtp.microsiga.com.br"
Local cConta 	:= ""
Local cSenha 	:= ""
Local cFrom 	:= "Ecossistema <ecossistema@microsiga.com.br>"
Local cTo 		:= "ecossistema@microsiga.com.br"
Local cSubject 	:= "Fale Conosco"
Local cBody		:= ""
Local cErro 	:= ""

WEB EXTENDED INIT cHtml

HttpSetPart( .F. )
cBody := Strtran( W_EMAIL(), CRLF, "" )
HttpSetPart( .T. )

CONNECT SMTP SERVER cSMTP ACCOUNT cConta PASSWORD cSenha RESULT lOK

If lOk
	SEND MAIL FROM cFrom ;
	TO cTo ;
	SUBJECT cSubject ;
	BODY cBody ;
	RESULT lOk

	If lOk
		HttpPost->cMsg := "Mensagem enviada com SUCESSO!"
	Else
		GET MAIL ERROR cErro
		HttpPost->cMsg := cErro
	EndIf

	DISCONNECT SMTP SERVER RESULT lOK

	If !lOk
		GET MAIL ERROR cErro
		HttpPost->cMsg := cErro
	EndIf
Else
	GET MAIL ERROR cErro
		HttpPost->cMsg := cErro
EndIf

cHtml += ExecInPage( "SITE071" )

WEB EXTENDED END

Return cHtml