#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"
#INCLUDE "FWMVCDEF.CH"


//Nome do job de execução assíncrona da FIRST API
#DEFINE JOBNAME "ASYNCFIRSTAPI"
//Número máximo de registro a ser processados em sequência por ambiente
Static _MAXREGPROC
//Delay de execução entre chamadas separadas por ambiente
Static _EXECDELAY

/*/{Protheus.doc} SmMetaREST
Classe para execução de requisições do Facilitador em segundo plano.

@author thiago.santos
@since 21/06/2016
/*/
CLASS SmMetaREST
	DATA nRecno
	DATA model
	DATA idUrlparam
	DATA Content
	DATA Response

	METHOD New()
	METHOD GetContent()
	METHOD SetResponse()
	METHOD DoPost()

END WSRESTFUL

METHOD New() CLASS SmMetaREST

Return

/*/{Protheus.doc} GetContent
Retorna o conteúdo da requisição assíncrona da FIRST API

@author thiago.santos
@since 21/06/2016
/*/
METHOD GetContent() CLASS SmMetaREST

Return ::Content

/*/{Protheus.doc} SetResponse
Prepara a resposta para ser comitada na tabela assíncrona da FIRST API

@author thiago.santos
@since 21/06/2016
/*/
METHOD SetResponse(cResponse) CLASS SmMetaREST

::Response += cResponse

Return

/*/{Protheus.doc} DoPost
Chamada de rest baseado no facilitador em segundo plano

@param cEntity, character, nome da entidade
@param cOperation, character, operação: post, put ou delete
@param cGUID, character, id do lote a ser processado
@param cItemId, character, id do lote a ser processado

@author thiago.santos
@since 21/06/2016
/*/
METHOD DoPost(nRecno, cTenantid, cEntity, cOperation, cGUID, cItemId, cId, cData, nCSV, lHasError) CLASS SmMetaREST
Local aArea   := Z16->(GetArea())
Local bTeste  := SysErrorBlock({|e| ConOut("***ERRO DE SISTEMA****" + CRLF + e:ErrorStack)})
Local lRet    := .T.
Local nSecs   := Seconds()
Local cAPI
Local nRecnoAnt

::nRecno := nRecno

If FieldPos("Z16_SHA256") > 0 .And. !Empty(Z16_SHA256)
	//Se encontrar um registro com erro com mesmo SHA256 com menos de 24 horas,
	//retorna erro sem processar nada
	nRecnoAnt := Z16->(SmSQLGet("Z16", "R_E_C_N_O_", "Z16_STATUS = 2 and Z16_SHA256 = " + Any2DbStr(Z16_SHA256) ;
					+ " and Z16_OPER = " +  Any2DbStr(Z16_OPER) ;
					+ " and Z16_ENTITY = " +  Any2DbStr(Z16_ENTITY) ;
					+ " and Z16_ENV = " +  Any2DbStr(Z16_ENV) ;
					+ " and Z16_PROCDT >= " + Any2DbStr(DTOS(DATE() - 1) + SubStr(Z16_PROCDT, 9))))
EndIf

If Empty(nRecnoAnt)
	//A filial é alterada para o tenantId informado
	SmChangeFil(cTenantId)
	
	//A chave deve ser guardada para ser usada como referência no método SetResponse
	::model := cEntity
	::idUrlParam := cId
	::Content := cData
	::Response := ""
	
	ConOut("*************************************************")
	ConOut("Processando " + cOperation + " " + cEntity)
	ConOut("dados: " + cData)
	ConOut("*************************************************")
	cAPI := GetRealAPI(cEntity)
	
	HTTPSetHeader({}) //Para simular http
	If !Empty(cAPI)
		lRet := RestExecute(self, cAPI , cOperation, cId, cData)
	Else
		lRet := SmFApiMVC(self, cOperation, cEntity,, 2)
	EndIf
	ConOut("*************************************************")
	ConOut("Procesos terminado " + IIF(lRet, " com sucesso", " com erro"))
	ConOut("*************************************************")
