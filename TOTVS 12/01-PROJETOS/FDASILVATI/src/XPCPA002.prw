#include 'protheus.ch'
#include 'parmtype.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} XPCPA002
Programa para realizar a amarração do número de série com o número de série do SAT via importação de um CSV.
@author  Douglas Telles
@since   10/10/2019
@version P12 V1.17
/*/
//-------------------------------------------------------------------
User Function XPCPA002()
	Local oWizard	:= Nil
	Local oPag01	:= Nil
	Local oPag02	:= Nil
	Local oPag03	:= Nil
	Local oPag04	:= Nil
	Local lBlqAltPag	:= .F.

	Private oGetDados	:= Nil
	Private oGetArq		:= Nil
	Private oProcess	:= Nil
	Private lProcOk		:= .F.
	Private lConsOk		:= .F.
	Private lErroAuto	:= .F.
	Private aDados		:= {}

	Static oOk		:= LoadBitmap(GetResources(), "CHECKOK.BMP")
	Static oErro	:= LoadBitmap(GetResources(), "FWSKIN_ERROR_ICO_CHK.PNG")

	oWizard:= FWWizardControl():New()
	oWizard:ActiveUISteps()

	/*/
	+------------------+
	| Pagina 1 - Sobre |
	+------------------+
	/*/
	oPag01 := oWizard:AddStep("1", {|oPanel| CriaPag("PAG01", oPanel)})
	oPag01:SetStepDescription("Sobre")
	oPag01:SetNextAction({|| NextPag("PAG01")})
	oPag01:SetCancelAction({|| .T.})
	oPag01:SetPrevWhen({|| !(lBlqAltPag)})
	oPag01:SetNextWhen({|| !(lBlqAltPag)})
	oPag01:SetCancelWhen({|| !(lBlqAltPag)})

	/*/
	+-----------------------+
	| Pagina 2 - Parâmetros |
	+-----------------------+
	/*/
	oPag02 := oWizard:AddStep("2", {|oPanel| CriaPag("PAG02", oPanel)})
	oPag02:SetStepDescription("Parâmetros")
	oPag02:SetNextAction({|| NextPag("PAG02")})
	oPag02:SetCancelAction({|| CancPag("PAG02")})
	oPag02:SetPrevWhen({|| !(lBlqAltPag)})
	oPag02:SetNextWhen({|| !(lBlqAltPag)})
	oPag02:SetCancelWhen({|| !(lBlqAltPag)})

	/*/
	+-------------------------+
	| Pagina 3 - Consistência |
	+-------------------------+
	/*/
	oPag03 := oWizard:AddStep("3", {|oPanel| CriaPag("PAG03", oPanel)})
	oPag03:SetStepDescription("Consistência")
	oPag03:SetNextAction({|| NextPag("PAG03")})
	oPag03:SetCancelAction({|| CancPag("PAG03")})
	oPag03:SetPrevWhen({|| !(lBlqAltPag) .And. !(lConsOk)})
	oPag03:SetNextWhen({|| !(lBlqAltPag) .And. lConsOk})
	oPag03:SetCancelWhen({|| !(lBlqAltPag)})

	/*/
	+--------------------------+
	| Pagina 4 - Processamento |
	+--------------------------+
	/*/
	oPag04 := oWizard:AddStep("4", {|oPanel| CriaPag("PAG04", oPanel)})
	oPag04:SetStepDescription("Processamento")
	oPag04:SetNextAction({|| NextPag("PAG04")})
	oPag04:SetCancelAction({|| CancPag("PAG04")})
	oPag04:SetPrevAction({|| (lProcOk := .F., lErroAuto := .F.), .T.})
	oPag04:SetPrevWhen({|| !(lBlqAltPag) .And. !(lProcOk)})
	oPag04:SetNextWhen({|| !(lBlqAltPag) .And. lProcOk})
	oPag04:SetCancelWhen({|| !(lBlqAltPag) .And. !(lProcOk)})

	oWizard:Activate()
	oWizard:Destroy()
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CriaPag
Rotina auxiliar para criação das páginas do Wizard.
@author  Douglas Telles
@since   11/10/2019
@version P12 V1.17
/*/
//-------------------------------------------------------------------
Static Function CriaPag(cID, oPanel)
	Local lPixel	:= .T.
	Local oPnlAux	:= Nil
	Local cGetArq	:= Space(250)
	Local cProcess	:= ""
	Local oGetDProc	:= Nil

	Default cID		:= ""
	Default oPanel	:= Nil

	If oPanel != Nil
		Do Case
			/*/
			+-------+
			| Sobre |
			+-------+
			/*/
			Case cID == "PAG01"
				TSay():New(10, 10, {|| AboutText()}, oPanel,,,,,, lPixel,,, 150, 150)

			/*/
			+------------+
			| Parâmetros |
			+------------+
			/*/
			Case cID == "PAG02"
				oGetArq := TGet():New(10, 10, {|U| cGetArq := IIF(PCount() > 0, U, cGetArq) }, oPanel, 200, 15,,,,,,,, lPixel,,,,,,,,, "DIR",,,,, .T., .F.,, "Selecione o Arquivo: ", 1,,,,,)

			/*/
			+--------------+
			| Consistência |
			+--------------+
			/*/
			Case cID == "PAG03"
				oProcess := TMeter():New(10, 10, {|| cProcess := IIF(PCount() > 0, U, cProcess)}, (Len(aDados) * 0.9), oPanel, 1, 10,, lPixel,,, .F.)

				oPnlAux := TPanel():New(1, 1, "", oPanel,, .T.,,,, 30, 30, .T., .T.)
				TButton():New(10, 10, "Consistir Dados", oPnlAux, {|| FWMsgRun(, {|| ConsistDad()}, 'Custom Brasil', 'Realizando a consistência dos dados...')}, 45, 15,,,, lPixel,,,, {|| !(lConsOk)})
				TButton():New(10, 70, "Ver Erros", oPnlAux, {|| MostraErro(), lErroAuto := .F.}, 40, 15,,,, lPixel,,,, {|| lErroAuto})

				oGetDados := MsNewGetDados():New(1, 1, 1, 1, 0,,,,,,,,,, oPanel, GetDadCons(1), GetDadCons(2))

				oProcess:Align			:= CONTROL_ALIGN_TOP
				oPnlAux:Align			:= CONTROL_ALIGN_TOP
				oGetDados:oBrowse:Align	:= CONTROL_ALIGN_ALLCLIENT

			/*/
			+---------------+
			| Processamento |
			+---------------+
			/*/
			Case cID == "PAG04"
				oPnlAux := TPanel():New(1, 1, "", oPanel,, .T.,,,, 30, 30, .T., .T.)

				oProcess := TMeter():New(10, 10, {|| cProcess := IIF(PCount() > 0, U, cProcess)}, (Len(aDados) * 0.9), oPanel, 1, 10,, lPixel,,, .F.)

				TButton():New(10, 010, "Gravar", oPnlAux, {|| FWMsgRun(, {|| GrvNSE(@oGetDProc)}, 'Custom Brasil', 'Gravando os dados...')}, 45, 15,,,, lPixel,,,, {|| !(lProcOk)})
				TButton():New(10, 070, "Ver Erros", oPnlAux, {|| MostraErro(), lErroAuto := .F.}, 40, 15,,,, lPixel,,,, {|| lErroAuto})
				TButton():New(10, 125, "Exportar Log", oPnlAux, {|| FWMsgRun(, {|| ExpLog(@oGetDProc)}, 'Custom Brasil', 'Exportando Log da exclusão...')}, 45, 15,,,, lPixel,,,, {|| .T.})

				oGetDProc := MsNewGetDados():New(1, 1, 1, 1, 0,,,,,,,,,, oPanel, GetDadProc(1), GetDadProc(2))

				oProcess:Align			:= CONTROL_ALIGN_TOP
				oPnlAux:Align			:= CONTROL_ALIGN_TOP
				oGetDProc:oBrowse:Align	:= CONTROL_ALIGN_ALLCLIENT
		EndCase
	EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} AboutText
