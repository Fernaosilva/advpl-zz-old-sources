#include 'protheus.ch'

#DEFINE ID_DEFAULT "ID"

#DEFINE TIPO   1
#DEFINE PARAMS 2

#DEFINE TIPO_WORK 1
#DEFINE TIPO_EXIT 2

#DEFINE ACTION_GET      1
#DEFINE ACTION_INSERT   2
#DEFINE ACTION_TH_LIVE  3
#DEFINE ACTION_TH_DEAD  4
#DEFINE ACTION_TH_COUNT 5
#DEFINE ACTION_EXIT     6

#DEFINE MAIN_OK    1
#DEFINE MAIN_EMPTY 2
#DEFINE MAIN_EXIT  3
#DEFINE MAIN_ERROR 4

Static LOG := .F.

Function __JurManagerJob() // Function Dummy
	ApMsgInfo( 'JurManagerJob -> Utilizar Classe ao inves da funcao' )
Return NIL 

CLASS JurManagerJob From JurBase

	Data cID
	Data lActivate
	Data nThreads
	Data nTotalThreads
	Data cFunction
	Data nTimeOut
	Data cEmp
	Data cFil
	Data cCodUser
	Data nTimeKill

	Method New() CONSTRUCTOR
	Method Activate()
	Method Destroy()
	Method Go()
	Method SetTotalThread()
	Method GetTotalThread()
	Method GetCountThreads()
	Method SetNTimeKill()
	Method GetNTimeKill()
	Method StartThread()
	Method SetFunction()
	Method GetFunction()
	Method SetTimeOut()
	Method GetTimeOut()
	Method SetEmp()
	Method GetEmp()
	Method SetFil()
	Method GetFil()
	Method SetLog()
	Method GetMethods()

ENDCLASS

//-----------------------------------------------------------------
Method New(cID, lLog) Class JurManagerJob

//Default cID  := GetUserID(GetThredId())
Default cID  := ID_DEFAULT
Default lLog := .F.

	_Super:New()
	Self:SetClassName("JURMANAGERJOB")
	Self:SetLog(lLog)

	Self:cID       := GetIDUniq(cID)
	Self:lActivate := .F.
	Self:nThreads  := 0
	Self:cFunction := ""
	Self:cCodUser  := GetUserID()
	Self:nTimeKill := 0

	Self:SetTimeOut() // 1000
	Self:SetTotalThread() // 10
	
	Self:SetPtInternal(_Super:ClassName()+": "+Self:cID)

Return Self

Method Activate() Class JurManagerJob

		If !Empty(Self:cFunction)

			StartJob( "MAIN_JURMANAGERJOB", GetEnvServer(), .F., Self:cID, Self:GetLog())
			
			Self:lActivate := .T.

		Else
			Self:SetError("Favor informar a função a ser executada! (Método SetFunction())")			
		EndIf

Return Self:lActivate

Method Destroy() Class JurManagerJob

	If !Call_Main(Self:cID, ACTION_EXIT)
		Self:SetError("Method Destroy - Can't send EXIT to MAIN")
	EndIf

	FreeObj(Self)

Return Nil

//-------------------------------------------------------------------
/*{Protheus.doc} Go()
Método para enviar a pré para thread.

@Return lRet	 	 Validação OK? .T. / .F.
@author Felipe Bonvicini Conti
@since 24/09/13
@version 1.0
*/
//-------------------------------------------------------------------	
Method Go(aParams) Class JurManagerJob
Local lRet    := .F.
Local lOk     := .T.
Local nStatus

Default aParams := {}

	If !Self:HasError()

		If Self:lActivate

			If Call_Main(Self:cID, ACTION_INSERT, aParams, @nStatus)
				lRet := (nStatus == MAIN_OK)
			EndIf
	
			If lRet
	
				lOk := Self:nThreads < Self:nTotalThreads
				If !lOk
					Self:nThreads := Self:GetCountThreads(.T.)
					lOk := Self:nThreads < Self:nTotalThreads
				EndIf
	
				If lOk
					If Self:StartThread()
						Self:nThreads++
					EndIf
					lRet := IpcGo(Self:cID)
				EndIf
	
			Else
				Self:SetError("Não foi possível adicionar registro na MAIN!")
			EndIf
	
		Else
			Self:SetError("Favor ativar a classe! (Método Activate())")
		EndIf

	Else
		Self:ShowError()
	EndIf

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} SetTotalThread()
Método para setar o total de threads de emissão de pré

