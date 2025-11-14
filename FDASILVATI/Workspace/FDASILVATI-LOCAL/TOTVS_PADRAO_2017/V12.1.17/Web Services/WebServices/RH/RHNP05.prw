#INCLUDE "TOTVS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "RESTFUL.CH"

#INCLUDE "RHNP.CH"

Function RHNP05()
Return .T.

WSRESTFUL Auth DESCRIPTION STR0041 //"Autenticações"

WSDATA userId		As String Optional
WSDATA password	As String Optional

WSMETHOD POST DESCRIPTION "POST"  WSSYNTAX  "/auth/login | /auth/logout'

END WSRESTFUL

WSMETHOD POST WSSERVICE Auth

Local cJsonObj 	 	:= "JsonObject():New()"
Local oItemData	 	:= &cJsonObj
Local oItem		 	:= &cJsonObj
Local aMessages		:= {}
Local cBody			:= ""
Local cJson			:= ""
Local lRet				:= .T.
Local oMsgReturn		:= &cJsonObj
Local lSetAccess		:= .F.
Local cRedirect		:= ""
Local aValueCookie  	:= {}
Local cUser			:= ""
Local cPassword		:= ""
Local nLenParms	 	:= Len(::aURLParms)
Local aRet				:= {}
Local cMatValid		:= ""
Local cBranchVld		:= ""
Local cToken			:= ""
Local cKey				:= ""
Local cRestPort		:= ""
Local cUserID        := ""
Local cRestFault		:= ""
Local lIsWeb			:= .F.
Local nPos		    	:= 0
Local cString			:= ""

DEFAULT ::userId 		:= ""
DEFAULT ::password	:= ""

// - Por por padrão todo objeto tem
// - data: contendo a estrutura do JSON
// - messages: para determinados avisos
// - length: informativo sobre o tamanho.

::SetHeader('Access-Control-Allow-Credentials' , "true")


