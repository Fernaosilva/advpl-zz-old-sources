#INCLUDE "FWMBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TMSA026.CH"
#INCLUDE "RWMAKE.CH"

Static cAliasMrk := "" // Alias Do Arquivo Temporário Da FWMarkBrowse
Static cAliasMbw := "" // Alias Do Arquivo Temporário da FWMBrowse

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TMSA026
@autor		: Eduardo Alberti
@descricao	: Aprovadores TMS
@since		: Nov./2014
@using		: Rotina De Cadastramento/Manutencao Dos Aprovadores Do Modulo TMS
@review	:
/*/
//-------------------------------------------------------------------------------------------------
Function TMSA026()

	Local oMBrowse	:= Nil
	Local aArea		:= GetArea()

	Private aRotina	:= MenuDef("P")

	oMBrowse := FWMBrowse():New()
	oMBrowse:SetAlias('DDY')
	oMBrowse:SetDescription( STR0001 + ' TMS') // "Cadastro De Aprovadores"
	oMBrowse:DisableDetails()

	oMBrowse:Activate()

	RestArea(aArea)

Return NIL
//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
@autor		: Eduardo Alberti
@descricao	: Modelo de Dados
@since		: Oct./2014
@using		: Rotina De Cadastramento/Manutencao Dos Aprovadores Do Modulo TMS
@review	:
/*/
//-------------------------------------------------------------------------------------------------
Static Function ModelDef()

	Local aArea		:= GetArea()
	Local oStructCab 	:= Nil
	Local oStructVie 	:= Nil
	Local oModel     	:= Nil

	//-----------------------------------------
	//--Monta a estrutura do formulário com base no dicionário de dados
	//-----------------------------------------
	oStructCab := FWFormStruct(1,"DDY",{ |cCampo|   AllTrim( cCampo ) + "|" $ "DDY_USUARI|DDY_NOME|DDY_EMAIL|"  } )
	oStructVie := FWFormStruct(1,"DDY",{ |cCampo| !(AllTrim( cCampo ) + "|" $ "DDY_USUARI|DDY_NOME|DDY_EMAIL|") } )

	//-----------------------------------------
	//--Monta o modelo do formulário
	//-----------------------------------------
	oModel:= MPFormModel():New("MSTMSA026", /*Pré-Validação*/, { |oMdl| DDYPosVl( oMdl ) }/*Pos-Validacao*/, /*bCommit*/, /*bCancel*/ )

	oModel:AddFields("TMSA026_CAB",/*cOwner*/, oStructCab)

	oModel:SetPrimaryKey({"DDY_FILIAL","DDY_USUARI","DDY_ROTINA"})

	oModel:GetModel("TMSA026_CAB"):SetDescription( STR0002 ) // "Aprovadores"

	oModel:AddGrid("TMSA026_ITM", "TMSA026_CAB", oStructVie,/*bLinePre*/, { |oMdlG,nLine| fGrdLinePos( oMdlG, nLine) }/*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )

	oModel:GetModel("TMSA026_ITM"):SetDescription( STR0003 ) // "Rotinas"

	oModel:SetRelation("TMSA026_ITM",{	{"DDY_FILIAL","xFilial('DDY')"} ,;
		{"DDY_USUARI","DDY_USUARI"    } ,;
		{"DDY_EMAIL","DDY_EMAIL"      }},;
		"DDY_FILIAL + DDY_USUARI" ) //DDY_ROTINA

	oModel:GetModel( "TMSA026_ITM" ):SetUniqueLine( { "DDY_ROTINA" } )

	//-- oModel:GetModel("TMSA026_ITM"):SetNoInsertLine(.F.)

	RestArea(aArea)

Return(oModel)

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
@autor		: Eduardo Alberti
@descricao	: Retorna a View (tela) da rotina
@since		: Oct./2014
@using		: Rotina De Cadastramento/Manutencao Dos Aprovadores Do Modulo TMS
@review    :
/*/
//-------------------------------------------------------------------------------------------------
Static Function ViewDef()

	Local aArea		:= GetArea()
	Local oView		:= Nil
	Local oStructCAB	:= Nil
	Local oStructVie	:= Nil
	Local oModel     	:= FWLoadModel("TMSA026")

	oStructCab := FwFormStruct( 2,"DDY", { |cCampo|  AllTrim( cCampo ) + "|" $ "DDY_USUARI|DDY_NOME|DDY_EMAIL|" } )
	oStructVie := FwFormStruct( 2,"DDY", { |cCampo| !AllTrim( cCampo ) + "|" $ "DDY_USUARI|DDY_NOME|DDY_EMAIL|" } )

	oView := FWFormView():New()
	oView:SetModel(oModel)
	oView:EnableControlBar(.T.)

	oView:AddField( "TMSA026_CAB",oStructCab)
	oView:CreateHorizontalBox("CABEC",20)
	oView:SetOwnerView( "TMSA026_CAB","CABEC")

	oView:AddGrid("TMSA026_ITM",oStructVie)
	oView:CreateHorizontalBox("GRID",80)
	oView:SetOwnerView( "TMSA026_ITM","GRID")

	RestArea(aArea)

Return oView

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
@autor		: Eduardo Alberti
@descricao	: Funcao Para Montagem Do Menu Funcional Padrao Protheus
@since		: Oct./2014
@using		: Rotina De Cadastramento/Manutencao Dos Aprovadores Do Modulo TMS
@review	:
/*/
//-------------------------------------------------------------------------------------------------
Static Function MenuDef(cTipo)

	Local aArea      := GetArea()
	Local aRotina    := {}

	Default cTipo  := "P"

	If cTipo == "M"

		ADD OPTION aRotina TITLE STR0004	ACTION 'TmDDYGrv()'      OPERATION 3 ACCESS 0 // 'Confirmar'

	ElseIf cTipo == "B"

		ADD OPTION aRotina TITLE STR0005	ACTION 'Tm026Leg()'      OPERATION 2 ACCESS 0 // Legenda
		//ADD OPTION aRotina TITLE STR0006	ACTION 'Tm026Imp()'      OPERATION 2 ACCESS 0 // Imprimir


	ElseIf cTipo == "P"

		ADD OPTION aRotina TITLE STR0007	  			ACTION 'PesqBrw'         OPERATION 1 ACCESS 0 DISABLE MENU 	// Pesquisar
		ADD OPTION aRotina TITLE STR0008	 			ACTION 'VIEWDEF.TMSA026' OPERATION 2 ACCESS 0 DISABLE MENU 	// Visualizar
		ADD OPTION aRotina TITLE STR0009    			ACTION 'VIEWDEF.TMSA026' OPERATION 3 ACCESS 0					// Incluir
		ADD OPTION aRotina TITLE STR0010    			ACTION 'VIEWDEF.TMSA026' OPERATION 4 ACCESS 0 DISABLE MENU	// Alterar
		ADD OPTION aRotina TITLE STR0011    			ACTION 'VIEWDEF.TMSA026' OPERATION 5 ACCESS 0 DISABLE MENU	// Excluir
		ADD OPTION aRotina TITLE STR0012  				ACTION 'Tmsa026Map()'    OPERATION 4 ACCESS 0	 DISABLE MENU	// Mapa Aprovadores
		ADD OPTION aRotina TITLE STR0013				ACTION 'VIEWDEF.TMSA026' OPERATION 9 ACCESS 0 DISABLE MENU	// Copiar

		//--ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//--³ Ponto de entrada utilizado para inserir novas opcoes no array aRotina  ³
		//--ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock("CDDDYMNU")
			ExecBlock("CDDDYMNU",.F.,.F.)
		EndIf
	EndIf

	RestArea(aArea)

Return aRotina

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} DDYPosVl
@autor		: Eduardo Alberti
@descricao	: Validação
@since		: Oct./2014
@using		: Rotina De Cadastramento/Manutencao Dos Aprovadores Do Modulo TMS
@review	:
/*/
//-------------------------------------------------------------------------------------------------
Function DDYPosVl(oModel)

	Local lRet       	:= .T.
	Local aArea	 	:= GetArea()
	Local nOperation 	:= 0 //oModel:GetOperation()

	Default oModel	:= FWModelActive()

	nOperation 		:= oModel:GetOperation()


	RestArea(aArea)

Return lRet
//------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TMSA026
@autor		: Eduardo Alberti
@descricao	: Funcao Para Validação Da Linha Do Grid Apos Digitacao
@since		: Oct./2014
@using		: Rotina De Cadastramento/Manutencao Dos Aprovadores Do Modulo TMS
@review	:
/*/
//------------------------------------------------------------------------------------------------
Static Function fGrdLinePos( oModelGrid, nLinha)

	Local aArea		:= GetArea()
	Local lRet   		:= .T.
	Local oModel     	:= oModelGrid:GetModel()
	Local nOperation 	:= oModel:GetOperation()

	//-- Validação Da Linha Do Grid Apos Digitacao

	If nOperation == 3 .Or. nOperation == 4

		//-- Valida Inicialmente o Nivel
		lRet := TmsVlDDY("DDY_NIVEL","V",nLinha)
		
		//-- Valida Em Seguida o Tipo De Liberação
		If lRet
			lRet := TmsVlDDY("DDY_TIPLIB","V",nLinha)
		EndIf
	EndIf

	RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} TmsVlDDY
Validacoes Da Tabela DDY
@author Eduardo Alberti
@since 25/11/2014
@version P11
/*/
//-------------------------------------------------------------------
Function TmsVlDDY(cCampo,cTipo,cParam,nLinha)

	Local aArea    := GetArea()
	Local xRet     := Nil
	Local oModel	 := FWModelActive()
	Local cRotPsq  := oModel:GetValue( 'TMSA026_ITM', 'DDY_ROTINA')
	Local cLibPsq  := oModel:GetValue( 'TMSA026_ITM', 'DDY_TIPLIB')
	Local nNivel   := oModel:GetValue( 'TMSA026_ITM', 'DDY_NIVEL' )
	Local cTpBlq   := oModel:GetValue( 'TMSA026_ITM', 'DDY_TPBLQ' )
	Local aVetBlq  := {}
	Local i        := 0

	Default cCampo := ""
	Default cTipo  := ""
	Default cParam := ""
	Default nLinha := 0

	cCampo := Upper(Alltrim(cCampo))
	cTipo  := Upper(Alltrim(cTipo))

	If cCampo == "DDY_TIPLIB"

		If cTipo == "V" //-- Validacao

			xRet := .t. //-- Define Retorno Padrão Para Modelo Do Bloco De Execucao

			DbSelectArea("DDX")
			DbSetOrder(1) //-- DDX_FILIAL + DDX_ROTINA
			If MsSeek(xFilial("DDX") + cRotPsq ,.f. )

				If DDX->DDX_TPLIB == "1" .And. cLibPsq <> '1'
					Help( ,, 'HELP',, STR0014 + " [" + cRotPsq + "]" , 1, 0)	// Rotina Só Aceita Liberação Simples!
					xRet := .F.
				ElseIf DDX->DDX_TPLIB <> "1" .And. cLibPsq == '1'
					Help( ,, 'HELP',, STR0015 + " [" + cRotPsq + "]"  , 1, 0)	// Rotina Só Aceita Liberação Por Hierarquia ou Todos Níveis!
					xRet := .F.
				EndIf
			EndIf

		ElseIf cTipo == "G" //-- Gatilho

			DbSelectArea("DDX")
			DbSetOrder(1) //-- DDX_FILIAL + DDX_ROTINA
			MsSeek(xFilial("DDX") + cRotPsq ,.F.)

			If DDX->DDX_TPLIB == '1' .And. cLibPsq <> '1'
				xRet := '1'
			ElseIf DDX->DDX_TPLIB == '2' .And. cLibPsq == '1'
				xRet := '2'
			Else
				xRet := cLibPsq
			EndIf
		EndIf
	ElseIf cCampo == "DDY_NIVEL"

		If cTipo == "V" //-- Validacao

			xRet := .t. //-- Define Retorno Padrão Para Modelo Do Bloco De Execucao

			DbSelectArea("DDX")
			DbSetOrder(1) //-- DDX_FILIAL + DDX_ROTINA
			If MsSeek(xFilial("DDX") + cRotPsq ,.f. )

				If DDX->DDX_TPLIB == "1" .And. nNivel <> 0
					Help( ,, 'HELP',, STR0016 + " [" + cRotPsq + "]" , 1, 0)	// 'Para Liberações Simples Informe Nivel Igual a Zero!'
					xRet := .F.
				ElseIf DDX->DDX_TPLIB == "2" .And. (nNivel = 0 .Or. nNivel > DDX->DDX_NIVEIS)
					Help( ,, 'HELP',, STR0017 +	StrZero(DDX->DDX_NIVEIS,TamSX3("DDX_NIVEIS")[1]) + "! [" + cRotPsq + "]" , 1, 0) // 'Esta Rotina Só Aceita Níveis Entre 1 e '
					xRet := .F.
				EndIf
			EndIf
		EndIf
	ElseIf cCampo == "DDY_TPBLQ"

		If cTipo == "V" //-- Validacao

			aVetBlq := StrToKarr(cTpBlq,',')
			cCampo  := ""
			xRet    := .t.

			For i := 1 To Len(aVetBlq)

				DbSelectArea("DDV")
				DbSetOrder(1) //-- Rotinas X Cod.Bloqueios
				If !MsSeek(xFilial("DDV") + PadR(cRotPsq,TamSX3("DDV_ROTINA")[1]) + PadR(aVetBlq[i],TamSX3("DDV_CODBLQ")[1]) )

					cCampo += Iif(Empty(cCampo),"",",") + PadR(aVetBlq[i],TamSX3("DDV_CODBLQ")[1])

				EndIf
			Next i

			If !Empty(cCampo)
				Help( ,, 'HELP',, STR0018 + cCampo + " [" + cRotPsq + "]" , 1, 0) // Rotina Não Possui O(s) Seguinte(s) Código(s):
				xRet := .F.
			EndIf
		EndIf
	EndIf

	RestArea(aArea)

Return(xRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} TmsDDYTpBl
FWMarkBrowse Para Seleção Dos Tipos De Bloqueios Constantes Na Tabela DDY
@author Eduardo Alberti
@since 26/11/2014
@version P11
/*/
//-------------------------------------------------------------------
Function TmsDDYTpBl()

	Local aArea      := GetArea()
	Local aAlias     := {}
	Local oDlgMrk    := Nil
	Local aColumns   := {}
	Local cTrbMark   := {}
	Local aRotOld	   := Iif(Type("aRotina") <> "U",aClone(aRotina),{})
	Local lRet		   := .T.
	Local oModel	   := FWModelActive()
	Local cRotPsq    := oModel:GetValue( 'TMSA026_ITM', 'DDY_ROTINA')
	Local cMarca     := ""

	aRotina := MenuDef("M")

	If lRet

		//----------------------------------------------------------
		//--Retorna as colunas para o preenchimento da FWMarkBrowse
		//----------------------------------------------------------
		aAlias		:= TmDDYExcQr(cRotPsq)
		cAliasMrk	:= aAlias[1]
		aColumns 	:= aAlias[2]

		If !(cAliasMrk)->(Eof())

			//------------------------------------------
			//--Criação da FWMarkBrowse
			//------------------------------------------
			oMrkBrowse:= FWMarkBrowse():New()
			oMrkBrowse:SetFieldMark("DDV_OK")
			oMrkBrowse:SetOwner(oDlgMrk)
			oMrkBrowse:SetAlias(cAliasMrk)
			oMrkBrowse:SetIniWindow({|| TmsDDYCt(oMrkBrowse,cAliasMrk) }) //-- Carrega Os Dados Marcados Anteriormente
			oMrkBrowse:SetMenuDef("TmsA026")
			oMrkBrowse:bMark    := {|| TmsDDYMk(cAliasMrk )}
			oMrkBrowse:bAllMark := {|| TmsDDYIn(cAliasMrk) }
			oMrkBrowse:SetDescription( STR0019 ) // "Selecione Os Códigos De Bloqueio Da Rotina"
			oMrkBrowse:SetColumns(aColumns)
			oMrkBrowse:DisableReport()
			oMrkBrowse:DisableConfig()
			oMrkBrowse:DisableSaveConfig()
			oMrkBrowse:Activate()

		Else
			Help(" ",1,"RECNO")
		EndIf

		If !Empty (cAliasMrk)
			dbSelectArea(cAliasMrk)
			dbCloseArea()
			Ferase(cAliasMrk+GetDBExtension())
			Ferase(cAliasMrk+OrdBagExt())
			cAliasMrk := ""
		EndIf
	Endif

	RestArea(aArea)

	If Len(aRotOld) > 0
		aRotina := aClone(aRotOld)
	EndIf

Return(.t.)

//-------------------------------------------------------------------
/*/{Protheus.doc} TmDDYGrv
Rotina Acionada Pelo Botao "Confirmar" Do FWMarkBrowse
@author Totvs
@since 28/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TmDDYGrv()

	Local aArea       := GetArea()
	Local cValor      := ""

	DbSelectArea(cAliasMrk)
	(cAliasMrk)->(DbGoTop())

	While !(cAliasMrk)->(Eof())

		If !Empty((cAliasMrk)->DDV_OK)
			cValor += Iif(Empty(cValor),"",",") + (cAliasMrk)->DDV_CODBLQ
		EndIf

		DbSelectArea(cAliasMrk)
		(cAliasMrk)->(DbSkip())
	EndDo

	oMrkBrowse:GetOwner():End()

	//-- Carrega Variavel De Memória
	M->DDY_TPBLQ := PadR(cValor,TamSX3("DDY_TPBLQ")[1])

	RestArea(aArea)

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc}TmDDYExcQr
Executa Query Pesquisando Codigos de Códigos De Bloqueio Disponíveis
@author Eduardo Alberti
@since  26/11/2014
@version 11
/*/
//-------------------------------------------------------------------
Static Function TmDDYExcQr(cRotPsq)

	Local aArea      := GetArea()
	Local aStru      := {}
	Local aColumns   := {}	//Array com as colunas a serem apresentadas
	Local aRestrict  := {}
	Local nX         := 0
	Local cArqTrab   := ""
	Local cQuery	   := ""

	cQuery += " SELECT      DDV.DDV_CODBLQ,DDV.DDV_DESCB "
	cQuery += " FROM        " +	RetSqlName("DDV") + " DDV "
	cQuery += " WHERE       DDV.DDV_FILIAL =  '" + xFilial("DDV") + "' "
	cQuery += " AND         DDV.DDV_ROTINA =  '" + PadR(cRotPsq,TamSX3("DDY_ROTINA")[1]) + "' "
	cQuery += " AND         DDV.D_E_L_E_T_ =  ' ' "
	cQuery += " ORDER BY    DDV.DDV_CODBLQ "

	cChave		:= "DDV_CODBLQ + DDV_DESCB"

	Aadd(aStru, {"DDV_OK"    ,"C",2                      ,0}) //-- Campo Para Marcação
	Aadd(aStru, {"DDV_CODBLQ","C",TamSX3("DDV_CODBLQ")[1],0})
	Aadd(aStru, {"DDV_DESCB" ,"C",TamSX3("DDV_DESCB")[1] ,0})

	cArqTrab := CriaTrab(aStru,.T.) // Nome do arquivo temporario
	dbUseArea(.T.,__LocalDriver,cArqTrab,cArqTrab,.F.)
	Processa({||SqlToTrb(cQuery, aStru, cArqTrab)})	// Cria arquivo temporario
	IndRegua (cArqTrab,cArqTrab,cChave,,, STR0020 + "...")	//"Selecionando Registros"
	DbSetOrder(0) // Fica na ordem da query

	//--Define as colunas a serem apresentadas na FWMarkBrowse
	For nX := 1 To Len(aStru)
		If	aStru[nX][1] $ "DDV_CODBLQ|DDV_DESCB"
			AAdd(aColumns,FWBrwColumn():New())
			aColumns[Len(aColumns)]:SetData( &("{||"+aStru[nX][1]+"}") )
			aColumns[Len(aColumns)]:SetTitle(RetTitle(aStru[nX][1]))
			aColumns[Len(aColumns)]:SetSize(aStru[nX][3])
			aColumns[Len(aColumns)]:SetDecimal(aStru[nX][4])
			aColumns[Len(aColumns)]:SetPicture(PesqPict("DDV",aStru[nX][1]))
		EndIf
	Next nX

	RestArea(aArea)

Return({cArqTrab,aColumns})
//-------------------------------------------------------------------
/*/{Protheus.doc} TmsDDYMk
Marcacao de um registro
@author Totvs
@since 28/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TmsDDYMk(cAliasTRB)

	Local lRet		:= .T.
	//--Local cMarca	:= oMrkBrowse:cMark


Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} TmsDDYIn
Marcacao de vários registros
@author Totvs
@since 08/07/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function TmsDDYIn(cAliasTRB)

	Local nReg		:= (cAliasTRB)->(Recno())
	Local cMarca	:= oMrkBrowse:cMark

	DbSelectArea(cAliasTRB)
	DbGoTop()

	While !(cAliasTRB)->(Eof())
		If (cAliasTRB)->(MsRLock())
			If	(cAliasTRB)->DDV_OK == cMarca
				(cAliasTRB)->DDV_OK := "  "
				(cAliasTRB)->(MsUnlock())
			Else
				(cAliasTRB)->DDV_OK := cMarca
			Endif
		Endif
		(cAliasTRB)->(dbSkip())
	Enddo

	(cAliasTRB)->(dbGoto(nReg))

	oMrkBrowse:oBrowse:Refresh(.t.)

