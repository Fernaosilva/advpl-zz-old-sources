#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SMRESTPRC.CH"
#INCLUDE "ISAMQry.CH"

//-----------------------------------------------------------------------
/*/{Protheus.doc} SMRESTPRC

Rotina de Controle do Processamento das Requisições via Rest (WebServices)

@author Allan Constantino Bonfim
@since 04/12/2015
@version 1.0 
/*/
//-----------------------------------------------------------------------
Function SMRESTPRC()

Local aArea		:= GetArea()
Local nX		:= 0
Local oBrowse
Local aLegenda

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('Z10')
oBrowse:SetDescription(STR0001)

aLegenda := SMRLEGEN()

For nX := 1 To Len(aLegenda)
	oBrowse:AddLegend(aLegenda[nX][1], aLegenda[nX][2], aLegenda[nX][3])
Next

// Remove os botões de navegação na edição ou visualização do model
oBrowse:SetUseCursor(.F.)
oBrowse:Activate()
	
RestArea(aArea)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MODELDEF

Definição do modelo de Dados

@author Allan Constantino Bonfim
@since 04/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MODELDEF()

Local oStruZ10	:= FWFormStruct(1, 'Z10')
Local oModel

oModel := MPFormModel():New("SMRESTPRC")
oModel:AddFields('Z10MASTER',/*cOwner*/, oStruZ10)

oModel:SetVldActivate({|oModel| SMRESTACT(oModel)})

oModel:SetDescription(STR0001)

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} VIEWDEF

Definição da View do Pedido de Compras

@author Allan Constantino Bonfim
@since 04/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function VIEWDEF()

Local oModel 	:= FWLoadModel("SMRESTPRC")
Local oStruZ10	:= FWFormStruct(2, 'Z10')
Local oView

oView := FWFormView():New()
oView:SetModel(oModel)

oView:AddField("VIEW_Z10MASTER", oStruZ10, "Z10MASTER")

oView:SetCloseOnOk({|| .T.})

Return oView 

//-------------------------------------------------------------------
/*/{Protheus.doc} MENUDEF

Cria o Menu da Rotina

@author Allan Constantino Bonfim
@since 04/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aRet := {}

ADD OPTION aRet	TITLE STR0006	ACTION "AxPesqui"			OPERATION 1 ACCESS 0 //"Pesquisar"
ADD OPTION aRet TITLE STR0007 	ACTION 'VIEWDEF.SMRESTPRC' 	OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRet TITLE STR0008 	ACTION 'VIEWDEF.SMRESTPRC' 	OPERATION 3 ACCESS 0 //"Incluir"
ADD OPTION aRet TITLE STR0009 	ACTION 'VIEWDEF.SMRESTPRC' 	OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aRet TITLE STR0010 	ACTION 'VIEWDEF.SMRESTPRC' 	OPERATION 5 ACCESS 0 //"Excluir"

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SMRLEGEN

Cria a Legenda da Rotina

@author Allan Constantino Bonfim
@since 04/12/2015
@version 1.0 
/*/
//-----------------------------------------------------------------------
Function SMRLEGEN()

Local aLegRet := {}

AADD(aLegRet, {"Z10->Z10_STATUS == '1'"	, "BLUE"	, STR0002}) //1="Em Processamento"
AADD(aLegRet, {"Z10->Z10_STATUS == '2'"	, "GREEN"	, STR0003}) //2="Concluido"
AADD(aLegRet, {"Z10->Z10_STATUS == '3'"	, "RED"		, STR0004}) //3="Falha no Processamento"
AADD(aLegRet, {"Z10->Z10_STATUS == '4'"	, "BLACK"	, STR0005}) //4="Cancelado"

Return aLegRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SMRESTACT

Função para ativar o model

@author Allan Constantino Bonfim
@since 04/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SMRESTACT(oModelAct) 

Local lRet       	:= .T.
Local nOperation 	:= oModelAct:GetOperation()
Local oModelZ10 	:= oModelAct:GetModel("Z10MASTER")

