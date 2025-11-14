#INCLUDE "TOTVS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "RESTFUL.CH"

#INCLUDE "RHNP01.CH"

Function RHNP01()
Return .T.


WSRESTFUL Team	DESCRIPTION STR0001 //"Serviço responsável pelo tratamento de ausências."

WSDATA employeeId	As String Optional
WSDATA WsNull		As String Optional
WSDATA initView	As String Optional
WSDATA endView	As String Optional
WSDATA team		As String Optional
WSDATA role		As String Optional
WSDATA id			As String Optional
WSDATA name 		As String Optional
WSDATA canApprove	As String Optional

WSMETHOD GET DESCRIPTION "GET" WSSYNTAX "team/absence/all/{coordinatorId} || team/teams/{coordinatorId} || team/roles/{coordinatorId}" 
WSMETHOD PUT DESCRIPTION "PUT" WSSYNTAX "/team/absence"

END WSRESTFUL

WSMETHOD GET WSRECEIVE WsNull WSSERVICE Team

Local cJsonObj 	 := "JsonObject():New()"
Local oItemData	 := &cJsonObj
Local oItem		 := &cJsonObj
Local oEmployee	 := &cJsonObj
Local oAbsences  	 := &cJsonObj
Local aAbsences    := {}
Local aMessages	 := {}
Local aData		 := {}
Local nLenParms	 := Len(::aURLParms)
Local aVision	    := {}
Local cVision	    := ""
Local cRoutine	 := "W_PWSA210.APW" // Afastamentos - Utilizada para buscar a VISÃO a partir da rotina; (AI8_VISAPV) na função GetVisionAI8().

Local cToken	 	:= ""
Local cRD0Login	:= ""
Local cMatSRA	 	:= ""
Local cCodRD0	 	:= ""
Local cBranchVld := ""

Private aCoordTeam := {}
Private aOcurances := {}

// - Parâmetros enviados pela URL - QueryString
DEFAULT Self:initView	:= ""
DEFAULT Self:endView		:= ""
DEFAULT Self:id			:= ""
DEFAULT Self:name			:= ""
DEFAULT Self:team			:= ""	
DEFAULT Self:role			:= ""	
DEFAULT Self:canApprove	:= ""

::SetHeader('Access-Control-Allow-Credentials' , "true")

cToken  := Self:GetHeader('Authorization')

// --------------------------------------------
// - Efetua a leitura do HEADER AUTORIZATHION 
// - Pega esse valor e recupera as informações
// - Necessárias, como matrícula, filial, etc.
// --------------------------------------------
cRD0Login	:= GetLoginHR(cToken)
cMatSRA	:= GetRegisterHR(cToken)
cCodRD0	:= GetCODHR(cToken)
cBranchVld	:= GetBranch(cToken)

// ----------------------------------------------
// - A Função GetVisionAI8() devolve por padrão
// - Um Array com a seguinte estrutura:
// - aVision[1][1] := "" - AI8_VISAPV
// - aVision[1][2] := 0  - AI8_INIAPV
// - aVision[1][3] := 0  - AI8_APRVLV
// - Por isso as posições podem ser acessadas 
// - Sem problemas, ex: cVision := aVision[1][1] 
// ----------------------------------------------
aVision := GetVisionAI8(cRoutine, cBranchVld)
cVision := aVision[1][1] 

aCoordTeam := APIGetStructure(cCodRD0, "", cVision, cBranchVld, cMatSRA, , , , , cBranchVld, cMatSRA, ,)

// - Garante a URL: /team/absence/all/{coordinatorId}
If nLenParms == 3 .And. !Empty(::aURLParms[3])
	// - Obtem o LOGIN - CPF ou CODIGO.
	::aURLParms[3] := Iif(  ::aURLParms[3] == "%7Bcurrent%7D" .Or. ::aURLParms[3] == "{current}", cRD0Login, ::aURLParms[3] )

	// seta as ocorrências
	setOcurances(Self:initView,Self:endView,Self:team,Self:role,cJsonObj,@oAbsences,@aMessages,@oEmployee,@aData,@oItemData,aCoordTeam,Self:canApprove,cBranchVld,cMatSRA)
ElseIf nLenParms == 2 .And. !Empty(::aUrlParms[2])
	// - Obtem o LOGIN - CPF ou CODIGO.
	::aURLParms[2] := Iif(  ::aURLParms[2] == "%7Bcurrent%7D" .Or. ::aURLParms[2] == "{current}" .Or. ::aURLParms[2] == "{coordinatorId}", cRD0Login, ::aURLParms[2] )
	filterService(Self:id,Self:name,cJsonObj,@aData,aCoordTeam,Lower(::aUrlParms[1]))
EndIf

