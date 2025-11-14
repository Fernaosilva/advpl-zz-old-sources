#include 'Totvs.ch'
#include 'RssParse.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} RssParser
Classe para manipulação de Rss

@return Return
@author thiago.santos
@since 17/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
CLASS RssParser

DATA cBasePath
DATA cCss
DATA cUrlBase
DATA lMD5
DATA aFilters
DATA lChanged
DATA cError
DATA cInclude
DATA nOrder

METHOD New(cCss, cBasePath, cUrlBase, lMD5) CONSTRUCTOR
METHOD ChkIni()
METHOD GetUrl(cLinkRss, cPathTemp)
METHOD Parse(cLinkRSS)
METHOD AddFilter(cCondition)
METHOD ClearFilter()
METHOD LoadCss(cArqCss)

ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc} New
Construtor da classe

@param cCss Css padrão para ser utilizado
@param cBasePath Path padrão para gravação do html temporário
@param cUrlBase Url base para montar a url retornada pelo método Parse
@param lMD5 Se tem controle de MD5 para conversão do rss em html

@author thiago.santos
@since 17/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD New(cCss, cBasePath, cUrlBase, lMD5) CLASS RssParser

::cCss      := cCss
::cBasePath := cBasepath
::cUrlBase  := cUrlBase
::lMD5      := lMD5
::lChanged  := .F.
::cError    := ""
::nOrder    := 0
::cInclude  := ""