If nOperation == MODEL_OPERATION_INSERT 
/*
	If !IsInCallStack({"SMRESINI"}) .AND. !"ADMINISTRADOR" $ UPPER(ALLTRIM(cUsuario()))
		HELP(2, "NAOINCLUI", STR0011, STR0012) //""Operação não permitida para o status atual" #"Selecione um tipo de operação válido"
		lRet := .F.	
	EndIf
	*/
ElseIf nOperation == MODEL_OPERATION_UPDATE

ElseIf nOperation == MODEL_OPERATION_DELETE
	
	HELP(2, "NAODEL", STR0011, STR0012) //""Operação não permitida para o status atual" #"Selecione um tipo de operação válido"
	lRet := .F.

EndIf
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SMIDSXE

Função para gerar o ID do Processo do WebService

@author Allan Constantino Bonfim
@since 07/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function SMIDSXE(cAliasID, cCampoID, nOrdemID) 

Local cIdRet    	:= ""

Default cAliasID	:= ""
Default cCampoID	:= ""
Default nOrdemID	:= 1

(cAliasID)->(DbSetorder(nOrdemID)) 

cIdRet := GETSXENUM(cAliasID, cCampoID,, nOrdemID)  // <alias>, <campo>, <aliasSXE>, <ordem>
cIdMay := cAliasID + ALLTRIM(xFilial(cAliasID)) + cIdRet

Do While (SMSeek(xFilial(cAliasID) + cIdRet) .OR. !MayIUseCode(cIdMay))
	cIdRet := Soma1(cIdRet, Len(cIdRet))  
 	(cAliasID)->(FreeUsedCode())
    cIdMay := cAliasID + ALLTRIM(xFilial(cAliasID)) + cIdRet
EndDo

Return cIdRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SMRESINC

Função para incluir um Processo do WebService

@author Allan Constantino Bonfim
@since 07/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function SMRESINC(cOrigem, cDesc, cWebServ, cStatus, cData, cHora, cUserInc) 

Local aArea			:= GetArea()'
Local oModelWeb		:= FwLoadModel("SMRESTPRC")
Local oModelZ10 	:= oModelWeb:GetModel("Z10MASTER")
Local aErro
Local lRet 			:= .T.

Default cOrigem		:= ""
Default cWebServ	:= ""
Default cStatus		:= ""
Default cData		:= ""
Default cHora		:= ""
Default cUserInc	:= ""
Default cDesc		:= ""

If !EMPTY(cOrigem) .OR. !EMPTY(cWebServ)
	
	oModelWeb:SetOperation(3) //MODEL_OPERATION_INSERT
	
	If oModelWeb:Activate()
		oModelZ10:SetValue("Z10_DESC"	, PADR(cDesc, TamSX3("Z10_DESC")[1]))
		oModelZ10:SetValue("Z10_ORIGEM"	, UPPER(ALLTRIM(cOrigem)))
		oModelZ10:SetValue("Z10_WEBSRV"	, UPPER(ALLTRIM(cWebServ)))
		
		If !EMPTY(cStatus)
			oModelZ10:SetValue("Z10_STATUS"	, cStatus)
		EndIf
		
		If !EMPTY(cData)
			oModelZ10:LoadValue("Z10_DATIN", STOD(cData))
		EndIf
	
		If !EMPTY(cHora)
			oModelZ10:LoadValue("Z10_HORIN", cHora)
		EndIf

		If !EMPTY(cUserInc)
			oModelZ10:LoadValue("Z10_USUARI", SUBSTR(cUserInc, 1, TamSX3("Z10_USUARI")[1]))
		EndIf
	
		If EMPTY(oModelZ10:GetValue("Z10_USUARI"))
			oModelZ10:LoadValue("Z10_USUARI",  SUBSTR("Administrador", 1, TamSX3("Z10_USUARI")[1]))
		EndIf
		
		If oModelWeb:VldData()
			If oModelWeb:CommitData()
				cIdProcess 	:= Z10->Z10_ID
				SmRestIdProc(cIdProcess)
				cStatus		:= Z10->Z10_STATUS
				cOrigem		:= Z10->Z10_ORIGEM
				cDesc		:= Z10->Z10_DESC
								
				//SmRESTResponse('{"processId":' + SmTrimJson(cIdProcess) + ', "description":' + SmTrimJson(cDesc)+', "status":' + SmTrimJson(cStatus) +', "origem":' + SmTrimJson(cOrigem) + '}')
			Else
				aErro := oModelWeb:GetErrorMessage()
				Help(2,, cValToChar(aErro[6]))
				lRet := .F.
			EndIf
		Else
			aErro := oModelWeb:GetErrorMessage()
			Help(2,, cValToChar(aErro[6]))
			lRet := .F.		
		EndIf
		
		oModelWeb:DeActivate()
	Else
		aErro := oModelWeb:GetErrorMessage()
		Help(2,, cValToChar(aErro[6]))
		lRet := .F.
	EndIf
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SMRESALT