// - Por por padrão todo objeto tem
// - data: contendo a estrutura do JSON
// - messages: para determinados avisos
// - length: informativo sobre o tamanho.
oItem["data"] 		  := aData
oItem["messages"] 	  := aMessages
oItem["length"]   	  := Len(aData)

cJson := FWJsonSerialize(oItem, .F., .F., .T.)
::SetResponse(cJson)

Return (.T.)

WSMETHOD PUT WSSERVICE Team

Local cBody 		:= ::GetContent()
Local aUrlParam	:= ::aUrlParms
Local cJsonObj	:= "JsonObject():New()"
Local oItem		:= &cJsonObj
Local oItemDetail	:= &cJsonObj
Local cJson		:= ""
Local cToken		:= ""

::SetHeader('Access-Control-Allow-Credentials' , "true")
cToken  := Self:GetHeader('Authorization')

EditRH3(aUrlParam,cBody,@cJsonObj,@oItem,@oItemDetail,cToken)

cJson := FWJsonSerialize(oItem, .F., .F., .T.)
::SetResponse(cJson)

Return (.T.)

/*/{Protheus.doc}EditRH3
- Responsável por efetuar o PUT (Approve or Repprove das solicitações)

@author:	Matheus Bizutti
@since:		12/04/2017
@param:		aUrlParam - Parâmetros da URL;
			cBody - Corpo da requisição;
			cJsonObj - Objeto da classe JsonObjects;
			oItem - Objeto da Classe JsonObjects ( return of service );
			oItemDetail - Objeto da Classe JsonObjects para ser utilizado como Array de Objetos no oItem.
/*/
Function EditRH3(aUrlParam,cBody,cJsonObj,oItem,oItemDetail,cToken,lApproverAll)

Local oMessages     := Nil
Local oRequest      := Nil
Local aMessages     := {}
Local cBranch       := ""
Local cMat          := ""
Local cRH3Cod       := ""
Local cLenFilial    := FWSizeFilial()
Local cLenMat       := TamSX3("RA_MAT")[1] 
Local cLenRH3Cod    := TamSX3("RH3_CODIGO")[1] 
Local cApprover     := ""
Local cVision       := ""
Local cTypeReq      := ""
Local cEmpApr       := ""
Local nSupLevel     := 0
Local aAreaRH3      := {}
Local aGetStruct    := {}
Local cUsrCurrent   := ""
Local cFilApr       := ""

Default aUrlParam 	:= {}
Default cBody        := ""
Default cJsonObj     := "JsonObject():New()"
Default oItem 	 	:= &cJsonObj
Default oItemDetail	:= &cJsonObj
Default cToken		:= ""
Default lApproverAll := .F.

oMessages := &cJsonObj

cUsrCurrent := GetRegisterHR(cToken)

oRequest		:= WSClassNew("TRequest")
oRequest:Status	:= WSClassNew("TRequestStatus")

 If oItemDetail:FromJson(cBody)
	
	cBranch 	:= Substr(oItemDetail["id"],1,cLenFilial)
	cMat 		:= Substr(oItemDetail["id"],cLenFilial+1,cLenMat)
	cRH3Cod 	:= Substr(oItemDetail["id"],cLenfilial+cLenMat+1,cLenRH3Cod)
	
	aAreaRH3 := RH3->(GetArea())
	
	DbSelectArea("RH3")
	RH3->( dbSetOrder(1) )

	If RH3->( dbSeek(xFilial("RH3", cBranch) + cRH3Cod ) )
		cVision  := RH3->RH3_VISAO
		cTypeReq := RH3->RH3_TIPO
			
		// -------------------------------------------------------------------------------------------
		// - Efetua a busca dos dados referentes a Estrutura Oreganizacional dos dados da solicitação.
		//- -------------------------------------------------------------------------------------------
		 aGetStruct := APIGetStructure("", SUPERGETMV("MV_ORGCFG"), cVision, cBranch, cMat, , , ,cTypeReq , cBranch, cMat, ,)
	
		 If Len(aGetStruct) >= 1 .And. !(Len(aGetStruct) == 3 .And. !aGetStruct[1])
		 	cEmpApr   := aGetStruct[1]:ListOfEmployee[1]:SupEmpresa
		 	cFilApr   := aGetStruct[1]:ListOfEmployee[1]:SupFilial
		 	nSupLevel := aGetStruct[1]:ListOfEmployee[1]:LevelSup
		 	cApprover := aGetStruct[1]:ListOfEmployee[1]:SupRegistration
		 EndIf
		 
		// *******************************************************************
		// - VERIFICAR SE APPROVERS  ==  CURRENT
		// - SE FOR , O CANPPOVER DEVERÁ RECEBER = ''
		// *******************************************************************
		If !(ValType(oItemDetail['approvers']) == "U")
			cApprover := Iif(oItemDetail["approvers"][1] == cUsrCurrent,"",cApprover)
		Else
			cApprover := Iif(cApprover == cUsrCurrent,"",cApprover)
		EndIf
		oRequest:Branch 				:= cBranch
		oRequest:Registration			:= cMat
		oRequest:Code 					:= cRH3Cod
		
		If lApproverAll
			oRequest:Observation		:= Alltrim(EncodeUTF8(oItemDetail["fields"][1]["type"]))
		Else
			oRequest:Observation 		:= Alltrim(EncodeUTF8(oItemDetail["justify"]))
		EndIf
		oRequest:ApproverBranch			:= cFilApr
		oRequest:ApproverRegistration 	:= cApprover
		oRequest:EmpresaAPR				:= cEmpApr
		oRequest:ApproverLevel			:= nSupLevel
		
		If	oItemDetail:hasProperty("approved") 
		
			If oItemDetail["approved"] 	
				ApproveRequest(oRequest)
			Else
				ReproveRequest(oRequest)
			EndIf
			
		EndIf
		
		oMessages["code"]             := EncodeUTF8(STR0002) //"Dados atualizados com sucesso."
		oMessages["message"]	         := EncodeUTF8(STR0003 + " 200") //"Status:"
		oMessages["detailedMessage"]  := EncodeUTF8(STR0004 +" " +cRH3Cod) //"Solicitação:"
	Else
		oMessages["code"]             := "401"
		oMessages["message"]          := EncodeUTF8(STR0005) //"Solicitação não encontrada."
		oMessages["detailedMessage"]  := EncodeUTF8(STR0004 +" " +cRH3Cod) //"Número:"
	EndIf
		
	RestArea(aAreaRH3)	
		
	Aadd(aMessages, oMessages)
