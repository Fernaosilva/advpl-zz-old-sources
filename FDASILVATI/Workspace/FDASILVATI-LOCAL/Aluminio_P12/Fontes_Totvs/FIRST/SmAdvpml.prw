#include 'totvs.ch'
static aImages

/*/{Protheus.doc} SmAdvpml

Classe para processamento de templates de html em json e geração de html resultantes finais

@author thiago.santos
@since 04/11/2014
@version 1.0
/*/
CLASS SmAdvpml
	DATA cHead
	DATA cIniBody
	DATA cEndBody
	DATA cBody
	DATA aSections
	DATA oHtmlModel
	DATA aScope

	METHOD New() CONSTRUCTOR
	METHOD OpenSection()
	METHOD DoSection()
	METHOD CloseSection()
	METHOD GenerateHtml()
ENDCLASS

/*/{Protheus.doc} New

Construtor

@param oHtmlModel, object, modelo de html, um hashmap com as propriedades/sessões e seus respectivos fragmentos

@author thiago.santos
@since 04/11/2014
@version 1.0
/*/

METHOD New(oHtmlModel, aScope) CLASS SmAdvpml
	Local cHd := oHtmlModel:Get("head")
	Local cIniBody := oHtmlModel:Get("iniBody")
	Local cEndBody := oHtmlModel:Get("endBody")
	aImages := {}

	If !Empty(cIniBody)
		self:cIniBody := ProcHtml(@cIniBody, @aScope)
	Else
		self:cIniBody := ""
	EndIf

	If !Empty(cEndBody)
		self:cEndBody := ProcHtml(@cEndBody, @aScope)
	Else
		self:cEndBody := ""
	EndIf

	If !Empty(cHd)
		self:cHead := ProcHtml(@cHd, @aScope)
	EndIf
	self:aSections := {}
	self:oHtmlModel := oHtmlModel
	self:aScope := aScope
Return

/*/{Protheus.doc} OpenSection

Abre uma sessão do html. A sessão deve existir no modelo fornecido no contrutor.

@param cSection, character, nome da sessão/propriedade do modelo
@param aScope, array, variáveis de escopo a serem declaradas (cada item é do tipo {"nomedavar", valor}
@param cError, character, variável de saída, conterá algum erro que ocorra durante o processamento.

@author thiago.santos
@since 04/11/2014
@version 1.0
/*/
METHOD OpenSection(cSection, aScope, cError) CLASS SmAdvpml
	Local cHtmlModel := DoSection(self, cSection, aScope, @cError)
	Local lSection := (ValType(cHtmlModel) != "U")

	If !Empty(cError)
		lSection := .F.
	Else
		If lSection
			aAdd(self:aSections, '<div class="' + cSection + '">' + cHtmlModel)
		EndIf
	EndIf

Return lSection

/*/{Protheus.doc} DoSection

Abre e fecha uma sessão

@param cSection, character, nome da sessão/propriedade do modelo
@param aScope, array, variáveis de escopo a serem declaradas (cada item é do tipo {"nomedavar", valor}
@param cError, character, variável de saída, conterá algum erro que ocorra durante o processamento.

@author thiago.santos
@since 04/11/2014
@version 1.0
/*/
METHOD DoSection(cSection, aScope, cError) CLASS SmAdvpml
	Local lSection := self:OpenSection(cSection, aScope, @cError)

	If lSection
		lSection := self:CloseSection(cSection, @cError)
	EndIf

Return lSection

/*/{Protheus.doc} CloseSection

Fechar uma sessão do html. A sessão deve existir no modelo fornecido no contrutor.

@param cSection, character, nome da sessão/propriedade do modelo
@param aScope, array, variáveis de escopo a serem declaradas (cada item é do tipo {"nomedavar", valor}
@param cError, character, variável de saída, conterá algum erro que ocorra durante o processamento.

@author thiago.santos
@since 04/11/2014
@version 1.0
/*/
METHOD CloseSection(cSection, aScope, cError) CLASS SmAdvpml
	Local cHtmlModel := self:oHtmlModel:Get(cSection, @cError)
	Local lSection   := (ValType(cHtmlModel) != "U")

	If lSection
		If ValType(cHtmlModel) == "O"
			cHtmlModel := cHtmlModel:Get("CLOSE")
			If Empty(cHtmlModel)
				cHtmlModel := ""
			Else
				cHtmlModel := ProcHtml(@cHtmlModel, @self:aScope, aScope, @cError)
			EndIf
		Else
			cHtmlModel := ""
		EndIf
		If lSection := Empty(cError)
			aAdd(self:aSections, cHtmlModel + "</div>")
		EndIf
	Else
		cError := "Sessão '"+cSection+"' não existe!"
	EndIf

Return lSection

Static Function DoSection(self, cSection, aScope, cError)
	Local cHtmlModel := self:oHtmlModel:Get(cSection)

	If ValType(cHtmlModel) == "O"
		cHtmlModel := cHtmlModel:Get("OPEN")
	Endif

	If ValType(cHtmlModel) == "U"
		cError := "Sessão '"+cSection+"' não existe!"
	ElseIf !Empty(cHtmlModel)
		cHtmlModel := ProcHtml(@cHtmlModel, @self:aScope, aScope, @cError)
	EndIf
	
Return cHtmlModel

/*/{Protheus.doc} GenerateHtml

Gera o html a partir das operações de sessões já efetuadas

@param cFile, character, nome do arquivo a ser gerado.

@return character, o nome do arquivo completo que foi gerado.

@author thiago.santos
@since 04/11/2014
@version 1.0
/*/
METHOD GenerateHtml(cFile) CLASS SmAdvpml
Local cRet    := GetTempPath() + cFile + ".html"
Local oWriter := BufferedWriter():New(cRet)
Local nI
aImages := {}

