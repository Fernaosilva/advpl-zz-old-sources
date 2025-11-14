#INCLUDE "PROTHEUS.CH"
#INCLUDE "AP5MAIL.CH"
#INCLUDE "BIXDEFS.CH"   
#INCLUDE "BIXLOG.CH"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLogMail
Envia uma email considerando as configurações de Email/Proxy. 

@param cTo			Lista de destinatários separados por ;. 
@param cSubject		Assunto do email. 
@param cMensagem	Corpo de mensagem.
 
@return lOK		Identifica se o email foi enviado. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXLogMail( cTo, cSubject, cMensagem, cAnexo )
	Local cSMTPServer	:= AllTrim( GetMV("MV_RELSERV"))
	Local cLogin     	:= AllTrim( GetMV("MV_RELACNT"))
	Local cPassword		:= AllTrim( GetMV("MV_RELPSW" ))
	Local cMail 		:= AllTrim( GetMV("MV_RELACNT"))
	Local cFrom 		:= AllTrim( GetMV("MV_RELFROM"))
	Local lAuth			:= GetMV("MV_RELAUTH" )
	Local lOK			:= .F. 

	Default cTo			:= ""
	Default cSubject	:= ""
	Default cMensagem	:= ""
	Default cAnexo		:= ""

	//-------------------------------------------------------------------
	// Verifica se o Email/Proxy foi configurado. 
	//-------------------------------------------------------------------		
	If ( ! Empty( cSMTPServer ) .And. ! Empty( cMail ) .And. ! Empty( cLogin )  )
		//-------------------------------------------------------------------
		// Conecta no servidor SMTP
		//-------------------------------------------------------------------
		CONNECT SMTP SERVER cSMTPServer ACCOUNT cLogin PASSWORD cPassword RESULT lOk

		//-------------------------------------------------------------------
		// Verifica se o servidor requer autenticação. 
		//-------------------------------------------------------------------
		If ( lOk )
			If ( lAuth )
				lOk := MailAuth( cLogin, cPassword )
			EndIf
		EndIf

		//-------------------------------------------------------------------
		// Identifica a conta do remetente.
		//-------------------------------------------------------------------
		If ( Empty( cFrom ) ) 
			cFrom := cMail
		EndIf

		//-------------------------------------------------------------------
		// Envia o e-mail.
		//-------------------------------------------------------------------
		If ( lOk )
			SEND MAIL FROM cFrom TO cTo SUBJECT cSubject BODY cMensagem ATTACHMENT cAnexo RESULT lOk
		EndIf

		//-------------------------------------------------------------------
		// Verifica se ocorreu erro no envio.
		//-------------------------------------------------------------------	
		If ! ( lOk )
			BIXSysOut("BIXLOG", STR0032, EXT_ST_ERROR) //"O email não pode ser enviado"
		EndIf

		//-------------------------------------------------------------------
		// Disconecta do servidor SMTP.
		//-------------------------------------------------------------------	
		DISCONNECT SMTP SERVER
	Else
		BIXSysOut("BIXLOG", STR0033 + cEmpAnt, EXT_ST_ERROR) //"Email/Proxy não configurado para empresa "
	EndIf
Return lOk

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLogManMail
Esta função é responsável por gerenciar os e-mails que serão enviados. ela
será responsável por direcionar a opção de envio ( se é de origem erro, cancelada,
finalizada etc.)

