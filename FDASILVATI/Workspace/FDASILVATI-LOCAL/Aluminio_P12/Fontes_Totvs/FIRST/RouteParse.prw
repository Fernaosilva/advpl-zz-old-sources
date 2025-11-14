#include 'Totvs.ch'
#include "RouteParse.ch"
#include "shell.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} RouteParse
Rotina que faz comunicação com o API do Google Maps para gerar a Sugestão de Rota de Entrega

@Param cRota código da rota de entrega

@return Return
@author Guilherme spadaccia
@since 11/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function RouteParse(cRota)

Local oRoute     := RouteParser():New(,)
Local aRtOtimz   := ""

oRoute:cInclude := ""
aRtOtimz := oRoute:Parse(cRota)

If !EMpty(aRtOtimz)
	MontURL(aRtOtimz)
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} RouteParser
Classe para manipulação da rota

@return Return
@author Guilherme spadaccia
@since 11/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
CLASS RouteParser

DATA cBasePath
DATA cRoute
DATA aFilters
DATA lChanged
DATA cError
DATA cInclude

METHOD New(cRoute, cBasePath, cUrlBase) CONSTRUCTOR
METHOD Parse(cLinkRoute, cLinkParam)
METHOD AddFilter(cCondition)
METHOD ClearFilter()

ENDCLASS

//-------------------------------------------------------------------
/*/{Protheus.doc} New
Construtor da classe

@param cRota Rota que terá o caminho gerado
@param cBasePath Path padrão para gravação do html temporário
@param cUrlBase Url base para montar a url retornada pelo método Parse
@param lMD5 Se tem controle de MD5 para conversão do route em html

@author Guilherme Spadaccia
@since 11/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD New(cRoute) CLASS RouteParser

self:cRoute    := cRoute
self:lChanged  := .F.
self:cError    := ""
self:cInclude  := ""

Default self:cRoute := "http://maps.googleapis.com/maps/api/directions/xml" //link de acesso a API do Google Maps

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Parse
Converte as informações da rota em html e retorna o url para acesso

@param cRota link da rota para ser baixado e convertido

@return URL para acesso do html gerado
@author Guilherme SPadaccia
@since 11/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
METHOD Parse(cRota) CLASS RouteParser
//O caminho completo do html temporário (mesma pasta que o ini do smartclient)
Local oXml       := nil
//Diretório base para salvar a rota e html temporário, e onde o down.jar é encontrado
//Path com / no lugar de \ para ser usado em linha de comando do java
Local cXml       := ""
Local cWarning   := ""
Local cHeaderRet := ""
Local aRota      := {}
Local cLinkRoute := self:cRoute
Local cLinkParam := ""
Local nTam       := 0
Local nX         := 0
Local oAux
Local cMsgErro

//Define os endereços a serem buscados 
aRota := CreatURL(cRota)
nTam := Len(aRota)

cLinkParam += "origin=" + aRota[1] //Origem é obrigatória
cLinkParam += "&destination=" + aRota[1] //Destino não é obrigatório e pode ser o mesmo que a origem
cLinkParam += "&waypoints=optimize:true|" // Utiliza o percurso por Waypoints optimizado

//Inclui os endereços da Rota
For nX := 2 To Len(aRota)
	cLinkParam += aRota[nX] + "|"
Next nX
cLinkParam += "&sensor=false&language=pt-br"//define que a linguagem será em portugues

self:cError := ""
self:lChanged := .F.

//O xml da rota a ser baixado
If GetRoute(cLinkRoute, cLinkParam, @cHeaderRet, @cXml) != 0
	self:cError := "Erro"
EndIf

aHtml := {}

If Empty(self:cError)
	oXml := XmlParser(cXml, "_", @self:cError, @cWarning)
	
	If (oAux := XmlChildEx (oXml, "_DIRECTIONSRESPONSE")) == nil ;
	.Or. oAux:_Status:Text == "ZERO_RESULTS" ;
	.Or. (oAux := XmlChildEx (oAux, "_ROUTE")) == nil ;
	.Or. (oAux := XmlChildEx (oAux, "_LEG")) == nil
	//
		self:cError := "Erro"
		If (oAux := XmlChildEx (oXml, "_DIRECTIONSRESPONSE")) == nil ;
		.Or. oAux:_Status:Text == "MAX_WAYPOINTS_EXCEEDED" 
			cMsgErro := "Sua rota ultrapassou o limite de da API, possui mais de oito endereços de parada"
		EndIf
	EndIf
EndIf



Default cXml := ""
If !Empty(self:cError)
	//Tratamento de erro
	If Empty(cMsgErro)
		Help(2,"ErroGoogle",STR0001,STR0002)
	Else
		Help(2,"ErroGoogle",STR0001,cMsgErro)
	EndIf
Else
	aHtml := Route2Html(oXml, @self:cError, self:aFilters, self:cInclude)
EndIf

Return aHtml

//-------------------------------------------------------------------
/*/{Protheus.doc} GetRoute
Baixa a Rota a partir do link informado