Função para alterar um Processo do WebService

@author Allan Constantino Bonfim
@since 07/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function SMRESALT(cIdProcess, cStatProc, cErrorProc, cResultProc) 

Local aArea			:= GetArea()
Local lRet			:= .T.
Local oModelWeb		:= FwLoadModel("SMRESTPRC")
Local oModelZ10 	:= oModelWeb:GetModel("Z10MASTER")
Local cRetProcess	:= ""
Local aErro

Default cIdProcess	:= ""
Default cStatProc	:= ""
Default cErrorProc	:= ""
Default cResultProc	:= ""

If !EMPTY(cIdProcess) .AND. !EMPTY(cStatProc)

	DbSelectArea("Z10")
	Z10->(DbSetOrder(1)) //Z10_FILIAL, Z10_ID
	
	If Z10->(SMSeek(xFilial("Z10")+cIdProcess))	
		oModelWeb:SetOperation(4) //MODEL_OPERATION_UPDATE
		
		cRetProcess := DecodeUTF8(IIF(cStatProc >= "3", cErrorProc, cResultProc))
						
		If oModelWeb:Activate()	
			oModelZ10:SetValue("Z10_STATUS"		, cStatProc)		
			oModelZ10:SetValue("Z10_RESULT"		, cRetProcess)
			oModelZ10:LoadValue("Z10_DATFIM"	, dDatabase)
			oModelZ10:LoadValue("Z10_HORFIM"	, TIME())

			If oModelWeb:VldData()
				If oModelWeb:CommitData()
				
					//SmRESTResponse(cRetProcess)                
					lRet := .T.
				Else
					aErro := oModelWeb:GetErrorMessage()
					HELP(2,, cValToChar(aErro[6]))
					lRet := .F.				
				EndIf
			Else
				aErro := oModelWeb:GetErrorMessage()
				HELP(2,, cValToChar(aErro[6]))
				lRet := .F.				
							
			EndIf
			
			oModelWeb:DeActivate()
		Else
			aErro := oModelWeb:GetErrorMessage()
			HELP(2,, cValToChar(aErro[6]))
			lRet := .F.						
		EndIf
	EndIf

EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SMRESTVLD

Valida a quantidade de processos do WebService em execução

@author Allan Constantino Bonfim
@since 09/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function SMRESTVLD(cOrigProc, nQtdProc, cIdProc, lFinaliz) 

Local aArea		:= GetArea()
Local lRet		:= .T.
Local nQtdReg	:= 0
Local oModelWeb	:= FwLoadModel("SMRESTPRC")
Local oModelZ10 := oModelWeb:GetModel("Z10MASTER")

Default cOrigProc	:= ""
Default nQtdProc	:= 1
Default cIdProc		:= ""
Default lFinaliz	:= .F.

If !EMPTY(cIdProc)
	DbSelectArea("Z10")
	Z10->(DbSetOrder(1)) //Z10_FILIAL+Z10_ORIGEM+Z10_STATUS
	If Z10->(SMSeek(xFilial("Z10")+PADR(cIdProc, TAMSX3("Z10_ID")[1])))
		cOrigProc := Z10->Z10_ORIGEM
	EndIf
EndIf

DbSelectArea("Z10")
Z10->(DbSetOrder(3)) //Z10_FILIAL+Z10_ORIGEM+Z10_STATUS