Rotina auxiliar para preparação do texto de apresentação da rotina.
@author  Douglas Telles
@since   11/10/2019
@version P12 V1.17
/*/
//-------------------------------------------------------------------
Static Function AboutText()
	Local cRet	:= ""

	cRet += "Essa rotina tem o objetivo de ler uma planilha CSV e importar para a previsão de vendas usada para Forecast(MRP)." + CRLF + CRLF

	cRet += "Layout: (Montar o layout com cabeçalho)" + CRLF
	cRet += "Coluna A - Mês (Documento)" + CRLF
	cRet += "Coluna B - Codigo do produto" + CRLF
	cRet += "Coluna C - Estoque" + CRLF 	 
	cRet += "Coluna D - Forecast - Quantidade" + CRLF
	cRet += "Coluna E - Prod." + CRLF	 
	cRet += "Coluna F - Pedidos clientes"+ CRLF
	cRet += "Coluna G - Gap disponibidade/Forecast" + CRLF + CRLF


	cRet += "IMPORTANTE: O arquivo deve ser do tipo CSV separado por ponto e vírgula." + CRLF
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetDadCons
Função auxiliar para retornar o aHeader e aCols da grid de consistência.
@author  Douglas Telles
@since   11/10/2019
@version P12 V1.17
/*/
//-------------------------------------------------------------------
Static Function GetDadCons(nOpc)
	Local aRet	:= {}
	Local nX	:= 0

	Default nOpc := 0

	If nOpc == 1 // aHeader
		Aadd(aRet, {" "				, "PROCOK"		, "@BMP"						, 1						, 0, "", "", "" , "", 'R'})
		AAdd(aRet, {"DOCUMENTO"		, "DOC"			, PesqPict("SC4","C4_DOC")		, TamSX3("C4_DOC")[1]	, 0, "", "", "N", "", "R"})
		AAdd(aRet, {"CÓDIGO"    	, "CODIGO"		, PesqPict("SC4", "C4_PRODUTO")	, TamSX3("C4_PRODUTO")[1], 0, "", "", "N", "", "R"})
		AAdd(aRet, {"QUANTIDADE"	, "FORECAST"	, PesqPict("SC4", "C4_QUANT")	, TamSX3("C4_QUANT")[1], 0, "", "", "N", "", "R"})
		Aadd(aRet, {"DT PREVISAO"	, "PREVISAO"	, PesqPict("SC4", "C4_DATA")	, TamSX3("C4_DATA")[1], 0, "", "", "N" , "", 'R'})
	ElseIf nOpc == 2 // aCols
		For nX := 1 To Len(aDados)
			Aadd(aRet, {aDados[nX, 1], aDados[nX, 2], aDados[nX, 3],aDados[nX, 4],aDados[nX, 5] Nil, .F.})
		Next nX
	EndIf
Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetDadProc
Função auxiliar para retornar o aHeader e aCols da grid de processamento
@author  Douglas Telles
@since   01/08/2018
@version P12 V1.17
/*/
//-------------------------------------------------------------------
Static Function GetDadProc(nOpc)
	Local aRet	:= {}
	Local nX	:= 0

	Default nOpc := 0

	If nOpc == 1 // aHeader
		Aadd(aRet, {" "				, "PROCOK"		, "@BMP"						, 1						, 0, "", "", "" , "", 'R'})
		AAdd(aRet, {"DOCUMENTO"		, "DOC"			, PesqPict("SC4","C4_DOC")		, TamSX3("C4_DOC")[1]	, 0, "", "", "C", "", "R"})
		AAdd(aRet, {"CÓDIGO"    	, "CODIGO"		, PesqPict("SC4", "C4_PRODUTO")	, TamSX3("C4_PRODUTO")[1], 0, "", "", "C", "", "R"})
		AAdd(aRet, {"QUANTIDADE"	, "FORECAST"	, PesqPict("SC4", "C4_QUANT")	, TamSX3("C4_QUANT")[1], 0, "", "", "N", "", "R"})
		Aadd(aRet, {"DT PREVISAO"	, "PREVISAO"	, PesqPict("SC4", "C4_DATA")	, TamSX3("C4_DATA")[1], 0, "", "", "D" , "", 'R'})




	ElseIf nOpc == 2 // aCols
		For nX := 1 To Len(aDados)
			Aadd(aRet, {IIF(Empty(aDados[nX, 5]), Nil, IIF(aDados[nX,4], oOk, oErro)), aDados[nX, 1], aDados[nX, 2], aDados[nX, 3], aDados[nX,5], .F.})
		Next nX
	EndIf
Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} NextPag
Função auxiliar para validar se é possível ir para a próxima página.
@author  Douglas Telles
@since   30/07/2018
@version P12 V1.17
/*/
//-------------------------------------------------------------------
Static Function NextPag(cID)
	Local lRet		:= .T.
	Local cProblema	:= ""
	Local cSolucao	:= ""

	lBlqAltPag := .T.

	Do Case
		/*/
		+-------+
		| Sobre |
		+-------+
		/*/
		Case cID == "PAG01"
			lRet := .T.

		/*/
		+------------+
		| Parâmetros |
		+------------+
		/*/
		Case cID == "PAG02"
			If Empty(AllTrim(oGetArq:cText))
				cProblema := "Arquivo não informado."
				cSolucao := "Selecione um arquivo CSV."
			Else
				If !(File(AllTrim(oGetArq:cText)))
					cProblema := "O arquivo informado não foi encontrado."
					cSolucao := "Informe um arquivo CSV existente."
				Else
					If Lower(SubStr(AllTrim(oGetArq:cText), RAt(".", AllTrim(oGetArq:cText)))) != ".csv"
						cProblema := "O tipo do arquivo informado é inválido."
						cSolucao := 'Informe um arquivo com a extensão ".CSV".'
					EndIf
				EndIf
			EndIf

			If Empty(cProblema)
				Processa({|| lRet := LerDados()}, 'Custom Brasil', '', .F.)
			EndIf

			If lRet
				lRet := Empty(cProblema)
			EndIf

		/*/
		+--------------+
		| Consistência |
		+--------------+
		/*/
		Case cID == "PAG03"
			lRet := (lConsOk .And. !(lErroAuto))

		/*/
		+---------------+
		| Processamento |
		+---------------+
		/*/
		Case cID == "PAG04"
			lRet := .T.

		Otherwise
			lRet := .F.
	EndCase

	lBlqAltPag := .F.

	If !(lRet)
		AuxMsgHelp(cProblema, cSolucao)
	EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CancPag
