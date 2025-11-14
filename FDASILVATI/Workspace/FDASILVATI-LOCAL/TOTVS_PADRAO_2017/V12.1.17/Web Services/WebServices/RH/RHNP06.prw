#INCLUDE "TOTVS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "RESTFUL.CH"

#INCLUDE "RHNP06.CH"

Function RHNP06()
Return .T.


WSRESTFUL Timesheet DESCRIPTION EncodeUTF8(STR0001) //"Serviço de Abonos"

WSDATA employeeId		As String Optional
WSDATA WsNull 		As String Optional
WSDATA initPeriod		As String Optional
WSDATA endPeriod		As String Optional

//"Retorna os tipos de abonos cadastrados e disponíveis no ERP para uso no APP - MEU RH."
WSMETHOD GET DESCRIPTION EncodeUTF8(STR0002) PATH "/allowancesTypes" PRODUCES 'application/json;charset=utf-8' 

//"Método que inclui uma solicitação de Abono."
WSMETHOD POST DESCRIPTION EncodeUTF8(STR0003) PATH "/allowances/{employeeId}" PRODUCES 'application/json;charset=utf-8' 

//"Retorna o espelho de ponto do colaborador."
WSMETHOD GET clockings DESCRIPTION EncodeUTF8(STR0004) PATH "/clockings/{employeeId}" PRODUCES 'application/json;charset=utf-8' 

END WSRESTFUL 

WSMETHOD GET WSREST Timesheet

Local cJsonObj 	:= "JsonObject():New()"
Local oItemData	:= &cJsonObj
Local oItem		:= &cJsonObj
Local oAllowType	:= &cJsonObj
Local aData		:= {}
Local cToken	 	:= ""
Local cMatSRA		:= ""
Local cBranchVld	:= ""
Local nLenParms	:= Len(::aURLParms)

::SetContentType("application/json")
::SetHeader('Access-Control-Allow-Credentials' , "true")

cToken  := Self:GetHeader('Authorization')

cMatSRA	 	 := GetRegisterHR(cToken)
cBranchVld 	 := GetBranch(cToken)

If !Empty(::aURLParms[1]) .And. ::aURLParms[1] == "allowancesTypes"
	GetAllowances(cJsonObj,oItemData,oAllowType,@aData,cBranchVld,cMatSRA)
EndIf

oItem["items"] 	  := aData
oItem["hasNext"] 	  := .T.

cJson := FWJsonSerialize(oItem, .F., .F., .T.)
::SetResponse(cJson)

Return(.T.)

/*/{Protheus.doc}GetAllowances
@author:	Matheus Bizutti
@since:		18/08/2017
/*/
Function GetAllowances(cJsonObj,oItemData,oAllowType,aData,cBranchVld,cMatSRA)

Local cQuery   := GetNextAlias()
Local cBrchSP6 := ""
Local aProps   := {}
Local oProps   := Nil

Default cJsonObj		:= "JsonObject():New()"
Default oItemData		:= &cJsonObj
Default oAllowType	:= &cJsonObj
Default oMessages		:= &cJsonObj
Default aData			:= {}
Default cBranchVld	:= FwCodFil()
Default cMatSRA		:= ""

cBrchSP6 := xFilial("SP6", cBranchVld)
oProps   := &cJsonObj

BEGINSQL ALIAS cQuery

	SELECT *
	FROM
		%Table:SP6% SP6
	WHERE
		SP6.P6_FILIAL = %Exp:cBrchSP6% AND
		SP6.%NotDel%
ENDSQL

If !Empty(cQuery)	
	While !(cQuery)->(Eof()) 
		
	If (cQuery)->P6_PREABO == "S"	
		oAllowType := &cJsonObj 
		oProps     := &cJsonObj 
		
		oAllowType["id"]  		  := (cQuery)->P6_CODIGO
		oAllowType["description"] := (cQuery)->P6_DESC
		oAllowType["type"]        := "hour"
		
		oProps["field"] 	:= "totalHour"
		oProps["visible"] 	:= .F.
		oProps["editable"] 	:= .F.
		oProps["required"] 	:= .F.

		Aadd(aProps,oProps)
		oProps     := &cJsonObj 
		
		oProps["field"] 	:= "initHour"
		oProps["visible"] 	:= .T.
		oProps["editable"] 	:= .T.
		oProps["required"] 	:= .T.
		
		Aadd(aProps,oProps)
		oProps     := &cJsonObj 
		
		oProps["field"] 	:= "endHour"
		oProps["visible"] 	:= .T.
		oProps["editable"] 	:= .T.
		oProps["required"] 	:= .T.
		
		Aadd(aProps,oProps)
		oProps     := &cJsonObj 
			
		oProps["field"] 	:= "justify"
		oProps["visible"] 	:= .T.
		oProps["editable"] 	:= .T.
		oProps["required"] 	:= .T.
		
		Aadd(aProps,oProps)
		oProps     := &cJsonObj 
		
		oAllowType["props"]		  := aProps
		
		aAdd(aData, oAllowType)
		oAllowType := Nil
	
	EndIf
	(cQuery)->(dbSkip()) 
		
	EndDo
