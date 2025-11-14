#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "PWSA000.CH"


/*************************************************************/
Web Function PWSA000()

Local cHtml := ""
Local oObj

WEB EXTENDED INIT cHtml START "InSite"
oObj := WSRHPERFORMANCEEVALUATE():New()
WsChgURL(@oObj,"RHPERFORMANCEEVALUATE.APW")

If !Empty( HttpPost->cLogin )
	If oObj:GETPARTICIPANT( "", HttpPost->cLogin, HttpSession->cAcessoPP )
		HttpSession->cParticipantID := oObj:oWSGETPARTICIPANTRESULT:CPARTICIPANTID
		HttpSession->cParticipantName := AllTrim(oObj:oWSGETPARTICIPANTRESULT:CPARTICIPANTNAME)
	Else
		conout( GetWsCError( 3 ) )
	EndIf
EndIf

cHtml += ExecInPage( "PWSA000" )

WEB EXTENDED END

Return cHtml

/*************************************************************/
Web Function PWSA00A()

Local cHtml := ""

WEB EXTENDED INIT cHtml

cHtml += ExecInPage( "PWSA00A" )

WEB EXTENDED END

Return cHtml

/*************************************************************/
Web Function PWSA00B()

Local cHtml := ""

WEB EXTENDED INIT cHtml

cHtml += ExecInPage( "PWSA00B" )

WEB EXTENDED END

Return cHtml

/*************************************************************/
Web Function PWSA00C()

Local cHtml := ""

WEB EXTENDED INIT cHtml

cHtml += "<script>window.location='htmls-rh/Abertura.htm';</script>"//ExecInPage( "PWSA00C" )

WEB EXTENDED END

Return cHtml


/*************************************************************
* Sair do Site apagando todas as sessions
*************************************************************/
Web Function PWSAOUT()

Local cHtml := ""

WEB EXTENDED INIT cHtml
                             
HttpFreeSession()

cHtml += "<script>top.location='W_PWSX010.APW?cLoginRH=1';</script>"

WEB EXTENDED END

Return cHtml


/*************************************************************
* PWSASENHA() 
* Juliana Barros Mariano - 11/01/2005
* Tela de Consulta de Ajuda para logar com a Senha
*************************************************************/
Web Function PWSASENHA()

Local cHtml := ""

Private cMsg := ""

WEB EXTENDED INIT cHtml

	cMsg := STR0001 + "<br>"			//'Para acessar o Portal RH é necessário utilizar uma senha de 6 dígitos (a mesma senha utilizada no RH Online).'
	cMsg += STR0002 + "<br><br>"		//'Siga os passos para obter a senha inicial:'
	cMsg += STR0003 + " 19<b>84</b> " + STR0007 + "<br>" //'I) Dois dígitos finais do seu ano de nascimento: 19<b>84</b> (exemplo)<br>'
	cMsg += STR0004 + " <b>10</b>/02/2004 " + STR0007 + "<br>" //'II) Dia da admissão: ' + <b>10</b>/02/2004 + '(exemplo)' <br>
	cMsg += STR0005 + " 398168745-<b>51</b> " + STR0007 + "<br><br>" //'III) Dois últimos dígitos do CPF: 398168745-<b>51</b> (exemplo)<br><br>'
	cMsg += STR0006	+ "<br><br>"		 //'Seguindo o exemplo acima a senha será: 841051. <br><br>'

cHtml += ExecInPage("PWSASENHA")

WEB EXTENDED END

Return cHtml


/*************************************************************
* PWSAESQSENHA() 
* Juliana Barros Mariano - 06/05/2005
* Esqueci minha senha
*************************************************************/
Web Function PWSAESQSENHA()

Local cHtml := ""

WEB EXTENDED INIT cHtml

cHtml += ExecInPage("PWSAESQSENHA")

WEB EXTENDED END

Return cHtml


/*************************************************************
* PWSAENVIASENHA() 
* Juliana Barros Mariano - 06/05/2005
* Valida dados e envia senha por e-mail
*************************************************************/
Web Function PWSAENVIASENHA()

Local cHtml	:= ""                                 
Local cMsg	:= ""
Local cBody	:= ""
Local oObj	:= ""                 

WEB EXTENDED INIT cHtml

oObj := WSRHPERFORMANCEEVALUATE():New()
WsChgURL(@oObj,"RHPERFORMANCEEVALUATE.APW")