@param cLinkRoute O link de onde obter a rota
@param cHeaderRet O header de retorno da consulta
@param cXml O texto com o xml retornado

@return 0 Se o xml foi obtido, -1 caso contrário.
@author Guilherme SPadaccia
@since 11/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetRoute(cLinkRoute, cLinkParam, cHeaderRet, cXml)
Local cLink := cLinkRoute
Local cParam:= cLinkParam

If FindFUnction("HTTPGet")
	cXml := HTTPGet ( cLink, cParam, 120,, @cHeaderRet )
Else
	cXml := ""
EndIf
Return IIF(Empty(cXml), -1, 0)

//----------------------------------------------------------------------------------
/*/{Protheus.doc} Route2Html
Transforma o XML passado pelo Google em um HTML

@ param xRoute Um ou vários objetos obtidos a partir do 'parsing' do xml
@ param cError Parâmetro de saída que retornará um erro caso o processo ocorra mal
@ author Guilherme Spadaccia
@ version 1.0
@ since 13/03/2013
@ return cHtml String contendo o HTML gerado
/*/
//--------------------------------------------------------------------------------------------------------
Static Function Route2Html(xRoute, cError, aFilters, cInclude)
Local aRoute     := GetXMLArr(xRoute)
Local aHtml      := {}
Local aHtmlTmp   := {}
Local nCount     := 0
Local nTamAnt    := 0
Local nIdBase    := 0
Default cInclude := ""

For nCount := 1 To Len(aRoute)
	aHtmlTmp := Route2aHtml(aRoute[nCount], @cError, @nIdBase, aFilters)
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
Return aHtml

//-------------------------------------------------------------------
/*/{Protheus.doc} Rss2aHtml
Transforma um objeto de um xml rs em uma array com htmls para renderização em um browser

@ param oRoute Objeto obtido a partir do 'parsing' do xml de um rss
@ param cError Parâmetro de saída que retornará um erro caso o processo ocorra mal
@ param nChBase Número base para o cálculo do id do channel (para facilitar na hora de juntar o resultado
		de várias chamadas consecutivas desta função
@ author Guilherme Spadaccia
@ version 1.0
@ since 13/03/2013
@ return aHtml Array com os endereços de entrega

/*/
//--------------------------------------------------------------------------------------------------------
Static Function Route2aHtml(oRoute, cError, nChBase, aFilters)
local aLeg    := {}
Local aHtml      := {}
Local nX         := 0


aLeg := GetXMLArr(oRoute:_DIRECTIONSRESPONSE:_Route:_Leg)

For nX := 1 To Len(aLeg)
	If Len(aLeg) == 1
		Aadd(aHtml, Alltrim(oRoute:_DIRECTIONSRESPONSE:_Route:_Leg:_Start_Address:Text))
	Else
		Aadd(aHtml, Alltrim(oRoute:_DIRECTIONSRESPONSE:_Route:_Leg[nX]:_Start_Address:Text))
	EndIf
Next

Return aHtml

//-------------------------------------------------------------------
/*/{Protheus.doc} CreatURL(cRota)
Gera a URL que deve ser passada ao Google

@param cRota Código da rota de entrega

@return Um array com nós de xml
@author Guilherme Spadaccia
@since 11/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CreatURL(cRota)
Local cEnd       := ""
Local cRua       := ""
Local cNumero    := ""
local cFilEnd    := ""
Local cBairroAlt := ""
Local cMunAlt    := ""
Local cEstAlt    := ""
Local aRet       := {}
Local oFil       := FilialHash():New()
DbSelectArea("SA2")
DbSetOrder(1)

DbSelectArea("SA1")
DbSetOrder(1)

DbSelectArea("SC5")
DbSetOrder(7)

cEnd := oFil:Get("ENDERECO")
cRua := RetRua(cEnd)
cNumero := RetNum(cEnd)
cEnd := cRua + " " + cNumero

cFilEnd := Strtran(cEnd," ","+")+"," +Strtran(Alltrim(oFil:Get("BAIRRO"))," ","+") + "," + Strtran(Alltrim(oFil:Get("MUNICIPIO"))," ","+") + "," + Alltrim(oFil:Get("ESTADO"))

Aadd(aRet, cFilEnd)

If SC5->(DbSeek(xFilial("SC5")+cRota))
	While !SC5->(EOF()) .And. cRota == SC5->C5_ROTENTR
		If SA1->(DbSeek(xFilial("SA1")+SC5->C5_PESSOA))
			If !Empty(SC5->C5_ENDALT)
				//Tratamento caso o cliente utilize endereço alternativo
				If SA2->(DbSeek(xFilial("SA2")+SC5->C5_PESSOA+"2"+SC5->C5_ENDALT))
					cEnd := SA2->A2_END
					cBairroAlt := SA2->A2_BAIRRO
					cMunAlt := SA2->A2_MUN
					cEstAlt := SA2->A2_EST
				Else
					cEnd := SA1->A1_END
				EndIf
			Else
				cEnd := SA1->A1_END
			EndIf
			cRua := RetRua(cEnd)
			cNumero := RetNum(cEnd)
			cEnd := cRua + " " + cNumero
			
			cEnd := Strtran(cEnd," ","+")+"," +Strtran(Alltrim(Iif(!Empty(cBairroAlt),cBairroAlt,SA1->A1_BAIRRO))," ","+");
			        +","+ Strtran(Alltrim(Iif(!Empty(cMunAlt),cMunAlt,SA1->A1_MUN))," ","+");
			        + "," + Iif(!Empty(cEstAlt),cEstAlt,SA1->A1_EST)
			
			cEnd := NoAcento(cEnd)

			If aScan(aRet, cEnd) == 0
				Aadd(aRet, cEnd)
			EndIf
		EndIf
		cEnd := ""
		cBairroAlt := ""
		cMunAlt := ""
		cEstAlt := ""
		SC5->(DbSkip())
	End
EndIf
Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} RetRua(cEnd)
Retorna apenas a rua do campo de Endereço do cadastro de pessoa

@author Guilherme Spadaccia
@since 11/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RetRua(cEnd)
Return Alltrim(SUBSTR(cEnd, 1, AT(",", cEnd) - 1))

//-------------------------------------------------------------------
/*/{Protheus.doc} RetNum(cEnd)
Retorna apenas o numero da rua do campo de Endereço do cadastro de pessoa

