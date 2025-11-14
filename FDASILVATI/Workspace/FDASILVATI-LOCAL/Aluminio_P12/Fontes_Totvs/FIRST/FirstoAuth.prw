#Include 'Protheus.ch'

Main Function FirstoAuth(cExecute, cToken, cEmpFil, cCloseUrl, nOpc, cSeeks)
Local aModulos  := RetModName()
Local oLicense  := SmGetLicense()
Local nCodMod   := 0
Local aFldsSeek := {}
Local aMsg      := {}
Local cVersaoDic := SubStr( BraGetDicVer(), 3, 8 )  // Obtem apenas o codigo referente a data
Local oSeek
Local uValue, nI
Local aSeek
Local aCompany
Local lFound := .F.
Local lExp5  := .F.
Local nSSignOn
Local oUserAccount
Local cCredential
Local cUser
Local __oMainApp
Local aMen
Local aFiliais
Local param1
Local param2
Local param3
Local param4
Local param5
Local param6
Local param7
Public cEmpAnt
Public cFilAnt
Default cEmpFil := ""

	Connect()
	If !Empty(nOpc)
		nOpc := Val(nOpc)
	EndIf
	//Para testar chamadas de menu centralizado se tiver problema na widget do fluig
	//descomentar somente para testes!!
	//If nModulo == 0
	//	(nModulo := 5, cExecute := "SM1M010")
	//EndIf
	If Upper(Left(cEmpFil, 17))  == "INTEGRATION:FLY01"
		PtSetTheme("FLY01")
	EndIf
	
	/*If !SmExistVer( cVersaoDic )
		MsgInfo("O Sistema está passando por atualizações no momento. Tente novamente mais tarde")
		FWEndSmHtml(cCloseUrl, "Você será redirecionado em instantes", .T., .F., 10)
	//---------------------------------
	//---------------------------------
	// Realiza a abertura do sistema
	//---------------------------------
	Else*/
	If Empty(cExecute)
		//TODO - Autenticar login por aqui
		Return First()
	//---------------------------------
	// Realiza a entrada na rotina principal
	//---------------------------------
	ElseIf FindFunction(cExecute)
		If !Empty(nOpc)
			SetMbrExecute(nOpc)
		EndIf

		If Left(Upper(cEmpFil), 12)  == "INTEGRATION:"
			Private cAliasEsp := ""
			cEmpFil := oLicense:GetIntFil(SubStr(cEmpFil, 13))
			cEmpAnt := Left(cEmpFil, 2)
			If Len(cEmpFil) > 2
				cFilAnt := cEmpFil
			EndIf
		ElseIf !Empty(cEmpFil)
			OpenSM0()
			If SM0->(dbSeek(cEmpFil))
				cEmpAnt := Left(cEmpFil, 2)
				If Len(cEmpFil) > 2
					cFilAnt := cEmpFil
				EndIf
			EndIf
		EndIf

		If !Empty(cSeeks)
			If at(":", cSeeks) > 0 //Vai usar chave gerenciada pelo erp
				aFldsSeek := SmIdxKey(cSeeks)
				lExp5 := !Empty(aFldsSeek)
				SetMBrFldsSeek(aFldsSeek)
			Else
				cSeeks := Decode64(cSeeks)
				oSeek  := FwJsonObject():New()
				If oSeek:Activate(cSeeks)

					aFldsSeek := {}

					For nI := 1 to Len(oSeek:aProperties)
						If Subs(oSeek:aProperties[nI], 1, 3) == "PK_"
							aSeek := StrTokArr(oSeek:aProperties[nI],"_")
							If Len(aSeek) == 3
								aAdd(aFldsSeek, {aSeek[2], Val(aSeek[3]), FWURIDecode(oSeek:aValues[nI])}) // {Alias, Order, Seek}
							EndIf
							aSize(aSeek, 0)
						EndIf
					Next

					lExp5 := !Empty(aFldsSeek)
					SetMBrFldsSeek(aFldsSeek)
				EndIf
				oSeek:DeActivate()
				FreeObj(oSeek)
			EndIf
		EndIf

		aAdd(aMsg, {"BPM Set Execute", cExecute} )
		aAdd(aMsg, {"BPM Set Execute Option", AllTrim(cValToChar(nOpc))} )
		If !Empty(cFilAnt)
			aAdd(aMsg, {"BPM Set Execute Company", AllTrim(cFilAnt)} )
		EndIf
		aAdd(aMsg, {"BPM Set Execute Seeks", AllTrim(cSeeks)} )

	Else
		FWFrameTrace({{"BPM Set Execute", cExecute+" NOT FOUND"}},2)
		MsgInfo(cExecute+" não encontrada")
	EndIf

	If !Empty(cEmpAnt)
		CriaPublica()
		FWFrameTrace(aMsg, 1)
		aMsg := aSize(aMsg, 0)
		If !(FindFunction("FWSmTrtMnu") .And. FWSmTrtMnu(cExecute))
			aMen := FWSmMnuInf(cExecute, LoadMenu(.F.))
			__oMainApp := SApplication():New(,,, .T.)
			__oMainApp:bValid := {|| Final(,,.T.)}
			__oMainApp:bKillApp := {|| Final()}
			__oMainApp:bInit  := {|| Processa({|| MainInit()}, "") }
			SetMainApp(__oMainApp)
	
			oUserAccount := __oMainApp:oUSerAccount
			oUserAccount:Activate()
			FWMsgRun(, {|| nSSignOn := oUserAccount:TokenAuthentication(cToken)}, "Verificando autenticação...")
			If nSSignOn == 1
				cCredential := oUserAccount:cCredential
				cUser := oUserAccount:cUserLogin

				If Empty(aMen)
					param7 := MbrFunName(cExecute)
					If !Empty(param7)
						aMen := FWSmMnuInf(param7, LoadMenu(.F.))
						param7 := AppParam(MbrFunName(cExecute))
					EndIf
				Else
					param7 := ""
				EndIf
				Param1 := AppParam(cExecute)
				param2 := AppParam(IIF(Empty(aMen), "", aMen[1]))
				param3 := AppParam(Dtos(date()))
				param4 := AppParam(cUser)
				param5 := AppParam("")
				param6 := ""
				aFiliais := oUserAccount:GetEmpresas(cEmpAnt)
				StaticCall(SLIB010, PrepUser, __oMainApp)
				__oMainApp:coAuthClient := oUserAccount:GetoAuthClient()
				__oMainApp:cCloseUrl := cCloseUrl
				oUserAccount:Deactivate()
				__MDI := .F.
				__oMainApp:Activate("", "", 1, param1, param2, param3, param4, param5, param6, param7, cCredential, aFiliais)
				//É necessário executar um sleep de um segundo para que o javascript enviado tenha
				//tempo de ser executado, do contrário, ao fechar a janela, o smartclient html recarrega
				//o Sistema ao invés
				Sleep(3000)
			Else
				MsgInfo("Não autenticado!")
				//FWEndSmHtml(cCloseUrl, "Você será redirecionado em instantes", .T., .T.)
			EndIf
		Else
			oUserAccount:Deactivate()
			MsgInfo("Rotina não pertence ao menu")
			//FWEndSmHtml(cCloseUrl, "Você será redirecionado em instantes", .T., .T.)
		EndIf
	Else
		MsgInfo("Empresa inválida!")
		//FWEndSmHtml(cCloseUrl, "Você será redirecionado em instantes", .T., .T.)
	EndIf

Return
