#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

Static aContent
Static __REST
Static cIdProcess

Function SmActionREST(self, cModel, bAction, lContentRequired, _aContent)
Local lHelp      := HelpInDark(.T.)
Local nFormat := SmJsDateFormat(2)
Local cQuery  := HTTPHeader("_QUERY_")
Local cAux1      := ""
Local cAux2      := ""
Local lRet       := .T.
Local cContent   := self:GetContent()
Local SIMULATION := .F.
Local cTipoExec  := ValType(bAction)
Local lRet
Local aQuery
Local oLayout
Local cTable
Local nIndex
Local aKeys
Local aHelp
Local nI
Default nIndex := 1
Default lContentRequired := .T.

PRIVATE INCLUI   := .F. //Compatibilidade
PRIVATE ALTERA   := .F. //Compatibilidade
PRIVATE OMAINWND := nil //Compatibilidade

TRY

	//----------------------------------------
	// Levanta as querystrings para comparação na tabela
	//----------------------------------------
	SmRestObject(self)
	
	If !Empty(cQuery)
		aQuery := StrTokArr(cQuery,"&")
		For nI := 1 To Len(aQuery)
			aQuery[nI] := StrTokArr(aQuery[nI],"=")
			If Len(aQuery[nI]) > 1
				aQuery[nI][2] := FWURLDecode(StrTran(aQuery[nI][2],"+","%20"))
			Else
				Aadd(aQuery[nI], "")
			EndIf
			If Upper(aQuery[nI, 1]) == "SIMULATION"
				SIMULATION := .T.
			EndIf
		Next
	EndIf

	If SIMULATION
		SmRestResponse("{}")
	Else
		If _aContent != nil 
			aContent := _aContent
		ElseIf !Empty(cContent)
			Default aContent := Json2Obj(cContent)
		EndIf
	
		If Empty(aContent)
			If lContentrequired
				SMTHROW TYPE "CLIENTERROR" ERROR "Content em branco"
			Else
				aContent := .T.
			Endif
		Else
			SmRestBuff("SMACTIONREST_ACONTENT", aContent)
		EndIf
	
		If !Empty(::idUrlParam)
			Private ENTITY_ID := ::idUrlParam
			If !Empty(cModel)
				oLayout := SmJsonLayout(cModel, "GET")
				nI := 1 //Força o primeiro sempre, por enquanto
				oLayout := oLayout[nI]
				cTable := .oLayout[#"table"]
				nIndex := .oLayout[#"index"]
				default nIndex := 1
		
				SmSkLayout(oLayout, @aKeys, "put", cTable, nIndex) //put Para poder fazer posicionamento
			EndIf
		EndIf

		If cTipoExec == "B"
			lRet := Eval(bAction, cTable, Recno())
		ElseIf cTipoExec == "C"
			lRet := &bAction.()
		ElseIf cTipoExec == "A"
			SmSafeExec(bAction[1], bAction[2], @lRet)
		EndIf

		If !lRet
			aHelp := FWGetUltHlp()
			If Empty(aHelp) .or. Len(aHelp) < 3
				FWFreeObj(aHelp)
				SMTHROW TYPE "CLIENTERROR" ERROR "Erro desconhecido"
			Else
				aEval(aHelp[2],{|x|cAux1+= " " + Alltrim(x)})
				aEval(aHelp[3],{|x|cAux2+= x + CRLF})
				FWFreeObj(aHelp)
				SMTHROW TYPE "CLIENTERROR" ERROR cAux1 + ". " + cAux2
			EndIf
		EndIf
		
		HelpInDark(lHelp)
		HTTPSetStatus(200,"OK")
	EndIf

CATCH TO oErr
	ConOut(oErr:ErrorStack)
	SmRestError(self, @lRet, oErr)
	lRet := .F.
ENDTRY

SmClrRestOper()

SmJsDateFormat(nFormat)

Return lRet

/*/{Protheus.doc} Json2Obj
Retorna um hashmap obtido a partir de uma expressão json válida
Esta função foi criada porque, por algum motivoo, o uso direto de SmJson2Obj onde
o resultado é obtido via referência, tinha seu valor perdido após alguns comandos.
Aparentemente algum problema de binário

@author thiago.santos
@since 15/08/2015
@version 1.0
		
@param cContent, character, expressão json a analisar

@return object, hashmap do json
/*/
Static Function Json2Obj(cContent)
Local aRet
Local cError

If !SmJson2Obj(cContent, @aRet, @cError)
	SMTHROW TYPE "INVALIDCONTENT" ERROR cError
EndIf

Return aRet

Function SmClrRestOper()

aContent := NIL
__REST := NIL

Return

Function SmRestContent(aNewContent)
Local oRet

If GetRemoteType() != -1 .And. Type("__xDados") <> "U"
	oRet := __xDados
Else
	oRet := aContent
EndIf

If !Empty(aNewContent)
	aContent := aNewContent
EndIf

Return oRet //Para poder fazer programas de teste preenchendo __xDados

Function SmRESTResponse(cResponse, lEncodeUTF8)
Local uRet
Default lEncodeUTF8 := .F.

If ValType(cIdProcess) == "C" .And. !Empty(cIdProcess)
	uRet := SMRESALT(cIdProcess, "2", "", cResponse)
ElseIf ValType(__REST) == "O"
	uRet := __REST:SetResponse(IIF(lEncodeUTF8, EncodeUTF8(cResponse), cResponse))
ElseIf Type("__xDados") == "O"
	MsgInfo(cResponse)
EndIf

return uRet

//SmRESTResponse('{')
//SmRESTResponse('"content":"')
//SmRESTResponse(SmDoScape(conteudo))
//SmRESTResponse('"')
Function SmRESTIDSeek(cId, cLayout)
Local oLayout := SmJsonLayout(cModel, "GET")
Local nI := 1 //Força o primeiro sempre, por enquanto
Local cTable
Local nIndex
Local aKeys

oLayout := oLayout[nI]
cTable := .oLayout[#"table"]
nIndex := .oLayout[#"index"]
default nIndex := 1

If !Empty(cId)
	Private ENTITY_ID := cId
	SmSkLayout(oLayout, @aKeys, "put", cTable, nIndex) //put Para poder fazer posicionamento
EndIf

Return aKeys

Function SmRestBackground(cDados, cProcId, cDescription, cResource, cNewEmp, cNewFil, bExec)
Local lHelp    := HelpInDark(.T.)
Local nDFormat := SmJsDateFormat(2)
Local lRet := .F.
Local lSetted := .F.
Local oErr

TRY
	//  Inicia outra Thread com outra empresa e filial
	RpcSetType(3)
	RpcSetEnv(cNewEmp, cNewFil)
	lSetted := .T.
	
	If ValType(cDados) == "C"
		aContent := SmGetJsonObj(cDados)
	Else
		aContent := cDados
	EndIf

	lRet := SMRESTEXEC(cProcId, cDescription, cResource, bExec)
	
CATCH TO oErr
	If Empty(cIdProcess)
		ConOut(oErr:ErrorStack)
	Else
		If IsUserError(oErr)
			cAux1 := '{"errorCode": 400, "errorMessage":' + SmTrimJson(oErr:Description) + '}'
		Else
			cAux1 := '{"errorCode": 500, "errorMessage":"Erro Interno no Servidor"}'
			ConOut(oErr:ErrorStack)
		EndIf
		SMRESALT(cIdProcess, "3", cAux1, "")
	EndIf
	lRet := .F.
ENDTRY

SMRESTLOCK(cProcId, 2)

If lSetted
	RpcClearEnv() //volta a empresa anterior
EndIf

SmJsDateFormat(nDFormat)
HelpInDark(lHelp)
Return lRet

Function SmRestIdProc(cId)

cIdProcess := cId

Return

Function SmRestObject(oNewObject)
Local oRet
oRet := __REST

If !Empty(oNewObject)
	__REST := oNewObject
EndIf

Return oRet