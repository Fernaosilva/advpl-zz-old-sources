#INCLUDE "JURA145.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

Static cDefFiltro := ""

#DEFINE nPGrCli    1
#DEFINE nPClien    2
#DEFINE nPLoja     3
#DEFINE nPCaso     4
#DEFINE nPContr    5
#DEFINE nPDtIni    6
#DEFINE nPDtFim    7
#DEFINE nPTipo     8
#DEFINE nPCobraLan 9
#DEFINE nPCobraTip 10
#DEFINE nPCobraCtr 11 
#DEFINE nPCobraCli 12

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA145
Inclusão de WO - Time Sheets

@author David Gonçalves Fernandes
@since 29/12/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA145(cPreft)
	Local lJura144 := IsInCallStack( "JCall145" )
	
	Private cQueryTmp   := ""
	Private oBrw145     := Nil
	Private lMarcar     := .F.
	Private oTmpTable   := Nil
	Private TABLANC     := ''

	If !lJura144 .And. ExistFunc( "JurFiltrWO" )
		JurFiltrWO("NUE") //Filtro
	Else
		JUR145BrwR()
	EndIf

	//Apaga a Tabela temporária
	If Type( "oTmpTable" ) == "O"
		oTmpTable:Delete()
	EndIf
	
Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} JUR145BrwR
Função para executar um processa para abrir o browse (JUR145Brw)

@param   aFiltros , array , Campos e valores de filtros
@param   lAtualiza, logico, Reabre browse com novos filtros

@author  Bruno Ritter
@since   19/04/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR145BrwR(cPreft, aFiltros, lAtualiza)
Local lRet := .F.

FWMsgRun( ,{|| lRet := JUR145Brw(cPreft, aFiltros, lAtualiza)}, STR0089, STR0090 ) // "Processando" - "Processando a rotina..."

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR145Brw
Função para montar o browse de WO com filtros

@param   aFiltros , array , Campos e valores de filtros
@param   lAtualiza, logico, Reabre browse com novos filtros

@author  Bruno Ritter
@since   18/04/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JUR145Brw(cPreft, aFiltros, lAtualiza)
Local aTemp         := {}
Local aFields       := {}
Local aOrder        := {}
Local aFldsFilt     := {}
Local aStruAdic     := {}
Local aCmpAcBrw     := {}
Local aTitCpoBrw    := {}
Local aCmpNotBrw    := {}
Local bseek         := {||}
Local aRotina       := MenuDef()
Local nRot          := 0
Local lRet          := .T.

Default cPreft      := ''
Default aFiltros    := Array(12)
Default lAtualiza   := .F.

	cQueryTmp := J145QryTmp( aFiltros )

	If lAtualiza
		lRet := J145AtuBrw(cQueryTmp)

	Else
		If !Empty(cPreft) .And. IsInCallStack( 'JURA202' )
			cDefFiltro := "NUE_CPREFT == '" + cPreft + "' "
		EndIf

		aStruAdic  := J145StruAdic()
		aCmpAcBrw  := J145CmpAcBrw()
		aTitCpoBrw := J145TitCpoBrw()
		aCmpNotBrw := J145NotBrw()
		aTemp      := JurCriaTmp(GetNextAlias(), cQueryTmp, "NUE", , aStruAdic, aCmpAcBrw, aCmpNotBrw, , ,aTitCpoBrw)
		oTmpTable  := aTemp[1]
		aFldsFilt  := aTemp[2]
		aOrder     := aTemp[3]
		aFields    := aTemp[4]
		TABLANC    := oTmpTable:GetAlias()

		If (TABLANC)->( Eof() )
			JurMsgErro(STR0081) // "Não foram encontrados dados!"
			lRet := .F.

		Else
			oBrw145 := FWMarkBrowse():New()
			If !IsInCallStack( 'JURA144' ) .And. !IsInCallStack( 'JURA202' )
				oBrw145:SetDescription( STR0007 )
			Else
				oBrw145:SetDescription( STR0012 )
			EndIf
			
			oBrw145:SetAlias( TABLANC )
			oBrw145:SetTemporary( .T. )
			oBrw145:SetFields(aFields)

			oBrw145:oBrowse:SetDBFFilter(.T.)
			oBrw145:oBrowse:SetUseFilter()
			//------------------------------------------------------
			// Precisamos trocar o Seek no tempo de execucao,pois
			// na markBrowse, ele não deixa setar o bloco do seek
			// Assim nao conseguiriamos  colocar a filial da tabela 
			//------------------------------------------------------

			bseek := {|oSeek| MySeek(oSeek,oBrw145:oBrowse)}
			oBrw145:oBrowse:SetIniWindow({||oBrw145:oBrowse:oData:SetSeekAction(bseek)})
			oBrw145:oBrowse:SetSeek(.T.,aOrder) 

			oBrw145:oBrowse:SetFieldFilter(aFldsFilt)
			oBrw145:oBrowse:bOnStartFilter := Nil

			oBrw145:SetMenuDef( 'JURA145' )
			oBrw145:SetLocate()
			oBrw145:SetFilterDefault( cDefFiltro )
			oBrw145:SetFieldMark( 'NUE_OK' )
			oBrw145:bAllMark := { ||  JurMarkALL(oBrw145, TABLANC, 'NUE_OK', lMarcar := !lMarcar ), oBrw145:Refresh()  }
			JurSetLeg( oBrw145, "NUE" )
			JurSetBSize( oBrw145 )
			oBrw145:Activate()
			lRet := .T.
		EndIf
	EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
[n,1] Nome a aparecer no cabecalho
[n,2] Nome da Rotina associada
[n,3] Reservado
[n,4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author Felipe Bonvicini Conti
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina  := {}
Local lJura144 := IsInCallStack( "JCall145" )

aAdd( aRotina, { STR0002, {||JA145View((TABLANC)->REC)}, 0, 2, 0, NIL } ) // "Visualizar"

If !IsInCallStack( 'JURA202' )
	If !lJura144 .And. IsInCallStack( 'JURA145' ) .And. ExistFunc( "JurFiltrWO" )
		aAdd( aRotina, { STR0082, 'JurFiltrWO("NUE", .T.)', 0, 2, 0, NIL } ) // "Filtros"
	EndIf

	aAdd( aRotina, { STR0013, "JA145SET()", 0, 6, 0, NIL } ) // "WO"
EndIf

If IsInCallStack( 'JURA144' ) 
	aAdd( aRotina, { STR0014, "JA145DLG()"      , 0, 6, 0, .T. } ) //  "Alterar lote"
	aAdd( aRotina, { STR0015, "JA145REV()"      , 0, 6, 0, NIL } ) // "Reval. lote"
EndIf

If IsInCallStack( 'JURA202' ) 
	aAdd( aRotina, { STR0014, "JA145DLG()", 0, 6, 0, .T. } ) //  "Alterar lote"
EndIf



Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} J145AtuBrw
Atualiza o browse com o novo filtro.

@param    cQuery , caracter, Query que será usada como filtro

@author   Bruno Ritter
@since    18/04/2018
@version  1.0
/*/
//-------------------------------------------------------------------
Static Function J145AtuBrw(cQuery)
	Local aArea      := GetArea()
	Local cAlsBrw    := oTmpTable:GetAlias()
	Local aStruAdic  := {}
	Local aCmpAcBrw  := {}
	Local aTitCpoBrw := {}
	Local aCmpNotBrw := {}
	Local lEmpty     := .F.
	Local cTmpQry    := GetNextAlias()
	Local lFecha     := .T.
	
	// Executa a query da tabela temporária para verificar se está vazia.
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cTmpQry,.T.,.T.)
	
	lEmpty := (cTmpQry)->( EOF() )
	(cTmpQry)->(dbCloseArea())
	
	If lEmpty
		If !IsBlind()
			JurMsgErro(STR0081) // "Não foram encontrados registros para o filtro indicado!"
			lFecha := .F.
		EndIf
	Else
		oTmpTable:Delete()
		
		aStruAdic  := J145StruAdic()
		aCmpAcBrw  := J145CmpAcBrw()
		aTitCpoBrw := J145TitCpoBrw()
		aCmpNotBrw := J145NotBrw()
		oTmpTable  := JurCriaTmp(cAlsBrw, cQuery, "NUE", ,aStruAdic, aCmpAcBrw, aCmpNotBrw, , ,aTitCpoBrw)[1]
		oBrw145:Refresh(.T.)
	EndIf
	
	RestArea(aArea)

Return lFecha

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Time Sheets dos Profissionais

@author Felipe Bonvicini Conti
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JURA145" )
Local oStructNUE := FWFormStruct( 2, "NUE" )
Local cLojaAuto  :=  SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) //Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)

Iif(cLojaAuto == "1", oStructNUE:RemoveField( "NUE_CLOJA" ), )

JurSetAgrp( 'NUE',, oStructNUE )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA145_NUE", oStructNUE, "NUEMASTER"  )
oView:CreateHorizontalBox( "NUEFIELDS", 100 )
oView:SetOwnerView( "JURA145_NUE", "NUEFIELDS" )

oView:SetDescription( oView:SetDescription( Iif(IsInCallStack('JURA144'),STR0012,STR0007)  ) ) // #"Operações em lote - Time-sheets" ##"Inclusão de WO - Time-Sheets"
oView:EnableControlBar( .T. )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Time Sheets dos Profissionais

@author Felipe Bonvicini Conti
@since 17/06/09
@version 1.0

@obs NUEMASTER - Dados do Time Sheets dos Profissionais
/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStructNUE    := FWFormStruct( 1, "NUE" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA145", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NUEMASTER", NIL, oStructNUE, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados de Time Sheets dos Profissionais"
oModel:GetModel( "NUEMASTER" ):SetDescription( STR0009 ) // "Dados de Time Sheets dos Profissionais"
JurSetRules( oModel, "NUEMASTER",, "NUE",,  )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JA145SET
Envia os Lançamentos para WO: Cria um registro na Tabela de WO, 
vincula os lançamentos ao número do WO e 
atualiza o valor dos lançamentos na tabela WO Caso
                                                                                                             
@param 	cTipo  	Tipo da alteração a ser executada nos time-Sheets

@author David Gonçalves Fernandes
@since 07/12/09
@version 1.0

/*/
//-------------------------------------------------------------------
Function JA145SET()
Local lRet       := .T.
Local aArea      := GetArea()
Local cMarca     := oBrw145:Mark()
Local lInvert    := oBrw145:IsInvert()
Local nCountNUE  := 0
Local cFiltro    := ''
Local cMsg       := ''
Local aOBS       := {}

cFiltro   := oBrw145:FWFilter():GetExprADVPL()

If Empty(cFiltro)
	cFiltro += "(NUE_OK "+Iif(lInvert, "<>", "==" )+" '" + cMarca + "')"
Else
	cFiltro += " .And. (NUE_OK "+Iif(lInvert, "<>", "==" )+" '" + cMarca + "')"
EndIf

cAux := &( '{|| ' + cFiltro + ' }')
(TABLANC)->( dbSetFilter( cAux, cFiltro ) )
(TABLANC)->( dbSetOrder(1) )
(TABLANC)->( dbgotop() )

If (TABLANC)->(EOF())
	JurMsgErro(STR0046) //"Não há dados marcados para execução em lote!"
	lRet := .F.
EndIF
	
If lRet .and. MsgYesNo( STR0053 )  //"Todos os registros marcados serão alterados. Deseja Continuar?"  
	aOBS := JurMotWO('NUF_OBSEMI', STR0007, STR0056 ) 
	If !Empty(aOBS)
		ncountNUE := JAWOLANCTO(1,/*aCampos,*/ aOBS, cFiltro, cDefFiltro, TABLANC)
		cMsg := Alltrim(str(ncountNUE)) + STR0011 //" lançamentos alterados."
		lRet := ncountNUE > 0
	Else
		lRet := .F.
	EndIf
Else
	lRet := .F.
EndIf

cAux := &( "{|| "+cDefFiltro+" }")  //Retorna o Filtro padrão - somente lançamentos ativos...
(TABLANC)->( dbSetFilter( cAux, cDefFiltro ) )

If !Empty(cMsg)
	If JurGetLog()
		AutoGrLog( cMsg )
		JurLogLote() // Mostra o Log da operação
	Else
		JurLogLote() //Descarta o arquivo de log utlizado
		ApMsgInfo( cMsg )
	EndIf
EndIf

If lRet
	JA145ATU()
EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA145DLG()
Monta a tela para Alteração de Time Sheets.
                                                                                                             

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------