If !Empty( HttpPost->cCPF )
	If oObj:GETPARTICIPANT( "", HttpPost->cCPF )
		If Empty(oObj:oWSGETPARTICIPANTRESULT:CPARTICIPANTEMAIL)
			HttpSession->_HTMLERRO := { STR0008, STR0009 + '<br>' + STR0010 + '<br>' + STR0011, "W_PWSAESQSENHA.APW" } //"E-mail não enviado"###"E-mail não cadastrado.<br>Entrar em contato com a sua<br>unidade para o cadastramento."
			cHtml := ExecInPage("PWSAMSG2" )					
		ElseIf UPPER(AllTrim(HttpPost->cEmail)) == UPPER(AllTrim(oObj:oWSGETPARTICIPANTRESULT:CPARTICIPANTEMAIL))
            If !Empty(oObj:oWSGETPARTICIPANTRESULT:CPARTICIPANTPASS)
			
				cBody := "<html><style type='text/css'><!-- .texto {font-family: Arial, Helvetica, sans-serif;font-size: 12px;"
				cBody += "color: #333333;text-decoration: none;font-weight: normal;}"
				cBody += ".titulo {	font-family: Arial, Helvetica, sans-serif;font-size: 16px;"
				cBody += "color: #19167D;text-decoration: none;font-weight: bold;} --> </style><body>"
				cBody += "<table width='550' border='0' cellpadding='0' cellspacing='0'><tr>"
				cBody += "<td height='263' align='left' valign='top' class='texto'><p class='titulo'><strong><font size='4'>"
				cBody += STR0012 //"Senha para acesso ao Portal Gestão de Performance, Feedback e Desenvolvimento
				cBody += "</font></strong></p>"
				cBody += "<table  width='550' border='1' cellpadding='2' cellspacing='2' bordercolor='#D2DCDF'>"
	   			cBody += "<tr bordercolor='#D2DCDF' bgcolor='F2F3F5'>"
	            cBody += "<td><span class='texto'>"
	            cBody += STR0013 //Nome: 
	            cBody += "<strong>" + oObj:oWSGETPARTICIPANTRESULT:CPARTICIPANTNAME + "</strong><br>"
				cBody += STR0014 + oObj:oWSGETPARTICIPANTRESULT:CPARTICIPANTPASS + "</strong></span></td>" //"Senha: <strong>"
	   			cBody += "</tr></table></td></tr></table></body></html>"
	
	            
				//ENVIA E-MAIL
				CONNECT SMTP SERVER "SMTP2.MICROSIGA.COM.BR"; 
				ACCOUNT "" PASSWORD ""; 
				RESULT lOk
				If lOk
					SEND MAIL FROM "Gestão do Capital Humano<gch@microsiga.com.br>" ;
					TO AllTrim(HttpPost->cEmail) ;
					SUBJECT STR0015 ; //"Senha Portal RH"
					BODY cBody ;
					RESULT lOk
					If lOk
						cMsg := STR0016 //"Senha enviada com sucesso!"
					Else
						GET MAIL ERROR cErro
						cMsg := cErro
					EndIf
					DISCONNECT SMTP SERVER RESULT lOK
					If !lOk
						GET MAIL ERROR cErro
						cMsg := cErro
					EndIf
				Else
					GET MAIL ERROR cErro
					cMsg := cErro
				EndIf
			
				HttpSession->_HTMLERRO := { STR0017, cMsg, "W_PWSAESQSENHA.APW" } //"E-mail"
				cHtml := ExecInPage("PWSAMSG2" )			
			Else                                        
				HttpSession->_HTMLERRO := { STR0008, STR0018 + '<br>' + STR0019 + '<br>' + STR0020, "W_PWSAESQSENHA.APW" } //"E-mail não enviado"###"Senha não cadastrada.<br>Entrar em contato com a sua<br>unidade para o cadastramento."
				cHtml := ExecInPage("PWSAMSG2" )					
			EndIf	
		Else                                        
			HttpSession->_HTMLERRO := { STR0008, STR0021 + '<br>' + STR0019 + '<br>' + STR0020, "W_PWSAESQSENHA.APW" } //"E-mail não enviado"###"E-mail informado está incorreto.<br>Entrar em contato com a sua<br>unidade para o cadastramento."
			cHtml := ExecInPage("PWSAMSG2" )					
		EndIf	
	Else
		HttpSession->_HTMLERRO := { STR0008, STR0022 + '<br>' + STR0019 + '<br>' + STR0020, "W_PWSAESQSENHA.APW" } //"E-mail não enviado"###"CPF não cadastrado. <br>Entrar em contato com a sua<br>unidade para o cadastramento."
		cHtml := ExecInPage("PWSAMSG2" )					
	EndIf                                               
Else
	HttpSession->_HTMLERRO := { STR0008, STR0023 + '<br>' + STR0019 + '<br>' + STR0020, "W_PWSAESQSENHA.APW" } //"E-mail não enviado"###"CPF inválido"
	cHtml := ExecInPage("PWSAMSG2" )						
EndIf


WEB EXTENDED END

Return cHtml
