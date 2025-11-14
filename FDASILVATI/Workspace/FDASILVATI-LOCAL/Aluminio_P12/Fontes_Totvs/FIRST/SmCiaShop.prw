#include 'totvs.ch'
#include 'ISAMQry.ch'
#include "shell.ch"

CLASS SmCiashop FROM SmDynamicCall
	DATA cUrl
	DATA oLic
	
	METHOD New() CONSTRUCTOR
	METHOD PostObject()
	METHOD GetProdList()
	METHOD GetDepList()
	METHOD CallAuthorization()
	METHOD StoreActivate()
	METHOD StoreNew()
	METHOD GetToken()
	METHOD PostDep()
	METHOD HasCiaShop()
	METHOD UpdateUrl()
	METHOD PostInvoice()
ENDCLASS

//-----------------------------------------------------------------
METHOD New() CLASS SmCiashop
_Super:New("TOTVS.S1.CiashopIntegration.Library", "CiashopIntegration")

self:UpdateUrl()

Return

METHOD UpdateUrl() CLASS SmCiashop
Local aToken := SmTokenCShop()
Local cUrl

If !Empty(aToken)
	//cUrl := SmAddHttps(aToken[#"url"] + ".myfly01.com.br/api/v1/")
	cUrl := SmAddHttps(aToken[#"url"] + "/api/v1/")
	aToken:Finalize()
EndIf

self:cUrl := cUrl
self:oLic := SmGetLicense()

Return

METHOD PostObject(cClasse, cMetodo, aParam, aError0, cType, lCiaShop) CLASS SmCiashop
Local oProxy := GetProxy()
Local aError
Local oRet
Default cType :=  "POST"
Default lCiaShop := .T.

If ValType(oProxy) == "O"
	aParam[#"proxyCfg"] := oProxy
Else
	aParam[#"proxyCfg"] := Array(#)
EndIf

If lCiaShop
	aParam[#"url"] := self:cUrl
	aParam[#"authorization"] := GetAuth()
EndIf

oRet := _Super:PostObject(cClasse, cMetodo, aParam, @aError)

oRet := TrtReq(oRet, cType, @aError0, aError)

Return oRet

METHOD GetProdList(aError) CLASS SmCiashop
Local aParam := Array(#)
Local aAux := Array(#)

aAux[#"MainDepartmentId"] := 0
aAux[#"DepartmentId"] := 0 
aAux[#"Blocked"] := .F.
aAux[#"Limit"] := 0
aAux[#"Page"] := 1
aAux[#"Fields"] := "id,name,shortdescription"
aParam[#"ProductFilter"] := aAux

aParam[#"url"] := self:cUrl
aParam[#"authorization"] := GetAuth()

Return self:PostObject("Product", "GetProductList", aParam, @aError)

METHOD GetDepList(aError) CLASS SmCiashop
Local aParam := Array(#)

aParam[#"orderFilter"] := Array(#)

Return self:PostObject("Department", "GetDepartmentList", aParam, @aError, "GETLIST")

METHOD PostDep(aError) CLASS SmCiashop
Local aParam := Array(#)
Local aAux   := Array(#)

aAux[#"Name"] := "Padrao"
aAux[#"Description"] := "Padrão"
aAux[#"Visible"] := .T.
aAux[#"sortOrder"] := 1
aParam[#"department"] := aAux

Return self:PostObject("Department", "PostDepartment", aParam, @aError)

METHOD PostInvoice(nOrderId, cNumNFE, dNFEDate, cNFEUrl, cDFEUrl, cSndMail, aError) CLASS SmCiashop
Local aParam := Array(#)
Local aAux   := Array(#)
Default cSndMail := .F.
aAux[#"InvoiceType"] := "nfe"
aAux[#"NfeNumber"] := cNumNFE
aAux[#"NfeDate"] := dNFEDate
aAux[#"NfeURL"] := cNFEUrl
aAux[#"DanfeURL"] := cDFEUrl
aAux[#"SendMail"] := cSndMail
aParam[#"invoice"] := aAux
aParam[#"orderId"] := nOrderId

Return self:PostObject("Invoice", "PostInvoice", aParam, @aError)

METHOD HasCiaShop(cError, lIgnore) CLASS SmCiashop

Return self:oLic:HasCiaShop(@cError, lIgnore)

METHOD CallAuthorization(cNomeLoja) CLASS SmCiaShop
Local cSerie := self:oLic:GetPrdSerie()
Local cParams := ""
//Local cUrl := alltrim(cNomeLoja) + ".myfly01.com.br"
Local cUrl := alltrim(cNomeLoja)

cParams += "produtoId=" + cValtoChar(self:oLic:nProdId)
cParams += "&numeroSerie=" + EscapeGet(cSerie)

If !Empty(cUrl)
	cParams += "&lojaurl=" + EscapeGet(Alltrim(cUrl))
EndIf

Return ShellExecute("open", self:oLic:cUrl + "IntegracaoModuloEcommerce/RedirectAuthorization?" + cParams, "", "", SW_SHOWNORMAL)

METHOD StoreNew() CLASS SmCiaShop

Return ShellExecute("open", self:oLic:cUrl + "integracaomoduloecommerce/ativacao", "", "", SW_SHOWNORMAL)

METHOD StoreActivate() CLASS SmCiaShop
Local cSerie := self:oLic:GetPrdSerie()
Local cParams := ""

cParams += "produtoId=" + cValtoChar(self:oLic:nProdId)
cParams += "&numeroSerie=" + EscapeGet(cSerie)

Return ShellExecute("open", self:oLic:cUrl + "IntegracaoModuloEcommerce/RedirectAuthorization?" + cParams, "", "", SW_SHOWNORMAL)

METHOD GetToken(aError, cLojaNome) CLASS SmCiaShop
Local aParam := Array(#)
//Local cLojaUrl := alltrim(cLojaNome) + ".myfly01.com.br"
Local cLojaUrl := alltrim(cLojaNome)

aParam[#"url"] := self:oLic:cURL
aParam[#"produtoId"] := self:oLic:nProdID
aParam[#"numeroSerie"] := self:oLic:GetPrdSerie()
aParam[#"lojaUrl"] := SmRemPrcl(cLojaUrl)

Return self:PostObject("Token", "GetTokenIntegracao", aParam, @aError, "GET", .F.)

Static Function GetAuth()
Local cAuth //:= "eyJvIjoie1wiaVwiOlwiQ2lhc2hvcFwiLFwiblwiOlwiVGVzdGVTZXJpZTFcIixcInBcIjpcIjkyYjZlMTY3LWQ4MmEtNGZjYS1hODEwLWE1ZWJkNDA3NjllMlwifSIsInMiOiJFa1FkU1F6NHdJUDJpNyttWVRLa0RUNHpTOFI3aW5PSWxZSlh0bjBhaUNqZExjajBNZ0dsSWhVTEFxcVV0ZUk4YnNOMTdDWjNXSzk5dGZrczdSZUUyRjg3M1BMandvM0J5ampDMFBTYlIrZnpjTXV0TDJCMTk4ZzRpczVvS25CdjFHYXJrb3RYb2MrNkg2L1VQRWRubFp1bmhMZGw1K0pTcFpoVk82QnJUbnM9In0="
Local aToken := SmTokenCShop()

If !Empty(aToken)
	cAuth := aToken[#"token"]
	aToken:Finalize()
EndIf

Return cAuth

Static Function TrtReq(oRet, cTipo, aError0, aError)
Local cResult
Local aErrorInfo
Local oRet0      := nil
Local cMsg

//oRet:lCaseSensitive := .F.
If Empty(oRet)
	aError0 := aError
	/*If SmJson2Obj(aerror0[2], @cResult)
		aError0[2] := cResult
	EndIf*/
Else
	aErrorInfo := oRet[#"ErrorInfo"]
	If aErrorInfo[#"HasError"]
		cMsg := aErrorInfo[#"Message"]
		If !Empty(aErrorInfo[#"Errors"])
			cMsg := Join(aErrorInfo[#"Errors"], CRLF, {|aLine| aLine[#"Message"]})
		EndIf
		aError0 := {cValToChar(aErrorInfo[#"ResponseCode"]), cMsg}
	ElseIf cTipo == "GET"
		oRet0 := oRet[#"ReturnObject", "Current"]
	ElseIf cTipo == "GETLIST"
		//Abaixo é detectado um pequeno equívoco de configuração que é ignorado
		//A consulta supostamente traria uma lista, mas foi de registro único
		If ValType(oRet[#"ReturnObject", "Current"]) != "U"
			oRet0 := oRet[#"ReturnObject", "Current"]
		Else
			oRet0 := oRet[#"ReturnObject", "ListItems"]
		EndIf
	ElseIf cTipo == "COUNT"
		oRet0 := oRet[#"ReturnObject", "Count"]
	Else
		oRet0 := oRet[#"ApiResponse"]
	EndIf
EndIf


Return oRet0

Static Function GetProxy(cError)

Return SmGetProxy(@cError)