Default ::cCss := ""
Default ::cBasePath := AjustaArq(GetTempPath(.T.)+"rss\")
Default ::cUrlBase := AjustaArq(GetTempPath(.T.)+"rss\")
Default ::lMD5 := .T.

::ClearFilter()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ChkIni
Checa se o ini do client está preparado para exibir html

@param Parameter

@return Return
@author thiago.santos
@since 21/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD ChkIni() CLASS RssParser
Local cIni      := GetRemoteIniName ( )
Local lRet      := .T.

//Abaixo é verificado se o smartclient está configurado para usar o TIBrowser
If GetPvProfString ("config", "BrowserEnabled", "0", cIni) == "0"
	WritePProString("config", "BrowserEnabled", "1", cIni)
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetUrl
Obtém a url a acessar para o Feed

@param cLinkRSS link do rss a acessar
@param cTemppath diretório temporário do html. Parâmetro de saída
@param cMDAddr resultado do MD do linkRSS+CSS+Filtros. Parâmetro de saída

@return Link html a exibir
@author thiago.santos
@since 21/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD GetUrl(cLinkRss, cTempPath, cMD5Addr) CLASS RssParser
Local cRet       := ""

cMD5Addr := MD5(cLinkRSS+"|"+::cCss+"|"+Join(::aFilters, "|"))
cRet := ::cUrlBase+cMD5Addr+".html"
cTempPath  := ::cBasePath+cMD5Addr+".html"
xMakeDir(::cBasePath)

Return cRet
	
//-------------------------------------------------------------------
/*/{Protheus.doc} Parse
Converte um rss em html e retorna o url para acesso

@param cLinkRss link do rss para ser baixado e convertido

@return URL para acesso do html gerado
@author thiago.santos
@since 17/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD Parse(cLinkRSS) CLASS RssParser
//O caminho completo do html temporário (mesma pasta que o ini do smartclient)
Local cTempHtml := ""
Local oXml      := nil
//Diretório base para o rss e html temporário, e onde o down.jar é encontrado
//Path com / no lugar de \ para ser usado em linha de comando do java
Local cXml   := ""
Local cWarning  := ""
Local cMD5      := ""
Local aMD5      := {}
Local cMD5Addr  := ""
Local cUrlHtml  := ""
Local lBuffer   := .F.
Local cHeaderRet := ""
Local nSecs     := SECONDS()

::cError := ""
::lChanged := .F.
cUrlHtml := ::GetUrl(cLinkRss, @cTempHtml, @cMD5Addr)

//O xml do rss a ser baixado
If GetRss(cLinkRSS, @cHeaderRet, @cXml) != 0
	::cError := STR0008
EndIf

If Empty(::cError)
	oXml := XmlParser(cXml, "_", @::cError, @cWarning)
EndIf

cMD5Addr := ::cBasePath+cMD5Addr+".md5"
Default cXml := ""
If !Empty(::cError) .Or. !RssValid(oXml, @::cError)
	cHtml := ::cError+"<br><br>"+cXml
	SmSysSet(cTempHtml, cHtml)
	SmSysDel(cMD5Addr)
Else
	If ::LMD5
		cMD5 := MD5(cXml)
		aMD5 := Split(NVL(SmSysGet(cMD5Addr), ""), "|")
		If Len(aMD5) > 1 .And. SmSysFind(cTempHtml) ;
			.And. aMD5[1] == cMD5 .And. Abs(nSecs - Val(aMD5[2])) <= 500

			lBuffer := .T.
		Else
			SmSysDel(cMD5Addr)
			SmSysSet(cMD5Addr, cMD5+"|"+Str(nSecs, 10,0))
		Endif
	EndIf 

	If !lBuffer
		If Empty(::cError)
			cHtml := Rss2Html(oXml, ::nOrder, @::cError, ::aFilters, ::cInclude)
			If !Empty(::cCss)
				cHtml := "<header><style type='text/css'>"+::cCss+"</style></header>"+cHtml
			EndIf
			::lChanged := !File(cTempHtml) .Or. MD5(NVL(SmSysGet(ctempHtml), "")) != MD5(cHtml)
			SmSysSet(cTempHtml, cHtml)
		Else
			cUrlHtml := "ERR:"+::cError
		EndIf
	EndIf
EndIf

Return cUrlHtml

//-------------------------------------------------------------------
/*/{Protheus.doc} Add
Adiciona um filtro para tratamento do Rss

@param Uma expressão macro executável. Se a expressão retornar .F., o item do rss é ignorado.
		Para qualquer outro retorno o item do rss é incluído no html final

@return nil
@author thiago.santos
@since 17/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD AddFilter(cCondition) CLASS RssParser
aAdd(::aFilters, cCondition)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ClearFilter
Exclui todos os filtros aplicados

@return nil
@author thiago.santos
@since 17/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD ClearFilter() CLASS RssParser
::aFilters := {}

Return

METHOD LoadCss(cArqCss) CLASS RssParser
::cCss := MakeRead(cArqCss)
Return

//----------------------------------------------------------------------------------
/*/{Protheus.doc} Rss2Html
Transforma um objeto de um xml rs em um html

@ param xRss Um ou vários objetos obtidos a partir do 'parsing' do xml de um rss
@ param nOrder Definição da ordenação, que pode ser
		0 ou não informado: a ordem que vier do feed
		1 Ordenado por título de feed
		2 Ordenado por data - título de feed
		3 Ordenado por data - hora - Título de feed
@ param cError Parâmetro de saída que retornará um erro caso o processo ocorra mal
@ author Thiago Oliveira Santos 
@ version 1.0
@ since 13/03/2013
@ return aHtml Um array de 2 posições com as seguintes informações:
	1ª posição: uma array de 2 colunas para o cabeçalho dos canais, contendo:
		1 - A string html do cabeçalho
		2 - O título do canal
	2ª posição: uma array de 3 colunas para os itens dos canais, contendo:
		1 - Uma string html de um item do rss
		2 - O índice do canal
		3 - A data/hora de publicação
@ obs O resultado desta função deve ser usado para montar o html. O intuito desta função é
dar a oportunidade de reorganizar os resultados da forma que for adequada (por canal ou por data)
/*/
//--------------------------------------------------------------------------------------------------------
Static Function Rss2Html(xRss, nOrder, cError, aFilters, cInclude)
Local aRss       := GetXMLArr(xRss)
Local aCurHtml   := {} 
Local aHtml      := {}
Local aHtmlTmp   := {}
Local aCh        := {}
Local nCont      := 0
Local nTamAnt    := 0
Local nIdBase    := 0
Local cHtml      := ""
Local nLastCh    := 0
Local cLastDt    := ""
Default nOrder := 0
Default cInclude := ""

For nCont := 1 To Len(aRss)
	aHtmlTmp := Rss2aHtml(aRss[nCont], @cError, @nIdBase, aFilters)
	If !Empty(cError)
		Exit
	EndIf
	If Len(aHtml) == 0
		aHtml := aHtmlTmp
	Else
		nTamAnt := Len(aHtml[1])
		aSize(aHtml[1], nTamAnt + Len(aHtmlTmp[1]))
		aCopy(aHtmlTmp[1], aHtml[1],,, nTamAnt+1)
		nTamAnt := Len(aHtml[2])
		aSize(aHtml[2], nTamAnt	+ Len(aHtmlTmp[2]))
		aCopy(aHtmlTmp[2], aHtml[2],,, nTamAnt+1)
	EndIf
Next
If Empty(cError)
	aCh := aHtml[1]
	aHtml := aHtml[2]
	Do Case
		Case nOrder == 1 //Ordenado por título de feed
			aHtml := aSort(aHtml,,, {|arr1, arr2| aCh[arr1[2]][2] <= aCh[arr2[2]][2]})
		Case nOrder == 2 //Ordenado por data e título de feed
			aHtml := aSort(aHtml,,, {|arr1, arr2| Left(arr1[3], 8)+InverteStr(aCh[arr1[2]][2])+Right(arr1[3], 6);
													 >= Left(arr2[3], 8)+InverteStr(aCh[arr2[2]][2])+Right(arr2[3], 6)})
		Case nOrder == 3 //Ordenado por data, hora e título de feed
			aHtml := aSort(aHtml,,, {|arr1, arr2| arr1[3]+InverteStr(aCh[arr1[2]][2]);
													>= arr2[3]+InverteStr(aCh[arr2[2]][2])})
	EndCase
	For nCont = 1 to Len(aHtml)
		aCurHtml := aHtml[nCont]
		If nOrder == 2 .and. !(cLastDt == Left(aCurHtml[3], 8))
			cLastDt := Left(aCurHtml[3], 8)
			cHtml += MakeDiv(DTOC(STOD(cLastDt)), "data")
			cHtml += "<br/>"
		EndIf
		If nLastCh != aCurHtml[2]
			nLastCh := aCurHtml[2]
			cHtml += aCh[nLastCh][1]
			cHtml += "<br/>"
		EndIf
		cHtml += aCurHtml[1]
		cHtml += "<br/>"
	Next
	cHtml = CircunTag(cInclude+cHtml, "body")
EndIf
Return cHtml

//-------------------------------------------------------------------
/*/{Protheus.doc} RssValid
Verifica se o Xml recebido é um rss válido

@param oRss o xml do rss
@param cError a descrição do erro

@return Verdadeiro se o arquivo é válido, falso caso contrário
@author thiago.santos
@since 17/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RssValid(oRss, cError)
Local lRet       := .F.

If PropType(oRss:_FEED) != "O"
	Do Case
		Case PropType(oRss:_Rss) != "O"
			cError := STR0001 + " " + STR0002
		Case PropType(oRss:_Rss:_Version) != "O"
			cError := STR0001 + " " + STR0003
		Case oRss:_Rss:_Version:TEXT < "2.0"
			cError := STR0001 + " " + STR0004
		Case !(PropType(oRss:_Rss:_Channel)$"OA")
			cError := STR0001 + " " + STR0005
		Otherwise
			lRet := .T.
	EndCase
Else
	lRet := .T.
EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Rss2aHtml
Transforma um objeto de um xml rs em uma array com htmls para renderização em um browser

@ param oRss Objeto obtido a partir do 'parsing' do xml de um rss
@ param cError Parâmetro de saída que retornará um erro caso o processo ocorra mal
@ param nChBase Número base para o cálculo do id do channel (para facilitar na hora de juntar o resultado
		de várias chamadas consecutivas desta função
@ author Thiago Oliveira Santos 
@ version 1.0
@ since 13/03/2013
@ return aHtml Um array de 2 posições com as seguintes informações:
	1ª posição: uma array de 2 colunas para o cabeçalho dos canais, contendo:
		1 - A string html do cabeçalho
		2 - O título do canal
	2ª posição: uma array de 3 colunas para os itens dos canais, contendo:
		1 - Uma string html de um item do rss
		2 - O índice do canal
		3 - A data/hora de publicação
@ obs O resultado desta função deve ser usado para montar o html. O intuito desta função é
dar a oportunidade de reorganizar os resultados da forma que for adequada (por canal ou por data)

/*/
//--------------------------------------------------------------------------------------------------------
Static Function Rss2aHtml(oRss, cError, nChBase, aFilters)
Local aChannels  := {}
Local aItens     := {}
Local aHtmlCh    := {}
Local aHtml      := {}
Local cHtmlCh    := ""
Local cHtmlIt    := ""
Local nCntCh     := 0
Local nCntIt     := 0
Local dPubDate   := nil
Local uRet       := nil
Default nChBase  := 0

If RssValid(oRss, @cError)
	If PropType(oRss:_FEED) = "O"
		uRet := Feed2aHtml(oRss, @cError, @nChBase, aFilters)
	Else
		aChannels := GetXMLArr(oRss:_Rss:_Channel)
		For nCntCh := 1 To Len(aChannels)
			cHtmlCh := GetTitle(aChannels[nCntCh], "channel")
			cHtmlCh += GetDescr(aChannels[nCntCh], "channel")
			cHtmlCh += GetImage(aChannels[nCntCh], "channel")
			cHtmlCh := MakeDiv(cHtmlCh, "channel")
			aAdd(aHtmlCh, {cHtmlCh, GetValue(aChannels[nCntCh], "_TITLE")})
			aItens := GetXMLArr(aChannels[nCntCh]:_ITEM)
			For nCntIt := 1 To Len(aItens)
				If ItemValid(aItens[nCntit], aFilters)
					cHtmlIt := GetTitle(aItens[nCntit], "item")
					cHtmlIt += GetPubDt(aItens[nCntit], "item", @dPubDate)
					cHtmlIt += GetDescr(aItens[nCntit], "item")
					cHtmlIt := MakeDiv(cHtmlIt, "item")
					aAdd(aHtml, { cHtmlIt, nChBase+nCntCh, dPubDate })
				EndIf
			Next
		Next
		nChBase += Len(aChannels)
		uRet := {aHtmlCh, aHtml}
	EndIF 
EndIf

Return uRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ItemValid
Valida um item do rss aplicando os filtros cadastrados no mesmo

@param oNode0 Parte do xml do rss referente ao item
@param aFilters Filtros a testar

@return Verdadeiro se o item é valido, falso senão
@author thiago.santos
@since 17/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ItemValid(oNode0, aFilters)
Local nI
Local lRet := .T.
Local uRes

Private oNode := oNode0

For nI := 1 to Len(aFilters)
	uRes := PropType(&(aFilters[nI]), .T.)
	If Valtype(uRes) == "L" .And. uRes == .F.
		lRet := .F.
		Exit
	EndIf
Next

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetTitle
Formata a tag de título do rss ou item

@param oNode nó do xml referente ao título
@param cBaseClass Prefixo da classe da div a ser gerada

@return String html formatada
@author thiago.santos
@since 17/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetTitle(oNode, cBaseClass)
Local cTitle     := ""
Default cBaseClass := ""

cTitle := GetValue(oNode, "_TITLE")
cTitle := MakeLink(cTitle, oNode)

Return MakeDiv(cTitle, "title", cBaseClass)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetImage
Formata a tag de imagem do rss ou item

@param oNode nó do xml referente à imagem
@param cBaseClass Prefixo da classe da div a ser gerada

@return String html formatada
@author thiago.santos
@since 17/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetImage(oNode, cBaseClass)
Local cImage  := ""

If PropType(oNode:_IMAGE) = "O"
	cImage := GetValue(oNode, "_IMAGE:_TITLE")
	If PropType(oNode:_IMAGE:_URL) = "O"
		cImage := CircunTag(cImage, "img src='"+oNode:_IMAGE:_URL:TEXT+"'", "img")
	EndIf
	cImage := MakeLink(cImage, oNode)
EndIf

Return MakeDiv(cImage, "image", cBaseClass)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetPubDt
Formata a tag de data de publicação do rss ou item

@param oNode nó do xml referente à data de publicação
@param cBaseClass Prefixo da classe da div a ser gerada
@param dPub Parâmetro pra receber a data de publicação
@param cTag Nome da tag a ser analisada (padrão PUBDATE)

@return String html formatada
@author thiago.santos
@since 17/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetPubDt(oNode, cBaseClass, dPub, cTag)
Local cPubDate := ""
Default cTag := "PUBDATE"

cPubDate := GetValue(oNode, "_"+cTag)
dPub := Rss2AnsiDt(cPubDate) //Depois será analisado como transformar isso em data
Return MakeDiv(Left(cPubDate, Rat(" ", cPubDate)-1), "pubdate", cBaseClass)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetDescr
Formata a tag de descrição do canal ou do item

@param oNode nó do xml referente à descrição
@param cBaseClass Prefixo da classe da div a ser gerada
@param ctag Nome da tag a ser analisada (padrão Description)

@return String html formatada
@author thiago.santos
@since 20/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetDescr(oNode, cBaseClass, cTag)
Local cDesc := ""
Default cTag := "Description"
cDesc := GetValue(oNode, "_"+cTag)
//Links que existirem na descrição/sumário não podem abrir em mesma janela
cDesc := StrTran(cDesc, "<a ", "<a target='_blank' ")

Return MakeDiv(cDesc, "description", cBaseClass)

///-------------------------------------------------------------------------------------------------------------------
/// Funções utilitárias
///-------------------------------------------------------------------------------------------------------------------

//-------------------------------------------------------------------
/*/{Protheus.doc} GetValue
Obtém o valor da tag solicitada

@param oNode nó de onde a tag será obtida
@param cTag nome da tag a ser analisada
 
@return O conteúdo da tag
@author thiago.santos
@since 17/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetValue(oNode, cTag)
Local cTagMacro := "oNodep:"+cTag
Local cText     := ""
Private oNodep     := oNode //Joga o oNode em uma variável private para ser macro-executável

If Type(cTagMacro) = "O"
	cTagMacro += ":TEXT"
	cText := &cTagMacro
EndIf
Return cText

//-------------------------------------------------------------------
/*/{Protheus.doc} MakeLink
Cria um link tendo como conteúdo o texto informado, e ocmo url o conteúdo da tag link

@param cText conteúdo a ser exibido no link
@param oNode nó de onde se obterá a tab link

@return texto formatado com a tag "a" 
@author thiago.santos
@since 17/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MakeLink(cText, oNode)
Local cLink
If PropType(oNode:_LINK) = "O"
	cLink := oNode:_LINK:TEXT
	If Empty(cLink)
		If PropType(oNode:_LINK:_HREF) = "O"
			cLink := oNode:_LINK:_HREF:TEXT
		EndIf
	EndIf
	If Empty(cText)
		cText := oNode:_LINK:TEXT
	EndIf
	cText := CircunTag(cText, "a href='"+cLink+"'  target='_blank'", "a")
EndIf
Return cText

//-------------------------------------------------------------------
/*/{Protheus.doc} MakeDiv
Circunda o conteúdo informado em uma div

@param cContent conteúdo a circundar
@param cClass classe a utilizar na div
@param cBaseClass Prefixo da classe a utilizar na div

@return Texto formatado com a tag div
@author thiago.santos
@since 17/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MakeDiv(cContent, cClass, cBaseClass)
Local cRet := ""
If !Empty(cContent)
	If !Empty(cBaseClass)
		cClass := cBaseClass +"_"+cClass
	EndIf
	cClass := Lower(cClass)
	cRet := CircunTag(cContent, "div class='"+cClass+"'", "div")
EndIf
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetXmlArr
Retorna um array contendo o Nó passado por parâmetro. Caso o nó já seja um array, retorna ele mesmo

@param xNode nó a analisar

@return Um array com nós de xml
@author thiago.santos
@since 17/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetXMLArr(xNode)
Return Iif(VALTYPE(xNode) == "A",	xNode, { xNode })

//-------------------------------------------------------------------
/*/{Protheus.doc} CircunTag
Circunda o conteúdo com a tag informada

@param cContent conteúdo a circundar
@param cTagIni tag inicial
@param ctagFim tag final (padrão ser igual a ctagIni)

@return Texto com tag html formatada
@author thiago.santos
@since 17/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CircunTag(cContent, cTagIni, cTagFim)
Local cRet := ""
Default cTagFim := cTagIni

If !Empty(cContent)	
	cRet := "<"+cTagIni+Iif(Empty(cContent), "/>", ">"+cContent+"</"+cTagFim+">")
EndIf
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Rss2AnsiDt
Converte uma data recebida por RSS para o formato ANSI (ddMMaaHHmmss)

@param cDate Data a formatar

@return Data formatada
@author thiago.santos
@since 20/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Rss2AnsiDt(cDate)
Local cDay       := ""
Local cMon       := ""
Local cYea       := ""
Local cHora      := ""
Local aMeses     := { "Jan", "Feb|Fev",  "Mar",  "Apr|Abr", "May|Mai", "Jun", ;
						 "Jul", "Aug|Ago", "Sep|Set", "Oct|Out", "Nov", "Dec|Dez" }
Local cRet       := ""

If SubStr(cDate, 11,1) == "T"
	cRet := JustChars(cDate, "0123456789")
Else 
	cDate := SubStr(cDate, At(",", cDate)+2)
	cDay := Left(cDate, 2)
	cDate := SubStr(cDate, At(" ", cDate)+1)
	cMon := Left(cDate, 3)
	cMon := PadL(aScan(aMeses, {|cMes| cMon$cMes } ), 2, "0")
	cDate := SubStr(cDate, At(" ", cDate)+1)
	If at(" ", cDate) == 3
		cYea := "20"+Left(cDate, 2)
	Else
		cYea := Left(cDate, 4)
	EndIf
	cDate := SubStr(cDate, At(" ", cDate)+1)
	cHora := Padl(Left(cDate, At(":", cDate)-1), 2, "0")
	cDate := SubStr(cDate, At(":", cDate)+1)
	cHora += Padl(Left(cDate, At(":", cDate)-1), 2, "0")
	cDate := SubStr(cDate, At(":", cDate)+1)
	cHora += Padl(Left(cDate, At(" ", cDate)-1), 2, "0")
	cRet := cYea + cMon + cDay + cHora
EndIf
Return cRet

//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} InverteStr
Retorna a string passada por parametros com o valor de cada caracter invertido (256 - numero ascii).
É usado para fins de ordenação decrescente de um campo em índices compostos, quando os outros devem
ser crescentes

@ author Thiago
@ version 1.0
@ since 15/03/2013
@ return cRet a string com os caracteres invertidos
/*/
//--------------------------------------------------------------------------------------------------------
Static Function InverteStr(cStr)
Local cRet        := ""
Local nCont       := 0
For nCont := 1 to Len(cStr)
	cRet += Chr(256 - Asc(SubStr(cStr, nCont, 1)))
Next
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetRss
Baixa o Rss a partir do link informado

@param cLinkRSS O link de onde obter o RSS
@param cHeaderRet O header de retorno da consulta
@param cXml O texto com o xml retornado

@return 0 Se o xml foi obtido, -1 caso contrário.
@author thiago.santos
@since 17/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetRss(cLinkRSS, cHeaderRet, cXml)
Local nDivisor   := At("?", cLinkRSS)
Local cLink      := Left(cLinkRss, IIF(nDivisor <= 0, Len(cLinkRss), nDivisor-1))
Local cParam     := SubStr(cLinkRss, IIF(nDivisor <= 0, Len(cLinkRss), nDivisor)+1)
If FindFUnction("HTTPGet")
	cXml := HTTPGet ( cLink, cParam, 10,, @cHeaderRet )
Else
	cXml := ""
EndIf
Return IIF(Empty(cXml), -1, 0)

//-------------------------------------------------------------------
/*/{Protheus.doc} xMakeDir
Cria o caminho completo passado por parâmetro, caso o mesmo não exista

@param cPath Camiho a criar

@return nil
@author thiago.santos
@since 20/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function xMakeDir(cPath)
Local cAux  := ""
Local cAux2 := cPath
Local lsuccess := .T.
Local cSlash   := "\"

If At("\", cAux2) == 0
	cSlash := "/"
EndIf

If !EXISTDIR(cPath)
	While !Empty(cAux2)
		cAux += Left(cAux2, At(cSlash, cAux2))
		cAux2 := SubStr(cAux2, At(cSlash, cAux2)+1)
		If Len(cAux) > 3 .Or. SubStr(cAux, 2, 1) != ":" .Or. GetRemoteType() != 2
		If !Empty(cAux) .And. !EXISTDIR(cAux)
			If MakeDir(cAux) != 0
				lsuccess := .F.
				Exit
			EndIf
		EndIf
		EndIf
	End
EndIf

Return lsuccess

//-------------------------------------------------------------------
/*/{Protheus.doc} Feed2aHtml
Transforma um feed no padrão Confluence Syndication Feed (o utilizado no momento pela TOTVS) para html

@param oFeed Objeto com o feed obtido
@param cError Parâmetro de saída com a mensagem de erro ocorrida
@param nChBase Parâmetro de entrada e saída para contador do channel parseado,
				para renderização multi-feed.
@param aFilters Filtros a serem aplicados nos itens do channel

@return Um array com dois elementos: array de channels e array de itens de channel
@author thiago.santos
@since 17/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Feed2aHtml(oFeed, cError, nChBase, aFilters)
Local aChannels := {}
Local aHtmlCh   := {}
Local aHtml     := {}
Local nCntCh    := 0
Local nCntIt    := 0
Local dPubDate
Default nChBase := 0

aChannels := GetXMLArr(oFeed:_Feed)
For nCntCh := 1 To Len(aChannels)
	cHtmlCh := GetTitle(aChannels[nCntCh], "channel")
	cHtmlCh += GetDescr(aChannels[nCntCh], "channel")
	cHtmlCh += GetImage(aChannels[nCntCh], "channel")
	cHtmlCh := MakeDiv(cHtmlCh, "channel")
	aAdd(aHtmlCh, {cHtmlCh, GetValue(aChannels[nCntCh], "_TITLE")})
	If PropType(aChannels[nCntCh]:_ENTRY)$"OA"
		If ValType(aChannels[nCntCh]:_ENTRY) == "O"
			aItens := GetXMLArr(aChannels[nCntCh]:_ENTRY)
		Else
			aItens := aChannels[nCntCh]:_ENTRY
		EndIf
		For nCntIt := 1 To Len(aItens)
			If ItemValid(aItens[nCntit], aFilters)
				cHtmlIt := GetTitle(aItens[nCntit], "item")
				cHtmlIt += GetPubDt(aItens[nCntit], "item", @dPubDate, "UPDATED")
				cHtmlIt += GetDescr(aItens[nCntit], "channel", "SUMMARY")
				cHtmlIt := MakeDiv(cHtmlIt, "item")
				aAdd(aHtml, { cHtmlIt, nChBase+nCntCh, dPubDate })
			EndIf
		Next
		nChBase += Len(aChannels)
	EndIf
Next
nChBase += Len(aChannels)
Return {aHtmlCh, aHtml}

//-------------------------------------------------------------------
/*/{Protheus.doc} TypeProp
Função para testar o tipo de retorno de um bloco de código

@param bBlock bloco de código a testar
@param lExecute Determina se o valor a retornar é o resultado de execução ou o tipo do bloco.

@return O tipo de retorno do bloco de código ou o valor de execução caso o mesmo seja válido
@author thiago.santos
@since 17/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function TypeProp(bBlock, lExecute)
Local cType      := ""
Local uRet       := nil
Local bError := ErrorBlock( { |oError| cType := "U" } )
Default lExecute := .F.

BEGIN SEQUENCE
	uRet := Eval(bBlock)
	cType := ValType(uRet)
END
ErrorBlock(bError)
Return IIF(lExecute, uRet, cType)

//-------------------------------------------------------------------
/*/{Protheus.doc} JustChars
Retorna apenas os caracteres aceitos

@param cStr string a analisar
@param cAccept Lista de caracteres a serem aceitos

@return String tratada
@author thiago.santos
@since 17/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JustChars(cStr, cAccept)
local cRet := ""
Local nI := 0
Local cChar := ""

For nI := 1 to Len(cStr)
	If (cChar := Substr(cStr, nI, 1))$cAccept
		cRet += cChar
	Endif
Next
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Join
Une os elementos de um array separando pelo caracter cSep (padrão PIPE)

@param aArr array a unir os elementos
@param cSep separador a utilizar

@return Return
@author thiago.santos
@since 17/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Join(aArr, cSep)
Local cRet := ""
Local nI

Default cSep := "|"

For nI := 1 To Len(aArr)
	If nI > 1
		cRet += cSep
	EndIf
	cRet += Any2Str(aArr[nI])
Next

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} RemTag
Remove a tag especificada do nó passado por parâmetro

@param oTag tag a ser analisada
@param cTag tag a remover

@return Sempre verdadeiro
@author thiago.santos
@since 17/05/2013
@version 1.0
@obs Esta função, apesar de ser estática, pode se usada por meio de blocos de código
	executados nos filtros de itens de feed. Por isso ela não deve ser apagada, mesmo
	com o devStudio acusando ela como não utilizada
/*/
//-------------------------------------------------------------------
Static Function RemTag(oTag, cTag)
Local nAt1
Local nAt2

Do While (nAt1 := At("<"+cTag, oTag:TEXT)) > 0
	nAt2 := At("/"+cTag+">", oTag:TEXT)
	If nAt2 == 0
		For nAt2 := nAt1 To Len(oTag:Text) Step 2
			If SubStr(oTag:Text, nAt2, 2) == "/>"
				nAt2 -= Len(cTag)
				Exit
			EndIf
		End
	EndIf
	oTag:TEXT := Left(oTag:TEXT, nAt1-1)+SubStr(oTag:TEXT,nAt2+Len(cTag)+2)
End

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} RemQuebra
Remove tags que geram quebra de texto (<br> e <p>) 

@param oTag tag a ser analisada

@return Sempre verdadeiro
@author thiago.santos
@since 17/05/2013
@version 1.0
@obs Esta função, apesar de ser estática, pode se usada por meio de blocos de código
	executados nos filtros de itens de feed. Por isso ela não deve ser apagada, mesmo
	com o devStudio acusando ela como não utilizada
/*/
//-------------------------------------------------------------------
Static Function RemQuebra(oTag)
Local cRet := Strtran(oTag:TEXT, "<br/>", "")

cRet := Strtran(oTag:TEXT, "<p>", "")
cRet := Strtran(cRet, "</p>", "")
oTag:TEXT := cRet

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} Any2Str
Converte qualquer valor para uma representação Str do mesmo.
Tal representação é convertível para o formato original via macro execução.

@param uValor Valor a transformar em String

@return uValor convertido para String
@author thiago.santos
@since 03/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function Any2Str(uValor)
Local uRet
Local cType      := ValType(uValor)
Local nDecs      := 0
Local nTst       := 0
Do case
	Case cType == "N"
		uRet := cValtoChar(uValor)
	Case cType == "D"
		uRet := 'STOD("'+DTOS(uValor)+'")'
	Case cType == "L"
		uRet := IIF(uValor, ".T.", ".F.")
	Case cType == "U"
		uRet := "nil"
	Otherwise	//Se não for nenhum dos acima considera como String (tipo C)
		uValor := StrTran(uValor, chr(13), '"+chr(13)+"')
		uValor := StrTran(uValor, chr(10), '"+chr(10)+"')
		uValor := StrTran(uValor, '"', '"+'+"'"+'"'+"'"+'+"') // "+'"'+"
		uRet := '"'+uValor+'"'
EndCase
Return uRet