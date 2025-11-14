#INCLUDE "TOTVS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "RESTFUL.CH"

#INCLUDE "RHNP04.CH"

Function RHNP04()
Return .T.

// Serviço de Notificações
// 
// O método getCount() e sua respectiva função countNotifications() NÂO estão sendo chamados
// no login para apuração e atualização do sino com sua respectiva quantidade
//
// Apenas o método notifyCount() e sua respectiva função getNotifys() estão sendo chamados
// no processo de login para apuração da quantidade de pendências do usuário.
//
// Após o login, ao usuário clicar no SINO é acionado:
// method GET team/all/{current} -> function setOcurances() -> function GetVacationWKF() (fonte RHNP01)


WSRESTFUL Request DESCRIPTION STR0001 //"Notificações"

WSDATA employeeId	As String Optional
WSDATA WsNull		As String Optional
WSDATA type		As String Optional


WSMETHOD GET notifyCount ;
 DESCRIPTION STR0002 ; //"Retorna a quantidade de pendências - OLD SERVICE."
 WSSYNTAX "/notify/count/{employeeId}" ;
 PATH "/notify/count/{employeeId}" ;
 PRODUCES 'application/json;charset=utf-8'

//method getCount -> function countNotifications() -> não operacionais
WSMETHOD GET getCount ;
 DESCRIPTION STR0003 ; //"Retorna a quantidade de pendências." 
 WSSYNTAX "/notifications/count/{employeeId}" ; 
 PATH "/notifications/count/{employeeId}" ;
 PRODUCES 'application/json;charset=utf-8' 

WSMETHOD GET getNotifications ;
 DESCRIPTION STR0004 ; //"Retorna as pendências do usuário."
 WSSYNTAX "/notifications/{employeeId}" ;  
 PATH "/notifications/{employeeId}" ;
 PRODUCES 'application/json;charset=utf-8' 

WSMETHOD PUT editNotifications ;
 DESCRIPTION STR0005 ; //"Aprova ou Reprova notificações."
 WSSYNTAX "/notifications/{employeeId}" ;  
 PATH "/notifications/{employeeId}" ;
 PRODUCES 'application/json;charset=utf-8'

END WSRESTFUL


WSMETHOD GET getCount PATHPARAM employeeId WSREST Request

Local cJsonObj 	 	:= "JsonObject():New()"
Local oItemData	 	:= &cJsonObj
Local oItem		 	:= &cJsonObj
Local oMessages	  	:= &cJsonObj
Local nLenParms	 	:= Len(::aURLParms)
Local cMatSRA			:= ""
Local aMessages		:= {}
Local cBranchVld		:= ""
Local lAuth    		:= .T.
Local cToken	  		:= ""


cToken  := Self:GetHeader('Authorization')

::SetHeader('Access-Control-Allow-Credentials' , "true")

cMatSRA    := GetRegisterHR(cToken)
cBranchVld := GetBranch(cToken)

If Empty(cMatSRA) .Or. Empty(cBranchVld)

	oMessages["type"]   := "error"
	oMessages["code"]   := "401"
	oMessages["detail"] := EncodeUTF8(STR0006) //"Dados inválidos."
	
	Aadd(aMessages,oMessages)
	lAuth := .F.
	
EndIf

If lAuth .And. nLenParms == 3 .And. !Empty(::aURLParms[3])
	countNotifications(cMatSRA,cJsonObj,@oItemData,cBranchVld)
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


WSMETHOD GET getNotifications PATHPARAM employeeId WSREST Request

Local cJsonObj 	 	:= "JsonObject():New()"
Local oItemData	 	:= &cJsonObj
Local oItem		 	:= &cJsonObj
Local oMessages		:= &cJsonObj
Local aMessages		:= {}
Local aItems			:= {}
Local cMatSRA			:= ""
Local cBranchVld		:= ""
Local lAuth			:= .T.
Local cTypeFilter		:= ""

// - Parâmetros enviados pela URL - QueryString
DEFAULT Self:type 	:= ""

cTypeFilter := Self:type

cToken  := Self:GetHeader('Authorization')

::SetHeader('Access-Control-Allow-Credentials' , "true")

cMatSRA    := GetRegisterHR(cToken)
cBranchVld := GetBranch(cToken)