@author Felipe Bonvicini Conti
@since 24/09/13
@version 1.0
*/
//-------------------------------------------------------------------
Method SetTotalThread(nTotalThreads) Class JurManagerJob
Default nTotalThreads := 10

	If !Self:HasError() .And. ValType(nTotalThreads) == "N"
		Self:nTotalThreads := nTotalThreads
	EndIf

Return Self:nTotalThreads == nTotalThreads

//-------------------------------------------------------------------
/*{Protheus.doc} GetTotalThread()
Método para setar o total de threads de emissão de pré

@author Felipe Bonvicini Conti
@since 24/09/13
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetTotalThread() Class JurManagerJob
Return Self:nTotalThreads

Method GetCountThreads(lMain) Class JurManagerJob
Local nCount := Self:nThreads
Local nStatus

Default lMain := .F.

	If lMain
		If Call_Main(Self:cID, ACTION_TH_COUNT, Nil, @nStatus, @nCount)
			If !(nStatus == MAIN_OK)
				nCount := 0
			EndIf
		EndIf
	EndIf

Return nCount

//-------------------------------------------------------------------
/*{Protheus.doc} GetNTimeKill()
Método para setar a quantidade de interações ate terminar a Thread.

@author Felipe Bonvicini Conti
@since 24/09/13
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetNTimeKill(nTimeKill) Class JurManagerJob
Default nTimeKill := 0

	If !Self:HasError() .And. ValType(nTimeKill) == "N"
		Self:nTimeKill := nTimeKill
	EndIf

Return Self:nTimeKill == nTimeKill

//-------------------------------------------------------------------
/*{Protheus.doc} GetNTimeKill()
Método para retornar a quantidade de interações ate terminar a Thread.

@author Felipe Bonvicini Conti
@since 17/09/13
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetNTimeKill() Class JurManagerJob
Return Self:nTimeKill

//-------------------------------------------------------------------
/*{Protheus.doc} StartThread()
Método para Iniciar a thread

@author Felipe Bonvicini Conti
@since 24/09/13
@version 1.0
*/
//-------------------------------------------------------------------
Method StartThread() Class JurManagerJob
Local lRet := .F.

	If !Self:HasError() .And. Self:lActivate .and. IpcCount(Self:cID) == 0
		StartJob( "IPC_JURMANAGERJOB", GetEnvServer(), .F., Self:GetFunction(), ;
		           Self:cID, ;
		           Self:GetEmp(), ;
		           Self:GetFil(), ;
		           Self:cCodUser, ;
		           Self:GetLog(), ;
		           Self:GetTimeOut(), ;
		           Self:GetNTimeKill() )
		lRet := .T.
	EndIf

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} SetFunction()
Método para setar o nome da function

@author Felipe Bonvicini Conti
@since 24/09/13
@version 1.0
*/
//-------------------------------------------------------------------
Method SetFunction(cFunction) Class JurManagerJob
Default cFunction := ""
	If !Self:HasError() .And. ValType(cFunction) == "C"
		Self:cFunction := cFunction
	EndIf
Return Self:cFunction == cFunction

//-------------------------------------------------------------------
/*{Protheus.doc} GetFunction()
Método para retornar o nome da function

@author Felipe Bonvicini Conti
@since 24/09/13
@version 1.0
*/
//-------------------------------------------------------------------
Method GetFunction() Class JurManagerJob
Return Self:cFunction

//-------------------------------------------------------------------
/*{Protheus.doc} SetTimeOut()
Método para setar o Time Out da function

@author Felipe Bonvicini Conti
@since 24/09/13
@version 1.0
*/
//-------------------------------------------------------------------
Method SetTimeOut(nTimeOut) Class JurManagerJob
Default nTimeOut := 1000
	If !Self:HasError() .And. ValType(nTimeOut) == "N"
		Self:nTimeOut := nTimeOut
	EndIf
Return Self:nTimeOut == nTimeOut

//-------------------------------------------------------------------
/*{Protheus.doc} GetTimeOut()
Método para retornar o Time Out da function

@author Felipe Bonvicini Conti
@since 24/09/13
@version 1.0
*/
//-------------------------------------------------------------------
Method GetTimeOut() Class JurManagerJob
Return Self:nTimeOut