If nLenParms >= 1 .And. Lower(::aURLParms[1]) == "login"
	conout("")
	conout(EncodeUTF8(">>>>>>>>>>>>>>>>>>>>>>>>>>>"))
	conout(EncodeUTF8(">>> MeuRH Autentication >>>"))

	cBody := Encode64(::GetContent())

	If !Empty(cBody)
	
		// ----------------------------------------------------------------------------------------------
		// - O Front-End envia o corpo da requisição em
		// - FORMDATA, EX: "user=user&password=password&redirectUrl=http://localhost:8084/T1/rest"
		// - E assim decodificamos essa URL para devolver os valores separados;
		// - USER=USER; PASSWORD=PASSWORD; REDIRECTURL=http://localhost:8084/T1/?restPort=9103
		// ----------------------------------------------------------------------------------------------
		aValueCookie := DecodeURL(Decode64(cBody))

		If Len(aValueCookie) >= 3
			cUser 	   := aValueCookie[1]
			cPassword := aValueCookie[2]
			cRedirect := aValueCookie[3]

           // -----------------------------------------------------
           // - Persiste o acesso do usuário - PRTLOGIN WSPORTAL01|
           // -----------------------------------------------------
           UnifiedLoginRH(@lRet,cUser,cPassword,"2","",.T.,,,@cRestFault)
       Else
           lRet       := .F.
           cRestFault := EncodeUTF8(STR0042) //"user/password/redirect não localizados na requisição" 
		EndIf

		
		If lRet
			// ---------------------------------------
			// - Após validar o usuário e senha;
			// - Posiciona na RD0, captura as 
			// - Matrículas que o usuário tem acesso;
			// - E provisóriamente loga com a Primeira
			// ---------------------------------------
			lSetAccess := GetAccessEmployee(cUser, @aRet, lRet)
			
			If lSetAccess
				If Len(aRet) >= 1
					nPos := Ascan(aRet,{|x| !(x[10] $ "30/31")}) 
					If nPos > 0
						cMatValid  := aRet[nPos][1]
						cBranchVld := aRet[nPos][3]
					Else
						cMatValid  := aRet[1][1]
						cBranchVld := aRet[1][3]
					EndIf 
				EndIf
				
				cKey   := cMatValid+"|"+cUser+"|"+RD0->RD0_CODIGO+"|"+DtoS(dDataBase)+"|"+cBranchVld

              cUserID := GetConfig("RESTCONFIG","userId", "")
              If empty(cUserID) //nova pesquisa em virtude da atualização do appWebWizard
                cUserID := GetConfig("HTTPREST","userId", "")
              EndIf  
				
				cToken := FwJWT2Bear(cUserID,{"payments/","payment/","data/","team/", "request/", "timesheet/", "/team/", "setting/"},Date(),Seconds() + Val(GetConfig("RESTCONFIG","RefreshTokenTimeout", 600)),Nil,Nil,{ {"key",cKey} })
				
				cRestPort := GetConfig("RESTCONFIG","restPort", "")
              If empty(cRestPort) //nova pesquisa em virtude da atualização do appWebWizard
                cRestPort := GetConfig("HTTPREST","Port", "")
              EndIf  
				
				If 'restPort' $ cRedirect 
					cRedirect := StrTran( cRedirect, "?restPort", "" )
				Else
					lIsWeb	:= .T.
				EndIf
								
				::SetHeader('Set-Authorization', 'Bearer ' + cToken)
				
				oMsgReturn["type"]   := "success"
				oMsgReturn["code"]   := "200"
				oMsgReturn["detail"] := EncodeUTF8(STR0001) //"Usuário autenticado"

				conout(EncodeUTF8(STR0043 +cUser +' - ' +cBranchVld +cMatValid)) //">>> usuario autenticado: "
          Else
				cRestFault := EncodeUTF8(STR0044) //"login realizado, mas matricula não localizada!"
				conout(EncodeUTF8(STR0044 +cUser))

				cRedirect += "auth-error.html"
				oMsgReturn["type"]   := "error"
				oMsgReturn["code"]   := "500"
				oMsgReturn["detail"] := EncodeUTF8(STR0045 +cUser) //"Nenhuma matricula localizada para o usuario: "
			EndIf
		Else
			conout(EncodeUTF8(STR0046 +cUser +' - ' +cRestFault)) //">>> usuario nao autenticado: "
	       		
			cRedirect += "auth-error.html"
			oMsgReturn["type"]   := "error"
			oMsgReturn["code"]   := "500"
			oMsgReturn["detail"] := EncodeUTF8(cRestFault)
		EndIf
				
		Aadd(aMessages, oMsgReturn)

		oItem["data"] 		  := oItemData
		oItem["messages"] 	  := aMessages
		oItem["length"]   	  := 1 
	
		If !lIsWeb
			cString   := Right(cRedirect, 1)
			cRedirect := Iif(cString != "/", cRedirect + "/",cRedirect)
		EndIf

		If lIsWeb
			cJson := '<html><head><title>Moved</title></head><body><script type="text/javascript">window.location="'+cRedirect+'?token=' + cToken + '&restPort=' + Alltrim(cRestPort) + '";</script></body></html>'
		Else
			cJson := cRedirect+'?token=' + cToken + '&restPort=' + Alltrim(cRestPort)
		EndIf
				
		::SetResponse(cJson)

		conout(EncodeUTF8(">>>>>>>>>>>>>>>>>>>>>>>>>>>"))
		conout("")	
	EndIf
ElseIf nLenParms >= 1 .And. ::aURLParms[1] == "logout"

	// ---------------------------------
	// - Elimina o Bearer authorization
	// ---------------------------------
	oItemData["redirect"] := "logout.html"
	::SetHeader('Set-Authorization', '=')
	
	oMsgReturn["type"]   := "success"
	oMsgReturn["code"]   := "200"
	oMsgReturn["detail"] := EncodeUTF8(STR0002) //"Usuário deslogado"
	oItem["data"] 		:= oItemData
	Aadd(aMessages, oMsgReturn)
	
	oItem["messages"] 	:= aMessages
	oItem["length"]   	:= 1
	
	cJson :=  FWJsonSerialize(oItem, .F., .F., .T.)
	::SetResponse(cJson)
EndIf

Return(.T.) 