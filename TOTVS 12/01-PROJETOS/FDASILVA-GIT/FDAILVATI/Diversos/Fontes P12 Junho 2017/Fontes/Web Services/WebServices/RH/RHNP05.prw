#INCLUDE "TOTVS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "RESTFUL.CH"

Static cSecrectHR := "mobhr2017protheusdatasulrm"

WSRESTFUL Auth DESCRIPTION "Autenticação"

WSDATA userId		As String Optional
WSDATA password		As String Optional

WSMETHOD POST DESCRIPTION "POST"  WSSYNTAX  "/auth/login | /auth/logout'

END WSRESTFUL

WSMETHOD POST WSSERVICE Auth

Local cJsonObj 	 	:= "JsonObject():New()"
Local oItemData	 	:= &cJsonObj
Local oItem		 	:= &cJsonObj
Local aMessages		:= {}
Local cBody			:= ""
Local cJson			:= ""
Local lRetorno		:= .T.
Local oMsgReturn	:= &cJsonObj
Local lSetCookie	:= .F.
Local cAccessHR		:= ""
Local cRedirect		:= ""
Local aValueCookie  := {}
Local cUser			:= ""
Local cPassword		:= ""
Local nLenParms	 	:= Len(::aURLParms)
Local cKilledCookie := ""
Local aRet			:= {}
Local cMatValid		:= ""
Local cBranchVld

DEFAULT userId 		:= ""
DEFAULT password	:= ""

// - Por por padrão todo objeto tem
// - data: contendo a estrutura do JSON
// - messages: para determinados avisos
// - length: informativo sobre o tamanho.

cBody := ::GetContent()

If nLenParms >= 1 .And. Lower(::aURLParms[1]) == "login"
	If !Empty(cBody)
	
		// ----------------------------------------------------------------------------------------------
		// - O Front-End envia o corpo da requisição em
		// - FORMDATA, EX: "user=user&password=password&redirectUrl=http://localhost:8084/T1/rest"
		// - E assim decodificamos essa URL para devolver os valores separados;
		// - USER=USER; PASSWORD=PASSWORD; REDIRECTURL=http://localhost:8084/T1/rest
		// ----------------------------------------------------------------------------------------------
		aValueCookie := DecodeURL(cBody)
		
		If Len(aValueCookie) >= 3
			cUser 	  := aValueCookie[1]
			cPassword := aValueCookie[2]
			cRedirect := aValueCookie[3]
		EndIf
		
		// -----------------------------------------------------
		// - Persiste o acesso do usuário - PRTLOGIN WSPORTAL01|
		// -----------------------------------------------------
		UnifiedLoginRH(@lRetorno,cUser,cPassword,"2","",.T.)
		
		If lRetorno
			// ---------------------------------------
			// - Após validar o usuário e senha;
			// - Posiciona na RD0, captura as 
			// - Matrículas que o usuário tem acesso;
			// - E provisóriamente loga com a Primeira
			// ---------------------------------------
			lSetCookie := SetCookieHR(cUser, @aRet)
			
			If lSetCookie
				If Len(aRet) >= 1
					cMatValid  := aRet[1][1]
					cBranchVld := aRet[1][3]
				EndIf
				
				// -------------------------------------------
				// - cAccessHR - Variável que será utilizada
				// - Como COOKIE de ACESSO.
				// - SetHeader - Efetua a gravação do Cookie
				// - Em AES ENCRYPT e BASE64.
				// -------------------------------------------
				cAccessHR :=  cMatValid+"|"+cUser+"|"+RD0->RD0_CODIGO+"|"+DtoS(dDataBase)+"|"+cBranchVld
				::SetHeader('Set-Cookie', 'PROTHCUR=' + Encode64(FWAES_Encrypt(cAccessHR, cSecrectHR)) + ";PATH=/")
				
				oMsgReturn["type"]   := "success"
				oMsgReturn["code"]   := "200"
				oMsgReturn["detail"] := EncodeUTF8("Usuário autenticado")

			EndIf
		Else
		
			cRedirect += "auth-error.html"
			oMsgReturn["type"]   := "error"
			oMsgReturn["code"]   := "503"
			oMsgReturn["detail"] := EncodeUTF8("Usuário não autenticado")
		EndIf
		
		/*
		If oItemData:FromJson(cBody)
			cRedirect := oItemData["redirectUrl"]
			UnifiedLoginRH(@lRetorno,oItemData["user"],oItemData["password"],"2","",.T.)
			
			If lRetorno 
				
				lSetCookie := SetCookieHR(oItemData["user"])
				If lSetCookie
					cAccessHR := SRA->RA_MAT+"|"+oItemData["user"]+"|"+"|"+RD0->RD0_CODIGO+"|"+DtoS(dDataBase)
					::SetHeader('Set-Cookie', 'PROTHCUR=' + Encode64(FWAES_Encrypt(cAccessHR, cSecrectHR)))
				EndIf
				oMsgReturn["type"]   := "success"
				oMsgReturn["code"]   := "200"
				oMsgReturn["detail"] := EncodeUTF8("Usuário autenticado")
			Else
			
				oMsgReturn["type"]   := "error"
				oMsgReturn["code"]   := "503"
				oMsgReturn["detail"] := EncodeUTF8("Usuário não autenticado")
			EndIf
	
		EndIf
		*/
		
		Aadd(aMessages, oMsgReturn)

		oItem["data"] 		  := oItemData
		oItem["messages"] 	  := aMessages
		oItem["length"]   	  := 1 
		
		cJson := '<html><head><title>Moved</title></head><body><script type="text/javascript">window.location="'+cRedirect+'";</script></body></html>'
				
		::SetResponse(cJson)
	EndIf