Function JA145DLG()
Local cMarca      := oBrw145:Mark()
Local lInvert     := oBrw145:IsInvert()
Local cFilBkpNUE  := ""
Local cFiltro     := oBrw145:FWFilter():GetExprADVPL()
Local aArea       := GetArea()
Local lRet        := .T.
Local nCountNUE   := 0
Local cAlias      := "NUE"
Local cLojaAuto   :=  SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) //Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)
Local oLayer      := FWLayer():new()
Local oMainColl   := Nil
Local nLocLj      := 0
Local cJcaso      := SuperGetMv("MV_JCASO1", .F.,'1')  //1 – Por Cliente; 2 – Independente de cliente
Local oScroll
Local oPanel
Local lSizeScroll := GetScreenRes()[2] <= 800 // Calcula resolução da tela. Se a resolução vertical <= 800, usa o scroll para que a tela não ultrapasse o limite. Se for maior, aumenta o tamanho da tela, não sendo necessário o uso do scroll 

Private oLkUpSA1  := __FWLookUp('SA1NUH')
Private oCliOr    := Nil
Private oDesCli   := Nil
Private oLojaOr   := Nil
Private oCasOr    := Nil
Private oAdv      := Nil
Private oDesAdv   := Nil
Private oAtiv     := Nil
Private oDesAtiv  := Nil
Private oUTR      := Nil
Private oHsR      := Nil
Private oTmpR     := Nil
Private oDataTs   := Nil
Private oRetif    := Nil
Private oDesRet   := Nil
Private oFase     := Nil
Private oDesFas   := Nil
Private oTaref    := Nil
Private oDesTar   := Nil
Private oCobrar   := Nil
Private oRevisado := Nil

Private oChkCli   := Nil
Private oChkAdv   := Nil
Private oChkAtiv  := Nil
Private oChkUtr   := Nil
Private oChkDt    := Nil
Private oChkFas   := Nil
Private oChkRet   := Nil
Private oChkCob   := Nil
Private oChkRev   := Nil
Private oDAtEbi   := Nil

Private oDlg
Private cCliOr    := CriaVar('A1_COD', .F.)
Private cDesCli   := ""
Private cLojaOr   := CriaVar('A1_LOJA', .F.)
Private cCliGrp   := CriaVar('A1_GRPVEN', .F.)
Private cCasoOr   := CriaVar('NUE_CCASO', .F.)
Private cDesCas   := ""
Private cDesAdv   := ""
Private cAtiv     := CriaVar('NUE_CATIVI', .F.)
Private cDesAtiv  := ""
Private nUTR      := CriaVar('NUE_UTR', .F.)
Private cHsR      := Transform(PADL("0", tamSX3('NUE_HORAR')[1], '0'), PesqPict("NUE", "NUE_HORAR"))
Private nTmpR     := CriaVar('NUE_TEMPOR', .F.)
Private dDataTs   := CToD( '  /  /  ' )
Private cRetif    := CriaVar('NUE_CRETIF', .F.)
Private cDesRet   := ""
Private cFase     := CriaVar('NUE_CFASE', .F.)
Private cDesFas   := ""
Private cTaref    := CriaVar('NUE_CTAREF', .F.)
Private cDesTar   := ""                   
Private cSigla    := CriaVar('NUE_SIGLA2', .F.)
Private cAtvEbi   := CriaVar('NUE_CTAREB', .F.)
Private cDAtEbi   := ""
Private cCobrar   := CriaVar('NUE_COBRAR', .F.)
Private cRevisado := CriaVar('NUE_REVISA', .F.)


Private lChkCli   := .F.
Private lChkAdv   := .F.
Private lChkAtiv  := .F.
Private lChkUtr   := .F.
Private lChkDt    := .F.
Private lChkFas   := .F.

Private lChkRet   := .F.
Private lChkCob   := .F.
Private lChkRev   := .F.


If Empty(cFiltro)
	cFiltro += "(NUE_OK "+Iif(lInvert, "<>", "==" )+" '" + cMarca + "')" + " .AND. (NUE_FILIAL = '" + xFilial( "NUE" ) + "')"
Else
	cFiltro += " .And. (NUE_OK "+Iif(lInvert, "<>", "==" )+" '" + cMarca + "')" + " .AND. (NUE_FILIAL = '" + xFilial( "NUE" ) + "')"
EndIf
cFilBkpNUE  := (TABLANC)->( dbFilter() )
cAux := &( '{|| ' + cFiltro + ' }')
(TABLANC)->( dbSetFilter( cAux, cFiltro ) )
(TABLANC)->( dbSetOrder(1) )
(TABLANC)->( dbgotop() )

If (TABLANC)->(EOF())
	JurMsgErro(STR0046) //"Não há dados marcados para execução em lote!"
	lRet := .F.
EndIF