EndIf

(cQuery)->(dbCloseArea())

Return(Nil) 

WSMETHOD POST PATHPARAM employeeId WSREST Timesheet

Local cBody 			:= ::GetContent()
Local aUrlParam		:= ::aUrlParms
Local cJsonObj		:= "JsonObject():New()"
Local oItem			:= &cJsonObj
Local oItemDetail		:= &cJsonObj
Local cJson			:= ""
Local cToken			:= ""

::SetHeader('Access-Control-Allow-Credentials' , "true")
cToken := Self:GetHeader('Authorization')

AllowanceRequest(aUrlParam,DecodeUTF8(cBody),@cJsonObj,@oItem,@oItemDetail,cToken)

cJson := FWJsonSerialize(oItem, .F., .F., .T.)
::SetResponse(cJson)

Return (.T.)

Function AllowanceRequest(aUrlParam,cBody,cJsonObj,oItem,oItemDetail,cToken)

Local oMessages	:= Nil
Local oRequest	:= Nil
Local aMessages	:= {}
Local cApprover	:= ""
Local cVision	 	:= ""
Local cEmpApr		:= ""
Local cFilApr		:= ""
Local nSupLevel	:= 0
Local aGetStruct	:= {}
Local cTypeReq	:= "8"
Local aVision		:= {}
Local cVision		:= ""
Local cRoutine	:= "W_PWSA160.APW" // Justifica de Abono: Utilizada para buscar a VISÃO a partir da rotina; (AI8_VISAPV) na função GetVisionAI8().
Local oScheduleJustificationRequest := Nil
Local cReason	 	:= ""
Local cBranchVld	:= FwCodFil()
Local cInitDate	:= ""
Local cEndDate	:= ""
Local cMsgReturn := "Dados atualizados com sucesso."
Local aMSToHour  := Array(02)
Local cRD0Cod	 	:= ""

Default aUrlParam		:= {}
Default cBody			:= ""
Default cJsonObj		:= "JsonObject():New()"
Default oItem 	 	:= &cJsonObj
Default oItemDetail	:= &cJsonObj
Default cToken		:= ""

oMessages 				:= &cJsonObj

oRequest							:= WSClassNew("TRequest")
oRequest:RequestType				:= WSClassNew("TRequestType")
oRequest:Status					:= WSClassNew("TRequestStatus")
oScheduleJustificationRequest	:= WSClassNew("TScheduleJustification")

cMatSRA	 	:= GetRegisterHR(cToken)
cBranchVld 	:= GetBranch(cToken)
cRD0Cod      	:= GetCODHR(cToken)

