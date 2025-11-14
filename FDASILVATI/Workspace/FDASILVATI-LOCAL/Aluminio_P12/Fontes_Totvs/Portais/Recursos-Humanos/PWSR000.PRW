#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "PWSR000PRW.CH"

/*************************************************************/
Web Function PWSR000()	//Login - CPF / SENHA / Confirmacao
	Local cHtml := ""
	Local oObj 
	Local oObjCfg
	      
	Public	cPaisLoc	   
	
	WEB EXTENDED INIT cHtml
		oObjCfg := WSCFGDICTIONARY():New()
		WsChgUrl(@oObjCfg,"CFGDICTIONARY.apw")
		oObjCfg:GETPARAM( "MSALPHA", "MV_PAISLOC" )
		cPaisLoc:=oObjCfg:cGETPARAMRESULT
		
		oObj := WSRHCURRICULUM():New()
		WsChgURL(@oObj,"RHCURRICULUM.APW")      
		
		cHtml += ExecInPage( "PWSR000" )
	WEB EXTENDED END
Return cHtml
   
/*************************************************************/
Web Function PWSR001()  //Tela Principal
	Local oParam						:= Nil
	Local cHtml 						:= ""
	HttpSession->cTipoPortal	:= '9'
	
	WEB EXTENDED INIT cHtml
			oParam	:= WSCFGDICTIONARY():NEW()
			WsChgURL(@oParam,"CFGDICTIONARY.APW")                                
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ lR7 - 11.80
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			If ValType(HttpSession->lR7) == 'U'
				oParam:GetVerRelease( "R7" )
				HttpSession->lR7 := oParam:lGETVERRELEASERESULT
			EndIf		

				cHtml += ExecInPage( "PWSR001" )
	WEB EXTENDED END
Return cHtml