EndIf

If !lApproverAll
	oItem["data"] 	:= oItemDetail
	oItem["length"] 	:= 0
	oItem["messages"] := aMessages
Else
	oItem := oItemDetail
EndIf

Return(Nil)

/*/{Protheus.doc}setOcurances()
- Set no array aAbsences para alimentar o Json com o mesmo.

@author:	Matheus Bizutti
@since:		12/04/2017
@param:
- initView: QueryString para filtro de data Inicial.
- endView:	QueryString para filtro de data final.
- cJsonObj:	Variável com a classe JsonObject em macro execução.
- oAbsences: Objeto da classe JsonObject.
/*/

Function setOcurances(initView, endView, team, role, cJsonObj, oAbsences, aMessages, oEmployee, aData, oItemData, aCoordTeam,canApprove,cBranchVld,cMatSRA)

Local nX		 		:= 0
Local nY				:= 0
Local aDateGMT		:= {}
Local aAbsences		:= {}
Local lApprove		:= .F.

Default initView		:= ""
Default endView		:= ""
Default team			:= ""
Default role			:= ""
Default cJsonObj		:= "JsonObject():New()"
Default oAbsences		:= &cJsonObj
Default oEmployee		:= &cJsonObj
Default oItemData		:= &cJsonObj
Default aData			:= {}
Default aCoordTeam	:= {}
Default aMessages		:= {}
Default canApprove	:= ""
Default cBranchVld	:= FwCodFil()
Default cMatSRA		:= ""

If !Empty(canApprove) 
	lApprove := Iif(Lower(canApprove) == "true", .T., .F.)
EndIf