If oItemDetail:FromJson(cBody) 
	
	// ----------------------------------------------
	// - A Função GetVisionAI8() devolve por padrão
	// - Um Array com a seguinte estrutura:
	// - aVision[1][1] := "" - AI8_VISAPV
	// - aVision[1][2] := 0  - AI8_INIAPV
	// - aVision[1][3] := 0  - AI8_APRVLV
	// - Por isso as posição podem ser acessadas 
	// - Sem problemas, ex: cVision := aVision[1][1] 
	// ----------------------------------------------
	aVision := GetVisionAI8(cRoutine, cBranchVld)
	cVision := aVision[1][1] 			

	// -------------------------------------------------------------------------------------------
	// - Efetua a busca dos dados referentes a Estrutura Oreganizacional dos dados da solicitação.
	//- -------------------------------------------------------------------------------------------
	 aGetStruct := APIGetStructure(cRD0Cod, SUPERGETMV("MV_ORGCFG"), cVision, cBranchVld, cMatSRA, , , ,cTypeReq , cBranchVld, cMatSRA, ,)
	 
	 If Len(aGetStruct) >= 1 .And. !(Len(aGetStruct) == 3 .And. !aGetStruct[1])
	 	cEmpApr   := aGetStruct[1]:ListOfEmployee[1]:SupEmpresa
	 	cFilApr   := aGetStruct[1]:ListOfEmployee[1]:SupFilial
	 	nSupLevel := aGetStruct[1]:ListOfEmployee[1]:LevelSup
	 	cApprover := aGetStruct[1]:ListOfEmployee[1]:SupRegistration
	 EndIf
	 
	oRequest:Branch 					:= cBranchVld
	oRequest:Registration			:= cMatSRA
	oRequest:Observation 			:= Alltrim(oItemDetail["justify"])
	oRequest:ApproverBranch			:= cFilApr
	oRequest:ApproverRegistration 	:= cApprover
	oRequest:EmpresaAPR				:= cEmpApr	
	oRequest:Empresa					:= cEmpAnt	
	oRequest:ApproverLevel		    := nSupLevel
	
	cReason 							:= Iif(oItemDetail:hasProperty("allowanceType"),oItemDetail["allowanceType"]["description"]," ")
	
	// --------------------------------
	// - CONVERTE O VALOR QUE VEM EM
	// - DATE TIME ISO 8601 DO CLIENT.
	// --------------------------------
	cInitDate := Iif(oItemDetail:hasProperty("initDate"),Format8601(.T.,oItemDetail["initDate"]),"")
	cEndDate  := Iif(oItemDetail:hasProperty("endDate"),Format8601(.T.,oItemDetail["endDate"]),"")

	aMsToHour := milisSecondsToHour(oItemDetail["initHour"],oItemDetail["endHour"])
	
	oScheduleJustificationRequest:Reason  		:= cReason
	oScheduleJustificationRequest:InitialDate	:= CToD(cInitDate)
	oScheduleJustificationRequest:FinalDate	:= CToD(cEndDate)
	oScheduleJustificationRequest:InitialTime	:= aMsToHour[1]
	oScheduleJustificationRequest:FinalTime	:= aMsToHour[2]
	
	// FUNCTION que efetua a gravação da requisição no Protheus.
	AddScheduleJustificationRequest(oRequest, oScheduleJustificationRequest,.T., @cMsgReturn)
	
	oMessages["code"] 				:= "200"
	oMessages["message"]				:= EncodeUTF8(STR0005) //"Inclusão efetuada com sucesso."
	oMessages["detailedMessage"]	:= cMsgReturn
	
	Aadd(aMessages, oMessages)
EndIf

oItem["data"] 		:= oItemDetail
oItem["length"] 		:= 0
oItem["messages"] 	:= aMessages

Return(Nil)


WSMETHOD GET clockings PATHPARAM employeeId WSREST Timesheet

Local cJsonObj 	 	:= "JsonObject():New()"
Local oItem		 	:= &cJsonObj
Local oMessages	  	:= &cJsonObj
Local nLenParms	 	:= Len(::aURLParms)
Local cMatSRA			:= ""
Local aMessages		:= {}
Local cBranchVld		:= ""
Local lAuth    		:= .T.
Local cToken	  		:= ""
Local aData			:= {}
Local aPeriods		:= {}
Local initPeriod     := Ctod("//")
Local endPeriod      := Ctod("//")
Local aDateGMT		:= ""

Default initPeriod	:= ""
Default endPeriod		:= ""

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

If lAuth 
	getClockings(cJsonObj,@aData,cBranchVld,cMatSRA)
EndIf

aPeriods		:= GetPeriodApont(cBranchVld,cMatSRA)//GetPerAponta( nNumPerAnt , cBranchVld , cMatSRA, lReturn)
initPeriod 	:= aPeriods[1,1]
endPeriod   	:= aPeriods[1,2]

// - Por por padrão todo objeto tem
// - data: contendo a estrutura do JSON
// - messages: para determinados avisos
// - length: informativo sobre o tamanho.
aDateGMT 			  	:= LocalToUTC( DTOS(initPeriod), "12:00:00" )	
oItem["initPeriod"]	:= Iif(Empty(aDateGMT),"",Substr(aDateGMT[1],1,4) + "-" + Substr(aDateGMT[1],5,2) + "-" + Substr(aDateGMT[1],7,2) + "T" + "12:00:00" + "Z")
aDateGMT := {}

aDateGMT 			  	:= LocalToUTC( DTOS(endPeriod), "12:00:00" )	
oItem["endPeriod"]   := Iif(Empty(aDateGMT),"",Substr(aDateGMT[1],1,4) + "-" + Substr(aDateGMT[1],5,2) + "-" + Substr(aDateGMT[1],7,2) + "T" + "12:00:00" + "Z")
oItem["clockings"]   := aData

cJson := FWJsonSerialize(oItem, .F., .F., .T.)
::SetResponse(cJson)

