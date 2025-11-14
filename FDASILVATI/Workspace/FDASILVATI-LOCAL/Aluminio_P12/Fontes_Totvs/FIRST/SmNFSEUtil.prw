#include 'totvs.ch'

CLASS NFSeTramite
	DATA cURL
	DATA cIdEnt
	DATA cCodMun
	DATA oWS

	METHOD New(cURL, cIdEnt) CONSTRUCTOR
	METHOD GetXML(cIdNota)

ENDCLASS

//-----------------------------------------------------------------
METHOD New(cURL, cIdEnt, cCodMun) CLASS NFSeTramite
Default cURL:= PadR(GetMv("MV_SPEDURL"),250)
Default cIdEnt := GetIdEnt()
Default cCodMun := FWFilManut(cFilAnt)[3][1][16]
Self:cURL := cURL
Self:cIdEnt := cIdEnt
Self:cCodMun := cCodMun
Self:oWS := WsNFSE001():New()
Return

METHOD GetXML(cIdNota, cMsg) CLASS NFSeTramite
Local lRet
Local lRetWSOk := .F.

PrepWS(self, "/NFSE001.apw")
self:oWS:nDIASPARAEXCLUSAO     := 0
self:oWS:OWSNFSEID:OWSNOTAS    := NFSe001_ARRAYOFNFSESID1():New()
      
aadd(self:oWS:OWSNFSEID:OWSNOTAS:OWSNFSESID1, NFSE001_NFSES1():New())
self:oWS:OWSNFSEID:OWSNOTAS:OWSNFSESID1[1]:CCODMUN			:= self:cCodMun
self:oWS:OWSNFSEID:OWSNOTAS:OWSNFSESID1[1]:cID				:= cIdNota
self:oWS:OWSNFSEID:OWSNOTAS:OWSNFSESID1[1]:cXML				:= " "
self:oWS:OWSNFSEID:OWSNOTAS:OWSNFSESID1[1]:CNFSECANCELADA	:= " "               

lRetWSOk:= self:oWS:RETORNANFSE()
If !lRetWSOk
	Aviso("NFSE",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"OK"},3)
	lRet:= .F.
ElseIf lRetWSOk 
	If lRet := (Len(self:oWs:oWsRetornaNfseResult:OWSNOTAS:OWSNFSES5) > 0)
		cMsg := AllTrim(self:oWs:oWsRetornaNfseResult:OWSNOTAS:OWSNFSES5[1]:oWSNFE:cXMLERP)
	EndIf
EndIf

Return lRet

/*/{Protheus} PrepWS
	Função para preparação de um WS para comunicação com o TSS
@author thiago.santos
@since 20/09/2013
@version 1.0

@param oWS, object, Instância do WS
@param cURL, character, URL do TSS
@param cIdEnt, character, ID da entidade
@param cWS, character, Nome do webservice

/*/
Static Function PrepWS(self, cWS)

self:oWS:cUSERTOKEN	:= "TOTVS"
self:oWS:cID_ENT	:= self:cIdEnt
self:oWS:_URL		:= AllTrim(self:cURL)+cWS
self:oWS:cCodMun	:= self:cCodMun
Return

/*/{Protheus} SmGetCFPS
	Função para obter o código de CFPS
@author thiago.santos
@since 20/09/2013
@version 1.0

@param cPrestador, array, informações do prestador {Cod. municipio}
@param cTomador, array, informações do tomador {Cod. municipio}
@param cPrestacao, array, informações do prestacao {Cod. municipio}
@param cTCFPS, character, Tipo do CFPS (1 - para tomador, 2 - em bens de terceiros por conta do tomador) (padrão 1)

@description

Abaixo segue a tabela de CFPS, para conferencia da regra aplicad 
CFPS|DESCRICAO 
9201|Para Tomador ou Destinatário estabelecido ou domiciliado no município
9202|Para Tomador ou Destinatário estabelecido ou domiciliado fora do município
9203|Para Tomador ou Destinatário estabelecido ou domiciliado em outro estado da federação
9204|Para Tomador ou Destinatário estabelecido ou domiciliado no exterior
9205|Fora do Município para Tomador ou Destinatário estabelecido ou domiciliado no estado de Santa Catarina
9206|Fora do Município para Tomador ou Destinatário estabelecido ou domiciliado em outro Estado da Federação
9207|Fora do Município para Tomador ou Destinatário estabelecido ou domiciliado no exterior
9208|Em bens de terceiros por conta de Tomador ou Destinatário estabelecido ou domiciliado no Município
9209|Em bens de terceiros por conta de Tomador ou Destinatário estabelecido ou domiciliado fora do município
9210|Em bens de terceiros por conta de Tomador ou Destinatário estabelecido ou domiciliado em outro estado da federação
9211|Em bens de terceiros por conta de Tomador ou Destinatário estabelecido ou domiciliado no exterior

/*/
Function SmGetCFPS(cPrestador, cTomador, cPrestacao, cTCFPS)
Local cRet

//CFPS para Tomador
If Empty(cTCFPS) .Or. cTCFPS == "1"
	//Prestação no município
	If cPrestador == cPrestacao
		//Mesmo município de prestador, tomador e de prestação
		If cPrestador == cTomador
			cRet := "9201"
		//tomador fora do município mas no mesmo Estado
		ElseIf Left(cPrestador, 2) == Left(cTomador, 2) .And. cPrestador != cTomador
			cRet := "9202"
		//tomador no exterior
		ElseIf cPrestador != cTomador .And. Left(cTomador, 2) == "99"
			cRet := "9204"
		//tomador de outro Estado
		ElseIf Left(cPrestador, 2) != Left(cTomador, 2)
			cRet := "9203"
		EndIf
	//CFPS para bem de terceiro por conta de Tomador
	Else
		//Mesmo estado do prestador
		If Left(cPrestador, 2) == Left(cTomador, 2)
			cRet := "9205"
		//Tomador no exterior
		ElseIf Left(cTomador, 2) == "99"
			cRet := "9207"
		//tomador no outro Estado
		Else
			cRet := "9206"
		EndIf
	EndIf
Else
	//Mesmo município de prestador, tomador e de prestação
	If cPrestador == cTomador
		cRet := "9208"
	//tomador fora do município mas no mesmo Estado
	ElseIf Left(cPrestador, 2) == Left(cTomador, 2) .And. cPrestador != cTomador
		cRet := "9209"
	//tomador no exterior
	ElseIf cPrestador != cTomador .And. Left(cTomador, 2) == "99"
		cRet := "9211"
	//tomador de outro Estado
	ElseIf Left(cPrestador, 2) != Left(cTomador, 2)
		cRet := "9210"
	EndIf
EndIf

Return cRet


Function SmInscrMun(cCodMun)
Local aMun := {}
Local cMun := Alltrim(cCodMun)

// Adicionar os códigos dos municípios sem considerar os dois primeiros dígitos
aAdd(aMun, "13807")

Return aScan(aMun, Iif(Len(cMun) > 5, Right(cMun,5), cMun)) != 0