@author Guilherme Spadaccia
@since 11/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RetNum(cEnd)
Local cRet     := ""
Local cEndCorr := Alltrim(SUBSTR(cEnd, AT(",", cEnd) + 2))//remove o que tem antes da primeira virgula
cRet := Alltrim(SUBSTR(cEndCorr, 1, AT(",", cEndCorr) - 1))
If cRet == ""
	cRet := Alltrim(cEndCorr)
EndIf
Return cRet 

//-------------------------------------------------------------------
/*/{Protheus.doc} MontURL(aRtOtimz)
Monta a URL que abrirá o Google Maps

@author Guilherme Spadaccia
@since 11/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MontURL(aRtOtimz)
Local nI         := 0
Local cURL       := "https://www.google.com/maps/dir/" //"https://maps.google.com/maps?saddr="

If Len(aRtOtimz) <= 24
	//Corrige todos endereços para serem aceitos nas urls
	For nI := 1 To Len(aRtOtimz)
		aRtOtimz[nI] := Strtran(aRtOtimz[nI]," ","+")
	Next nI
	
	nI := 0
	cURL += NoAcento(aRtOtimz[1])//Inclui o primeiro destino como saída
	//cURL += "&daddr="+NoAcento(aRtOtimz[2])//define segundo endereço como chegada
	//cURL += "&mrad="
	
	//Preenche os pontos de desvio
	For nI := 2 To Len(aRtOtimz)
		cURL += "/"+NoAcento(aRtOtimz[nI])
		//If nI < Len(aRtOtimz)
			//cURL += "+to:"
		//EndIf
	Next nI
	
	//If Len(aRtOtimz) > 2
		//cURL += "+to:"
	//EndIf
	cURL += "/"+aRtOtimz[1] //Define o ponto de saida como o de chegada
	
	ShellExecute("open", cURL,"","",SW_SHOW)
Else
	Help(2,"GoogleERROR",STR0003,STR0004)
EndIf
Return


//TODO - Alterar as funções GetXMLArr e GetValue quando for corrigida a herança das classes de tratamento de XML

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


Static Function NoAcento(cString)
Local cChar  := ""
Local nX     := 0 
Local nY     := 0
Local cVogal := "aeiouAEIOU"
Local cAgudo := "áéíóú"+"ÁÉÍÓÚ"
Local cCircu := "âêîôû"+"ÂÊÎÔÛ"
Local cTrema := "äëïöü"+"ÄËÏÖÜ"
Local cCrase := "àèìòù"+"ÀÈÌÒÙ" 
Local cTio   := "ÃÕãõ"
Local cCecid := "çÇ"

For nX:= 1 To Len(cString)
	cChar:=SubStr(cString, nX, 1)
	IF cChar$cAgudo+cCircu+cTrema+cCecid+cTio+cCrase
		nY:= At(cChar,cAgudo)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf
		nY:= At(cChar,cCircu)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf
		nY:= At(cChar,cTrema)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf
		nY:= At(cChar,cCrase)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf		
		nY:= At(cChar,cTio)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr("AOao",nY,1))
		EndIf		
		nY:= At(cChar,cCecid)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr("cC",nY,1))
		EndIf
	Endif
Next
For nX:=1 To Len(cString)
	cChar:=SubStr(cString, nX, 1)
	If Asc(cChar) < 32 .Or. Asc(cChar) > 123
		cString:=StrTran(cString,cChar,".")
	Endif
Next nX

Return cString