If !EMPTY(cOrigProc)

	If Z10->(SMSeek(xFilial("Z10")+PADR(cOrigProc, TAMSX3("Z10_ORIGEM")[1])+"1"))

		//nQtdReg++
		
		While !Z10->(Eof()) .AND. xFilial("Z10") == Z10->Z10_FILIAL .AND. PADR(cOrigProc, TAMSX3("Z10_ORIGEM")[1]) == Z10->Z10_ORIGEM .AND. Z10->Z10_STATUS == "1"

			If lFinaliz

				oModelWeb:SetOperation(4) //MODEL_OPERATION_UPDATE
				
				If oModelWeb:Activate()	
					oModelZ10:SetValue("Z10_STATUS"		, "4")
					oModelZ10:LoadValue("Z10_DATFIM"	, dDatabase)
					oModelZ10:LoadValue("Z10_HORFIM"	, TIME())
					
					If oModelWeb:VldData()
						If oModelWeb:CommitData()
							//SmRESTResponse(cRetProcess)                
							lRet := .T.
						Else
							aErro := oModelWeb:GetErrorMessage()

							HELP(2,, cValToChar(aErro[6]))
							lRet := .F.				
						EndIf
					Else
						aErro := oModelWeb:GetErrorMessage()

						HELP(2,, cValToChar(aErro[6]))
						lRet := .F.				
									
					EndIf
				
					oModelWeb:DeActivate()
				Else
					aErro := oModelWeb:GetErrorMessage()

					HELP(2,, cValToChar(aErro[6]))
					lRet := .F.						
				EndIf
				
				nQtdReg :=  0
			Else	
				nQtdReg++
			EndIf

			Z10->(DbSkip())
		EndDo
	EndIf
EndIf	

If nQtdReg >= nQtdProc
	lRet := .F.
	HELP(2,, STR0014)
EndIf 	

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SMRESTLOCK

Ativa / desativa o lock da transação da rotina do WebService em execução

@author Allan Constantino Bonfim
@since 09/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function SMRESTLOCK(cNameLock, nOpcLock, lCheckOnly) 

Local aArea			:= GetArea()
Local lRet			:= .T.
Local cFilLock		:= xFilial()

Default cNameLock	:= ""
Default nOpcLock	:= 1
Default lCheckOnly	:= .F.

cNameLock := (ALLTRIM(cFilLock)+ALLTRIM(cNameLock))

If !EMPTY(cNameLock)
	If nOpcLock == 1
		If !FWAddSemaphore(cNameLock, lCheckOnly)
			HELP(2,, STR0015)
			lRet := .F.
		EndIf
	ElseIf nOpcLock == 2
		FWEndCritical(cNameLock)
	EndIf		
EndIf 	

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SMRESTSTART

Checa se um processo de segundo plano pode ser iniciado

@author Allan Constantino Bonfim
@since 09/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function SMRESTSTART(cOrigProc, nQtdProc, cRotina, oDados)

Local lRet	:= .T.

If SMRESTLOCK(cOrigProc, 1, .T.) .OR. SMRESTVLD(cOrigProc, nQtdProc)
	STARTJOB(cRotina, GetEnvServer(), .F., SmObj2Json(oDados), cEmpAnt, SubStr(cFilAnt, 3))
Else
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SMRESTEXEC

Executa o processo principal do WebService 

@author Allan Constantino Bonfim
@since 09/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function SMRESTEXEC(cOrigProc, cDescProc, cWebProc, bExec) 
Local aHelp
Local aArea			:= GetArea()
Local lRet			:= .T.
Local lLocked       := .F.
Local cAux1, cAux2

Default cOrigProc	:= ""
Default cDescProc	:= ""
Default	cWebProc	:= ""

If !SMRESTLOCK(cOrigProc, 1, .F.)
	SMTHROW TYPE "CLIENTERROR" ERROR STR0015
Endif
lLocked := .T.
If !SMRESTVLD(cOrigProc,,, .T.)
	SMTHROW TYPE "CLIENTERROR" ERROR STR0014