@Param nTipo Numérico Recebe o tipo de origem: (0: Gerar relatório; 2: Erro; 3: Finalizada 4: Cancelada)
@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXLogManMail( nTipo, cMail, cReport ) 
	Local cBody 	  := ""
	Local cSubject	  := ""
	Local cTo		  := ""
	Local cAttachment := ""

	Default nTipo 	  := 0
	Default cMail	  := ""
	Default cReport	  := ""

	Do Case
		Case nTipo == 0
			//-------------------------------------------------------------------
			// Verifica se algum email foi informado.
			//-------------------------------------------------------------------
			If ( ! Empty( cMail ) )
				//-------------------------------------------------------------------
				// Monta o assunto. 
				//-------------------------------------------------------------------
				cSubject 	:= STR0052 // "Relatório do Log de Extração"
				
				//-------------------------------------------------------------------
				// Monta o corpo. 
				//-------------------------------------------------------------------
				cBody	 	+= STR0060 + ",<br><br>" // "Prezado(s)"
				cBody		+= STR0061 + "<br><br>" // "Segue em anexo Relatório do LOG DE EXTRAÇÃO." 			 
				cBody		+= "<b>" + STR0062 + "</b>" + cBIStr( Date() ) + "<br>" // "Data da geração:" 
				cBody		+= "<b>" + STR0063 + "</b>" + cBIStr( Time() ) // "Hora da geração:"
				
				//-------------------------------------------------------------------
				// Envia o email. 
				//-------------------------------------------------------------------
				If( BIXLogMail( cMail, cSubject, cBody, cReport ) )
					MsgInfo(STR0064, STR0065) // "E-mail Enviado com sucesso." ### "Sucesso"
				Else
					MsgInfo(STR0032) //"O email não pode ser enviado" 
				EndIf
				//-------------------------------------------------------------------
				// Remove o arquivo de relatório do LOG.
				//-------------------------------------------------------------------
				FErase( cReport )
			EndIf
		Case nTipo == EXT_ST_ERROR
			If ( BIXLogCfgGet( "CONFIG_ALERT", "L" ) )
				cTo := BIXLogCfgGet( "CONFIG_EMAIL", "C" )

				//-------------------------------------------------------------------
				// Verifica se algum email foi informado.
				//-------------------------------------------------------------------
				If ! ( Empty( cTo ) )
					//-------------------------------------------------------------------
					// Monta o assunto.
					//-------------------------------------------------------------------
					cSubject 	:= STR0028 + HVZ->HVZ_ENTITY + " - " + BIXGetEntName( HVZ->HVZ_ENTITY ) //"TOTVS Protheus - Erro de extração: "

					//-------------------------------------------------------------------
					// Monta o corpo.
					//-------------------------------------------------------------------
					cBody		:= StrTran( HVZ->HVZ_MEMO, Chr(10), "<br>" )
					
					//-------------------------------------------------------------------
					// Monta o anexo. 
					//-------------------------------------------------------------------
					cAttachment := BIXLogRpt( )

					//-------------------------------------------------------------------
					// Envia o email. 
					//-------------------------------------------------------------------	
					If ( BIXLogMail( cTo, cSubject, cBody, cAttachment ) )
						BIXSysOut("BIXLogManMail", STR0064, INFO) // "E-mail Enviado com sucesso." ### "Sucesso"
					Else
						BIXSysOut("BIXLogManMail", STR0032, EXT_ST_ERROR) //"O email não pode ser enviado"
					EndIf
					
					//-------------------------------------------------------------------
					// Remove o arquivo de relatório do LOG.
					//-------------------------------------------------------------------
					FErase( cAttachment )
				EndIf 
			EndIf
		Case nTipo == EXT_ST_FINISH
			//-------------------------------------------------------------------
			// Enviar e-mail quando finalizar a extração ?
			//-------------------------------------------------------------------
			If ( BIXLogCfgGet( "CONFIG_FINISH"	, "L" ) )					
				cTo := BIXLogCfgGet( "CONFIG_EMAIL", "C" )
	
				If ! ( Empty( cTo ) )
					//-------------------------------------------------------------------
					// Monta o assunto. 
					//-------------------------------------------------------------------
					cSubject 	:= STR0071 + " (" + cEmpAnt + "/" + cFilAnt + ")" // "Processo de Extração Finalizado"
					
					//-------------------------------------------------------------------
					// Monta o corpo. 
					//-------------------------------------------------------------------
					cBody		+= STR0072 + " <br><br>" // "O Processo de extração foi finalizado com sucesso."
					cBody		+= "<b>" + STR0007 + ": </b>" + HVY->HVY_EMPFIL + "<br />
					cBody		+= "<b>" + STR0011 + ": </b>" + BIXDifTime( HVY->HVY_STARTD, HVY->HVY_STARTH, HVY->HVY_FINISD,  HVY->HVY_FINISH ) + "<br />
					cBody		+= "<b>" + STR0009 + ": </b>" + DToC( HVY->HVY_STARTD ) + " " + HVY->HVY_STARTH + "<br />
					cBody		+= "<b>" + STR0010 + ": </b>" + DToC( HVY->HVY_FINISD ) + " " + HVY->HVY_FINISH +" <br />
					cBody		+= "<b>" + STR0008 + ": </b>" + HVY->HVY_PROFIL +" <br />
	
					//-------------------------------------------------------------------
					// Monta o anexo. 
					//-------------------------------------------------------------------
					cAttachment := BIXLogRpt( )
	
					//-------------------------------------------------------------------
					// Envia o email. 
					//-------------------------------------------------------------------	
					If ( BIXLogMail( cTo, cSubject, cBody, cAttachment ) )
						BIXSysOut("BIXLogManMail", STR0064, INFO) // "E-mail Enviado com sucesso." ### "Sucesso"
					Else
						BIXSysOut("BIXLogManMail", STR0032, EXT_ST_ERROR) //"O email não pode ser enviado"
					EndIf
					
					//-------------------------------------------------------------------
					// Remove o arquivo de relatório do LOG.
					//-------------------------------------------------------------------
					FErase( cAttachment )
				Else
					BIXSysOut("BIXLogManMail", STR0073, INFO) // "Destinatários não informados nas configurações do LOG"
				EndIf 
			EndIf
		Case nTipo == EXT_ST_CANCEL
			//-------------------------------------------------------------------
			// Enviar e-mail quando cancelar a extração?
			//-------------------------------------------------------------------
			If ( BIXLogCfgGet( "CONFIG_CANCEL"	, "L" ) )
				cTo := BIXLogCfgGet( "CONFIG_EMAIL", "C" )
	
				If ! ( Empty( cTo ) )
					//-------------------------------------------------------------------
					// Monta o assunto. 
					//-------------------------------------------------------------------
					cSubject 	:= STR0076 // "Processo de Extração Cancelado"
					
					//-------------------------------------------------------------------
					// Monta o corpo. 
					//-------------------------------------------------------------------
					cBody		+= STR0077 + " <br><br>" // "O Processo de extração foi marcado como cancelado."
					cBody		+= "<b>" + STR0007 + ": </b>" + HVY->HVY_EMPFIL + "<br />"
					cBody		+= "<b>" + STR0009 + ": </b>" + DToC( HVY->HVY_STARTD ) + " " + HVY->HVY_STARTH + " <br />" 
					cBody		+= "<b>" + STR0078 + ": </b>" + DToC( HVY->HVY_FINISD ) + " " + HVY->HVY_FINISH + " <br />" //  Cancelada no dia
					cBody		+= "<b>" + STR0008 + ": </b>" + HVY->HVY_PROFIL +" <br />"
					
					//-------------------------------------------------------------------
					// Monta o anexo. 
					//-------------------------------------------------------------------
					cAttachment := BIXLogRpt( )

					//-------------------------------------------------------------------
					// Envia o email. 
					//-------------------------------------------------------------------	
					If ( BIXLogMail( cTo, cSubject, cBody, cAttachment ) )
						BIXSysOut("BIXLogManMail", STR0064, INFO) // "E-mail Enviado com sucesso." ### "Sucesso"
					Else
						BIXSysOut("BIXLogManMail", STR0032, EXT_ST_ERROR) //"O email não pode ser enviado"
					EndIf
					
					//-------------------------------------------------------------------
					// Remove o arquivo de relatório do LOG.
					//-------------------------------------------------------------------
					FErase( cAttachment )
				Else
					BIXSysOut("BIXLogAdd", STR0073, INFO) //"Destinatários não informados nas configurações do LOG"
				EndIf
			EndIf
	EndCase
Return