If lRet

	If GetMv("MV_JLOJAUT", .T.) .And. FindFunction("JurTrgGCLC") // Proteção 12.1.19
		DEFINE MSDIALOG oDlg TITLE STR0016 FROM 0,0 TO IIf(lSizeScroll,580,680),520 PIXEL //"Alteração de Time Sheets em lote"

		// Cria objeto Scroll
		oScroll := TScrollArea():New(oDlg,01,01,580,520)
		oScroll:Align := CONTROL_ALIGN_ALLCLIENT
		
		// Cria painel
		@ 000,000 MSPANEL oPanel OF oScroll SIZE 280,310
		
		oLayer:init(oPanel,.F.) //Inicializa o FWLayer com a janela que ele pertencera e se sera exibido o botao de fechar
		oLayer:addCollumn("MainColl",100,.F.) //Cria as colunas do Layer
		oMainColl := oLayer:GetColPanel( 'MainColl' )
	
		// Define objeto painel como filho do scroll
		oScroll:SetFrame( oPanel )
	
		// "Ativar"//
		oChkCli := TJurCheckBox():New(015, 005, "",  {|| }, oMainColl, 08, 08, ,{|| } , , , , , , .T., , , )
		oChkCli:SetCheck(lChkCli)
		oChkCli:bChange := {|| lChkCli := oChkCli:Checked(),;
		                    JurChkCli(@oCliOr, @cCliOr, @oLojaOr, @cLojaOr, @oDesCli, @cDesCli, @oCasoOr, @cCasoOr, @oDesCas, @cDesCas, lChkCli),;
		                    J145VLDCLI()}
	
		// "Cód Cliente" //
		oCliOr := TJurPnlCampo():New(005,015,060,022,oMainColl, AllTrim(RetTitle("NUE_CCLIEN")) ,("A1_COD"),{|| },{|| },,,,'SA1NUH')
		oCliOr:SetValid({||J145VLDCLI("CLI") })
		oCliOr:SetWhen({||lChkCli})
	
		// "lOJA" //
		oLojaOr := TJurPnlCampo():New(005,085,030,022,oMainColl, "" ,("A1_LOJA"),{|| },{|| },,,)
		oLojaOr:SetValid({|| J145VLDCLI("LOJ") })
		oLojaOr:SetWhen({||lChkCli})
		If (cLojaAuto == "1")
			oLojaOr:Hide()
			nLocLj := 45
		EndIf
	
		// "NOME CLIENTE" //
		oDesCli := TJurPnlCampo():New(005,130-nLocLj,120+nLocLj,022,oMainColl, AllTrim(RetTitle("NUE_DCLIEN")) ,("A1_NOME"),{|| },{|| },,,)
		oDesCli:SetWhen({||.F.})
	
		//----------------
	
		// "CÓD CASO" //
		oCasoOr := TJurPnlCampo():New(030,015,060,022,oMainColl, AllTrim(RetTitle("NUE_CCASO")) ,("NUE_CCASO"),{|| },{|| },,,,'NVEORI')
		oCasoOr:SetValid({|| JurTrgGCLC(,, @oCliOr, @cCliOr, @oLojaOr, @cLojaOr, @oCasoOr, @cCasoOr, "CAS",;
		                                ,,@oDesCli, @cDesCli, @oDesCas, @cDesCas, "NVE_LANTS") })
		oCasoOr:SetWhen({||lChkCli .AND. ((cJcaso == "1" .AND. !Empty(cLojaOr)) .OR. cJcaso == "2")})
	
		// "TÍTULO CASO" //
		oDesCas := TJurPnlCampo():New(030,085,165,022,oMainColl, AllTrim(RetTitle("NUE_DCASO")) ,("NUE_DCASO"),{|| },{|| },,,)
		oDesCas:SetWhen({||.F.})

		//-----------------

		// "Ativar" //
		oChkAdv := TJurCheckBox():New(065, 005, "",  {|| }, oMainColl, 08, 08, ,{|| } , , , , , , .T., , , )
		oChkAdv:SetCheck(lChkAdv)
		oChkAdv:bChange := {||lChkAdv := oChkAdv:Checked(), JurValAdv(@cSigla,@oAdv,@cDesAdv,@oDesAdv)}
	
		// "Sigla Adv." //
		oAdv := TJurPnlCampo():New(055,015,060,022,oMainColl, AllTrim(RetTitle("NUE_SIGLA2")) ,("NUE_SIGLA2"),{|| },{|| },,,,'RD0ATV')
		oAdv:SetValid({|| JurDesAdv(cSigla, @cDesAdv, @oDesAdv)})
		oAdv:SetWhen({||lChkAdv})
		oAdv:SetChange ({|| cSigla := oAdv:GetValue(), oDesAdv:SetValue(Posicione('RD0',9,xFilial('RD0')+Alltrim(cSigla),'RD0_NOME')) })
	
		// "Nome Adv." //
		oDesAdv := TJurPnlCampo():New(055,085,165,022,oMainColl, AllTrim(RetTitle("NUE_DPART2")) ,("NUE_DPART2"),{|| },{|| },,,,)
		oDesAdv:SetWhen({||.F.})
		oDesAdv:SetChange ({|| cDesAdv := oDesAdv:GetValue()})
	
		//-----------------

		// "Ativar" //
		oChkAtiv := TJurCheckBox():New(090, 005, "",  {|| }, oMainColl, 08, 08, ,{|| } , , , , , , .T., , , )
		oChkAtiv:SetCheck(lChkAtiv)
		oChkAtiv:bChange := {||lChkAtiv := oChkAtiv:Checked(), ValAtiv()}
	
	
		// "Cód Ativi" //
		oAtiv := TJurPnlCampo():New(080,015,060,022,oMainColl, AllTrim(RetTitle("NUE_CATIVI")) ,("NUE_CATIVI"),{|| },{|| },,,,'NRC')
		oAtiv:SetValid({|| DesAtiv() })
		oAtiv:SetWhen({||lChkAtiv})
		oAtiv:SetChange ({|| cAtiv := oAtiv:GetValue(),;
		                     oDesAtiv:SetValue(JurGetDados('NRC',1,xFilial('NRC')+Alltrim(cAtiv),'NRC_DESC'))})
	
		// "Desc Ativi" //
		oDesAtiv := TJurPnlCampo():New(080,085,165,022,oMainColl, AllTrim(RetTitle("NUE_DATIVI")) ,("NUE_DATIVI"),{|| },{|| },,,,)
		oDesAtiv:SetWhen({||.F.})
		oDesAtiv:SetChange ({|| cDesAtiv := oDesAtiv:GetValue()})
	
		//-----------------
	
		// "Ativar" //
		oChkUtr := TJurCheckBox():New(115, 005, "",  {|| }, oMainColl, 08, 08, ,{|| } , , , , , , .T., , , )
		oChkUtr:SetCheck(lChkUtr)
		oChkUtr:bChange := {||lChkUtr := oChkUtr:Checked(), ValUtr()}
	
		// "UT Revis." //
		oUTR := TJurPnlCampo():New(105,015,060,022,oMainColl, AllTrim(RetTitle("NUE_UTR")) ,("NUE_UTR"),{|| },{|| },,,,)
		oUTR:SetValid({|| (J145VlUT() .Or. Empty(nUTR)) })
		oUTR:SetWhen({|| (J145WCPO('UTR') .and. lChkUtr) })
		oUTR:SetChange ({|| nUTR := oUTR:GetValue()})
	
		// "HH:MM Rev" //
		oHsR := TJurPnlCampo():New(105,085,060,022,oMainColl, AllTrim(RetTitle("NUE_HORAR")) ,("NUE_HORAR"),{|| },{|| },,,,)
		oHsR:SetValid({|| (J145VlHS() .Or. Empty(cHsR)) })
		oHsR:SetWhen({|| (J145WCPO('HORAR') .and. lChkUtr) })
		oHsR:SetChange ({|| cHsR := oHsR:GetValue()})
		oHsR:SetValue(cHsR)
	
		// "Hora F Rev" //
		oTmpR := TJurPnlCampo():New(105,155,060,022,oMainColl, AllTrim(RetTitle("NUE_TEMPOR")) ,("NUE_TEMPOR"),{|| },{|| },,,,)
		oTmpR:SetValid({|| (J145VlTP() .Or. Empty(nTmpR)) })
		oTmpR:SetWhen({|| (J145WCPO('TEMPOR') .and. lChkUtr) })
		oTmpR:SetChange ({|| nTmpR := oTmpR:GetValue()})
	
		//-----------------
	
		// "Ativar" //
		oChkDt := TJurCheckBox():New(140, 005, "",  {|| }, oMainColl, 08, 08, ,{|| } , , , , , , .T., , , )
		oChkDt:SetCheck(lChkDt)
		oChkDt:bChange := {||lChkDt := oChkDt:Checked(), ValDt()}
	
		// "Nova Data" //
		oDataTs := TJurPnlCampo():New(130,015,060,022,oMainColl, STR0029 ,("NUE_DATATS"),{|| },{|| },,,,)
		oDataTs:SetValid({|| ValDt() })
		oDataTs:SetWhen({|| lChkDt })
		oDataTs:SetChange ({|| dDataTs := oDataTs:GetValue()})
	
		//--------------------

		// "Ativar" //
		oChkRet := TJurCheckBox():New(165, 005, "",  {|| }, oMainColl, 08, 08, ,{|| } , , , , , , .T., , , )
		oChkRet:SetCheck(lChkDt)
		oChkRet:bChange := {||lChkRet := oChkRet:Checked(), ValRet()}
	
		// "Cód Retifica" //
		oRetif := TJurPnlCampo():New(155,015,060,022,oMainColl, AllTrim(RetTitle("NUE_CRETIF")) ,("NUE_CRETIF"),{|| },{|| },,,,'NSB')
		oRetif:SetValid({|| DesRet() })
		oRetif:SetWhen({|| lChkRet })
		oRetif:SetChange ({|| cRetif := oRetif:GetValue(),;
		                      oDesRet:SetValue(JurGetDados("NSB",1,xFilial("NSB")+cRetif,"NSB_DESC")) })
	
		// "Des Retifica" //
		oDesRet := TJurPnlCampo():New(155,085,165,022,oMainColl, AllTrim(RetTitle("NUE_DRETIF")) ,("NUE_DRETIF"),{|| },{|| },,,,)
		oDesRet:SetWhen({|| .F. })
		oDesRet:SetChange ({|| cDesRet := oDesRet:GetValue()})
	
		//--------------------

		// "Ativar" //
		oChkFas := TJurCheckBox():New(190, 005, "",  {|| }, oMainColl, 08, 08, ,{|| } , , , , , , .T., , , )
		oChkFas:SetCheck(lChkFas)
		oChkFas:bChange := {||lChkFas := oChkFas:Checked(), ValFas()}
	
		// "Cód Fase" //
		oFase := TJurPnlCampo():New(180,015,060,022,oMainColl, AllTrim(RetTitle("NUE_CFASE")) ,("NUE_CFASE"),{|| },{|| },,,,'NRY')
		oFase:SetValid({|| ValFas() })
		oFase:SetWhen({|| JAUSAEBILL(cCliOr,cLojaOr).and. lChkFas })
		oFase:SetChange ({|| (cFase := oFase:GetValue(), DesFas()) })
	
		// "Desc Fase" //
		oDesFas := TJurPnlCampo():New(180,085,165,022,oMainColl, AllTrim(RetTitle("NUE_DFASE")) ,("NUE_DFASE"),{|| },{|| },,,,)
		oDesFas:SetWhen({|| .F. })
		oDesFas:SetChange ({|| cDesFas := oDesFas:GetValue()})
	
		//-------------------

		// "Cód Tarefa" //
		oTaref := TJurPnlCampo():New(205,015,060,022,oMainColl, AllTrim(RetTitle("NUE_CTAREF")) ,("NUE_CTAREF"),{|| },{|| },,,,'NRZ')
		oTaref:SetValid({|| ValTar() })
		oTaref:SetWhen({|| (JAUSAEBILL(cCliOr,cLojaOr).and. lChkFas .and. !Empty(cFase)) })
		oTaref:SetChange ({|| (cTaref := oTaref:GetValue(), DesTar()) })
	
		// "Desc Tarefa" //
		oDesTar := TJurPnlCampo():New(205,085,165,022,oMainColl, AllTrim(RetTitle("NUE_DFASE")) ,("NUE_DFASE"),{|| },{|| },,,,)
		oDesTar:SetWhen({|| .F. })
		oDesTar:SetChange ({|| cDesTar := oDesTar:GetValue()})
	
		//-------------------

		// "Cod Ativ Ebi" //
		oAtvEbi := TJurPnlCampo():New(230,015,060,022,oMainColl, AllTrim(RetTitle("NUE_CTAREB")) ,("NUE_CTAREB"),{|| },{|| },,,,'NS0')
		oAtvEbi:SetValid({|| ValAtvEb() })
		oAtvEbi:SetWhen({|| JAUSAEBILL(cCliOr,cLojaOr) .AND. lChkFas .AND. !Empty(cDesTar) })
		oAtvEbi:SetChange ({|| (cAtvEbi := oAtvEbi:GetValue(), DesFasEbi()) })
	
		// "Des Ativ Ebi" //
		oDAtEbi := TJurPnlCampo():New(230,085,165,022,oMainColl, AllTrim(RetTitle("NUE_DTAREB")) ,("NUE_DTAREB"),{|| },{|| },,,,)
		oDAtEbi:SetWhen({|| .F. })
		oDAtEbi:SetChange ({|| cDAtEbi := oDAtEbi:GetValue()})
	
		//--------------------
	
		// "Ativar" //
		oChkCob := TJurCheckBox():New(265, 005, "",  {|| }, oMainColl, 08, 08, ,{|| } , , , , , , .T., , , )
		oChkCob:SetCheck(lChkDt)
		oChkCob:bChange := {||lChkCob := oChkCob:Checked(), ValCob()}
	
		// "Cobrar?" //
		oCobrar := TJurPnlCampo():New(255,015,060,025,oMainColl, AllTrim(RetTitle("NUE_COBRAR")) ,("NUE_COBRAR"),{|| },{|| },,,,)
		oCobrar:SetValid({|| ValCob() })
		oCobrar:SetWhen({|| lChkCob })
		oCobrar:SetChange ({|| cCobrar := oCobrar:GetValue()})
		
		//--------------------

		// "Ativar" //
		oChkRev := TJurCheckBox():New(290, 005, "",  {|| }, oMainColl, 08, 08, ,{|| } , , , , , , .T., , , )
		oChkRev:SetCheck(lChkDt)
		oChkRev:bChange := {||lChkRev := oChkRev:Checked(), ValRev()}
	
		// "Revisado?" //
		oRevisado := TJurPnlCampo():New(280,015,060,025,oMainColl, AllTrim(RetTitle("NUE_REVISA")) ,("NUE_REVISA"),{|| },{|| },,,,)
		oRevisado:SetValid({|| ValRev() })
		oRevisado:SetWhen({|| lChkRev })
		oRevisado:SetChange ({|| cRevisado := oRevisado:GetValue()})
	
		//--------------------
	
		ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar;
					(oDlg,;
					{|| IIf(JA145ALT(),oDlg:End(),Nil)},;
					{|| oDlg:End() },; //"Sair"
					, /*aButtons*/,/*nRecno*/,/*cAlias*/, .F., .F.,.F.,.T.,.F. )

	Else // 12.1.17
		DEFINE MSDIALOG oDlg TITLE STR0016 FROM 0,0 TO 580,500 PIXEL //"Alteração de Time Sheets em lote"
		
		oLkUpSA1:SetRetFunc( { |x,y| LRetSA1(x, y, @cCliOr, @cLojaOr   ) } )
		
		// y    x
		@ 015, 005 CheckBox oChkCli Var lChkCli Size 008, 008 Pixel Of oDlg; //"Ativar"
		On Change JurValCli(cAlias)
		@ 005, 015 Say AllTrim(RetTitle("NUE_CCLIEN")) Size 030,008 PIXEL OF oDlg	//"Cód Cliente"
		@ 015, 015 MsGet oCliOr Var cCliOr Size 060, 009 Pixel Of oDlg F3 'SA1NUH';
		Valid Iif(!Empty(cCliOr), JurDesCli(cAlias),.T.) When lChkCli HasButton
		oCliOr:bF3 := {|a,b,c| Iif(oLkUpSA1:Activate(cCliOr+cLojaOr),;
		(oLkUpSA1:ExecuteReturn(oCliOr),oCliOr:lModified := .T.,oLojaOr:lModified := .T.,oLojaOr:Refresh(),JurDesCli(cAlias) ),Nil), oLkUpSA1:DeActivate()}
	
		@ 005,085 Say AllTrim(RetTitle("NUE_CLOJA")) Size 030,008 PIXEL OF oDlg	//"Cód Loja"
		@ 015,085 MsGet oLojaOr Var cLojaOr Size 020,009 PIXEL OF oDlg;
		Valid Iif(!Empty(cLojaOr), JurDesCli(cAlias),.T.) When lChkCli HasButton
		oLojaOr:bChange := {||JurDesCli(cAlias)}
	
		@ 005,120 Say AllTrim(RetTitle("NUE_DCLIEN")) Size 120,008 PIXEL OF oDlg	//"Nome cliente"
		@ 015,120 MsGet oDesCli Var cDesCli When .F. Size 120,009 PIXEL OF oDlg HasButton
		//----------------
	
		@ 030,015 Say AllTrim(RetTitle("NUE_CCASO")) Size 030,008 PIXEL OF oDlg	//"Cód Caso"
		@ 040,015 MsGet oCasoOr Var cCasoOr F3 "NVEORI" Size 060,009 PIXEL OF oDlg Valid JurVlTra(cAlias).And.J145IsEbil(); 
		When lChkCli HasButton
	
		@ 030,085 Say AllTrim(RetTitle("NUE_DCASO")) Size 120,008 PIXEL OF oDlg	//"Título Caso"
		@ 040,085 MsGet oDesCas Var cDesCas When .F. Size 155,009 PIXEL OF oDlg HasButton
		//-----------------
		@ 065,005 CheckBox oChkAdv Var lChkAdv Size 008, 008 Pixel Of oDlg; //"Ativar"
		On Change JurValAdv(cAlias)
		@ 055,015 Say AllTrim(RetTitle("NUE_SIGLA2")) Size 030,008  PIXEL OF oDlg  //"Sigla Adv."
		@ 065,015 MsGet oAdv Var cSigla F3 'RD0ATV' Size 060,009 PIXEL OF oDlg Valid (Iif(!Empty(cSigla),JurDesAdv(),.T.)) ;
		When lChkAdv HasButton
	
		@ 055,085 Say AllTrim(RetTitle("NUE_DPART2")) Size 120,008 PIXEL OF oDlg	//"Nome Adv."
		@ 065,085 MsGet oDesAdv Var cDesAdv When .F. Size 130,009 PIXEL OF oDlg HasButton
	
	
		//-----------------
		@ 090,005 CheckBox oChkAtiv Var lChkAtiv Size 008, 008 Pixel Of oDlg; //"Ativar"
		On Change ValAtiv()
		@ 080,015 Say AllTrim(RetTitle("NUE_CATIVI")) Size 030,008  PIXEL OF oDlg //"Cód Ativi"
		@ 090,015 MsGet oAtiv Var cAtiv F3 'NRC' Size 060,009 PIXEL OF oDlg Valid (Iif(!Empty(cAtiv),DesAtiv(),.T.)) ;
		.and. lChkAtiv  When lChkAtiv HasButton
	
		@ 080,085 Say AllTrim(RetTitle("NUE_DATIVI")) Size 120,008 PIXEL OF oDlg	//"Desc Ativi"
		@ 090,085 MsGet oDesAtiv Var cDesAtiv When .F. Size 130,009 PIXEL OF oDlg HasButton
	
		//-----------------
	
		@ 115,005 CheckBox oChkUtr Var lChkUtr Size 008, 008 Pixel Of oDlg; //"Ativar"
		On Change ValUtr()
		@ 105, 015 Say AllTrim(RetTitle("NUE_UTR")) Size 030,008 PIXEL OF oDlg	//"UT Revis."
		@ 115, 015 MsGet oUTR Var nUTR Size 060, 009 Picture '@E 999.99999999' Pixel Of oDlg Valid (J145VlUT() .Or. Empty(nUTR)) ;
	 	When J145WCPO('UTR') .and. lChkUtr HasButton
	
		@ 105, 085 Say AllTrim(RetTitle("NUE_HORAR")) Size 030,008 PIXEL OF oDlg	//"HH:MM Rev"
		@ 115, 085 MsGet oHsR Var cHsR Size 060, 009 Picture (PesqPict("NUE","NUE_HORAR")) Pixel Of oDlg Valid (J145VlHS() .Or. Empty(cHsR));
		When J145WCPO('HORAR') .and. lChkUtr HasButton
	
		@ 105, 155 Say AllTrim(RetTitle("NUE_TEMPOR")) Size 030,008 PIXEL OF oDlg	//"Hora F Rev"
		@ 115, 155 MsGet oTmpR Var nTmpR Size 060, 009 Picture '@E 999.99999999' Pixel Of oDlg Valid  (J145VlTP() .Or. Empty(nTmpR))  ;
		When J145WCPO('TEMPOR') .and. lChkUtr HasButton
		//-----------------
	
		@ 140,005 CheckBox oChkDt Var lChkDt Size 008, 008 Pixel Of oDlg; //"Ativar"
		On Change ValDt()
		@ 130,015 Say STR0029 Size 060,008 PIXEL OF oDlg	//"Nova Data"
		@ 140,015 MsGet oDataTs Var dDataTs Valid IIf(Empty( dDataTs ), ValDt(), .T.) When lChkDt Size 060,009 PIXEL OF oDlg HasButton
	
		//--------------------
		@ 165,005 CheckBox oChkRet Var lChkRet Size 008, 008 Pixel Of oDlg; //"Ativar"
		On Change ValRet()                                                         //
		@ 155,015 Say AllTrim(RetTitle("NUE_CRETIF")) Size 060,008 PIXEL OF oDlg	//"Cód Retifica"
		@ 165,015 MsGet oRetif  Var cRetif F3 'NSB' Valid (Iif(!Empty(cRetif) ,DesRet(),.T.)) ;
		When lChkRet  Size 060,009 PIXEL OF oDlg HasButton
	
		@ 155,085 Say AllTrim(RetTitle("NUE_DRETIF")) Size 120,008 PIXEL OF oDlg	//"Des Retifica"
		@ 165,085 MsGet oDesRet Var cDesRet When .F. Size 130,009 PIXEL OF oDlg HasButton
	
		//--------------------
		@ 190,005 CheckBox oChkFas Var lChkFas Size 008, 008 Pixel Of oDlg; //"Ativar"
		On Change ValFas()
		@ 180,015 Say AllTrim(RetTitle( "NUE_CFASE")) Size 060,008 PIXEL OF oDlg	//"Cód Fase"
		@ 190,015 MsGet oFase  Var cFase F3 'NRY' Valid ValFas();
		on Change DesFas(); 
		When (JAUSAEBILL(cCliOr,cLojaOr).and. lChkFas)  Size 060,009 PIXEL OF oDlg HasButton
	
		@ 180,085 Say AllTrim(RetTitle( "NUE_DFASE")) Size 120,008 PIXEL OF oDlg	//"Desc Fase"
		@ 190,085 MsGet oDesFas Var cDesFas When .F. Size 130,009 PIXEL OF oDlg HasButton
	
		//-------------------
		@ 205,015 Say AllTrim(RetTitle( "NUE_CTAREF")) Size 060,008 PIXEL OF oDlg	//"Cód Tarefa"
		@ 215,015 MsGet oTaref  Var cTaref F3 'NRZ' Valid ValTar();
		on Change DesTar();
		When (JAUSAEBILL(cCliOr,cLojaOr) .and. lChkFas .and. !Empty(cFase)) Size 060,009 PIXEL OF oDlg HasButton
	
		@ 205,085 Say AllTrim(RetTitle( "NUE_DTAREF")) Size 120,008 PIXEL OF oDlg	//"Desc Tarefa"
		@ 215,085 MsGet oDesTar Var cDesTar;
		When .F. Size 130,009 PIXEL OF oDlg HasButton
	
	
		//-------------------
		@ 230,015 Say AllTrim(RetTitle("NUE_CTAREB")) Size 060,008 PIXEL OF oDlg	//"Cod Ativ Ebi"
		@ 240,015 MsGet oAtvEbi  Var cAtvEbi F3 'NS0' Valid ValAtvEb();
		on Change DesFasEbi();
		When (JAUSAEBILL(cCliOr,cLojaOr)) .and. lChkFas Size 060,009 PIXEL OF oDlg HasButton
	
		@ 230,085 Say AllTrim(RetTitle("NUE_DTAREB")) Size 120,008 PIXEL OF oDlg	//"Des Ativ Ebi"
		@ 240,085 MsGet oDAtEbi Var cDAtEbi;
		When .F. Size 130,009 PIXEL OF oDlg HasButton
		//-------------------
	
	
		//y  x -------------
		@ 270,150 Button STR0037 Size 037,012 PIXEL OF oDlg;  //-- "Alterar"
		Action {|| IIf(JA145ALT(),oDlg:End(),Nil)}
		@ 270,200 Button STR0038 Size 037,012 PIXEL OF oDlg Action oDlg:End() //"Sair"
		
		ACTIVATE MSDIALOG oDlg CENTERED
	EndIf