If Empty(cMatSRA) .Or. Empty(cBranchVld)

	oMessages["type"]   := "info"
	oMessages["code"]   := "401"
	oMessages["detail"] := EncodeUTF8(STR0007) //"As notificações não foram encontradas."
	
	Aadd(aMessages,oMessages)
	lAuth := .F.
	
EndIf

If lAuth
	getNotifications(cMatSRA,cJsonObj,@oItemData,cBranchVld,@aItems,cTypeFilter)
EndIf

oItem["hasNext"] 	  := .T.
oItem["items"] 	  := aItems

cJson := FWJsonSerialize(oItem, .F., .F., .T.)
::SetResponse(cJson)

Return(.T.)

Function getNotifications(cMatSRA,cJsonObj,oItemData,cBranchVld,aItems,cTypeFilter)

Local nI			:= 0
Local cQuery		:= GetNextAlias()
Local aArea		:= GetArea()
Local cBranch		:= ""
Local cType 		:= "'B'"//"'Z','8','B'" 
Local oFields		:= Nil
Local oEmployee	:= Nil
Local aFields		:= {}
Local aEmployee	:= {}
Local cBranchSRA	:= ""
Local cWhere		:= ""
Local cAux			:= ""
Local cAuxCode	:= ""

Default cJsonObj		:= "JsonObject():New()"
Default oItemData		:= &cJsonObj
Default cMatSRA		:= ""
Default cBranchVld	:= FwCodFil()
Default aItems		:= {}
Default cTypeFilter	:= ""

cBranch   := xFilial("RH3", cBranchVld)
cBranchSRA:= xFilial("SRA", cBranchVld)
oFields   := &cJsonObj
oEmployee := &cJsonObj

If ! Empty(cTypeFilter)
	If Lower(cTypeFilter) == "allowance" 
		cType := "'8'"
	ElseIf Lower(cTypeFilter) == "clocking"
		cType := "'Z'"
	Elseif Lower(cTypeFilter) == "vacation"
		cType := "'B'"
	EndIf
EndIf

cWhere := "%"
cWhere += " RH3.RH3_TIPO IN (" + cType + ") "
cWhere += "%"

BEGINSQL ALIAS cQuery

	SELECT RH3.RH3_FILIAL, RH3.RH3_CODIGO, RH3.RH3_MAT, RH3.RH3_DTSOLI,RH3.RH3_VISAO, RH3.RH3_FILINI, RH3.RH3_MATINI, RH3.RH3_FILAPR, RH3.RH3_MATAPR, RH3.RH3_STATUS, RH3.RH3_TIPO
	   	   FROM %table:RH3% RH3
	WHERE RH3.RH3_MAT   <> %Exp:cMatSRA% AND
		  RH3.RH3_FILIAL = %Exp:cBranch% AND
		  RH3.RH3_MATAPR = %Exp:cMatSRA% AND
		  RH3.RH3_STATUS = '1' AND
	      %Exp:cWhere% AND
	   	  RH3.%NotDel% 
	
ENDSQL


While (cQuery)->(!Eof())

	oItemData	:= &cJsonObj
	
	oItemData["id"] 			:= (cQuery)->RH3_FILIAL+(cQuery)->RH3_MAT+(cQuery)->RH3_CODIGO+(cQuery)->RH3_MATAPR
	oItemData["type"]			:= GetENUMDecode((cQuery)->RH3_TIPO)
	oItemData["canApprove"] 	:= Iif((cQuery)->RH3_MATAPR == cMatSRA, .T., .F.)
	
	oEmployee 							:= &cJsonObj
	aEmployee 							:= getSummary((cQuery)->RH3_MAT,cBranchSRA)
	oEmployee["id"] 					:= aEmployee[1]
	oEmployee["name"]					:= aEmployee[2]
	oEmployee["roleDescription"]	:= aEmployee[3]
	
	oItemData["employeeSummary"]	:= oEmployee
	
	If RH4->(dbSeek(xFilial("RH4",cBranchVld) + (cQuery)->RH3_CODIGO ))
		While RH4->(!Eof()) 
		
			oFields := &cJsonObj
		
			If (cQuery)->RH3_MAT != cAux .Or. ((cQuery)->RH3_MAT == cAux .And. (cQuery)->RH3_CODIGO != cAuxCode)
				GetLimitVacation({}, (cQuery)->RH3_MAT,cBranchVld,cMatSRA,@aFields,@oFields,.T.,cJsonObj)
				lVacationLim := .F.
			EndIf
		
			If (cQuery)->RH3_MAT != cAux .Or. ((cQuery)->RH3_MAT == cAux .And. (cQuery)->RH3_CODIGO != cAuxCode)
				oFields["type"] := "justify"
				oFields["value"] := getRGKJustify((cQuery)->RH3_CODIGO)
				Aadd(aFields, oFields)
				oFields := &cJsonObj
			EndIf
		
			If RH4->RH4_CODIGO == (cQuery)->RH3_CODIGO		
			 	getFields(@oFields,(cQuery)->RH3_TIPO)	
			 	Aadd(aFields,oFields)
			Else
				EXIT
			EndIf
		 	
			cAux := (cQuery)->RH3_MAT
			cAuxCode := (cQuery)->RH3_CODIGO 
 			RH4->(DbSkip())
		EndDo
	EndIf

 	oItemData["fields"]     := aFields 
 	aFields := {}
	Aadd(aItems,oItemData)

	(cQuery)->(DbSkip())