/*************************************************************
*	Juliana Barros - 28/01/2005
*   Envio de senha pelo CPF Digitado
*************************************************************/
Web Function PWSR002() 
	Local cHtml 		:= ""     
	Local cMailAuth		:= ""
	Local cMailConta	:= ""
	Local cMailServer	:= ""
	Local cMailSenha	:= ""
	Local cServer		:= ""
	Local cSubject  	:= STR0006  
	Local lMailAuth		:= .F.
	Local lAutentic		:= .T.
	Local lOk			:= .F.
	Local lResult		:= .T.  
	Local lSSL			:= .F.
	Local lTLS			:= .F.
	Local nPos			:= 0    
	Local oEmail 		:= NIL
	Local oParam        := Nil


	WEB EXTENDED INIT cHtml
		oEmail := WSRHCURRICULUM():New()
		WsChgURL(@oEmail,"RHCURRICULUM.APW")
		 
		oParam := WSCFGDICTIONARY():New()
		WsChgUrl(@oParam,"CFGDICTIONARY.apw")
		
		If oParam:GETPARAM( "MSALPHA", "MV_RHAUTEN" )
			lMailAuth	:= Iif(Valtype(oParam:cGETPARAMRESULT)== "C",&(oParam:cGETPARAMRESULT) ,oParam:cGETPARAMRESULT)
		EndIf  
	
		If oParam:GETPARAM( "MSALPHA", "MV_RELSSL" )
			lSSL	:= Iif(Valtype(oParam:cGETPARAMRESULT)== "C",&(oParam:cGETPARAMRESULT) ,oParam:cGETPARAMRESULT)
		EndIf  
		
		If oParam:GETPARAM( "MSALPHA", "MV_RELTLS" )
			lTLS	:= Iif(Valtype(oParam:cGETPARAMRESULT)== "C",&(oParam:cGETPARAMRESULT) ,oParam:cGETPARAMRESULT)
		EndIf  	

		HttpPost->cCurricCpf := strTran(strTran(HttpPost->cCurricCpf,".",""),"-","")
		
		//CONSULTA E-MAIL CADASTRADO
		If oEmail:GETEMAIL( "MSALPHA", HttpPost->cCurricCpf )
			If Empty(oEmail:oWSGETEMAILRESULT:cEmail) //SE NAO EXISTIR E-MAIL
				RHALERT( "", STR0001, STR0002, "W_PWSR00D.APW" )	//"Erro"###"E-mail não cadastrado."		
			ElseIf Empty(oEmail:oWSGETEMAILRESULT:cEmailServ) .Or. Empty(oEmail:oWSGETEMAILRESULT:cEmailAccount);
		 		.Or. Empty(oEmail:oWSGETEMAILRESULT:cEmailPass)
				RHALERT( "", STR0001, STR0011, "W_PWSR00D.APW" )	//"Erro"###"Servidor, Conta ou Senha de e-mail nao configurados."
			Else //SE EXISTIR MANDA E-MAIL COM A SENHA DE ACESSO   
				cMailConta	:= oEmail:oWSGETEMAILRESULT:cEmailAccount
				cMailSenha  := oEmail:oWSGETEMAILRESULT:cEmailPass
				cMailServer := oEmail:oWSGETEMAILRESULT:cEmailServ
		
				If ( nAt := At(":", cMailServer) ) > 0
					cMailServer := Substr(cMailServer, 1, nAt - 1)
				Endif			
				
				If lSSL .And. lTLS	
					CONNECT SMTP SERVER cMailServer ACCOUNT cMailConta PASSWORD cMailSenha RESULT lOk TLS SSL
				ElseIf lSSL
					CONNECT SMTP SERVER cMailServer ACCOUNT cMailConta PASSWORD cMailSenha RESULT lOk SSL
				ElseIf lTLS
					CONNECT SMTP SERVER cMailServer ACCOUNT cMailConta PASSWORD cMailSenha RESULT lOk TLS
				Else
					CONNECT SMTP SERVER cMailServer ACCOUNT cMailConta PASSWORD cMailSenha RESULT lOk
				EndIf
		
				If lOk .And. lMailAuth
					lAutentic:= MailAuth(cMailConta, cMailSenha)
					If !lAutentic
						If ( nAt := At("@", cMailConta) ) > 0
							cMailAuth	:= Substr(cMailConta, 1, nAt - 1)
							lAutentic	:= MailAuth(cMailAuth, cMailSenha)
						Endif					
					EndIf
				EndIf
				
				If lOk .and. lAutentic								
					cBody := "<body><table width=100% border=0 cellspacing=1 cellpadding=1>"
		  			cBody += "<tr><td colspan=2><font color=#000000 size=2 face='Verdana, Arial, Helvetica, sans-serif'><strong>"+STR0003+"</strong></font></td>" //"Senha de Acesso ao Currículo Pessoal"
		  			cBody += "<tr><td colspan=2>&nbsp;</td></tr>"  			
		  			cBody += "<tr><td width=12%><font color=#000000 size=2 face='Verdana, Arial, Helvetica, sans-serif'><strong>"+STR0004+"</strong></font></td>"	//"Senha:"
		    		cBody += "<td width=88%><font color=#000000 size=2 face='Verdana, Arial, Helvetica, sans-serif'>" + oEmail:oWSGETEMAILRESULT:cPass + "</font></td>"
		  			cBody += "</tr></table></body>"
		      
					SEND MAIL FROM cMailConta; 
					TO oEmail:oWSGETEMAILRESULT:cEmail;		
					SUBJECT cSubject;	
					BODY  cBody;
					RESULT lOk   
	
					If lOk       
						HttpPost->cMsg := STR0007	//"Senha enviada com sucesso para o e-mail cadastrado."
					Else      
						GET MAIL ERROR cSmtpError       
						HttpPost->cMsg := "<br>"+STR0008+ cSmtpError //"Não foi possível enviar o e-mail: "
					Endif    
					// Desconecta do Servidor   
					DISCONNECT SMTP SERVER  
				Else   
					GET MAIL ERROR cSmtpError    
					HttpPost->cMsg := "<br>"+STR0008 + cSmtpError //"Não foi possível enviar o e-mail: "		
				//fim do envio de email 
				EndIf
				RHALERT( STR0009, STR0010, HttpPost->cMsg, "W_PWSR00D.APW" ) //"Interno"###"Mensagem"	*/			
			EndIf
		Else
			RHALERT( PWSGetWSError(), STR0001, "cMsg", "W_PWSR00D.APW" )	//"Erro"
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
	Public lLanguageFile
	Default lLanguageFile := .F.	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria o arquivo PpLanguage.JS³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lLanguageFile
		lLanguageFile := CriaJsLang()
	EndIf	
	              
	WEB EXTENDED INIT cHtml
		HttpSession->lGSP        := .F.
		HttpSession->lExecCompat := .F.
		
		#ifdef SPANISH
				cHtml := "<script>window.location='htmls-rh/PwsrAbertura-esp.htm';</script>"
		#else
			#ifdef ENGLISH
				cHtml := "<script>window.location='htmls-rh/PwsrAbertura-ing.htm';</script>"
			#else		
				cHtml := "<script>window.location='htmls-rh/PwsrAbertura.htm';</script>"		
			#endif
		#endif

       //Avalia Gestao Publica
       oParam := WSMENU():New()
       WsChgURL(@oParam, "MENU.APW")
       If oParam:GETRHPARAM( "MSALPHA", "MV_GSPUBL" ) 
       
			If oParam:cGETRHPARAMRESULT == "2" // Gestao Publica
				If oParam:GETRHPARAM( "MSALPHA", "MV_VDFLOGO" ) //Valida se é Minist. Publ. 
	
					If oParam:cGETRHPARAMRESULT <> "#"
						HttpSession->lGSP := .T.
					EndIf
	
				EndIf   
			Else
				HttpSession->lGSP         := .F.
			EndIf     
       EndIf
                
       If oParam:ChkInd("") //WsMenu
			HttpSession->lExecCompat	:= If(oParam:cCHKINDRESULT == "0",.T., .F.)
       EndIf
	
	WEB EXTENDED END