Return .T.
//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TmsDDYCt
@autor		: Eduardo Alberti
@descricao	: Marca No FWMarkBrowse Os Campos Informados Anteriormente
@since		: Dez./2014
@using		: Captura Valores Do Campo DDY_TPBLQ e Traz Marcado Na FWMarkBrowse
@review	:
/*/
//-------------------------------------------------------------------------------------------------
Function TmsDDYCt(oMrkBrowse,cAliasMrk)

	Local aArea    := GetArea()
	Local oModel	 := FWModelActive()
	Local cContOld := oModel:GetValue( 'TMSA026_ITM', 'DDY_TPBLQ')
	Local cMarca	 := oMrkBrowse:cMark
	Local nReg		 := (cAliasMrk)->(Recno())

	//--Atualiza FWMarkBrowse Com Dados Já Informados No Campo
	If !Empty(cContOld)

		DbSelectArea(cAliasMrk)
		(cAliasMrk)->(DbGoTop())

		While !(cAliasMrk)->(Eof())

			If Alltrim((cAliasMrk)->DDV_CODBLQ) $ cContOld
				RecLock(cAliasMrk,.f.)
				(cAliasMrk)->DDV_OK := cMarca
				(cAliasMrk)->(MsUnlock())
			EndIf

			DbSelectArea(cAliasMrk)
			(cAliasMrk)->(DbSkip())
		EndDo
	EndIf

	(cAliasMrk)->(dbGoto(nReg))

	RestArea(aArea)

	oMrkBrowse:oBrowse:Refresh(.t.)

Return(.t.)
//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} Tmsa026Map
@autor		: Eduardo Alberti
@descricao	: FWMBrowse Mostrando Mapa De Aprovadores e Níveis
@since		: Dec./2014
@using		:
@review	:
/*/
//-------------------------------------------------------------------------------------------------
Function Tmsa026Map()

	Local aArea      := GetArea()
	Local aAlias     := {}
	Local oDlgMrk    := Nil
	Local aColumns   := {}
	Local aRotOld	   := Iif(Type("aRotina") <> "U",aClone(aRotina),{})
	Local lRet		   := .T.
	//Local oModel	:= FWModelActive()
	//Local cRotPsq	:= oModel:GetValue( 'TMSA026_ITM', 'DDY_ROTINA')

	aRotina := MenuDef("B")

	If lRet

		//----------------------------------------------------------
		//--Retorna as colunas para o preenchimento da FWMarkBrowse
		//----------------------------------------------------------
		aAlias		:= TmMapExcQr()
		cAliasMbw	:= aAlias[1]
		aColumns 	:= aAlias[2]

		//-- Inclui Nome Dos Liberadores No Browse
		dbSelectArea(cAliasMbw)
		(cAliasMbw)->(DbGoTop())
		While !(cAliasMbw)->(Eof())
		
			If !Empty((cAliasMbw)->DDY_USUARI)
			
				RecLock(cAliasMbw,.f.)
				(cAliasMbw)->DDY_NOME := UPPER(USRFULLNAME((cAliasMbw)->DDY_USUARI))
				(cAliasMbw)->(MsUnlock())				
				
			EndIf	
		
			(cAliasMbw)->(DbSkip())
		EndDo		

		// Proteção De Erro Caso Usuario Cancele a Consulta
		If !Empty(cAliasMbw)

			// Identifica Os Niveis Faltantes
			fIdentNiv(cAliasMbw)

			(cAliasMbw)->(DbGoTop())
			If !(cAliasMbw)->(Eof())

				//------------------------------------------
				//--Criação da FWMarkBrowse no Layer LISTA_DAC
				//------------------------------------------
				oMBrowse:= FWMBrowse():New()

				oMBrowse:AddLegend("!Empty(DDY_USUARI)", "GREEN"  ,"Sim" ,"DDY_USUARI")
				oMBrowse:AddLegend(" Empty(DDY_USUARI)", "RED"    ,"Não" ,"DDY_USUARI")

				oMBrowse:SetOwner(oDlgMrk)
				oMBrowse:SetAlias(cAliasMbw)
				oMBrowse:SetMenuDef("TmsA026")
				oMBrowse:SetDescription( STR0012 ) // "Mapa Aprovadores"
				oMBrowse:SetColumns(aColumns)
				oMBrowse:DisableDetails() // Desabilita Barra De Detalhes Acima Da FwMBrowse
				//oMBrowse:DisableReport()
				//oMBrowse:DisableConfig()
				//oMBrowse:DisableSaveConfig()

				oMBrowse:Activate()

			Else
				Help(" ",1,"RECNO")
			EndIf


			dbSelectArea(cAliasMbw)
			dbCloseArea()
			Ferase(cAliasMbw+GetDBExtension())
			Ferase(cAliasMbw+OrdBagExt())
			cAliasMbw := ""
		EndIf
	EndIf

	RestArea(aArea)

	If Len(aRotOld) > 0
		aRotina := aClone(aRotOld)
	EndIf

