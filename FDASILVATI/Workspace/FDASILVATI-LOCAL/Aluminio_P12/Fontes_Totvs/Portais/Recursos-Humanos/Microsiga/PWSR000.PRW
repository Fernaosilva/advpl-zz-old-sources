#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"
#INCLUDE "AP5MAIL.CH"

/*************************************************************/
Web Function PWSR000()	//Login - CPF / SENHA / Confirmacao

Local cHtml := ""
Local oObj

WEB EXTENDED INIT cHtml //START "InSite"

oObj := WSRHCURRICULUM():New()
WsChgURL(@oObj,"RHCURRICULUM.APW")      

cHtml += ExecInPage( "PWSR000" )

WEB EXTENDED END

Return cHtml
              
/*************************************************************/
Web Function PWSR00D()	//Login - CPF / SENHA

Local cHtml := ""
Local oObj

WEB EXTENDED INIT cHtml //START "InSite"

oObj := WSRHCURRICULUM():New()
WsChgURL(@oObj,"RHCURRICULUM.APW")     

cHtml += ExecInPage( "PWSR00D" )

WEB EXTENDED END

Return cHtml

/*************************************************************/
Web Function PWSRFECHAR()	

Local cHtml := ""

WEB EXTENDED INIT cHtml //START "InSite"

cHtml += ExecInPage( "PWSRFECHAR" )

WEB EXTENDED END

Return cHtml
       
/*************************************************************/
Web Function PWSR001()  //Tela Principal

Local cHtml := ""

WEB EXTENDED INIT cHtml

cHtml += ExecInPage( "PWSR001" )

WEB EXTENDED END

Return cHtml

/*************************************************************
*	Juliana Barros - 28/01/2005
*   Envio de senha pelo CPF Digitado
*************************************************************/
Web Function PWSR002() 

Local cHtml := ""     
Local oEmail := ""

WEB EXTENDED INIT cHtml

oEmail := WSRHCURRICULUM():New()
WsChgURL(@oEmail,"RHCURRICULUM.APW")

HttpPost->cCurricCpf := strTran(strTran(HttpPost->cCurricCpf,".",""),"-","")

//CONSULTA E-MAIL CADASTRADO
If oEmail:GETEMAIL( "MSALPHA", HttpPost->cCurricCpf )
	If Empty(oEmail:oWSGETEMAILRESULT:cEmail) //SE NAO EXISTIR E-MAIL
		RHALERT( "", "Erro", "E-mail não cadastrado.", "W_PWSR00D.APW" )		
	Else //SE EXISTIR MANDA E-MAIL COM A SENHA DE ACESSO
	
		CONNECT SMTP SERVER "SMTP2.MICROSIGA.COM.BR"; 
		ACCOUNT "teste" PASSWORD "1234"; 
		RESULT lOk                                                                
		If lOk

			cBody := "<body><table width=100% border=0 cellspacing=1 cellpadding=1>"
  			cBody += "<tr><td colspan=2><font color=#000000 size=2 face='Verdana, Arial, Helvetica, sans-serif'><strong>Senha de Acesso ao Currículo Pessoal</strong></font></td>"
  			cBody += "<tr><td colspan=2>&nbsp;</td></tr>"  			
  			cBody += "<tr><td width=12%><font color=#000000 size=2 face='Verdana, Arial, Helvetica, sans-serif'><strong>Senha:</strong></font></td>"
    		cBody += "<td width=88%><font color=#000000 size=2 face='Verdana, Arial, Helvetica, sans-serif'>" + oEmail:oWSGETEMAILRESULT:cPass + "</font></td>"
  			cBody += "</tr></table></body>"

			SEND MAIL FROM "Recursos Humanos<carmen.fritzsche@microsiga.com.br>"; 
			TO oEmail:oWSGETEMAILRESULT:cEmail;
			SUBJECT "SENHA DE ACESSO: CURRÍCULO PESSOAL";  
			BODY  cBody;
			RESULT lOk   
			If lOk       
				HttpPost->cMsg := "Senha enviada com sucesso para o e-mail cadastrado."
			Else      
				GET MAIL ERROR cSmtpError       
				HttpPost->cMsg := "<br>Não foi possível enviar o e-mail: " + cSmtpError
			Endif    
			// Desconecta do Servidor   
			DISCONNECT SMTP SERVER  
		Else   
			GET MAIL ERROR cSmtpError    
			HttpPost->cMsg := "<br>Não foi possível enviar o e-mail: " + cSmtpError		
		//fim do envio de email 
		EndIf
	
	
		RHALERT( "Interno", "Mensagem", HttpPost->cMsg, "W_PWSR00D.APW" )	
	EndIf