EndIf
If !SMRESINC(cOrigProc, cDescProc, cWebProc)
	HelpError() //Lança uma exceção baseada no help
EndIf 

If !Eval(bExec)
	HelpError() //Lança uma exceção baseada no help
EndIf
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} HelpError

Retorna o Help com o erro na execução do processo

@author Thiago Santos
@since 16/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function HelpError()

Local aHelp := FWGetUltHlp()
Local cAux1	:= ""
Local cAux2	:= ""

aEval(aHelp[2], {|x| cAux1 += " " + Alltrim(x)})
aEval(aHelp[3], {|x| cAux2 += x + CRLF})
FWFreeObj(aHelp)
SMTHROW TYPE "CLIENTERROR" ERROR cAux1 + ". " + cAux2

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SMRESTXGET

GET dos processos do WebService em execução

@author Allan Constantino Bonfim
@since 14/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function SMRESTXGET(cOrigProc, cIdProc, cStatus) 

Local aArea		:= GetArea()
Local lRet		:= .T.
Local cRestResp	:= ""
Local cError
Local cQuery
Local cResult
Local cTmp

Default cOrigProc	:= ""
Default cIdProc		:= ""
Default cStatus		:= "1"


cQuery := "SELECT TOP 1 R_E_C_N_O_ FROM Z10 WHERE Z10_FILIAL = '" + xFilial("Z10") + "' and D_E_L_E_T_ = ' ' and "

If !EMPTY(cIdProc)
	cQuery += "Z10_ID = '" + cIdProc + "'"
ElseIf !EMPTY(cOrigProc)
	cQuery += "Z10_ORIGEM = '" + cOrigProc + "'"
EndIf

cQuery += " ORDER BY R_E_C_N_O_ DESC"

cTmp := SmSQLExec(cQuery)

If !(cTmp)->(Eof())
	Z10->(dbGoto((cTmp)->R_E_C_N_O_))
	cOrigProc := Alltrim(Z10->Z10_ORIGEM)
	IF Z10->Z10_STATUS == "1"
		If SMRESTLOCK(cOrigProc,, .T.)
			SMRESALT(Alltrim(Z10->Z10_ID), "4", '{"errorCode":500, "errorMessage": "Processo cancelado por motivo desconhecido"}', "")
		Endif
	Endif

	If Z10->Z10_STATUS $ "34"
		cError := Z10->Z10_RESULT
		cResult := "null"
	Else
		cResult := Z10->Z10_RESULT
		cError  := "null"
	EndIf
	If Empty(cResult)
		cResult := "null"
	EndIf
	If Empty(cError)
		cError := "null"
	EndIf
	
	cRestResp += '{'
	cRestResp +=  '"initialDate":' + SmTrimJson(Z10->Z10_DATINI)
	cRestResp += ',"endDate":' + SmTrimJson(Z10->Z10_DATFIM)
	cRestResp += ',"initialTime":' + SmTrimJson(Z10->Z10_HORINI)
	cRestResp += ',"endTime":' + SmTrimJson(Z10->Z10_HORFIM)
	cRestResp += ',"error":' + DecodeUTF8(cError)
	cRestResp += ',"processId":' + SmTrimJson(Z10->Z10_ID)
	cRestResp += ',"description":' + SmTrimJson(Z10->Z10_DESC)
	cRestResp += ',"status":' + SmTrimJson(Z10->Z10_STATUS)
	cRestResp += ',"result":' + DecodeUTF8(cResult)
	cRestResp += '}'
Else
	cRestResp += '{'
	cRestResp +=  '"initialDate":null'
	cRestResp += ',"endDate":null'
	cRestResp += ',"initialTime":null'
	cRestResp += ',"endTime":null'
	cRestResp += ',"error":null'
	cRestResp += ',"processId":null
	cRestResp += ',"description":"' + Encode64(STR0013) + '"
	cRestResp += ',"status":"0"
	cRestResp += ',"result":null
	cRestResp += '}'
EndIf	

SmRESTResponse(cRestResp)

(cTmp)->(dbCloseArea())

RestArea(aArea)

Return lRet