//-------------------------------------------------------------------
/*{Protheus.doc} SetEmp()
Método Setar a empresa

@author Felipe Bonvicini Conti
@since 13/09/13
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetEmp(cEmp) Class JurManagerJob
Default cEmp := ""
	If !Self:HasError() .And. ValType(cEmp) == "C"
		Self:cEmp := cEmp
	EndIf
Return Self:cEmp == cEmp

//-------------------------------------------------------------------
/*{Protheus.doc} SetFil()
Método Setar a filial

@author Felipe Bonvicini Conti
@since 24/09/13
@version 1.0
*/
//-------------------------------------------------------------------
Method SetFil(cFil) Class JurManagerJob
Default cFil := ""
	If !Self:HasError() .And. ValType(cFil) == "C"
		Self:cFil := cFil
	EndIf
Return Self:cFil == cFil

//-------------------------------------------------------------------
/*{Protheus.doc} GetEmp()
Método buscar a empresa

@author Felipe Bonvicini Conti
@since 24/09/13
@version 1.0
*/
//------------------------------------------------------------------- 
Method GetEmp() Class JurManagerJob
local cRet := Self:cEmp
	If !Self:HasError() .And. Empty(Self:cEmp) .And. Type('cEmpAnt') != 'U'
		cRet := cEmpAnt
	EndIf
Return cRet

//-------------------------------------------------------------------
/*{Protheus.doc} GetFil()
Método buscar a Filial

@author Felipe Bonvicini Conti
@since 24/09/13
@version 1.0
*/
//-------------------------------------------------------------------
Method GetFil() Class JurManagerJob
local cRet := Self:cFil
	If !Self:HasError() .And. Empty(Self:cFil) .And. Type('cFilAnt') != 'U'
		cRet := cFilAnt
	EndIf
Return cRet

Method SetLog(lLog) Class JurManagerJob

	_Super:SetLog(lLog)
	LOG := _Super:GetLog()

Return LOG

Method GetMethods(lConout, oClass) Class JurManagerJob
Local aMethods := {}
Local aAux      := {}

Default lConout := .F.
Default oClass  := Self

	If oClass == Self
		aAux := _Super:GetMethods(lConout, JurBase():New())
		aEval(aAux, {|X|aAdd(aMethods, x)})
	EndIf
	aAux := _Super:GetMethods(lConout, oClass)
	aEval(aAux, {|X|aAdd(aMethods, x)})

Return aMethods

// -------------------------- **** FUNCTIONS **** -------------------------- //

Function IPC_JURMANAGERJOB(cFunction, cID, cEmpAux, cFilAux, cCodUser, lLog, nTimeOut, nTimeKill)
Local lRet         := .T.
Local lExit        := .F.
Local cText        := cID+" - "+cFunction + " - " + JurUsrName(cCodUser) + "	"
Local cJSON_Param := ""
Local aParams      := {}
Local cParams      := ""
Local cThreadID    := GetThredId()
Local nTimes        := 0
Local nID           := 0
Local nStatus
Local nQtd, nI