Return cHtml

/*************************************************************/
Web Function PWSR00D()	//Login - CPF / SENHA
	Local cHtml := ""
	Local oObj   
	Local oObjCfg   
	Public	cPaisLoc	   
		
	WEB EXTENDED INIT cHtml 
		If Empty(HttpSession->GetCurriculum)
			oObjCfg := WSCFGDICTIONARY():New()
			WsChgUrl(@oObjCfg,"CFGDICTIONARY.apw")
			oObjCfg:GETPARAM( "MSALPHA", "MV_PAISLOC" )
			cPaisLoc:=oObjCfg:cGETPARAMRESULT
			
			oObj := WSRHCURRICULUM():New()
			WsChgURL(@oObj,"RHCURRICULUM.APW")

			cHtml += ExecInPage( "PWSR00D" )
		Else
			W_PWSR010B()
		EndIf
	WEB EXTENDED END	
Return cHtml

/*************************************************************/
Web Function PWSR00E()	//Confirma Logout ?
	Local cHtml := ""

	WEB EXTENDED INIT cHtml 
			cHtml += ExecInPage( "PWSR00E" )
	WEB EXTENDED END						
Return cHtml

/*************************************************************/
Web Function PWSR00EConfirm()	//Logout - CPF / SENHA
	Local cHtml := ""
	HttpSession->cCurricCpf		:= ''
	HttpSession->cCurricPass	:= ''
	HttpSession->GetCurriculum	:= {}
	HttpSession->ShowVacancy	:= {}
	HttpSession->oRequests 		:= {}
	
	cHtml := W_PWSR00C()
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
		
		cHtml += ExecInPage( "PWSRHERR" )`	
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
	Local cHtml 		:= ""
	Local oEmail 		:= ""
	Local cMailAuth		:= ""
	Local cMailConta	:= ""
	Local cMailSenha	:= ""
	Local cMailServer	:= ""
	Local nAt			:= 0  	
	Local lAutentic		:= .T.
	Local lMailAuth		:= .F.   
	Local lSSL			:= .F.
	Local lTLS			:= .F.
	Local oParam		      
	Local oMServer		:= Nil	 
 	local nSMTPPort		:= 0
	local oMessage 		:= Nil
	Local nErr			:= ""
	Local cMsgErr		:= ""

	
	WEB EXTENDED INIT cHtml
	
	oEmail := WSRHCURRICULUM():New()
	WsChgURL(@oEmail,"RHCURRICULUM.APW") 
	
	oParam := WSCFGDICTIONARY():New()
	WsChgUrl(@oParam,"CFGDICTIONARY.apw")
	
	If oParam:GETPARAM( "MSALPHA", "MV_RHAUTEN" )
		lMailAuth	:= Iif(Valtype(oParam:cGETPARAMRESULT)== "C",&(oParam:cGETPARAMRESULT) ,oParam:cGETPARAMRESULT)
	EndIf  

	If oParam:GETPARAM( "MSALPHA", "MV_RELSSL" )
		lSSL	:= Iif(Valtype(oParam:cGETPARAMRESULT)== "C",&(oParam:cGETPARAMRESULT) ,oParam:cGETPARAMRESULT)
	EndIf  
	
	If oParam:GETPARAM( "MSALPHA", "MV_RELTLS" )
		lTLS	:= Iif(Valtype(oParam:cGETPARAMRESULT)== "C",&(oParam:cGETPARAMRESULT) ,oParam:cGETPARAMRESULT)
	EndIf  	
    
	//CONSULTA E-MAIL CADASTRADO
	If oEmail:GETEMAIL2( "MSALPHA" )
		If Empty(oEmail:oWSGETEMAIL2RESULT:cEmailServ) .Or. Empty(oEmail:oWSGETEMAIL2RESULT:cEmailAccount);
		 	.Or. Empty(oEmail:oWSGETEMAIL2RESULT:cEmailPass)
			RHALERT( "", STR0001, STR0011, "W_PWSR00D.APW" )	//"Erro"###"Servidor, Conta ou Senha de e-mail nao configurados."
		Else       
			cMailConta	:= oEmail:oWSGETEMAIL2RESULT:cEmailAccount
			cMailSenha  := oEmail:oWSGETEMAIL2RESULT:cEmailPass
			cMailServer := oEmail:oWSGETEMAIL2RESULT:cEmailServ
			
			oMServer := tMailManager():New() 
			
			If ( nAt := At(":", cMailServer) ) > 0
				nSMTPPort := Val(Substr(cMailServer, nAt+1, nAt + 2))
				cMailServer := Substr(cMailServer, 1, nAt - 1)
			Endif			

			If  lSSL
				// Usa SSL na conexao
				oMServer:setUseSSL(.T.)
			EndIf			
			If  lTLS
				// Usa TSL na conexao
				oMServer:setUseTLS(.T.)
			EndIf

			oMServer:INIT("", cMailServer, cMailConta, cMailSenha, 0, nSMTPPort)
			
			nErr:= oMServer:smtpConnect()
			
			If ( nErr == 0 )

				If lMailAuth
					
					if nErr <> 0
						Alert("[ERROR]Falha ao conectar: " + oMServer:getErrorString(nErr))
						oMServer:smtpDisconnect()
					Endif
					nErr := oMServer:smtpAuth(cMailConta, cMailSenha)
					If nErr <> 0
						If ( nAt := At("@", cMailConta) ) > 0
							cMailAuth	:= Substr(cMailConta, 1, nAt - 1)
							nErr	:= oMServer:smtpAuth( cMailAuth, cMailSenha )
						Endif					
					EndIf
				EndIf
				
				If nErr == 0								
					
					cBody := "<body><table width=100% border=0 cellspacing=1 cellpadding=1>"
					cBody += "<tr><td colspan=2><font color=#000000 size=2 face='Verdana, Arial, Helvetica, sans-serif'><strong>"+STR0012+"</strong></font></td>" //"Fale Conosco"
					cBody += "<tr><td colspan=2>&nbsp;</td></tr>"  			
					cBody += "<tr><td width=13%><font color=#000000 size=2 face='Verdana, Arial, Helvetica, sans-serif'><strong>"+STR0013+"</strong></font></td>" //"De:"
					cBody += "<td width=87%><font color=#000000 size=2 face='Verdana, Arial, Helvetica, sans-serif'>" + HttpPost->cNome + "</font></td></tr>"
					cBody += "<tr><td valign='top'><font color=#000000 size=2 face='Verdana, Arial, Helvetica, sans-serif'><strong>"+STR0017+"</strong></font></td>" //"E-mail:"
					cBody += "<td><font color=#000000 size=2 face='Verdana, Arial, Helvetica, sans-serif'>" + HttpPost->cEmail + "</font></td></tr>"    		
					cBody += "<tr><td valign='top'><font color=#000000 size=2 face='Verdana, Arial, Helvetica, sans-serif'><strong>"+STR0014+"</strong></font></td>" //"Assunto:"
					cBody += "<td><font color=#000000 size=2 face='Verdana, Arial, Helvetica, sans-serif'>" + HttpPost->cComentario + "</font></td></tr>"    		
					cBody += "</table></body>"
					
					//Apos a conexão, crio o objeto da mensagem
					oMessage := TMailMessage():New()
					//Limpo o objeto
					oMessage:Clear()
					//Populo com os dados de envio
					oMessage:cFrom	:= cMailConta
					oMessage:cTo		:= cMailConta
					oMessage:cSubject	:= STR0012
					oMessage:cBody	:= cBody
					
					If nErr == 0
						//Envio o e-mail
						oMessage:send( oMServer )
						HttpPost->cMsg := STR0015
					Else
						// Desconecta do Servidor e Informa erro se não conseguir desconectar SMTP
						If oMServer:SmtpDisconnect() != 0
							Conout( "Erro ao disconectar do servidor SMTP" )
						EndIf
						cMsgErr:= oMServer:GetErrorString( nErr )
						HttpPost->cMsg := "<br>"+STR0008+ cMsgErr //"Não foi possível enviar o e-mail: "
						Conout( "Erro ao enviar o e-mail"+ cMsgErr )
						EndIf
				Else
					// Desconecta do Servidor e Informa erro da desconexao
					oMServer:smtpDisconnect()
					cMsgErr:= oMServer:GetErrorString( nErr )
					HttpPost->cMsg := "<br>"+STR0008+ cMsgErr //"Não foi possível enviar o e-mail: "
					Conout( "Erro ao enviar o e-mail"+ cMsgErr )
				EndIf			
			Else
				// Desconecta do Servidor e Informa erro da desconexao
				oMServer:smtpDisconnect()
				cMsgErr:= oMServer:GetErrorString( nErr )
				HttpPost->cMsg := "<br>"+STR0008+ cMsgErr //"Não foi possível enviar o e-mail: "
				Conout( "Erro ao enviar o e-mail"+ cMsgErr )			
			EndIf
	      	
	      	RHALERT( STR0009, STR0010, HttpPost->cMsg, "W_PWSRFALE.APW" ) //"Interno"###"Mensagem"	
		EndIf
	
		oMServer:smtpDisconnect()		
	EndIf							
	
	WEB EXTENDED END
Return cHtml


//Monta o Menu
Function GetMnuCandidato( cPrtCode )
	Local nI 	:= 0
	Local nTam 	:= 0
	Local nPos 	:= 0
	Local aTemp := {}
	Local oTemp := NIL
	
	If !Empty( cPrtCode )
		HttpSession->PRT_CODE := cPrtCode
	Endif
	
	HttpSession->_aMENU 	:= {}
	oObj 					:= WSRhMenu():NEW()
	
	WsChgUrl( @oObj, "RhMenu.apw" )
	
	If oObj:PRTHEADER( "LOGINMENU" )
		HttpSession->_MENU_HEADER := oObj:oWSPRTHEADERRESULT:oWSBRWHEADER
	Endif
	
	If !Empty( HttpSession->PRT_CODE )
		oObj:cPORTALCODE := cPrtCode
	
		If oObj:PRTLISTMENU()
			oTemp := oObj:oWSPRTLISTMENURESULT:oWSLOGINMENU
	
			nTam := Len( oTemp )
			aSort( oTemp,,, { |x1, x2| x1:cSUPERIORCODE + x1:cCODE < x2:cSUPERIORCODE + x2:cCODE } )
			
			For nI := 1 To nTam
				If Empty( oTemp[nI]:cSUPERIORCODE )
					If !oTemp[nI]:lMENUISBLOCKED	 //AI8_MSBLQL
						oTemp[nI]:cDESCRIPTION	 := AllTrim( oTemp[nI]:cDESCRIPTION )
						oTemp[nI]:cWEBSERVICE	 := AllTrim( oTemp[nI]:cWEBSERVICE )
	
						AAdd( HttpSession->_aMENU, { oTemp[nI],{} } )
					EndIf
					AAdd( aTemp, {oTemp[nI]:cCODE, oTemp[nI]:lMENUISBLOCKED} )
				ElseIf ( nPos := AScan( aTemp, {|x| x[1] == oTemp[nI]:cSUPERIORCODE} ) ) > 0   //PAI / FILHO
					If !aTemp[nPos,2] .And. !oTemp[nI]:lMENUISBLOCKED
						oTemp[nI]:cPROCEDURECALL 	:= IIF( Empty( oTemp[nI]:cPROCEDURECALL ), "#", AllTrim( oTemp[nI]:CPROCEDURECALL ) )
						oTemp[nI]:cDESCRIPTION		:= AllTrim( oTemp[nI]:cDESCRIPTION )
						oTemp[nI]:cWEBSERVICE		:= AllTrim( oTemp[nI]:cWEBSERVICE )
						
						nPosMenu := AScan(HttpSession->_aMENU, {|x| x[1]:CCODE == oTemp[nI]:cSUPERIORCODE})
						AAdd( HttpSession->_aMENU[nPosMenu][2], oTemp[nI] )
					EndIf
				Else
					conout( STR0016 ) //"Erro: Retorno de WebService invalido"
					Return {}
				Endif
			Next
		Else
			Return {}
		Endif
	Endif
Return HttpSession->_aMENU


/*************************************************************/
Web Function PWSRF3()
	Local cHtml := ""
	
	WEB EXTENDED INIT cHtml
		HttpSession->USR_INFO := {	"MSALPHA", "MSALPHA", "MSALPHA"}
		W_PWSXF3000()	
	WEB EXTENDED END
Return cHtml
