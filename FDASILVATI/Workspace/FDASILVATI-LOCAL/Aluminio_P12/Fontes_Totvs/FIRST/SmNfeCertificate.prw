#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

WSRESTFUL NfeCertificate DESCRIPTION "Atualiza o certificado digital" PATH "/first/api/v1/NfeCertificate" MODULE "004" 

WSDATA idUrlParam as string

WSMETHOD GET DESCRIPTION "Retorna informações do certificado digital" PATH "";
		PRODUCES APPLICATION_JSON

WSMETHOD POST DESCRIPTION "Atualiza o certificado digital" PATH "";
		PRODUCES APPLICATION_JSON

END WSRESTFUL

/*
{
	"type": "1" (PEM), "2" (PFX)
	"certificate": "base64 do cert"
	"key": "SE type = 1, chave do cert"
	"password": "password do cert"
}
*/
WSMETHOD GET WSSERVICE NfeCertificate
Local lRet := .T.
Local cIdent
Local cResponse
Local cRespTSS
Local oJson
Local oWS

TRY
	cIdEnt := GetIdEnt(.F.)
	If Empty(cIdEnt)
		cResponse := SetTSSCert(.T.)
		If !Empty(cResponse)
			oJson := SmGetJsonObj(cResponse)
		Endif
	Else
		cResponse := SmSysGet("NFECERT" + cIdEnt)
		If !Empty(cResponse)
			oJson := SmGetJsonObj(cResponse)
		EndIf
	
		If Empty(cResponse) .Or. oJson[#"type"] == 0
			cRespTSS := SetTSSCert()
			If !Empty(cRespTSS)
				FWFreeObj(oJson)
				cResponse := cRespTSS
				oJson := SmGetJsonObj(cResponse)
			EndIf
		EndIf
	EndIf
	If Empty(oJson)
		oJson := Array(#)
	EndIf
	oWS := SmWSNFeConfig():New()
	oJson[#"TSSVersion"] := oWS:cTSSVer
	oJson[#"TSSEntity"] := cIdEnt
	FWFreeObj(oWS)
	::SetResponse(SmObj2Json(oJson))
	FWFreeObj(oJson)
CATCH TO oErr
	SmRestError(self, @lRet, oErr)
	lRet := .F.
ENDTRY

Return lRet

WSMETHOD POST WSSERVICE NfeCertificate

Return SmActionREST(self, "invoice", {|| SmNfeCertificate() }, .T.)

/*/{Protheus.doc} SmNfeCertificate
Envia o arquivo de certificado para o WS do TSS

@author Claudio Donizete
@since 26/10/2015
@version 1.0 
/*/
Static Function SmNfeCertificate()
Local oWS
Local cIdEnt   := ""
Local lRetorno := .T.
Local cURL     := PadR(GetMv("MV_SPEDURL"),250)
Local aInfo
Local nTipo
Local cCert
Local cKey 
Local cPassword
Local oDados     := SmRestContent()
Local cJson
Local nAt

If Empty(cUrl)          
	cUrl := PadR("http://localhost:8080/",250)
EndIf

nTipo := Val(cValToChar(oDados[#"type"]))
cCert := Decode64(oDados[#"certificate"])
cKey  := If(nTipo == 1, Decode64(oDados[#"key"]), "")
cPassword := oDados[#"password"]

If ((!Empty(cCert) .And. !Empty(cKey) .And. !Empty(cPassWord) .And. nTipo == 1) .Or. ;
	(!Empty(cCert) .And. !Empty(cPassWord) .And. nTipo == 2))

	//TODO: É preciso garantir que esta validação sirva pra todos os certificados do tipo 2
	//Validar dados do certificado
	If nTipo == 2
		aInfo := SmVldPfx(cCert, cPassword, .T.)
		lRetorno := !Empty(aInfo)
	EndIf

	If lRetorno
		//If !CTIsReady(,2,,.T.)
			// Obtem o codigo da entidade
			cIdEnt := AllTrim(GetIdEnt())
			If !Empty(cIdEnt)
				oWs:= WsSpedCfgNFe():New()
				oWs:cUSERTOKEN   := "TOTVS"
				oWs:cID_ENT      := cIdEnt
				oWs:cCertificate := cCert
				If nTipo == 1
					oWs:cPrivateKey  := cKey
				EndIf
				oWs:cPASSWORD    := AllTrim(cPassWord)
				oWS:_URL         := AllTrim(cURL)+"/SPEDCFGNFe.apw"
				If IIF(nTipo==1,oWs:CfgCertificate(),oWs:CfgCertificatePFX())
					cJson := '{ "message": "Certificado configurado com sucesso",'
					cJson +=   '"result": "' + IIF(nTipo==1,oWS:cCfgCertificateResult,oWS:cCfgCertificatePFXResult) + '"} '
					SmRestResponse(cJson)
				Else
					lRetorno := .F.
					Help(2,"SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),"")
				EndIf
			//Else
			//	lRetorno := .F.
			//	Help(2,"SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),"")	
			//EndIf
		Else
			lRetorno := .F.
			Help(2,"SPED","Certificado já configurado anteriormente","")	
		Endif
	EndIf
Else
	lRetorno := .F.
	Help(2,"SPED","Parâmetros de configuração estão incorretos. As seguintes chaves são necessárias: type, certificate, key e password","")
EndIf

//gerar cache do certificado transmitido
SetTSSCert()

Return(lRetorno)

/*/{Protheus.doc} SetTSSCert
	Obtem os dados do último certificado informado e atualiza o cache local para
	não consultar o tss na próxima chamda
@author thiago.santos
@since 29/07/2016
@version 1.0

/*/
Function SetTSSCert(lEmpty)
Local oWs
Local aRet
Local cRet := '{'
Default lEmpty := .F.

If !lEmpty
	oWs := SmWSNFeConfig():New()
	aRet := oWS:GetCertificate()
EndIf


If aRet != nil
	cRet += '"type":' + SmTrimJson(aRet[#"type"])
	cRet += ',"issuer":' + SmTrimJson(aRet[#"issuer"])
	cRet += ',"subject":' + SmTrimJson(aRet[#"subject"])
	cRet += ',"issueDate":' + SmTrimJson(DTOS(aRet[#"issueDate"]))
	cRet += ',"expirationDate":' + SmTrimJson(DTOS(aRet[#"expirationDate"]))
	cRet += ',"version":' + SmTrimJson(aRet[#"version"])
Else
	cRet += '"type":0'
	cRet += ',"issuDate":""'
	cRet += ',"expirationDate":""'
	cRet += ',"key":""'
Endif

cRet += ',"certificate":""'
cRet += ',"key":""'
cRet += ',"password":""}'
If !lEmpty
	SmSysSet("NFECERT" + oWS:cIdEnt, cRet)
EndIf
Return cRet

/*/{Protheus.doc} SmVldPfx
	Valida um certificado PFX
@author thiago.santos
@since 29/07/2016
@version 1.0

/*/
Function SmVldPfx(cFile, cPassword, lContent)
Local aRetorno := {}
Local cTmp
Local oFil
Local aInfo
Local aMsg

If Empty(lContent)
	aInfo := PFXInfo(cFile, cPassword)
Else
	cTmp := "/system/tmp" + CriaTrab(, .F.)
	SmMemoWrite(cTmp, cFile)
	aInfo := PFXInfo(cTmp, cPassword)
	FErase(cTmp)
EndIf

If aInfo == nil .Or. Len(aInfo) == 0
	SmHelp(2, "invalidCertificate", "Certificado ou senha inválido")
Else
	cTmp := aInfo[1, 2]
	FWFreeObj(aInfo)
	If Empty(cTmp)
		SmHelp(2, "invalidCertificate", "Dados do certificado inválidos")
	Else
		aInfo := SmCertSubject(, cTmp)
		oFil := FilialHash():New()

		If SmVldCertInfo(aInfo, @aMsg)
			aRetorno := aInfo
		Else
			SmHelp(2, "InvalidCertificate", aMsg[1], aMsg[2])
		EndIf
	EndIf
EndIf

Return aRetorno

/*/{Protheus.doc} SmVldCertInfo
	Valida a informações de um certificado

@param aInfo, array, array com as informações do dono do certificado

@author thiago.santos
@since 29/07/2016
@version 1.0
/*/
Function SmVldCertInfo(aInfo, aMsg)
//Local oFil := FilialHash():New()
Local lRet := .F.

//If !Empty(aInfo[1]) .And. !(Upper(Alltrim(aInfo[1])) == Upper(Alltrim(oFil:Get("UF"))))
//	aMsg := {"Estado do certificado (" + Alltrim(aInfo[1]) + ") não bate com o Estado da empresa (" + Alltrim(oFil:Get("UF")) + ")", ""}
//ElseIf !Empty(aInfo[2]) .And. !(Upper(SmNoAcento(Alltrim(aInfo[2]))) == Upper(SmNoAcento(Alltrim(oFil:Get("MUNICIPIO")))))
//	aMsg := {"Cidade do certificado (" + Alltrim(aInfo[2]) + ") não bate com a cidade da empresa (" + Alltrim(oFil:Get("MUNICIPIO")) + ")", ""}
//ElseIf !Empty(aInfo[3]) .And. !(JustChars(aInfo[3], "0123456789") == JustChars(oFil:Get("CNPJ"), "0123456789"))
//	aMsg := {"CNPJ do certificado (" + Alltrim(aInfo[3]) + ") não bate com o CNPJ da empresa (" + Alltrim(oFil:Get("CNPJ")) + ")", ""}
//Else
	lRet := .T.
//EndIf

Return lRet

/*/{Protheus.doc} SmCertSubject

Retorna um array contendo Estado, cidade, CNPJ e razão social, nesta ordem

@param cIdent, character, id da empresa no TSS
@param cInfo, character, informação a ser parseada
@return array, array com Estado, cidade, CNPJ e razão social, nesta ordem, ou um array vazio se ocorrer algum erro

@author thiago.santos
@since 07/12/2016
@version 1.0
/*/
Function SmCertSubject(cIdent, cInfo)
Local oInfo
Local aInfo := {}
Local aRet  := {}

If cInfo == nil .And. cIdent != nil
	cInfo := SmSysGet("NFECERT" + cIdent)
	If !Empty(cInfo)
		oJson := SmGetJsonObj(cInfo)
		cInfo := oJson[#"subject"]
		FWFreeObj(oJson)
	Endif
EndIf

If !Empty(cInfo)
	aInfo   := Split(cInfo, "/",, {|c| Split(c, "=")})
	VarInfo("aInfo", aInfo)
	/*
	C=BR
	O=ICP-Brasil
	ST=SC
	L=ITUPORANGA
	OU=Secretaria da Receita Federal do Brasil - RFB
	OU=RFB e-CNPJ A1
	OU=Autenticado por AR Sescon SC
	CN=ANNELIZE KNOREK ME:06116646000115
	*/
	aAdd(aRet, SmArrPesq(aInfo, 1, "ST", 2))
	aAdd(aRet, SmArrPesq(aInfo, 1, "L", 2))
	cInfo   := SmArrPesq(aInfo, 1, "CN", 2)
	nAt     := at(":", cInfo)
	If nAt > 0
		aAdd(aRet, SubStr(cInfo, nAt + 1))
		aAdd(aRet, Left(cInfo, nAt - 1))
	Else
		aAdd(aRet, "")
		aAdd(aRet, cInfo)
	Endif
	FWFreeObj(aInfo)
EndIf

Return aRet