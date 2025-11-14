#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
//#INCLUDE "TOTVSWEBSRV.CH"

//----------------------------------------------------------------------------//
// Integração Juridica.
//----------------------------------------------------------------------------//
WsService IntegracaoJuridica Description "Integração Juridica"

	WsData cXML			As String
	//WsData aXML			As Array Of String
	WsData cXMLResp	As String

	WsMethod Processo	 Description "Processo."
	WsMethod Despesa	 Description "Despesa."
	WsMethod Garantia	 Description "Garantia." 
	WsMethod Follow_Up Description "Follow_Up."
	WsMethod Andamento Description "Andamento."
	WSMethod Valores   Description "Valores."

EndWsService

WsMethod Processo WsReceive cXML WsSend cXMLResp WsService IntegracaoJuridica
Local lRet  := .T.
Local aSucesso

	aSucesso   := WsOpera(::cXML, "NSZ", "processo", "JA114PROC")
	lRet       := aSucesso[1]
	::cXMLResp := aSucesso[2]

	If !lRet
		SetSoapFault('Erro', ::cXMLResp)
	EndIf

Return lRet

WsMethod Despesa WsReceive cXML WsSend cXMLResp WsService IntegracaoJuridica
Local lRet  := .T.
Local aSucesso

	aSucesso   := WsOpera(::cXML, "NT3", "despesa", "JA114DESP")
	lRet       := aSucesso[1]
	::cXMLResp := aSucesso[2]

	If !lRet
		SetSoapFault('Erro', ::cXMLResp)
	EndIf

Return lRet

WsMethod Follow_Up WsReceive cXML WsSend cXMLResp WsService IntegracaoJuridica
Local lRet  := .T.
Local aSucesso

	aSucesso   := WsOpera(::cXML, "NTA", "follow_up", "JA114Follow")
	lRet       := aSucesso[1]
	::cXMLResp := aSucesso[2]

	If !lRet
		SetSoapFault('Erro', ::cXMLResp)
	EndIf

Return lRet

WsMethod Valores WsReceive cXML WsSend cXMLResp WsService IntegracaoJuridica
Local lRet  := .T.
Local aSucesso

	aSucesso   := WsOpera(::cXML, "NSY", "valores", "JA114VALORES")
	lRet       := aSucesso[1]
	::cXMLResp := aSucesso[2]

	If !lRet
		SetSoapFault('Erro', ::cXMLResp)
	EndIf

Return lRet

WsMethod Andamento WsReceive cXML WsSend cXMLResp WsService IntegracaoJuridica
Local lRet  := .T.
Local aSucesso

	aSucesso   := WsOpera(::cXML, "NT4", "andamento", "JA114Andam")
	lRet       := aSucesso[1]
	::cXMLResp := aSucesso[2]

	If !lRet
		SetSoapFault('Erro', ::cXMLResp)
	EndIf

Return lRet

WsMethod Garantia WsReceive cXML WsSend cXMLResp WsService IntegracaoJuridica
Local lRet  := .T.
Local aSucesso

	aSucesso   := WsOpera(::cXML, "NT2", "garantia", "JA114GARAN")
	lRet       := aSucesso[1]
	::cXMLResp := aSucesso[2]

	If !lRet
		SetSoapFault('Erro', ::cXMLResp)
	EndIf

Return lRet

Function WsOpera(cXML, cTabela, cTipo, cFunction)
Local lRet     := .T.
Local aRet     := {.T., ""}
local aOpera   := {}
Local aSucesso := {}
Local cBlock   := "{|x| "+cFunction+"(x)}"
Local oXml     := tXmlManager():NEW()

	aSucesso := WsJuriPos(oXML, cTipo, cXML)
	If aSucesso[1]
		aOpera := Eval(&cBlock,aSucesso[2])
		aRet[1] := aOpera[1]
		aRet[2] := Get_XML_Resp(aOpera)
		
		WsLog(aOpera[1], aOpera[4], aOpera[6], aOpera[5], aOpera[3], aOpera[7], cXML)  		
	Else
		aRet[1] := .F.
		aRet[2] := aSucesso[3]
	EndIf 		
	