Return(.T.) 


Function getClockings(cJsonObj,aData,cBranchVld,cMatSRA)

Local oClockings	:= Nil

Local cAliasMarc			:= "SP8"
Local lGetMarcAuto		:= ( SuperGetMv( "MV_GETMAUT" , NIL , "S" , cFilAnt ) == "S" )
Local nI					:= 0
Local aDateGMT			:= {}
Local nCount				:= 0

Private aMarcacoes		:= {}
Private aTabCalend  		:= {}
Private aTabPadrao		:= {}
Private aRecsMarcAutDele	:= {}
Private dPerIni     		:= Ctod("//")
Private dPerFim     		:= Ctod("//")

Default cJsonObj			:= "JsonObject():New()"
Default aData				:= {}
Default cBranchVld		:= FwCodFil()
Default cMatSRA			:= ""

oClockings := &cJsonObj

aPeriods	:= GetPeriodApont(cBranchVld,cMatSRA)//GetPerAponta( nNumPerAnt , cBranchVld , cMatSRA, lReturn)
dPerIni 	:= aPeriods[1,1]
dPerFim    := aPeriods[1,2]

dbSelectArea("SRA")
SRA->(dbSetOrder(1))
If SRA->(dbSeek(cBranchVld+cMatSRA))
	/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Carrega o Calendario de Marcacoes do Funcionario            ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
	GetMarcacoes(	@aMarcacoes			,;	//01 -> Marcacoes do Funcionario
					@aTabCalend			,;	//02 -> Calendario de Marcacoes
					@aTabPadrao			,;	//03 -> Tabela Padrao
					NIL     				,;	//04 -> Turnos de Trabalho
					dPerIni				,;	//05 -> Periodo Inicial
					dPerFim				,;	//06 -> Periodo Final
					SRA->RA_FILIAL		,;	//07 -> Filial
					SRA->RA_MAT			,;	//08 -> Matricula
					SRA->RA_TNOTRAB		,;	//09 -> Turno
					SRA->RA_SEQTURN		,;	//10 -> Sequencia de Turno
					SRA->RA_CC				,;	//11 -> Centro de Custo
					cAliasMarc				,;	//12 -> Alias para Carga das Marcacoes
					.T.						,;	//13 -> Se carrega Recno em aMarcacoes
					.T.		 				,;	//14 -> Se considera Apenas Ordenadas
					NIL						,;  //15 -> Verifica as Folgas Automaticas
					NIL  					,;  //16 -> Se Grava Evento de Folga Mes Anterior
					lGetMarcAuto			,;	//17 -> Se Carrega as Marcacoes Automaticas
					@aRecsMarcAutDele	)		//18 -> Registros de Marcacoes Automaticas que deverao ser Deletados
					
EndIf

For nI := 1 To Len(aMarcacoes)
	
	aDateGMT 					:= LocalToUTC( DTOS(aMarcacoes[nI][1]), "12:00:00" )
	oClockings["date"]		:= Iif(Empty(aDateGMT),"",Substr(aDateGMT[1],1,4) + "-" + Substr(aDateGMT[1],5,2) + "-" + Substr(aDateGMT[1],7,2) + "T" + "12:00:00" + "Z")	
	aDateGMT := {} 
	
	aDateGMT 					:= LocalToUTC( Iif(!Empty(aMarcacoes[nI][25]),DTOS(aMarcacoes[nI][25]), DTOS(aMarcacoes[nI][1])), "12:00:00" )
	oClockings["referenceDate"] := Iif(Empty(aDateGMT),"",Substr(aDateGMT[1],1,4) + "-" + Substr(aDateGMT[1],5,2) + "-" + Substr(aDateGMT[1],7,2) + "T" + "12:00:00" + "Z")
	aDateGMT := {}
	
	oClockings["hour"]			:= HourToMs(strZero(aMarcacoes[nI][2], 4, 1))
	If (aMarcacoes[nI][4] == "P" .And. Empty(aMarcacoes[nI][12]))
		nCount++			
		oClockings["direction"]		:= Iif(nCount % 2 == 0 ,"exit","entry")
	Else
		oClockings["direction"]		:= Iif("S" $ aMarcacoes[nI][12] ,"exit","entry")	
	EndIf
		
	Aadd(aData,oClockings)
	oClockings := &cJsonObj
Next nI

Return(Nil)

Static Function GetPeriodApont(cBranchVld, cMatSRA)
	Default cBranchVld := FwCodFil()
	Default cMatSRA	   := ""
Return GetPerAponta( 1 , cBranchVld , cMatSRA, .F.)
