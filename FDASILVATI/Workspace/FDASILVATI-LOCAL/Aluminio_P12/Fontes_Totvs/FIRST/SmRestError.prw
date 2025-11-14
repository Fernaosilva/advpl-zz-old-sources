#Include 'Protheus.ch'
#Include 'SmRestError.ch'

/*/{Protheus.doc} SmRestError
Transforma exceções em mensagem de erro do REST
	
@author thiago.santos
@since 15/08/2015
@version 1.0

@param self, object, objeto rest
@param lRet, boolean, retorno para o método rest
@param oErr, object, objeto de erro
@param nType, numeric, Tipo de tratamento 1 - Erro direto para o http, 2 - retorno de string de erro

@return character, Retorno da string de error se type = 2, senão, nil
/*/
Function SmRestError(self, lRet, oErr, nType)
Local cType := SmErrType(oErr)
Local cRet
Default nType := 1

lRet := .F.
If cType == "NOLAYOUT" //Status code diferenciado quando o tipo do erro for NOLAYOUT
	cRet := SmRestFault(404, EncodeUTF8(STR0001), nType)
ElseIf cType == "NOTFOUND"
	cRet := SmRestFault(404, EncodeUTF8(STR0003), nType)
ElseIf cType == "INVALIDLAYOUT"
	FWMailError(oErr)
	cRet := SmRestFault(500, EncodeUTF8(STR0002), nType)
	ConOut("Problemas no layout de importação '" + ModelName(self) + "':")
	ConOut(oErr:ErrorStack)
ElseIf cType == "SQLERROR" .OR. cType == "SERVERERROR"
	FWMailError(oErr)
	ConOut(oErr:ErrorStack)
	cRet := SmRestFault(500, EncodeUTF8(STR0002), nType)
ElseIf !Empty(cType) .And. cType != "UNKNOWN"
	cRet := SmIntError(@oErr, @lRet, nType)
Else
	FWMailError(oErr)
	cRet := SmRestFault(500, EncodeUTF8(STR0002), nType)
	ConOut(oErr:ErrorStack)
Endif
SmRestClear()

Return cRet

/*/{Protheus.doc} SmRestFault
Monta mensagens de erro para o rest
	
@author thiago.santos
@since 15/08/2015
@version 1.0

@param nError, numeric, Código do erro
@param cDescription, character, Descrição do erro
@param nType, numeric, Tipo de tratamento 1 - Erro direto para o http, 2 - retorno de string de erro

@return character, Retorno da string de error se type = 2, senão, nil
/*/
Function SmRestFault(nError, cDescription, nType)
Local cReturn

If nType == 1
	SetRestFault(nError, cDescription, .T.)
Else
	cReturn := HTTPErrRet(cValToChar(nError), cDescription)
EndIf

Return cReturn

Static Function ModelName(self)
Local lRet := .F.
Local cRet := ""

If SmSafeExec("AttIsMemberOf", {self, "model"}, @lRet) .And. lRet .And. ValType(::model) == "C"
	cRet := ::model
EndIf

Return cRet