Return(.t.)
//-------------------------------------------------------------------
/*/{Protheus.doc}TmMapExcQr
Executa Query Pesquisando Codigos de Códigos De Bloqueio Disponíveis
@author Eduardo Alberti
@since  26/11/2014
@version 11
/*/
//-------------------------------------------------------------------
Static Function TmMapExcQr(cRotPsq)

	Local aArea      := GetArea()
	Local aStru      := {}
	Local aColumns   := {}	//Array com as colunas a serem apresentadas
	Local aRestrict  := {}
	Local nX         := 0
	Local aCampos    := {"DDV_ROTINA","DDX_DESCR","DDV_CODBLQ","DDV_DESCB","DDX_TPLIB","DDX_NIVEIS","DDY_USUARI","DDY_NOME","DDY_NIVEL","DDX_REGRA"}
	Local cArqTrab   := ""
	Local cQuery	   := ""
	Local cFuncNull  := ""

	// Parametros ParamBox.
	Local cTitle		:= STR0021 //"Parâmetros Da Consulta"
	Local aRet			:= {}
	Local aPar 		:= {}
	Local lObrig 		:= .t.
	Local cDbType		:= TCGetDB()

	// Tratamento para ISNULL em diferentes BD's
	Do Case
		Case cDbType $ "DB2/POSTGRES"
			cFuncNull	:= "COALESCE"
		Case cDbType $ "ORACLE/INFORMIX"
	  		cFuncNull	:= "NVL"
	 	Otherwise
	 		cFuncNull	:= "ISNULL"
	EndCase

	aAdd(aPar, {1, STR0022 ,DDY->DDY_ROTINA,  "", "", "DDX", "", 0, .F.})		// "Rotina De  :"
	aAdd(aPar, {1, STR0023 ,DDY->DDY_ROTINA,  "", "", "DDX", "", 0, lObrig})	// "Rotina Até :"

	Begin Sequence

	// Se o usuario confirmou os parametros.
		If !ParamBox(aPar, cTitle, @aRet,,,,,,,, .F.)
			Break
		EndIf

		cQuery += " SELECT      DDV.DDV_ROTINA,DDX.DDX_DESCR , "
		cQuery += "             DDV.DDV_CODBLQ,DDV.DDV_DESCB , "
		cQuery += "             DDX.DDX_TPLIB ,DDX.DDX_NIVEIS, "
		cQuery += "             " + cFuncNull + "(DDY.DDY_USUARI,'      ') AS DDY_USUARI , "
		cQuery += "             " + cFuncNull + "(DDY.DDY_NIVEL,1)         AS DDY_NIVEL  , "
		cQuery += "             DDX.DDX_REGRA "
		cQuery += " FROM        " +	RetSqlName("DDV") + " DDV " //-- Rotinas X Cod.Bloqueios
		cQuery += " INNER JOIN  " +	RetSqlName("DDX") + " DDX " //-- Rotinas X Tip.Lib X Niveis
		cQuery += " ON          DDX.DDX_FILIAL   =  '" + xFilial("DDX") + "' "
		cQuery += " AND         DDX.DDX_ROTINA   =  DDV.DDV_ROTINA "
		cQuery += " AND         DDX.D_E_L_E_T_   =  ' ' "
		cQuery += " LEFT  JOIN  " +	RetSqlName("DDY") + " DDY " //-- Rotinas X Usuarios X TipBloq
		cQuery += " ON          DDY.DDY_FILIAL   =  '" + xFilial("DDY") + "' "
		cQuery += " AND         DDY.DDY_ROTINA   =  DDV.DDV_ROTINA "
		cQuery += " AND         DDY.DDY_STATUS   =  '1' " // -- Status Do Aprovador
		cQuery += " AND         ((DDY.DDY_TPBLQ  LIKE '%' || DDV.DDV_CODBLQ || '%') "
		cQuery += "             OR "
		cQuery += "             (DDX.DDX_TPLIB   =  '2' AND DDY.DDY_TIPLIB = '3')) "
		//	cQuery += " AND         DDY.DDY_USUARI   BETWEEN '" + aRet[3] + "' AND '" + aRet[4] + "' "
		cQuery += " AND         DDY.D_E_L_E_T_   =  ' ' "
		cQuery += " WHERE       DDV.DDV_FILIAL   =  '" + xFilial("DDV") + "' "
		cQuery += " AND         DDV.DDV_ROTINA   BETWEEN '" + aRet[1] + "' AND '" + aRet[2] + "' "
		cQuery += " AND         DDV.D_E_L_E_T_   =  ' ' "

		//	cQuery += " ORDER BY    DDV_ROTINA,DDV_CODBLQ,DDY_NIVEL,DDY_USUARI "

		cQuery := ChangeQuery(cQuery)

		cChave		:= "DDV_ROTINA + DDV_CODBLQ + Str(DDY_NIVEL,1) + DDY_USUARI"

		For nX := 1 To Len(aCampos)

			DbSelectArea("SX3")
			DbSetOrder(2)
			If MsSeek(aCampos[nX])
				aAdd(aStru, {SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
			EndIf
		Next nX

		cArqTrab := CriaTrab(aStru,.T.) // Nome do arquivo temporario
		dbUseArea(.T.,__LocalDriver,cArqTrab,cArqTrab,.F.)

		Processa({||SqlToTrb(cQuery, aStru, cArqTrab)})	// Cria arquivo temporario
		IndRegua(cArqTrab,cArqTrab,cChave,,, STR0020 + "...")	//"Selecionando Registros"
		DbSetOrder(1)

		// Acrescenta Aprovadores De Niveis
		fIncLibAl(cArqTrab,aRet[1],aRet[2])

		//--Define as colunas a serem apresentadas na FWMarkBrowse
		For nX := 1 To Len(aStru)

			DbSelectArea("SX3")
			DbSetOrder(2)
			If MsSeek(aStru[nX,1])

				cTab := SubStr(aStru[nX][1],1,At("_",aStru[nX][1]) -1)

				AAdd(aColumns,FWBrwColumn():New())
				aColumns[Len(aColumns)]:SetData( &("{||"+aStru[nX][1]+"}") )
				aColumns[Len(aColumns)]:SetTitle(RetTitle(aStru[nX][1]))
				aColumns[Len(aColumns)]:SetSize(aStru[nX][3])
				aColumns[Len(aColumns)]:SetDecimal(aStru[nX][4])
				aColumns[Len(aColumns)]:SetPicture(PesqPict(cTab,aStru[nX][1]))

			EndIf
		Next nX

	End Sequence

	RestArea(aArea)

Return({cArqTrab,aColumns})
//-------------------------------------------------------------------
/*/{Protheus.doc}fIdentNiv
@descricao	: Identifica Niveis Faltantes Por Rotina
@author Eduardo Alberti
@since  03/12/2014
@version 11
/*/
//-------------------------------------------------------------------
Static Function fIdentNiv(cAliasT)

	Local aArea := GetArea()
	Local aRots := {}
	Local nPos  := 0
	Local nI    := 0
	Local nJ    := 0

	If Select(cAliasT) <= 0
		Return()
	EndIf

	DbSelectArea(cAliasT)
	(cAliasT)->(DbGoTop())
	While !(cAliasT)->(Eof())

		nPos := aScan(aRots,{|x| x[1]+x[2]+Str(x[3],1) == ((cAliasT)->DDV_ROTINA + (cAliasT)->DDV_CODBLQ + Str((cAliasT)->DDY_NIVEL,1)) })

		If nPos == 0

			aAdd(aRots,{;
				(cAliasT)->DDV_ROTINA	,;	// 01
			(cAliasT)->DDV_CODBLQ	,;	// 02
			(cAliasT)->DDY_NIVEL		,;	// 03
			(cAliasT)->DDX_DESCR		,;	// 04
			(cAliasT)->DDV_DESCB		,;	// 05
			(cAliasT)->DDX_TPLIB		,;	// 06
			(cAliasT)->DDX_NIVEIS	})	// 07

		EndIf

		(cAliasT)->(DbSkip())
	EndDo

	For nI := 1 To Len(aRots)

		DbSelectArea("DDX")
		DbSetOrder(1)
		If MsSeek(xFilial("DDX") + aRots[nI,01],.f.) .And. DDX->DDX_TPLIB == '2' // Hierarquia

			For nJ := 1 To DDX->DDX_NIVEIS

				DbSelectArea(cAliasT) // cChave		:= "DDV_ROTINA + DDV_CODBLQ + Str(DDY_NIVEL,1) + DDY_USUARI"
				If !MsSeek(aRots[nI,1] + aRots[nI,2] + Str(nJ,1) )

					DbSelectArea(cAliasT)
					RecLock(cAliasT,.T.)

					(cAliasT)->DDV_ROTINA := aRots[nI,01]
					(cAliasT)->DDV_CODBLQ := aRots[nI,02]
					(cAliasT)->DDY_NIVEL  := nJ
					(cAliasT)->DDX_DESCR  := aRots[nI,04]
					(cAliasT)->DDV_DESCB := aRots[nI,05]
					(cAliasT)->DDX_TPLIB	 := aRots[nI,06]
					(cAliasT)->DDX_NIVEIS := aRots[nI,07]

					(cAliasT)->(MsUnlock())
				EndIf
			Next nJ
		EndIf
	Next nI

	RestArea(aArea)

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc}fIncLibAl
@descricao	: Inclui No Arquivo Temporario Os Aprovadores De Todos Niveis
@author Eduardo Alberti
@since  03/12/2014
@version 11
/*/
//-------------------------------------------------------------------
Static Function fIncLibAl(cAliasT,cRotDe,cRotAte)

	Local aArea   := GetArea()
	Local cTmp		:= GetNextAlias()
	Local cQuery  := ""
	Local i       := 0
	Local cDbType		:= TCGetDB()
	Local cFuncNull	        := ""

	// Tratamento para ISNULL em diferentes BD's
	Do Case
		Case cDbType $ "DB2/POSTGRES"
			cFuncNull	:= "COALESCE"
		Case cDbType $ "ORACLE/INFORMIX"
	  		cFuncNull	:= "NVL"
	 	Otherwise
	 		cFuncNull	:= "ISNULL"
	EndCase

	cQuery += " SELECT      DDV.DDV_ROTINA,DDX.DDX_DESCR , "
	cQuery += " 	          DDV.DDV_CODBLQ,DDV.DDV_DESCB , "
	cQuery += "             DDX.DDX_TPLIB ,DDX.DDX_NIVEIS, "
	cQuery += "             " + cFuncNull + "(DDY.DDY_USUARI,'      ') AS DDY_USUARI , "
	cQuery += "             " + cFuncNull + "(DDY.DDY_NIVEL,1)         AS DDY_NIVEL  , "
	cQuery += "             DDX.DDX_REGRA "
	cQuery += " FROM        " +	RetSqlName("DDY") + " DDY " //-- Rotinas X Usuarios X TipBloq
	cQuery += " INNER JOIN  " +	RetSqlName("DDX") + " DDX " //-- Rotinas X Tip.Lib X Niveis
	cQuery += " ON          DDX.DDX_FILIAL =  '" + xFilial("DDX") + "' "
	cQuery += " AND         DDX.DDX_ROTINA =  DDY.DDY_ROTINA "
	cQuery += " AND         DDX.D_E_L_E_T_ =  ' ' "
	cQuery += " INNER JOIN  " +	RetSqlName("DDV") + " DDV " //-- Rotinas X Cod.Bloqueios
	cQuery += " ON          DDV.DDV_FILIAL =  '" + xFilial("DDV") + "' "
	cQuery += " AND         DDV.DDV_ROTINA =  DDY.DDY_ROTINA "
	cQuery += " AND         DDV.D_E_L_E_T_ =  ' ' "
	cQuery += " WHERE       DDY.DDY_FILIAL =  '" + xFilial("DDY") + "' "
	cQuery += " AND         DDV.DDV_ROTINA BETWEEN '" + cRotDe + "' AND '" + cRotAte + "' "
	cQuery += " AND         DDY.DDY_STATUS =  '1' " // -- Status Do Aprovador
	cQuery += " AND         DDY.DDY_TIPLIB =  '3' "
	cQuery += " AND         DDY.D_E_L_E_T_ =  ' ' "

	cQuery := ChangeQuery(cQuery)

	If Select(cTmp) > 0
		(cTmp)->(DbCloseArea())
	EndIf

	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cTmp, .F., .T.)

	DbSelectArea(cTmp)
	(cTmp)->(DbGoTop())
	While !Eof()

		For i := 1 To (cTmp)->DDY_NIVEL

			DbSelectArea(cAliasT) // cChave		:= "DDV_ROTINA + DDV_CODBLQ + Str(DDY_NIVEL,1) + DDY_USUARI"
			If !MsSeek((cTmp)->DDV_ROTINA + (cTmp)->DDV_CODBLQ + Str(i,1) + (cTmp)->DDY_USUARI )

				DbSelectArea(cAliasT)
				RecLock(cAliasT,.T.)

				(cAliasT)->DDV_ROTINA := (cTmp)->DDV_ROTINA
				(cAliasT)->DDV_CODBLQ := (cTmp)->DDV_CODBLQ
				(cAliasT)->DDY_NIVEL  := i
				(cAliasT)->DDX_DESCR  := (cTmp)->DDX_DESCR
				(cAliasT)->DDV_DESCB  := (cTmp)->DDV_DESCB
				(cAliasT)->DDX_TPLIB  := (cTmp)->DDX_TPLIB
				(cAliasT)->DDX_NIVEIS := (cTmp)->DDX_NIVEIS
				(cAliasT)->DDY_USUARI := (cTmp)->DDY_USUARI
				(cAliasT)->(MsUnlock())

			EndIf

		Next i

		DbSelectArea(cTmp)
		(cTmp)->(DbSkip())
	EndDo

	(cAliasT)->(DbGoTop())

	If Select(cTmp) > 0
		(cTmp)->(DbCloseArea())
	EndIf

	RestArea(aArea)

Return()
//-------------------------------------------------------------------
/*/{Protheus.doc}Tm026Leg
@descricao	: Legenda Do Mapa De Aprovadores
@author Eduardo Alberti
@since  04/12/2014
@version 11
/*/
//-------------------------------------------------------------------
Function Tm026Leg()

	Local aLegenda  := {}
	Local cTitulo   := STR0012 // "Mapa Aprovadores"

	AADD(aLegenda,{"BR_VERDE"  		, STR0026	})	// "Informado"
	AADD(aLegenda,{"BR_VERMELHO" 	, STR0027	})	// "Sem Aprovador"

	BrwLegenda(cTitulo, STR0028 , aLegenda) // "Legenda"

Return()