// - Captura todas as Ocorrências.
// - Obtém o período aquisito em aberto.
If Len(aCoordTeam) >= 1 .And. !(Len(aCoordTeam) == 3 .And. !aCoordTeam[1])
	For nY := 1 To Len(aCoordTeam[1]:ListOfEmployee)
	
		If aCoordTeam[1]:ListOfEmployee[nY]:Registration != cMatSRA // - Despreza caso o coordinatorId esteja incluso na estrutura.
			
			oItemData 			  := &cJsonObj
			oEmployee 			  := &cJsonObj
				
			oEmployee["id"] 					:= Alltrim(aCoordTeam[1]:ListOfEmployee[nY]:Registration) //aCoordTeam[1]:ListOfEmployee[nY]:EmployeeFilial + ";" + aCoordTeam[1]:ListOfEmployee[nY]:Registration
			oEmployee["name"] 				:= EncodeUTF8(Alltrim(aCoordTeam[1]:ListOfEmployee[nY]:Name))
			oEmployee["roleDescription"] 	:= EncodeUTF8(getDescs(aCoordTeam[1]:ListOfEmployee[nY]:FunctionID, .T.,cBranchVld))
		
			GetAbsences(@aOcurances, 	  aCoordTeam[1]:ListOfEmployee[nY]:Registration,cBranchVld,cMatSRA)
			GetLimitVacation(@aOcurances, aCoordTeam[1]:ListOfEmployee[nY]:Registration,cBranchVld,cMatSRA)
			GetVacationWKF(@aOcurances,   aCoordTeam[1]:ListOfEmployee[nY]:Registration,cBranchVld,cMatSRA)
		
			For nX := 1 To Len(aOcurances)
			
				If validDate(InitView, aOcurances[nx][5], endView, aOcurances[nx][6]) 
				
					If aOcurances[nX][1] == aCoordTeam[1]:ListOfEmployee[nY]:Registration
				
						If (!Empty(team) .Or. !Empty(role)) 
							
							If	(aCoordTeam[1]:ListOfEmployee[nY]:Department $ team .And. aCoordTeam[1]:ListOfEmployee[nY]:FunctionId $ role) .Or. (aCoordTeam[1]:ListOfEmployee[nY]:Department $ team .Or. aCoordTeam[1]:ListOfEmployee[nY]:FunctionId $ role) 
								// - Alimenta o Json com filtro:
								// - EX: teams=00000010&roles=000001

								SetJson(@oAbsences,@aAbsences,cJsonObj,@aOcurances,@nX)
							EndIf
							
						Else
							
							If	( !Empty(canApprove) .And. aOcurances[nX][11] == lApprove) .Or. Empty(canApprove) 
								// - Alimenta o Json de retorno sem filtro de Teams ou Role

								SetJson(@oAbsences,@aAbsences,cJsonObj,@aOcurances,@nX)
							EndIf
											
						EndIf
					   						
					EndIf
					
				Else
					
					// - Apresenta os subordinados para o gestor visualizar e/ou tomar alguma ação
					// - Alimenta o aOcurances com valores vazios.
					SetJson(@oAbsences,@aAbsences,cJsonObj,{},@nX)		
				EndIf
		
			Next nX

			
			oItemData["employee"] := oEmployee
			oItemData["absences"] := aAbsences
				
			// - aData - Array que irá ser responsável por todo o corpo do JSON
			aAdd(aData, oItemData)
			
			aAbsences 	:= {}
			
		EndIf
				
	Next nY
EndIf

Return(Nil)

/*/{Protheus.doc}GetAbsences
- Retorna as ausências do funcionário;

@author:	Matheus Bizutti
@since:	12/04/2017
@param:	- aOcurances - Array passado por referência para obter as ausências;
			- cMat - Matrícula que será utilizada como filtro - No while dos funcionários, é chamada essa função passando a matrícula que está lendo;
			- cBranchVld - Filial utilizada ao logar ( GetCookie() )
			- cMatSRA - Matrícula do usuário Logado ( Necessário para futura implementação) 

/*/
Function GetAbsences(aOcurances, cMat,cBranchVld,cMatSRA)

Local aAbsences		:= {}
Local cQuery 			:= GetNextAlias()
Local cBranch			:= ""
Local aArea			:= GetArea() // current area
Local aAreaSRA		:= SRA->(GetArea())

Default aOcurances 	:= {}
Default cMat 			:= ""
Default cBranchVld	:= FwCodFil()
Default cMatSRA		:= ""

cBranch := xFilial("SR8", cBranchVld)

BEGINSQL ALIAS cQuery
	COLUMN R8_DATAINI AS DATE
	COLUMN R8_DATAFIM AS DATE

	SELECT
		SR8.R8_FILIAL,
		SR8.R8_MAT,
		SR8.R8_SEQ,
		SR8.R8_TIPOAFA,
		SR8.R8_DATAINI,
		SR8.R8_DATAFIM,
		SR8.R8_DURACAO,
		SR8.R8_STATUS
	FROM
		%Table:SR8% SR8
	WHERE
		SR8.R8_FILIAL = %Exp:cBranch% 	AND
		SR8.R8_MAT 	= %Exp:cMat% 		AND
		SR8.R8_TIPOAFA = '001'  			AND // - @FIXME - ESTA VALIDAÇÃO É APENAS E UNICAMENTE PARA O PRIMEIRO MVP QUE CONTEMPLARÁ FÉRIAS, APÓS ELE, TODAS AS AUSÊNCIAS SERÃO COMPUTADAS.
		SR8.%NotDel%
	ORDER BY
		SR8.R8_DATAINI DESC
ENDSQL

DbSelectArea("SRA")
DbSetOrder(1)