ElseIf nLenParms >= 1 .And. ::aURLParms[1] == "logout"
	
	// ------------------------------
	// - No Logout matamos o COOKIE
	// - PROTHCUR.
	// ------------------------------
	oItemData["redirect"] := "logout.html"
	::SetHeader('Set-Cookie', 'PROTHCUR=')
	cKilledCookie := ::GetHeader('Cookie')
	
	If ValType(cKilledCookie) == "U" .Or. Len(cKilledCookie) == 9 
	
		oMsgReturn["type"]   := "success"
		oMsgReturn["code"]   := "200"
		oMsgReturn["detail"] := EncodeUTF8("Usuário deslogado")
		
		oItem["data"] 		  := oItemData
		
	Else
		oMsgReturn["type"]   := "error"
		oMsgReturn["code"]   := "503"
		oMsgReturn["detail"] := EncodeUTF8("Não foi possível encerrar a Sessão.")
		
		oItem["data"] 		  := oItemData
	EndIf
	
	Aadd(aMessages, oMsgReturn)
	
	oItem["messages"] 	  := aMessages
	oItem["length"]   	  := 1
	
	cJson :=  FWJsonSerialize(oItem, .F., .F., .T.)
	::SetResponse(cJson)
EndIf

Return(.T.) 


/*/{Protheus.doc} SetCookieHR
- Obtém o acesso a RD0 e alimenta o array aRET com as matrículas do usuário logado.

@author:	Matheus Bizutti
/*/
Function SetCookieHR(cRD0Login,aRet)

Local cAlias 	:= "RD0"
Local cRD0Cod	:= ""
Local lIsValid  := .F.
Local nRd0Recno := 0
Local nInd	 	:= 1
Local lRet		:= .F.

Default cRD0Login := ""
Default aRet      := {}

DbSelectArea( (cAlias) )
(cAlias)->( DbSetOrder(nInd) )

// - Verifica se o colaborador esta incluso como um participante RD0 - Participantes
// - Tenta com RD0_LOGIN e RD0_CODIGO
If (cAlias)->( DbSeek( xFilial("RD0") + Alltrim(cRD0Login)) ) 
	
	cRD0Cod := (cAlias)->RD0_CODIGO
	nRd0Recno := (cAlias)->( Recno() )
	
	lIsValid := .T.
	
Else

	(cAlias)->( DbSetOrder(10) )
	
	If (cAlias)->( DbSeek( xFilial("RD0") + Alltrim(cRD0Login)) )
	
		cRD0Cod := (cAlias)->RD0_CODIGO
		nRd0Recno := (cAlias)->( Recno() )
	
		lIsValid := .T.
		
	EndIf
	