EndDo

(cQuery)->( DBCloseArea() )

RestArea(aArea)

Return(Nil)


/*/{Protheus.doc}countNotifications()
- Efetua a contagem das notificações do usuário logado.

@author:	Matheus Bizutti
/*/
Function countNotifications(cMatSRA,cJsonObj,oItemData,cBranchVld)

Local nI            := 0
Local nQtd          := 0
Local cType         := "'8','B'" 
Local aData         := {}
Local aRequests     := {}
Local aSubTotals    := {}
Local oSubTotals    := Nil
Local cTypeAux      := ""

Default cJsonObj    := "JsonObject():New()"
Default oItemData   := &cJsonObj
Default cMatSRA     := ""
Default cBranchVld  := FwCodFil()

oSubTotals := &cJsonObj 

aRequests := fGetAllReq(cBranchVld, cMatSRA, cType, 0, "", "", .F., "", .T., .F., .F.,.T.)

// --------------------------------------------
// - Obtém o total de pendências com o usuário
// - Independente do type.
// --------------------------------------------
For nI := 1 To Len(aRequests)
		
	If Alltrim(aRequests[nI]:Registration) == Alltrim(cMatSRA) .Or. Alltrim(cMatSRA) != Alltrim(aRequests[nI]:ApproverRegistration) 
		Loop
	EndIf
	
	If aRequests[nI]:RequestType:Code $ cType .And. aRequests[nI]:Status:Code == "1" 
		nQtd += 1
		
		If nI == 1 .Or. cTypeAux != aRequests[nI]:RequestType:Code
			aSubTotals := {}
			Aadd(aSubTotals,typeNotifications(aRequests[nI]:RequestType:Code,aRequests,cMatSRA))
			
			oSubTotals := &cJsonObj 
			
			oSubTotals["type"]  := aSubTotals[1][2]
			oSubTotals["total"] := aSubTotals[1][1]
			
			Aadd(aData,oSubTotals)
		EndIf
		cTypeAux := aRequests[nI]:RequestType:Code
	EndIf
		
Next nI

oItemData["subtotals"] 	:= aData
oItemData["total"] 		:= nQtd

Return(Nil)

Static Function typeNotifications(cType,aRequests,cMatSRA)

Local nI 				:= 0
Local nQtdSubTotals	:= 0
Local aReturn			:= {}

Default aRequests		:= {}
Default cType			:= ""
Default cMatSRA		:= ""

For nI := 1  To Len(aRequests)
	If Alltrim(aRequests[nI]:Registration) == Alltrim(cMatSRA) .Or. Alltrim(cMatSRA) != Alltrim(aRequests[nI]:ApproverRegistration)  
		Loop
	Else
		If aRequests[nI]:RequestType:Code == cType .And. aRequests[nI]:Status:Code == "1"
			nQtdSubTotals += 1
		EndIf
	EndIf
Next nI

Aadd(aReturn,nQtdSubTotals)
Aadd(aReturn,GetENUMDecode(cType))

Return aReturn


Static Function getFields(oFields,cTypeRequest)
Local lNextValue	:= .T.
//Local cCodeReason	:= ""

Default cTypeRequest := ""