Else
	RHALERT( GetWSCError(3), "Erro", "cMsg", "W_PWSR00D.APW" )
EndIf


WEB EXTENDED END

Return cHtml


/*************************************************************/
Web Function PWSR00A()

Local cHtml := ""

WEB EXTENDED INIT cHtml

cHtml += ExecInPage( "PWSR00A" )

WEB EXTENDED END

Return cHtml

/*************************************************************/
Web Function PWSR00B()

Local cHtml := ""

WEB EXTENDED INIT cHtml

cHtml += ExecInPage( "PWSR00B" )

WEB EXTENDED END

Return cHtml

/*************************************************************/
Web Function PWSR00C()

Local cHtml := ""

WEB EXTENDED INIT cHtml

cHtml += ExecInPage( "PWSR00C" )

WEB EXTENDED END

Return cHtml


/***************************************************************************/
// Funcao identica a PWSHTMLALERT() Porem nao utiliza (Start "Insite")
/***************************************************************************/
Function RHALERT( cMsgInternal, cTopo, cMsg, cPagVolta )

Local cMsgError := PWSGetWSError( cMsgInternal )
Local cHtml := ""

WEB EXTENDED INIT cHtml //START "InSite"

If Empty( HttpSession->_HTMLERRO )
	HttpSession->_HTMLERRO := { NIL, NIL, NIL }
EndIf

If !Empty( cMsgError )
	cMsg := cMsgError
EndIf

HttpSession->_HTMLERRO[1] := cTopo
HttpSession->_HTMLERRO[2] := cMsg
HttpSession->_HTMLERRO[3] := cPagVolta

cHtml += ExecInPage( "PWSRHERR" )

WEB EXTENDED END

Return cHtml
         

/************************************************************
* Juliana Barros - 02/02/2005
* Modulo que chama tela de fale conosco
*************************************************************/
Web Function PWSRFALE()                    

Local cHtml := ""

WEB EXTENDED INIT cHtml //START "InSite"


cHtml := ExecInPage("PWSRFALE")

WEB EXTENDED END

Return cHtml


/************************************************************
* Juliana Barros - 02/02/2005
* Modulo que chama tela de fale conosco
*************************************************************/
Web Function PWSREMAIL()                    

Local cHtml := ""

WEB EXTENDED INIT cHtml //START "InSite"


		CONNECT SMTP SERVER "SMTP2.MICROSIGA.COM.BR"; 
		ACCOUNT "teste" PASSWORD "1234"; 
		RESULT lOk                                                                
		If lOk

			cBody := "<body><table width=100% border=0 cellspacing=1 cellpadding=1>"
  			cBody += "<tr><td colspan=2><font color=#000000 size=2 face='Verdana, Arial, Helvetica, sans-serif'><strong>Fale Conosco</strong></font></td>"
  			cBody += "<tr><td colspan=2>&nbsp;</td></tr>"  			
  			cBody += "<tr><td width=13%><font color=#000000 size=2 face='Verdana, Arial, Helvetica, sans-serif'><strong>De:</strong></font></td>"
    		cBody += "<td width=87%><font color=#000000 size=2 face='Verdana, Arial, Helvetica, sans-serif'>" + HttpPost->cNome + "</font></td></tr>"
  			cBody += "<tr><td valign='top'><font color=#000000 size=2 face='Verdana, Arial, Helvetica, sans-serif'><strong>Comentários:</strong></font></td>"
    		cBody += "<td><font color=#000000 size=2 face='Verdana, Arial, Helvetica, sans-serif'>" + HttpPost->cComentario + "</font></td></tr>"    		
  			cBody += "</table></body>"

			SEND MAIL FROM HttpPost->cEmail; 
			TO "carmen.fritzsche@microsiga.com.br";
			SUBJECT "FALE CONOSCO";  
			BODY  cBody;
			RESULT lOk   
			If lOk       
				HttpPost->cMsg := "E-mail enviado com sucesso."
			Else      
				GET MAIL ERROR cSmtpError       
				HttpPost->cMsg := "<br>Não foi possível enviar o e-mail: " + cSmtpError
			Endif    
			// Desconecta do Servidor   
			DISCONNECT SMTP SERVER  
		Else   
			GET MAIL ERROR cSmtpError    
			HttpPost->cMsg := "<br>Não foi possível enviar o e-mail: " + cSmtpError		
		//fim do envio de email 
		EndIf
	
	
		RHALERT( "Interno", "Mensagem", HttpPost->cMsg, "W_PWSRFALE.APW" )	

WEB EXTENDED END

Return cHtml