While (cQuery)->(!Eof())

	If SRA->( DbSeek(xFilial("SRA") + (cQuery)->R8_MAT) ) .And. SRA->RA_SITFOLH != 'D' .And. SRA->RA_FILIAL + SRA->RA_MAT == (cQuery)->R8_FILIAL + (cQuery)->R8_MAT
	
		aAdd(aOcurances, {(cQuery)->R8_MAT,(cQuery)->R8_FILIAL+(cQuery)->R8_MAT, Iif((cQuery)->R8_TIPOAFA == "001","vacation","absence"),StatusVacation(SRA->RA_SITFOLH),;
			(cQuery)->R8_DATAINI,(cQuery)->R8_DATAFIM,0,.F.,{},getDescs((cQuery)->R8_TIPOAFA,.F.,(cQuery)->R8_FILIAL),.F.,(cQuery)->R8_DURACAO})
			
	EndIf
	
	(cQuery)->( DbSkip() )

EndDo

(cQuery)->( DBCloseArea() )

RestArea(aAreaSRA)
RestArea(aArea)

Return(Nil)

/*/{Protheus.doc}GetLimitVacation
- Retorna o período concessivo do funcionário.

@author:	Matheus Bizutti
@since:	12/04/2017
@param:	- aOcurances - Array passado por referência para obter as ausências;
			- cMat - Matrícula que será utilizada como filtro - No while dos funcionários, é chamada essa função passando a matrícula que está lendo;
			- cBranchVld - Filial utilizada ao logar ( GetCookie() )
			- cMatSRA - Matrícula do usuário Logado ( Necessário para futura implementação) 

/*/
Function GetLimitVacation(aOcurances, cMat, cBranchVld,cMatSRA,aFields,oFields,lConvivence,cJsonObj)

Local aAbsences 	:= {}
Local cQuery 		:= GetNextAlias()
Local cBranch		:= ""
Local aArea		:= GetArea() // current area
Local aAreaSRA	:= SRA->(GetArea())
Local aPeriod		:= {}

Default aOcurances	:= {}
Default cMat			:= ""
Default cBranchVld	:= FwCodFil()
Default cMatSRA		:= ""
Default aFields		:= {}
Default cJsonObj		:= "JsonObject():New()"
Default oFields		:= &cJsonObj
Default lConvivence	:= .F.

cBranch := xFilial("SRF", cBranchVld)

BEGINSQL ALIAS cQuery

	SELECT *
	FROM %Table:SRF% SRF
	WHERE
		SRF.RF_FILIAL = %Exp:cBranch% AND
		SRF.RF_MAT = %Exp:cMat%  AND
		SRF.RF_STATUS = '1' AND
		SRF.%NotDel%
	
ENDSQL

DbSelectArea("SRA")
DbSetOrder(1)

While (cQuery)->(!Eof())

	If SRA->( DbSeek(xFilial("SRA") + (cQuery)->RF_MAT) ) .And. SRA->RA_SITFOLH = ' ' .And. SRA->RA_FILIAL + SRA->RA_MAT == (cQuery)->RF_FILIAL + (cQuery)->RF_MAT
	
			aPeriod := PeriodConcessive((cQuery)->RF_DATABAS,(cQuery)->RF_DATAFIM)
			
			If lConvivence
				oFields := &cJsonObj
				oFields["type"] := 'initVacationLimit'
				oFields["value"]:= aPeriod[1]
				
				Aadd(aFields, oFields)
				oFields := Nil
				oFields := &cJsonObj
				oFields["type"] := 'endVacationLimit'
				oFields["value"]:= aPeriod[2]
				Aadd(aFields, oFields)
				oFields := &cJsonObj
				
				oFields["type"] := 'vacationBonus'
				oFields["value"]:= getBonus((cQuery)->RF_MAT,aPeriod[1],aPeriod[2])
				Aadd(aFields, oFields)
				oFields := &cJsonObj
			EndIf
			
		aAdd(aOcurances, {(cQuery)->RF_MAT,;
			              (cQuery)->RF_FILIAL+(cQuery)->RF_MAT,;
			               "vacationLimit",;
			               "empty",;
			               aPeriod[1],;
			               aPeriod[2],;
			               getBonus((cQuery)->RF_MAT,;
			               aPeriod[1],;
			               aPeriod[2]),;
			               .F.,;
			               {},;
			               Nil,;
			               .F.,;
			               Nil})
		
	EndIf

	(cQuery)->( DbSkip() )

EndDo

	(cQuery)->( DBCloseArea() )

	RestArea(aAreaSRA)
	RestArea(aArea)

Return(Nil)

/*/{Protheus.doc}GetVacationWKF
- Retorna a RH3 referentes a Férias.

@author:	Matheus Bizutti
@since:	12/04/2017
@param:	- aOcurances - Array passado por referência para obter as ausências;
			- cMat - Matrícula que será utilizada como filtro - No while dos funcionários, é chamada essa função passando a matrícula que está lendo;
			- cBranchVld - Filial utilizada ao logar ( GetCookie() )
			- cMatSRA - Matrícula do usuário Logado ( Necessário para futura implementação) 

/*/
Function GetVacationWKF(aOcurances, cMat, cBranchVld,cMatSRA)