DO CASE
	CASE cTypeRequest == "B" // VACATION
		If RH4->RH4_CAMPO == "R8_DATAINI"
			oFields["type"] := EncodeUTF8("initDate")
			oFields["value"] := formatGMT(Alltrim(RH4->RH4_VALNOV))			
		ElseIf RH4->RH4_CAMPO == "R8_DATAFIM"
		  	oFields["type"] := EncodeUTF8("endDate")
		  	oFields["value"] := formatGMT(Alltrim(RH4->RH4_VALNOV))		
		ElseIf RH4->RH4_CAMPO == "R8_DURACAO"
			oFields["type"] := EncodeUTF8("totalDays")
			lNextValue := .F.
		Else
			oFields["type"] := EncodeUTF8("other")
			lNextValue := .F.
		EndIf
		If !lNextValue
			oFields["value"] := Alltrim(RH4->RH4_VALNOV)
		EndIf
	CASE cTypeRequest == "Z" // CLOCKING
		If RH4->RH4_CAMPO == "P8_DATA"
			oFields["type"] := EncodeUTF8("initDate")
		ElseIf RH4->RH4_CAMPO == "P8_MOTIVRG"
		  	oFields["type"] := EncodeUTF8("reason")
		Else
			oFields["type"] := EncodeUTF8("other")
		EndIf  
		oFields["value"] := Alltrim(RH4->RH4_VALNOV) 
	CASE cTypeRequest == "8"
		If RH4->RH4_CAMPO == "RF0_DTPREI"
			oFields["type"] := EncodeUTF8("initDate")
			oFields["value"] := formatGMT(Alltrim(RH4->RH4_VALNOV))
			
		ElseIf RH4->RH4_CAMPO == "RF0_DTPREF"
		  	oFields["type"] := EncodeUTF8("endDate")		
			oFields["value"] := formatGMT(Alltrim(RH4->RH4_VALNOV))
		ElseIf RH4->RH4_CAMPO == "RF0_HORINI"
			oFields["type"] := EncodeUTF8("initHour")
			oFields["value"] := HourToMs(Alltrim(RH4->RH4_VALNOV))
		ElseIf RH4->RH4_CAMPO == "RF0_HORFIM"
			oFields["type"] := EncodeUTF8("endHour")
			oFields["value"] := HourToMs(Alltrim(RH4->RH4_VALNOV))
		ElseIf RH4->RH4_CAMPO == "RF0_CODABO"
			oFields["type"] := EncodeUTF8("reason")
			oFields["value"] := EncodeUTF8(Alltrim(RH4->RH4_VALNOV))
		Else
			oFields["type"] := EncodeUTF8("other")
			lNextValue := .F.
		EndIf
		
		If !lNextValue
			oFields["value"] := Alltrim(RH4->RH4_VALNOV)
		EndIf
			
ENDCASE

Return(Nil)


// -------------------------------------------------------------------
// - PUT RESPONSÁVEL POR APROVAR OU REPROVAR NOTIFICAÇÕES PENDENTES.
// -------------------------------------------------------------------

WSMETHOD PUT editNotifications PATHPARAM employeeId WSREST Request

Local cBody 		:= ::GetContent()
Local aUrlParam	:= ::aUrlParms
Local cJsonObj	:= "JsonObject():New()"
Local oItem		:= &cJsonObj
Local oItemDetail	:= &cJsonObj
Local cJson		:= ""
Local cToken		:= ""

::SetHeader('Access-Control-Allow-Credentials' , "true")
cToken  := Self:GetHeader('Authorization')

EditRH3(aUrlParam,cBody,cJsonObj,oItem,oItemDetail,cToken,.T.)

cJson := FWJsonSerialize(oItem, .F., .F., .T.)
::SetResponse(cJson)

Return (.T.)


Static Function formatGMT(cValue)

Local cDateFormat	:= ""
Local cReturn		:= ""
Local aDateFormat	:= {}

Default cValue	:= ""

cDateFormat := DTOS(CTOD(Alltrim(cValue)))
aDateFormat := LocalToUTC( cDateFormat, "12:00:00" )

cReturn := Iif(Empty(aDateFormat),"",Substr(aDateFormat[1],1,4) + "-" + Substr(aDateFormat[1],5,2) + "-" + Substr(aDateFormat[1],7,2) + "T" + "12:00:00" + "Z")