EndIf

If Empty(cFilBkpNUE)
	(TABLANC)->( dbClearFilter() )
Else
	cAux := &( "{|| "+cFilBkpNUE+" }")  //Retorna o Filtro padrão - somente lançamentos ativos...
	(TABLANC)->( dbSetFilter( cAux, cFilBkpNUE ) )
EndIF
	RestArea( aArea )
	
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} DesAtiv()
Função para carregar a descrição do Atividade.
                                                                                                             

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function DesAtiv()
Local lRet := .T.
Local aArea    := GetArea()
Local aAreaNRC := NRC->(GetArea())

	If !Empty(cAtiv)
		NRC->(DbSetOrder(1))
		If NRC->(Dbseek(xFilial('NRC') + cAtiv))
			cDesAtiv := JurGetDados('NRC',1,xFilial('NRC')+Alltrim(cAtiv),'NRC_DESC')
		Else
			cAtiv := CriaVar('NRC_COD',.F.)
			oAtiv:SetValue(CriaVar('NRC_COD',.F.))
			cDesAtiv := ""
			oDesAtiv:Disable()
			ApMsgStop(STR0064) //"Atividade inválida."
		EndIf
	Else
		cDesAtiv := ""
		oDesAtiv:Disable()
	EndIf
	RestArea(aAreaNRC)
	RestArea(aArea)
	
	oDesAtiv:SetValue(cDesAtiv)

Return (lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} DesRet()
Função para carregar a descrição da Retificação.

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function DesRet()
Local lRet     := .T.
Local aArea    := GetArea()
Local aAreaNSB := NSB->(GetArea())

If !Empty(cRetif)
	NSB->(DbSetOrder(1))
	If NSB->(Dbseek(xFilial('NSB') + cRetif))
		cDesRet := JurGetDados("NSB",1,xFilial("NSB")+cRetif,"NSB_DESC")
		
	Else
		cRetif := CriaVar('NSB_COD',.F.)
		cDesRet := ""
		oDesRet:Disable()
		ApMsgStop(STR0065) //"Retificação de Time Sheet inválida." 
	EndIf
Else
	cDesRet := ""
	oDesRet:Disable()
EndIf

oRetif:SetValue(cRetif)
oDesRet:SetValue(cDesRet)

RestArea(aAreaNSB)
RestArea(aArea)

Return (lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} DesFas()
Função para carregar a descrição da Fase.
                                                                                                             

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function DesFas()
Local lRet := .T.  
If !Empty(cFase)	
	cDesFas := JurGetDados("NRY",5,XFILIAL("NRY")+cFase,"NRY_DESC")
Else
	cDesFas := ""
	oDesFas:Disable()
EndIf
oDesFas:SetValue(cDesFas)

Return (lRet) 


//-------------------------------------------------------------------
/*/{Protheus.doc} DesFas()
Função para carregar a descrição da Fase.
                                                                                                             

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function DesFasEbi()
Local lRet := .T.
Local cEmp := ""
Local cDoc := ""
  
If !Empty(cAtvEbi)
	cEmp   	:= JurGetDados("NUH",1,xFilial("NUH") + cCliOr + clojaOr, "NUH_CEMP") 
	cDoc   	:= JurGetDados("NRX",1,xFilial("NRX") + cEmp, "NRX_CDOC")
	cDAtEbi := JurGetDados("NS0",2,xFilial("NS0") + cDoc + cAtvEbi, "NS0_DESC")
	oDAtEbi:SetValue(cDAtEbi)
Else
	cDAtEbi := ""
	oDAtEbi:Disable()
	oDAtEbi:SetValue(cDAtEbi)
EndIf
Return (lRet) 


//-------------------------------------------------------------------
/*/{Protheus.doc} DesTar()
Função para carregar a descrição da Tarefa.

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DesTar()
Local lRet := .T.  
Local cEmp := ""
Local cDoc := ""

If !Empty(cTaref)
	
	cEmp   := JurGetDados("NUH",1,xFilial("NUH")+cClior+cLojaOr,"NUH_CEMP")
	cDoc   := JurGetDados("NRX",1,xFilial("NRX")+cEmp,"NRX_CDOC")
	
	NRY->( dbSetOrder( 1 ) )
	If NRY->( dbSeek( xFilial('NRY') + cDoc ) )
		
		While !NRY->( EOF() ) .AND. NRY->NRY_CDOC == cDoc
			If AllTrim(NRY->NRY_CFASE) == AllTrim(cFase)
				cCodEbi := NRY->NRY_COD
				Exit
			Else
				cCodEbi := ''
			EndIf
			NRY->( dbSkip() )
		End
	EndIf
	
	cDesTar := JurGetDados("NRZ",2,XFILIAL("NRZ")+cDoc+cCodEbi+cTaref,"NRZ_DESC")
	oDesTar:SetValue(cDesTar)
	
Else
	cDesTar := ""
	oDesTar:Disable()
	oDesTar:SetValue(cDesTar)

	cAtvEbi := CriaVar('NUE_CTAREB', .F.)
	oAtvEbi:SetValue(cAtvEbi)

	cDAtEbi := ""
	oDAtEbi:SetValue(cDAtEbi)
EndIf

Return (lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} J145IsEbil()
Função habilitar/ Desabilitar o preenchimento ebilling conforme o cliente 

@Return lRet  - Sempre retornará .T.

@author Ricardo Ferreira Neves
@since 16/04/16
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function J145IsEbil()
Local lRet := .T.
If !Empty(cCliOr) .or. !Empty(cLojaOr) .or. !Empty(cCasoOr)
	If JAUSAEBILL(cCliOr,cLojaOr)
		lChkFas := .T.
		oChkFas:Refresh()
		oFase:Enable()
		oFase:Refresh()
	Else
		lChkFas := .F.
		oChkFas:Refresh()
		cFase   := CriaVar('NUE_CFASE',.F.)
		oFase:Enable()
		oFase:Refresh()
		DesFas()
		cTaref := CriaVar('NUE_CTAREF',.F.)
		oTaref:Disable()
		oTaref:Refresh()
		DesTar()
		cAtvEbi := CriaVar('NUE_CTAREB',.F.)
		oAtvEbi:Disable()
		oAtvEbi:Refresh()
		DesFasEbi()
	EndIf
EndIf
Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} ValFas()
Função habilitar/ Desabilitar o Fase da alteração de TS em lote
                                                                                                             
@Return lRet  - Sempre retornará .T.

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0
/*/
//-------------------------------------------------------------------  
Static Function ValFas()
Local lRet := .T.
If !Empty(cCliOr) .or. !Empty(cLojaOr) .or. !Empty(cCasoOr)
	If JAUSAEBILL(cCliOr,cLojaOr)
		If lChkFas
			oFase:Enable()
			oFase:Refresh()
			If !Empty(cFase)
				If !(lRet := JAEBILLCPO(cCliOr, cLojaOr, cFase, ))
					cTaref  := CriaVar('NUE_CTAREF',.F.)
					oTaref:Disable()
					oTaref:SetValue(cTaref)
				EndIf
			Else
				cTaref  := CriaVar('NUE_CTAREF',.F.)
				oTaref:Disable()
				oTaref:SetValue(cTaref)
			EndIf
			DesFas()
			ValTar()
		Else
			cFase  := CriaVar('NUE_CFASE',.F.)
			oFase:Disable()
			oFase:SetValue(cFase)
			ValTar()
			ValAtvEb()
		EndIf
	Else
		JurMsgErro(STR0052) //"O campo não pode ser alterado pois o Cliente não é EBilling!"
		cFase  := CriaVar('NUE_CFASE',.F.)
		oFase:Disable()
		oFase:SetValue(cFase)
		lChkFas := .F.
		oChkFas:SetCheck(lChkFas)
		ValTar()
		ValAtvEb()
	EndIf
Else
	JurMsgErro(STR0039) //"Para alterar esse campo é necessário informar cliente e loja e caso!"
	cFase	  := CriaVar('NUE_CFASE',.F.)
	oFase:Disable()
	oFase:SetValue(cFase)
	lChkFas := .F.
	oChkFas:SetCheck(lChkFas)
	ValTar()
	ValAtvEb()
EndIf

DesFas()

Return (lret)

//-------------------------------------------------------------------
/*/{Protheus.doc} ValAtvEb()
Função habilitar/ Desabilitar o Fase Ebilling da alteração de TS em lote
                                                                                                             