Default lLog       := .F.
Default nTimeOut  := 5000
Default nTimeKill := 0

	PtInternal(1, cText + ' Logging thread '+ cThreadID)
	IIF(lLog, ConOut(I18N("IPC_JURMANAGERJOB(#1): Start (ID: #2)", {cThreadID, cID})), )
	If (lRet := Call_Main(cID, ACTION_TH_LIVE, cThreadID, @nStatus))
		lRet := (nStatus == MAIN_OK)
	EndIf

	If !lRet
		ConOut(I18N("IPC_JURMANAGERJOB(#1): Error on CALL LIVE! (ID: #2 Status: #3)", {cThreadID, cID, nStatus}))
	EndIf

	If lRet

		PtInternal(1, cText + ' Open environment' )
		If ( !Empty(cEmpAux) .And. !Empty(cFilAux) )
			IIF(lLog, ConOut(I18N("IPC_JURMANAGERJOB(#1): Opening environment (ID: #2)", {cThreadID, cID})), )
			RPCSetType(3)
			RPCSetEnv(cEmpAux,cFilAux, , , , cFunction)
			IIF(lLog, ConOut(I18N("IPC_JURMANAGERJOB(#1): Environment opened (ID: #2)", {cThreadID, cID})), )
		EndIf
	
		__cUserID := cCodUser

		PtInternal(1, cText + ' Starting' )
		While !KillApp() .And. !lExit
	
			lRet        := .F.
			nStatus     := Nil
			cJSON_Param := ""
			nID         := 0
			nTimes++
	
			PtInternal(1, cText + ' Find next '+AllTrim(Str(nTimes)) )
	
			If lRet := Call_Main(cID, ACTION_GET, Nil, @nStatus, @cJSON_Param)
				Do Case
				Case nStatus == MAIN_OK
					lRet := .T.
				Case nStatus == MAIN_EXIT
					lRet := .T.
					lExit := .T.
				End Case
			Else
				If nStatus == MAIN_ERROR
					lExit := .T.
				EndIf
			EndIf
	
			If lRet .And. !lExit
				If FWJsonDeserialize(cJSON_Param, @aParams)

					cParams := ""
					nQtd := Len(aParams)
					For nI := 1 to nQtd
						&("x"+cValToChar(nI)) := aParams[nI]
						cParams += "x"+cValToChar(nI)
						If nI < nQtd
							cParams += ", "
						EndIf
					Next
		
					PtInternal(1, cText + ' Working ' )

					&(cFunction+"( "+cParams+" )")

					For nI := 1 to nQtd
						&("x"+cValToChar(nI)) := Nil
					Next

					PtInternal(1, cText + ' Idle '+AllTrim(Str(nTimes)) )

				EndIf			
			EndIf

			If nTimeKill > 0 .And. nTimes > nTimeKill 
				lExit := .T.
			EndIf

			If lExit
				Exit
			Else
				PtInternal(1, cText + ' IpcWait '+AllTrim(Str(nTimes)) )
				IpcWaitEx(cID, nTimeOut) // Isto apenas serve para a thread ficar aguardando uma chamada do IPCGo e então ir buscar na MAIN
			EndIf
	
		End

	EndIf

	PtInternal(1, cText + ' Dropping thread '+ cThreadID)
	IIF(lLog, ConOut(I18N("IPC_JURMANAGERJOB(#1): Out (ID: #2)", {cThreadID, cID})), )

	If (lRet := Call_Main(cID, ACTION_TH_DEAD, cThreadID, @nStatus))
		lRet := (nStatus == MAIN_OK)
	EndIf

	If !lRet
		IIF(lLog, ConOut(I18N("IPC_JURMANAGERJOB(#1): Error on CALL DEAD! (ID: #2 Status: #3)", {cThreadID, cID, nStatus})), )
	EndIf

Return Nil

Static Function Call_Main(cID, nAction, xParam, nStatus, cJSON_Param)
Local lRet      := .F.
Local cThreadID := GetThredId()
Local nI        := 0

Default nAction := ACTION_GET
Default nStatus := MAIN_ERROR 

	While !lRet .And. nI < 100
		If lRet := IpcGo(cID+"_MAIN", nAction, cThreadID, xParam) // Comunicação com a thread MAIN
			If lRet := IpcWaitEx(cThreadID, 10000, @nStatus, @cJSON_Param)
				Exit
			EndIf
		else
			nI++
			IIF(LOG, ConOut(I18N("Call_Main(#1): Wait IPCGo! (ID: #2 Action: #3 Try: #4)", {cThreadID, cID, nAction, nI})), )
			Sleep(5)
		EndIf
	End

Return lRet

// ---
// GetThredId()
// ---
Static Function GetThredId()
Return AllTrim(Str(ThreadID()))

// ---
// GetUserID(cDefault)
// ---
Static Function GetUserID(cDefault)
Default cDefault := ""
Return IF((Type('__cUserID') == 'U' .Or. Empty(__cUserID)), cDefault, __cUserID)

// ---
// GetIDUniq(cID)
// ---
Static Function GetIDUniq(cID)
Return AllTrim(UPPER(cID+"_"+StrZero(Randomize( Randomize(1,45000),Randomize(45001,99998) ), 5)))

// ---
// MAIN_JURMANAGERJOB(cID)
// ---
Function MAIN_JURMANAGERJOB(cID, lLog)
Local lRet          := .T.
Local lExit         := .F.
Local lWait_To_Exit := .F.
Local nAction       := 0
Local cSemaphore    := ""
Local xParam        := ""
Local cThreadID     := GetThredId()
Local nWork         := 0
Local nTimes        := 0
Local lOk           := .F.
Local aThreads      := {}
Local nPos
Local xRet
Local aDelete
Local nI
Local aWorks := {}
Local aInfo