cDateFormat := ""
aDateFormat := {}	

Return(cReturn)


// ------------------------------------------------------------------
/*
- UTILIZADO PARA CONVIVÊNCIA
- PORTAL 12.1.17 sem convivência
- e PORTAL 12.1.20 - Com migração do angular 4 e novos serviços.
*/
// -------------------------------------------------------------------

// ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

WSMETHOD GET notifyCount PATHPARAM employeeId WSREST Request

Local cJsonObj 	 	:= "JsonObject():New()"
Local oItemData	 	:= &cJsonObj
Local oItem		 	:= &cJsonObj
Local oMessages	  	:= &cJsonObj
Local nLenParms	 	:= Len(::aURLParms)
Local cMatSRA			:= ""
Local aMessages		:= {}
Local cBranchVld		:= ""
Local lAuth    		:= .T.
Local cToken	  		:= ""

cToken  := Self:GetHeader('Authorization')

::SetHeader('Access-Control-Allow-Credentials' , "true")

cMatSRA    := GetRegisterHR(cToken)
cBranchVld := GetBranch(cToken)

If Empty(cMatSRA) .Or. Empty(cBranchVld)

	oMessages["code"] 	:= "401"
	oMessages["message"]	:= "info"
	oMessages["detailedMessage"] := EncodeUTF8(STR0006) //"Dados inválidos."
	
	Aadd(aMessages,oMessages)
	lAuth := .F.
	
EndIf

If lAuth .And. nLenParms == 3 .And. !Empty(::aURLParms[3])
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
Local cType 		:= "'B'" //"'8','B'" 
Local aData		:= {}
Local aEnum		:= {}
Local aRequests	:= {}
Local oSubTotals	:= Nil

Default cJsonObj	:= "JsonObject():New()"
Default oItemData	:= &cJsonObj
Default cMatSRA 	:= ""
Default cBranchVld	:= FwCodFil()

oSubTotals := &cJsonObj 
Aadd(aEnum,"vacation")
Aadd(aEnum,"allowance")
Aadd(aEnum,"clocking")

aRequests := fGetAllReq(cBranchVld, cMatSRA, cType, 0, "", "", .F., "", .T., .F., .F., .T.)
//varinfo("Filial/Mat: ",cBranchVld +"/" +cMatSRA)
//varinfo("aRequests: ",aRequests)

For nI := 1 To Len(aRequests)
	
	If Alltrim(aRequests[nI]:Registration) == Alltrim(cMatSRA) .Or. Alltrim(cMatSRA) != Alltrim(aRequests[nI]:ApproverRegistration)  
		Loop
	EndIf
	
	If aRequests[nI]:Status:Code == "1"
		nQtd += 1
	EndIf
		
Next nI

oSubTotals["type"]  := aEnum[1] // @FIXME
oSubTotals["total"] := nQtd

Aadd(aData,oSubTotals)

oItemData["subtotals"] 	:= aData
oItemData["total"] 		:= nQtd

Return(Nil)


Function getRGKJustify(cCode)
	Local cQueryRGK := GetNextAlias()
	Local cQueryRDY := GetNextAlias()
	Local cFilRDY	:= ""
	Local cJustify := ''
	DEFAULT cCode  := ''
	
	BEGINSQL ALIAS cQueryRGK
		SELECT RGK.RGK_CODCON,RGK.RGK_FILIAL
		FROM %table:RGK% RGK
			WHERE RGK.RGK_CODIGO = %exp:cCode% AND
		RGK.%notDel%
	ENDSQL
	
	cFilRDY := "%'" + xFilial( 'RDY', (cQueryRGK)->RGK_FILIAL) + "'%"
	BEGINSQL ALIAS cQueryRDY
		SELECT RDY.RDY_TEXTO
		FROM %table:RDY% RDY
			WHERE RDY.RDY_FILIAL = %exp:cFilRDY% 	AND 
		      RDY.RDY_CHAVE = %exp:(cQueryRGK)->RGK_CODCON% AND
		      RDY.%notDel%
	ENDSQL
	
	cJustify := (cQueryRDY)->RDY_TEXTO
	
	(cQueryRDY)->(DbCloseArea())	
	(cQueryRGK)->(DbCloseArea())
	
Return(EncodeUTF8(cJustify))