Local aAbsences 		:= {}
Local cQuery 			:= GetNextAlias()
Local cBranch			:= ""
Local aArea			:= GetArea() // current area
Local aAreaSRA		:= SRA->(GetArea())
Local dDataIni		:= cToD(" / / ")
Local dDataFim		:= cToD(" / / ")
Local nAbsDays		:= 0

Default aOcurances	:= {}
Default cMat 			:= ""
Default cBranchVld  	:= FwCodFil()
Default cMatSRA		:= ""

cBranch := xFilial("RH3", cBranchVld)

BEGINSQL ALIAS cQuery
	SELECT RH3.RH3_FILIAL, RH3.RH3_CODIGO, RH3.RH3_MAT, RH3.RH3_DTSOLI,RH3.RH3_VISAO, RH3.RH3_FILINI, RH3.RH3_MATINI, RH3.RH3_FILAPR, RH3.RH3_MATAPR, RH3.RH3_STATUS, RH3.RH3_TIPO
	   	   FROM %table:RH3% RH3
	WHERE  RH3.RH3_MATAPR	= %Exp:cMatSRA%                                  	AND	
			RH3.RH3_FILIAL	= %Exp:cBranch% 											AND
			RH3.RH3_MAT 		= %Exp:cMat%												AND
			RH3.RH3_TIPO		= 'B'														AND
			RH3.RH3_STATUS	= '1'														AND
			RH3.%NotDel% 
ENDSQL

DbSelectArea("SRA")
DbSetOrder(1)

DbSelectArea("RH4")

While (cQuery)->(!Eof())

	If SRA->( DbSeek(xFilial("SRA") + (cQuery)->RH3_MAT) ) .And. SRA->RA_SITFOLH = ' ' .And. SRA->RA_FILIAL + SRA->RA_MAT == (cQuery)->RH3_FILIAL + (cQuery)->RH3_MAT
	
		If RH4->(dbSeek(xFilial("RH4") + (cQuery)->RH3_CODIGO ))
		
			While RH4->(!Eof()) .And. RH4->RH4_CODIGO == (cQuery)->RH3_CODIGO
				If RH4->RH4_CAMPO == "R8_DATAINI"
					dDataIni := RH4->RH4_VALNOV
				ElseIf RH4->RH4_CAMPO == "R8_DATAFIM"
					dDataFim := RH4->RH4_VALNOV
				ElseIf RH4->RH4_CAMPO == "R8_DURACAO"
					nAbsDays := RH4->RH4_VALNOV
				EndIf
				
				RH4->(DbSkip())
			EndDo
		
		EndIf
	
		aAdd(aOcurances, {(cQuery)->RH3_MAT,																						;
			               (cQuery)->RH3_FILIAL+(cQuery)->RH3_MAT+(cQuery)->RH3_CODIGO,										;
			               "vacation",																								;
			               getStatusWKF((cQuery)->RH3_STATUS),																	;
			               Iif(!Empty(dDataIni),dDataIni,Nil),																	;
			               Iif(!Empty(dDataFim),dDataFim,Nil),																	;
			               0,																											;
			               .F.,																										;
			               {(cQuery)->RH3_MATAPR},																					;
			               Nil,																										;
			               Iif((cQuery)->RH3_STATUS $ "1" .And. Alltrim((cQuery)->RH3_MAT) != Alltrim(cMatSRA),.T.,.F.),	;
			               nAbsDays})
		
	EndIf

	(cQuery)->( DbSkip() )

EndDo

(cQuery)->( DBCloseArea() )

RestArea(aAreaSRA)
RestArea(aArea)

Return(Nil)

/*/{Protheus.doc}getBonus
- Retorna dias de Abono.
@author: 	Matheus Bizutti	
@since:		12/04/2017

/*/
Function getBonus(cMat,dDtBase,dDtAte)

Local aAbsences 	:= {}
Local cQuery 		:= GetNextAlias()
Local cBranch		:= xFilial("SRH")
Local aArea		:= GetArea() // current area
Local aAreaSRA	:= SRA->(GetArea())
Local nQtdAbono	:= 0

Default cMat 		:= ""
Default dDtBase	:= CtoD(" / / ")
Default dDtAte	:= CtoD(" / / ")

BEGINSQL ALIAS cQuery

	SELECT *
	   	   FROM %table:SRH% SRH
	WHERE SRH.RH_MAT = %Exp:cMat% AND
	      SRH.RH_ROTEIR = 'FER' AND
	      SRH.RH_DABONPE > 0 AND
	   	  SRH.%NotDel%
	
ENDSQL