Else
	ConOut("*************************************************")
	ConOut("Registro " + cValToChar(Z16->(Recno())) + " ignorado, pois registro igual foi enviado e deu erro há pouco tempo")
	ConOut("*************************************************")
	Z16->(dbGoto(nRecnoAnt))
	::Response := Z16->Z16_RET
	lRet := .F.
EndIf

CommitREST(self, lRet, nSecs, nCSV, @lHasError)

HTTPClearBody()

RestArea(aArea)
SysErrorBlock(bTeste)

Return lRet

/*/{Protheus.doc} CommitREST
Persiste o resultado da operação assíncrona de REST

@param self, object, objeto SmMetaREST
@param lresult, boolean, se a operação foi ou não bem sucedida
@param nCSV, integer, flag para uso em operações com CSV
@param lHasError, boolean, guarda informação de erro em operações com CSV

@author thiago.santos
@since 21/06/2016
/*/
Static Function CommitREST(self, lResult, nSecs, nCSV, lHasError)
Local nTempo := FWDeltaSecs(nSecs)
Local aErro  := {}
Local oJson

dbSelectArea("Z16")
If Recno() != ::nRecno
	dbGoTo(::nRecno)
EndIf

RecLock("Z16", .F.)
If Empty(nCSV)	
Z16_STATUS := IIF(lResult, 1, 2)
Z16_RET    := ::Response
Z16_PROCDT := SmDateTime()
Z16_QRYDT  := ""
Z16_TEMPO  := nTempo
Else
	Z16_QTPROC := Z16_QTPROC + 1
	oJson := SmGetJsonObj(::Response)
	
	Aadd(aErro, Alltrim(Str(Z16->Z16_QTPROC)))
	Aadd(aErro, IIF(lResult, "1", "2"))

	If oJson[#"errorCode"] != nil
		If Empty(oJson[#"errors"])
			Aadd(aErro, oJson[#"errorMessage"])
			Aadd(aErro, " ")
			Aadd(aErro, oJson[#"errorCode"])
		Else
			Aadd(aErro, oJson[#"errors"][1][#"message"])
			Aadd(aErro, oJson[#"errors"][1][#"property"])
			Aadd(aErro, oJson[#"errors"][1][#"code"])
		EndIf
	Else
		Aadd(aErro, oJson[#"id"] + " criado com sucesso;;")
	EndIf
		
	If Empty(Z16_RET)
		Z16_RET := "line;status;message;errorProperty;errorCode" + CRLF + Join(aErro, ";") + CRLF
	Else
		Z16_RET := Z16_RET + Join(aErro, ";") + CRLF
	EndIf
	
	If !lHasError .And. !lResult
		lHasError := .T.
	EndIf
	
	ConOut("nCSV ===== " + Str(nCSV))
	
	If nCSV == 3
		Z16_STATUS := IIF(lHasError, 2, 1)
		Z16_PROCDT := SmDateTime()
	EndIf
	
	Z16_QRYDT  := ""
	Z16_TEMPO  := Z16_TEMPO + nTempo
	
EndIf
MSUnlock()

::Response := ""

Return

/*/{Protheus.doc} RESTAsync
Chamada principal para controle assíncrono de execuções da FIRST API

@author thiago.santos
@since 21/06/2016
/*/
Function RESTAsync()


Return _async()

/*/{Protheus.doc} RESTAsyncP
Chamada principal para controle assíncrono de execuções da FIRST API, para entidades prioritárias

@author thiago.santos
@since 21/06/2016
/*/
Function RESTAsyncP()


Return _async("Z16_ENTITY in (" + Any2DbStr("NFECERTIFICATE") + ")")

Static Function _async(cFilter)
Local lContinue := .T.
Local nDelay := EXECDELAY()
Local aEnv
Local cEnv
Local cSQL
While !KillApp() .And. lContinue
	cSQL := "SELECT Z16_ENV, MAX(Z16_DTHR) MAXDT, MIN(Z16_DTHR) MINDT FROM Z16 WHERE Z16_STATUS = 0"
	If !Empty(cFilter)
		cSQL += " and " + cFilter
	EndIf
	cSQL += " GROUP BY Z16_ENV ORDER BY 3"
	SmSQLExec(cSQL, "Z16")
	
	If lContinue := (SmHasResult() .And. !Empty(Z16_ENV))
		SCAN
			cEnv := Alltrim(Z16_ENV)
			If FWAddSemaphore("BATCH_" + cEnv)
				ConOut("[ASYNCFIRST] PROCESSANDO " + cEnv)
				aEnv := FWDBEnvInfo(cEnv)
				FWInsertEnv(cEnv, aEnv)
				//A execução com startjob síncrono é para que a chamada possa ser feita no ambiente correto
				StartJob("SmDoAREST", GetEnvServer(), .T., cEnv, MAXDT, cFilter)
				FWDelSemaphore("BATCH_" + cEnv)
			EndIf
			Sleep( nDelay )
		ENDSCAN
	Else
		ConOut("[ASYNCFIRST] NÃO HÁ NADA A PROCESSAR")
	EndIf
	dbCloseArea()
EndDo

Return .T.

/*/{Protheus.doc} SmDoAREST
Método para execução de chamadas assíncronas da FIRST API, por ambiente.
O número máximo de requisições executadas por chamada é definido MAXREGPROC.

@param cMaxDT, character, 

@author thiago.santos
@since 21/06/2016
/*/
Main Function SmDoAREST(cEnv, cMaxDT, cFilter)
Local lFirstField
Local lHasError := .F.
Local nCSV
Local oAREST
Local nProc
Local cSQL
Local cTmp
Local nLinha    := 0
Local oLayout
Local nTam
Local oReader
Local aField
Local cLinha
Local aCabec
Local nI
Local cJson
Local cType


SetVarNameLen(50)
oAREST := SmMetaREST():New()
nProc := MAXREGPROC()

ConOut("[ASYNCFIRST][" + GetEnvServer() + "]Setando ambiente ")
FWSetRootPath(cEnv)
//Primeiramente, é preciso inicializar o ambiente
//Nesta etapa a filial é irrelevante pois a mesma será setada conforme mais pra frente
RPCSETENV("01", "01")
dbSelectArea("Z16")
dbSetorder(2)
cSQL := "SELECT TOP " + cValToChar(nProc) + " R_E_C_N_O_ FROM Z16"
cSQL += " WHERE Z16.D_E_L_E_T_ = '' and Z16_ENV = " + Any2Dbstr(Padr(FWEnvServer(), TamSX3("Z16_ENV")[1]))
cSQL += " and Z16_DTHR <= " + Any2Dbstr(cMaxDT)
cSQL += " and Z16_STATUS = 0"
If !Empty(cFilter)
	cSQL += " and " + cFilter
EndIf
cSQL += " ORDER BY Z16_DTHR"
cTmp := SMSQLExec(cSQL, "Z16")

ConOut("[ASYNCFIRST][" + GetEnvServer() + "]Iniciando processamento de lista ")

While !KillApp() .And. !Eof()
	nProc := FieldGet(1)
	dbSelectArea("Z16")
	dbGoto(nProc)
	If Deleted() .Or. Z16_STATUS != 0
		// Não fazer nada
	ElseIf SimpleLock() //Se não conseguir lockar o registro, outra thread já o está processando
		ConOut("[ASYNCFIRST][" + GetEnvServer() + "]Processando " + cValToChar(Recno()))
		//Para refletir o app e usuário do momento que o registro de fila foi incluso
		FWAppControl(Z16_MSAPPI, Z16_MSUSRI)
		If Upper(Alltrim(Z16_OPER)) == "CSV"
			ConOut("Processando CSV...")
			oLayout	:= SmJsonLayout(Alltrim(Z16_ENTITY), "GET")[1]
			
			If !SmIsAssocArray(oLayout)
				SMTHROW TYPE "INVALIDREQUEST" ERROR "Entidade " + Upper(Alltrim(Z16_ENTITY)) + " não possui layout de GET."
			EndIf
			
			oFields := .oLayout[#"fields"]
			nTam	 := Z16_QUANT
			nLinha  := 0
			oReader := BufferedReader():New(Z16_DATA, 0)

			While ! oReader:EndOfStream()
				cLinha	:= oReader:ReadLine()
				aField	:= Split(cLinha)
				
				If nLinha == 0
					
					aCabec := {}
					For nI := 1 to Len(aField)					
						cField := .oFields[#aField[nI]]	
						aAdd(aCabec, fieldInfo(aField[nI], cField)) //{'nome no json', 'tipo'}
					Next
					
				ElseIf nLinha > Z16->Z16_QTPROC
					
					cJson := "{"
					lFirstField := .T.
					
					For nI := 1 to Len(aField)
					
						cType	:= aCabec[nI, 2] //
						
						If Empty(cType) .Or. Empty(aField[nI])
							Loop
						EndIf
						
						If lFirstField
							lFirstField := .F.
							cJson += '"' + aCabec[nI, 1] + '":'
						Else
							cJson += ',"' + aCabec[nI, 1] + '":'
						EndIf

						If cType == "C"
							cJson += SmTrimJson(aField[nI])
						ElseIf cType == "N"
							aField[nI] := Val(StrTran(StrTran(aField[nI],".",""),",",".")) 
							cJson += cValToChar(aField[nI])
						ElseIf cType == "D"
							aField[nI] := CtoD(StrTran(aField[nI],"-","/"))
							cJson += '"' + DtoS(aField[nI]) + '"'
						Else
							SMTHROW TYPE "INVALIDREQUEST" ERROR "Tipo de dado não suportado para campo " + Upper(aField[nI])
						EndIf
						
					Next
					
					cJson += IIf(Empty(Alltrim(Z16->Z16_DEFAULT)),"}", ","+ Alltrim(Z16->Z16_DEFAULT) +"}")
					
					ConOut("nLinha = " + cValToChar(nLinha) + " ||| nTam = " + cValToChar(nTam))
					If nLinha == nTam
						nCSV := 3 //Último registro
					ElseIf nLinha == 1
						nCSV := 1 //Primeiro registro
					Else
						nCSV := 2 //Algum registro do meio
					EndIf 
					
					oAREST:DoPost(Recno(), Z16_FILIAL, Alltrim(Z16_ENTITY), "post" ;
									, Alltrim(Z16_GUID), Alltrim(Z16_ITEM), Alltrim(Z16_ENT_ID), cJson, nCSV, @lHasError)
					Sleep(1)
				EndIf
				nLinha++
			EndDo
			
			oReader:Close()
			
			//TODO: salvar cJson na Z16_DATA
			
		Else
			//Para refletir o app e usuário do momento que o registro de fila foi incluso
		oAREST:DoPost(Recno(), Z16_FILIAL, Alltrim(Z16_ENTITY), Lower(Alltrim(Z16_OPER)) ;
					, Alltrim(Z16_GUID), Alltrim(Z16_ITEM), Alltrim(Z16_ENT_ID), Z16_DATA)
		Sleep(1)
			//*************
		EndIf
	Else
		//Para não quebrar ordem de execução, como há outra thread processando o ambiente, aborta
		Exit
	EndIf
	dbSelectArea(cTmp)
	dbSkip()
End
(cTmp)->(dbCloseArea())
RPCClearEnv()

Return

/*/{Protheus.doc} SmChangeFil
Método para execução de chamadas assíncronas da FIRST API, por ambiente.
O número de requisições executadas por 

@author thiago.santos
@since 21/06/2016
/*/
Function SmChangeFil(cTenantid)

//Para mudar de filial
cEmpAnt := Left(cTenantid, 2)
cFilAnt := cTenantid
cAliasEsp := GetAliasEsp()

Return

/*/{Protheus.doc} AsyncIniEnd
Função para uso no IPC, nas etapas de incialização e finalização do job de execuções assíncronas da FIRST API

@author thiago.santos
@since 21/06/2016
/*/
Function AsyncIniEnd()
Return .T.

/*/{Protheus.doc} FIRSTHTTP
Função para inicialização do serviço de REST do FIRST API

@author thiago.santos
@since 21/06/2016
/*/
Main Function FIRSTHTTP()

_sync(.F.)

Return	HTTP_START()

Static Function MAXREGPROC()
Default _MAXREGPROC := Val(GetPvProfString("DOMAINDB", "ASYNCStep", "30", GetAdv97()))
Return _MAXREGPROC

Static Function EXECDELAY()
Default _EXECDELAY := Val(GetPvProfString("DOMAINDB", "ASYNCDelay", "100", GetAdv97()))

Return _EXECDELAY

Static Function RestExecute(self, cAPI , cAction , cId, cData)
Local lReturn  := .F.
Local aURLParms := {}
Local aFault

If !Empty(cId)
	aAdd(aURLParms, cId)
EndIf

HTTPSetHeader({{"_BODY_", cData}})
//----------------------------------------
// Inicializa o serviço  
//----------------------------------------
__REST := WSClassNew(cAPI)
__REST:aClassMethod := RestLoadMethod(cAPI)
__REST:aClassData := RestLoadData(cAPI)

__REST:aURLParms := aURLParms

If __REST:HasMethod(cAction, aURLParms)
	//----------------------------------------
	// Executa a API Rest  
	//----------------------------------------
	If !(lReturn := __REST:CallMethod())
		aFault := GetRestFault()
		//{__WS_FAULT_CODE, __WS_FAULT_MSG, __WS_FAULT_JSON}
		HTTPSetStatus(aFault[1], aFault[2])
	EndIf
Else
	SetRestFault(404)
EndIf

::SetResponse(HTTPGetBody())

Return lReturn

Static Function GetRealAPI(cEntity)
Local cRestName

RestLoadClass()

cRestName := FWRESTCLSNAME("first/api/v1/" + cEntity)
If cRestName == "REST_FIRST" //APIs do facilitador tratamos a parte
	cRestname := nil
Endif

Return cRestName

/*/{Protheus.doc} SYNCFIRST
Função para inicialização do serviço de REST do FIRST API

@author thiago.santos
@since 21/06/2016
/*/
Main Function SYNCFIRST()

Return _sync(.T.)

Static Function _sync(lIpcGo)
Local aInstances := GetPvProfString("DOMAINDB", "ASYNCInstances", "", GetAdv97())

ConOut("JOB SYNCFIRST")
If !Empty(aInstances) .And. !FWJobActive(JOBNAME)
	ConOut("INICIANDO JOB SYNCFIRST")
	aInstances := StrToKArr(aInstances, ",")
	While  Len(aInstances)<4
		aadd(aInstances,"1")
	EndDo

	start("RESTAsyncP", aInstances, JOBNAME + "_P")
	start("RESTAsync", aInstances, JOBNAME)
	Sleep(100)
	While !IpcGo(JOBNAME)
		ConOut("Tentando inicializar " + JOBNAME)
		Sleep(100)
	EndDo

	ConOut("IPCGO JOB SYNCFIRST")
ElseIf lIpcGo
	IpcGo(JOBNAME + "_P")
	IpcGo(JOBNAME)
EndIf


Return	.T.

Static Function start(cOnConnect, aInstances, cJobName)
Local cManualJob := "ManualJob"

&cManualJob.(cJobName /*JobName*/,;
			GetEnvServer() /*Environment*/,;
			"IPC" /*Type*/,;
			"AsyncIniEnd"	/*OnStart*/,;
			cOnConnect		/*OnConnect*/,;
			"AsyncIniEnd"	/*OnExit*/,;
			"" /*SessionKey*/,;
			60 /*RefreshRate*/,;
			Val(aInstances[1]) /*Instances min*/,;
			Val(aInstances[2]) /*Instances max*/,;
			Val(aInstances[3]) /*Instances minfree*/,;
			Val(aInstances[4]) /*Instances inc*/)
Return


/*/{Protheus.doc} fieldInfo
Função para retornar o tipo de dado de um campo do dicionário
baseando-se no cFieldJson repassado

@author jefferson.dias
@since 07/07/2017
/*/
Static Function fieldInfo(cFieldJson, aField)
Local cType	:= ""
Local aRet    := {cFieldJson}
Local cField

If cFieldJson == "id" .And. aField == nil
	cType := "C"
Else
	If SmIsAssocArray(aField) 
		If .aField[#"operation"] != "none"
			cField := .aValue[#"SQLAlias"]
			If Empty(cField)
				cField := .aValue[#"value"]
			EndIf
		EndIf
	Else
		cField := aField
	EndIf
	
	TRY
		cType := TypeSX3(cField)
	CATCH
		cType := ""
	ENDTRY
EndIf

aAdd(aRet, cType)

Return aRet

/*/{Protheus.doc} SMRECPED
Chamada principal da função de recorrência de pedidos

@author Rafael Machado
@since 11/07/2017
/*/
User Function SMRECPED()

Return _asyncZ32()


/*/{Protheus.doc} _asyncZ32
Chamada principal para controle assíncrono de execuções da FIRST API
 
@author Rafael Machado
@since 11/07/2017
/*/
Static Function _asyncZ32()
Local lContinue := .T.
Local nDelay := EXECDELAY()
Local aEnv
Local cEnv
Local cSQL

While !KillApp() .And. lContinue
	cSQL := "SELECT Z32_ENV FROM Z32 WHERE Z32_STATUS = '1'"
	cSQL += " GROUP BY Z32_ENV"
	SmSQLExec(cSQL, "Z32")
	
	If lContinue := (SmHasResult() .And. !Empty(Z32_ENV))
		SCAN
			cEnv := Alltrim(Z32_ENV)
			If FWAddSemaphore("REC_" + cEnv)
				ConOut("PROCESSANDO " + cEnv)
				aEnv := FWDBEnvInfo(cEnv)
				FWInsertEnv(cEnv, aEnv)
				//A execução com startjob síncrono é para que a chamada possa ser feita no ambiente correto
				StartJob("SmAsync", GetEnvServer(), .T., cEnv)
				FWDelSemaphore("REC_" + cEnv)
			EndIf
			Sleep( nDelay )
		ENDSCAN
	Else
		ConOut("NÃO HÁ NADA A PROCESSAR")
	EndIf
	dbCloseArea()
EndDo

Return .T.

/*/{Protheus.doc} SmAsync
Método que chama a função de cópia do PV de forma assíncrona por ambiente.

@author Rafael Machado
@since 11/07/2017
/*/

Main Function SmAsync(cEnv)
Local oAREST
Local nProc
Local cSQL
Local cTmp
Local aResult
Local cDtHr
Local dDate      := date()
Local cTime      := time()
Local aArea

cDtHr := Str(Year(dDate),4)+AllTrim(StrZero(Month(dDate),2))+AllTrim(StrZero(Day(dDate),2));
		+SUBSTR(cTime, 1, 2)+SUBSTR(cTime, 4, 2)+SUBSTR(cTime, 7, 2)

SetVarNameLen(50)
oAREST := SmMetaREST():New()
nProc  := MAXREGPROC()

ConOut("[ASYNCFIRST][" + GetEnvServer() + "]Setando ambiente ")
//Inicialização do ambiente.
FWSetRootPath(cEnv)

//Nesta etapa a filial é irrelevante pois a mesma será setada posteriormente.
RPCSETENV("01", "01")
dbSelectArea("Z32")
cSQL := "SELECT TOP " + cValToChar(nProc) + " R_E_C_N_O_ FROM Z32"
cSQL += " WHERE Z32.D_E_L_E_T_ = '' and Z32_ENV = " + Any2Dbstr(Padr(FWEnvServer(), TamSX3("Z32_ENV")[1]))
cSQL += " and Z32_STATUS = '1'"
cSQL += " ORDER BY Z32_ENV"
cTmp := SMSQLExec(cSQL, "Z32")

ConOut("[ASYNCFIRST][" + GetEnvServer() + "]Iniciando processamento de lista ")

While !KillApp() .And. !Eof()
	nProc := FieldGet(1)
	dbSelectArea("Z32")
	dbGoto(nProc)
	//Verifica se o registro está apagado ou se já foi processado anteriormente.
	If Deleted() .Or. Z32_STATUS != "1"
		// Não fazer nada
	ElseIf SimpleLock() //Caso não consiga lockar o registro, outra thread já o está processando.
		ConOut("[ASYNCFIRST][" + GetEnvServer() + "]Processando " + cValToChar(Recno()))
			
		aArea := GetArea()
		//Preenche no banco o app usado e o usuário logado no momento que o registro de fila foi incluído.
		FWAppControl(Z32_MSAPPI, Z32_MSUSRI)		
		
		//Chamada da função de cópia do PV.
		aResult:= SM4M010COPY(xFilial(Z32_FILIAL), Z32_CHAVE)
		
		RestArea(aArea )
		
		RecLock("Z32", .F.)
			If aResult[1] == .T.
				Z32_STATUS := "2" //Processado
				Z32_PROCDT := cDtHr
			Else
				Z32_STATUS := "4" //Erro no servidor
				Z32_RESULT := aResult[2] //Erro retornado
				Z32_PROCDT := cDtHr
			EndIf
		MsUnlock()
		
		Sleep(1)
	Else
		//Aborta o processo para não quebrar ordem de execução, já que há outra thread processando o ambiente atual.
		Exit
	EndIf
	dbSelectArea(cTmp)
	dbSkip()
End
(cTmp)->(dbCloseArea())
RPCClearEnv()

Return

/*/{Protheus.doc} SM4M010COPY
Função que realiza a cópia do PV caso existam recorrências registradas na Z32.

@author Rafael Machado
@since 06/07/2017
/*/
Function SM4M010COPY(cFili, cNumPed)
Local oModel     := FWLoadModel("SM4M010")
Local nQtdRec    := 0
Local oCab
Local aRet       := {.F., ""}

//Variáveis usadas nos fontes de framework. Não remover pois são necessárias para as chamadas de MVC
Private aRelImp    := MaFisRelImp("MT100",{"SC5","SC6"})
Private aNfvRetIr  := {}
Private aNFBasRet  := {}
Private bDoRefresh := {|| }
Private bRefresh   := {|| (A010Refresh()),Eval(bDoRefresh)}	//Efetua o Refresh da NF
Private lSMOS      := .T.
Private aHeadSDE   := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
Private aColsSDE   := {}
Private cRotina    := "PDV" // TO DO (Futuramente tratar orçamentos) - IIF(isOrc(aContent, nOper), "Orc", "Pdv")
Private __RSTFRETE
Private __RSTDESP

dbSelectArea("SC5")
dbGoTop()
SC5->(dbSeek(cFili+cNumPed))

nQtdRec := SC5->C5_QTDREC

oModel:SetOperation(MODEL_OPERATION_INSERT)


If oModel:Activate(.T.) .and. nQtdRec > 0
	oCab := oModel:GetModel("SC5MASTER")
	//Atualiza o campo de quantidade de requisições, diminuindo conforme as cópias são efetuadas mensalmente.
	oCab:SetValue("C5_QTDREC", (nQtdRec - 1 ), .T.)
	//Adiciona um mês para que o pedido seja incluído com data de emissão correta.
	oCab:SetValue("C5_EMISSAO", GoMonth(oCab:GetValue("C5_EMISSAO"), 1), .T.)     
	If oModel:VldData()
		oModel:CommitData()
		aRet := {.T., " "} //Cópia efetuada com sucesso.
	Else
		aRet := {.F., SmErrMVCREST(oModel, "Ocorreu um erro ao tentar incluir o pedido:")} //Erro na cópia.
	EndIf
	oModel:Deactivate()
Else
	aRet := {.F., SmErrMVCREST(oModel, "Não foi possível incluir o pedido:")}
EndIf
SC5->(dbcloseArea())

Return aRet 