Default cID  := ""
Default lLog := .F.

	IIF(lLog, ConOut(I18N("MAIN_JURMANAGERJOB(#1): Starting (ID: #2)", {cThreadID, cID})), )
	PtInternal(1, "	Starting")

	While !KillApp() .And. !lExit

		PtInternal(1, I18N("#1 - Waiting with #2 threads", {cID, Len(aThreads)}))
		If IpcWaitEx(cID+"_MAIN", 10000, @nAction, @cSemaphore, @xParam)

			xRet    := Nil
			nWork   := 0
			nStatus := MAIN_ERROR

			PtInternal(1, I18N("		Working: Action #1 - Thread ID #2", {nAction, cSemaphore}))

			Do Case
				Case nAction == ACTION_GET
					nWork := GetNext(aWorks)
					If nWork == 0
						nStatus := MAIN_EMPTY
					Else
						If aWorks[nWork][TIPO] == TIPO_WORK

							nStatus := MAIN_OK
							xRet := aWorks[nWork][PARAMS]

							aDel(aWorks, nWork)
							aSize(aWorks, Len(aWorks)-1)

						Else
							nStatus := MAIN_EXIT
						EndIf
					EndIf
		
				Case nAction == ACTION_INSERT
					aAdd(aWorks, {TIPO_WORK, FWJsonSerialize(xParam)})
					nStatus := MAIN_OK
					xRet    := Nil
	
				Case nAction == ACTION_TH_LIVE
					aADD(aThreads, xParam)
					nStatus := MAIN_OK
					xRet    := Nil

				Case nAction == ACTION_TH_DEAD
					nPos := aScan(aThreads, xParam)
					If nPos > 0
						aDel(aThreads, nPos)
						aSize(aThreads, Len(aThreads)-1)
						nStatus := MAIN_OK
					EndIf
					xRet := Nil
	
				Case nAction == ACTION_TH_COUNT
					nStatus := MAIN_OK
					xRet := Len(aThreads)
	
				Case nAction == ACTION_EXIT
					lWait_To_Exit := .T.

					aAdd(aWorks, {TIPO_EXIT, Nil, Nil})

					nStatus := MAIN_OK
					xRet    := Nil

			EndCase

			nTimes := 0
			lOk := .F.
			PtInternal(1, I18N("		Response: Action #1 / Thread ID #2", {nAction, cSemaphore}))
			while !lOk .And. nTimes < 100
				If !(lOk := IpcGo(cSemaphore, nStatus, xRet))
					PtInternal(1, I18N("		Response: Error on IPCGo / Action #1 / Thread ID #2 / nTimes #3", {nAction, cSemaphore, nTimes}))
					IIF(lLog, ConOut(I18N("MAIN_JURMANAGERJOB(#1): Error on response to semaphore(#2) (Action: #3 ID: #4)", {cThreadID, cSemaphore, nAction, cID})), )
					sleep(50)
				EndIF
				nTimes++
			End

			If !lOk
				ConOut(I18N("MAIN_JURMANAGERJOB(#1): Error on IpcGo to semaphore(#2) (ID: #3)", {cThreadID, cSemaphore, cID}))
			EndIf

		EndIf

		If lWait_To_Exit
			PtInternal(1, "		Wait to exit")
			IIF(lLog, ConOut(I18N("MAIN_JURMANAGERJOB(#1): Wait to exit (ID: #2)", {cThreadID, cID})), )
			// Verifico se existe algum registro ainda e se existe alguma thread no ar antes de matar a MAIN
			If Len(aThreads) == 0 //.Or. IpcCount(cID) == 0
			 	If (nWork := GetNext(aWorks)) > 0 .And. (aWorks[nWork][TIPO] == TIPO_EXIT)
			 		lExit := .T.
			 		PtInternal(1, "		Out")
			 		IIF(lLog, ConOut(I18N("MAIN_JURMANAGERJOB(#1): Out (ID: #2)", {cThreadID, cID})), )
				End
			Else
				aDelete := {}
				aInfo   := GetUserInfoArray()
				For nI := 1 to Len(aThreads)
					If !JurThreadIsLive(Val(aThreads[nI]), aInfo)
						aAdd(aDelete, nI)
					EndIf
				Next
				For nI := 1 to Len(aDelete)
					aDel(aThreads, aDelete[nI])
				Next
				If !Empty(aDelete)
					aSize(aThreads, Len(aThreads)-Len(aDelete))
				EndIf
			EndIf 
		EndIf

	End

	IIF(lLog, ConOut(I18N("MAIN_JURMANAGERJOB(#1): Exiting (ID: #2)", {cThreadID, cID})), )

Return lRet

Static Function GetNext(aWorks)
Local nRet  := 0
Local nEXIT := 0
Local nQtd  := LEN(aWorks)
Local nI

	For nI := 1 To nQtd

		If aWorks[nI][TIPO] == TIPO_EXIT
			nEXIT := nI
		Else
			nRet := nI
			Exit
		EndIf

	Next

	If nEXIT > 0 .And. nRet == 0
		nRet := nEXIT
	EndIF

Return nRet