@Return lRet  - Sempre retornará .T.

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0
/*/
//-------------------------------------------------------------------  
Static Function ValAtvEb()
Local lRet := .T.
If !Empty(cCliOr) .or. !Empty(cLojaOr) .or. !Empty(cCasoOr)
	If JAUSAEBILL(cCliOr,cLojaOr)
		If lChkFas
			oAtvEbi:Enable()
			oAtvEbi:Refresh()
			If !Empty(cAtvEbi)
				lRet := JAEBILLCPO(cCliOr, cLojaOr, , ,cAtvEbi )
			EndIf
			DesFasEbi()
		Else
			cAtvEbi	  := CriaVar('NUE_CTAREB',.F.)
			DesFasEbi()
			oAtvEbi:Disable()
			oAtvEbi:SetValue(cAtvEbi)
		EndIf
	Else
		cAtvEbi	  := CriaVar('NUE_CTAREB',.F.)
		DesFasEbi()
		oAtvEbi:Disable()
		oAtvEbi:SetValue(cAtvEbi)
	EndIf
Else
	cAtvEbi	  := CriaVar('NUE_CTAREB',.F.)
	DesFasEbi()
	oAtvEbi:Disable()
	oAtvEbi:SetValue(cAtvEbi)
EndIf
Return (lret)


//-------------------------------------------------------------------
/*/{Protheus.doc} ValTar()
Função habilitar/ Desabilitar o Tarefa da alteração de TS em lote
                                                                                                             
@Return lRet  - Sempre retornará .T.

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------  

Static Function ValTar()
Local lRet := .T.
If lChkFas
	If !Empty(cFase)
		oTaref:Enable()
		oTaref:Refresh()
		If !Empty(cFase) .And. !Empty(cTaref)
			lRet := JAEBILLCPO(cCliOr, cLojaOr, cFase, cTaref)
		EndIf
		DesTar()
	Else
		cTaref := CriaVar('NUE_CTAREF',.F.)
		oTaref:Disable()
		oTaref:SetValue(cTaref)
		DesTar()
	EndIf
Else
	cTaref	  := CriaVar('NUE_CTAREF',.F.)
	oTaref:Disable()
	oTaref:SetValue(cTaref)
	DesTar()
EndIf

Return (lret)

//-------------------------------------------------------------------
/*/{Protheus.doc} ValAtiv()
Função habilitar/ Desabilitar a Atividade da alteração de TS em lote
                                                                                                             
@Return lRet  - Sempre retornará .T.

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------  

Static Function ValAtiv()
Local lRet := .T.

If lChkAtiv
	oAtiv:Enable()
	oAtiv:Refresh()
	oDesAtiv:Enable()
	oDesAtiv:Refresh()
Else
	cAtiv     := CriaVar('NUE_CATIVI',.F.)
	oAtiv:SetValue(cAtiv)
	cDesAtiv  := ""
	oDesAtiv:SetValue(cDesAtiv)
	oAtiv:Disable()
	oDesAtiv:Disable()
EndIf

Return (lret)

//-------------------------------------------------------------------
/*/{Protheus.doc} ValUtr()
Função habilitar/ Desabilitar a UTR da alteração de TS em lote
                                                                                                             
@Return lRet  - Sempre retornará .T.

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------  

Static Function ValUtr()
Local lRet := .T.
If lChkUtr
	If J145WCPO('UTR')
		oUTR:Enable()
		oUTR:Refresh()
	EndIf
	
	If J145WCPO('HORAR')
		oHsR:Enable()
		oHsR:Refresh()
	EndIf
	
	If J145WCPO('TEMPOR')
		oTmpR:Enable()
		oTmpR:Refresh()
	EndIf
	
Else
	nUTR    := 0.00
	cHsR    := Transform(PADL("0", tamSX3('NUE_HORAR')[1], '0'), PesqPict("NUE", "NUE_HORAR"))
	nTmpR   := CriaVar('NUE_TEMPOR',.F.)
	oUTR:Disable()
	oHsR:Disable()
	oTmpR:Disable()
EndIf

oTmpR:SetValue(nTmpR)
oHsR:SetValue(cHsR)
oUTR:SetValue(nUTR)

Return (lret) 

//-------------------------------------------------------------------
/*/{Protheus.doc} ValDt()
Função habilitar/ Desabilitar a Data da alteração de TS em lote
                                                                                                             
@Return lRet  - Sempre retornará .T.

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------  
Static Function ValDt()
Local lRet := .T.
If lChkDt 
	oDataTs:Enable()
	oDataTs:Refresh()
Else
	dDataTs	  := CToD( '  /  /  ' )
	oDataTs:Disable()
	oDataTs:SetValue(dDataTs)
EndIf
Return (lret)

//-------------------------------------------------------------------
/*/{Protheus.doc} ValRet()
Função habilitar/ Desabilitar a Retificação da alteração de TS em lote
                                                                                                             
@Return lRet  - Sempre retornará .T.

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------  

Static Function ValRet()
Local lRet := .T.
If lChkRet
	oRetif:Enable()
	oRetif:Refresh()
	oDesRet:Enable()
	oDesRet:Refresh()
Else
	cRetif :=  CriaVar('NUE_CRETIF',.F.)
	oRetif:Disable()
	oRetif:SetValue(cRetif)
	cDesRet := ""
	oDesRet:Disable()
	oDesRet:SetValue(cDesRet)
EndIf
Return (lret) 

//-------------------------------------------------------------------
/*/{Protheus.doc} ValCob()
Função habilitar/ Desabilitar o combo Cobrar? (Sim ou Não) da alteração de TS em lote

@Return lRet  - Sempre retornará .T.

@author Jorge Luis Branco Martins Junior
@since 12/04/2017
@version 1.0

/*/
//-------------------------------------------------------------------  
Static Function ValCob()
Local lRet := .T.
If lChkCob 
	oCobrar:Enable()
	oCobrar:Refresh()
Else
	cCobrar := ""
	oCobrar:Disable()
	oCobrar:SetValue(cCobrar)
EndIf
Return (lret)

//-------------------------------------------------------------------
/*/{Protheus.doc} ValRev()
Função habilitar/ Desabilitar o combo Revisado? (Sim ou Não) da alteração de TS em lote

@Return lRet  - Sempre retornará .T.

@author Jorge Luis Branco Martins Junior
@since 12/04/2017
@version 1.0

/*/
//-------------------------------------------------------------------  
Static Function ValRev()
Local lRet := .T.
If lChkRev 
	oRevisado:Enable()
	oRevisado:Refresh()
Else
	cRevisado := ""
	oRevisado:Disable()
	oRevisado:SetValue(cRevisado)
EndIf
Return (lret)

//-------------------------------------------------------------------
/*/{Protheus.doc} J145VlUT()
Função para validar o calculo de UT
                                                                                                             

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function J145VlUT()
Local lRet      := .T.
Local lPodeFrac := SuperGetMV( 'MV_JURTS3',, .F. ) //Indica se as uts ou o tempo pode ser possuir frações da unidade de tempo
//Local nUTRNum   := Val(nUTR)

If !Empty(nUTR)

	If nUTR < 0
	  JurMsgErro(STR0047) //"Informe um valor válido!
		nUTR := '0'
		lRet := .F.
	EndIf
	                 
	If !lPodeFrac
		If ((nUTR - Round(nUTR,0)) != 0 )
			JurMsgErro(STR0040) //"O valor de UT não pode ser fracionado!"
			lRet := .F.
		EndIf
	EndIf
	
	If lRet
		nTmpR :=  Val(JURA144C1(1, 2, str(nUTR) ) ) //hora fracionada Revisada
		
		cHsR  :=  Transform(PADL(JURA144C1(1, 3, str(nUTR)), tamSX3('NUE_HORAR')[1], '0'), PesqPict("NUE", "NUE_HORAR")) //HH:MM Revisada
	Else
		nTmpR := 0
		cHsR  := Transform(PADL("0", tamSX3('NUE_HORAR')[1], '0'), PesqPict("NUE", "NUE_HORAR"))
	EndIf
	
Else  
	nTmpR := 0
	cHsR  := Transform(PADL("0", tamSX3('NUE_HORAR')[1], '0'), PesqPict("NUE", "NUE_HORAR"))
Endif

oTmpR:SetValue(nTmpR)
oHsR:SetValue(cHsR)
oUTR:SetValue(nUTR)

Return (lRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} J145VlTP()
Função para validar o calculo de Tempo Revisado
                                                                                                             

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------		
Static Function J145VlTP()		
Local lRet := .T.
Local lPodeFrac := SuperGetMV( 'MV_JURTS3',, .F. ) //Indica se as uts ou o tempo pode ser possuir frações da unidade de tempo
Local nMultiplo := SuperGetMV( 'MV_JURTS1',, 10  ) //Define a quantidade de minutos referentes a 1 UT
Local cMsg	   	:= ""  
//Local nUTR      := Val(nUTR)

If !Empty(nTmpR)
	If nTmpR < 0
		JurMsgErro(STR0047) //"Informe um valor válido!
		nTmpR := 0
		lRet := .F.
	EndIf
	
	If !lPodeFrac .and. lRet
	    nUTR  :=  val(JURA144C1(2, 1, str(nTmpR))) //UT Revisada
		If ((nUTR - Round(nUTR,0)) != 0 )
			nUTR  := VAL( JURA144C1(1 , 1, str(round(nUTR,0)) ) )
			nTmpR := VAL( JURA144C1(1 , 2, str(round(nUTR,0)) ) )
			cHsR  := Transform(PADL(JURA144C1(1 , 3, str(round(nUTR,0)) ), tamSX3('NUE_HORAR')[1], '0'), PesqPict("NUE", "NUE_HORAR"))
			
			cMsg := STR0048 + Alltrim( Str( nMultiplo ) ) + STR0049 //##"Só é permitido apontar tempos múltipos de " ### " minutos!"
			cMsg := cMsg + (CRLF) + STR0050  //"O tempo foi reajustado para um valor válido."
			JurMsgErro(cMsg)
		Else
			nUTR  :=  val(JURA144C1(2, 1, str(nTmpR))) //UT Revisada
			cHsR  :=  Transform(PADL(JURA144C1(2, 3, str(nTmpR)), tamSX3('NUE_HORAR')[1], '0'), PesqPict("NUE", "NUE_HORAR")) //HH:MM Revisada 
		EndIf
	Else
		nUTR  :=  val(JURA144C1(2, 1, str(nTmpR))) //UT Revisada
		cHsR  := Transform(PADL( JURA144C1(2, 3, str(nTmpR)), tamSX3('NUE_HORAR')[1], '0'), PesqPict("NUE", "NUE_HORAR")) //HH:MM Revisada
	EndIf
Else
	nUTR  :=  0
	cHsR  :=  Transform(PADL("0", tamSX3('NUE_HORAR')[1], '0'), PesqPict("NUE", "NUE_HORAR"))
EndIf
	
oTmpR:SetValue(nTmpR)
oHsR:SetValue(cHsR)
oUTR:SetValue(nUTR)

Return (lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} J145VlHS()
Função para validar o calculo de Hora Revisada
                                                                                                             

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function J145VlHS()		
Local lRet := .T.		
Local lPodeFrac := SuperGetMV( 'MV_JURTS3',, .F. ) //Indica se as uts ou o tempo pode ser possuir frações da unidade de tempo
Local nMultiplo := SuperGetMV( 'MV_JURTS1',, 10  ) //Define a quantidade de minutos referentes a 1 UT
Local cMsg		:= ""                                   
//Local nUTRNum := Val(nUTR)

If !Empty(cHsR)
 	If !lPodeFrac
	   	nUTR  :=  val(JURA144C1(3, 1, cHsR)) //UT Revisada
 		If ((nUTR - Round(nUTR,0)) != 0 )
			nUTR  := VAL( JURA144C1(1 , 1, str(round(nUTR,0)) ) )
			nTmpR := VAL( JURA144C1(1 , 2, str(round(nUTR,0)) ) )
			cHsR  := Transform(PADL(JURA144C1(1 , 3, str(round(nUTR,0)) ), tamSX3('NUE_HORAR')[1], '0'), PesqPict("NUE", "NUE_HORAR"))     
			
			cMsg := STR0048 + Alltrim( Str( nMultiplo ) ) + STR0049 //##"Só é permitido apontar tempos múltipos de " ### " minutos!"
			cMsg := cMsg + (CRLF) + STR0050  //"O tempo foi reajustado para um valor válido."
			JurMsgErro(cMsg)
		Else
			nUTR  := val(JURA144C1(3, 1, cHsR)) //UT Revisada
			cHsR  := Transform(PADL(JURA144C1(3, 3, cHsR ), tamSX3('NUE_HORAR')[1], '0'), PesqPict("NUE", "NUE_HORAR"))  //HH:MM Revisada
		EndIf
    Else
 		nUTR  :=  val(JURA144C1(3, 1, cHsR)) //UT Revisada
		nTmpR :=  val(JURA144C1(3, 2, cHsR)) //hora fracionada Revisada
	EndIf
Else
	nUTR  :=  0
	nTmpR :=  0
EndIf

oTmpR:SetValue(nTmpR)
oHsR:SetValue(cHsR)
oUTR:SetValue(nUTR)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J145WCPO(cCampo)
Função para When dos campos da tela de alteração de TS em lote
                                                                                                             
@Param cCampo Campo a ser validado

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------  

Static Function J145WCPO(cCampo)
Local lRet := .F.
Local nTipoApon := SuperGetMV( 'MV_JURTS2',, 1 )

	Do Case
		Case nTipoApon == 1 .and. cCampo == 'UTR'
			lRet := .T.
		Case nTipoApon == 2 .and. cCampo == 'TEMPOR'
			lRet := .T.
		Case nTipoApon == 3 .and. cCampo == 'HORAR'
			lRet := .T.
	EndCase

Return lRet
    
//-------------------------------------------------------------------
/*/{Protheus.doc} JA145ALT()
Alterar os Time Sheets em Lote

