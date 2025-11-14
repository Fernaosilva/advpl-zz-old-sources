#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

/*/{Protheus.doc} SmRestClient
Classe para comunicação com servidores de WS Rest
	
@author thiago.santos
@since 26/05/2014
@version 1.0
/*/
CLASS  SmRestClient
	DATA cUrl
	DATA nTimeOut
	DATA nRetries
	DATA nRetryTime
	DATA lFuso
	DATA lCaseSensitive
	DATA nXmlJSON
	
	METHOD New(cUrl, nRetries, nRetryTime) CONSTRUCTOR
	METHOD Post(uGet, uPost)
	METHOD Get(uGet)

ENDCLASS

/*/{Protheus.doc} New
Construtor

@author thiago.santos
@since 26/05/2014
@version 1.0

@param cUrl, character, Url base do WS
@param lFuso, boolean, Se é para considerar fuso-horário nas datas ou não (padrão .F.)
@param nXmlJSON, numerico, Se o WS usará 1 - XML ou 2 - JSON (padrão 1)
@param nRetries, numerico, Número de tentativas caso algum método retorne 503 - indisponível temporáriamente (Padrão 3)
@param nRetryTime, numerico, Delay entre cada tentativa, em milissegundos, caso algum método retorne 503 (padrão 1000)
/*/
METHOD New(cUrl, lFuso, nXmlJSON, nRetries, nRetryTime) CLASS SmRestClient
Default nRetryTime := 1000
Default nRetries   := 3
Default nXmlJSON   := 1
Default lFuso      := .F.

self:cUrl     := cUrl
If Right(self:cUrl, 1) != "/"
	self:cUrl += "/"
EndIf
self:nRetries   := nRetries
self:nRetryTime := nRetryTime
self:nXmlJSON   := nXmlJSON
self:lCaseSensitive := .F.
self:nTimeOut := 120

Return


/*/{Protheus.doc} Post
Executa um método POST do WS

@author thiago.santos
@since 26/05/2014
@version 1.0

@param cUrl, character, Método a executar (a requisição será URL base + cURL)
@param uGet, undefined, Parâmetros Get. Pode ser um HashMap ou uma string com escape já tratado
@param uPost, undefined, Parâmetros Post. Pode ser um HashMap ou uma string com escape já tratado
@param aError, array, Parâmetro de saída. Caso ocorra algum erro, a primeira posição será o código do erro, a segunda o retorno da requisição
@param cRet, character, Resposta sem tratamento do WS, isto é, sem texto, sem ser convertida em objeto
@param lAsync, boolean, Determina que a chamada será feita de maneira assíncrona, ou seja, não irá travar o Sistema. Esta opção fará com que a resposta do método seja sempre nula e não apresente erro
@return object, um objeto de xml ou de json parseado, ou nulo caso ocorra algum erro
/*/
METHOD Post(cMethod, uGet, uPost, aError, cRet, lAsync) CLASS SmRestClient
Local cErro      := ""
Local cAviso     := ""
Local oRet       := nil

cRet := SmRestPost(self:cUrl+cMethod, uGet, uPost, @aError, self:lFuso, self:nXmlJSON, self:nRetries, self:nRetryTime,,, lAsync, self:nTimeOut)

If !Empty(cRet)
	If  (self:nXmlJSON == 1)
		oRet := XMLParser(cRet,"_", @cErro, @cAviso)
		If !Empty(cErro)
			aError := { "XML", cErro }
		EndIf
	Else
		If !SmJSON2Obj(cRet, @oRet, @cErro,, , self:lCaseSensitive)
			aError := { "JSON", cErro }
		EndIf
	Endif 
EndIf

Return oRet

/*/{Protheus.doc} Get
Executa um método GET do WS

@author thiago.santos
@since 26/05/2014
@version 1.0

@param cUrl, character, Método a executar (a requisição será URL base + cURL)
@param uGet, undefined, Parâmetros Get. Pode ser um HashMap ou uma string com escape já tratado
@param aError, array, Parâmetro de saída. Caso ocorra algum erro, a primeira posição será o código do erro, a segunda o retorno da requisição

@return object, um objeto de xml ou de json parseado, ou nulo caso ocorra algum erro
/*/
METHOD Get(cMethod, uGet, aError, cRet, lAsync) CLASS SmRestClient
Local cErro      := ""
Local cAviso     := ""
Local oRet       := nil

cRet := SmRestGet(self:cUrl+cMethod, uGet, @aError, self:lFuso, self:nXmlJSON, self:nRetries, self:nRetryTime, lAsync, self:nTimeOut)