While (cQuery)->(!Eof())

	nQtdAbono += (cQuery)->RH_DABONPE
	
	(cQuery)->( DbSkip() )
EndDo

(cQuery)->( DBCloseArea() )

RestArea(aAreaSRA)
RestArea(aArea)

Return(nQtdAbono)


/*/{Protheus.doc}filterService
- Alimenta o Json de Retorno baseado no filtro utilizado ( TEAMS OR ROLES ) por query param.
@author: 	Matheus Bizutti	
@since:		12/04/2017

/*/
Function filterService(id,name,cJsonObj,aData,aCoordTeam,cType)

Local nX			:= 0
Local nY			:= 0
Local oService	:= Nil
Local cOldId		:= ""

Default id 			:= ""
Default name			:= ""
Default cType			:= ""
Default aData			:= {}
Default aCoordTeam	:= {}
Default cJsonObj		:= "JsonObject():New()"

If Len(aCoordTeam) > 0 
	
	// - Ordena por departamento.
	ASORT(aCoordTeam[1]:ListOfEmployee,,, { |x, y| x:Department > y:Department } ) 
	For nX := 1 To Len(aCoordTeam)
	
		For nY := 1 To Len(aCoordTeam[nX]:ListOfEmployee)
		
			 oService	:= &cJsonObj
			 	
			 If  EncodeUTF8(Alltrim(aCoordTeam[nX]:ListOfEmployee[nY]:Department)) != cOldId
			 
			 	If cType == "teams"
			 		oService["id"]   := EncodeUTF8(Alltrim(aCoordTeam[nX]:ListOfEmployee[nY]:Department))
			 		oService["name"] := EncodeUTF8(Alltrim(aCoordTeam[nX]:ListOfEmployee[nY]:DescrDepartment))
			 	ElseIf cType == "roles"
			 		oService["id"]   := EncodeUTF8(Alltrim(aCoordTeam[nX]:ListOfEmployee[nY]:FunctionId))
			 		oService["name"] := EncodeUTF8(Alltrim(aCoordTeam[nX]:ListOfEmployee[nY]:FunctionDesc))
			 	EndIf
				 
				Aadd(aData,oService)
				 
				cOldId	:= EncodeUTF8(Alltrim(aCoordTeam[nX]:ListOfEmployee[nY]:Department))
				 
			EndIf
			 
		Next nY
				
	Next nX

EndIf

Return(Nil)

/*/{Protheus.doc}validDate
- Valida as datas de exibição das ocorrências.
@author: 	Matheus Bizutti	
@since:		12/04/2017

/*/
Static Function validDate(qryStringInit , dtAfastInit ,qryStringEnd, dtAfastEnd )

Local lRet			:= .T.
Local cDtInit		:= ""
Local cDtFinish 	:= ""

Default qryStringInit 	:= ""
Default dtAfastInit	  	:= dDataBase
Default qryStringEnd  	:= ""
Default dtAfastEnd 	  	:= dDataBase

If !Empty(qryStringInit) .And. !Empty(qryStringEnd)

	cDtInit 	:= Ctod(Substr(qryStringInit,9,2) + "/" + Substr(qryStringInit,6,2) + "/" + Substr(qryStringInit,1,4))
	cDtFinish	:= Ctod(Substr(qryStringEnd,9,2)  + "/" + Substr(qryStringEnd,6,2)  + "/" + Substr(qryStringEnd,1,4))

	// - A SRF e a SR8 não tem o mesmo padrão para os CAMPOS DATA
	// - Por isso transformamos tudo em DATE para tratamento.
	If ValType(dtAfastInit) == "C" .Or. ValType(dtAfastEnd) == "C"
		dtAfastInit := CTOD(Alltrim(dtAfastInit))
		dtAfastEnd  := CTOD(Alltrim(dtAfastEnd))
	EndIf

	If !(dtAfastInit >= cDtInit .And. dtAfastEnd <= cDtFinish)
		lRet := .F.
	EndIf

EndIf

Return(lRet)

/*/{Protheus.doc}getDescs
- Retorna a descrição dos arquivos: SRJ e RCM.
@author: 	Matheus Bizutti	
@since:		12/04/2017

/*/
Static Function getDescs(cCod,lIsRoleDescription,cBranchVld)

Local cDesc		:= ""

Default cCod	:= ""
Default lIsRoleDescription := .F.
Default cBranchVld := FwCodFil()

cDesc := Iif( lIsRoleDescription, FDesc("SRJ", cCod, "RJ_DESC",,cBranchVld ) , Alltrim(FDesc("RCM", cCod, "RCM_DESCRI",,cBranchVld ) ) )

Return( Alltrim(cDesc) )