@author Luciano Pereira dos Santos
@since 10/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA145ALT()
Local lRet := .T.
	Processa( {|| lRet := JA145ALT2() } , STR0016, STR0057, .F. ) // "Alteração de Time Sheets em lote" "Aguarde..."
Return lRet

Static Function JA145ALT2()
Local aArea         := GetArea()   
Local aAreaNX0      := NX0->(GetArea())
Local lRet          := .T.
Local cMarca        := oBrw145:Mark()
Local lInvert       := oBrw145:IsInvert()
Local cFiltro       := cDefFiltro
Local oModel	    := Nil
Local nCountNue     := 0
Local nPosicao	    := (TABLANC)->REC
Local nQtdNUE       := 0
Local cMemoLog	    := ""
Local aErro		    := {}
Local nCount        := 0
Local cCodTS        := ''
Local lLiberaTudo   := .F.
Local lLibAlteracao := .F.
Local aRetBlqTS     := {}

If	!lChkCli .AND. !lChkAdv .AND. !lChkAdv .AND. !lChkUtr .AND. !lChkDt .AND. !lChkRet .AND. !lChkFas .AND. !lChkAtiv .AND. !lChkCob .AND. !lChkRev
	JurMsgErro(STR0045) //"Informe um item para alterar!"
	lRet := .F.
EndIf

If 	lRet .AND. (;
	lChkCli 	.AND. (Empty(cCliOr) .OR. Empty(cLojaOr) .OR. Empty(cCasoOr)) .OR. ;
	lChkAdv 	.AND. Empty(cSigla)   .OR. ;
	lChkAtiv 	.AND. Empty(cAtiv) .OR. ;
	lChkDt 		.AND. Empty(dDataTs) .OR. ;
	lChkRet 	.AND. Empty(cRetif) .OR. ;
	lChkCob 	.AND. Empty(cCobrar) .OR. ;
	lChkRev 	.AND. Empty(cRevisado) .OR. ;
	lChkFas 	.AND. (Empty(cFase) .OR. Empty(cTaref) .OR. Empty(cAtvEbi)) )
  	
  	JurMsgErro(STR0044) //"Todos os itens marcados devem ser preenchidos!"
	lRet := .F.

EndIf

If !Empty(cClior) .and. lRet
	If (JAUSAEBILL(cCliOr,cLojaOr)) .and. (Empty(cFase) .Or. Empty(cTaref) .Or. Empty(cAtvEbi))
		JurMsgErro(STR0041) //"Cliente EBilling, informe a fase, a tarefa e atividade ebilling!"
		lChkFas := .T.
		oChkFas:SetCheck(lChkFas)
		ValFas()
		lRet := .F.
	EndIf
EndIf

If lRet
	
	If Empty(cFiltro)
		cFiltro += "(NUE_OK "+Iif(lInvert, "<>", "==" )+" '" + cMarca + "')" + " .AND. (NUE_FILIAL = '" + xFilial( "NUE" ) + "')"
	Else
		cFiltro += " .And. (NUE_OK "+Iif(lInvert, "<>", "==" )+" '" + cMarca + "')" + " .AND. (NUE_FILIAL = '" + xFilial( "NUE" ) + "')"
	EndIf
	
	cAux := &( '{|| ' + cFiltro + ' }')
	(TABLANC)->( dbSetFilter( cAux, cFiltro ) )
	(TABLANC)->( dbSetOrder(1) )
	
	(TABLANC)->(dbgotop())
 	(TABLANC)->(dbEVal({||nQtdNUE++},, {||!EOF()} ))
	If nQtdNUE == 0
		JurMsgErro(STR0046) //"Não há dados marcados para execução em lote!"
		lRet := .F.
	EndIF
	
	If lRet .and. MsgYesNo( STR0053 ) //"Todos os registros marcados serão alterados. Deseja Continuar?" 
		ProcRegua(nQtdNUE)
		oModelFW := FWLoadModel("JURA144")
		JurSetRules(oModelFW, "NUEMASTER",, "NUE",, )
		
		(TABLANC)->(dbgotop())
		
		AutoGrLog(STR0016) //"Alteração de Time-sheets em lote"
		AutoGrLog(Replicate('-',65) + CRLF) 
		
		While !((TABLANC)->( EOF() ))
			aRetBlqTS :=  JBlqTSheet((TABLANC)->NUE_DATATS)
			lLiberaTudo   := aRetBlqTS[1]
			lLibAlteracao := aRetBlqTS[3]
			If !lLiberaTudo .And. !lLibAlteracao 
				cCodTS += AllTrim((TABLANC)->NUE_COD)+"; "
				(TABLANC)->( dbSkip() )
				Loop
			EndIf 

			If FindFunction("JurBlqLnc") // Proteção
				cVldMsg := JurBlqLnc((TABLANC)->NUE_CCLIEN, (TABLANC)->NUE_CLOJA, (TABLANC)->NUE_CCASO, (TABLANC)->NUE_DATATS, "TS", "0")
			EndIf
			If(Empty(cVldMsg))
				NUE->(DbGoTO((TABLANC)->REC))  //reposiciona o registro
				oModelFW:SetOperation( 4 )
				oModelFW:Activate()
				nCount++
				
				If !Empty(cCliOr)
					lRet := oModelFW:SetValue("NUEMASTER","NUE_CGRPCL", cCliGrp)
					If lRet
						lRet := oModelFW:SetValue("NUEMASTER","NUE_CCLIEN", cClior)
						If lRet
							lRet := oModelFW:SetValue("NUEMASTER","NUE_CLOJA", cLojaOr)
						    If lRet
						    	lRet := oModelFW:SetValue("NUEMASTER","NUE_CCASO", cCasoOr)
						    EndIf
						EndIf
					EndIf
				EndIf
				
				If !Empty(cSigla) .and. lRet
					lRet := oModelFW:SetValue("NUEMASTER","NUE_SIGLA2", cSigla)
				EndIf
				
				If !Empty(cAtiv) .and. lRet
					lRet :=	oModelFW:SetValue("NUEMASTER","NUE_CATIVI", allTrim(cAtiv))
					If Empty(FwFldGet("NUE_DESC"))
						lRet :=	oModelFW:SetValue("NUEMASTER","NUE_DESC", JurGetDados('NRC',1,xFilial('NRC')+Alltrim(cAtiv),'NRC_DESC') )
					EndIf 
					
				EndIf
				
				If lChkUtr .and. lRet
					lRet := oModelFW:SetValue("NUEMASTER","NUE_UTR", nUTR)
				EndIf
				
				If !Empty(dDataTs) .and. lRet
					lRet :=	oModelFW:SetValue("NUEMASTER","NUE_DATATS", dDataTs)
				EndIf
				
				If !Empty(cRetif) .and. lRet
					lRet :=	oModelFW:SetValue("NUEMASTER","NUE_CRETIF",allTrim(cRetif))
				EndIf
				
				If !Empty(cFase) .and. lRet
					lRet :=	oModelFW:SetValue("NUEMASTER","NUE_CFASE", allTrim(cFase))
				EndIf
				
				If !Empty(cTaref) .and. lRet
					lRet :=	oModelFW:SetValue("NUEMASTER","NUE_CTAREF",allTrim(cTaref))
				EndIf
				
				If !Empty(cAtvEbi) .and. lRet
					lRet :=	oModelFW:SetValue("NUEMASTER","NUE_CTAREB", allTrim(cAtvEbi))
				EndIf
				
				If !Empty(cCobrar) .and. lRet
					lRet :=	oModelFW:SetValue("NUEMASTER","NUE_COBRAR", cCobrar)
				EndIf
				
				If !Empty(cRevisado) .and. lRet
					lRet :=	oModelFW:SetValue("NUEMASTER","NUE_REVISA", cRevisado)
				EndIf
				
				If lRet := oModelFW:VldData()
					oModelFW:CommitData()
					ncountNUE++
	
					RecLock("NUE",.F.)
					(TABLANC)->NUE_OK		:= "" 
					(TABLANC)->(MsUnlock())
					(TABLANC)->(DbCommit())
					
				Else
				 	aErro := oModelFW:GetErrorMessage()
				 	
					cMemoLog := ( STR0061 + (TABLANC)->NUE_COD        ) + CRLF //"Time Sheet: "
					If !Empty(AllToChar(aErro[4]))
						cMemoLog +=( STR0062 + AllToChar(aErro[4]) ) + CRLF //"Campo: "
					EndIf
					cMemoLog +=( STR0059 + AllToChar(aErro[6]) ) + CRLF //"Erro: "
				 	AutoGrLog(cMemoLog) //Grava o Log
				 	cMemoLog := ""  // Limpa a critica para o proximo TimeSheet
				EndIf		
				oModelFW:DeActivate()
			Else
				cMemoLog +=( STR0061 + (TABLANC)->NUE_COD        ) + CRLF //"Despesa: "
				cMemoLog +=( STR0059 + AllToChar(cVldMsg) ) + CRLF //"Erro: "
				AutoGrLog(cMemoLog) //Grava o Log
				cMemoLog := ""  // Limpa a critica para o proximo TimeSheet
			EndIF

			IncProc(STR0057 + " " + AllTrim(Str(nCount)) + " / " + AllTrim(Str(nQtdNUE))) //#"Aguarde..." 

			lRet := .T.  //Volta para .T. para validar o próximo TS
			(TABLANC)->( dbSkip())

		EndDo

		cMemoLog := CRLF + Replicate('-',65) + CRLF
		If (nCountNUE) != 0
			cMemoLog += AllTrim(str(nCountNUE)) + STR0042+ CRLF //" Time-sheet(s) alterado(s) com sucesso!"
			EndIf
		If (nQtdNUE - nCountNUE) != 0
			cMemoLog += AllTrim(Str(nQtdNUE - nCountNUE)) + STR0060 + CRLF //# " Time-sheet(s) não alterado(s)!"
		EndIf

		If ! Empty(cCodTS)  
		   cMemoLog += Replicate('-',65) + CRLF 
          cMemoLog += STR0063 + cCodTS  // "Você não tem permissão para alterar os seguintes Time Sheets: "
          If nCountNUE == 0
             lRet := .F.
          EndIf
		EndIf	

		cMemoLog += Replicate('-',65) + CRLF 
		AutoGrLog(cMemoLog)
		JurSetLog(.T.)

		cAux := &( "{|| "+cDefFiltro+" }")  //Retorna o Filtro padrão - somente lançamentos ativos...
		(TABLANC)->( dbSetFilter( cAux, cDefFiltro ) )
		
		(TABLANC)->(DbGoTO(nPosicao))

		If lRet
			JA145ATU()
		EndIf
		JurLogLote()  // Mostra o Log da operação

	Else	
		lRet := .F.
	EndIf
	
