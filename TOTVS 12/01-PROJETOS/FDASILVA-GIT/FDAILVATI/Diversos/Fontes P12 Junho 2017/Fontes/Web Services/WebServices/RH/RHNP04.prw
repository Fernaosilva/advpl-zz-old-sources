#INCLUDE "TOTVS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "RESTFUL.CH"

WSRESTFUL Request DESCRIPTION "Retorna as notificações"

WSDATA employeeId	As String Optional
WSDATA WsNull		As String Optional

WSMETHOD GET DESCRIPTION "GET"  WSSYNTAX  "/request/notify/count/{employeeId}" 

END WSRESTFUL

WSMETHOD GET WSRECEIVE WsNull WSSERVICE Request	

Local cJsonObj 	 	:= "JsonObject():New()"
Local oItemData	 	:= &cJsonObj
Local oItem		 	:= &cJsonObj
Local nLenParms	 	:= Len(::aURLParms)
Local cMatSRA		:= ""
Local aMessages		:= {}
Local cBranchVld	:= ""

// ------------------------------------------------
// - Lê o valor Do cookie e seta With Credentials.
// ------------------------------------------------
::SetHeader('Access-Control-Allow-Credentials' , "true")
cMatSRA    := GetRegisterHR(::GetHeader('Cookie'))
cBranchVld := GetBranch(::GetHeader('Cookie'))

If nLenParms == 3 .And. !Empty(::aURLParms[3])

	GetNotifys(cMatSRA,cJsonObj,@oItemData,cBranchVld)

EndIf

// - Por por padrão todo objeto tem
// - data: contendo a estrutura do JSON
// - messages: para determinados avisos
// - length: informativo sobre o tamanho.
oItem["data"] 		  := oItemData
oItem["messages"] 	  := aMessages
oItem["length"]   	  := 1 //- TODO: verify

cJson := FWJsonSerialize(oItem, .F., .F., .T.)
::SetResponse(cJson)

Return(.T.) 

/*/{Protheus.doc}GetNotifys()
- Efetua a contagem das notificações do usuário logado.

@author:	Matheus Bizutti
/*/
Function GetNotifys(cMatSRA,cJsonObj,oItemData,cBranchVld)

Local nI			:= 0
Local nQtd			:= 0
Local cType 		:= "B"
Local aData			:= {}
Local aEnum			:= {}
Local aRequests		:= {}
Local aAgrupator	:= {}
Local oSubTotals	:= Nil

Default cJsonObj	:= "JsonObject():New()"
Default oItemData	:= &cJsonObj
Default cMatSRA 	:= ""
Default cBranchVld	:= FwCodFil()

oSubTotals := &cJsonObj 
Aadd(aEnum,"vacation")

aRequests := fGetAllReq(cBranchVld, cMatSRA, cType, 0, "", "", .F., "", .T., .F., .F.)

oItemData["total"] 	:= Len(aRequests)

For nI := 1 To Len(aRequests)
	
	If Len(aRequests) == 1 .And. aRequests[1]:Status:Code != "1"
		oItemData["total"] := Len(aRequests) - 1
	EndIf
	
	If cType == aRequests[1]:RequestType:Code .And. aRequests[1]:Status:Code == "1"
		nQtd += 1
	EndIf
		
Next nI

oSubTotals["type"]  := aEnum[1]
oSubTotals["total"]	:= nQtd

Aadd(aData,oSubTotals)

oItemData["subtotals"] 	:= aData

Return(Nil)