oWriter:Write("<html><head>")
oWriter:Write('<meta http-equiv="Content-Type" content="text/html; charset=utf-8">')
If !Empty(self:cHead)
	oWriter:Write(self:cHead)
EndIf
oWriter:Write("</head><body>")
If !Empty(self:cIniBody)
	oWriter:Write(self:cIniBody)
EndIf

For nI := 1 To Len(self:aSections)
	oWriter:Write(self:aSections[nI])
Next

If !Empty(self:cEndBody)
	oWriter:Write(self:cEndBody)
EndIf


oWriter:Write("</body>")

oWriter:Write("</html>")

cRet := SmGetLink(cRet)

Return IIF(oWriter:Close(), cRet, "")

Static Function ProcHtml(cHtmlModel, aScope1, aScope2, cError)
Local cRet
Local bError
Local cVar
Local nI

//Declarando escopo para execução adequada das instruções
If !Empty(aScope1)
	For nI := 1 To Len(aScope1)
		cVar := aScope1[nI, 1]
		Private &cVar := aScope1[nI, 2]
	Next
EndIf

If !Empty(aScope2)
	For nI := 1 To Len(aScope2)
		cVar := aScope2[nI, 1]
		Private &cVar := aScope2[nI, 2]
	Next
EndIf
bError := ErrorBlock({|o| cError := "Erro: "+o:Description+CRLF+"linha: " + cHtmlModel })

BEGIN SEQUENCE
	//Transformações para injeção de html (discriminador | )
	cRet := UnquotTran(cHtmlModel,, {|uInfo| cTransform(&uInfo, .F.)}, {"'"},, "#")
	//Transoformações para injeção de informações (com escape, discriminador ?)
	cRet := UnquotTran(cRet,, {|uInfo| cTransform(&uInfo)}, {"'"})
END SEQUENCE
ErrorBlock(bError)

Return EncodeUTF8(cRet)

/*/{Protheus.doc} SmAdvScape

Função que aplica tratamento de escape para textos do modelo de html

@param cInfo, character, texto a tratar

@return character, texto tratado

@author thiago.santos
@since 04/11/2014
@version 1.0
/*/
Function SmAdvScape(cInfo)
Local cRet := ""
Local lQuoted := .F.
Local cChar
Local nI

For nI := 1 To Len(cInfo)
	cChar := SubStr(cInfo, nI, 1)
	If lQuoted
		If cChar == "'"
			lQuoted := .F.
		EndIf
		cRet += cChar
	ElseIf cChar == "?"
		cRet += "?'?'?"
	Else
		If cChar == "'"
			lQuoted := .T.
		EndIf
		cRet += cChar
	EndIf
Next

Return SmXmlScape(cRet)

Static Function cTransform(uInfo, lEscape)
Local cTp := ValType(uInfo)
Local cRet := ""
Default lEscape := .T.
If cTP == "C"
	cRet := Alltrim(uInfo)
	If lEscape
		cRet := SmXmlScape(cRet)
	EndIf
ElseIf cTP == "N"
	cRet := cValToChar(uInfo)
ElseIf cTP == "L"
	cRet := IIF(uInfo, "VERDADEIRO", "FALSO")
ElseIf cTP == "D"
	cRet := DTOC(uInfo)
EndIf

Return cRet

/*/{Protheus.doc} SmUriImage

Recebe o caminho de uma imagem e retorna um texto para ser utilizado como referencia no html do modelo

@param cImage, character, caminho da imagem
@param cCode, character, código de identidade, para definir um nome à imagem final retornada

@return character, url da imagem

@author thiago.santos
@since 04/11/2014
@version 1.0
/*/
Function SmURIImage(cImage, cCode)
Local cExt := Lower(JustExt(cImage))
Local cRet := ""
Default cCode := cImage

cImage := Alltrim(cImage)
If SubStr(cImage, 2, 1) == ":"
	cRet := cImage
	cRet := "file://" + strtran(cRet, "\", "/")
ElseIf SmIsHtml()
	If cExt == "jpg"
		cRet += "data:image/jpeg;base64,"
	Else
		cRet += "data:image/"+cRet+";base64,"
	Endif
	
	cRet += Encode64(MemoRead(cImage))
Else
	cRet := cCode
	cRet := StrTran(cRet, "_", "__")
	cRet := StrTran(cRet, "/", "_")
	cRet := StrTran(cRet, "\", "_")
	If Lower(Right(cRet, Len(cExt) + 1)) != "." + cExt
		cRet += "." + cExt
	EndIf
	cRet := GetTempPath() + cRet
	
	If aScan(aImages, cRet) == 0
		xMakeDir("\system\tmptransf\")
		__CopyFile(cImage, "\system\tmptransf\"+JustFName(cRet))
		If CpyS2T("\system\tmptransf\"+JustFName(cRet), JustPath(cRet), .T.)
			aAdd(aImages, cRet)
		Else
			MsgAlert("não foi possível copiar "+"\system\tmptransf\"+JustFName(cRet))
		EndIf
	EndIf
	cRet := "file://" + strtran(cRet, "\", "/")
EndIf

Return cRet

Static Function SmGetLink(cFile)
Local cAux := SubStr(cFile, 2, 2)
Local cRet := ""

If cAux == ":\" .or. cAux == ":/"
	cRet := "file://" + StrTran(cFile, "\", "/")
EndIf

ConOut(Cret)

Return cRet