EndIf

RestArea( aAreaNX0 )	
RestArea( aArea )


Return (lRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} JA145REV()
Chamada da função de revalorização de Time Sheets em Lote

@author Luciano Pereira dos Santos
@since 10/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA145REV()

Local lRet := .T.
	Processa( {|| lRet := JA145REV2() } , STR0016, STR0057, .F. ) // "Alteração de Time Sheets em lote" "Aguarde..."
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA145REV2()
Revaloriza os Time Sheets em Lote

@author Luciano Pereira dos Santos
@since 10/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA145REV2()
Local aArea         := GetArea()
Local lRet          := .T.
Local lAltPre       := .T.
Local cMarca        := oBrw145:Mark()
Local lInvert       := oBrw145:IsInvert()
Local cFiltro       := cDefFiltro
Local cMsg          := ''
Local oModel        := Nil
Local nCountNue     := 0
Local nPosicao	    := (TABLANC)->REC
Local nQtdNUE       := 0
Local cCodTS        := ''  // Guarda o código dos TSs não alterados devido a permissão do usuário 
Local cCodTSFAd     := ''  // Guarda o código dos TSs não alterados devido fatura adicional para o período
Local cCodTSPre     := ''  // Guarda o código dos TSs não alterados devido a pré-fatura estar em processo de revisão
Local lLiberaTudo   := .F.
Local lLibAlteracao := .F. 
Local aRetBlqTS     := {} 

If Empty(cFiltro)
	cFiltro += "(NUE_OK "+Iif(lInvert, "<>", "==" )+" '" + cMarca + "')" + " .AND. (NUE_FILIAL = '" + xFilial( "NUE" ) + "')"
Else
	cFiltro += " .And. (NUE_OK "+Iif(lInvert, "<>", "==" )+" '" + cMarca + "')" + " .AND. (NUE_FILIAL = '" + xFilial( "NUE" ) + "')"
EndIf    

cAux := &( '{|| ' + cFiltro + ' }')
(TABLANC)->(dbSetFilter( cAux, cFiltro ))
(TABLANC)->(dbSetOrder(1))

(TABLANC)->(dbgotop())
(TABLANC)->(dbEVal({||nQtdNUE++},, {||!EOF()} ))
If nQtdNUE == 0
	JurMsgErro(STR0046) //"Não há dados marcados para execução em lote!"
	lRet := .F.
EndIF

If lRet .and. MsgYesNo( STR0053 + " ("+AllTrim(Str(nQtdNUE))+" TSs)" ) //"Todos os registros marcados serão alterados. Deseja Continuar?"
	ProcRegua(nQtdNUE)
	nCountNUE := 0
	(TABLANC)->(dbgotop())
	While !((TABLANC)->(EOF()))
		aRetBlqTS     := JBlqTSheet((TABLANC)->NUE_DATATS)
		lLiberaTudo   := aRetBlqTS[1]
		lLibAlteracao := aRetBlqTS[3]
		If !lLiberaTudo .And. !lLibAlteracao 
			cCodTS += AllTrim((TABLANC)->NUE_COD)+"; "
			(TABLANC)->( dbSkip() )
			Loop
		EndIf
		
		If !Empty((TABLANC)->NUE_CPREFT)
			lAltPre := !(JurGetDados("NX0", 1, xFilial("NX0") + (TABLANC)->NUE_CPREFT, "NX0_SITUAC") $ "C|F")
		EndIf
		
		If lAltPre .And. Empty(JurBlqLnc((TABLANC)->NUE_CCLIEN, (TABLANC)->NUE_CLOJA, (TABLANC)->NUE_CCASO, (TABLANC)->NUE_DATATS, "TS", "0")) 	
			If JA144VALTS((TABLANC)->NUE_COD, .T.)
				RecLock("NUE",.F.)
				(TABLANC)->NUE_OK := " "
				MsUnlock()
				ncountNUE++
			EndIf
		Else
			If lAltPre
				cCodTSFAd += AllTrim((TABLANC)->NUE_COD)+"; "
			Else
				cCodTSPre += AllTrim((TABLANC)->NUE_COD)+"; "
			EndIf
		EndIF

		IncProc(STR0057 + " " + AllTrim(Str(nCountNUE)) + " / " + AllTrim(Str(nQtdNUE)))//"Remanejando TS: " e " de " 

		(TABLANC)->( dbSkip())
	EndDo
	
	cMsg := str(ncountNUE) + STR0043 //" lançamentos revalorizados!"
	
	If !Empty(cCodTS)
	   cMsg := cMsg + Chr(13) + Chr(10) + STR0063 + cCodTS  // "Você não tem permissão para alterar os seguintes Time Sheets: "
	EndIf

	If !Empty(cCodTSFAd)
	   cMsg := cMsg + Chr(13) + Chr(10) + STR0079 + cCodTSFAd  // "Não foi possível alterar os seguintes Time Sheets por coincidirem com o período de Fatura Adicional faturada: "
	EndIf
	
	If !Empty(cCodTSPre)
	   cMsg := cMsg + Chr(13) + Chr(10) + STR0080 + cCodTSPre  // "Não foi possível alterar os seguintes Time Sheets devido a vínculo com pré-fatura em processo de Revisão: "
	EndIf	
	
	ApMsgInfo( cMsg )
	
EndIf

cAux := &( "{|| "+cDefFiltro+" }")  //Retorna o Filtro padrão - somente lançamentos ativos...
(TABLANC)->( dbSetFilter( cAux, cDefFiltro ) )

RestArea( aArea )	 
(TABLANC)->(DbGoTO(nPosicao))

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J145VLDCLI()
Função de validação do cliente/loja da alteração de TS em lote

@author Bruno Ritter
@since 11/01/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J145VLDCLI(cVal)
Local lRet := .F.
Default cVal := ""

	If(!Empty(cVal))
		lRet :=  JurTrgGCLC(,, @oCliOr, @cCliOr, @oLojaOr, @cLojaOr, @oCasoOr, @cCasoOr, cVal,;
			                                ,,@oDesCli, @cDesCli, @oDesCas, @cDesCas)
	EndIf

	If((lRet .OR. !lChkCli) .AND. !Empty(oChkFas) .AND. oChkFas:Checked() .AND. !JAUSAEBILL(cCliOr,cLojaOr))
		lChkFas := .F.
		oChkFas:SetCheck(lChkFas)

		cFase := CriaVar('NUE_CFASE', .F.)
		oFase:SetValue(cFase)

		cDesFas := ""
		oDesFas:SetValue(cDesFas)

		cTaref := CriaVar('NUE_CTAREF', .F.)
		oTaref:SetValue(cTaref)

		cDesTar := ""
		oDesTar:SetValue(cDesTar)

		cAtvEbi := CriaVar('NUE_CTAREB', .F.)
		oAtvEbi:SetValue(cAtvEbi)

		cDAtEbi := ""
		oDAtEbi:SetValue(cDAtEbi)
	EndIf

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JA145ATU()
Atualiza a tela.

@author bruno.ritter
@since 31/03/2017
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function JA145ATU()
Local aArea      := GetArea()
Local cAlias     := oTmpTable:GetAlias()
Local aStruAdic  := {}
Local aCmpAcBrw  := {}
Local aTitCpoBrw := {}
Local aCmpNotBrw := {}

oTmpTable:Delete()

aStruAdic  := J145StruAdic()
aCmpAcBrw  := J145CmpAcBrw()
aTitCpoBrw := J145TitCpoBrw()
aCmpNotBrw := J145NotBrw()
oTmpTable  := JurCriaTmp(cAlias, cQueryTmp, "NUE", , aStruAdic, aCmpAcBrw, aCmpNotBrw, , ,aTitCpoBrw)[1]

oBrw145:Refresh()
oBrw145:GoTop(.T.)

RestArea(aArea)
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA145View()
Visualização do lançamento com base em tabela temporária.

@Params  nRecno número da tabela NUE

@author bruno.ritter
@since 13/04/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA145VIEW(nRecno)
Local aArea    := GetArea()
Local aAreaNUE := NUE->(GetArea())

NUE->(DbGoTO(nRecno))
If NUE->(NUE_FILIAL+NUE_COD) == (TABLANC)->(NUE_FILIAL+NUE_COD)
	FWExecView(STR0002, 'JURA144', 1,, { || lOk := .T., lOk }) // #"Visualizar"
Else
	JurMsgErro( STR0070 ) //"Registro não encontrado!"
EndIf

RestArea( aAreaNUE )
RestArea( aArea )

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} Ja145WoTs
Prepara e envia Time Sheets para WO.
                                                                                                             
@param  aTimeSheet - Time Sheets que seram enviados para WO.
@param  cCodMotWo  - Código de Motivo WO
@param  cObsMotWo  - Observação de WO
@param  cCodPart   - Código do Participante
@return aRetorno   - {Código do Time Sheet, Resultado do WO)

@author	 Rafael Tenorio da Costa
@since 	 20/04/17
@version 1.0
/*/
//-------------------------------------------------------------------
Function Ja145WoTs(aTimeSheet, cCodMotWo, cObsMotWo, cCodPart)

	Local aArea	 	:= GetArea()
	Local aAreaNXV	:= NXV->( GetArea() )
	Local aAreaNUE	:= NUE->( GetArea() )
	Local cMarca 	:= GetMark( , "NUE", "NUE_OK")
	Local nCont	 	:= 0
	Local cFiltro	:= " NUE_OK == '" + cMarca + "' "
	Local aObs		:= {}
	Local lContinua := .T.
	Local aRetorno	:= {}
	
	Default aTimeSheet 	:= {}
	Default cCodMotWo 	:= ""
	Default cObsMotWo 	:= ""
	Default cCodPart 	:= __cUserId

	//Valida codigo do motivo do WO
	DbSelectArea("NXV")
	NXV->( DbSetOrder(1) )		//NXV_FILIAL + NXV_COD		
	If Empty(cCodMotWo) .Or. !NXV->( DbSeek(xFilial("NXV") + cCodMotWo) )
		lContinua := .F.
		Aadd(aRetorno, {STR0071, "", STR0072} )	//"TODOS"	//"Código de Motivo WO inválido"
	EndIf
	
	If lContinua .And. ValType(aTimeSheet) == "A"
	
		JurConOut(STR0073)	//"Inicio da geração de Time Sheet em WO"
		lContinua := .F.
		
		//Carrega observação de WO
		aObs := {cObsMotWo, cCodMotWo, cCodPart}	//Observação de WO, Código do Participante, Código de Motivo WO
	
		DbSelectArea("NUE")
		NUE->( DbSetOrder(1) )	//NUE_FILIAL + NUE_COD
	
		//Processa time sheets recebidos
		For nCont:=1 To Len(aTimeSheet)
		
			If NUE->( DbSeek(xFilial("NUE") + aTimeSheet[nCont]) ) 
			
				//Pré validações
				Do Case
					Case !Empty(NUE->NUE_OK)
						Aadd(aRetorno, {aTimeSheet[nCont], "", STR0074} )	//"Time Sheet em processamento por outra instância."
						Loop

					Case NUE->NUE_SITUAC == "2"
						Aadd(aRetorno, {aTimeSheet[nCont], "", STR0075} )	//"Time Sheet já Concluído."
						Loop
				End Case	

				//Marca os time sheets
				lContinua:=.T.				
				RecLock("NUE", .F.)
					NUE->NUE_OK := cMarca
				NUE->( MsUnLock() )
			Else
			
				Aadd(aRetorno, {aTimeSheet[nCont], "", STR0076} )	//"Time Sheet não localizado."
			EndIf
		Next nCont
		
		//Efetua o WO dos time sheets
		If lContinua
			nCont := JaWoLancR(1, /*aCampos,*/ aObs, cFiltro, /*cDefFiltro*/, /*cAliasTmp*/, @aRetorno)

			JurConOut(cValToChar(nCont) + STR0011)	//" lançamento(s) enviado(s) para WO."
			
			//Retira marcação dos registros
			If TcSqlExec("UPDATE " + RetSqlName("NUE") + " SET NUE_OK = '  ' WHERE NUE_FILIAL = '" + xFilial("NUE") + "' AND NUE_OK = '" + cMarca + "' AND D_E_L_E_T_ = ' '") < 0
				JurConOut(STR0077 + " NUE_OK: " + TcSqlError())		//"Erro ao retirar marcação do campo "
			EndIf
		EndIf
		
		JurConOut(STR0078)	//"Fim da geração de Time Sheet em WO"	
	EndIf
	
	RestArea( aAreaNUE )
	RestArea( aAreaNXV )
	RestArea( aArea )