Função auxiliar para verificar se é possível cancelar o processo na página atual.
@author  Douglas Telles
@since   30/07/2018
@version P12 V1.17
/*/
//-------------------------------------------------------------------
Static Function CancPag(cID)
	Local lRet	:= .F.

	lBlqAltPag := .T.

	Do Case
		/*/
		+------------+
		| Parâmetros |
		+------------+
		/*/
		Case cID == "PAG02"
			lRet := MsgNoYes("Deseja realmente cancelar o processo?", "Custom Brasil")

		/*/
		+--------------+
		| Consistência |
		+--------------+
		/*/
		Case cID == "PAG03"
			lRet := MsgNoYes("Deseja realmente cancelar o processo?", "Custom Brasil")

		/*/
		+---------------+
		| Processamento |
		+---------------+
		/*/
		Case cID == "PAG04"
			lRet := MsgNoYes("Deseja realmente cancelar o processo?", "Custom Brasil")

		Otherwise
			lRet := .T.
	EndCase

	lBlqAltPag := .F.
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} AuxMsgHelp
Função genérica para auxílio das mensagens apresentadas ao usuário.
@author  Douglas Telles
@since   11/10/2019
@version P12 V1.17
/*/
//-------------------------------------------------------------------
Static Function AuxMsgHelp(cProblema, cSolucao)
	Default cProblema	:= ""
	Default cSolucao	:= ""

	cProblema	:= IIF(Empty(cProblema), "Ocorreu um problema não identificado.", cProblema)
	cSolucao	:= IIF(Empty(cSolucao), "Informe o Administrador do sistema.", cSolucao)

	Help(,, "HELP", "Custom Brasil", cProblema, 1, 0,,,,,, {cSolucao})
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LerDados
Realiza a leitura da planilha e valida a estrutura de cada linha.
@author  Douglas Telles
@since   11/10/2019
@version P12 V1.17
/*/
//-------------------------------------------------------------------
Static Function LerDados()
	Local cFile		:= AllTrim(oGetArq:cText)
	Local cBuffer	:= ""
	Local nLinha	:= 1
	Local lRet 		:= .T.
	Local aLinha	:= {}

	aDados := {}

	If File(cFile)
		FT_FUSE(cFile)

		ProcRegua(FT_FLASTREC())

		FT_FGOTOP()
		FT_FSKIP()

		Do While !(FT_FEOF())
			nLinha++

			IncProc("Analisando a estrutura do arquivo...")
			cBuffer := FT_FREADLN()

			aLinha := Separa(cBuffer, ";", .T.)

			If Len(aLinha) != 4
				lRet := .F.
				//Validação do arquivo 
				AutoGrLog("Linha [" + StrZero(nLinha, 4) + "] - Estrutura incorreta! Deve ser informado apenas NSE Custom ; NSE SAT.")
			Else
				Aadd(aDados, {StrZero(nLinha, 4), aLinha[1], aLinha[2], .F., ""})
			EndIf

			FT_FSKIP()
		EndDo

		FT_FUSE()

		If !(lRet)
			MostraErro()
		Else
			If Len(aDados) == 0
				AuxMsgHelp("O arquivo informado está vazio!", "Informe um arquivo com dados válidos.")
				lRet := .F.
			EndIf
		EndIf
	Else
		AuxMsgHelp("Arquivo não localizado no momento da validação da estrutura!", "Verifique se o arquivo está no local informado.")
		lRet := .F.
	EndIf

	If Type("oGetDados") == "O"
		oGetDados:SetArray(GetDadCons(2), .T.)
	EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ConsistDad
Controle do fluxo para a consistência dos dados encontrados na planilha.
@author  Douglas Telles
@since   11/10/2019
@version P12 V1.17
/*/
//-------------------------------------------------------------------
Static Function ConsistDad()
	Local nX			:= 0
	Local nY			:= 0
	Local lLinOk		:= .T.
	Local lRetCons		:= .T.
	Local cNSECustom	:= ""
	Local cNESSAT		:= ""
	Local cLinha		:= ""

	lBlqAltPag := .T.

	oProcess:Set(0)
	lErroAuto	:= .F.

	For nX := 1 To Len(oGetDados:aCols)
		lLinOk		:= .T.
		cLinha		:= oGetDados:aCols[nX, 1]
		cNSECustom	:= AllTrim(oGetDados:aCols[nX, 2])
		cNESSAT		:= AllTrim(oGetDados:aCols[nX, 3])

		oProcess:Set(nX)

		/*/
		+-------------------------------------------------------------------------+
		| Verifica se o número de série existe na base de dados e está disponível |
		+-------------------------------------------------------------------------+
		*/
		lLinOk := ConsNSE(cLinha, cNSECustom, cNESSAT)

		If lLinOk
			oGetDados:aCols[nX, 4] := oOk
		Else
			oGetDados:aCols[nX, 4] := oErro
		EndIf

		If !(lLinOk)
			lErroAuto := .T.
			AutoGrLog(Replicate("-",97))
		EndIf

		oGetDados:Refresh(.T.)
	Next nX

	oGetDados:Refresh(.T.)
	lConsOk := !(lErroAuto)

	lBlqAltPag := .F.
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ConsNSE
Verifica se o número de série existe na base de dados e está disponível.
@author  Douglas Telles
@since   11/10/2019
@version P12 V1.17
/*/
//-------------------------------------------------------------------
Static Function ConsNSE(cLinha, cNSECustom, cNESSAT)
	Local lRet		:= .T.
	Local cQuery	:= ""
	Local cTmpAlias	:= GetNextAlias()

	Default cLinha		:= "????"
	Default cNSECustom	:= ""
	Default cNESSAT		:= ""

	cQuery := "SELECT * " + CRLF
	cQuery += "FROM " + RetSqlName("SZF") + " SZF (NOLOCK) " + CRLF
	cQuery += "WHERE SZF.ZF_FILIAL = '" + xFilial("SZF") + "' " + CRLF
	cQuery += "	AND SZF.ZF_NUMSER = '" + cNSECustom + "' " + CRLF
	cQuery += "	AND SZF.D_E_L_E_T_ <> '*' " + CRLF

	MPSysOpenQuery(cQuery, cTmpAlias)

	If !((cTmpAlias)->(Eof()))
		If !(Empty((cTmpAlias)->ZF_SERSAT)) .And. AllTrim((cTmpAlias)->ZF_SERSAT) <> AllTrim(cNESSAT)
			lRet := .F.
			AutoGrLog("Linha [" + cLinha + "] - O número de série " + AllTrim(cNSECustom) + " já está vinculado ao SAT " + AllTrim((cTmpAlias)->ZF_SERSAT) + "!")
		EndIf
	Else
		lRet := .F.
		AutoGrLog("Linha [" + cLinha + "] - Não foi encontrado o número de série " + AllTrim(cNSECustom) + "!")
	EndIf

	If Select(cTmpAlias) > 0
		(cTmpAlias)->(DbCloseArea())
	EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GrvNSE
Processa a gravação dos números de série informados.
@author  Douglas Telles
@since   11/10/2019
@version P12 V1.17
/*/
//-------------------------------------------------------------------
Static Function GrvNSE(oGetDProc)
	Local nX		:= 0
	Local lLinOk	:= .T.
	Local cResult	:= ""

	Default oGetDProc	:= Nil

	Begin Transaction
		lBlqAltPag	:= .T.
		lErroAuto	:= .F.

		For nX := 1 To Len(aDados)
			oProcess:Set(nX)

			lLinOk	:= .T.
			cResult	:= "Gravado com êxito!"

			DBSelectArea("SC4")
			SZF->(DBSetOrder(2)) // ZF_FILIAL+ZF_NUMSER
			//If SZF->(DBSeek(xFilial("SC4") + PadR(aDados[nX, 2], TamSX3("ZF_NUMSER")[1])))
				RecLock("SZF", .F.)
					SZF->ZF_SERSAT := aDados[nX, 3]
				SZF->(MsUnlock())
			//Else
				//lLinOk	:= .F.
				//cResult	:= "O número de série " + AllTrim(aDados[nX, 2]) + " não foi encontrado no momento da gravação."
			EndIf

			//aDados[nX, 4] := lLinOk
			//aDados[nX, 5] := cResult

			If !(lLinOk)
				lErroAuto	:= .T.

				AutoGrLog("Linha [" + aDados[nX, 1] + "] - " + cResult)
			EndIf
		Next nX

		oGetDProc:SetArray(GetDadProc(2), .T.)

		lBlqAltPag	:= .F.
		lProcOk		:= !(lErroAuto)

		If !(lProcOk)
			DisarmTransaction()
			Return
		EndIf
	End Transaction
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ExpLog
Exporta um log dos registros gravados.
@author  Douglas Telles
@since   11/10/2019
@version P12 V1.17
/*/
//-------------------------------------------------------------------
Static Function ExpLog(oGetDProc)
	Local nX		:= 0
	Local nHandle	:= 0
	Local cArq		:= ""
	Local cLinha	:= ""

	Default oGetDProc	:= Nil

	lBlqAltPag	:= .T.

	If oGetDProc != Nil
		cArq := cGetFile(,"Custom Brasil",, GetTempPath(.T.),.F.,GETF_LOCALFLOPPY + GETF_LOCALHARD + GETF_NETWORKDRIVE + GETF_RETDIRECTORY ,.F.,.T.)

		If Empty(cArq) .Or. !(ExistDir(cArq))
			Return
		EndIf

		If Substr(AllTrim(cArq), Len(AllTrim(cArq))) != "\"
			cArq += "\"
		EndIf

		cArq += "xpcpa002_" + DToS(Date()) + "_" + StrTran(Time(), ":", "") + ".csv"

		nHandle := FCreate(cArq)

		If nHandle < 0
			AuxMsgHelp("Não foi possível criar o arquivo " + AllTrim(cArq) + "!")
		Else
			cLinha := "Status;Número de Série Custom;Número de Série SAT;Resultado" + CRLF
			FWrite(nHandle, cLinha)

			For nX := 1 To Len(oGetDProc:aCols)
				oProcess:Set(nX)

				cLinha := ""

				If ValType(oGetDProc:aCols[nX, 1]) == "O"
					If oGetDProc:aCols[nX, 1]:cName == "CHECKOK.BMP"
						cLinha := "Gravado"
					Else
						cLinha := "Erro"
					EndIf
				Else
					cLinha := "Não Processado"
				EndIf

				cLinha += ";" + oGetDProc:aCols[nX, 3]
				cLinha += ";" + oGetDProc:aCols[nX, 4]
				cLinha += ";" + oGetDProc:aCols[nX, 5]
				cLinha += CRLF

				FSeek(nHandle, 0, 2)
				FWrite(nHandle, cLinha)
			Next nX

			FClose(nHandle)

			If File(cArq)
				If MsgNoYes("Arquivo " + AllTrim(cArq) + " gerado com sucesso. Deseja visualiza-lo agora?", "Custom Brasil")
					ShellExecute("open", cArq, "","" , 1)
				EndIf
			Else
				AuxMsgHelp("O arquivo não foi encontrado após a geração!", "Verifique se existe o seguinte arquivo: " + cArq)
			EndIf
		EndIf
	Else
		AuxMsgHelp("Não foi possível capturar os dados para gerar o arquivo!")
	EndIf

	lBlqAltPag	:= .F.
Return