Return aRet

Function WsJuriPos(oXML, cTipo, cXML)
Local aRet   := {.F., {}, ""}
Local aNodes := {}
Local nQtd   := 0

	If oXml:Parse(cXML)
		if oXml:XPathHasNode("//"+cTipo)
			If oXml:DOMSiblingCount() == 1
				nQtd := oXml:DOMChildCount()
				if oXml:DOMChildNode()
					While nQtd > 0
						If oXml:DOMChildNode()
							aNodes := GetFilho(oXml, aNodes)
						Else
							aAdd(aNodes, {oXml:cName, alltrim(oXml:cText)})
						EndIf
						oXml:DOMNextNode()
						nQtd--
					End
					aRet := {.T., aNodes, ""}
				EndIf
			Else
				aRet := {.F., {}, "Erro(Qtd <> 1): "+oXML:Error()}
			EndIf
		Else
			aRet := {.F., {}, "Erro(XPathHasNode): "+oXML:Error()}
		Endif
	Else
		aRet := {.F., {}, "Erro ao parsear: "+oXML:Error()}
	EndIf

Return aRet

Static Function GetFilho(oXml, aNodes)
Local nQtd := 0
Local nPos := 0

	If oXml:DOMParentNode()
		nQtd := oXml:DOMChildCount()
		nPos := aScan( aNodes, { |x| x[1] == oXml:CNAME } )
		If nPos == 0
			aAdd(aNodes, {oXml:CNAME, {}})
			nPos := Len(aNodes)
		EndIf
		if oXml:DOMChildNode()
			aAdd(aNodes[nPos][2], {})
			nAux := LEN(aNodes[nPos][2])
			While nQtd > 0
				aAdd(aNodes[nPos][2][nAux], {oXml:cName, alltrim(oXml:cText)})
				oXml:DOMNextNode()
				nQtd--
			End
		EndIf
		oXml:DOMParentNode()
	EndIf

Return aNodes

/*
Static Function Get_A_Dados(cTipo, aDePara, cPos)
Local aRet := {}
Local nQtd := Len(aDePara)
Local nI

	For nI := 1 to nQtd          7
		aAdd(aRet, {aDePara[nI][1], oXml:XPathGetNodeValue("//"+cTipo+"["+cPos+"]/"+aDePara[nI][2]) })
	Next

Return aRet
*/
Static Function Get_XML_Resp(aRet)
Local cRet := ""

	cRet += '<?xml version="1.0" encoding="UTF-8"?>'
	cRet += "<response>"
	If !Empty(aRet)
		cRet += "	<status>"+IIF(aRet[1], "1", "0")+"</status>"
		cRet += "	<id_protheus>"+aRet[2]+"</id_protheus>"
		cRet += "	<observacao>"+aRet[3]+"</observacao>"
		cRet += "</response>"
	Else
		cRet += "	<status>0</status>"
		cRet += "	<id_protheus>-1</id_protheus>"
		cRet += "	<observacao>Erro interno</observacao>"
		cRet += "</response>"		
	EndIF

Return cRet     

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA114GetErr
Função utilizada para retornar o erro do Model
@author Clovis Eduardo Teixeira
@since 01/10/2010
@version 1.0
/*/
//------------------------------------------------------------------- 
Static Function WsLog(lImport, cMetodo, cIdEnv, cIdGer, cObs, cMovimento, cXML) 

ChkFile("NWT")

	RecLock('NWT', .T.)
	
	  if lImport
			NWT->NWT_FLAG  := "1"
		Else
			NWT->NWT_FLAG  := "2"
		Endif
				 
		NWT->NWT_COD   := GetSXENum("NWT","NWT_COD")		
		NWT->NWT_DATA  := Date()  
    NWT->NWT_HORA  := Time()
		NWT_METO       := cMetodo
		NWT_OPER       := cMovimento
		NWT_IDENV      := cIdEnv
		NWT_IDGER      := cIdGer
		NWT_OBS        := cObs
		NWT_XML        := cXML  
				
	MsUnlock()    
	
	If __lSX8
		ConfirmSX8()
		EndIf		
	
Return Nil