Return aRetorno

//-------------------------------------------------------------------
/*/{Protheus.doc} J145QryTmp()
Rotina para gerar uma query da NUE para gerar a tabela temporária na função JurCriaTmp

@author bruno.ritter
@since 18/04/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J145QryTmp( aFiltros )
	Local cQry       := ""
	Local cJoinCont  := ""
	Local cCondic    := ""
	Local cNvCampos  := ""
	Local lSubQry    := .F.

	cNvCampos := " , "
	cNvCampos += " CASE " + CRLF //Cobrável no Tipo de Serviço
	cNvCampos += " WHEN NRC.NRC_COBRAR = '2' THEN '" + STR0085 + "' " // Não
 	cNvCampos += " ELSE '" + STR0084 + "' " // "Sim" 
	cNvCampos += " END NRCCOBRAR, "

	cNvCampos += " CASE " //Cobrável no Cliente
	cNvCampos += " WHEN EXISTS(SELECT NUB.R_E_C_N_O_ FROM " + RetSqlName("NUB") + " NUB WHERE NUB.NUB_FILIAL = '" + xFilial("NUB") + "' AND NUB.NUB_CCLIEN = NUE.NUE_CCLIEN AND NUB.NUB_CLOJA = NUE.NUE_CLOJA AND NUB.NUB_CTPATI = NUE.NUE_CATIVI AND NUB.D_E_L_E_T_ = ' ') "
	cNvCampos +=            " THEN '" + STR0085 + "' " // "Não"
 	cNvCampos += " ELSE '" + STR0084 + "' " // "Sim"
	cNvCampos += " END NUBCOBRAR, "

	cNvCampos += " CASE " //Cobrável no Contrato
	cNvCampos += " WHEN NUT.NUT_CCONTR IS NULL THEN '   ' "
	cNvCampos += " WHEN EXISTS(SELECT NTJ.R_E_C_N_O_ FROM " + RetSqlName("NTJ") + " NTJ WHERE NTJ.NTJ_FILIAL = '" + xFilial("NTJ") + "' AND NTJ.NTJ_CCONTR = NUT.NUT_CCONTR AND NTJ.NTJ_CTPATV = NUE.NUE_CATIVI AND NTJ.D_E_L_E_T_ = ' ' ) "
	cNvCampos +=            " THEN '" + STR0085 + "' " // "Não" 
 	cNvCampos += " ELSE '" + STR0084 + "' " // "Sim"
	cNvCampos += " END NTJCOBRAR, "

	cNvCampos += " NUE.R_E_C_N_O_ REC "

	cQry := J144QryTmp(cNvCampos)

	If ! Empty( aFiltros[nPContr] ) // 5 - Contrato
		cJoinCont := " INNER JOIN "
	Else
		cJoinCont := " LEFT JOIN "
	EndIf

	cQry += cJoinCont + RetSqlName("NUT") + " NUT "
	cQry +=                                       " ON NUT.NUT_FILIAL = '" + xFilial("NUT") + "' "
	cQry +=                                       " AND NUT.NUT_CCLIEN = NUE.NUE_CCLIEN "
	cQry +=                                       " AND NUT.NUT_CLOJA = NUE.NUE_CLOJA "
	cQry +=                                       " AND NUT.NUT_CCASO = NUE.NUE_CCASO "
	If ! Empty( aFiltros[nPContr] ) // 5 - Contrato
		cQry +=                                   " AND NUT.NUT_CCONTR = '" + aFiltros[nPContr] + "' " // 5 - Contrato
	EndIf
	cQry +=                                       " AND NUT.D_E_L_E_T_ = ' ' "
	
	cQry += " WHERE NUE.NUE_SITUAC = '1'"
	cQry += " AND NUE.D_E_L_E_T_ = ' '"
	cQry += " AND NUE.NUE_FILIAL = '"+xFilial( "NUE" )+"' "
	cQry += " AND (NUT.NUT_CCONTR IS NULL OR EXISTS "
	cQry +=                                        " (SELECT NT0_COD FROM " + RetSqlName( 'NT0' )+ " NT0 "
	cQry +=                                                   "INNER JOIN " + RetSqlName( 'NRA' )+ " NRA "
	cQry +=                                                     " ON NRA.NRA_FILIAL ='"+ xFilial("NRA") +"' "
	cQry +=                                                     " AND NRA.NRA_COD = NT0.NT0_CTPHON "
	cQry +=                                                     " AND ((NRA.NRA_COBRAH = '1' AND NRA.NRA_COBRAF = '2') OR (NRA.NRA_COBRAH = '1' AND NT0_FIXEXC = '1') "
	cQry +=                                                     " OR (NRA.NRA_COBRAH = '1' AND NRA.NRA_COBRAF = '1') "
	cQry +=                                                         " ) "
	cQry +=                                                     " AND NRA.D_E_L_E_T_ = ' ' "
	cQry +=                                                     " WHERE NT0.NT0_FILIAL = '"+ xFilial("NT0") +"' "
	cQry +=                                                       " AND NT0.NT0_ATIVO  = '1' "
	cQry +=                                                       " AND NT0.NT0_COD    = NUT.NUT_CCONTR "
	cQry +=                                                       " AND NT0.D_E_L_E_T_ = ' ' "
	cQry +=                                                            " )) "

	If !Empty( aFiltros[nPCobraTip] ) // 10 - Tipo de Atividade - NRC
		cQry += " AND NRC_COBRAR = '" + aFiltros[nPCobraTip] + "' "
	EndIf

	If !Empty( aFiltros[nPGrCli] ) // 1 - Filtra Grupo
		cQry += " AND NUE.NUE_CGRPCL = '" + aFiltros[nPGrCli] + "' "
	EndIf
	
	If !Empty( aFiltros[nPClien] ) // 2 - Filtra Cliente
		cQry += " AND NUE.NUE_CCLIEN = '" + aFiltros[nPClien] + "' "
	EndIf
	
	If !Empty( aFiltros[nPLoja] ) // 3 - Filtra Loja
		cQry += " AND NUE.NUE_CLOJA = '" + aFiltros[nPLoja] + "' "
	EndIf
	
	If !Empty( aFiltros[nPCaso] ) // 4 - Filtra Caso
		cQry += " AND NUE.NUE_CCASO = '" + aFiltros[nPCaso] + "' "
	EndIf

	If !Empty( aFiltros[nPDtIni] ) // 6 - Data inicial 
		cQry += "  AND NUE.NUE_DATATS >= '" + DtoS( aFiltros[nPDtIni] ) + "' "
	EndIf

	If !Empty( aFiltros[nPDtFim] ) // 7 - Data Final
		cQry += "  AND NUE.NUE_DATATS <= '" + DtoS( aFiltros[nPDtFim] ) + "' "
	EndIf
	
	If !Empty( aFiltros[nPTipo] ) // 8 - Tipo de Atividade
		cQry += " AND NUE.NUE_CATIVI = '" + aFiltros[nPTipo] + "' "
	EndIf
	
	If !Empty( aFiltros[nPCobraLan] ) // 9 - Cobrar no Time Sheet?
		cQry += " AND NUE.NUE_COBRAR = '" + aFiltros[nPCobraLan] + "' "
	EndIf

	// Filtra Time Sheet no contrato e/ou no cliente
	If !Empty( aFiltros[nPCobraCtr] ) // 11 - Despesas cobráveis no contrato?
		//----------------
		// Monta subquery 
		//----------------
		cQry     := J145SubQry( cQry )
		lSubQry  := .T.
	
		Do Case
			Case aFiltros[nPCobraCtr] == "1" // Filtra somente despesas cobráveis no contrato
				cQry += " NTJCOBRAR = '" + STR0084 + "' " // "Sim"
		
			Case aFiltros[nPCobraCtr] == "2" // Filtra somente despesas NÃO cobráveis no contrato
				cQry += " NTJCOBRAR = '" + STR0085 + "' " // "Não"
		End Case
	EndIf
	
	If !Empty( aFiltros[nPCobraCli] ) // 12 - Despeasas cobráveis no cliente?
		//--------------------------------------------------------
		// Verifica se existe subquery e monta condição do WHERE
		//--------------------------------------------------------
		If lSubQry
			cCondic := " AND "
		Else
			cQry := J145SubQry( cQry )
		EndIf
	
		Do Case
			Case aFiltros[nPCobraCli] == "1" // Filtra somente despesas cobráveis no cliente
				cQry += AllTrim( cCondic ) + " NUBCOBRAR = '" + STR0084 + "' " // "Sim"

			Case aFiltros[nPCobraCli] == "2" // Filtra somente despesas NÃO cobráveis no cliente
				cQry += AllTrim( cCondic ) + " NUBCOBRAR = '" + STR0085 + "' " // "Não"
		End Case
	EndIf

Return cQry

//-------------------------------------------------------------------
/*/{Protheus.doc} J145SubQry
Monta subquery para filtrar despesas no contrato ou cliente
                                                                                                             
@param   cQry, caracter, Query principal

@author bruno.ritter
@since 18/04/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J145SubQry( cQry )
	Local cSubQry := ""
		
	cSubQry := " SELECT QRY.* FROM ( " +  CRLF 
	cSubQry += cQry + " ) QRY " + CRLF
	cSubQry += " WHERE "

Return ( cSubQry )

//-------------------------------------------------------------------
/*/{Protheus.doc} J145StruAdic
Estrutura adicional para incluir na tabela temporária caso exista na query. - Opcional
        Ex: aStruAdic[n][1] "NVE_SITUAC"     //Nome do campo
            aStruAdic[n][2] "Situação"       //Descrição do campo
            aStruAdic[n][3] "C"              //Tipo
            aStruAdic[n][4] 1                //Tamanho
            aStruAdic[n][5] 0                //Decimal
            aStruAdic[n][6] "@X"             //Picture

@return aStruAdic, array, Campos da estutrura adicional

@author bruno.ritter
@since 18/04/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function  J145StruAdic()
	Local aStruAdic := {}

	Aadd(aStruAdic, { "REC", "REC", "N", 100, 0,""})
	Aadd(aStruAdic, { "NRCCOBRAR" , STR0086 , "C", 3, 0, ""}) // "Cobra Ativ."
	Aadd(aStruAdic, { "NUBCOBRAR" , STR0088 , "C", 3, 0, ""}) // "Cobra Clien."
	Aadd(aStruAdic, { "NTJCOBRAR" , STR0087 , "C", 3, 0, ""}) // "Cobra Cont."

Return ( aStruAdic )

//-------------------------------------------------------------------
/*/{Protheus.doc} J145CmpAcBrw
Monta array simples de campos onde o X3_BROWSE está como NÃO e devem
ser considerados no Browse (independentemente do seu uso)

@return aCmpAcBrw, array, Campos onde o X3_BROWSE está como NÃO e devem
ser considerados no Browse

@author bruno.ritter
@since 18/04/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J145CmpAcBrw()
	Local aCmpAcBrw := {}

	aCmpAcBrw := {"NUE_COBRAR"}

Return ( aCmpAcBrw )

//-------------------------------------------------------------------
/*/{Protheus.doc} J145TitCpoBrw
Monta array com para considerar títulos de campos diferentes do SX3

@return aTitCpoBrw, array, Títulos a ser considerados no browse

@author bruno.ritter
@since 18/04/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J145TitCpoBrw()
	Local aTitCpoBrw := {}

	Aadd(aTitCpoBrw, {"NT0_COD", STR0083}) // "Cod. Contrato"

Return ( aTitCpoBrw )

//-------------------------------------------------------------------
/*/{Protheus.doc} J145NotBrw
Monta array para remover campos do browse

@return aCmpNotBrw, array, Campos para não aparecer no browse

@author bruno.ritter
@since 18/04/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J145NotBrw()
	Local aCmpNotBrw := {}
	Local cLojaAuto     := SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) //Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)

	Aadd(aCmpNotBrw, "REC")
	Aadd(aCmpNotBrw, "NRC_COBRAR")
	Aadd(aCmpNotBrw, "NUE_ACAOLD")
	Aadd(aCmpNotBrw, "NUE_CCLILD")
	Aadd(aCmpNotBrw, "NUE_CLJLD")
	Aadd(aCmpNotBrw, "NUE_CCSLD")
	Aadd(aCmpNotBrw, "NUE_PARTLD")
	Aadd(aCmpNotBrw, "NUE_CMOTWO")
	Aadd(aCmpNotBrw, "NUE_OBSWO")
	Aadd(aCmpNotBrw, "NUE_CDWOLD")

	If(cLojaAuto == "1")
		Aadd(aCmpNotBrw, "NUE_CLOJA")
	EndIf

Return ( aCmpNotBrw )