EndIf

// - Verifica se existe o arquivo de relacionamento
// - Efetua o posicionamento no funcionário (SRA)
If BldArrRdZRel() .And. lIsValid 

	If MatParticipant(cRD0Login, aRet, .T.)//RdzExisteRel( "SRA" , cRD0Cod , cEmpAnt , "D MG 02 " , .T. )
		lRet := .T.
	EndIf
	
EndIf

Return(lRet)

/*/{Protheus.doc} GetRegisterHR
- Lê a Matrícula do USUÁRIO GRAVADO NO COOKIE PROTHCUR.

@author:	Matheus Bizutti
/*/
Function GetRegisterHR(cCookie)
	Local aHeader := {}
	Default cCookie := ''
	aHeader := LoadCookieHR(cCookie)
Return(aHeader[1])

/*/{Protheus.doc} GetLoginHR
- Lê o LOGIN ( RD0_LOGIN ) do USUÁRIO GRAVADO NO COOKIE PROTHCUR.

@author:	Matheus Bizutti
/*/
Function GetLoginHR(cCookie)
	Local aHeader := {}
	Default cCookie := ''
	aHeader := LoadCookieHR(cCookie)
Return(aHeader[2])

/*/{Protheus.doc} GetLoginHR
- Lê o código ( RD0_CODIGO ) do USUÁRIO GRAVADO NO COOKIE PROTHCUR.

@author:	Matheus Bizutti
/*/
Function GetCODHR(cCookie)
	Local aHeader := {}
	Default cCookie := ''
	aHeader := LoadCookieHR(cCookie)
Return(aHeader[3])

/*/{Protheus.doc} GetLoginHR
- Lê a filial ( RDZ - RELACIONAMENTO ) do USUÁRIO GRAVADO NO COOKIE PROTHCUR.

@author:	Matheus Bizutti
/*/
Function GetBranch(cCookie)
	Local aHeader := {}
	Default cCookie := ''
	aHeader := LoadCookieHR(cCookie)
Return(aHeader[5])

/*/{Protheus.doc} GetLoginHR
- Lê o COOKIE PROTHCUR e separa por posições os valores do mesmo.

@author:	Matheus Bizutti
/*/
Function LoadCookieHR(cCookies)

Local aCookies := StrTokArr(cCookies, ";")
Local nX	   := 0
Local cCookie  := ""
Local cCookieHR := ""
Local aCookieHR := {}

For nX := 1 to Len(aCookies)

	cCookie := AllTrim(aCookies[nX])
	If Upper(SubStr(cCookie, 1, 8)) == "PROTHCUR"
		cCookieHR := SubStr(cCookie, 10, len(cCookie))
		cCookieHR := FWAES_Decrypt(Decode64(cCookieHR), cSecrectHR)
		aCookieHR := StrTokArr(cCookieHR,"|")
		Exit
	EndIf

Next nX

Return(aCookieHR)

/*/{Protheus.doc} DecodeURL
- DECODE do corpo da requisição de Login que vem no FORMDATA FORMAT.

@author:	Matheus Bizutti
/*/
Function DecodeURL(cBody)

Local cURLDecode := ""
Local cUser		 := ""
Local cPw		 := ""
Local aPars 	 := {}
Local nX	     := 0
Local aKeyValue  := {}
Local cKey		 := ""
Local aReturn    := {}

Default cBody := ""

aPars := StrTokArr(cBody, "&")

For nX := 1 To Len(aPars)
	aKeyValue := StrTokArr(aPars[nX], "=")
	If aKeyValue[1] == "user"
		cUser := aKeyValue[2]
		cUser := StrTran(cUser, "+", "")
	ElseIf	aKeyValue[1] == "password"
	 	cPw := aKeyValue[2]
	ElseIf	aKeyValue[1] == "redirectUrl"
		cURLDecode := StrTran( aKeyValue[2], "%3A", ":" )
		cURLDecode := StrTran( cURLDecode, "%2F", "/" )
	EndIf
Next nX

cKey := cUser + "|" + cPw + "|" + cURLDecode
aReturn := StrTokArr(cKey, "|")

Return(aReturn)