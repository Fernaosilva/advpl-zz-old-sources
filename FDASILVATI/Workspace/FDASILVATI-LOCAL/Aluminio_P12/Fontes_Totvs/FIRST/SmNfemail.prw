#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"
#INCLUDE "ERROR.CH"

WSRESTFUL NfeMail DESCRIPTION "Parâmetros de configuração de e-mail" PATH "/first/api/v1/NfeMail" MODULE "004" 

WSDATA idUrlParam as string

WSMETHOD POST DESCRIPTION "Parâmetros de configuração de e-mail" PATH "";
		PRODUCES APPLICATION_JSON

WSMETHOD GET DESCRIPTION "Parâmetros de configuração de e-mail" PATH "";
		PRODUCES APPLICATION_JSON

END WSRESTFUL

WSMETHOD POST WSSERVICE NfeMail

Return SmActionREST(self, "invoice", {|| SmNfeMail(1) }, .T.)

WSMETHOD GET WSSERVICE NfeMail

Return SmActionREST(self, "invoice", {|| SmNfeMail(2) }, .F.)

/*/{Protheus.doc} SmNfeMail
Envia o arquivo de certificado para o WS do TSS

@author Claudio Donizete
@since 26/10/2015
@version 1.0 
/*/
Static Function SmNfeMail(nReq)
Local oWS
Local cResult
Local cIdEnt   := ""
Local cURL     := PadR(GetMV("MV_SPEDURL"),250) 
Local lRet	   := .T.
Local oDados    

cIdEnt := AllTrim(GetIdEnt())

BEGIN SEQUENCE
	
	If nReq == 1

		oDados     := If(Type("__xDados") <> "U", __xDados, SmRestContent())
		cServer := oDados[#"SMTPServer"]
		cLogin	:= oDados[#"emailLogin"]
		cSenha	:= oDados[#"password"]
		cFrom	:= oDados[#"emailAccount"]
		lAuth	:= Val(cValToChar(oDados[#"authentication"]))==1	 
		cAdmin	:= oDados[#"emailNotificationAccount"]
		lSsl	:= Val(cValToChar(oDados[#"useSecureConnectionSSL"]))==1
		lTls	:= Val(cValToChar(oDados[#"useSecureConnectionTLS"]))==1
		lDANFE  := Val(cValToChar(oDados[#"sendDanfeEmail"]))==1
		
		DEFAULT lAuth      := .F.
		DEFAULT cLogin := ""             
		DEFAULT lTLS   := .F.
		DEFAULT lDANFE := .F. 
		
		If Empty(cUrl)
			cUrl := PadR("http://localhost:8080/",250)
		EndIf
		
		// Não será configurada a conta POP
		If !lAuth .Or. (!Empty(AllTrim(cLogin)) .And. !Empty(AllTrim(cSenha)))
			
			If !Empty(AllTrim(cServer))			
				If !Empty(cIdEnt)
					oWs:= SmWSNFeConfig():New()
					If oWs:CfgSMTPMail(@cResult, @cServer, @cLogin, @cSenha, @cFrom, @lAuth, @cAdmin, lSSL, lTLS)
						
						cJson := ' { "message": "Configuração efetuada com sucesso", '
						cJson += ' "result": "' + cResult +  '"'
						
						If !oWS:CfgParamSPED(IIF(lDANFE, "1", "0"))
							cJson += ', "DANFEConfiguration": "Houve um erro ao tentar configurar o envio do DANFE por e-mail."'
						Endif
						// Essa propriedade oWS:oWs:cNFEDISTRDANFE só é alimentada na configuração dos parâmetros SPED pelo método CfgParamSPED
						// será utilizada no GET. A saida seria gravar esse parâmetro no SX6 do First
						conOut("oWS:oWs:cNFEDISTRDANFE="+oWS:oWs:cNFEDISTRDANFE) 
						//PutMv("MV_DFEMAIL",If(!Empty(oWS:oWs:cNFEDISTRDANFE),oWS:oWs:cNFEDISTRDANFE,"0"))
						cJson += ' }'
						
					Else
						lRet := .F.
						Help(2, "SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),"")
					EndIf
				Else
					lRet := .F.
					Help(2, "SPED","Entidade não encontrada","")
				EndIf
			Else
				Help(2, "SPED","Dados não foram informados","")
				lRet := .F.
			EndIf
		EndIf
	Else
		oWs:= WsSpedCfgNFe():New()
		oWs:cUSERTOKEN      := "TOTVS"
		oWs:cID_ENT         := cIdEnt
		oWS:_URL            := AllTrim(cURL)+"/SPEDCFGNFe.apw"
		If oWs:GetSMTPMail()
			DEFAULT oWS:oWSGETSMTPMAILRESULT:cMailAdmin := ""
			cJson := '{ '
			cJson += ' "SMTPServer": ' + SmTrimJson(oWS:oWSGETSMTPMAILRESULT:cMAILSERVER) + ','
			cJson += ' "emailLogin": ' + SmTrimJson(oWS:oWSGETSMTPMAILRESULT:cLOGINACCOUNT) +','
			cJson += ' "password": "**************",'  // oWS:oWSGETSMTPMAILRESULT:cMAILPASSWORD 
			cJson += ' "emailAccount": ' + SmTrimJson(oWS:oWSGETSMTPMAILRESULT:cMAILACCOUNT) + ','
			cJson += ' "authentication": ' + SmTrimJson(IIF(oWS:oWSGETSMTPMAILRESULT:lAUTHENTICATIONREQUERED,"1","0")) +  ','
			cJson += ' "emailNotificationAccount": ' +SmTrimJson(oWS:oWSGETSMTPMAILRESULT:cMailAdmin)  +   ','
			cJson += ' "useSecureConnectionSSL": "' + If(oWS:oWSGETSMTPMAILRESULT:lSSL,"1","0")+  '",'
			cJson += ' "useSecureConnectionTLS": "' + If(oWS:oWSGETSMTPMAILRESULT:lTLS,"1","0")+  '",'
			cJson += ' "sendDanfeEmail": "' + If(!Empty(oWS:cNFEDistrDANFE /*GetDanfeEmail() */ ), oWS:cNFEDistrDANFE /*GetDanfeEmail()*/ , "0") + '"' 	
			cJson += ' }'
		Else
			lRet := .F.
			Help(2, "SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),"")
		EndIf
	Endif
	If lRet
		ConOut(cJson)
		SmRestResponse(cJson)
	Endif
RECOVER 
	
		// Seta Flag informando que houve Erro
		Help(2, "SPED","Erro não identificado durante a configuração do SMTP","Verifique os parâmetros enviados") 
		lRet := .F. 
			
END SEQUENCE	
	
Return lRet

Static Function GetDanfeEmail
Return GetMv("MV_DFEMAIL",,"0")