If !Empty(cRet)
	If  Empty(self:nXmlJSON) .Or. (self:nXmlJSON == 1)
		oRet := XMLParser(cRet,"_", @cErro, @cAviso)
		If !Empty(cErro) .or. !Empty(cAviso)
			aError := { "XML", cErro, cAviso }
		EndIf
	Else
		If !SmJSON2Obj(cRet, @oRet, @cErro)
			aError := { "JSON", cErro }
		EndIf
	Endif 
EndIf
Return oRet

/*/{Protheus.doc} RestTest
Método de teste para o objeto SmRestClient. Veja que a variável cUrl deve ser
alterada para um método de WS que esteja funcionando.
Atualmente a função usa métodos de um ambiente uMov.me. Se o token deste ambiente
for recriado, o retorno será um erro

@author thiago.santos
@since 26/05/2014
@version 1.0

/*/
Main Function RestTest()
	Local cUrl    := "10459ece4d259427d3ce2ec3518372a9019c6/item.xml"
	Local aParams := Array(#) //Parâmetros Post
	Local aXml    := nil
	Local oRestClient := SmRestClient():New("http://api.umov.me/CenterWeb/api")
	Local aError

	aParams[#"data"] := Array(#)
	aXml := aParams[#"data"]
	aXml[#"item"] := Array(#) //Tag item
	PutSubGrupo(aXml[#"item"]) //Tag subGroup
	aXml[#"item", "description"] := "Refri 2"
	aXml[#"item", "active"] := .t.
	aXml[#"item", "alternativeIdentifier"] := "9999"
	PutitCateg(aXml[#"item"]) //Tag subGroup
	cRet := SmObj2Xml(aXml)
	MsgInfo("XML: "+cRet)
	cRet := SmHM2Http(aParams)
	MsgInfo("Parâmetros: "+cRet)
	
	//cParam := "<activityHistory><executionExportStatus>true</executionExportStatus></activityHistory>"
	//cParam := "data="+EscapeGet(cParam)

	//If !Empty(oRet := oRestClient:Get(cUrl, cParam, @aError))

	If !Empty(oRet := oRestClient:Post(cUrl,, aParams, @aError))
		MsgInfo("Resposta: "+cRet)
	Else
		MsgInfo("Erro: "+cError)
	EndIf
Return

/*/{Protheus.doc} putSubGrupo
Função que faz parte do teste de SmRestClient. Ela adiciona um nó no hashmap

@author thiago.santos
@since 26/05/2014
@version 1.0

@param aNode, object, hashmap onde o nó será adicionado
/*/
Static Function putSubGrupo(aNode)

aNode[#"subGroup"] := Array(#)
aNode[#"subGroup", "id"] := "118591"

Return

/*/{Protheus.doc} PutitCateg
Função que faz parte do teste de SmRestClient. Ela adiciona um nó no hashmap

@author thiago.santos
@since 26/05/2014
@version 1.0

@param aNode, object, hashmap onde o nó será adicionado
/*/
Static Function PutitCateg(aNode)

aNode[#"itemCategory"] := Array(#)
aNode[#"itemCategory", "id"] := "40960"

Return

/*/{Protheus.doc} SmRestPost
Executa um método POST do WS

@author thiago.santos
@since 26/05/2014
@version 1.0

@param cUrl, character, Método a executar (a requisição será URL base + cURL)
@param uGet, undefined, Parâmetros Get. Pode ser um HashMap ou uma string com escape já tratado
@param uPost, undefined, Parâmetros Post. Pode ser um HashMap ou uma string com escape já tratado
@param aError, array, Parâmetro de saída. Caso ocorra algum erro, a primeira posição será o código do erro, a segunda o retorno da requisição
@param lFuso, boolean, Se é para considerar fuso-horário nas datas ou não (padrão .F.)
@param nXmlJSON, numérico, Se o WS usará 1 - XML ou 2 - JSON (padrão 1)
@param nRetries, numérico, Número de tentativas caso algum método retorne 503 - indisponível temporáriamente (Padrão 3)
@param nRetryTime, numérico, Delay entre cada tentativa, em milissegundos, caso algum método retorne 503 (padrão 1000)
@param cContentType, character, tipo do conteúdo a enviar (assume-se application/json se nXmlJSOn = 2
@param cNoConnection, character, Erro padrão a ser retornado caso não haja conexão com a Internet
@param lAsync, boolean, determina se o retorno a execução será assíncrona. Se sim, o retorno da requisição não pode ser obtido.

@return character, retorno do método ou vazio caso ocorra um erro
/*/
Function SmRestPost(cUrl, uGet, uPost, aError, lFuso, nXmlJSON, nRetries, nRetryTime, cContentType, cNoConnection, lAsync, nTimeOut)
Local nTries     := 0
Local cGet
Local cPost
Local cRet

Default nRetries := 3
Default nRetryTime := 1000
Default lAsync := .F.

If nXmlJSON == 2
	Default cContentType := "application/json"
EndIf

If ValType(uGet) == "C"
	cGet := uGet
ElseIf ValType(uGet) == "O"
	cGet := SmHM2Http(uGet, lFuso, nXmlJSON)
EndIf

If ValType(uPost) == "C"
	cPost := uPost
ElseIf ValType(uPost) == "O"
	If cContentType == "application/json"
		cPost := SmObj2JSON(uPost, lFuso, nXmlJSON)
	Else
		cPost := SmHM2Http(uPost, lFuso, nXmlJSON)
	EndIf
EndIf

If lAsync
	StartJob("SmPostAux", GetEnvServer(), .F., cUrl, cGet, cPost, aError, cContentType, cNoConnection, nTries, nRetries, nRetryTime, lAsync)
Else
	cRet := SmPostAux(@cUrl, @cGet, @cPost, @aError, @cContentType, @cNoConnection, @nTries, @nRetries, @nRetryTime, lAsync)
EndIf

Return cRet

Function SmPostAux(cUrl, cGet, cPost, aError, cContentType, cNoConnection, nTries, nRetries, nRetryTime, lAsync, nTimeOut)
Local cRet

While Empty(cRet := SmHttpPost(cUrl, cGet, cPost, @aError, cContentType, cNoConnection, lAsync, nTimeOut)) ;
	.And. (Empty(aError) .Or. (aError[1] == "503")) ; //Serviço temporariamente indisponível. Pode tentar de novo
	.And. nTries < nRetries //Não atingiu o número máximo de tentativas
	//
	++nTries
	If nTries < nRetries
		Sleep(nRetryTime) //Espera o tempo indicado pra tentar de novo
	EndIf
End

Return cRet

/*/{Protheus.doc} SmRestGet
Executa um método GET do WS

@author thiago.santos
@since 26/05/2014
@version 1.0

@param cUrl, character, Método a executar (a requisição será URL base + cURL)
@param uGet, undefined, Parâmetros Get. Pode ser um HashMap ou uma string com escape já tratado
@param aError, array, Parâmetro de saída. Caso ocorra algum erro, a primeira posição será o código do erro, a segunda o retorno da requisição
@param lFuso, boolean, Se é para considerar fuso-horário nas datas ou não (padrão .F.)
@param nXmlJSON, numérico, Se o WS usará 1 - XML ou 2 - JSON (padrão 1)
@param nRetries, numérico, Número de tentativas caso algum método retorne 503 - indisponível temporáriamente (Padrão 3)
@param nRetryTime, numérico, Delay entre cada tentativa, em milissegundos, caso algum método retorne 503 (padrão 1000)

@return character, retorno do método ou vazio caso ocorra um erro
/*/
Function SmRestGet(cUrl, uGet, aError, lFuso, nXmlJSON, nRetries, nRetryTime, lAsync, nTimeOut)
Local nTries     := 0
Local cGet
Local cRet
Default nRetries := 3
Default nRetryTime := 1000
Default lAsync := .F.

If ValType(uGet) == "C"
	cGet := uGet
ElseIf ValType(uGet) == "O"
	cGet := SmHM2Http(uGet, lFuso, nXmlJSON)
EndIf

If lAsync
	StartJob("SmGetAux", GetEnvServer(), .F., cUrl, cGet, aError, nTries, nRetries, nRetryTime, lAsync, nTimeOut)
Else
	cRet := SmGetAux(@cUrl, @cGet, @aError, @nTries, @nRetries, @nRetryTime, lAsync, nTimeOut)
EndIf

Return cRet

Function SmGetAux(cUrl, cGet, aError, nTries, nRetries, nRetryTime, lAsync, nTimeOut)
Local cRet
While Empty(cRet := SmHttpGet(cUrl, cGet, @aError, lAsync, nTimeOut)) ;
	.And. (Empty(aError) .Or. (aError[1] == "503")) ; //Serviço temporariamente indisponível. Pode tentar de novo
	.And. nTries < nRetries //Não atingiu o número máximo de tentativas
	//
	++nTries
	If nTries < nRetries
		Sleep(nRetryTime) //Espera o tempo indicado pra tentar de novo
	EndIf
End

Return cRet

/*/{Protheus.doc} SmHttpGet
Executa o HttpGet com tratamentos para que, caso a resposta seja inválido,
o retorno seja apenas em branco
	
@author thiago.santos
@since 08/05/2014
@version 1.0
		
@param cUrl, character, url a ser chamada
@param cParams, character, Parâmetros a serem informados para a url
@param aError, array, Caso ocorra algum erro, este parâmetro será preenchido com um array onde a primeira posição é o código do erro e a segunda o texto de retorno da requisição

@return character, retorno da resquisição ou vazio caso ocorra algum erro
/*/
Function SmHttpGet(cUrl, cParams, aError, lLog, nTimeOut)
Local cHeader
Local aHeader
Local nPos
Local cRet
Default nTimeOut := 120

cRet := HttpGet(cURL, cParams, nTimeOut, {}, @cHeader)
If lLog
	MemoWrite("HttpGet.log",	"URL: " + SmIsNull(cUrl, "") + CRLF ;
							+	"Params: " + SmIsNull(cParams, "") + CRLF ;
							+	"Header: " + CRLF + SmIsNull(cParams, "") + CRLF ;
							+	SmIsNull(cHeader, "") + CRLF ;
							+	"Return: " + CRLF ;
							+	SmIsNull(cRet, ""))
EndIf

If  Empty(cHeader)
	aError := {"503", "Verifique sua conexão com a Internet"}
    cRet := ""
Else    
    //quebrando o cabeçalho da requisição
    nPos := at(chr(13)+chr(10), cHeader)
    aHeader := StrToKarr(Left(cHeader, nPos-1), " ")

    //O tratamento deve ser feito de acordo com o cHeader, que terá informações
    //mais relevantes quanto ao sucesso ou não da operação.
    //É necessário analisar casos de retorno para decidir como isso deve ser feito
    If aHeader[2] >= "400" //Erro de cliente (4xx) ou servidor (5xx)
	    aError := {aHeader[2], cRet}
	    cRet := ""
    EndIf
EndIf

Return cRet

/*/{Protheus.doc} SmHttpPost
Executa o HttpGet com tratamentos para que, caso a resposta seja inválido,
o retorno seja apenas em branco
	
@author thiago.santos
@since 08/05/2014
@version 1.0
		
@param cUrl, character, url a ser chamada
@param cGet, character, Parâmetros a serem informados para a url via get
@param cPost, character, Parâmetros a serem informados para a url via post
@param aError, array, Caso ocorra algum erro, este parâmetro será preenchido com um array onde a primeira posição é o código do erro e a segunda o texto de retorno da requisição

@return character, retorno da resquisição ou vazio caso ocorra algum erro
/*/
Function SmHttpPost(cUrl, cGet, cPost, aError, cContentType, cNoConnection, lLog, nTimeOut)
Local aHeader    := {}
Local cHeader
Local nPos
Local cRet := ""
Default cPost := ""
Default cContentType := 'application/x-www-form-urlencoded'
Default cNoConnection := "Verifique sua conexão com a Internet"
Default nTimeOut := 120

aadd(aHeader,'User-Agent: Mozilla/4.0 (compatible; Protheus '+GetBuild()+')')
aadd(aHeader,'Content-Type: '+cContentType)

cRet := HttpPost(cURL, cGet, cPost, nTimeOut, aHeader, @cHeader)

If lLog
	MemoWrite("HttpPost.log",	"URL: " + cUrl + CRLF ;
							+	"Params: " + SmIsNull(cGet, "") + CRLF ;
							+	"Post form: " + CRLF + SmIsNull(cPost, "") + CRLF ;
							+	"Post Header: " + CRLF + SmIsNull(aHeader[1], "") + CRLF + SmIsNull(aHeader[2], "") + CRLF ;
							+	"Return Header: " + CRLF ;
							+	SmIsNull(cHeader, "") + CRLF ;
							+	"Return: " + CRLF ;
							+	SmIsNull(cRet, ""))
EndIf

If  Empty(cHeader)
	aError := {"503", cNoConnection}
    cRet := ""
Else    
    //quebrando o cabeçalho da requisição
    nPos := at(chr(13)+chr(10), cHeader)
    aHeader := StrToKarr(Left(cHeader, nPos-1), " ")

    //O tratamento deve ser feito de acordo com o cHeader, que terá informações
    //mais relevantes quanto ao sucesso ou não da operação.
    //É necessário analisar casos de retorno para decidir como isso deve ser feito
    If aHeader[2] >= "400" //Erro de cliente (4xx) ou servidor (5xx)
	    aError := {aHeader[2], cRet}
	    cRet := ""
	ElseIf Empty(cRet)
		aError := {"500", "Retorno com sucesso mas em branco"}
    EndIf
EndIf

Return cRet

Static Function SmIsNull(uValue, uDefault)

Return IIF(ValType(uValue) == "U", uDefault, uValue)