/*/{Protheus.doc}getStatusWKF
- De/Para dos Status enviados pelo Front-End ao Rest;
@author: 	Matheus Bizutti	
@since:		12/04/2017

/*/
Static Function getStatusWKF(cStatus)

Local cDesc 	:= ""
Default cStatus := ""

/*
- DE/PARA
- STATUS PROTHEUS -> STATUS FRONTEND

"empty": vazio utilizado por período aquisitivo
"approving": em aprovação (primeiro nível gestor/coordenador, solicitada, etc)
"approved": em aprovação DP/RH, aprovado pelo gestor
"rejected": rejeitado
"closed": aprovada pelo RH/DP, marcada, pagas, finalizadas

*/

DO CASE
	CASE cStatus == "1" // Solicitada
		cDesc := "approving"
	CASE cStatus == "2" // Atendida pelo RH
		cDesc := "closed"
	CASE cStatus == "3" // Reprovada
		cDesc := "rejected"
	CASE cStatus == "4" // Aguardando Efetivacao do RH
		cDesc := "approved"
	OTHERWISE
		cDesc := "empty"
ENDCASE

Return(cDesc)

/*/{Protheus.doc}SetJson
- Função IMPORTANTISSIMA* responsável por efetuar a criação do JSON baseada nas ocorrências (Array aOcurances).
@author: 	Matheus Bizutti	
@since:		12/04/2017

/*/
Function SetJson(oAbsences,aAbsences,cJsonObj,aOcurances,nX)

Local aDateGMT		:= {}

Default aAbsences		:= {}
Default cJsonObj		:= "JsonObject():New()"
Default oAbsences		:= &cJsonObj
Default aOcurances	:= {}
Default nX				:= 0

oAbsences  			:= &cJsonObj

If !Empty(aOcurances)					
	// - Adiciona as ausencias 
	// - definidas pelos seus tipos (enum) do FrontEnd
	oAbsences["id"] 					:= aOcurances[nX][2]
	oAbsences["type"] 				:= aOcurances[nX][3]
	oAbsences["status"]				:= aOcurances[nX][4]
	
	// - A SRF e a SR8 não tem o mesmo padrão para os CAMPOS DATAINI
	// - Por isso transformamos tudo em DATE para tratamento em FORMATO GTM.
	If !(Valtype(aOcurances[nX][5]) == "U" .And. ValType(aOcurances[nX][6]) == "U")
		
		aDateGMT := {}
		If ValType(aOcurances[nX][5]) == "C" .Or. ValType(aOcurances[nX][6]) == "C"
			
			If "/" $ aOcurances[nX][5] .And. "/" $ aOcurances[nX][6]
				aOcurances[nX][5] := Substr(aOcurances[nX][5],7,4) + Substr(aOcurances[nX][5],4,2) + Substr(aOcurances[nX][5],1,2)
				aOcurances[nX][6] := Substr(aOcurances[nX][6],7,4) + Substr(aOcurances[nX][6],4,2) + Substr(aOcurances[nX][6],1,2)
			EndIf
			
			aOcurances[nX][5] := STOD(aOcurances[nX][5])
			aOcurances[nX][6] := STOD(aOcurances[nX][6])
		
		EndIf
		
		aDateGMT := LocalToUTC( DTOS(aOcurances[nX][5]), "12:00:00" )
		oAbsences["initDate"] 				:= Substr(aDateGMT[1],1,4) + "-" + Substr(aDateGMT[1],5,2) + "-" + Substr(aDateGMT[1],7,2) + "T" + aDateGMT[2] + "Z"
		
		aDateGMT := {}
		aDateGMT := LocalToUTC( DTOS(aOcurances[nX][6]), "12:00:00" )
		oAbsences["endDate"]				:= Substr(aDateGMT[1],1,4) + "-" + Substr(aDateGMT[1],5,2) + "-" + Substr(aDateGMT[1],7,2) + "T" + aDateGMT[2] + "Z"
	EndIf
	
	oAbsences["vacationBonus"] 			:= aOcurances[nX][7]
	oAbsences["approved"] 				:= aOcurances[nX][8]
	oAbsences["approvers"]				:= aOcurances[nX][9]
	oAbsences["justify"]					:= Iif(aOcurances[nX][10] != Nil, EncodeUTF8(aOcurances[nX][10]), aOcurances[nX][10])
	oAbsences["statusAbbr"]				:= Nil
	oAbsences["statusLabel"]				:= Nil
	oAbsences["canApprove"]				:= aOcurances[nX][11]
	If aOcurances[nX][12] != Nil
		oAbsences["absenceDays"]			:= aOcurances[nX][12]
	EndIf
	
	aAdd(aAbsences, oAbsences)
Else
	// - Lista Vazia
	aAbsences := {}
EndIf

Return(Nil)