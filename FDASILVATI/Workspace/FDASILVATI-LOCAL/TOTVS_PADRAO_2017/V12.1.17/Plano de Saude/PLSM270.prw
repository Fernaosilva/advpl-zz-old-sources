#DEFINE CRLF chr( 13 ) + chr( 10 )
#DEFINE THREADSLOCK GetNewPar( "MV_PLJOBMN", 5)

#Include "Plsmger.ch"
#Include "Colors.ch"
#Include "TopConn.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FILEIO.CH"
STATIC __nTotalGuiasLote	:= 0

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSM270
Monitoramento TISS

@author    Jonatas Almeida
@version   1.xx
@since     11/08/2016
/*/
//------------------------------------------------------------------------------------------
Function PLSM270() 
	local aCoors		:=	FWGetDialogSize( oMainWnd )
	local oPanelMain, oFWLayer
	private oDlgPrinc
	private oRelacB4M
	private oBrwPrinc
	private __aRet		:= {}
	
	dbSelectArea( "B4M" )
	B4M->( dbSetOrder( 1 ) )

	DEFINE MSDIALOG oDlgPrinc TITLE ".:: Monitoramento TISS - Arquivos ::." FROM aCoors[ 1 ], aCoors[ 2 ] TO aCoors[ 3 ], aCoors[ 4 ] PIXEL

	//--< Montagem da tela principal >---
	oFWLayer := FWLayer():New()
	oFWLayer:Init( oDlgPrinc,.F.,.T. )
	oFWLayer:AddLine( 'LIN_MAIN',100,.F. )
	oFWLayer:AddCollumn( 'COL_MAIN',100,.T.,'LIN_MAIN' )
	oPanelMain := oFWLayer:GetColPanel( 'COL_MAIN','LIN_MAIN' )
	
	//--< Browse Principal >---
	oBrwPrinc := FWMBrowse():New()
	oBrwPrinc:SetOwner( oPanelMain )
	oBrwPrinc:SetDescription( "Monitoramento TISS - Arquivos" )
	oBrwPrinc:SetAlias( "B4M" )
	oBrwPrinc:SetMenuDef( "PLSM270" )
	oBrwPrinc:DisableDetails()
	oBrwPrinc:ForceQuitButton()
	oBrwPrinc:SetProfileID( '0' )
	oBrwPrinc:SetWalkthru( .F. )
	oBrwPrinc:SetAmbiente( .F. )
	
	oBrwPrinc:addLegend( "B4M_STATUS == '1'", "WHITE",	"Processado (sem críticas)" )
	oBrwPrinc:addLegend( "B4M_STATUS == '2'", "PINK",	"Processado (criticado)" )
	oBrwPrinc:addLegend( "B4M_STATUS == '3'", "BROWN",	"Arq. envio (sem críticas)" )
	oBrwPrinc:addLegend( "B4M_STATUS == '4'", "BLACK",	"Arq. envio (criticado)" )
	oBrwPrinc:addLegend( "B4M_STATUS == '5'", "BLUE",	"Arq. retorno (sem críticas)" )
	oBrwPrinc:addLegend( "B4M_STATUS == '6'", "YELLOW",	"Arq. retorno (criticado)" )
	oBrwPrinc:addLegend( "B4M_STATUS == '7'", "RED",	"Arq. qualidade (criticado)" )
	oBrwPrinc:addLegend( "B4M_STATUS == '8'", "GREEN",	"Encerrado" )
	oBrwPrinc:addLegend( "B4M_STATUS == '9'", "ORANGE",	"Encerrado (reprocessado)." )

	oBrwPrinc:Activate()
	
	activate msDialog oDlgPrinc Center
Return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
MenuDef - MVC

@author    Jonatas Almeida
@version   1.xx
@since     11/08/2016
/*/
//------------------------------------------------------------------------------------------
Static Function MenuDef()
	Local aRotina := {}
	
	ADD OPTION aRotina Title 'Processar Envio'		Action 'staticCall( PLSM270,procEnvio )'	OPERATION MODEL_OPERATION_INSERT ACCESS 0
	ADD OPTION aRotina Title 'Gerar Arq. Envio'		Action 'PLSM270XTE'								OPERATION MODEL_OPERATION_INSERT ACCESS 0
	ADD OPTION aRotina Title 'Detalhar Arquivo'		Action 'msgRun( "Abrindo janela de detalhes...","Processando, por favor aguarde",{|| staticCall( PLSM270,PLSM270Det ) } )'	OPERATION MODEL_OPERATION_VIEW ACCESS 0
	ADD OPTION aRotina Title 'Imp. Arq. Retorno'	Action 'PLSM270XTR'								OPERATION MODEL_OPERATION_INSERT ACCESS 0
	ADD OPTION aRotina Title 'Imp. Arq. Qualidade'	Action 'PLSM270XTQ'								OPERATION MODEL_OPERATION_INSERT ACCESS 0
	ADD OPTION aRotina Title 'Rel. Monitoramento'	Action 'PLSR270'									OPERATION MODEL_OPERATION_INSERT ACCESS 0
	ADD OPTION aRotina Title 'Excluir'				Action 'staticCall( PLSM270,PLSM270EXC )'	OPERATION MODEL_OPERATION_DELETE ACCESS 0	
	ADD OPTION aRotina Title 'Reenvio Guias Criticadas' Action 'staticCall( PLSM270,envCritANS )'	OPERATION MODEL_OPERATION_INSERT ACCESS 0
	ADD OPTION aRotina Title 'Reprocessar Envio' Action 'staticCall( PLSM270,reprocMon )'	OPERATION MODEL_OPERATION_INSERT ACCESS 0
	// Ponto Entrada para adicionar rotinas no menu
	If( existBlock( "PLSTMON4" ) )
		aRotina := execBlock( "PLSTMON4",.F.,.F.,{ aRotina } )
	EndIf	
return aRotina

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
ModelDef - MVC

@author    Jonatas Almeida
@version   1.xx
@since     11/08/2016
/*/
//------------------------------------------------------------------------------------------
static function ModelDef()
	local oStruB4M := FWFormStruct( 1,'B4M',/*bAvalCampo*/,/*lViewUsado*/ )
	
	local oModel
	
	//--< DADOS DO LOTE >---
	oModel := MPFormModel():New( 'Monitoramento' )
	oModel:AddFields( 'MODEL_B4M',,oStruB4M )
		
	oModel:SetDescription( "Monitoramento TISS" )
	oModel:GetModel( 'MODEL_B4M' ):SetDescription( ".:: Monitoramento TISS ::." )
	oModel:SetPrimaryKey( { "B4M_FILIAL","B4M_SUSEP","B4M_CMPLOT","B4M_NUMLOT","B4M_NMAREN" } )

return oModel

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
ViewDef - MVC

@author    Jonatas Almeida
@version   1.xx
@since     11/08/2016
/*/
//------------------------------------------------------------------------------------------
static function ViewDef()
	Local oView     := nil
	Local oModel	:= FWLoadModel( 'PLSM270' )
	
	oView := FWFormView():New()
	oView:SetModel( oModel )
return oView

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSM270Det
Monta janela PLSM270Det - Detalhes do arquivo

@author    Jonatas Almeida
@version   1.xx
@since     11/08/2016
/*/
//------------------------------------------------------------------------------------------
static function PLSM270Det
	local oLayerGuia, oReGuiaB4M, oReGuiaB4O, oReGuiaB4P	// variaveis para os relacionamentos da guia
	local oPnlUpGuia, oPnlLDGuia, oPnlRDGuia				// variaveis para os paineis da guia
	local oBrwUpGuia, oBrwLDGuia, oBrwRDGuia				// variaveis para os browsers da guia
	
	local oLayerQual, oReQualB4M, oReQualB4O, oReQualB4P	// variaveis para os relacionamentos da qualidade
	local oPnlUpQual, oPnlLDQual, oPnlRDQual				// variaveis para os paineis da qualidade
	local oBrwUpQual, oBrwLDQual, oBrwRDQual				// variaveis para os browsers da qualidade
	
	local oPnlUpCon, oLayerCon, oPnlLDCon, oBrwUpCon
	local oReConB8Q, oReCriB8R, oPnlDCrit
	
	local aCoors	:= FWGetDialogSize( oMainWnd )
	local aSize		:= {}
	local aObjects	:= {}
	local aInfo		:= {}
	local aPosObj	:= {}
	
	local cAliasB4N	:= getNextAlias()
	local cAliasB4O	:= getNextAlias()
	local cAliasB4P	:= getNextAlias()
	local cAliasB8Q	:= getNextAlias()
	local cAliasB8R	:= getNextAlias()
	
	local lOpenB4N	:= .F.
	local lOpenB4O	:= .F.
	local lOpenB4P	:= .F.
	local lOpenB8Q  := .F.
	local lOpenB8R	:= .F.

	local aColB4N	:= {}
	local aColB4O	:= {}
	local aColB4P	:= {}
	local aColB8Q	:= {}
	local aColB8R	:= {}
	
	private oDlgSec
	
	DEFINE MSDIALOG oDlgSec TITLE ".:: Monitoramento TISS - Arquivos ::." FROM aCoors[ 1 ], aCoors[ 2 ] TO aCoors[ 3 ], aCoors[ 4 ] PIXEL
	
	//--< Define tamanho das abas superiores >---
	aSize := msAdvSize()
	
	aadd( aObjects,{ 100,100,.T.,.T. } )
	
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := msObjSize( aInfo,aObjects,.T. )

If B4M->(FieldPos("B4M_TIPENV")) > 0 .And. B4M->B4M_TIPENV == "4"
	//--< Cria as abas superiores >---
	aTFolder := { 'Contratos Preestabelecidos' }
	oTFolder := TFolder():New( 0,0,aTFolder,,oPnlUpCon,,,,.T.,,aPosObj[ 1 ][ 4 ],aPosObj[ 1 ][ 3 ] )

	//--< *** GUIAS *** >-------------------------------------------------------------------------------------------------
	//--< Divisao dos Flayers para as Guias >---
	oLayerCon := FWLayer():New()
	oLayerCon:Init( oTFolder:aDialogs[ 1 ],.F.,.T. )

	oLayerCon:AddLine( 'UP',60,.F. )
	oLayerCon:AddCollumn( 'ALLUP',100,.T.,'UP' )
	oPnlUpCon := oLayerCon:GetColPanel( 'ALLUP','UP' )
	
	oLayerCon:AddLine( 'DOWN',40,.F. )
	oLayerCon:AddCollumn( 'ALLDOWN',100,.T.,'DOWN' )
	oPnlDCrit := oLayerCon:getColPanel( 'ALLDOWN','DOWN' )
	
	//--< Painel Superior - Contratos >---
	oBrwUpCon := FWMBrowse():New()
	oBrwUpCon:SetOwner( oPnlUpCon )
	oBrwUpCon:SetDescription( "Contratos" )
	oBrwUpCon:SetAlias( "B8Q" )
	oBrwUpCon:SetMenuDef( '' )
	oBrwUpCon:DisableDetails()
	oBrwUpCon:SetProfileID( '1' )
	oBrwUpCon:SetWalkthru( .F. )
	oBrwUpCon:SetAmbiente( .F. )
	oBrwUpCon:Activate()
	
	//--< Painel Inferior - Criticas >---
	oBrwDCrit := FWMBrowse():New()
	oBrwDCrit:SetOwner( oPnlDCrit )
	oBrwDCrit:SetDescription( "Criticas" )
	oBrwDCrit:SetAlias( "B8R" )
	oBrwDCrit:SetMenuDef( '' )
	oBrwDCrit:DisableDetails()
	oBrwDCrit:SetProfileID( '2' )
	oBrwDCrit:SetWalkthru( .F. )
	oBrwDCrit:SetAmbiente( .F. )
	oBrwDCrit:Activate()
	
	//--< Relacionamento: Arquivos X Contratos >---
	oReConB8Q := FWBrwRelation():New()
	oReConB8Q:AddRelation( oBrwPrinc,oBrwUpCon, {;
		{ "B8Q_FILIAL","B4M_FILIAL"	},;
		{ "B8Q_SUSEP","B4M_SUSEP"	},;
		{ "B8Q_CMPLOT","B4M_CMPLOT"	},;
		{ "B8Q_NUMLOT","B4M_NUMLOT"	} } )
	oReConB8Q:Activate()
	
	//--< Relacionamento: Contratos X Criticas >---
	oReCriB8R := FWBrwRelation():New()
	oReCriB8R:AddRelation( oBrwUpCon,oBrwDCrit, {;
		{ "B8R_FILIAL","B8Q_FILIAL"	},;
		{ "B8R_SUSEP","B8Q_SUSEP"	},;
		{ "B8R_CMPLOT","B8Q_CMPLOT"	},;
		{ "B8R_NUMLOT","B8Q_NUMLOT"	},;
		{ "B8R_IDEPRE","B8Q_IDEPRE"	},;
		{ "B8R_CPFCNP","B8Q_CPFCNP"	},;
		{ "B8R_IDCOPR","B8Q_IDCOPR"	} } )
	oReCriB8R:Activate()
	
	if( select( cAliasB8Q ) <= 0 )
		lOpenB8Q := chkFile( "B8Q",.F.,cAliasB8Q )
	endIf
	
	if( select( cAliasB8R ) <= 0 )
		lOpenB8R := chkFile( "B8R",.F.,cAliasB8R )
	endIf	

	aCpoB8Q	:= {}
	aColB8Q := getCPOs( @aCpoB8Q,"B8Q" )

	aCpoB8R	:= {}
	aColB8R := getCPOs( @aCpoB8R,"B8R" )

Else
	//--< Cria as abas superiores >---
	aTFolder := { 'Guias','Qualidade' }
	oTFolder := TFolder():New( 0,0,aTFolder,,oPnlUpGuia,,,,.T.,,aPosObj[ 1 ][ 4 ],aPosObj[ 1 ][ 3 ] )

	//--< *** GUIAS *** >--
	//--< Divisao dos Flayers para as Guias >---
	oLayerGuia := FWLayer():New()
	oLayerGuia:Init( oTFolder:aDialogs[ 1 ],.F.,.T. )

	oLayerGuia:AddLine( 'UP',50,.F. )
	oLayerGuia:AddCollumn( 'ALLUP',100,.T.,'UP' )
	oPnlUpGuia := oLayerGuia:GetColPanel( 'ALLUP','UP' )
	
	oLayerGuia:AddLine( 'DOWN',50,.F. )
	oLayerGuia:AddCollumn( 'LEFTDOWN',50,.T.,'DOWN' )
	oLayerGuia:AddCollumn( 'RIGHTDOWN',50,.T.,'DOWN' )
	
	oPnlLDGuia	:= oLayerGuia:getColPanel( 'LEFTDOWN','DOWN' )
	oPnlRDGuia	:= oLayerGuia:getColPanel( 'RIGHTDOWN','DOWN' )
	
	//--< Painel Superior - Guias >---
	oBrwUpGuia := FWMBrowse():New()
	oBrwUpGuia:SetOwner( oPnlUpGuia )
	oBrwUpGuia:SetDescription( "Guias" )
	oBrwUpGuia:SetAlias( "B4N" )
	oBrwUpGuia:SetMenuDef( 'PLSM270B4N' )
	oBrwUpGuia:DisableDetails()
	oBrwUpGuia:SetProfileID( '1' )
	oBrwUpGuia:SetWalkthru( .F. )
	oBrwUpGuia:SetAmbiente( .F. )
	oBrwUpGuia:AddLegend( "B4N_STATUS == '1'","GREEN","Não criticado" )
	oBrwUpGuia:AddLegend( "B4N_STATUS == '2' .AND. ( B4N_ORIERR == ' ' .OR. B4N_ORIERR == '1' )", "RED",	"Criticado pelo sistema" )
	oBrwUpGuia:AddLegend( "B4N_STATUS == '2' .AND. B4N_ORIERR == '2'", "ORANGE",	"Criticado pelo retorno" )
	oBrwUpGuia:AddLegend( "B4N_STATUS == '2' .AND. B4N_ORIERR == '3'", "YELLOW",	"Criticado pela Qualidade " )
	oBrwUpGuia:Activate()

	//--< Painel Inferior Esquerdo >---
	oBrwLDGuia := FWMBrowse():New()
	oBrwLDGuia:SetOwner( oPnlLDGuia )
	oBrwLDGuia:SetDescription( "Procedimentos" )
	oBrwLDGuia:SetMenuDef( "PLSM270B4O" )
	oBrwLDGuia:SetAlias( "B4O" )
	oBrwLDGuia:SetProfileID( "2" )
	oBrwLDGuia:DisableDetails()
	oBrwLDGuia:SetWalkthru( .F. )
	oBrwLDGuia:SetAmbiente( .F. )

	oBrwLDGuia:AddLegend( "B4O_STATUS == '1'", "GREEN",	"Não criticado" )
	oBrwLDGuia:AddLegend( "B4O_STATUS == '2' .AND. ( B4O_ORIERR == ' ' .OR. B4O_ORIERR == '1' )", "RED",	"Criticado pelo sistema" )
	oBrwLDGuia:AddLegend( "B4O_STATUS == '2' .AND. B4O_ORIERR == '2'", "ORANGE",	"Criticado pelo retorno" )
	oBrwLDGuia:AddLegend( "B4O_STATUS == '2' .AND. B4O_ORIERR == '3'", "YELLOW",	"Criticado pela Qualidade " )
	oBrwLDGuia:Activate()
	
	//--< Painel Inferior Direito >---
	oBrwRDGuia := FWMBrowse():New()
	oBrwRDGuia:SetOwner( oPnlRDGuia )
	oBrwRDGuia:SetDescription( "Críticas" )
	oBrwRDGuia:SetMenuDef( '' )
	oBrwRDGuia:DisableDetails()
	oBrwRDGuia:SetAlias( "B4P" )
	oBrwRDGuia:SetProfileID( '3' )
	oBrwRDGuia:SetWalkthru( .F. )
	oBrwRDGuia:SetAmbiente( .F. )
	oBrwRDGuia:ForceQuitButton()
	oBrwRDGuia:Activate()
	
	//--< Relacionamento: Arquivos X Guias >---
	oReGuiaB4M := FWBrwRelation():New()
	oReGuiaB4M:AddRelation( oBrwPrinc,oBrwUpGuia, {;
		{ "B4N_FILIAL","B4M_FILIAL"	},;
		{ "B4N_SUSEP","B4M_SUSEP"	},;
		{ "B4N_CMPLOT","B4M_CMPLOT"	},;
		{ "B4N_NUMLOT","B4M_NUMLOT"	} } )
	oReGuiaB4M:Activate()
	
	//--< Relacionamento: Guias X Itens >---
	oReGuiaB4O := FWBrwRelation():New()
	oReGuiaB4O:AddRelation( oBrwUpGuia,oBrwLDGuia, {;
		{ "B4O_FILIAL","B4N_FILIAL" },;
		{ "B4O_SUSEP" ,"B4N_SUSEP"	},;
		{ "B4O_CMPLOT","B4N_CMPLOT"	},;
		{ "B4O_NUMLOT","B4N_NUMLOT"	},;
		{ "B4O_NMGOPE","B4N_NMGOPE"	},;
		{ "B4O_CODRDA","B4N_CODRDA"	} } )
	oReGuiaB4O:Activate()
		
	//--< Relacionamento: Guias X Criticas >---
	oReGuiaB4P := FWBrwRelation():New()
	oReGuiaB4P:AddRelation( oBrwUpGuia,oBrwRDGuia, {;
		{ "B4P_FILIAL","B4N_FILIAL"	},;
		{ "B4P_SUSEP" ,"B4N_SUSEP"	},;
		{ "B4P_CMPLOT","B4N_CMPLOT"	},;	
		{ "B4P_NUMLOT","B4N_NUMLOT"	},;			
		{ "B4P_NMGOPE","B4N_NMGOPE"	} } ) 
	oReGuiaB4P:Activate()

	//--< *** QUALIDADE *** >--
	//--< Divisao dos Flayers para Qualidade >---
	oLayerQual := FWLayer():New()
	oLayerQual:Init( oTFolder:aDialogs[ 2 ],.F.,.T. )

	oLayerQual:AddLine( 'UP',50,.F. )
	oLayerQual:AddCollumn( 'ALLUP',100,.T.,'UP' )
	oPnlUpQual := oLayerQual:GetColPanel( 'ALLUP','UP' )
	
	oLayerQual:AddLine( 'DOWN',50,.F. )
	oLayerQual:AddCollumn( 'LEFTDOWN',50,.T.,'DOWN' )
	oLayerQual:AddCollumn( 'RIGHTDOWN',50,.T.,'DOWN' )
	
	oPnlLDQual	:= oLayerQual:getColPanel( 'LEFTDOWN','DOWN' )
	oPnlRDQual	:= oLayerQual:getColPanel( 'RIGHTDOWN','DOWN' )
	
	if( select( cAliasB4N ) <= 0 )
		lOpenB4N := chkFile( "B4N",.F.,cAliasB4N )
	endIf

	if( select( cAliasB4O ) <= 0 )
		lOpenB4O := chkFile( "B4O",.F.,cAliasB4O )
	endIf
	
	if( select( cAliasB4P ) <= 0 )
		lOpenB4P := chkFile( "B4P",.F.,cAliasB4P )
	endIf	

	aCpoB4N	:= {}
	aColB4N := getCPOs( @aCpoB4N,"B4N" )
	
	aCpoB4O	:= {}
	aColB4O := getCPOs( @aCpoB4O,"B4O" )
	
	aCpoB4P	:= {}
	aColB4P := getCPOs( @aCpoB4P,"B4P" )
	
	//--< Painel Superior - Qualidade >---
	oBrwUpQual := FWMBrowse():New()
	oBrwUpQual:SetOwner( oPnlUpQual )
	oBrwUpQual:SetDescription( "Qualidade" )
	oBrwUpQual:SetAlias( cAliasB4N )
	oBrwUpQual:SetMenuDef( '' )
	oBrwUpQual:DisableDetails()
	oBrwUpQual:SetFilterDefault( "('"+ cAliasB4N +"')->( B4N_ORIERR ) == '3'" )
	oBrwUpQual:SetProfileID( '4' )
	oBrwUpQual:AddLegend( "B4N_STATUS == '1'", "GREEN",	"Não criticado" )
	oBrwUpQual:AddLegend( "B4N_STATUS == '2' .AND. ( B4N_ORIERR == ' ' .OR. B4N_ORIERR == '1' )", "RED",	"Criticado pelo sistema" )
	oBrwUpQual:AddLegend( "B4N_STATUS == '2' .AND. B4N_ORIERR == '2'", "ORANGE",	"Criticado pelo retorno" )
	oBrwUpQual:AddLegend( "B4N_STATUS == '2' .AND. B4N_ORIERR == '3'", "YELLOW",	"Criticado pela Qualidade " )
	oBrwUpQual:SetColumns( aColB4N )
	oBrwUpQual:Activate()

	//--< Painel Inferior Esquerdo >---
	oBrwLDQual := FWMBrowse():New()
	oBrwLDQual:SetOwner( oPnlLDQual )
	oBrwLDQual:SetDescription( "Procedimentos" )
	oBrwLDQual:SetAlias( cAliasB4O )
	oBrwLDQual:SetMenuDef( "PLSM270B4O" )
	oBrwLDQual:DisableDetails()
	oBrwLDQual:SetProfileID( '5' )
	oBrwLDQual:AddLegend( "B4O_STATUS == '1'", "GREEN",	"Não criticado" )
	oBrwLDQual:AddLegend( "B4O_STATUS == '2' .AND. ( B4O_ORIERR == ' ' .OR. B4O_ORIERR == '1' )", "RED",	"Criticado pelo sistema" )
	oBrwLDQual:AddLegend( "B4O_STATUS == '2' .AND. B4O_ORIERR == '2'", "ORANGE",	"Criticado pelo retorno" )
	oBrwLDQual:AddLegend( "B4O_STATUS == '2' .AND. B4O_ORIERR == '3'", "YELLOW",	"Criticado pela Qualidade " )
	oBrwLDQual:SetColumns( aColB4O )
	oBrwLDQual:Activate()

	//--< Painel Inferior Direito >---
	oBrwRDQual := FWMBrowse():New()
	oBrwRDQual:SetOwner( oPnlRDQual )
	oBrwRDQual:SetDescription( "Críticas" )
	oBrwRDQual:SetAlias( cAliasB4P )
	oBrwRDQual:SetColumns( aColB4P )
	oBrwRDQual:SetMenuDef( '' )
	oBrwRDQual:DisableDetails()
	oBrwRDQual:SetFilterDefault( "('"+ cAliasB4P +"')->( B4P_ORIERR ) == '3'" )
	oBrwRDQual:SetProfileID( '6' )
	oBrwRDQual:SetWalkthru( .F. )
	oBrwRDQual:SetAmbiente( .F. )
	oBrwRDQual:Activate()
	
	//--< Relacionamento: Arquivos X Qualidade >---
	oReQualB4M := FWBrwRelation():New()
	oReQualB4M:AddRelation( oBrwPrinc,oBrwUpQual, {;
		{ "B4N_FILIAL","B4M_FILIAL"	},;
		{ "B4N_SUSEP","B4M_SUSEP"	},;
		{ "B4N_CMPLOT","B4M_CMPLOT"	},;
		{ "B4N_NUMLOT","B4M_NUMLOT"	} } )
	oReQualB4M:Activate()
	
	//--< Relacionamento: Qualidade X Itens >---
	oReQualB4O := FWBrwRelation():New()
	oReQualB4O:AddRelation( oBrwUpQual,oBrwLDQual, {;
		{ "B4O_FILIAL","B4N_FILIAL" },;
		{ "B4O_SUSEP" ,"B4N_SUSEP"	},;
		{ "B4O_CMPLOT","B4N_CMPLOT"	},;
		{ "B4O_NUMLOT","B4N_NUMLOT"	},;
		{ "B4O_NMGOPE","B4N_NMGOPE"	},;
		{ "B4O_CODRDA","B4N_CODRDA"	} } )
	oReQualB4O:Activate()
	
	//--< Relacionamento: Qualidade X Criticas >---
	oReQualB4P := FWBrwRelation():New()
	oReQualB4P:AddRelation( oBrwUpQual,oBrwRDQual, {;
		{ "B4P_FILIAL","B4N_FILIAL"	},;
		{ "B4P_SUSEP" ,"B4N_SUSEP"	},;
		{ "B4P_NUMLOT","B4N_NUMLOT"	},;
		{ "B4P_CMPLOT","B4N_CMPLOT"	},;		
		{ "B4P_NMGOPE","B4N_NMGOPE"	} } )
	oReQualB4P:Activate()
EndIf	
	
	
	activate MsDialog oDlgSec Center
	
return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} procEnvio
Processa arquivo de envio - TISS

@author    Jonatas Almeida
@version   1.xx
@since     15/08/2016
/*/
//------------------------------------------------------------------------------------------
static function procEnvio()

local cTitulo	:= "Processa arquivo de envio - TISS"
local cTexto	:= CRLF + CRLF + "Esta é a opção que irá efetuar a leitura das tabelas de contas médicas do PLS," + CRLF +;
	"processar as informações encontradas para a gravação das tabelas de" + CRLF +;
	"monitoramento com as informações a serem enviadas."
local aOpcoes	:= { "Processar","Cancelar" }
local nTaman	:= 3
local nOpc		:= aviso( cTitulo,cTexto,aOpcoes,nTaman )
local nOpcao	:= 1
local lRet		:= .T.
local nTipoEnvio := 1

Private oProcess

__nTotalGuiasLote	:= 0 

If B4N->(FieldPos("B4N_DIAUTI")) <= 0	
	Aviso( "Atenção","Para a execução da rotina, é necessária a criação do(s) campo(s): B4N_DIAUTI",{ "Ok" }, 2 )
	Return	
EndIf

if( nOpc == 1 )
	if( pergEnvio(@nTipoEnvio) )
			//--< Cria registro no Monitoramento TISS - B4M >---
			If nTipoEnvio == 1//Guias monitoramento
			oProcess := msNewProcess():New( { | lEnd | PLSM270JOB( @lEnd ) } , "Processando" , "Aguarde..." , .F. )
			oProcess:Activate()
			ElseIf B4M->(FieldPos("B4M_TIPENV")) > 0 .And. nTipoEnvio == 4//Valor preestabelecido
				PROVLRPREE()
			Else
				MsgInfo("Ambiente desatualizado para a opção Valor Preestabelecido." + CRLF + "Execute o compatibilizador updplshu.")
			EndIf
	endIf
endIf

return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} pergEnvio
Perguntas para composicao do arquivo de envio

@author    Jonatas Almeida
@version   1.xx
@since     15/08/2016
/*/
//------------------------------------------------------------------------------------------
static function pergEnvio(nTipoEnvio)
	local lRet			:= .F.
	local aPergs		:= {}
	local aLocDig		:= {}
	local cOperadora	:= space( 04 )
	local cAno			:= space( 04 )
	local cMes			:= space( 02 )
	local cRDADe		:= space( 06 )
	local cRDAAte		:= space( 06 )
	local cProtDe		:= space( 08 )
	local cProtAte		:= space( 08 )
	local cDias			:= space( 02 )
	local cANS			:= "1"
	local cLocNew		:= ""
	local cSituac		:= "2"
	local nEstorno		:= 2
	local nExclusao		:= 2
	local nX			:= 1
	local nTpDtProc		:= "1" //Tipo de data de processamento 1- Reconhecimento da guia e Emissao do Titulo; 2 - Analise da guia e Baixa do titulo
	Private cLocDig		:= space( 250 ) // Necessário ser private pois eh utilizado no CONPAD1
	Default nTipoEnvio	:= 1//1-Guias monitoramento; 4-Valor preestabelecio; 3-Fornecimento Direto
	
	//====================================================================================
	//SEMPRE QUE ALTERAR ALGO AQUI, ALTERAR TAMBEM NA ROTINA pergCriANS() e PLSM270REP() 
	//====================================================================================
	aadd(/*01*/ aPergs,{ 1,"Operadora",cOperadora,"@!",'.T.','B39PLS',/*'.T.'*/,40,.T. } )
	aadd(/*02*/ aPergs,{ 1,"Ano Competência",cAno,"@R 9999",'.T.',,/*'.T.'*/,40,.T. } )
	aadd(/*03*/ aPergs,{ 1,"Mês Competência",cMes,"@R 99",'.T.',,/*'.T.'*/,40,.T. } )
	aadd(/*04*/ aPergs,{ 1,"RDA De",cRDADe,"@!",'.T.','BAUPLS',/*'.T.'*/,40,.F. } )
	aadd(/*05*/ aPergs,{ 1,"RDA Até",cRDAAte,"@!",'.T.','BAUPLS',/*'.T.'*/,40,.T. } )
	aadd(/*06*/ aPergs,{ 1,"Local Digit",cLocDig,"@!",'.T.','BCGMON',/*'.T.'*/,100,.T. } )
	aadd(/*07*/ aPergs,{ 1,"Protocolo De",cProtDe,"@!",'.T.','BC1PLS',/*'.T.'*/,40,.F. } )
	aadd(/*08*/ aPergs,{ 1,"Protocolo Até",cProtAte,"@!",'.T.','BC1PLS',/*'.T.'*/,40,.T. } )
	aadd(/*09*/ aPergs,{ 2,"Considera Guias Estornadas",nEstorno,{ "1=Sim","2=Nao" },50,/*'.T.'*/,.T. } )
	aadd(/*10*/ aPergs,{ 2,"Gerar como Exclusão",nExclusao,{ "1=Sim","2=Nao" },50,/*'.T.'*/,.T. } )
	aadd(/*11*/ aPergs,{ 2,"Somente Us.Inf.ANS",cANS,{ "1=Sim","2=Nao" },50,/*'.T.'*/,.T. } )
	aadd(/*12*/ aPergs,{ 1,"Qtd. Dias Retroativo",cDias,"@R 99",'.T.',,/*'.T.'*/,40,.F. } )
	aadd(/*13*/ aPergs,{ 2,"Cons Data de Proces",nTpDtProc,{ "1=Reconh/Emiss","2=Anali/Baixa" },50,/*'.T.'*/,.T. } )
	aadd(/*14*/ aPergs,{ 2,"Tipo de processamento",nTipoEnvio,{ "1=Guias Monit.","4=Vlr. Preestabelecido" },60,/*'.T.'*/,.T. } )
	aadd(/*15*/ aPergs,{ 2,"Cons. Guia Bloq.",cSituac,{ "1=Sim","2=Nao" },50,/*'.T.'*/,.T. } )
	
	if( paramBox( aPergs,"Parâmetros - Processa arquivo de envio ANS",__aRet,/*bOK*/,/*aButtons*/,/*lCentered*/,/*nPosX*/,/*nPosy*/,/*oDlgWizard*/,/*cLoad*/'PLSM270',/*lCanSave*/.T.,/*lUserSave*/.T. ) )
		if( validPergEnvio( __aRet ) )
			nTipoEnvio := Iif(valtype(__aRet[14])=="N",__aRet[14],Val(__aRet[14]))
			lRet := .T.
		else
			lRet := pergEnvio()
		endIf
	
		If !Empty(__aRet[6])
			aLocDig := strtokarr(AllTrim(__aRet[6]),",")
			For nX = 1 To Len(aLocDig)
				cLocNew += "'" + aLocDig[nX] + "'"
				If nX <> Len(aLocDig)
					cLocNew += ","
				EndIf
			Next		
			__aRet[6] := "( " + cLocNew + " )"
		EndIf
	endIf
	
return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} validPergEnvio
Validador de perguntas antes de processar o arquivo de envio

@author    Jonatas Almeida
@version   1.xx
@since     15/08/2016
/*/
//------------------------------------------------------------------------------------------
Static function validPergEnvio( __aRet )
	local nx
	local lRet		:= .T.
	local cMsgErro	:= "Corrija os itens abaixo antes de prosseguir:" + CRLF + CRLF
	local aArea
	
	for nx:=1 to len( __aRet )
		if( nx == 1 )
			aArea := getArea()
			
			BA0->( dbSetOrder( 1 ) )
			if!( BA0->( dbSeek( xFilial( "BA0" ) + allTrim( __aRet[ 1 ] ) ) ) )
				lRet		:= .F.
				cMsgErro += " - Parâmetro 'Operadora' não cadastrado;" + CRLF
			endIf
			
			restArea( aArea )
		elseif( nx == 2 .and. !empty( __aRet[ 2 ] ) .and. len( allTrim( __aRet[ 2 ] ) ) < 4 )
			lRet		:= .F.
			cMsgErro += " - Parâmetro 'Ano Competência' preenchido incorretamente;" + CRLF
		elseif( nx == 3 .and. !empty( __aRet[ 3 ] ) .and. !allTrim( strZero( val( __aRet[ 3 ] ),2 ) ) $ "01|02|03|04|05|06|07|08|09|10|11|12" )
			lRet		:= .F.
			cMsgErro += " - Parâmetro 'Mês Competência' preenchido incorretamente;" + CRLF
		elseif( nx == 13 .And. Empty( __aRet[ 13 ]) )
			lRet		:= .F.
			cMsgErro += " - Parâmetro 'Cons Data de Proces' não foi preenchido;"
		endIf
	next nx
	
	if( !lRet )
		alert( cMsgErro )
	endIf
return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} PL270QUERY
Query do monitoramento

@author  Lucas Nonato
@version P11
@since   10/04/2017
/*/
//-------------------------------------------------------------------
Static Function PL270QUERY(lPeg, cPeg, nOpcao, lPeg10k, cNumDe, cNumAte)
Local cSql 		:= ""
Local cSusep    := ""
Local cDtIni	:= __aRet[ 2 ] + __aRet[ 3 ] + '01'	
Local aPegs		:= {}
Local nCmpAlt	:= GetNewPar( "MV_PLMONAL", 90)
Local lDTHRLB	:= IIf( (BCI->(FieldPos("BCI_DTHRLB")) > 0 .And. GetNewPar("MV_STATISS",.F.)) , .T., .F.)
Local cSituac	:= ""
Local lOdonto	:= GetNewPar("MV_PLATIOD","0") == "1"
DEFAULT lPeg	:= .F.
DEFAULT cPeg 	:= ""
DEFAULT nOpcao	:= 1
DEFAULT lPeg10k	:= .F.
DEFAULT cNumDe	:= ""
DEFAULT cNumAte	:= ""

BA0->( dbSetOrder( 1 ) )	// BA0_FILIAL, BA0_CODIDE, BA0_CODINT
BA0->( dbSeek( xFilial( "BA0" ) + allTrim( __aRet[ 1 ] ) ) )
cSusep := BA0->BA0_SUSEP
cSituac := __aRet[ 15 ]//1-Guias ativas; 2-Guias diferente de canceladas (ativas e bloqueadas)
If Val(__aRet[ 12 ]) > 0
	cDtIni := DTOS(STOD(cDtIni)-Val(__aRet[ 12 ]))//Quantidade de dias retroativos da data inicial da competencia que esta sera processada
EndIf

Do Case
	
Case nOpcao == 1 //Primeiro processamento da guia BD5_LOTMOP e BD5_LOTMOF vazios

	If lPeg
		cSql += " SELECT BD6_CODOPE, BD6_CODLDP, BD6_CODPEG,BD6_TIPGUI, COUNT(1) QTDE "	
	Else
		cSql += " SELECT "
		//--< DADOS DO PROTOCOLO >---
		cSql += " BCI_DATREC, "
		//--< DADOS DA GUIA >---
		cSql += " BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_TIPGUI, BD5_TPGRV, BD5_TIPADM, BD5_TIPPRE, BD5_NUMIMP, BD6_SEQIMP, "
		cSql += " BD6_TPGRV, BD5_INDACI, BD5_TIPATE, BD5_DTPAGT, BD6_VLRAPR, BD7_VLRMAN, BD5_TIPCON, BD7_MOTBLO, BD5_GUESTO, BD5_ESTORI, BD5_LOTMOE, BD5_LOTMOP, "
		cSql += " BD5_DATSOL, BD5.R_E_C_N_O_ REG, BD6_OPEORI, BD6_VLRPAG, BD6_VLRGLO, BD6_BLOCPA, BD7_PERCEN, BD5_TIPFAT, BD5_LOTMOF, "
		//--< DADOS DA REDE DE ATENDIMENTO >---
		cSql += " BD6_CODRDA, BD5_TIPPRE, BD5_CODLOC, BD5_LOCAL, BD5_CODESP, BD7_CODESP, BAU_MUN, BAU_OBRPTO, BAU_CODIGO, BAU_TIPPRE, BAU_CNES, "
		//--< DADOS DO BENEFICIARIO >---
		cSql += " BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO, "
		//--< DADOS DO PROCEDIMENTO >---
		cSql += " BD6_CODPRO, BD6_QTDPRO, BD6_DATPRO, BR8_TPPROC, BD7_VLRAPR, BD5_DATPRO, BD6_DENREG, BD6_FADENT, BD6_CODPAD, BD6_CODTAB, "
		cSql += " BR8_CODPSA, BR8_CODPAD, BD7_DATPRO, " + Iif(lOdonto,"B04_TIPO,","") +  " BR8_ODONTO, "
		//--< VALORES DE COPARTICIPACAO >---
		cSql += " BD6_VLRPF, BD6_VLRTPF, BD7_VLRTPF, "
		//--< VALORES DE PAGAMENTO >---
		cSql += " BD7_VLRPAG, BD7_CODRDA, BD6_NFE, BD7_LIBERA, BD7_FASE, BD7_SITUAC, BD7_BLOPAG,BD7_RECSIP,"
		//--< VALORES DE GLOSA >---
		cSql += " BD7_VLRGLO, BD5_DTDIGI, " + Iif(lDTHRLB,"BCI_DTHRLB, ","")
		//--< VARIAVEIS AUXILIARES >---
		cSql += " BD7_OPELOT, BD7_NUMLOT, BD7_CODRDA , BD5_GUIINT, BD5_GUIPRI, BD7_CODUNM "
	EndIf
	
	cSql += " FROM " + RetSqlName("BA0") + " BA0 "
	//TIPOS DE GUIA
	cSql += " INNER JOIN " + RetSqlName("BCL") + " BCL "
	cSql += " ON BCL_FILIAL = '" + xFilial("BCL") + "' "
	cSql += " AND BCL_CODOPE = BA0_CODIDE || BA0_CODINT "
	cSql += " AND BCL.D_E_L_E_T_ = ' ' "
	//LOCAIS DE ATENDIMENTO
	cSql += " INNER JOIN " + RetSqlName("BCG") + " BCG "
	cSql += " ON BCG_FILIAL = '" + xFilial("BCG") + "' "
	cSql += " AND BCG_CODOPE = BCL_CODOPE "
	cSql += " AND BCG.D_E_L_E_T_ = ' ' "
	//RDAs DA OPERADORA
	cSql += " INNER JOIN " + RetSqlName("BAW") + " BAW "
	cSql += " ON BAW_FILIAL = '" + xFilial("BAW") + "' "
	cSql += " AND BAW_CODINT = BCL_CODOPE "
	cSql += " AND BAW.D_E_L_E_T_ = ' ' "
	//RDA
	cSql += " INNER JOIN " + RetSqlName("BAU") + " BAU "
	cSql += " ON BAU_FILIAL = '" + xFilial("BAU") + "' "
	cSql += " AND BAU_CODIGO BETWEEN '" + __aRet[ 4 ] + "' AND '" + __aRet[ 5 ] + "' " //RDA de ? RDA ate ?
	cSql += " AND BAU_CODIGO = BAW_CODIGO "
	cSql += " AND BAU.D_E_L_E_T_ = ' ' "
	//PROTOCOLOS (indice F - BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODRDA+BCI_TIPGUI+DTOS(BCI_DTDIGI) )
	cSql += " INNER JOIN " + RetSqlName("BCI") + " BCI "
	cSql += " ON BCI_FILIAL = '" + xFilial("BCI") + "' "
	If lPeg
		cSql += " AND BCI_CODPEG BETWEEN '" + __aRet[ 7 ] + "' AND '" + __aRet[ 8 ] + "' " //Protocolo de ? 
	Else
		cSql += " AND BCI_CODPEG = '" + cPeg + "' " 
	EndIf
	cSql += " AND BCI_CODOPE = BCL_CODOPE "
	cSql += " AND BCI_CODLDP IN " + __aRet[ 6 ] + " "  //Local de Digitação de ? 
	cSql += " AND BCI_CODRDA = BAU_CODIGO "
	cSql += " AND BCI_TIPGUI = BCL_TIPGUI "
	cSql += " AND BCI_CODLDP = BCG_CODLDP "
	
	If lDTHRLB
		cSql += " AND SUBSTRING(BCI_DTHRLB,1,8) BETWEEN '" + __aRet[ 2 ] + __aRet[ 3 ] + "01' AND '" + __aRet[ 2 ] + __aRet[ 3 ] + "31' "
	Else	
		cSql += " AND BCI_DTDIGI BETWEEN '" + __aRet[ 2 ] + __aRet[ 3 ] + "01' AND '" + __aRet[ 2 ] + __aRet[ 3 ] + "31' "
	EndIf
	
	cSql += " AND BCI.D_E_L_E_T_ = ' ' "
	cSql += " INNER JOIN " + RetSqlName("BD5") + " BD5 "
	cSql += " ON BD5_FILIAL = '" + xFilial("BD5") + "' "
	cSql += " AND BD5_CODOPE = BCI_CODOPE "
	cSql += " AND BD5_CODLDP = BCI_CODLDP "
	cSql += " AND BD5_CODPEG = BCI_CODPEG "
	cSql += " AND BD5_CODRDA = BCI_CODRDA "
	If cSituac == "1"
		cSql += " AND BD5_SITUAC <> '2' "//1=Ativa;2=Cancelada;3=Bloqueada
	Else
		cSql += " AND BD5_SITUAC = '1' "//1=Ativa;2=Cancelada;3=Bloqueada
	EndIf
	If lDTHRLB
		cSql += " AND BD5_FASE = '4' "
	Else	
		cSql += " AND BD5_FASE IN ('3','4') "
	EndIf
	cSql += " AND (BD5_LOTMOP = ' ' AND BD5_LOTMOF = ' ') "	
	cSql += " AND BD5_TIPGUI NOT IN ('04','10') " // Reembolso e Recurso de Glosa "	
	cSql += " AND BD5.D_E_L_E_T_ = ' ' "
	cSql += " INNER JOIN " + RetSqlName("BD6") + " BD6 "
	cSql += " ON BD6_FILIAL = '" + xFilial("BD6") + "' "
	cSql += " AND BD6_CODOPE = BD5_CODOPE "
	cSql += " AND BD6_CODLDP = BD5_CODLDP "
	cSql += " AND BD6_CODPEG = BD5_CODPEG "
	If !Empty(cNumAte)
		cSql += " AND BD6_NUMERO = BD5_NUMERO "
		cSql += " AND BD6_NUMERO >= '" + cNumDe + "' AND BD6_NUMERO < '" + cNumAte + "' "
	Else	
		cSql += " AND BD6_NUMERO = BD5_NUMERO "
	EndIf
	cSql += " AND BD6_ORIMOV = BD5_ORIMOV "
	cSql += " AND BD6.D_E_L_E_T_ = ' ' "
	cSql += " INNER JOIN " + RetSqlName("BD7") + " BD7 "
	cSql += " ON BD7_FILIAL = '" + xFilial("BD7") + "' "
	cSql += " AND BD7_CODOPE = BD6_CODOPE "
	cSql += " AND BD7_CODLDP = BD6_CODLDP "
	cSql += " AND BD7_CODPEG = BD6_CODPEG "
	cSql += " AND BD7_NUMERO = BD6_NUMERO "
	cSql += " AND BD7_ORIMOV = BD6_ORIMOV "
	cSql += " AND BD7_SEQUEN = BD6_SEQUEN "
	cSql += " AND BD7_BLOPAG <> '1' "
	cSql += " AND BD7_VLRPAG > 0 "
	cSql += " AND BD7.D_E_L_E_T_ = ' ' "
	cSql += " INNER JOIN " + RetSqlName("BR8") + " BR8 "
	cSql += " ON BR8.BR8_FILIAL = '" + xFilial("BR8") + "' "
	cSql += " AND BR8.BR8_CODPAD = BD6.BD6_CODPAD "
	cSql += " AND BR8.BR8_CODPSA = BD6.BD6_CODPRO "
	cSql += " AND BR8.D_E_L_E_T_ = ' ' "
	If lOdonto
		cSql += " LEFT OUTER JOIN " + RetSqlName("B04") + " B04 "
		cSql += " ON B04.B04_FILIAL = '" + xFilial("B04") + "' "
		cSql += " AND B04.B04_CODIGO = BD6.BD6_DENREG "
		cSql += " AND B04.D_E_L_E_T_ = ' ' "
	EndIf
	cSql += " WHERE BA0_FILIAL = '" + xFilial("BA0") + "' "
	cSql += " AND BA0_CODIDE || BA0_CODINT  = '" + __aRet[ 1 ] + "' "
	cSql += " AND BA0.D_E_L_E_T_ = ' ' "
	
	If lPeg
		cSql += " GROUP BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_TIPGUI "
	EndIf
	
	cSql += " UNION "// ENVIO DE GUIAS ENTREGUES NA OPERADORA EM ATRASO: DTDIGI DA PEG EM JAN MAS DTDIGI DA GUIA EM FEV
	
	If lPeg
		cSql += " SELECT BD6_CODOPE, BD6_CODLDP, BD6_CODPEG,BD6_TIPGUI, COUNT(1) QTDE "	
	Else
		cSql += " SELECT "
		//--< DADOS DO PROTOCOLO >---
		cSql += " BCI_DATREC, "
		//--< DADOS DA GUIA >---
		cSql += " BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_TIPGUI, BD5_TPGRV, BD5_TIPADM, BD5_TIPPRE, BD5_NUMIMP, BD6_SEQIMP, "
		cSql += " BD6_TPGRV, BD5_INDACI, BD5_TIPATE, BD5_DTPAGT, BD6_VLRAPR, BD7_VLRMAN, BD5_TIPCON, BD7_MOTBLO, BD5_GUESTO, BD5_ESTORI, BD5_LOTMOE, BD5_LOTMOP, "
		cSql += " BD5_DATSOL, BD5.R_E_C_N_O_ REG, BD6_OPEORI, BD6_VLRPAG, BD6_VLRGLO, BD6_BLOCPA, BD7_PERCEN, BD5_TIPFAT, BD5_LOTMOF,"
		//--< DADOS DA REDE DE ATENDIMENTO >---
		cSql += " BD6_CODRDA, BD5_TIPPRE, BD5_CODLOC, BD5_LOCAL, BD5_CODESP, BD7_CODESP, BAU_MUN, BAU_OBRPTO, BAU_CODIGO, BAU_TIPPRE, BAU_CNES, "
		//--< DADOS DO BENEFICIARIO >---
		cSql += " BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO, "
		//--< DADOS DO PROCEDIMENTO >---
		cSql += " BD6_CODPRO, BD6_QTDPRO, BD6_DATPRO, BR8_TPPROC, BD7_VLRAPR, BD5_DATPRO, BD6_DENREG, BD6_FADENT, BD6_CODPAD, BD6_CODTAB, "
		cSql += " BR8_CODPSA, BR8_CODPAD, BD7_DATPRO, " + Iif(lOdonto,"B04_TIPO,","") +  " BR8_ODONTO, "
		//--< VALORES DE COPARTICIPACAO >---
		cSql += " BD6_VLRPF, BD6_VLRTPF, BD7_VLRTPF, "
		//--< VALORES DE PAGAMENTO >---
		cSql += " BD7_VLRPAG, BD7_CODRDA, BD6_NFE, BD7_LIBERA, BD7_FASE, BD7_SITUAC, BD7_BLOPAG,BD7_RECSIP,"
		//--< VALORES DE GLOSA >---
		cSql += " BD7_VLRGLO, BD5_DTDIGI, " + Iif(lDTHRLB,"BCI_DTHRLB, ","")
		//--< VARIAVEIS AUXILIARES >---
		cSql += " BD7_OPELOT, BD7_NUMLOT, BD7_CODRDA, BD5_GUIINT, BD5_GUIPRI, BD7_CODUNM "
	EndIf
	
	cSql += " FROM " + RetSqlName("BA0") + " BA0 "
	//TIPOS DE GUIA
	cSql += " INNER JOIN " + RetSqlName("BCL") + " BCL "
	cSql += " ON BCL_FILIAL = '" + xFilial("BCL") + "' "
	cSql += " AND BCL_CODOPE = BA0_CODIDE || BA0_CODINT "
	cSql += " AND BCL.D_E_L_E_T_ = ' ' "
	//LOCAIS DE ATENDIMENTO
	cSql += " INNER JOIN " + RetSqlName("BCG") + " BCG "
	cSql += " ON BCG_FILIAL = '" + xFilial("BCG") + "' "
	cSql += " AND BCG_CODOPE = BCL_CODOPE "
	cSql += " AND BCG.D_E_L_E_T_ = ' ' "				
	//RDAs DA OPERADORA
	cSql += " INNER JOIN " + RetSqlName("BAW") + " BAW "
	cSql += " ON BAW_FILIAL = '" + xFilial("BAW") + "' "
	cSql += " AND BAW_CODINT = BCL_CODOPE "
	cSql += " AND BAW.D_E_L_E_T_ = ' ' "
	//RDA
	cSql += " INNER JOIN " + RetSqlName("BAU") + " BAU "
	cSql += " ON BAU_FILIAL = '" + xFilial("BAU") + "' "
	cSql += " AND BAU_CODIGO BETWEEN '" + __aRet[ 4 ] + "' AND '" + __aRet[ 5 ] + "' " //RDA de ? RDA ate ?
	cSql += " AND BAU_CODIGO = BAW_CODIGO "
	cSql += " AND BAU.D_E_L_E_T_ = ' ' "
	//PROTOCOLOS (indice F - BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODRDA+BCI_TIPGUI+DTOS(BCI_DTDIGI) )
	cSql += " INNER JOIN " + RetSqlName("BCI") + " BCI "
	cSql += " ON BCI_FILIAL = '" + xFilial("BCI") + "' "
	If lPeg
		cSql += " AND BCI_CODPEG BETWEEN '" + __aRet[ 7 ] + "' AND '" + __aRet[ 8 ] + "' " //Protocolo de ? Protocolo ate ?
	Else
		cSql += " AND BCI_CODPEG = '" + cPeg + "' " 
	EndIf
	cSql += " AND BCI_CODOPE = BCL_CODOPE "
	cSql += " AND BCI_CODLDP IN " + __aRet[ 6 ] + " "
	cSql += " AND BCI_CODRDA = BAU_CODIGO "
	cSql += " AND BCI_TIPGUI = BCL_TIPGUI "
	cSql += " AND BCI_CODLDP = BCG_CODLDP "
	If lDTHRLB
		cSql += " AND SUBSTRING(BCI_DTHRLB,1,8) BETWEEN '" + __aRet[ 2 ] + __aRet[ 3 ] + "01' AND '" + __aRet[ 2 ] + __aRet[ 3 ] + "31' "
	Else	
		cSql += " AND BCI_DTDIGI < '" + __aRet[ 2 ] + __aRet[ 3 ] + "31' "
	EndIf
	cSql += " AND BCI.D_E_L_E_T_ = ' ' "
	cSql += " INNER JOIN " + RetSqlName("BD5") + " BD5 "
	cSql += " ON BD5_FILIAL = '" + xFilial("BD5") + "' "
	cSql += " AND BD5_CODOPE = BCI_CODOPE "
	cSql += " AND BD5_CODLDP = BCI_CODLDP "
	cSql += " AND BD5_CODPEG = BCI_CODPEG "
	If !Empty(cNumAte) .And. !lPeg
		cSql += " AND BD5_NUMERO >= '" + cNumDe + "' AND BD5_NUMERO < '" + cNumAte + "' "
	EndIf	
	cSql += " AND BD5_CODRDA = BCI_CODRDA "
	If cSituac == "1"
		cSql += " AND BD5_SITUAC <> '2' "//1=Ativa;2=Cancelada;3=Bloqueada
	Else
		cSql += " AND BD5_SITUAC = '1' "//1=Ativa;2=Cancelada;3=Bloqueada
	EndIf
	If lDTHRLB
		cSql += " AND BD5_FASE = '4' "
		cSql += " AND BD5_DTPAGT BETWEEN '" + cDtIni + "' AND '" + __aRet[ 2 ] + __aRet[ 3 ] + "31' "//DATA DE ENTREGA / RECONHECIMENTO NA COMPETENCIA EM PROCESSAMENTO
	Else	
		cSql += " AND BD5_FASE IN ('3','4') "
		cSql += " AND BD5_DTDIGI BETWEEN '" + cDtIni + "' AND '" + __aRet[ 2 ] + __aRet[ 3 ] + "31' "//DATA DE ENTREGA / RECONHECIMENTO NA COMPETENCIA EM PROCESSAMENTO
	EndIf	
	cSql += " AND (BD5_LOTMOP = ' ' AND BD5_LOTMOF = ' ') "	
	cSql += " AND BD5_TIPGUI NOT IN ('04','10') " // Reembolso e Recurso de Glosa "		
	cSql += " AND BD5.D_E_L_E_T_ = ' ' "				
	cSql += " INNER JOIN " + RetSqlName("BD6") + " BD6 "
	cSql += " ON BD6_FILIAL = '" + xFilial("BD6") + "' "
	cSql += " AND BD6_CODOPE = BD5_CODOPE "
	cSql += " AND BD6_CODLDP = BD5_CODLDP "
	cSql += " AND BD6_CODPEG = BD5_CODPEG "
	If !Empty(cNumAte)
		cSql += " AND BD6_NUMERO = BD5_NUMERO "
		cSql += " AND BD6_NUMERO >= '" + cNumDe + "' AND BD6_NUMERO < '" + cNumAte + "' "
	Else	
		cSql += " AND BD6_NUMERO = BD5_NUMERO "
	EndIf
	cSql += " AND BD6_ORIMOV = BD5_ORIMOV "
	cSql += " AND BD6.D_E_L_E_T_ = ' ' "				
	cSql += " INNER JOIN " + RetSqlName("BD7") + " BD7 "
	cSql += " ON BD7_FILIAL = '" + xFilial("BD7") + "' "
	cSql += " AND BD7_CODOPE = BD6_CODOPE "
	cSql += " AND BD7_CODLDP = BD6_CODLDP "
	cSql += " AND BD7_CODPEG = BD6_CODPEG "
	cSql += " AND BD7_NUMERO = BD6_NUMERO "
	cSql += " AND BD7_ORIMOV = BD6_ORIMOV "
	cSql += " AND BD7_SEQUEN = BD6_SEQUEN "
	cSql += " AND BD7_BLOPAG <> '1' "
	cSql += " AND BD7_VLRPAG > 0 "
	cSql += " AND BD7.D_E_L_E_T_ = ' ' "				
	cSql += " INNER JOIN " + RetSqlName("BR8") + " BR8 "
	cSql += " ON BR8.BR8_FILIAL = '" + xFilial("BR8") + "' "
	cSql += " AND BR8.BR8_CODPAD = BD6.BD6_CODPAD "
	cSql += " AND BR8.BR8_CODPSA = BD6.BD6_CODPRO "
	cSql += " AND BR8.D_E_L_E_T_ = ' ' "
	If lOdonto
		cSql += " LEFT OUTER JOIN " + RetSqlName("B04") + " B04 "
		cSql += " ON B04.B04_FILIAL = '" + xFilial("B04") + "' "
		cSql += " AND B04.B04_CODIGO = BD6.BD6_DENREG "
		cSql += " AND B04.D_E_L_E_T_ = ' ' "				
	EndIf				
	cSql += " WHERE BA0_FILIAL = '" + xFilial("BA0") + "' "
	cSql += " AND BA0_CODIDE || BA0_CODINT  = '" + __aRet[ 1 ] + "' "
	cSql += " AND BA0.D_E_L_E_T_ = ' ' "
	
	If lPeg
		cSql += " GROUP BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_TIPGUI "
	EndIf
	
	
		cSql += " UNION "
	
	//==============================================================
	// INICIO Reembolso BD5_LOTMOP e BD5_LOTMOF vazios
	//==============================================================
	
		If lPeg
			cSql += " SELECT BD6_CODOPE, BD6_CODLDP, BD6_CODPEG,BD6_TIPGUI, COUNT(1) QTDE "	
		Else
			cSql += " SELECT "
			//--< DADOS DO PROTOCOLO >---
			cSql += " BCI_DATREC, "
			//--< DADOS DA GUIA >---
			cSql += " BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_TIPGUI, BD5_TPGRV, BD5_TIPADM, BD5_TIPPRE, BD5_NUMIMP, BD6_SEQIMP, "
			cSql += " BD6_TPGRV, BD5_INDACI, BD5_TIPATE, BD5_DTPAGT, BD6_VLRAPR, BD7_VLRMAN, BD5_TIPCON, BD7_MOTBLO, BD5_GUESTO, BD5_ESTORI, BD5_LOTMOE, BD5_LOTMOP, "
			cSql += " BD5_DATSOL, BD5.R_E_C_N_O_ REG, BD6_OPEORI, BD6_VLRPAG, BD6_VLRGLO, BD6_BLOCPA, BD7_PERCEN, BD5_TIPFAT, BD5_LOTMOF,"
			//--< DADOS DA REDE DE ATENDIMENTO >---
			cSql += " BD6_CODRDA, BD5_TIPPRE, BD5_CODLOC, BD5_LOCAL, BD5_CODESP, BD7_CODESP, BAU_MUN, BAU_OBRPTO, BAU_CODIGO, BAU_TIPPRE, BAU_CNES, "
			//--< DADOS DO BENEFICIARIO >---
			cSql += " BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO, "
			//--< DADOS DO PROCEDIMENTO >---
			cSql += " BD6_CODPRO, BD6_QTDPRO, BD6_DATPRO, BR8_TPPROC, BD7_VLRAPR, BD5_DATPRO, BD6_DENREG, BD6_FADENT, BD6_CODPAD, BD6_CODTAB, "
			cSql += " BR8_CODPSA, BR8_CODPAD, BD7_DATPRO, " + Iif(lOdonto,"B04_TIPO,","") +  " BR8_ODONTO, "
			//--< VALORES DE COPARTICIPACAO >---
			cSql += " BD6_VLRPF, BD6_VLRTPF, BD7_VLRTPF, "
			//--< VALORES DE PAGAMENTO >---
			cSql += " BD7_VLRPAG, BD7_CODRDA, BD6_NFE, BD7_LIBERA, BD7_FASE, BD7_SITUAC, BD7_BLOPAG,BD7_RECSIP, "
			//--< VALORES DE GLOSA >---
			cSql += " BD7_VLRGLO, BD5_DTDIGI, " + Iif(lDTHRLB,"BCI_DTHRLB, ","")
			//--< VARIAVEIS AUXILIARES >---
			cSql += " BD7_OPELOT, BD7_NUMLOT, BD7_CODRDA, BD5_GUIINT, BD5_GUIPRI, BD7_CODUNM "
		
		EndIf		
		
		cSql += " FROM " + RetSqlName("BA0") + " BA0 "
		//TIPOS DE GUIA
		cSql += " INNER JOIN " + RetSqlName("BCL") + " BCL "
		cSql += " ON BCL_FILIAL = '" + xFilial("BCL") + "' "
		cSql += " AND BCL_CODOPE = BA0_CODIDE || BA0_CODINT "
		cSql += " AND BCL.D_E_L_E_T_ = ' ' "
		//LOCAIS DE ATENDIMENTO
		cSql += " INNER JOIN " + RetSqlName("BCG") + " BCG "
		cSql += " ON BCG_FILIAL = '" + xFilial("BCG") + "' "
		cSql += " AND BCG_CODOPE = BCL_CODOPE "
		cSql += " AND BCG.D_E_L_E_T_ = ' ' "
		//RDAs DA OPERADORA
		cSql += " INNER JOIN " + RetSqlName("BAW") + " BAW "
		cSql += " ON BAW_FILIAL = '" + xFilial("BAW") + "' "
		cSql += " AND BAW_CODINT = BCL_CODOPE "
		cSql += " AND BAW.D_E_L_E_T_ = ' ' "
		//RDA
		cSql += " INNER JOIN " + RetSqlName("BAU") + " BAU "
		cSql += " ON BAU_FILIAL = '" + xFilial("BAU") + "' "
		cSql += " AND BAU_CODIGO BETWEEN '" + __aRet[ 4 ] + "' AND '" + __aRet[ 5 ] + "' " //RDA de ? RDA ate ?
		cSql += " AND BAU_CODIGO = BAW_CODIGO "
		cSql += " AND BAU.D_E_L_E_T_ = ' ' "
		//PROTOCOLOS (indice F - BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODRDA+BCI_TIPGUI+DTOS(BCI_DTDIGI) )
		cSql += " INNER JOIN " + RetSqlName("BCI") + " BCI "
		cSql += " ON BCI_FILIAL = '" + xFilial("BCI") + "' "
		If lPeg
			cSql += " AND BCI_CODPEG BETWEEN '" + __aRet[ 7 ] + "' AND '" + __aRet[ 8 ] + "' " //Protocolo de ? Protocolo ate ?
		Else
			cSql += " AND BCI_CODPEG = '" + cPeg + "' " 
		EndIf
		cSql += " AND BCI_CODOPE = BCL_CODOPE "
		cSql += " AND BCI_CODLDP IN " + __aRet[ 6 ] + " "  //Local de Digitação de ? 
		cSql += " AND BCI_CODRDA = BAU_CODIGO "
		cSql += " AND BCI_TIPGUI = BCL_TIPGUI "
		cSql += " AND BCI_CODLDP = BCG_CODLDP "		
		If lDTHRLB
			cSql += " AND BCI_DTHRLB = ' ' " // 18/04/2017 REEMBOLSO NÃO TEM DTHRLB 		
		EndIf	
		cSql += " AND BCI.D_E_L_E_T_ = ' ' "
		
		cSql += " INNER JOIN " + RetSqlName("BD5") + " BD5 "
		cSql += " ON BD5_FILIAL = '" + xFilial("BD5") + "' "
		cSql += " AND BD5_CODOPE = BCI_CODOPE "
		cSql += " AND BD5_CODLDP = BCI_CODLDP "
		cSql += " AND BD5_CODPEG = BCI_CODPEG "
		If !Empty(cNumAte) .And. !lPeg
			cSql += " AND BD5_NUMERO >= '" + cNumDe + "' AND BD5_NUMERO < '" + cNumAte + "' "
		EndIf
		cSql += " AND BD5_CODRDA = BCI_CODRDA "
		If cSituac == "1"
			cSql += " AND BD5_SITUAC <> '2' "//1=Ativa;2=Cancelada;3=Bloqueada		
		Else
			cSql += " AND BD5_SITUAC = '1' "//1=Ativa;2=Cancelada;3=Bloqueada
		EndIf		
		cSql += " AND BD5_FASE IN ('3','4') "		
		cSql += " AND (BD5_LOTMOP = ' ' AND BD5_LOTMOF = ' ') "
		cSql += " AND BD5_TIPGUI = '04' "// Reembolso
		cSql += " AND BD5.D_E_L_E_T_ = ' ' "
		
		cSql += " INNER JOIN " + RetSqlName("BD6") + " BD6 "
		cSql += " ON BD6_FILIAL = '" + xFilial("BD6") + "' "
		cSql += " AND BD6_CODOPE = BD5_CODOPE "
		cSql += " AND BD6_CODLDP = BD5_CODLDP "
		cSql += " AND BD6_CODPEG = BD5_CODPEG "
		If !Empty(cNumAte)
			cSql += " AND BD6_NUMERO = BD5_NUMERO "
			cSql += " AND BD6_NUMERO >= '" + cNumDe + "' AND BD6_NUMERO < '" + cNumAte + "' "
		Else	
			cSql += " AND BD6_NUMERO = BD5_NUMERO "
		EndIf
		cSql += " AND BD6_ORIMOV = BD5_ORIMOV "
		cSql += " AND BD6.D_E_L_E_T_ = ' ' "
		
		cSql += " INNER JOIN " + RetSqlName("BD7") + " BD7 "
		cSql += " ON BD7_FILIAL = '" + xFilial("BD7") + "' "
		cSql += " AND BD7_CODOPE = BD6_CODOPE "
		cSql += " AND BD7_CODLDP = BD6_CODLDP "
		cSql += " AND BD7_CODPEG = BD6_CODPEG "
		cSql += " AND BD7_NUMERO = BD6_NUMERO "
		cSql += " AND BD7_ORIMOV = BD6_ORIMOV "
		cSql += " AND BD7_SEQUEN = BD6_SEQUEN "
		cSql += " AND BD7_BLOPAG <> '1' "
		cSql += " AND BD7_VLRPAG > 0 "
		cSql += " AND BD7.D_E_L_E_T_ = ' ' "
		
		cSql += " INNER JOIN " + RetSqlName("BR8") + " BR8 "
		cSql += " ON BR8.BR8_FILIAL = '" + xFilial("BR8") + "' "
		cSql += " AND BR8.BR8_CODPAD = BD6.BD6_CODPAD "
		cSql += " AND BR8.BR8_CODPSA = BD6.BD6_CODPRO "
		cSql += " AND BR8.D_E_L_E_T_ = ' ' "
		
		//B44_FILIAL+B44_CODPEG+B44_NUMGUI                                                                                                                                
		cSql += " INNER  JOIN " + RetSqlName("B44") + " B44 "
		cSql += " ON B44.B44_FILIAL = '" + xFilial("B44") + "' "
		cSql += " AND B44.B44_CODPEG = BD6.BD6_CODPEG "
		cSql += " AND B44.B44_NUMGUI = BD6.BD6_NUMERO "
		If B44->(FieldPos('B44_DTLBFN')) > 0 //CAMPO SOMENTE DA V12
			cSql += " AND B44.B44_DTLBFN BETWEEN '" + __aRet[ 2 ] + __aRet[ 3 ] + "01' AND '" + __aRet[ 2 ] + __aRet[ 3 ] + "31' "
			cSql += " AND B44_STATUS = '2' "
		Else				
			cSql += " AND B44.B44_DTDIGI BETWEEN '" + __aRet[ 2 ] + __aRet[ 3 ] + "01' AND '" + __aRet[ 2 ] + __aRet[ 3 ] + "31' "	
		EndIf
							
		cSql += " AND B44.D_E_L_E_T_ = ' ' "
		
		If lOdonto
			cSql += " LEFT OUTER JOIN " + RetSqlName("B04") + " B04 "
			cSql += " ON B04.B04_FILIAL = '" + xFilial("B04") + "' "
			cSql += " AND B04.B04_CODIGO = BD6.BD6_DENREG "
			cSql += " AND B04.D_E_L_E_T_ = ' ' "		
		EndIf
		
		cSql += " WHERE BA0_FILIAL = '" + xFilial("BA0") + "' "
		cSql += " AND BA0_CODIDE || BA0_CODINT  = '" + __aRet[ 1 ] + "' "
		cSql += " AND BA0.D_E_L_E_T_ = ' ' "
		
		If lPeg
			cSql += " GROUP BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_TIPGUI "
		Else
			cSql += " ORDER BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO "
		EndIf
	
	
	//==============================================================
	// FIM Reembolso 
	//==============================================================
		
Case nOpcao == 2 //Primeiro processamento da guia BE4_LOTMOP e BE4_LOTMOF vazios
	
	If lPeg
		cSql += " SELECT BD6_CODOPE, BD6_CODLDP, BD6_CODPEG,BD6_TIPGUI, COUNT(1) QTDE "	
	Else
		cSql += " SELECT "
		 //--< DADOS DO PROTOCOLO >--- 
		cSql += " BCI_DATREC, "	
		//--< DADOS DA GUIA >--- 
		cSql += " BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_TIPGUI, BE4A.BE4_TIPADM, BE4A.BE4_TIPPRE, BE4A.BE4_NUMIMP, BD6_SEQIMP, BD6_TPGRV, BE4A.BE4_DTFIMF, BE4A.BE4_DIASIN, BE4A.BE4_DIASPR, "
		cSql += " BD6_VLRAPR, BD7_VLRMAN, BE4A.BE4_DTDIGI, BE4A.BE4_DTPAGT, BE4A.BE4_DTALTA, BE4A.BE4_CODOPE, BE4A.BE4_ANOINT, BE4A.BE4_MESINT, BE4A.BE4_NUMINT, BE4A.BE4_GRPINT, BE4A.BE4_REGINT, BE4A.BE4_CIDREA, "
		cSql += " BE4A.BE4_CID, BE4A.BE4_TIPALT, BE4A.BE4_ATERNA, BE4A.BE4_NRDCNV, BE4A.BE4_NRDCOB, BE4A.BE4_TIPFAT, BE4A.BE4_INDACI, BE4A.BE4_PRVINT, BD7_MOTBLO, BE4A.BE4_CODPEG, BE4A.BE4_CODLDP, "
		cSql += " BE4A.BE4_NUMERO, BE4A.BE4_GUIINT, BE4A.BE4_GUESTO, BE4A.BE4_ESTORI, BE4A.BE4_LOTMOE, BE4A.BE4_LOTMOP, BE4A.BE4_LOTMOF, BE4A.R_E_C_N_O_ REG, BD6_OPEORI, BD6_VLRPAG, BD6_VLRGLO, BD6_BLOCPA, "	
		//--< DADOS DA SOLICITACAO >--- 
		cSql += " BE4B.BE4_DTDIGI DTSOLINT, "	
		//--< DADOS DA REDE DE ATENDIMENTO >--- 
		cSql += " BD6_CODRDA, BE4A.BE4_CODLOC, BE4A.BE4_LOCAL, BE4A.BE4_CODESP, BD7_CODESP, BAU_MUN, BAU_OBRPTO, BAU_CODIGO, BAU_TIPPRE, BAU_CNES, "	
		//--< DADOS DO BENEFICIARIO >--- 
		cSql += " BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO, "	
		//--< DADOS DO PROCEDIMENTO >--- 
		cSql += " BD6_CODPRO, BD6_QTDPRO, BD6_DATPRO, BR8_TPPROC, BD7_VLRAPR, BD6_DENREG, BD6_FADENT, BD6_CODPAD, BD6_CODTAB, BE4A.BE4_DTINIF, "
		cSql += " BE4A.BE4_DATPRO, BD6_SEQUEN, BR8_TIPDIA, BR8_CODPSA, BR8_CODPAD, BD7_DATPRO, " + Iif(lOdonto,"B04_TIPO,","") +  " BR8_ODONTO, "	
		//--< VALORES DE COPARTICIPACAO >--- 
		cSql += " BD6_VLRPF, BD6_VLRTPF, BD7_VLRTPF, "	
		//--< VALORES DE PAGAMENTO >--- 
		cSql += " BD7_VLRPAG, BD7_CODRDA, BD6_NFE, BD7_LIBERA, BD7_FASE, BD7_SITUAC, BD7_BLOPAG, BD7_PERCEN, "	
		//--< VALORES DE GLOSA >--- 
		cSql += " BD7_VLRGLO, " + Iif(lDTHRLB,"BCI_DTHRLB, ","")   
		//--< VARIAVEIS AUXILIARES >---
		cSql += " BD7_OPELOT, BD7_NUMLOT, BD7_CODRDA, BD7_CODUNM "
	EndIf
	
	cSql += " FROM " + RetSqlName("BA0") + " BA0 "

	//TIPOS DE GUIA 
	cSql += " INNER JOIN " + RetSqlName("BCL") + " BCL "
	cSql += " ON BCL_FILIAL = '" + xFilial("BCL") + "' "
	cSql += " AND BCL_CODOPE =  BA0_CODIDE || BA0_CODINT "
	cSql += " AND BCL.D_E_L_E_T_ = ' '  "

	//LOCAIS DE ATENDIMENTO 
	cSql += " INNER JOIN " + RetSqlName("BCG") + " BCG "
	cSql += " ON BCG_FILIAL = '" + xFilial("BCG") + "' "
	cSql += " AND BCG_CODOPE = BCL_CODOPE "
	cSql += " AND BCG.D_E_L_E_T_ = ' '  "

	//RDAs DA OPERADORA "
	cSql += " INNER JOIN " + RetSqlName("BAW") + " BAW "
	cSql += " ON BAW_FILIAL = '" + xFilial("BAW") + "' "
	cSql += " AND BAW_CODINT = BCL_CODOPE "
	cSql += " AND BAW.D_E_L_E_T_ = ' '  "

	//RDA "
	cSql += " INNER JOIN " + RetSqlName("BAU") + " BAU "
	cSql += " ON BAU_FILIAL = '" + xFilial("BAU") + "' "
	cSql += " AND BAU_CODIGO BETWEEN '" + __aRet[ 4 ] + "' AND '" + __aRet[ 5 ] + "'" //RDA de ? RDA ate ? "
	cSql += " AND BAU_CODIGO = BAW_CODIGO "
	cSql += " AND BAU.D_E_L_E_T_ = ' '  "

	//PROTOCOLOS (indice F - BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODRDA+BCI_TIPGUI+DTOS(BCI_DTDIGI) ) "
	cSql += " INNER JOIN " + RetSqlName("BCI") + " BCI "
	cSql += " ON BCI_FILIAL = '" + xFilial("BCI") + "' "
	If lPeg
		cSql += "AND BCI_CODPEG BETWEEN '" + __aRet[ 7 ] + "' AND '" + __aRet[ 8 ] + "' " //Protocolo de ? Protocolo ate ?
	Else
		cSql += "AND BCI_CODPEG = '" + cPeg + "' " 
	EndIf
	cSql += " AND BCI_CODOPE = BCL_CODOPE "
	cSql += " AND BCI_CODLDP  IN " + __aRet[ 6 ] 
	cSql += " AND BCI_CODRDA = BAU_CODIGO "
	cSql += " AND BCI_TIPGUI = BCL_TIPGUI "
	cSql += " AND BCI_CODLDP = BCG_CODLDP "
	If lDTHRLB
		cSql += " AND SUBSTRING(BCI_DTHRLB,1,8) BETWEEN '" + __aRet[ 2 ] + __aRet[ 3 ] + "01' AND '" + __aRet[ 2 ] + __aRet[ 3 ] + "31' "
	Else	
		cSql += " AND BCI_DTDIGI BETWEEN '" + __aRet[ 2 ] + __aRet[ 3 ] + "01' AND '" + __aRet[ 2 ] + __aRet[ 3 ] + "31' "
	EndIf
	cSql += " AND BCI.D_E_L_E_T_ = ' '  "

	//Resumo, Honoario e SADT "
	cSql += " INNER JOIN " + RetSqlName("BE4") + " BE4A "
	cSql += " ON BE4A.BE4_FILIAL = '" + xFilial("BE4") + "' "
	cSql += " AND BE4A.BE4_CODOPE = BCI_CODOPE "
	cSql += " AND BE4A.BE4_CODLDP = BCI_CODLDP "
	cSql += " AND BE4A.BE4_CODPEG = BCI_CODPEG "
	cSql += " AND BE4A.BE4_CODRDA = BCI_CODRDA "
	If cSituac == "1"
		cSql += " AND BE4A.BE4_SITUAC <> '2' " //1=Ativa;2=Cancelada;3=Bloqueada "	
	Else
		cSql += " AND BE4A.BE4_SITUAC = '1' " //1=Ativa;2=Cancelada;3=Bloqueada "
	EndIf	
	
	If lDTHRLB
		cSql += " AND BE4A.BE4_FASE = '4' "
	Else	
		cSql += " AND BE4A.BE4_FASE IN ('3','4') "
	EndIf
	cSql += " AND (BE4A.BE4_LOTMOP = ' ' AND BE4A.BE4_LOTMOF = ' ') "
	cSql += " AND BE4A.BE4_TIPGUI <> '03' "
	cSql += " AND BE4A.D_E_L_E_T_ = ' '  "

	//Solicitacao de internacao "
	cSql += " LEFT JOIN " + RetSqlName("BE4") + " BE4B "
	cSql += " ON BE4B.BE4_FILIAL = BE4A.BE4_FILIAL "
	cSql += " AND BE4B.BE4_CODOPE = SUBSTRING(BE4A.BE4_GUIINT,01,4) "
	cSql += " AND BE4B.BE4_CODLDP = SUBSTRING(BE4A.BE4_GUIINT,05,4) "
	cSql += " AND BE4B.BE4_CODPEG = SUBSTRING(BE4A.BE4_GUIINT,09,8) "
	cSql += " AND BE4B.BE4_NUMERO = SUBSTRING(BE4A.BE4_GUIINT,17,8) "
	cSql += " AND BE4B.BE4_TIPGUI = '03' "
	cSql += " AND BE4B.D_E_L_E_T_ = ' '  "

	cSql += " INNER JOIN " + RetSqlName("BD6") + " BD6 "
	cSql += " ON BD6_FILIAL = '" + xFilial("BD6") + "' "
	cSql += " AND BD6_CODOPE = BE4A.BE4_CODOPE "
	cSql += " AND BD6_CODLDP = BE4A.BE4_CODLDP "
	cSql += " AND BD6_CODPEG = BE4A.BE4_CODPEG "
	If !Empty(cNumAte)
		cSql += " AND BD6_NUMERO = BD5_NUMERO "
		cSql += " AND BD6_NUMERO >= '" + cNumDe + "' AND BD6_NUMERO < '" + cNumAte + "' "
	Else	
		cSql += " AND BD6_NUMERO = BE4A.BE4_NUMERO "
	EndIf
	cSql += " AND BD6_ORIMOV = BE4A.BE4_ORIMOV "
	cSql += " AND BD6.D_E_L_E_T_ = ' '  "

	cSql += " INNER JOIN " + RetSqlName("BD7") + " BD7 "
	cSql += " ON BD7_FILIAL = '" + xFilial("BD7") + "' "
	cSql += " AND BD7_CODOPE = BD6_CODOPE "
	cSql += " AND BD7_CODLDP = BD6_CODLDP "
	cSql += " AND BD7_CODPEG = BD6_CODPEG "
	cSql += " AND BD7_NUMERO = BD6_NUMERO "
	cSql += " AND BD7_ORIMOV = BD6_ORIMOV "
	cSql += " AND BD7_SEQUEN = BD6_SEQUEN "
	cSql += " AND BD7_BLOPAG <> '1' "
	cSql += " AND BD7_VLRPAG > 0 "
	cSql += " AND BD7.D_E_L_E_T_ = ' '  "

	cSql += " INNER JOIN " + RetSqlName("BR8") + " BR8 "
	cSql += " ON BR8.BR8_FILIAL = '" + xFilial("BR8") + "' "
	cSql += " AND BR8.BR8_CODPAD = BD6.BD6_CODPAD "
	cSql += " AND BR8.BR8_CODPSA = BD6.BD6_CODPRO "
	cSql += " AND BR8.D_E_L_E_T_ = ' '  "

	If lOdonto
		cSql += " LEFT OUTER JOIN " + RetSqlName("B04") + " B04 "
		cSql += " ON B04.B04_FILIAL = '" + xFilial("B04") + "' "
		cSql += " AND B04.B04_CODIGO = BD6.BD6_DENREG "
		cSql += " AND B04.D_E_L_E_T_ = ' '  "
	EndIf

	cSql += " WHERE BA0_FILIAL = '" + xFilial("BA0") + "' "
	cSql += " AND BA0_CODIDE || BA0_CODINT  = '" + __aRet[ 1 ] + "' "
	cSql += " AND BA0.D_E_L_E_T_ = ' '  "
	
	If lPeg
		cSql += "GROUP BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_TIPGUI "
	EndIf
	
	cSql += " UNION "
	
	If lPeg
		cSql += "SELECT BD6_CODOPE, BD6_CODLDP, BD6_CODPEG,BD6_TIPGUI, COUNT(1) QTDE "	
	Else	
		cSql += " SELECT "	
		//--< DADOS DO PROTOCOLO >--- 
		cSql += " BCI_DATREC, "
		//--< DADOS DA GUIA >--- 
		cSql += " BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_TIPGUI, BE4A.BE4_TIPADM, BE4A.BE4_TIPPRE, BE4A.BE4_NUMIMP, BD6_SEQIMP, BD6_TPGRV, BE4A.BE4_DTFIMF, BE4A.BE4_DIASIN, BE4A.BE4_DIASPR, "
		cSql += " BD6_VLRAPR, BD7_VLRMAN, BE4A.BE4_DTDIGI, BE4A.BE4_DTPAGT, BE4A.BE4_DTALTA, BE4A.BE4_CODOPE, BE4A.BE4_ANOINT, BE4A.BE4_MESINT, BE4A.BE4_NUMINT, BE4A.BE4_GRPINT, BE4A.BE4_REGINT, BE4A.BE4_CIDREA, "
		cSql += " BE4A.BE4_CID, BE4A.BE4_TIPALT, BE4A.BE4_ATERNA, BE4A.BE4_NRDCNV, BE4A.BE4_NRDCOB, BE4A.BE4_TIPFAT, BE4A.BE4_INDACI, BE4A.BE4_PRVINT, BD7_MOTBLO, BE4A.BE4_CODPEG, BE4A.BE4_CODLDP, "
		cSql += " BE4A.BE4_NUMERO, BE4A.BE4_GUIINT, BE4A.BE4_GUESTO, BE4A.BE4_ESTORI, BE4A.BE4_LOTMOE, BE4A.BE4_LOTMOP, BE4A.BE4_LOTMOF, BE4A.R_E_C_N_O_ REG, BD6_OPEORI, BD6_VLRPAG, BD6_VLRGLO, BD6_BLOCPA, "	
		//--< DADOS DA SOLICITACAO >--- 
		cSql += " BE4B.BE4_DTDIGI DTSOLINT, "	
		//--< DADOS DA REDE DE ATENDIMENTO >--- 
		cSql += " BD6_CODRDA, BE4A.BE4_CODLOC, BE4A.BE4_LOCAL, BE4A.BE4_CODESP, BD7_CODESP, BAU_MUN, BAU_OBRPTO, BAU_CODIGO, BAU_TIPPRE, BAU_CNES, "	
		//--< DADOS DO BENEFICIARIO >--- "
		cSql += " BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO, "	
		//--< DADOS DO PROCEDIMENTO >--- 
		cSql += " BD6_CODPRO, BD6_QTDPRO, BD6_DATPRO, BR8_TPPROC, BD7_VLRAPR, BD6_DENREG, BD6_FADENT, BD6_CODPAD, BD6_CODTAB, BE4A.BE4_DTINIF, "
		cSql += " BE4A.BE4_DATPRO, BD6_SEQUEN, BR8_TIPDIA, BR8_CODPSA, BR8_CODPAD, BD7_DATPRO, " + Iif(lOdonto,"B04_TIPO,","") +  " BR8_ODONTO, "	
		//--< VALORES DE COPARTICIPACAO >--- 
		cSql += " BD6_VLRPF, BD6_VLRTPF, BD7_VLRTPF, "	
		//--< VALORES DE PAGAMENTO >--- 
		cSql += " BD7_VLRPAG, BD7_CODRDA, BD6_NFE, BD7_LIBERA, BD7_FASE, BD7_SITUAC, BD7_BLOPAG, BD7_PERCEN, "	
		//--< VALORES DE GLOSA >--- 
		cSql += " BD7_VLRGLO, " + Iif(lDTHRLB,"BCI_DTHRLB, ","")
		//--< VARIAVEIS AUXILIARES >---
		cSql += " BD7_OPELOT, BD7_NUMLOT, BD7_CODRDA, BD7_CODUNM "
	EndIf
	
	cSql += " FROM " + RetSqlName("BA0") + " BA0 "

	//TIPOS DE GUIA 
	cSql += " INNER JOIN " + RetSqlName("BCL") + " BCL "
	cSql += " ON BCL_FILIAL = '" + xFilial("BCL") + "' "
	cSql += " AND BCL_CODOPE = BA0_CODIDE || BA0_CODINT "
	cSql += " AND BCL.D_E_L_E_T_ = ' '  "

	//LOCAIS DE ATENDIMENTO 
	cSql += " INNER JOIN " + RetSqlName("BCG") + " BCG "
	cSql += " ON BCG_FILIAL = '" + xFilial("BCG") + "' "
	cSql += " AND BCG_CODOPE = BCL_CODOPE "
	cSql += " AND BCG.D_E_L_E_T_ = ' '  "

	//RDAs DA OPERADORA 
	cSql += " INNER JOIN " + RetSqlName("BAW") + " BAW "
	cSql += " ON BAW_FILIAL = '" + xFilial("BAW") + "' "
	cSql += " AND BAW_CODINT = BCL_CODOPE "
	cSql += " AND BAW.D_E_L_E_T_ = ' '  "

	//RDA 
	cSql += " INNER JOIN " + RetSqlName("BAU") + " BAU "
	cSql += " ON BAU_FILIAL = '" + xFilial("BAU") + "' "
	cSql += " AND BAU_CODIGO BETWEEN '" + __aRet[ 4 ] + "' AND '" + __aRet[ 5 ]  + "'"//RDA de ? RDA ate ? "
	cSql += " AND BAU_CODIGO = BAW_CODIGO "
	cSql += " AND BAU.D_E_L_E_T_ = ' '  "

	//PROTOCOLOS (indice F - BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODRDA+BCI_TIPGUI+DTOS(BCI_DTDIGI) ) 
	cSql += " INNER JOIN " + RetSqlName("BCI") + " BCI "
	cSql += " ON BCI_FILIAL = '" + xFilial("BCI") + "' "
	If lPeg
		cSql += "AND BCI_CODPEG BETWEEN '" + __aRet[ 7 ] + "' AND '" + __aRet[ 8 ] + "' " //Protocolo de ? Protocolo ate ?
	Else
		cSql += "AND BCI_CODPEG = '" + cPeg + "' " 
	EndIf
	cSql += " AND BCI_CODOPE = BCL_CODOPE "
	cSql += " AND BCI_CODLDP  IN " + __aRet[ 6 ] 
	cSql += " AND BCI_CODRDA = BAU_CODIGO "
	cSql += " AND BCI_TIPGUI = BCL_TIPGUI "
	cSql += " AND BCI_CODLDP = BCG_CODLDP "
	If lDTHRLB
		cSql += " AND SUBSTRING(BCI_DTHRLB,1,8) BETWEEN '" + __aRet[ 2 ] + __aRet[ 3 ] + "01' AND '" + __aRet[ 2 ] + __aRet[ 3 ] + "31' "
	Else	
		cSql += " AND BCI_DTDIGI < '" + __aRet[ 2 ] + __aRet[ 3 ] + "31' "
	EndIf
	cSql += " AND BCI.D_E_L_E_T_ = ' '  "

	//Resumo, Honoario e SADT 
	cSql += " INNER JOIN " + RetSqlName("BE4") + " BE4A "
	cSql += " ON BE4A.BE4_FILIAL = '" + xFilial("BE4") + "' "
	cSql += " AND BE4A.BE4_CODOPE = BCI_CODOPE "
	cSql += " AND BE4A.BE4_CODLDP = BCI_CODLDP "
	cSql += " AND BE4A.BE4_CODPEG = BCI_CODPEG "
	cSql += " AND BE4A.BE4_CODRDA = BCI_CODRDA "
	If cSituac == "1"
		cSql += " AND BE4A.BE4_SITUAC <> '2' "//1=Ativa;2=Cancelada;3=Bloqueada "
	Else
		cSql += " AND BE4A.BE4_SITUAC = '1' "//1=Ativa;2=Cancelada;3=Bloqueada "
	EndIf
	If lDTHRLB
		cSql += " AND BE4A.BE4_FASE = '4' "
		cSql += " AND BE4A.BE4_DTPAGT BETWEEN '" + cDtIni + "' AND '" + __aRet[ 2 ] + __aRet[ 3 ] + "31'"//DATA DE ENTREGA / RECONHECIMENTO NA COMPETENCIA EM PROCESSAMENTO "
	Else	
		cSql += " AND BE4A.BE4_FASE IN ('3','4') "
		cSql += " AND BE4A.BE4_DTDIGI BETWEEN '" + cDtIni + "' AND '" + __aRet[ 2 ] + __aRet[ 3 ] + "31'"//DATA DE ENTREGA / RECONHECIMENTO NA COMPETENCIA EM PROCESSAMENTO "
	EndIf	
	cSql += " AND (BE4A.BE4_LOTMOP = ' ' AND BE4A.BE4_LOTMOF = ' ') "
	cSql += " AND BE4A.BE4_TIPGUI <> '03' "
	cSql += " AND BE4A.D_E_L_E_T_ = ' '  "

 	//Solicitacao de internacao 
	cSql += " LEFT JOIN " + RetSqlName("BE4") + " BE4B "
	cSql += " ON BE4B.BE4_FILIAL = BE4A.BE4_FILIAL "
	cSql += " AND BE4B.BE4_CODOPE = SUBSTRING(BE4A.BE4_GUIINT,01,4) "
	cSql += " AND BE4B.BE4_CODLDP = SUBSTRING(BE4A.BE4_GUIINT,05,4) "
	cSql += " AND BE4B.BE4_CODPEG = SUBSTRING(BE4A.BE4_GUIINT,09,8) "
	cSql += " AND BE4B.BE4_NUMERO = SUBSTRING(BE4A.BE4_GUIINT,17,8) "
	cSql += " AND BE4B.BE4_TIPGUI = '03' "
	cSql += " AND BE4B.D_E_L_E_T_ = ' '  "

	cSql += " INNER JOIN " + RetSqlName("BD6") + " BD6 "
	cSql += " ON BD6_FILIAL = '" + xFilial("BD6") + "' "
	cSql += " AND BD6_CODOPE = BE4A.BE4_CODOPE "
	cSql += " AND BD6_CODLDP = BE4A.BE4_CODLDP "
	cSql += " AND BD6_CODPEG = BE4A.BE4_CODPEG "
	If !Empty(cNumAte)
		cSql += " AND BD6_NUMERO = BD5_NUMERO "
		cSql += " AND BD6_NUMERO >= '" + cNumDe + "' AND BD6_NUMERO < '" + cNumAte + "' "
	Else	
		cSql += " AND BD6_NUMERO = BE4A.BE4_NUMERO "
	EndIf	
	cSql += " AND BD6_ORIMOV = BE4A.BE4_ORIMOV "
	cSql += " AND BD6.D_E_L_E_T_ = ' '  "

	cSql += " INNER JOIN " + RetSqlName("BD7") + " BD7 "
	cSql += " ON BD7_FILIAL = '" + xFilial("BD7") + "' "
	cSql += " AND BD7_CODOPE = BD6_CODOPE "
	cSql += " AND BD7_CODLDP = BD6_CODLDP "
	cSql += " AND BD7_CODPEG = BD6_CODPEG "
	cSql += " AND BD7_NUMERO = BD6_NUMERO "
	cSql += " AND BD7_ORIMOV = BD6_ORIMOV "
	cSql += " AND BD7_SEQUEN = BD6_SEQUEN "
	cSql += " AND BD7_BLOPAG <> '1' "
	cSql += " AND BD7_VLRPAG > 0 "
	cSql += " AND BD7.D_E_L_E_T_ = ' '  "

	cSql += " INNER JOIN " + RetSqlName("BR8") + " BR8 "
	cSql += " ON BR8.BR8_FILIAL = '" + xFilial("BR8") + "' "
	cSql += " AND BR8.BR8_CODPAD = BD6.BD6_CODPAD "
	cSql += " AND BR8.BR8_CODPSA = BD6.BD6_CODPRO "
	cSql += " AND BR8.D_E_L_E_T_ = ' '  "

	If lOdonto
		cSql += " LEFT OUTER JOIN " + RetSqlName("B04") + " B04 "
		cSql += " ON B04.B04_FILIAL = '" + xFilial("B04") + "' "
		cSql += " AND B04.B04_CODIGO = BD6.BD6_DENREG "
		cSql += " AND B04.D_E_L_E_T_ = ' '  "
	EndIf

	cSql += " WHERE BA0_FILIAL = '" + xFilial("BA0")  + "' "
	cSql += " AND BA0_CODIDE || BA0_CODINT  = '" + __aRet[ 1 ] + "' "
	cSql += " AND BA0.D_E_L_E_T_ = ' '  "

	If lPeg
		cSql += "GROUP BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_TIPGUI "
	Else
		cSql += "ORDER BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO "
	EndIf
	
Case nOpcao == 3 //Segundo processamento da guia BD5_LOTMOP preenchido e BD5_LOTMOF vazio, FASE somente 4
	
	If lPeg
		cSql += " SELECT BD6_CODOPE, BD6_CODLDP, BD6_CODPEG,BD6_TIPGUI, COUNT(1) QTDE "	
	Else
	
		cSql += " SELECT "
		//--< DADOS DO PROTOCOLO >--- "
		cSql += " BCI_DATREC, "
		//--< DADOS DA GUIA >--- "
		cSql += " BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_TIPGUI, BD5_TPGRV, BD5_TIPADM, BD5_TIPPRE, BD5_NUMIMP, BD6_SEQIMP, "
		cSql += " BD6_TPGRV, BD5_INDACI, BD5_TIPATE, BD5_DTPAGT, BD6_VLRAPR, BD7_VLRMAN, BD5_TIPCON, BD7_MOTBLO, BD5_GUESTO, BD5_ESTORI, BD5_LOTMOE, BD5_LOTMOP, "
		cSql += " BD5_DATSOL, BD5.R_E_C_N_O_ REG, BD6_OPEORI, BD6_VLRPAG, BD6_VLRGLO, BD6_BLOCPA, BD7_PERCEN, BD5_TIPFAT, BD5_LOTMOF, "
		//--< DADOS DA REDE DE ATENDIMENTO >--- "
		cSql += " BD6_CODRDA, BD5_TIPPRE, BD5_CODLOC, BD5_LOCAL, BD5_CODESP, BD7_CODESP, BAU_MUN, BAU_OBRPTO, BAU_CODIGO, BAU_TIPPRE, BAU_CNES, "
		//--< DADOS DO BENEFICIARIO >--- "
		cSql += " BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO, "
		//--< DADOS DO PROCEDIMENTO >--- "
		cSql += " BD6_CODPRO, BD6_QTDPRO, BD6_DATPRO, BR8_TPPROC, BD7_VLRAPR, BD5_DATPRO, BD6_DENREG, BD6_FADENT, BD6_CODPAD, BD6_CODTAB, "
		cSql += " BR8_CODPSA, BR8_CODPAD, BD7_DATPRO, " + Iif(lOdonto,"B04_TIPO,","") +  " BR8_ODONTO, "
		//--< VALORES DE COPARTICIPACAO >--- "
		cSql += " BD6_VLRPF, BD6_VLRTPF, BD7_VLRTPF, "
		//--< VALORES DE PAGAMENTO >--- "
		cSql += " BD7_VLRPAG, BD7_CODRDA, BD6_NFE, BD7_LIBERA, BD7_FASE, BD7_SITUAC, BD7_BLOPAG,BD7_RECSIP,"
		//--< VALORES DE GLOSA >--- "
		cSql += " BD7_VLRGLO, BD5_DTDIGI, " + Iif(lDTHRLB,"BCI_DTHRLB, ","")  
		//--< VARIAVEIS AUXILIARES >---
		cSql += " BD7_OPELOT, BD7_NUMLOT, BD7_CODRDA, BD5_GUIINT, BD5_GUIPRI, BD7_CODUNM "
	EndIf
	
	cSql += " FROM " + RetSqlName("BA0") + " BA0 "
	
	//TIPOS DE GUIA "
	cSql += " INNER JOIN " + RetSqlName("BCL") + " BCL "
	cSql += " ON BCL_FILIAL = '" + xFilial("BCL") + "' "
	cSql += " AND BCL_CODOPE = BA0_CODIDE || BA0_CODINT "
	cSql += " AND BCL.D_E_L_E_T_ = ' '  "
	
	//LOCAIS DE ATENDIMENTO "
	cSql += " INNER JOIN " + RetSqlName("BCG") + " BCG "
	cSql += " ON BCG_FILIAL = '" + xFilial("BCG") + "' "
	cSql += " AND BCG_CODOPE = BCL_CODOPE "
	cSql += " AND BCG.D_E_L_E_T_ = ' '  "
	
	//RDAs DA OPERADORA "
	cSql += " INNER JOIN " + RetSqlName("BAW") + " BAW "
	cSql += " ON BAW_FILIAL = '" + xFilial("BAW") + "' "
	cSql += " AND BAW_CODINT = BCL_CODOPE "
	cSql += " AND BAW.D_E_L_E_T_ = ' '  "
	
	//RDA "
	cSql += " INNER JOIN " + RetSqlName("BAU") + " BAU "
	cSql += " ON BAU_FILIAL = '" + xFilial("BAU") + "' "
	cSql += " AND BAU_CODIGO BETWEEN '" + __aRet[ 4 ] + "' AND '" + __aRet[ 5 ] + "'" //RDA de ? RDA ate ? "
	cSql += " AND BAU_CODIGO = BAW_CODIGO "
	cSql += " AND BAU.D_E_L_E_T_ = ' '  "
	
	//PROTOCOLOS (indice F - BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODRDA+BCI_TIPGUI+DTOS(BCI_DTDIGI) ) "
	cSql += " INNER JOIN " + RetSqlName("BCI") + " BCI "
	cSql += " ON BCI_FILIAL = '" + xFilial("BCI") + "' "
	If lPeg
		cSql += "AND BCI_CODPEG BETWEEN '" + __aRet[ 7 ] + "' AND '" + __aRet[ 8 ] + "' " //Protocolo de ? Protocolo ate ?
	Else
		cSql += "AND BCI_CODPEG = '" + cPeg + "' " 
	EndIf
	cSql += " AND BCI_CODOPE = BCL_CODOPE "
	cSql += " AND BCI_CODLDP  IN " + __aRet[ 6 ] 
	cSql += " AND BCI_CODRDA = BAU_CODIGO "
	cSql += " AND BCI_TIPGUI = BCL_TIPGUI "
	cSql += " AND BCI_CODLDP = BCG_CODLDP "
	cSql += " AND BCI.D_E_L_E_T_ = ' '  "
	
	cSql += " INNER JOIN " + RetSqlName("BD5") + " BD5 "
	cSql += " ON BD5_FILIAL = '" + xFilial("BD5") + "' "
	cSql += " AND BD5_CODOPE = BCI_CODOPE "
	cSql += " AND BD5_CODLDP = BCI_CODLDP "
	cSql += " AND BD5_CODPEG = BCI_CODPEG "
	If !Empty(cNumAte) .And. !lPeg
		cSql += " AND BD6_NUMERO = BD5_NUMERO "
		cSql += " AND BD5_NUMERO >= '" + cNumDe + "' AND BD5_NUMERO < '" + cNumAte + "' "
	EndIf
	cSql += " AND BD5_CODRDA = BCI_CODRDA "
	If cSituac == "1"
		cSql += " AND BD5_SITUAC <> '2' "//1=Ativa;2=Cancelada;3=Bloqueada "
	Else
		cSql += " AND BD5_SITUAC = '1' "//1=Ativa;2=Cancelada;3=Bloqueada "
	EndIf
	cSql += " AND BD5_FASE = '4' "
	cSql += " AND BD5_LOTMOP <> ' ' "
	cSql += " AND BD5_LOTMOF = ' ' "
	If lDTHRLB
		cSql += " AND BD5_TIPGUI NOT IN ('04','10') " // Reembolso e Recurso de Glosa "
	Else
		cSql += " AND BD5_TIPGUI <> '10' " // Recurso de Glosa "
	Endif	
	cSql += " AND BD5.D_E_L_E_T_ = ' '  "
	
	cSql += " INNER JOIN " + RetSqlName("BD6") + " BD6 "
	cSql += " ON BD6_FILIAL = '" + xFilial("BD6") + "' "
	cSql += " AND BD6_CODOPE = BD5_CODOPE "
	cSql += " AND BD6_CODLDP = BD5_CODLDP "
	cSql += " AND BD6_CODPEG = BD5_CODPEG "
	If !Empty(cNumAte)
		cSql += " AND BD6_NUMERO >= '" + cNumDe + "' AND BD6_NUMERO < '" + cNumAte + "' "
	Else	
		cSql += " AND BD6_NUMERO = BD5_NUMERO "
	EndIf	
	cSql += " AND BD6_ORIMOV = BD5_ORIMOV "
	cSql += " AND BD6.D_E_L_E_T_ = ' '  "
	
	cSql += " INNER JOIN " + RetSqlName("BD7") + " BD7 "
	cSql += " ON BD7_FILIAL = '" + xFilial("BD7") + "' "
	cSql += " AND BD7_CODOPE = BD6_CODOPE "
	cSql += " AND BD7_CODLDP = BD6_CODLDP "
	cSql += " AND BD7_CODPEG = BD6_CODPEG "
	cSql += " AND BD7_NUMERO = BD6_NUMERO "
	cSql += " AND BD7_ORIMOV = BD6_ORIMOV "
	cSql += " AND BD7_SEQUEN = BD6_SEQUEN "
	cSql += " AND BD7_OPELOT = '" + __aRet[ 1 ] + "' "
	If !lDTHRLB
		cSql += " AND BD7_NUMLOT BETWEEN '" + Substr(cDtIni,1,6) + "0000' AND '" + __aRet[ 2 ] + __aRet[ 3 ] + "9999' "
	EndIf
	cSql += " AND BD7_BLOPAG <> '1' "
	cSql += " AND BD7_VLRPAG > 0 "
	cSql += " AND BD7.D_E_L_E_T_ = ' '  "
	
	cSql += " INNER JOIN " + RetSqlName("BR8") + " BR8 "
	cSql += " ON BR8.BR8_FILIAL = '" + xFilial("BR8") + "' "
	cSql += " AND BR8.BR8_CODPAD = BD6.BD6_CODPAD "
	cSql += " AND BR8.BR8_CODPSA = BD6.BD6_CODPRO "
	cSql += " AND BR8.D_E_L_E_T_ = ' '  "
	
	If lOdonto
		cSql += " LEFT OUTER JOIN " + RetSqlName("B04") + " B04 "
		cSql += " ON B04.B04_FILIAL  = '" + xFilial("B04") + "' "
		cSql += " AND B04.B04_CODIGO = BD6.BD6_DENREG "
		cSql += " AND B04.D_E_L_E_T_ = ' '  "
	EndIf
	
	cSql += " WHERE BA0_FILIAL = '" + xFilial("BA0") + "' "
	cSql += " AND BA0_CODIDE || BA0_CODINT  = '" + __aRet[ 1 ] + "' "
	cSql += " AND BA0.D_E_L_E_T_ = ' '  "
	
	If lPeg
		cSql += "GROUP BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_TIPGUI "
	EndIf
	
	
		cSql += " UNION "
	
	//==============================================================
	// INICIO Reembolso LOTMOP preenchido 
	//==============================================================
	
		If lPeg
			cSql += " SELECT BD6_CODOPE, BD6_CODLDP, BD6_CODPEG,BD6_TIPGUI, COUNT(1) QTDE "	
		Else
			cSql += " SELECT "
			//--< DADOS DO PROTOCOLO >---
			cSql += " BCI_DATREC, "
			//--< DADOS DA GUIA >---
			cSql += " BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_TIPGUI, BD5_TPGRV, BD5_TIPADM, BD5_TIPPRE, BD5_NUMIMP, BD6_SEQIMP, "
			cSql += " BD6_TPGRV, BD5_INDACI, BD5_TIPATE, BD5_DTPAGT, BD6_VLRAPR, BD7_VLRMAN, BD5_TIPCON, BD7_MOTBLO, BD5_GUESTO, BD5_ESTORI, BD5_LOTMOE, BD5_LOTMOP, "
			cSql += " BD5_DATSOL, BD5.R_E_C_N_O_ REG, BD6_OPEORI, BD6_VLRPAG, BD6_VLRGLO, BD6_BLOCPA, BD7_PERCEN, BD5_TIPFAT, BD5_LOTMOF,"
			//--< DADOS DA REDE DE ATENDIMENTO >---
			cSql += " BD6_CODRDA, BD5_TIPPRE, BD5_CODLOC, BD5_LOCAL, BD5_CODESP, BD7_CODESP, BAU_MUN, BAU_OBRPTO, BAU_CODIGO, BAU_TIPPRE, BAU_CNES, "
			//--< DADOS DO BENEFICIARIO >---
			cSql += " BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO, "
			//--< DADOS DO PROCEDIMENTO >---
			cSql += " BD6_CODPRO, BD6_QTDPRO, BD6_DATPRO, BR8_TPPROC, BD7_VLRAPR, BD5_DATPRO, BD6_DENREG, BD6_FADENT, BD6_CODPAD, BD6_CODTAB, "
			cSql += " BR8_CODPSA, BR8_CODPAD, BD7_DATPRO, " + Iif(lOdonto,"B04_TIPO,","") +  " BR8_ODONTO, "
			//--< VALORES DE COPARTICIPACAO >---
			cSql += " BD6_VLRPF, BD6_VLRTPF, BD7_VLRTPF, "
			//--< VALORES DE PAGAMENTO >---
			cSql += " BD7_VLRPAG, BD7_CODRDA, BD6_NFE, BD7_LIBERA, BD7_FASE, BD7_SITUAC, BD7_BLOPAG,BD7_RECSIP, "
			//--< VALORES DE GLOSA >---
			cSql += " BD7_VLRGLO, BD5_DTDIGI, " + Iif(lDTHRLB,"BCI_DTHRLB, ","") 
			//--< VARIAVEIS AUXILIARES >---
			cSql += " BD7_OPELOT, BD7_NUMLOT, BD7_CODRDA, BD5_GUIINT, BD5_GUIPRI, BD7_CODUNM "
		
		EndIf		
		
		cSql += " FROM " + RetSqlName("BA0") + " BA0 "
		//TIPOS DE GUIA
		cSql += " INNER JOIN " + RetSqlName("BCL") + " BCL "
		cSql += " ON BCL_FILIAL = '" + xFilial("BCL") + "' "
		cSql += " AND BCL_CODOPE = BA0_CODIDE || BA0_CODINT "
		cSql += " AND BCL.D_E_L_E_T_ = ' ' "
		//LOCAIS DE ATENDIMENTO
		cSql += " INNER JOIN " + RetSqlName("BCG") + " BCG "
		cSql += " ON BCG_FILIAL = '" + xFilial("BCG") + "' "
		cSql += " AND BCG_CODOPE = BCL_CODOPE "
		cSql += " AND BCG.D_E_L_E_T_ = ' ' "
		//RDAs DA OPERADORA
		cSql += " INNER JOIN " + RetSqlName("BAW") + " BAW "
		cSql += " ON BAW_FILIAL = '" + xFilial("BAW") + "' "
		cSql += " AND BAW_CODINT = BCL_CODOPE "
		cSql += " AND BAW.D_E_L_E_T_ = ' ' "
		//RDA
		cSql += " INNER JOIN " + RetSqlName("BAU") + " BAU "
		cSql += " ON BAU_FILIAL = '" + xFilial("BAU") + "' "
		cSql += " AND BAU_CODIGO BETWEEN '" + __aRet[ 4 ] + "' AND '" + __aRet[ 5 ] + "' " //RDA de ? RDA ate ?
		cSql += " AND BAU_CODIGO = BAW_CODIGO "
		cSql += " AND BAU.D_E_L_E_T_ = ' ' "
		//PROTOCOLOS (indice F - BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODRDA+BCI_TIPGUI+DTOS(BCI_DTDIGI) )
		cSql += " INNER JOIN " + RetSqlName("BCI") + " BCI "
		cSql += " ON BCI_FILIAL = '" + xFilial("BCI") + "' "
		If lPeg
			cSql += " AND BCI_CODPEG BETWEEN '" + __aRet[ 7 ] + "' AND '" + __aRet[ 8 ] + "' " //Protocolo de ? Protocolo ate ?
		Else
			cSql += " AND BCI_CODPEG = '" + cPeg + "' " 
		EndIf
		cSql += " AND BCI_CODOPE = BCL_CODOPE "
		cSql += " AND BCI_CODLDP IN " + __aRet[ 6 ] + " "  //Local de Digitação de ? Local de Digitação ate ?
		cSql += " AND BCI_CODRDA = BAU_CODIGO "
		cSql += " AND BCI_TIPGUI = BCL_TIPGUI "
		cSql += " AND BCI_CODLDP = BCG_CODLDP "		
	
		If lDTHRLB
			cSql += " AND BCI_DTHRLB = ' ' " // 18/04/2017 REEMBOLSO NÃO TEM DTHRLB 		
		EndIf 			
		cSql += " AND BCI.D_E_L_E_T_ = ' ' "
		
		cSql += " INNER JOIN " + RetSqlName("BD5") + " BD5 "
		cSql += " ON BD5_FILIAL = '" + xFilial("BD5") + "' "
		cSql += " AND BD5_CODOPE = BCI_CODOPE "
		cSql += " AND BD5_CODLDP = BCI_CODLDP "
		cSql += " AND BD5_CODPEG = BCI_CODPEG "
		cSql += " AND BD5_CODRDA = BCI_CODRDA "
		If cSituac == "1"
			cSql += " AND BD5_SITUAC <> '2' "//1=Ativa;2=Cancelada;3=Bloqueada		
		Else
			cSql += " AND BD5_SITUAC = '1' "//1=Ativa;2=Cancelada;3=Bloqueada
		EndIf		
		cSql += " AND BD5_FASE IN ('3','4') "		
		cSql += " AND (BD5_LOTMOP <> ' ' AND BD5_LOTMOF = ' ') "
		cSql += " AND BD5_TIPGUI = '04' "// Reembolso
		cSql += " AND BD5.D_E_L_E_T_ = ' ' "
		cSql += " INNER JOIN " + RetSqlName("BD6") + " BD6 "
		cSql += " ON BD6_FILIAL = '" + xFilial("BD6") + "' "
		cSql += " AND BD6_CODOPE = BD5_CODOPE "
		cSql += " AND BD6_CODLDP = BD5_CODLDP "
		cSql += " AND BD6_CODPEG = BD5_CODPEG "
		If !Empty(cNumAte)
			cSql += " AND BD6_NUMERO = BD5_NUMERO "
			cSql += " AND BD6_NUMERO >= '" + cNumDe + "' AND BD6_NUMERO < '" + cNumAte + "' "
		Else	
			cSql += " AND BD6_NUMERO = BD5_NUMERO "
		EndIf
		cSql += " AND BD6_ORIMOV = BD5_ORIMOV "
		cSql += " AND BD6.D_E_L_E_T_ = ' ' "
		cSql += " INNER JOIN " + RetSqlName("BD7") + " BD7 "
		cSql += " ON BD7_FILIAL = '" + xFilial("BD7") + "' "
		cSql += " AND BD7_CODOPE = BD6_CODOPE "
		cSql += " AND BD7_CODLDP = BD6_CODLDP "
		cSql += " AND BD7_CODPEG = BD6_CODPEG "
		cSql += " AND BD7_NUMERO = BD6_NUMERO "
		cSql += " AND BD7_ORIMOV = BD6_ORIMOV "
		cSql += " AND BD7_SEQUEN = BD6_SEQUEN "
		cSql += " AND BD7_BLOPAG <> '1' "
		cSql += " AND BD7_VLRPAG > 0 "
		cSql += " AND BD7.D_E_L_E_T_ = ' ' "
		cSql += " INNER JOIN " + RetSqlName("BR8") + " BR8 "
		cSql += " ON BR8.BR8_FILIAL = '" + xFilial("BR8") + "' "
		cSql += " AND BR8.BR8_CODPAD = BD6.BD6_CODPAD "
		cSql += " AND BR8.BR8_CODPSA = BD6.BD6_CODPRO "
		cSql += " AND BR8.D_E_L_E_T_ = ' ' "
		
		//B44_FILIAL+B44_CODPEG+B44_NUMGUI                                                                                                                                
		cSql += " INNER  JOIN " + RetSqlName("B44") + " B44 "
		cSql += " ON B44.B44_FILIAL = '" + xFilial("B44") + "' "
		cSql += " AND B44.B44_CODPEG = BD6.BD6_CODPEG "
		cSql += " AND B44.B44_NUMGUI = BD6.BD6_NUMERO "
		cSql += " AND B44.B44_PREFIX <> ' ' "
		cSql += " AND B44.B44_NUM <> ' ' "	

		If lDTHRLB
			cSql += " AND B44_STATUS = '2' "
		ElseIf B44->(FieldPos('B44_DTLBFN')) > 0 //CAMPO SOMENTE DA V12
			cSql += " AND B44.B44_DTLBFN BETWEEN '" + __aRet[ 2 ] + __aRet[ 3 ] + "01' AND '" + __aRet[ 2 ] + __aRet[ 3 ] + "31' "		
		EndIf	
		cSql += " AND B44.D_E_L_E_T_ = ' ' "
		
		If lOdonto
			cSql += " LEFT OUTER JOIN " + RetSqlName("B04") + " B04 "
			cSql += " ON B04.B04_FILIAL = '" + xFilial("B04") + "' "
			cSql += " AND B04.B04_CODIGO = BD6.BD6_DENREG "
			cSql += " AND B04.D_E_L_E_T_ = ' ' "		
		EndIf
		
		cSql += " WHERE BA0_FILIAL = '" + xFilial("BA0") + "' "
		cSql += " AND BA0_CODIDE || BA0_CODINT  = '" + __aRet[ 1 ] + "' "
		cSql += " AND BA0.D_E_L_E_T_ = ' ' "
		
		If lPeg
			cSql += " GROUP BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_TIPGUI "
		Else
			cSql += " ORDER BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO "
		EndIf
	
	
	//==============================================================
	// FIM Reembolso 
	//==============================================================	
	
Case nOpcao == 4 //Segundo processamento da guia BE4_LOTMOP preenchido e BE4_LOTMOF vazio FASE somente 4
	
	If lPeg
		cSql += " SELECT BD6_CODOPE, BD6_CODLDP, BD6_CODPEG,BD6_TIPGUI, COUNT(1) QTDE "	
	Else
	
		cSql += " SELECT "
		//--< DADOS DO PROTOCOLO >--- "
		cSql += " BCI_DATREC, "
		//--< DADOS DA GUIA >--- "
		cSql += " BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_TIPGUI, BE4A.BE4_TIPADM, BE4A.BE4_TIPPRE, BE4A.BE4_NUMIMP, BD6_SEQIMP, BD6_TPGRV, BE4A.BE4_DTFIMF, BE4A.BE4_DIASIN, BE4A.BE4_DIASPR,  "
		cSql += " BD6_VLRAPR, BD7_VLRMAN, BE4A.BE4_DTDIGI, BE4A.BE4_DTPAGT, BE4A.BE4_DTALTA, BE4A.BE4_CODOPE, BE4A.BE4_ANOINT, BE4A.BE4_MESINT, BE4A.BE4_NUMINT, BE4A.BE4_GRPINT, BE4A.BE4_REGINT, BE4A.BE4_CIDREA, "
		cSql += " BE4A.BE4_CID, BE4A.BE4_TIPALT, BE4A.BE4_ATERNA, BE4A.BE4_NRDCNV, BE4A.BE4_NRDCOB, BE4A.BE4_TIPFAT, BE4A.BE4_INDACI, BE4A.BE4_PRVINT, BD7_MOTBLO, BE4A.BE4_CODPEG, BE4A.BE4_CODLDP, "
		cSql += " BE4A.BE4_NUMERO, BE4A.BE4_GUIINT, BE4A.BE4_GUESTO, BE4A.BE4_ESTORI, BE4A.BE4_LOTMOE, BE4A.BE4_LOTMOP, BE4A.BE4_LOTMOF, BE4A.R_E_C_N_O_ REG, BD6_OPEORI, BD6_VLRPAG, BD6_VLRGLO, BD6_BLOCPA, "
		//--< DADOS DA SOLICITACAO >--- "
		cSql += " BE4B.BE4_DTDIGI DTSOLINT, "
		//--< DADOS DA REDE DE ATENDIMENTO >--- "
		cSql += " BD6_CODRDA, BE4A.BE4_CODLOC, BE4A.BE4_LOCAL, BE4A.BE4_CODESP, BD7_CODESP, BAU_MUN, BAU_OBRPTO, BAU_CODIGO, BAU_TIPPRE, BAU_CNES, "
		//--< DADOS DO BENEFICIARIO >--- "
		cSql += " BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO, "
		//--< DADOS DO PROCEDIMENTO >--- "
		cSql += " BD6_CODPRO, BD6_QTDPRO, BD6_DATPRO, BR8_TPPROC, BD7_VLRAPR, BD6_DENREG, BD6_FADENT, BD6_CODPAD, BD6_CODTAB, BE4A.BE4_DTINIF, "
		cSql += " BE4A.BE4_DATPRO, BD6_SEQUEN, BR8_TIPDIA, BR8_CODPSA, BR8_CODPAD, BD7_DATPRO, " + Iif(lOdonto,"B04_TIPO,","") +  " BR8_ODONTO, "
		//--< VALORES DE COPARTICIPACAO >--- "
		cSql += " BD6_VLRPF, BD6_VLRTPF, BD7_VLRTPF, "
		//--< VALORES DE PAGAMENTO >--- "
		cSql += " BD7_VLRPAG, BD7_CODRDA, BD6_NFE, BD7_LIBERA, BD7_FASE, BD7_SITUAC, BD7_BLOPAG, BD7_PERCEN, "
		//--< VALORES DE GLOSA >--- "
		cSql += " BD7_VLRGLO, " + Iif(lDTHRLB,"BCI_DTHRLB, ","")  
		//--< VARIAVEIS AUXILIARES >---
		cSql += " BD7_OPELOT, BD7_NUMLOT, BD7_CODRDA, BD7_CODUNM "
	EndIf
	
	cSql += " FROM " + RetSqlName("BA0") + " BA0 "
	
	//TIPOS DE GUIA "
	cSql += " INNER JOIN " + RetSqlName("BCL") + " BCL "
	cSql += " ON BCL_FILIAL = '" + xFilial("BCL") + "' "
	cSql += " AND BCL_CODOPE = BA0_CODIDE || BA0_CODINT "
	cSql += " AND BCL.D_E_L_E_T_ = ' '  "
	
	//LOCAIS DE ATENDIMENTO "
	cSql += " INNER JOIN " + RetSqlName("BCG") + " BCG "
	cSql += " ON BCG_FILIAL = '" + xFilial("BCG") + "' "
	cSql += " AND BCG_CODOPE = BCL_CODOPE "
	cSql += " AND BCG.D_E_L_E_T_ = ' '  "
	
	//RDAs DA OPERADORA "
	cSql += " INNER JOIN " + RetSqlName("BAW") + " BAW "
	cSql += " ON BAW_FILIAL = '" + xFilial("BAW") + "' "
	cSql += " AND BAW_CODINT = BCL_CODOPE "
	cSql += " AND BAW.D_E_L_E_T_ = ' '  "
	
	//RDA "
	cSql += " INNER JOIN " + RetSqlName("BAU") + " BAU "
	cSql += " ON BAU_FILIAL = '" + xFilial("BAU") + "' "
	cSql += " AND BAU_CODIGO BETWEEN '" + __aRet[ 4 ] + "' AND '" + __aRet[ 5 ] + "'" //RDA de ? RDA ate ? "
	cSql += " AND BAU_CODIGO = BAW_CODIGO "
	cSql += " AND BAU.D_E_L_E_T_ = ' '  "
	
	//PROTOCOLOS (indice F - BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODRDA+BCI_TIPGUI+DTOS(BCI_DTDIGI) ) "
	cSql += " INNER JOIN " + RetSqlName("BCI") + " BCI "
	cSql += " ON BCI_FILIAL = '" + xFilial("BCI") + "' "
	If lPeg
		cSql += " AND BCI_CODPEG BETWEEN '" + __aRet[ 7 ] + "' AND '" + __aRet[ 8 ] + "' " //Protocolo de ? Protocolo ate ?
	Else
		cSql += " AND BCI_CODPEG = '" + cPeg + "' " 
	EndIf
	cSql += " AND BCI_CODOPE = BCL_CODOPE "
	cSql += " AND BCI_CODLDP  IN " + __aRet[ 6 ]  //Local de Digitação de ? Local de Digitação ate ? "
	cSql += " AND BCI_CODRDA = BAU_CODIGO "
	cSql += " AND BCI_TIPGUI = BCL_TIPGUI "
	cSql += " AND BCI_CODLDP = BCG_CODLDP "
	cSql += " AND BCI.D_E_L_E_T_ = ' '  "
	
	//Resumo, Honoario e SADT "
	cSql += " INNER JOIN " + RetSqlName("BE4") + " BE4A "
	cSql += " ON BE4A.BE4_FILIAL = '" + xFilial("BE4") + "' "
	cSql += " AND BE4A.BE4_CODOPE = BCI_CODOPE "
	cSql += " AND BE4A.BE4_CODLDP = BCI_CODLDP "
	cSql += " AND BE4A.BE4_CODPEG = BCI_CODPEG "
	cSql += " AND BE4A.BE4_CODRDA = BCI_CODRDA "
	If cSituac == "1"
		cSql += " AND BE4A.BE4_SITUAC <> '2' "//1=Ativa;2=Cancelada;3=Bloqueada "
	Else
		cSql += " AND BE4A.BE4_SITUAC = '1' "//1=Ativa;2=Cancelada;3=Bloqueada "
	EndIf
	cSql += " AND BE4A.BE4_FASE = '4' "
	cSql += " AND BE4A.BE4_LOTMOP <> ' ' "
	cSql += " AND BE4A.BE4_LOTMOF = ' ' "
	cSql += " AND BE4A.BE4_TIPGUI <> '03' "
	cSql += " AND BE4A.D_E_L_E_T_ = ' '  "
	
	//Solicitacao de internacao "
	cSql += " LEFT JOIN " + RetSqlName("BE4") + " BE4B "
	cSql += " ON BE4B.BE4_FILIAL = BE4A.BE4_FILIAL "
	cSql += " AND BE4B.BE4_CODOPE = SUBSTRING(BE4A.BE4_GUIINT,01,4) "
	cSql += " AND BE4B.BE4_CODLDP = SUBSTRING(BE4A.BE4_GUIINT,05,4) "
	cSql += " AND BE4B.BE4_CODPEG = SUBSTRING(BE4A.BE4_GUIINT,09,8) "
	cSql += " AND BE4B.BE4_NUMERO = SUBSTRING(BE4A.BE4_GUIINT,17,8) "
	cSql += " AND BE4B.BE4_TIPGUI = '03' "
	cSql += " AND BE4B.D_E_L_E_T_ = ' '  "
	
	cSql += " INNER JOIN " + RetSqlName("BD6") + " BD6 "
	cSql += " ON BD6_FILIAL = '" + xFilial("BD6") + "' "
	cSql += " AND BD6_CODOPE = BE4A.BE4_CODOPE "
	cSql += " AND BD6_CODLDP = BE4A.BE4_CODLDP "
	cSql += " AND BD6_CODPEG = BE4A.BE4_CODPEG "
	If !Empty(cNumAte)
		cSql += " AND BD6_NUMERO = BD5_NUMERO "
		cSql += " AND BD6_NUMERO >= '" + cNumDe + "' AND BD6_NUMERO < '" + cNumAte + "' "
	Else	
		cSql += " AND BD6_NUMERO = BE4A.BE4_NUMERO "
	EndIf	
	cSql += " AND BD6_ORIMOV = BE4A.BE4_ORIMOV "
	cSql += " AND BD6.D_E_L_E_T_ = ' '  "
	
	cSql += " INNER JOIN " + RetSqlName("BD7") + " BD7 "
	cSql += " ON BD7_FILIAL = '" + xFilial("BD7") + "' "
	cSql += " AND BD7_CODOPE = BD6_CODOPE "
	cSql += " AND BD7_CODLDP = BD6_CODLDP "
	cSql += " AND BD7_CODPEG = BD6_CODPEG "
	cSql += " AND BD7_NUMERO = BD6_NUMERO "
	cSql += " AND BD7_ORIMOV = BD6_ORIMOV "
	cSql += " AND BD7_SEQUEN = BD6_SEQUEN "
	cSql += " AND BD7_OPELOT = '" + __aRet[ 1 ] + "' "
	If !lDTHRLB
		cSql += " AND BD7_NUMLOT BETWEEN '" + Substr(cDtIni,1,6) + "0000' AND '" + __aRet[ 2 ] + __aRet[ 3 ] + "9999' "
	EndIf
	cSql += " AND BD7_BLOPAG <> '1' "
	cSql += " AND BD7_VLRPAG > 0 "
	cSql += " AND BD7.D_E_L_E_T_ = ' '  "
	
	cSql += " INNER JOIN " + RetSqlName("BR8") + " BR8 "
	cSql += " ON BR8.BR8_FILIAL = '" + xFilial("BR8") + "' "
	cSql += " AND BR8.BR8_CODPAD = BD6.BD6_CODPAD "
	cSql += " AND BR8.BR8_CODPSA = BD6.BD6_CODPRO "
	cSql += " AND BR8.D_E_L_E_T_ = ' '  "
	
	If lOdonto
		cSql += " LEFT OUTER JOIN " + RetSqlName("B04") + " B04 "
		cSql += " ON B04.B04_FILIAL  = '" + xFilial("B04") + "' "
		cSql += " AND B04.B04_CODIGO = BD6.BD6_DENREG "
		cSql += " AND B04.D_E_L_E_T_ = ' '  "
	EndIf
	
	cSql += " WHERE BA0_FILIAL = '" + xFilial("BA0") + "' "
	cSql += " AND BA0_CODIDE || BA0_CODINT  = '" + __aRet[ 1 ] + "'"
	cSql += " AND BA0.D_E_L_E_T_ = ' '  "
	
	If lPeg
		cSql += " GROUP BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_TIPGUI "
	Else
		cSql += " ORDER BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO "
	EndIf
	
Case nOpcao == 5 // Guias de Alteração BD5
	
	If lPeg
		cSql += " SELECT BD6_CODOPE, BD6_CODLDP, BD6_CODPEG,BD6_TIPGUI, COUNT(1) QTDE "	
	Else
		cSql += " SELECT "
		//--< DADOS DO PROTOCOLO >--- "
		cSql += " BCI_DATREC, "
		//--< DADOS DA GUIA >--- "
		cSql += " BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_TIPGUI, BD5_TPGRV, BD5_TIPADM, BD5_TIPPRE, BD5_NUMIMP, BD6_SEQIMP, "
		cSql += " BD6_TPGRV, BD5_INDACI, BD5_TIPATE, BD5_DTPAGT, BD6_VLRAPR, BD7_VLRMAN, BD5_TIPCON, BD7_MOTBLO, BD5_GUESTO, BD5_ESTORI, BD5_LOTMOE, BD5_LOTMOP, "
		cSql += " BD5_DATSOL, BD5.R_E_C_N_O_ REG, BD6_OPEORI, BD6_VLRPAG, BD6_VLRGLO, BD6_BLOCPA, BD7_PERCEN, BD5_LOTMOF, BD5_DTANAL, BA0_SUSEP, BD5_TIPFAT, "
		//--< DADOS DA REDE DE ATENDIMENTO >--- "
		cSql += " BD6_CODRDA, BD5_TIPPRE, BD5_CODLOC, BD5_LOCAL, BD5_CODESP, BD7_CODESP, BAU_MUN, BAU_OBRPTO, BAU_CODIGO, BAU_TIPPRE, BAU_CNES, "
		//--< DADOS DO BENEFICIARIO >--- "
		cSql += " BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO, "
		//--< DADOS DO PROCEDIMENTO >--- "
		cSql += " BD6_CODPRO, BD6_QTDPRO, BD6_DATPRO, BR8_TPPROC, BD7_VLRAPR, BD5_DATPRO, BD6_DENREG, BD6_FADENT, BD6_CODPAD, BD6_CODTAB, "
		cSql += " BR8_CODPSA, BR8_CODPAD, BD7_DATPRO, " + Iif(lOdonto,"B04_TIPO,","") +  " BR8_ODONTO, "
		//--< VALORES DE COPARTICIPACAO >--- "
		cSql += " BD6_VLRPF, BD6_VLRTPF, BD7_VLRTPF, "
		//--< VALORES DE PAGAMENTO >--- "
		cSql += " BD7_VLRPAG, BD7_CODRDA, BD6_NFE, BD7_LIBERA, BD7_FASE, BD7_SITUAC, BD7_BLOPAG,BD7_RECSIP, "
		//--< VALORES DE GLOSA >--- "
		cSql += " BD7_VLRGLO, BD5_DTDIGI, " + Iif(lDTHRLB,"BCI_DTHRLB, ","")
		//--< VARIAVEIS AUXILIARES >---
		cSql += " BD7_OPELOT, BD7_NUMLOT, BD7_CODRDA, BD5_GUIINT, BD5_GUIPRI, BD7_CODUNM "
	EndIf
	
	cSql += " FROM " + RetSqlName("BA0") + " BA0 "
	
	//TIPOS DE GUIA "
	cSql += " INNER JOIN " + RetSqlName("BCL") + " BCL "
	cSql += " ON BCL_FILIAL = '" + xFilial("BCL") + "' "
	cSql += " AND BCL_CODOPE = BA0_CODIDE || BA0_CODINT "
	cSql += " AND BCL.D_E_L_E_T_ = ' '  "
	
	//LOCAIS DE ATENDIMENTO "
	cSql += " INNER JOIN " + RetSqlName("BCG") + " BCG "
	cSql += " ON BCG_FILIAL = '" + xFilial("BCG") + "' "
	cSql += " AND BCG_CODOPE = BCL_CODOPE "
	cSql += " AND BCG.D_E_L_E_T_ = ' '  "
	
	//RDAs DA OPERADORA "
	cSql += " INNER JOIN " + RetSqlName("BAW") + " BAW "
	cSql += " ON BAW_FILIAL = '" + xFilial("BAW") + "' "
	cSql += " AND BAW_CODINT = BCL_CODOPE "
	cSql += " AND BAW.D_E_L_E_T_ = ' '  "
	
	//RDA "
	cSql += " INNER JOIN " + RetSqlName("BAU") + " BAU "
	cSql += " ON BAU_FILIAL = '" + xFilial("BAU") + "' "
	cSql += " AND BAU_CODIGO BETWEEN '" + __aRet[ 4 ] + "' AND '" + __aRet[ 5 ] + "'" //RDA de ? RDA ate ? "
	cSql += " AND BAU_CODIGO = BAW_CODIGO "
	cSql += " AND BAU.D_E_L_E_T_ = ' '  "
	
	//PROTOCOLOS (indice F - BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODRDA+BCI_TIPGUI+DTOS(BCI_DTDIGI) ) "
	cSql += " INNER JOIN " + RetSqlName("BCI") + " BCI "
	cSql += " ON BCI_FILIAL = '" + xFilial("BCI") + "' "
	If lPeg
		cSql += " AND BCI_CODPEG BETWEEN '" + __aRet[ 7 ] + "' AND '" + __aRet[ 8 ] + "' " //Protocolo de ? Protocolo ate ?
	Else
		cSql += " AND BCI_CODPEG = '" + cPeg + "' " 
	EndIf
	cSql += " AND BCI_CODOPE = BCL_CODOPE "
	cSql += " AND BCI_CODLDP  IN " + __aRet[ 6 ] //Local de Digitação de ? Local de Digitação ate ? "
	cSql += " AND BCI_CODRDA = BAU_CODIGO "
	cSql += " AND BCI_TIPGUI = BCL_TIPGUI "
	cSql += " AND BCI_CODLDP = BCG_CODLDP "
	If lDTHRLB
		cSql += " AND SUBSTRING(BCI_DTHRLB,1,8) BETWEEN '" + __aRet[ 2 ] + __aRet[ 3 ] + "01' AND '" + __aRet[ 2 ] + __aRet[ 3 ] + "31' "
	Else	
		cSql += " AND BCI_DTDIGI BETWEEN '" + __aRet[ 2 ] + __aRet[ 3 ] + "01' AND '" + __aRet[ 2 ] + __aRet[ 3 ] + "31' "
	EndIf
	cSql += " AND BCI.D_E_L_E_T_ = ' '  "
	
	cSql += " INNER JOIN " + RetSqlName("BD5") + " BD5 "
	cSql += " ON BD5_FILIAL = '" + xFilial("BD5") + "' "
	cSql += " AND BD5_CODOPE = BCI_CODOPE "
	cSql += " AND BD5_CODLDP = BCI_CODLDP "
	cSql += " AND BD5_CODPEG = BCI_CODPEG "
	cSql += " AND BD5_CODRDA = BCI_CODRDA "
	If cSituac == "1"
		cSql += " AND BD5_SITUAC <> '2' "//1=Ativa;2=Cancelada;3=Bloqueada "
	Else
		cSql += " AND BD5_SITUAC = '1' "//1=Ativa;2=Cancelada;3=Bloqueada "
	EndIf
	If lDTHRLB
		cSql += " AND BD5_FASE = '4' "
	Else	
		cSql += " AND BD5_FASE IN ('3','4') "
	EndIf
	cSql += " AND (BD5_LOTMOP <> ' ' OR BD5_LOTMOF <> ' ') "
	cSql += " AND BD5_TIPGUI <> '10' "// Recurso de Glosa "
	cSql += " AND BD5.D_E_L_E_T_ = ' '  "
	
	cSql += " INNER JOIN " + RetSqlName("BD6") + " BD6 "
	cSql += " ON BD6_FILIAL = '" + xFilial("BD6") + "' "
	cSql += " AND BD6_CODOPE = BD5_CODOPE "
	cSql += " AND BD6_CODLDP = BD5_CODLDP "
	cSql += " AND BD6_CODPEG = BD5_CODPEG "
	If !Empty(cNumAte)
		cSql += " AND BD6_NUMERO = BD5_NUMERO "
		cSql += " AND BD6_NUMERO >= '" + cNumDe + "' AND BD6_NUMERO < '" + cNumAte + "' "
	Else	
		cSql += " AND BD6_NUMERO = BD5_NUMERO "
	EndIf		
	cSql += " AND BD6_ORIMOV = BD5_ORIMOV "
	cSql += " AND BD6.D_E_L_E_T_ = ' '  "
	
	cSql += " INNER JOIN " + RetSqlName("BD7") + " BD7 "
	cSql += " ON BD7_FILIAL = '" + xFilial("BD7") + "' "
	cSql += " AND BD7_CODOPE = BD6_CODOPE "
	cSql += " AND BD7_CODLDP = BD6_CODLDP "
	cSql += " AND BD7_CODPEG = BD6_CODPEG "
	cSql += " AND BD7_NUMERO = BD6_NUMERO "
	cSql += " AND BD7_ORIMOV = BD6_ORIMOV "
	cSql += " AND BD7_SEQUEN = BD6_SEQUEN "
	cSql += " AND BD7_BLOPAG <> '1' "
	cSql += " AND BD7_VLRPAG > 0 "
	cSql += " AND BD7.D_E_L_E_T_ = ' '  "
	
	cSql += " INNER JOIN " + RetSqlName("BR8") + " BR8 "
	cSql += " ON BR8.BR8_FILIAL = '" + xFilial("BR8") + "' "
	cSql += " AND BR8.BR8_CODPAD = BD6.BD6_CODPAD "
	cSql += " AND BR8.BR8_CODPSA = BD6.BD6_CODPRO "
	cSql += " AND BR8.D_E_L_E_T_ = ' '  "
	
	cSql += " INNER JOIN " + RetSqlName("B4M") + " B4M "
	cSql += " ON B4M_FILIAL  = '" + xFilial("B4M") + "' "
	cSql += " AND B4M_SUSEP  = '" + cSusep + "' "
	cSql += " AND ((B4M.B4M_CMPLOT = SUBSTRING(BD5.BD5_LOTMOP,01,6) "
	cSql += " AND B4M_NUMLOT = SUBSTRING(BD5.BD5_LOTMOP,07,12) ) "
	cSql += " OR (B4M.B4M_CMPLOT = SUBSTRING(BD5.BD5_LOTMOF,01,6) "
	cSql += " AND B4M_NUMLOT = SUBSTRING(BD5.BD5_LOTMOF,07,12) )) "
	cSql += " AND B4M.B4M_DTPREN < BD5.BD5_DTANAL "
	cSql += " AND B4M.D_E_L_E_T_ = ' '  "
	
	If lOdonto
		cSql += " LEFT OUTER JOIN " + RetSqlName("B04") + " B04 "
		cSql += " ON B04.B04_FILIAL  = '" + xFilial("B04") + "' "
		cSql += " AND B04.B04_CODIGO = BD6.BD6_DENREG "
		cSql += " AND B04.D_E_L_E_T_ = ' '  "
	EndIf
	
	cSql += " WHERE BA0_FILIAL = '" + xFilial("BA0") + "' "
	cSql += " AND BA0_CODIDE || BA0_CODINT  = '" + __aRet[ 1 ] + "' "
	cSql += " AND BA0.D_E_L_E_T_ = ' '  "
	
	If lPeg
		cSql += " GROUP BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_TIPGUI "
	Else
		cSql += " ORDER BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO "
	EndIf
	
Case nOpcao == 6	// Guias de Alteração BE4 
	
	If lPeg
		cSql += " SELECT BD6_CODOPE, BD6_CODLDP, BD6_CODPEG,BD6_TIPGUI, COUNT(1) QTDE "	
	Else
		cSql += " SELECT "
		//--< DADOS DO PROTOCOLO >--- "
		cSql += " BCI_DATREC, "
		//--< DADOS DA GUIA >--- "
		cSql += " BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_TIPGUI, BE4A.BE4_TIPADM, BE4A.BE4_TIPPRE, BE4A.BE4_NUMIMP, BD6_SEQIMP, BD6_TPGRV, BE4A.BE4_DTFIMF, BE4A.BE4_DIASIN, BE4A.BE4_DIASPR, "
		cSql += " BD6_VLRAPR, BD7_VLRMAN, BE4A.BE4_DTDIGI, BE4A.BE4_DTPAGT, BE4A.BE4_DTALTA, BE4A.BE4_CODOPE, BE4A.BE4_ANOINT, BE4A.BE4_MESINT, BE4A.BE4_NUMINT, BE4A.BE4_GRPINT, BE4A.BE4_REGINT, BE4A.BE4_CIDREA, "
		cSql += " BE4A.BE4_CID, BE4A.BE4_TIPALT, BE4A.BE4_ATERNA, BE4A.BE4_NRDCNV, BE4A.BE4_NRDCOB, BE4A.BE4_TIPFAT, BE4A.BE4_INDACI, BE4A.BE4_PRVINT, BD7_MOTBLO, BE4A.BE4_CODPEG, BE4A.BE4_CODLDP, "
		cSql += " BE4A.BE4_NUMERO, BE4A.BE4_GUIINT, BE4A.BE4_GUESTO, BE4A.BE4_ESTORI, BE4A.BE4_LOTMOE, BE4A.BE4_LOTMOP, BE4A.BE4_LOTMOF, BE4A.R_E_C_N_O_ REG, BD6_OPEORI, BD6_VLRPAG, BD6_VLRGLO, BD6_BLOCPA, "
		//--< DADOS DA SOLICITACAO >--- "
		cSql += " BE4B.BE4_DTDIGI DTSOLINT, "
		//--< DADOS DA REDE DE ATENDIMENTO >--- "
		cSql += " BD6_CODRDA, BE4A.BE4_CODLOC, BE4A.BE4_LOCAL, BE4A.BE4_CODESP, BD7_CODESP, BAU_MUN, BAU_OBRPTO, BAU_CODIGO, BAU_TIPPRE, BAU_CNES, "
		//--< DADOS DO BENEFICIARIO >--- "
		cSql += " BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO, "
		//--< DADOS DO PROCEDIMENTO >--- "
		cSql += " BD6_CODPRO, BD6_QTDPRO, BD6_DATPRO, BR8_TPPROC, BD7_VLRAPR, BD6_DENREG, BD6_FADENT, BD6_CODPAD, BD6_CODTAB, BE4A.BE4_DTINIF, "
		cSql += " BE4A.BE4_DATPRO, BD6_SEQUEN, BR8_TIPDIA, BR8_CODPSA, BR8_CODPAD, BD7_DATPRO, " + Iif(lOdonto,"B04_TIPO,","") +  " BR8_ODONTO, "
		//--< VALORES DE COPARTICIPACAO >--- "
		cSql += " BD6_VLRPF, BD6_VLRTPF, BD7_VLRTPF, "
		//--< VALORES DE PAGAMENTO >--- "
		cSql += " BD7_VLRPAG, BD7_CODRDA, BD6_NFE, BD7_LIBERA, BD7_FASE, BD7_SITUAC, BD7_BLOPAG, BD7_PERCEN, "
		//--< VALORES DE GLOSA >--- "
		cSql += " BD7_VLRGLO, " + Iif(lDTHRLB,"BCI_DTHRLB, ","")
		//--< VARIAVEIS AUXILIARES >---
		cSql += " BD7_OPELOT, BD7_NUMLOT, BD7_CODRDA, BD7_CODUNM "
	EndIf
	
	cSql += " FROM " + RetSqlName("BA0") + " BA0 "
	
	//TIPOS DE GUIA "
	cSql += " INNER JOIN " + RetSqlName("BCL") + " BCL "
	cSql += " ON BCL_FILIAL = '" + xFilial("BCL") + "' "
	cSql += " AND BCL_CODOPE = BA0_CODIDE || BA0_CODINT "
	cSql += " AND BCL.D_E_L_E_T_ = ' '  "
	
	//LOCAIS DE ATENDIMENTO "
	cSql += " INNER JOIN " + RetSqlName("BCG") + " BCG "
	cSql += " ON BCG_FILIAL = '" + xFilial("BCG") + "' "
	cSql += " AND BCG_CODOPE = BCL_CODOPE "
	cSql += " AND BCG.D_E_L_E_T_ = ' '  "
	
	//RDAs DA OPERADORA "
	cSql += " INNER JOIN " + RetSqlName("BAW") + " BAW "
	cSql += " ON BAW_FILIAL = '" + xFilial("BAW") + "' "
	cSql += " AND BAW_CODINT = BCL_CODOPE "
	cSql += " AND BAW.D_E_L_E_T_ = ' '  "
	
	//RDA "
	cSql += " INNER JOIN " + RetSqlName("BAU") + " BAU "
	cSql += " ON BAU_FILIAL = '" + xFilial("BAU") + "' "
	cSql += " AND BAU_CODIGO BETWEEN '" + __aRet[ 4 ] + "' AND '" + __aRet[ 5 ] + "'" //RDA de ? RDA ate ? "
	cSql += " AND BAU_CODIGO = BAW_CODIGO "
	cSql += " AND BAU.D_E_L_E_T_ = ' '  "
	
	//PROTOCOLOS (indice F - BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODRDA+BCI_TIPGUI+DTOS(BCI_DTDIGI) ) "
	cSql += " INNER JOIN " + RetSqlName("BCI") + " BCI "
	cSql += " ON BCI_FILIAL = '" + xFilial("BCI") + "' "
	If lPeg
		cSql += "AND BCI_CODPEG BETWEEN '" + __aRet[ 7 ] + "' AND '" + __aRet[ 8 ] + "' " //Protocolo de ? Protocolo ate ?
	Else
		cSql += "AND BCI_CODPEG = '" + cPeg + "' " 
	EndIf
	cSql += " AND BCI_CODOPE = BCL_CODOPE "
	cSql += " AND BCI_CODLDP  IN " + __aRet[ 6 ] //Local de Digitação de ? Local de Digitação ate ? "
	cSql += " AND BCI_CODRDA = BAU_CODIGO "
	cSql += " AND BCI_TIPGUI = BCL_TIPGUI "
	cSql += " AND BCI_CODLDP = BCG_CODLDP "
	If lDTHRLB
		cSql += " AND SUBSTRING(BCI_DTHRLB,1,8) BETWEEN '" + __aRet[ 2 ] + __aRet[ 3 ] + "01' AND '" + __aRet[ 2 ] + __aRet[ 3 ] + "31' "
	Else	
		cSql += " AND BCI_DTDIGI BETWEEN '" + __aRet[ 2 ] + __aRet[ 3 ] + "01' AND '" + __aRet[ 2 ] + __aRet[ 3 ] + "31' "
	EndIf
	cSql += " AND BCI.D_E_L_E_T_ = ' '  "
	
	//Resumo, Honoario e SADT "
	cSql += " INNER JOIN " + RetSqlName("BE4") + " BE4A "
	cSql += " ON BE4A.BE4_FILIAL = '" + xFilial("BE4") + "' "
	cSql += " AND BE4A.BE4_CODOPE = BCI_CODOPE "
	cSql += " AND BE4A.BE4_CODLDP = BCI_CODLDP "
	cSql += " AND BE4A.BE4_CODPEG = BCI_CODPEG "
	cSql += " AND BE4A.BE4_CODRDA = BCI_CODRDA "
	If cSituac == "1"
		cSql += " AND BE4A.BE4_SITUAC <> '2' "//1=Ativa;2=Cancelada;3=Bloqueada "
	Else
		cSql += " AND BE4A.BE4_SITUAC = '1' "//1=Ativa;2=Cancelada;3=Bloqueada "
	EndIf
	If lDTHRLB
		cSql += " AND BE4A.BE4_FASE = '4' "
	Else	
		cSql += " AND BE4A.BE4_FASE IN ('3','4') "
	EndIf
	cSql += " AND (BE4A.BE4_LOTMOP <> ' ' OR BE4A.BE4_LOTMOF <> ' ') "
	cSql += " AND BE4A.BE4_TIPGUI <> '03' "
	cSql += " AND BE4A.D_E_L_E_T_ = ' '  "
	
	//Solicitacao de internacao "
	cSql += " LEFT JOIN " + RetSqlName("BE4") + " BE4B "
	cSql += " ON BE4B.BE4_FILIAL = BE4A.BE4_FILIAL "
	cSql += " AND BE4B.BE4_CODOPE = SUBSTRING(BE4A.BE4_GUIINT,01,4) "
	cSql += " AND BE4B.BE4_CODLDP = SUBSTRING(BE4A.BE4_GUIINT,05,4) "
	cSql += " AND BE4B.BE4_CODPEG = SUBSTRING(BE4A.BE4_GUIINT,09,8) "
	cSql += " AND BE4B.BE4_NUMERO = SUBSTRING(BE4A.BE4_GUIINT,17,8) "
	cSql += " AND BE4B.BE4_TIPGUI = '03' "
	cSql += " AND BE4B.D_E_L_E_T_ = ' '  "
	
	cSql += " INNER JOIN " + RetSqlName("BD6") + " BD6 "
	cSql += " ON BD6_FILIAL = '" + xFilial("BD6") + "' "
	cSql += " AND BD6_CODOPE = BE4A.BE4_CODOPE "
	cSql += " AND BD6_CODLDP = BE4A.BE4_CODLDP "
	cSql += " AND BD6_CODPEG = BE4A.BE4_CODPEG "
	If !Empty(cNumAte)
		cSql += " AND BD6_NUMERO = BD5_NUMERO "
		cSql += " AND BD6_NUMERO >= '" + cNumDe + "' AND BD6_NUMERO < '" + cNumAte + "' "
	Else	
		cSql += " AND BD6_NUMERO = BE4A.BE4_NUMERO "
	EndIf	
	
	cSql += " AND BD6_ORIMOV = BE4A.BE4_ORIMOV "
	cSql += " AND BD6.D_E_L_E_T_ = ' '  "
	
	cSql += " INNER JOIN " + RetSqlName("BD7") + " BD7 "
	cSql += " ON BD7_FILIAL = '" + xFilial("BD7") + "' "
	cSql += " AND BD7_CODOPE = BD6_CODOPE "
	cSql += " AND BD7_CODLDP = BD6_CODLDP "
	cSql += " AND BD7_CODPEG = BD6_CODPEG "
	cSql += " AND BD7_NUMERO = BD6_NUMERO "
	cSql += " AND BD7_ORIMOV = BD6_ORIMOV "
	cSql += " AND BD7_SEQUEN = BD6_SEQUEN "
	cSql += " AND BD7_BLOPAG <> '1' "
	cSql += " AND BD7_VLRPAG > 0 "
	cSql += " AND BD7.D_E_L_E_T_ = ' '  "
	
	cSql += " INNER JOIN " + RetSqlName("BR8") + " BR8 "
	cSql += " ON BR8.BR8_FILIAL = '" + xFilial("BR8") + "' "
	cSql += " AND BR8.BR8_CODPAD = BD6.BD6_CODPAD "
	cSql += " AND BR8.BR8_CODPSA = BD6.BD6_CODPRO "
	cSql += " AND BR8.D_E_L_E_T_ = ' '  "
	
	cSql += " INNER JOIN " + RetSqlName("B4M") + " B4M "
	cSql += " ON B4M_FILIAL  = '" + xFilial("B4M") + "' "
	cSql += " AND B4M_SUSEP  = '" + cSusep + "' "
	cSql += " AND ((B4M.B4M_CMPLOT = SUBSTRING(BE4A.BE4_LOTMOP,01,6) "
	cSql += " AND B4M_NUMLOT = SUBSTRING(BE4A.BE4_LOTMOP,07,12) ) "
	cSql += " OR (B4M.B4M_CMPLOT = SUBSTRING(BE4A.BE4_LOTMOF,01,6) "
	cSql += " AND B4M_NUMLOT = SUBSTRING(BE4A.BE4_LOTMOF,07,12) )) "
	cSql += " AND B4M.B4M_DTPREN < BE4A.BE4_DTANAL "
	cSql += " AND B4M.D_E_L_E_T_ = ' '  "
	
	If lOdonto
		cSql += " LEFT OUTER JOIN " + RetSqlName("B04") + " B04 "
		cSql += " ON B04.B04_FILIAL  = '" + xFilial("B04") + "' "
		cSql += " AND B04.B04_CODIGO = BD6.BD6_DENREG "
		cSql += " AND B04.D_E_L_E_T_ = ' '  "
	EndIf
	
	cSql += " WHERE BA0_FILIAL = '" + xFilial("BA0") + "' "
	cSql += " AND BA0_CODIDE || BA0_CODINT  = '" + __aRet[ 1 ] + "' "
	cSql += " AND BA0.D_E_L_E_T_ = ' '  "
	
	If lPeg
		cSql += " GROUP BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_TIPGUI "
	Else
		cSql += " ORDER BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO "
	EndIf
	
EndCase

cSql := ChangeQuery(cSql)

If GetNewPar("MV_PMONLOG",.F.)
	PlsPtuLog("-----------------------------------------------", "Monit.log")
	PlsPtuLog("PL270QUERY - lPeg ->  " + cValToChar(lPeg) + "  nOpcao ->  " + cValToChar(nOpcao), "Monit.log")    
	PlsPtuLog(cSql, "Monit.log")
	PlsPtuLog("-----------------------------------------------", "Monit.log")
EndIf

If Select("TrbPeg") > 0
	TrbPeg->(dbCloseArea())
EndIf

dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TrbPeg",.F.,.T.)

Return "TrbPeg"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} processaDados
Processa os dados da query.

@author    Jonatas Almeida
@version   1.xx
@since     18/08/2016
/*/
//------------------------------------------------------------------------------------------
Static Function processaDados( cAlias,lEnd,nOpcao,aLote,lEmpty,nQtdGui,nTpProcess,aLotesOri,cLotGrv,lReenvio,cKeyGuiCri)
	Local nTotReg	:= 0	
	Local cAliasGui :=  PlRetAlias( ( cAlias )->( BD6_CODOPE ),( cAlias )->( BD6_TIPGUI ) )
	Local aUsuario	:= { .F.,{ },"" }
	Local aRDA		:= { .F.,{ } }
	Local lAtuProc := .F.
	Local lRet		:= .F.
	Local lRetGui	:= .F.
	Local lContinua	:= .T.
	Local cStatus	:= ""
	Local cSequen	:= ""
	Local cGuia		:= ""
	Local nQtdReg	:= 0
	Local lProcLote := .T.
	Local lPLSTMON1 := existBlock( "PLSTMON1" )
	Local cGuiaProc := ""
	Local cDtProGui := ""
	Local nQtdMaxGui:= GetNewPar("MV_PLQTMON",10000)
	Local aCampos   := {}
	Local nX        := 0
	Local nRecAux   := 0
	Local lDTHRLB	:= IIf( (BCI->(FieldPos("BCI_DTHRLB")) > 0 .And. GetNewPar("MV_STATISS",.F.)) , .T., .F.)
	Local aDTPRGU	:= {{"",STOD("  /  /   ")}}
	Local cAux		:= ""
	Local nAux		:= 0
	Local nTpDtProc := 1
	Local nTipoEnvio := 1
	Local cMV_PLIDCPR := GetNewPar("MV_PLIDCPR","")
	Local dDTPRGU	:= SToD("  /  /    ")
	Local dDtEmRmb	:= SToD("  /  /    ")

	DEFAULT cAlias 	:= ""
	DEFAULT lEnd	:= .F.
	DEFAULT nTpProcess := 1
	DEFAULT aLotesOri  := {} 
	DEFAULT cLotGrv    := ""
	DEFAULT lReenvio		:= .F.
	DEFAULT cKeyGuiCri := ""
	
	If Len(__aRet) >= 13
		nTpDtProc := Iif(ValType(__aRet[13])=="N",__aRet[13],Val(__aRet[13]))
		nTipoEnvio := Iif(ValType(__aRet[14])=="N",__aRet[14],Val(__aRet[14]))
	EndIf
	
	while( ( cAlias )->( !eof() ) )	
                                  
		if( lEnd )
			alert( 'Execução cancelada pelo usuário.' )
			exit
		endIf
		
		//Se for valor preestabelecido e o local nao estiver na lista de locais do parametro
		If nTipoEnvio == 2 .And. !( (cAlias)->BD6_CODLDP $ cMV_PLIDCPR)
			( cAlias )->( dbSkip() )
			Loop
		EndIf
		
		// Caso não considere guias estornadas
		If !lReenvio .And. SubStr(cValToChar(__aRet[9]),1,1) == '2' .And. !Empty(( cAlias )->( &(cAliasGui+ "_GUESTO") )) .And. ( cAlias )->( &(cAliasGui+ "_ESTORI") ) == "1"
			( cAlias )->( dbSkip() )
			If GetNewPar("MV_PMONLOG",.F.)     
	  			PlsPtuLog("Skip -> Guias estornadas - Guia: " + ( cAlias )->(BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO) , "Monit.log")
	  		EndIf
			Loop
		EndIf
		
		//Obrigatorio protocolo - regra do plsmpag
		If !lReenvio .And. PLSOBRPRDA((cAlias)->BAU_CODIGO) .And. (cAlias)->BD6_CODLDP == PLSRETLDP(9)
			( cAlias )->( dbSkip() )
			If GetNewPar("MV_PMONLOG",.F.) 
	  			PlsPtuLog("Skip -> Obrigatorio protocolo - Regra do PLSMPAG - Guia:" + ( cAlias )->(BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO) , "Monit.log")
	  		EndIf
			Loop
		EndIf
		
		//--< DADOS DO BENEFICIARIO >---
		if ( !aUsuario[ 1 ] .or. ( cAlias )->( BD6_OPEUSR ) + ( cAlias )->( BD6_CODEMP ) + ( cAlias )->( BD6_MATRIC ) + ( cAlias )->( BD6_TIPREG ) + ( cAlias )->( BD6_DIGITO ) <> aUsuario[ 2 ][ 1 ] + aUsuario[ 2 ][ 2 ] + aUsuario[ 2 ][ 3 ] + aUsuario[ 2 ][ 4 ] + aUsuario[ 2 ][ 5 ] )
			aUsuario := getUsuario( ( cAlias )->( BD6_OPEUSR ), ( cAlias )->( BD6_CODEMP ), ( cAlias )->( BD6_MATRIC ), ( cAlias )->( BD6_TIPREG ), ( cAlias )->( BD6_DIGITO ), STOD(( cAlias )->( BD6_DATPRO )) )
			lRet	:= aUsuario[1]
		endIf
		
		//--< DADOS DA REDE DE ATENDIMENTO >---
		if lRet .And. (!aRDA[ 1 ] .or. ( cAlias )->( BD7_CODRDA ) <> aRDA[ 2 ][ 1 ] )
			aRDA 	:= getRDA( ( cAlias )->( BD7_CODRDA ) )
			lRet	:= aRDA[ 1 ]
		endIf		
		
		If !lReenvio .And. ( (nOpcao == 5 .Or. nOpcao == 6) .And. nTpProcess == 1 )
			If !PL270ALT(cAlias, aLote, aUsuario, aRDA)
				( cAlias )->(dbSkip())
				If !lEmpty // Inicio como .T. na opção 5, validação para caso estiver como .F. não voltar para .T.
					lEmpty := .T.
				EndIF
				If GetNewPar("MV_PMONLOG",.F.)       
		  			PlsPtuLog("Skip -> PL270ALT - Guia: " + ( cAlias )->(BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO), "Monit.log")
		  		EndIf
				Loop
			Else
				cLotGrv += "[" + aLote[2] + "] " + aLote[1] + CRLF
				lEmpty := .F.
			EndIf
		EndIf
	
		If !lReenvio .And. (nOpcao == 1 .Or. nOpcao == 3) .And. nTpProcess == 1 .And. nTpDtProc == 1						
			If !lDTHRLB .And. ( cAlias )->( BD6_TIPGUI ) <> '04'
				If ( (cAlias)->(BD7_FASE) == "3" .And. SubStr((cAlias)->(BD5_DTDIGI),1,6) <> aLote[2] ) .Or. ( (cAlias)->(BD7_FASE) == "4" .And. SubStr((cAlias)->(BD5_DTPAGT),1,6) <> aLote[2] )  
					If !((cAlias)->(BD7_FASE) == "4" .And. SubStr((cAlias)->(BD5_DTDIGI),1,6) == aLote[2] .And. SubStr((cAlias)->(BD5_DTPAGT),1,6) >= aLote[2])
						( cAlias )->( dbSkip() )
						If GetNewPar("MV_PMONLOG",.F.)
							PlsPtuLog("Skip -> Data de Digitação com fase 3 ou Data de Pagamento com fase 4 diferente da competencia - Guia: " + ( cAlias )->(BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO), "Monit.log")
						EndIf
						loop
					EndIf
				EndIf
			EndIf
		EndIf		
		
		If !lReenvio .And. ( (nOpcao == 2 .Or. nOpcao == 4) .And. nTpProcess == 1 )
			
			If !lDTHRLB
				
				cDtDigi := SubStr((cAlias)->(BE4_DTDIGI),1,6)
				cDtPaga := SubStr((cAlias)->(BE4_DTPAGT),1,6)
				
				If ( (cAlias)->(BD7_FASE) == "3" .And. cDtDigi <> aLote[2] .And. Val(__aRet[12]) <= 0) .Or.;
					( (cAlias)->(BD7_FASE) == "4" .And. cDtPaga <> aLote[2] .And. Val(__aRet[12]) <= 0) .Or.;
					( (cAlias)->(BD7_FASE) >= "3" .And. Val(__aRet[12]) > 0 .And. !(cDtDigi == aLote[2] .Or. cDtPaga == aLote[2]) )  
					( cAlias )->( dbSkip() )
					If GetNewPar("MV_PMONLOG",.F.)       
			  			PlsPtuLog("Skip -> Data de Digitação com fase 3 ou Data de Pagamento com fase 4 diferente da competencia - Guia: " + ( cAlias )->(BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO), "Monit.log")
			  		EndIf
					loop
				EndIf
			EndIf
		EndIf
		
		// Ponto Entrada para validar se processa guia.
		If lPLSTMON1 
			lContinua:= execBlock( "PLSTMON1",.F.,.F.,{ cAlias,( cAlias )->( REG ),nOpcao } )
			if( !lContinua )  
				( cAlias )->( dbSkip() )
				If GetNewPar("MV_PMONLOG",.F.)       
		  			PlsPtuLog("Skip -> Ponto de Entrada  - Guia: " + ( cAlias )->(BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO), "Monit.log")
		  		EndIf
				loop
			endif
		EndIf
		
		If cGuia <> (cAlias)->(BD6_CODLDP+BD6_CODPEG+BD6_NUMERO ) .Or. cSequen <> ( cAlias )->( BD6_SEQUEN )	
			cSequen := ( cAlias )->( BD6_SEQUEN )
			cGuia := (cAlias)->(BD6_CODLDP+BD6_CODPEG+BD6_NUMERO )
			lAtuProc := .T.
		Else
			lAtuProc := .F.
		EndIf
		
		//--< DADOS DA TABELA DE GUIAS DO MONITORAMENTO >---
		If lContinua .And. lRet .And. ( cAlias )->( BD6_TIPGUI ) <> '03' 
			
			If (cAlias)->(BD6_CODLDP+BD6_CODPEG+BD6_NUMERO ) <> cGuiaProc  
				nQtdGui ++
			EndIf
			cAux := (cAlias)->BD7_OPELOT+(cAlias)->BD7_NUMLOT+(cAlias)->BD7_CODRDA			
			nAux := aScan(aDTPRGU,{|x| x[1] == cAux})
			
			If (( cAlias )->( BD6_TIPGUI ) == '04' .And. lDTHRLB)
				If nAux == 0
					nTpDtProc := 2 		
					aRetRbm := PegaDataReemb(nTpDtProc,cAlias)
					dDtEmRmb:= aRetRbm[1]
					dDTPRGU := aRetRbm[2]
					aAdd(aDTPRGU,{cAux,dDTPRGU})
					nAux := aScan(aDTPRGU,{|x| x[1] == cAux})
					
					// Verifica pagamento Reembolso
					If (AllTrim(Substr(dtos(dDtEmRmb),1,6)) <> AllTrim(aLote[ 2 ])) .Or. nOpcao = 3 
						If Empty(dDTPRGU)
						
							aDel(aDTPRGU,aScan(aDTPRGU,{|x| x[1] == cAux}))
							aSize(aDTPRGU, (Len(aDTPRGU)-1))
					
							( cAlias )->( dbSkip() )
							loop
						ElseIf AllTrim(Substr(dtos(dDtPrGu),1,6)) <> AllTrim(aLote[ 2 ])  
						
							aDel(aDTPRGU,aScan(aDTPRGU,{|x| x[1] == cAux}))
							aSize(aDTPRGU, (Len(aDTPRGU)-1))
					  
							( cAlias )->( dbSkip() )
							loop
						Endif
					Endif
					 
				EndIf
				
			Else			
				
				If (( cAlias )->( BD6_TIPGUI ) == '04')			
					aRetRbm := PegaDataReemb(nTpDtProc,cAlias)
					dDtEmRmb:= aRetRbm[1]
					dDTPRGU := aRetRbm[2]
					
					If Empty(dDtEmRmb)
						( cAlias )->( dbSkip() )
						loop
					EndIf
					If !Empty(dDTPRGU) .And. SubStr(dToS(dDTPRGU),1,6) <> AllTrim(aLote[ 2 ])
						( cAlias )->( dbSkip() )
						loop
					EndIf
					aAdd(aDTPRGU,{cAux,dDTPRGU})
					nAux := aScan(aDTPRGU,{|x| x[1] == cAux})

				ElseIf nAux == 0 		
					dDTPRGU := PegaDataProc(nTpDtProc,(cAlias)->BD6_TIPGUI,(cAlias)->REG,(cAlias)->BD7_OPELOT,(cAlias)->BD7_NUMLOT,(cAlias)->BD7_CODRDA,lDTHRLB)
					aAdd(aDTPRGU,{cAux,dDTPRGU})
					nAux := aScan(aDTPRGU,{|x| x[1] == cAux})					
				EndIf

				If lDTHRLB
					If (SubStr((cAlias)->(BCI_DTHRLB),1,6) <> aLote[2]) .Or. (nOpcao = 3 .Or. nOpcao = 4 )
						If Empty(dDTPRGU)
							( cAlias )->( dbSkip() )
							loop
						ElseIf AllTrim(Substr(dtos(dDtPrGu),1,6)) <> AllTrim(aLote[ 2 ])  
							( cAlias )->( dbSkip() )
							loop
						Endif
					EndIf
				ElseIf nTpDtProc == 2 .And. (nOpcao == 3 .Or. nOpcao == 4) .And. Substr(dtos(dDtPrGu),1,6) <> AllTrim(aLote[ 2 ])  
					( cAlias )->( dbSkip() )
					loop				
				Endif				
			
			EndIf
			
			If ( nTpDtProc == 2 .Or. ( (!Empty(aDTPRGU[nAux,2]) .Or. nTpDtProc == 1) .Or. lDTHRLB) ) .And. PL270B4N( cAlias,aRDA,aUsuario,aLote,lAtuProc,aDTPRGU[nAux,2],nOpcao,dDtEmRmb )
				lRetGui := .T.            
				cGuiaProc := (cAlias)->(BD6_CODLDP+BD6_CODPEG+BD6_NUMERO ) 
				
				If nTpProcess == 2
					nRecAux := B4N->(Recno())
					B4N->(DbSetOrder(2))//B4N_FILIAL+B4N_CMPLOT+B4N_NUMLOT+B4N_NMGOPE+B4N_NMGPRE
					If B4N->(MsSeek(xFilial("B4N") + cKeyGuiCri + cGuiaProc))   	
						aCampos := { }
						aAdd( aCampos,{ "B4N_LOTREP",Iif(len(aLote)>0,__aRet[ 2 ]+__aRet[ 3 ]+aLote[1],"") } )
		   				gravaMonit( 4,aCampos,'MODEL_B4N','PLSM270B4N' )  
		   				delClassInf()
		   				
		   				//Adiciona lotes origem alterados 
		   				If AScan(aLotesOri,aLote[3]+Iif(nOpcao == 1,Iif(!Empty((cAlias)->BD5_LOTMOF),(cAlias)->BD5_LOTMOF,(cAlias)->BD5_LOTMOP), ;
		   																Iif(!Empty((cAlias)->BE4_LOTMOF),(cAlias)->BE4_LOTMOF,(cAlias)->BE4_LOTMOP)) ) == 0 
		   					Aadd(aLotesOri,aLote[3]+Iif(nOpcao == 1,Iif(!Empty((cAlias)->BD5_LOTMOF),(cAlias)->BD5_LOTMOF,(cAlias)->BD5_LOTMOP), ;
		   																Iif(!Empty((cAlias)->BE4_LOTMOF),(cAlias)->BE4_LOTMOF,(cAlias)->BE4_LOTMOP)) )
		   				EndIf	
					EndIf 
					B4N->(DbGoTo(nRecAux))
				EndIf
			Else 
				nQtdGui := nQtdGui - 1
			EndIf	    

		EndIf			
		
		( cAlias )->( dbSkip() )
		
		If cGuiaProc <> (cAlias)->(BD6_CODLDP+BD6_CODPEG+BD6_NUMERO ) .Or. (cAlias)->(Eof())
			TotalizaGuia(aLote,cGuiaProc)
		EndIf

	endDo
	
	if lEmpty .And. (( nOpcao == 6 .And. nTpProcess == 1 ) .Or. ( nTpProcess == 2) .Or. !lProcLote )
		//--< Caso nao exista Guias, exclui monitoramento >---
		B4N->( dbSetOrder( 1 ) ) //B4N_FILIAL + B4N_SUSEP + B4N_CMPLOT + B4N_NUMLOT + B4N_NMGOPE + B4N_CODRDA
		if( ! B4N->( dbSeek( xFilial( "B4N" ) + B4M->B4M_SUSEP + B4M->B4M_CMPLOT + B4M->B4M_NUMLOT ) ) )
			aCampos := { }
			aadd( aCampos,{ "B4M_FILIAL"	,xFilial( "B4M" ) } )	// filial
			aadd( aCampos,{ "B4M_SUSEP"		,B4M->B4M_SUSEP } )		// operadora
			aadd( aCampos,{ "B4M_CMPLOT"	,B4M->B4M_CMPLOT } )	// competencia lote
			aadd( aCampos,{ "B4M_NUMLOT"	,B4M->B4M_NUMLOT } )	// numero de lote
			
			if( gravaMonit( 5,aCampos,'MODEL_B4M','PLSM270' ) )
				If Empty(cLotGrv)
					msgAlert( "Nenhuma Guia encontrada ao processar o envio de dados!" )
					lRetGui := .F.
				EndIf
			endIf
		elseIf nTpProcess <> 2
			//--< ATUALIZA STATUS B4M - Arquivo de envio processado (com criticas) >---
			B4P->( dbSetOrder( 1 ) ) // B4P_FILIAL + B4P_SUSEP + B4P_CMPLOT + B4P_NUMLOT + B4P_NMGOPE + B4P_CODPAD + B4P_CODPRO + B4P_CDCMER
			if( B4P->( dbSeek( xFilial( "B4P" ) + B4M->B4M_SUSEP + B4M->B4M_CMPLOT + B4M->B4M_NUMLOT ) ) )
				cStatus := "2" // Processado (criticado)
			else
				cStatus := "1" // Processado (sem Criticas)
			endIf

			aCampos := { }
			aadd( aCampos,{ "B4M_FILIAL"	,xFilial( "B4M" ) } )	// filial
			aadd( aCampos,{ "B4M_SUSEP"		,B4M->B4M_SUSEP } )		// operadora
			aadd( aCampos,{ "B4M_CMPLOT"	,B4M->B4M_CMPLOT } )	// competencia lote
			aadd( aCampos,{ "B4M_NUMLOT"	,B4M->B4M_NUMLOT } )	// numero de lote
			aadd( aCampos,{ "B4M_STATUS"	,cStatus } )			// status
			gravaMonit( 4,aCampos,'MODEL_B4M','PLSM270' )
			delClassInf()
		endIf
	endIf
	
	//Se o lote ja foi gravado e existe alguma critica de guia
	If Len(aLote) >= 3 .And. ExistCrit(aLote)

		B4P->( dbSetOrder( 1 ) ) // B4P_FILIAL + B4P_SUSEP + B4P_CMPLOT + B4P_NUMLOT + B4P_NMGOPE + B4P_CODPAD + B4P_CODPRO + B4P_CDCMER
		if( B4P->( dbSeek( xFilial( "B4P" ) + B4M->B4M_SUSEP + B4M->B4M_CMPLOT + B4M->B4M_NUMLOT ) ) )

			aCampos := { }
			aadd( aCampos,{ "B4M_FILIAL"	,xFilial( "B4M" ) } )	// filial
			aadd( aCampos,{ "B4M_SUSEP"		,B4M->B4M_SUSEP } )		// operadora
			aadd( aCampos,{ "B4M_CMPLOT"	,B4M->B4M_CMPLOT } )	// competencia lote
			aadd( aCampos,{ "B4M_NUMLOT"	,B4M->B4M_NUMLOT } )	// numero de lote
			aadd( aCampos,{ "B4M_STATUS"	,'2' } )			// status
			gravaMonit( 4,aCampos,'MODEL_B4M','PLSM270' )
			delClassInf()

		EndIf

	EndIf
	
	//Atualiza lote original com status de reprocessado
	If nTpProcess == 2 .And. len(aLotesOri) > 0
		nRecAux := B4M->(Recno())
		B4M->(DbSetOrder(1))//B4M_FILIAL+B4M_SUSEP+B4M_CMPLOT+B4M_NUMLOT+B4M_NMAREN
		For nX := 1 to len(aLotesOri)
			If B4M->(MsSeek(xFilial("B4M")+aLotesOri[nX]))    
				aCampos := { }
				aadd( aCampos,{ "B4M_STATUS", "9" } )			// status    
				gravaMonit( 4,aCampos,'MODEL_B4M','PLSM270' )   
				delClassInf()
			EndIf
		Next
	EndIf	
		
return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} getRDA
Obtem os dados da Rede de Atendimento

@author    Jonatas Almeida
@version   1.xx
@since     18/08/2016
/*/
//------------------------------------------------------------------------------------------
static function getRDA( cCodRDA )
	local aReturn	:= {}
	local cAlias	:= getNextAlias()
	local nTotReg	:= 0
	
	BeginSql Alias cAlias
		SELECT BAU_CODIGO, BAU_TISVER, BAU_MUN, BAU_TIPPE, BAU_CPFCGC
		FROM %table:BAU% BAU
		WHERE
		BAU.BAU_FILIAL = %xfilial:BAU% AND
		BAU.BAU_CODIGO = %exp:cCodRDA% AND
		BAU.%notDel%
	EndSql
	
	count to nTotReg
	( cAlias )->( dbGoTop() )
	
	if( nTotReg > 0 )
		aadd( aReturn,.T. )
		aadd( aReturn,{ ( cAlias )->( BAU_CODIGO ), ( cAlias )->( BAU_TISVER ), ( cAlias )->( BAU_MUN ),;
			 			( cAlias )->( BAU_TIPPE ), ( cAlias )->( BAU_CPFCGC ) } )
	else
		aadd( aReturn,.F. )
		aadd( aReturn,{ } )		
	endIf
	
	( cAlias )->( dbCloseArea() )
return aReturn

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} gravaMonit
Grava os dados do Monitoramento TISS - Tabela B4M

@author    Jonatas Almeida
@version   1.xx
@since     16/08/2016
/*/
//------------------------------------------------------------------------------------------
Function gravaMonit( nOpc,aCampos,cModel,cLoadModel )
	local oAux
	local oStruct
	local oModel
	local aAux
	local aErro
	
	local nI
	local nPos
	
	local lRet := .T.
	local lAux
	
	oModel := FWLoadModel( cLoadModel )
	oModel:setOperation( nOpc )
	oModel:activate()
	
	oAux	:= oModel:getModel( cModel )
	oStruct	:= oAux:getStruct()
	aAux	:= oStruct:getFields()
	
	if( nOpc <> MODEL_OPERATION_DELETE )
		begin Transaction
			for nI := 1 to len( aCampos )
				if( nPos := aScan( aAux,{| x | allTrim( x[ 3 ] ) == allTrim( aCampos[ nI,1 ] ) } ) ) > 0
					if !( lRet := oModel:setValue( cModel,aCampos[ nI,1 ],aCampos[ nI,2 ] ) )
						aErro := oModel:getErrorMessage()
						
						If THREADSLOCK == 1
							autoGrLog( "Id do formulário de origem:" 	+ ' [' + AllToChar( aErro[ 1 ] ) + ']' )
							autoGrLog( "Id do campo de origem: " 		+ ' [' + AllToChar( aErro[ 2 ] ) + ']' )
							autoGrLog( "Id do formulário de erro: " 	+ ' [' + AllToChar( aErro[ 3 ] ) + ']' )
							autoGrLog( "Id do campo de erro: " 			+ ' [' + AllToChar( aErro[ 4 ] ) + ']' )
							autoGrLog( "Id do erro: " 					+ ' [' + AllToChar( aErro[ 5 ] ) + ']' )
							autoGrLog( "Mensagem do erro: " 			+ ' [' + AllToChar( aErro[ 6 ] ) + ']' )
						
							mostraErro()
						Else
							PlsPtuLog("------------------------------------------------------------------", "Monit.log")
							PlsPtuLog("Id do campo de origem: " 	+ ' [' + AllToChar( aErro[ 2 ] ) + ']', "Monit.log")
							PlsPtuLog("Mensagem do erro: " 			+ ' [' + AllToChar( aErro[ 6 ] ) + ']', "Monit.log")
							PlsPtuLog("Conteudo do erro: " 			+ ' [' + AllToChar( aErro[ 9 ] ) + ']', "Monit.log")							
							PlsPtuLog("------------------------------------------------------------------", "Monit.log")
						EndIf
						disarmTransaction()
						exit
					endif
				endIf
			next nI
		end Transaction
	endIf		
	
	if( lRet := oModel:vldData() )
		oModel:commitData()
	else
		aErro := oModel:getErrorMessage()						
		If THREADSLOCK == 1
			autoGrLog( "Id do formulário de origem:" 	+ ' [' + AllToChar( aErro[ 1 ] ) + ']' )
			autoGrLog( "Id do campo de origem: " 		+ ' [' + AllToChar( aErro[ 2 ] ) + ']' )
			autoGrLog( "Id do formulário de erro: " 	+ ' [' + AllToChar( aErro[ 3 ] ) + ']' )
			autoGrLog( "Id do campo de erro: " 			+ ' [' + AllToChar( aErro[ 4 ] ) + ']' )
			autoGrLog( "Id do erro: " 					+ ' [' + AllToChar( aErro[ 5 ] ) + ']' )
			autoGrLog( "Mensagem do erro: " 			+ ' [' + AllToChar( aErro[ 6 ] ) + ']' )
		
			mostraErro()
		Else
			PlsPtuLog("------------------------------------------------------------------", "Monit.log")
			PlsPtuLog("Id do campo de origem: " 	+ ' [' + AllToChar( aErro[ 2 ] ) + ']', "Monit.log")
			PlsPtuLog("Mensagem do erro: " 			+ ' [' + AllToChar( aErro[ 6 ] ) + ']', "Monit.log")						
			PlsPtuLog("------------------------------------------------------------------", "Monit.log")
		EndIf		
		
		disarmTransaction()
	endif
	
	oModel:deActivate()
	oModel:destroy()
	freeObj( oModel )
	oModel := nil
	delClassInf()
return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} getCompLote
Obtem o numero do lote e competencia

@author    Jonatas Almeida
@version   1.xx
@since     16/08/2016
/*/
//------------------------------------------------------------------------------------------
static function getCompLote(cSusep, cCompet)
	local cAlias	:= getNextAlias()
	local cNumLote	:= 0
	Default cSusep	:= ""
	Default cCompet	:= allTrim( __aRet[ 2 ] + __aRet[ 3 ] )
	
	BeginSQL Alias cAlias
		SELECT MAX( B4M_NUMLOT ) NUMLOT
		FROM %table:B4M% B4M
		WHERE
		B4M_FILIAL = %xFilial:B4M% AND
		B4M_SUSEP  = %exp:cSusep% AND
		B4M_CMPLOT = %exp:cCompet% AND
		B4M.%notDel%
	EndSQL
	
	( cAlias )->( dbGoTop() )
	cNumLote :=  strZero( iif( !empty( ( cAlias )->( NUMLOT ) ),val( ( cAlias )->( NUMLOT ) ), 0 ) + 1, 12 )
	
	( cAlias )->( dbCloseArea() )
return { cNumLote,cCompet,cSusep }

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} procLote
Preenchimento e gravacao dos dados do Monitoramento TISS (tabela B4M)

@author    Jonatas Almeida
@version   1.xx
@since     16/08/2016
/*/
//------------------------------------------------------------------------------------------
static function procLote( aLote,nTpProcess, cCompet, nTipoEnvio )
	local aCampos	:= {}	
	local lRet		:= .F.
	local cModel	:= "MODEL_B4M"
	local cSusep	:= ""	
	default nTpProcess := 1
	default nTipoEnvio	:= 1
	
	BA0->( dbSetOrder( 1 ) )	// BA0_FILIAL, BA0_CODIDE, BA0_CODINT
	BA0->( dbSeek( xFilial( "BA0" ) + allTrim( __aRet[ 1 ] ) ) )
	cSusep := BA0->BA0_SUSEP	
	
	aadd( aCampos,{ "B4M_FILIAL"	,xFilial( "B4M" ) } )		// filial
	aadd( aCampos,{ "B4M_SUSEP"		,cSusep } )					// operadora
	aadd( aCampos,{ "B4M_STATUS"	,'1' } )					// Processamento
	aadd( aCampos,{ "B4M_CODUSR"	,retCodUsr() } )			// codigo usuario corrente
	aadd( aCampos,{ "B4M_TISVER"	,posicione( "BA0",1,xFilial( "BA0" ) + allTrim( __aRet[ 1 ] ),"BA0_TISVER" ) } ) // versao TISS
	aadd( aCampos,{ "B4M_PRORET"	,'N' } )					//	processado retorno	?
	aLote := getCompLote(cSusep,cCompet)
	aadd( aCampos,{ "B4M_NUMLOT"	,aLote[ 1 ] } )				// numero de lote
	aadd( aCampos,{ "B4M_CMPLOT"	,aLote[ 2 ] } )				// competencia lote
	If nTpProcess == 2
	 	aadd( aCampos,{ "B4M_REENVI"	,"1" } )				// lote de reenvio
	EndIf
	If B4M->(FieldPos("B4M_TIPENV")) > 0
		aadd( aCampos,{ "B4M_TIPENV"	,AllTrim(Str(nTipoEnvio)) } )
	EndIf
	BA0->( dbCloseArea() )
	
	
	lRet := gravaMonit( 3,aCampos,cModel,'PLSM270' )
	delClassInf()
	
return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} getUsuario
Retorna os dados do usuario caso ele tenha que ser enviado no monitoramento

@author    Jonatas Almeida
@version   1.xx
@since     16/08/2016
/*/
//------------------------------------------------------------------------------------------
static function getUsuario( cCodInt,cCodEmp,cMatric,cTipReg,cDigito,dDatRef )

local cAliasBA1 := GetNextAlias()
local cAliasBI3 := GetNextAlias()
local cExpCod	:= ""
local cExpVer	:= ""
local cRegProd	:= ""
local cInfANS	:= ""
local lRet		:= .F.
local lPacInt	:= .F.
local aReturn	:= {}
local xPacInt	:= {}
Default dDatRef	:= dDataBase
	
if( allTrim( __aRet[ 11 ] ) == '2' )
	cInfANS := "%( '0','1' )%"
else
	cInfANS := "%( '1' )%"
endIf
	
BeginSql Alias cAliasBA1
	SELECT
	BA1_CODINT, BA1_CODEMP, BA1_MATRIC, BA1_TIPREG, BA1_DIGITO, BA1_CODPLA, BA1_VERSAO,
	BA3_CODPLA, BA3_VERSAO,
	BTS_NRCRNA, BTS_SEXO, BTS_DATNAS, BTS_CODMUN, BTS_DENAVI
		
	FROM
		//--< DADOS DO BENEFICIARIO >---
	%table:BA1% BA1 INNER JOIN
		
		//--< DADOS DA FAMILIA >---
	%table:BA3% BA3 ON
	BA3.BA3_FILIAL = BA1.BA1_FILIAL AND
	BA3.BA3_CODINT = BA1.BA1_CODINT AND
	BA3.BA3_CODEMP = BA1.BA1_CODEMP AND
	BA3.BA3_MATRIC = BA1.BA1_MATRIC AND
	BA3.%notDel% INNER JOIN
		
		//--< DADOS DA VIDA >---
	%table:BTS% BTS ON
	BTS.BTS_FILIAL = BA1.BA1_FILIAL AND
	BTS.BTS_MATVID = BA1_MATVID AND
	BTS.%notDel%
		
	WHERE
	BA1.BA1_FILIAL = %xfilial:BA1% AND
	BA1.BA1_CODINT = %exp:cCodInt% AND
	BA1.BA1_CODEMP = %exp:cCodEmp% AND
	BA1.BA1_MATRIC = %exp:cMatric% AND
	BA1.BA1_TIPREG = %exp:cTipReg% AND
	BA1.BA1_DIGITO = %exp:cDigito% AND
		
		//--< CRITERIOS DE EXCLUSAO PARA ENVIO DO MONITORAMENTO >---
	BA1.BA1_OPEDES = BA1_OPEORI AND
	BA1.BA1_INFANS in %exp:cInfANS% AND // 0-nao | 1-sim
	BA1.%notDel%
EndSql
( cAliasBA1 )->( dbGoTop() )

	//--< BI3_CODIGO e BI3_VERSAO vem de BA1_CODPLA, BA1_VERSAO ou BA3_CODPLA, BA3_VERSAO >---
if    !empty((cAliasBA1)->BA1_CODPLA)
	cExpCod := (cAliasBA1)->BA1_CODPLA
	cExpVer := (cAliasBA1)->BA1_VERSAO
else
	cExpCod := (cAliasBA1)->BA3_CODPLA
	cExpVer := (cAliasBA1)->BA3_VERSAO
endIf
	
BeginSql Alias cAliasBI3
	SELECT BI3_SUSEP, BI3_SCPA, BI3_APOSRG
	FROM %table:BI3% BI3
	WHERE
	BI3.BI3_FILIAL = %xfilial:BI3% AND
	BI3.BI3_CODINT = %exp:(cAliasBA1)->BA1_CODINT% AND
	BI3.BI3_CODIGO = %exp:cExpCod% AND
	BI3.BI3_VERSAO = %exp:cExpVer% AND
	BI3.%notDel%
EndSql
( cAliasBI3 )->( dbGoTop() )

	//--< MONTAGEM DA MATRIZ PARA RETORNO DA FUNCAO >---
if( ( cAliasBA1 )->( !eof() ) .and. !empty( ( cAliasBA1 )->( BA1_CODINT ) ) )
	lRet := .T.
		
	if !Empty((cAliasBI3)->BI3_SUSEP)  .And. (cAliasBI3)->BI3_APOSRG <> "0" 
		cRegProd := (cAliasBI3)->BI3_SUSEP
	elseIf !empty((cAliasBI3)->BI3_SCPA)
		cRegProd := (cAliasBI3)->BI3_SCPA
	else
		cRegProd := "999999"
	endIf
		
	lPacInt := PLSUSRINTE( ( cAliasBA1 )->( BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG ), dDatRef)[1]
		
	aadd( aReturn, lRet )								//[ 1 ]    - .T. Envia Beneficiario / .F. Nao envia
	aadd( aReturn, { ;
		( cAliasBA1 )->( BA1_CODINT ),;					//[ 2,01 ] - Operadora
		( cAliasBA1 )->( BA1_CODEMP ),;					//[ 2,02 ] - Codigo empresa
		( cAliasBA1 )->( BA1_MATRIC ),;					//[ 2,03 ] - Matricula
		( cAliasBA1 )->( BA1_TIPREG ),;					//[ 2,04 ] - Tipo registro
		( cAliasBA1 )->( BA1_DIGITO ),;					//[ 2,05 ] - Digito
		( cAliasBA1 )->( BA1_CODPLA ),;					//[ 2,06 ] - Codigo do plano (BA1)
		( cAliasBA1 )->( BA1_VERSAO ),;					//[ 2,07 ] - Versao do plano (BA1)
		( cAliasBA1 )->( BA3_CODPLA ),;					//[ 2,08 ] - Codigo do plano (BA3)
		( cAliasBA1 )->( BA3_VERSAO ),;					//[ 2,09 ] - Versao do plano (BA3)
		( cAliasBA1 )->( BTS_NRCRNA ),;					//[ 2,10 ] - Numero Cartao Nacional Saude
		iif( allTrim( ( cAliasBA1 )->( BTS_SEXO ) ) == "2","3","1" ),;	//[ 2,11 ] - Sexo ( 1=Masculino; 2=Feminino; )
		( cAliasBA1 )->( BTS_DATNAS ),;					//[ 2,12 ] - Data de nascimento ou fundacao
		( cAliasBA1 )->( BTS_CODMUN ),;					//[ 2,13 ] - Codigo Municipio
		( cAliasBA1 )->( BTS_DENAVI ),; 					//[ 2,14 ] - Dcl. nascido vivo
		lPacInt } )												//[ 2,15 ] - Paciente Internaco .T./.F.
	aadd( aReturn, cRegProd )									//[ 3 ]    - BI3_SUSEP ou BI3_SCPA ou 999999 - numero de registro do produto
else
	lRet := .F.
	cRegProd := ""
	aadd( aReturn,lRet )
	aadd( aReturn,{} )
	aadd( aReturn,cRegProd )
endIf

( cAliasBI3 )->( dbCloseArea() )
( cAliasBA1 )->( dbCloseArea() )

return aReturn

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} getCPOs
Obtem os campos do dicionario para montar o grid de Qualidade

@author    Jonatas Almeida
@version   1.xx
@since     30/09/2016
/*/
//------------------------------------------------------------------------------------------
static function getCPOs( aCampos,cAlias )	
	Local nI 		:= 1
	Local nJ 		:= 1
	Local aArea		:= getArea()
	Local aAreaSX3	:= SX3->( getArea() )
	Local aColumns	:= { }	
	Local aOptions	:= { }
	Local aCombo	:= { }
	Local cCombo	:= ""
	Local cCampos := ""
	
	/*	Uso do SX3 necessário pois na tela de detalhamento criamos duas abas com o mesmo Alias mudando apenas o filtro,
		sem criar o alias temporario os registros não ficam filtrados.
	*/ 
	dbSelectArea( 'SX3' )
	SX3->( dbSetOrder( 1 ) ) //X3_ARQUIVO
	
	if( SX3->( msSeek( cAlias ) ) )
		while( SX3->X3_ARQUIVO == cAlias )
		 	if( X3USO( SX3->X3_USADO ) .AND. cNivel >= SX3->X3_NIVEL .and. SX3->X3_BROWSE == "S" )
		 		aadd( aCampos,SX3->X3_CAMPO)
		 	endIf
			SX3->( dbSkip() )
		endDo

		SX3->( DbSetOrder( 2 ) ) // X3_CAMPO
		For	nI:=1 To Len( aCampos )
			If ( SX3->( msSeek( aCampos[nI] ) ) )
			
				aadd( aColumns, FWBrwColumn():New() )
				
				aColumns[ nJ ]:setTitle( X3Titulo() )
				aColumns[ nJ ]:setSize( SX3->X3_TAMANHO )
				aColumns[ nJ ]:setDecimal( SX3->X3_DECIMAL )
				aColumns[ nJ ]:setPicture( SX3->X3_PICTURE )
				aColumns[ nJ ]:setData( &( "{||" + aCampos[ nI ] + "}" ) )
				
				cCombo := X3CBox()
				if( ! empty( cCombo ) )
					aCombo := strToKarr( cCombo,";" )
					aColumns[ nJ ]:setOptions( aCombo )
				endIf
						
				nJ++
			endIf
		next nI
	endIf

	restArea( aAreaSX3 )
	restArea( aArea )
return aColumns

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ExistCrit
Verifica se existe alguma critica de guia na B4P para o lote
@author    timoteo.bega
@since     10/01/2017
/*/
//------------------------------------------------------------------------------------------
Static Function ExistCrit(aLote)
Local cAliasC	:= GetNextAlias()
Local lRet		:= .F.
Default aLote	:= {"","",""}

BeginSql Alias cAliasC
		
	SELECT B4P_CDCMGU, B4P_DESERR, B4P_NMGOPE
  	FROM %table:B4P% B4P WHERE
	B4P_FILIAL = %xfilial:B4P% 	AND
	B4P_SUSEP = %exp:aLote[3]% AND
	B4P_CMPLOT = %exp:aLote[2]% AND
	B4P_NUMLOT = %exp:aLote[1]% AND
	B4P_NIVERR = %exp:'G'% AND
	B4P.%notDel%							
		
EndSql

If (( cAliasC )->( !eof() ) )
	lRet := .T.
EndIf

( cAliasC )->( dbCloseArea() )

Return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSM270EXC
Chama a funcao de exclusao atraves do processa

@author    timoteo.bega
@since     22/02/2017
/*/
//------------------------------------------------------------------------------------------
Static Function PLSM270EXC()

Processa({||PLSM270DEL()},"Monitoramento TISS - Exclusao","Processando...",.T.)

Return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSM270DEL
Excluisao do monitoramento

@author    Jonatas Almeida
@version   1.xx
@since     17/01/2016
/*/
//------------------------------------------------------------------------------------------
static function PLSM270DEL(aAlias,cChaveOri,lReproc,cNumGui)
	local aCampos	:= { }
	
	local lRet		:= .F.
	local lProc		:= .T.
	local cAlias	:= ""	
	local cMsg		:= ""
	Local cSql      := ""
	local nx		:= 0
	
	local cSusep	:= B4M->B4M_SUSEP
	local cCmpLote	:= B4M->B4M_CMPLOT
	local cNumLote	:= B4M->B4M_NUMLOT
	local cReenvio  := B4M->B4M_REENVI  
	
	DEFAULT aAlias	:= { "B4U","B4P","B4O","B4N","B4M" }
	DEFAULT cChaveOri := ""
	DEFAULT lReproc := .F.
	DEFAULT cNumGui := ""
	
	//--< NAO PERMITE EXCLUSAO PARA ARQUIVOS ENVIADOS >-----------
	if( ! empty( B4M->B4M_NMAREN ) )
		msgAlert( "O arquivo não pode ser excluído!" )
		lProc := .F.
	endIf
	
	If B4M->(FieldPos("B4M_TIPENV")) > 0 .And. B4M->B4M_TIPENV == "4"
		aAlias := {"B8R","B8Q","B4M" }
	EndIf
	
	//--< CONFIRMA A EXCLUSAO COM O USUARIO >-----------
	If !lReproc
		if( lProc )
			cMsg := "Deseja excluir o registro de monitoramento?" + CRLF + CRLF
			cMsg += "SUSEP: " + cSusep + CRLF
			cMsg += "Comp. Lote: " + cCmpLote + CRLF
			cMsg += "Num. Lote: " + cNumLote + CRLF
			
			if(! msgYesNo( cMsg ) )
				lProc := .F.
			endIf
		endIf
	EndIf
	
	if( lProc )
	
		If Empty(cChaveOri)
			cChaveOri := cSusep + cCmpLote + cNumLote
			ProcRegua(-1)
		EndIf		
		
		for nx := 1 to len( aAlias )
			cAlias := aAlias[ nx ]
			
			//B4M_FILIAL + B4M_SUSEP + B4M_CMPLOT + B4M_NUMLOT + B4M_NMAREN
			//B4N_FILIAL + B4N_SUSEP + B4N_CMPLOT + B4N_NUMLOT + B4N_NMGOPE + B4N_CODRDA
			//B4O_FILIAL + B4O_SUSEP + B4O_CMPLOT + B4O_NUMLOT + B4O_NMGOPE + B4O_CODGRU + B4O_CODTAB + B4O_CODPRO + B4O_CODRDA
			//B4P_FILIAL + B4P_SUSEP + B4P_CMPLOT + B4P_NUMLOT + B4P_NMGOPE + B4P_CODGRU + B4P_CODPAD + B4P_CODPRO + B4P_CDCMER
			//B4U_FILIAL + B4U_SUSEP + B4U_CMPLOT + B4U_NUMLOT + B4U_NMGOPE + B4U_CDTBPC + B4U_CDPRPC + B4U_CDTBIT + B4U_CDPRIT
			( cAlias )->( dbSetOrder( 1 ) )
			
			if( ( cAlias )->( dbSeek( xFilial( cAlias ) + cChaveOri ) ) )
				while( ! ( cAlias )->( eof() ) .and. xFilial( cAlias ) + cChaveOri == xFilial( cAlias ) + ( cAlias )->&( cAlias + "_SUSEP" ) + ( cAlias )->&( cAlias + "_CMPLOT" ) + ( cAlias )->&( cAlias + "_NUMLOT" ) + Iif(lReproc, ( cAlias )->&( cAlias + "_NMGOPE" ), "" ))
					
					cRec := AllTrim(Str((cAlias)->(Recno())))					
					IncProc("Excluindo registros " + AllTrim(aAlias[nx]) + " - " + cRec )
					aCampos := { }
			
					aadd( aCampos,{ ( cAlias ) + "_FILIAL"	,xFilial( cAlias )	} )	// filial
					aadd( aCampos,{ ( cAlias ) + "_SUSEP"	,cSusep 			} ) // operadora
					aadd( aCampos,{ ( cAlias ) + "_CMPLOT"	,cCmpLote 			} )	// competencia lote
					aadd( aCampos,{ ( cAlias ) + "_NUMLOT"	,cNumLote 			} )	// numero de lote
					If lReproc .And. !Empty(cNumGui)
						aadd( aCampos,{ ( cAlias ) + "_NMGOPE"	,cNumGui 		} )	// numero de lote
					EndIf		
					lRet := gravaMonit( 5,aCampos,'MODEL_' + ( cAlias ),iif( ( cAlias ) == "B4M",'PLSM270','PLSM270' + ( cAlias ) ) )
					delClassInf()
					
					( cAlias )->( dbSkip() )
				endDo
			endIf
		next nx
	endIf
	
	//Ajusto lote original quando for excluido um lote de reenvio
	If lRet .And. cReenvio == "1"

		IncProc("Excluindo registros de reenvio")		
		//Ajusta o lote
		cSql := " SELECT B4N_CMPLOT, B4N_NUMLOT FROM " + RetSQLName("B4N")
		cSql += " WHERE B4N_FILIAL = '"+xFilial("B4N")+"' "
		cSql += " AND B4N_LOTREP = '"+ cCmpLote+cNumLote +"' "
		cSql += " AND D_E_L_E_T_ = '  ' " 
		cSql += " GROUP BY B4N_CMPLOT, B4N_NUMLOT "
		
   		cSql := ChangeQuery(cSql)
	    dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"PLSGUIAS",.F.,.T.)

	    DbSelectArea("PLSGUIAS")   
	    
		Do While !PLSGUIAS->(Eof())  
		
			If B4M->(MsSeek(xFilial("B4M")+cSusep+PLSGUIAS->B4N_CMPLOT + PLSGUIAS->B4N_NUMLOT))    
				aCampos := { }
				aadd( aCampos,{ "B4M_STATUS", "6" } )
				gravaMonit( 4,aCampos,'MODEL_B4M','PLSM270' )   
				delClassInf()
            EndIf
			
			PLSGUIAS->(DbSkip())		
		EndDo

		PLSGUIAS->(DbCloseArea())

		//Ajusta guias na B4N
 		cSql := " UPDATE " + RetSqlName('B4N') + " SET B4N_LOTREP = ' ' " 
		cSql += " WHERE B4N_FILIAL = '" + xFilial('B4N') + "' " 
		cSql += " AND B4N_LOTREP = '" + cCmpLote+cNumLote + "' " 
		cSql += " AND D_E_L_E_T_ = ' ' "  
		
		nRet := TCSQLEXEC(cSql) 
		If nRet >= 0 .AND. SubStr(Alltrim(Upper(TCGetDb())),1,6) == "ORACLE" 
	    	nRet := TCSQLEXEC("COMMIT") 
		Endif
	
	EndIf
	
	If !lReproc
		if( lRet )
			cMsg := "Exclusão efetuada com sucesso!" + CRLF + CRLF
			cMsg += "SUSEP: " + cSusep + CRLF
			cMsg += "Comp. Lote: " + cCmpLote + CRLF
			cMsg += "Num. Lote: " + cNumLote + CRLF
			
			msgInfo( cMsg )
		endIf
	EndIf
return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} PL270StBox
Retorna itens do campo B4M_STATUS

@author  PLS TEAM
@version P11
@since   08/02/17
/*/
//-------------------------------------------------------------------
Function PL270StBox()
	
Return("1-Processado (sem críticas);2-Processado (criticado);3-Arq. envio (sem críticas);4-Arq. envio (criticado);5-Arq. retorno (sem críticas);6-Arq. retorno (criticado);7-Arq. qualidade (criticado);8-Encerrado;9-Encerrado (reprocessado)")

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} envCritANS
Faz reenvio de guias criticadas pelo arquivo de retorno da ANS

@author    Renan Sakai
@version   1.xx
@since     13/02/2017
/*/
//------------------------------------------------------------------------------------------
static function envCritANS()

local cTitulo	:= "Processa Reenvio Guias Criticadas pela ANS - TISS"
local cTexto	:= CRLF + CRLF +;
	"Esta é a opção que irá efetuar a leitura das tabelas do Monitoramento," + CRLF +;
	" e reprocessar as informações encontradas de guias que foram criticadas" + CRLF +;
	" pelo arquivo de Retorno da ANS." + CRLF + CRLF +;
	" Guias com Critica 1308 - Guia já apresentada não entrarão no novo lote. "
local aOpcoes	:= { "Processar","Cancelar" }
local nTaman	:= 3
local nOpc		:= aviso( cTitulo,cTexto,aOpcoes,nTaman )
local nOpcao	:= 1
local lRet		:= .T.
local nI

Private oProcess

__nTotalGuiasLote	:= 0

If B4N->(FieldPos("B4N_DIAUTI")) <= 0	
	Aviso( "Atenção","Para a execução da rotina, é necessária a criação do(s) campo(s): B4N_DIAUTI",{ "Ok" }, 2 )
	Return	
EndIf

if nOpc == 1
	if pergCriANS()
			//--< Cria registro no Monitoramento TISS - B4M >---
			oProcess := msNewProcess():New( { | lEnd | procReenv( @lEnd ) } , "Processando" , "Aguarde..." , .F. )
			oProcess:Activate()
	endIf
endIf

return            

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} pergCriANS
Perguntas para composicao do arquivo de envio

@author    Renan Sakai
@version   1.xx
@since     15/08/2016
/*/
//------------------------------------------------------------------------------------------
static function pergCriANS()
	local lRet			:= .F.
	local aPergs		:= {}
	local cOperadora	:= space( 04 )
	local cAno			:= space( 04 )
	local cMes			:= space( 02 )
	local cLoteDe		:= space( 12 )
	local cLoteAte		:= space( 12 )
	
	aadd(/*01*/ aPergs,{ 1,"Operadora",cOperadora,"@!",'.T.','B39PLS',/*'.T.'*/,40,.T. } )
	aadd(/*02*/ aPergs,{ 1,"Ano Competência",cAno,"@R 9999",'.T.',,/*'.T.'*/,40,.T. } )
	aadd(/*03*/ aPergs,{ 1,"Mês Competência",cMes,"@R 99",'.T.',,/*'.T.'*/,40,.T. } )
	aadd(/*04*/ aPergs,{ 1,"Lote De" ,cLoteDe ,"@!",'.T.','',/*'.T.'*/,60,.F. } )
	aadd(/*05*/ aPergs,{ 1,"Lote Ate",cLoteAte,"@!",'.T.','',/*'.T.'*/,60,.T. } )
	
	if( paramBox( aPergs,"Parâmetros - Processa arquivo de envio ANS",__aRet,/*bOK*/,/*aButtons*/,/*lCentered*/,/*nPosX*/,/*nPosy*/,/*oDlgWizard*/,/*cLoad*/'PLSM270REP',/*lCanSave*/.T.,/*lUserSave*/.T. ) )
		//Vou ajustar o array de perguntas para o padrao da rotina
		Aadd(/*06*/__aRet,"")//Local de Digitação
		Aadd(/*07*/__aRet,"")//Protocolo De
		Aadd(/*08*/__aRet,"")//Protocolo Ate
		Aadd(/*09*/__aRet,"2")//Considera Guias Estornadas -> 2-Nao
		Aadd(/*10*/__aRet,"2")//Gerar como exclusao -> 2-Nao
		Aadd(/*11*/__aRet,"2")//Somente Us.Inf.ANS -> 2-Nao
		Aadd(/*12*/__aRet,"0")//Qtd. Dias Retroativo
		Aadd(/*13*/__aRet,"1")//Cons Data de Process
		Aadd(/*14*/__aRet,"1")//Tipo de envio
		Aadd(/*15*/__aRet,"1")//Situacao da guia
		  
		if( validPergEnvio( __aRet ) )
			lRet := .T.
		else
			lRet := pergEnvio()
		endIf
	endIf    
	
return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} PL270ALT
Verifica as alterações comparando Data de Mudança de Fase com Data de envio do Monitoramento.

@author  Lucas Nonato
@version P11
@since   15/02/17
/*/
//-------------------------------------------------------------------
Static Function PL270ALT(cAlias, aLote, aUsuario, aRda)
	Local lRet 		:= .F.
	Local cChave	:= Iif(Empty((cAlias)->BD5_LOTMOF),(cAlias)->BD5_LOTMOP,(cAlias)->BD5_LOTMOF)
	Local cAlter	:= ""
	Local cAliasGui := PlRetAlias( ( cAlias )->( BD6_CODOPE ),( cAlias )->( BD6_TIPGUI ) )
	Local cCodCID	:= ""
	Local cCodMunEx	:= ""
	Local cCNES		:= ""
	Local cTpEvt	:= ""
	Local dDtPrGu	:= dDataBase
	Local dDtEmRmb	:= SToD("  /  /    ")
	Local lDTHRLB	:= IIf( (BCI->(FieldPos("BCI_DTHRLB")) > 0 .And. GetNewPar("MV_STATISS",.F.)) , .T., .F.)
	
	B4N->(dbSetOrder(1)) // B4N_FILIAL, B4N_SUSEP, B4N_CMPLOT, B4N_NUMLOT, B4N_NMGOPE, B4N_CODRDA
	
	// Verifica se a guia já não foi enviada no lote.
	If !B4N->(MsSeek(xFilial("B4N") + aLote[3] + aLote[2] + aLote[1] + (cAlias)->(BD6_CODLDP+BD6_CODPEG+BD6_NUMERO) ))
		
		// Verifica se encontrou o lote que esta gravado no BD5/BE4
		If B4N->(MsSeek(xFilial("B4N") + (cAlias)->(BA0_SUSEP) + cChave +  (cAlias)->(BD6_CODLDP+BD6_CODPEG+BD6_NUMERO) ))
			
			If cAliasGui == 'BD5'
				If lDTHRLB
					If (cAlias)->BD7_FASE == "4" .And. Empty((cAlias)->BD5_DTPAGT)
						dDtPrGu := STOD((cAlias)->(BD5_DTHRLB))
					Else// Guia Paga
						dDtPrGu := STOD((cAlias)->BD5_DTPAGT)
					EndIf
				Else
					If (cAlias)->BD7_FASE == "4"
						dDtPrGu := STOD((cAlias)->(BD5_DTPAGT))
					Else//Fase 3
						dDtPrGu := STOD((cAlias)->(BD5_DTDIGI))
					EndIf
				EndIf
			EndIf
			
			// 	Código Nacional de Estabelecimento de Saúde
			If BB8->( dbSeek( xFilial("BB8")+(cAlias)->(BD7_CODRDA+BD6_CODOPE+ &(cAliasGui + "_CODLOC") ) ))
				If !Empty(BB8->BB8_CNES)
					cCNES		:= BB8->BB8_CNES
				EndIf
				cCodMunEx	:= Iif( !Empty( BB8->BB8_CODMUN ),BB8->BB8_CODMUN,(cAlias)->(BAU_MUN) )
			EndIf
			
			// 	Tipo de evento atenção
			cTpEvt		:= PLTPEVAT((cAlias)->(BD6_TIPGUI), (cAlias)->(&(cAliasGui+"_TIPPRE")), Alltrim((cAlias)->(BD6_CODPAD)),Alltrim((cAlias)->(BD6_CODPRO)))
			
			
			cAlter += IIf( B4N->B4N_TPEVAT == cTpEvt  				,"", "B4N_TPEVAT;")
			cAlter += IIf( B4N->B4N_CNES   == cCNES  				,"", "B4N_CNES;")
			cAlter += IIf( B4N->B4N_CDMNEX == cCodMunEx  		,"", "B4N_CDMNEX;")
			cAlter += IIf( B4N->B4N_NUMCNS == aUsuario[2,10]  	,"", "B4N_NUMCNS;")
			cAlter += IIf( B4N->B4N_SEXO   == aUsuario[2,11]  	,"", "B4N_SEXO;")
			cAlter += IIf( B4N->B4N_DATNAS == STOD(aUsuario[2,12])  ,"", "B4N_DATNAS;")
			cAlter += IIf( B4N->B4N_CDMNRS == aUsuario[2,13]  	,"", "B4N_CDMNRS;")
			cAlter += IIf( AllTrim(B4N->B4N_SCPRPS) == AllTrim(aUsuario[3]) 		,"", "B4N_SCPRPS;")
			cAlter += IIf( B4N->B4N_FORENV == (cAlias)->(BD6_TPGRV)  	,"", "B4N_FORENV;")
			cAlter += IIf( B4N->B4N_CODRDA == (cAlias)->(BD7_CODRDA)  	,"", "B4N_CODRDA;")
			
			If cAliasGui == 'BD5'
				cAlter += IIf( B4N->B4N_INDACI == (cAlias)->( BD5_INDACI ),"", "B4N_INDACI;")
				cAlter += IIf( B4N->B4N_TIPATE == (cAlias)->( BD5_TIPATE ),"", "B4N_TIPATE;")
				
			Else
				
				//CID
				If !Empty( (cAlias)->BE4_CIDREA )
					cCodCID := AllTrim((cAlias)->BE4_CIDREA)
				Else
					cCodCID := AllTrim((cAlias)->BE4_CID)
				EndIf
				
				cAlter += IIf( B4N->B4N_TIPINT == (cAlias)->(BE4_GRPINT)  ,"", "B4N_TIPINT;")
				cAlter += IIf( B4N->B4N_REGINT == (cAlias)->(BE4_REGINT)  ,"", "B4N_REGINT;")
				cAlter += IIf( B4N->B4N_MOTSAI == PLSGETVINC("BTU_CDTERM", "BIY", .F., "39", (cAlias)->(BE4_TIPALT), .F.)  	,"", "B4N_MOTSAI;")
				cAlter += IIf( B4N->B4N_INAVIV == Iif((cAlias)->( BE4_ATERNA) == "0", "N","S")  ,"", "B4N_INAVIV;")
				cAlter += IIf( B4N->B4N_NRDCNV == (cAlias)->(BE4_NRDCNV)  ,"", "B4N_NRDCNV;")
				cAlter += IIf( B4N->B4N_NRDCOB == (cAlias)->(BE4_NRDCOB)  ,"", "B4N_NRDCOB;")
				cAlter += IIf( B4N->B4N_TIPFAT == (cAlias)->(BE4_TIPFAT)  ,"", "B4N_TIPFAT;")
				cAlter += IIf( B4N->B4N_DIAACP == (cAlias)->(BR8_TIPDIA)  ,"", "B4N_DIAACP;")
				cAlter += IIf( B4N->B4N_INDACI == (cAlias)->(BE4_INDACI)  ,"", "B4N_INDACI;")
				
			EndIf			
			
		EndIf
		
	EndIf
	
	If !Empty(cAlter)
		lRet := .T.
	EndIf
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} calDtAlter
Calcula data da alteração informada no parametro

@author  Lucas Nonato
@version P11
@since   15/02/17
/*/
//-------------------------------------------------------------------
Static Function calDtAlter(cAno, cMes, nDiasRet)
	
	Local cRet := ""
	
	cRet := DToS(DaySub(SToD(cAno + cMes + "01"),nDiasRet))
	
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} excLotAlt
Exclui lote vazio criado por meio de busca de guias alteradas

@author  Lucas Nonato
@version P11
@since   17/02/17
/*/
//-------------------------------------------------------------------
Static Function excLotAlt(aLote)
	Local aCampos := {}
	Local lRet	  := .F.
	
	B4N->( dbSetOrder( 1 ) ) //B4N_FILIAL + B4N_SUSEP + B4N_CMPLOT + B4N_NUMLOT + B4N_NMGOPE + B4N_CODRDA
	if( ! B4N->( dbSeek( xFilial( "B4N" ) + aLote[3] + aLote[2] + aLote[1] ) )  )
		aCampos := { }
		aadd( aCampos,{ "B4M_FILIAL"	,xFilial( "B4M" ) } )	// filial
		aadd( aCampos,{ "B4M_SUSEP"		,B4M->B4M_SUSEP } )		// operadora
		aadd( aCampos,{ "B4M_CMPLOT"	,B4M->B4M_CMPLOT } )	// competencia lote
		aadd( aCampos,{ "B4M_NUMLOT"	,B4M->B4M_NUMLOT } )	// numero de lote
		
		if( gravaMonit( 5,aCampos,'MODEL_B4M','PLSM270' ) )
			msgAlert( "Nenhuma Guia encontrada ao processar o envio de dados!" )
			lRet := .T.
		endIf
	endIf
	
Return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} procReenv
Envio do reprocessamento das criticas realizadas pela ANS

@author    Renan Sakai
@version   1.xx
@since     16/02/2017

/*/
//------------------------------------------------------------------------------------------
Static Function procReenv( lEnd )
Local aLckFiles := getFiles(.T.)
Local nOpcao	:= 1
Local aLote	    := {}
Local aCampos	:= {}
Local aGuias	:= {}
Local aG1308	:= {}
Local aCampos	:= {}
Local cSusep    := ""
Local cSql		:= ""
Local cLote		:= ""
Local cini		:= time()
Local cfim		
Local cLotGrv   := ""

Local nY		:= 1
Local nX		:= 1
Local nZ		:= 1
Local nThreads	:= 1

B4P->( dbSetOrder(1))	// B4P_FILIAL, B4P_SUSEP, B4P_CMPLOT, B4P_NUMLOT, B4P_NMGOPE
B4M->( dbSetOrder(1))	// B4M_FILIAL, B4M_SUSEP, B4M_CMPLOT, B4M_NUMLOT, B4M_NMAREN
BA0->( dbSetOrder(1))	// BA0_FILIAL, BA0_CODIDE, BA0_CODINT
BA0->( dbSeek( xFilial( "BA0" ) + allTrim( __aRet[ 1 ] ) ) )
cSusep := BA0->BA0_SUSEP	
   
//Busca lote com guias criticadas
cSql += " SELECT B4N_TPEVAT, B4N_NMGOPE, B4N_CODOPE, B4N_CODLDP, B4N_CODPEG, B4N_NUMERO, B4N_CMPLOT, B4N_NUMLOT, B4N_SUSEP, B4N_CMPLOT, B4N_NUMLOT, B4N_NMGOPE   "
cSql += " FROM " + RetSqlName('B4N') + " B4N "

cSql += " INNER JOIN " + RetSqlName("B4M")+ " B4M "
cSql += " ON B4M_FILIAL = '" + xFilial('B4M') + "' " 
cSql += " AND B4M_SUSEP = B4N_SUSEP "
cSql += " AND B4M_CMPLOT = B4N_CMPLOT "
cSql += " AND B4M_NUMLOT = B4N_NUMLOT "
cSql += " AND B4M_STATUS = '6' "
cSql += " AND B4M.D_E_L_E_T_ = ' ' " 

cSql += " WHERE B4N_FILIAL =  '" + xFilial('B4N') + "' " 
cSql += " AND B4N_SUSEP  = '" + cSusep + "' "
cSql += " AND B4N_CMPLOT = '" + __aRet[ 2 ] + __aRet[ 3 ] + "' "
cSql += " AND B4N_NUMLOT >= '" + __aRet[ 4 ] + "' "
cSql += " AND B4N_NUMLOT <= '" + __aRet[ 5 ] + "' "
cSql += " AND B4N_STATUS <> '1' "
cSql += " AND B4N.D_E_L_E_T_ = ' ' "

//Busca lote totalmente criticado
cSql += " UNION SELECT B4N_TPEVAT, B4N_NMGOPE, B4N_CODOPE, B4N_CODLDP, B4N_CODPEG, B4N_NUMERO, B4N_CMPLOT, B4N_NUMLOT, B4N_SUSEP, B4N_CMPLOT, B4N_NUMLOT, B4N_NMGOPE   "
cSql += " FROM " + RetSqlName('B4N') + " B4N "     

cSql += " INNER JOIN " + RetSqlName("B4M")+ " B4M "
cSql += " ON B4M_FILIAL = '" + xFilial('B4M') + "' " 
cSql += " AND B4M_SUSEP = B4N_SUSEP "
cSql += " AND B4M_CMPLOT = B4N_CMPLOT "
cSql += " AND B4M_NUMLOT = B4N_NUMLOT "
cSql += " AND B4M_STATUS = '6' "
cSql += " AND B4M_CODREJ <> ' ' " 
cSql += " AND B4M.D_E_L_E_T_ = ' ' " 
    
cSql += " WHERE B4N_FILIAL =  '" + xFilial('B4N') + "' " 
cSql += " AND B4N_SUSEP  = '" + cSusep + "' "
cSql += " AND B4N_CMPLOT = '" + __aRet[ 2 ] + __aRet[ 3 ] + "' "
cSql += " AND B4N_NUMLOT >= '" + __aRet[ 4 ] + "' "
cSql += " AND B4N_NUMLOT <= '" + __aRet[ 5 ] + "' "
cSql += " AND B4N.D_E_L_E_T_ = ' ' "

cSql := ChangeQuery(cSql)

If GetNewPar("MV_PMONLOG",.F.)
	PlsPtuLog("-----------------------------------------------", "Monit.log")
	PlsPtuLog("procReenv", "Monit.log")    
	PlsPtuLog(cSql, "Monit.log")
	PlsPtuLog("-----------------------------------------------", "Monit.log")
EndIf

If Select("TrbR") > 0
	TrbR->(dbCloseArea())
EndIf

dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TrbR",.F.,.T.)

If TrbR->(Eof())
	Alert("Não foram encontrados registros para a competencia selecionada.")
	TrbR->(dbCloseArea())
	Return
EndIf

While !TrbR->(Eof())

	If nThreads > THREADSLOCK
		nThreads := 1
	EndIf
	
	// Por questões de performance vou quebrar o array aGuias dinamicamente pela quantidade de threads parametrizada
	If Len(aGuias) < nThreads
		aAdd(aGuias,{})
	EndIf
	
	If B4P->(MsSeek(xFilial("B4P") + TrbR->(B4N_SUSEP+ B4N_CMPLOT+ B4N_NUMLOT+ B4N_NMGOPE)))
		If B4P->B4P_CDCMER <> "1308"
			aAdd(aGuias[nThreads],{TrbR->B4N_TPEVAT,TrbR->B4N_CODOPE,TrbR->B4N_CODLDP,TrbR->B4N_CODPEG,TrbR->B4N_NUMERO,TrbR->B4N_CMPLOT,TrbR->B4N_NUMLOT})
			nThreads++	
		ElseIf aScan(aG1308,TrbR->B4N_NUMLOT) == 0
			aAdd(aG1308,{TrbR->B4N_SUSEP, TrbR->B4N_CMPLOT, TrbR->B4N_NUMLOT})	
		EndIf		
	Else
		aAdd(aGuias[nThreads],{TrbR->B4N_TPEVAT,TrbR->B4N_CODOPE,TrbR->B4N_CODLDP,TrbR->B4N_CODPEG,TrbR->B4N_NUMERO,TrbR->B4N_CMPLOT,TrbR->B4N_NUMLOT})
		nThreads++	
	EndIf
	
	TrbR->(dbSkip())
EndDo

// Se o lote for criticado apenas por guias duplicadas encerro ele
For nZ := 1 To Len(aG1308) 
	If Len(aGuias[1]) == 0 .And. B4M->(MsSeek(xFilial("B4M")+ aG1308[nZ][1] + aG1308[nZ][2] + aG1308[nZ][3]))
		aCampos := { }
		aadd( aCampos,{ "B4M_FILIAL"	,xFilial( "B4M" ) } )	// filial
		aadd( aCampos,{ "B4M_SUSEP"		,aG1308[nZ][1] } )		// operadora
		aadd( aCampos,{ "B4M_CMPLOT"	,aG1308[nZ][2] } )	// competencia lote
		aadd( aCampos,{ "B4M_NUMLOT"	,aG1308[nZ][3] } )	// numero de lote
		aadd( aCampos,{ "B4M_STATUS"	,"8" } )				// status
		gravaMonit( 4,aCampos,'MODEL_B4M','PLSM270' )
		delClassInf()
	Endif
Next

oProcess:SetRegua1( Len(aGuias) ) //Alimenta a primeira barra de progresso

If Len(aGuias[1]) > 0
	For nY := 1 to len(aGuias)
	    
		cLote := getLote( {}, cLote, @aLote, @cLotGrv,2,aGuias[nY] )
	    oProcess:IncRegua1( "Processando Lote: [" + aLote[2] + "] " + cLote  ) 
	    oProcess:SetRegua2( len(aGuias[nY]) ) //Alimenta a segunda barra de progresso      
	
		For nX := 1 to len(aLckFiles)
	        
	        if( lEnd )
				alert( 'Execução cancelada pelo usuário.' )
				exit
			endIf
	          
			nHdl := semafControl( aLckFiles[nX] )
	           
			If ( nHdl >= 0 .Or. THREADSLOCK == 1)          
	                                        
	            oProcess:IncRegua2("Lendo PEG: " + aGuias[nY][1][4] )	                               
				openExecuteProc( nHdl, aLckFiles[nX], "", cLote, @lEnd, aLote, nOpcao, 2, aGuias[nY] )                     
				sleep(1000)
				exit                                               
			Else
	                           
				If ( nX == len(aLckFiles) )
					nX := 0
				EndIf
	                           
			EndIf     
	
			sleep(1000)
		Next nX
	
	Next nY
EndIf

If Len(aGuias) > 0 .and. Len(aGuias[1]) > 0 .And. THREADSLOCK > 1
	For nY := 1 To Len(aGuias[1])
		oProcess:IncRegua2("Lendo PEG: " + aGuias[1][nY][4] )	  
		Sleep(1500)
	Next
EndIf

TrbR->(dbCloseArea())

cfim := time()

EsperaCab(aLckFiles,1)

If Len(aLote) > 0 .And. !excLotAlt(aLote)
	PLVLDMON( aLote )
	cfim := time()
	Aviso( "Resumo","Lote(s) criado(s): " + CRLF + cLotGrv + CRLF + 'Inicio: ' + cvaltochar( cini ) + "  -  " + 'Fim: ' + cvaltochar( cfim ) ,{ "Ok" }, 2 )
EndIf

Return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} EsperaCab
Funcao criada para aguardar a liberacao de pelo menos uma thread para evitar apagar a B4M indevidamente

@param		aLckFile		Lista de arquivos
@param		nQtd			Quantidade de chamadas recursivas
@author		timoteo.bega
@since		19/04/2017
/*/
//------------------------------------------------------------------------------------------
Static Function EsperaCab(aLckFiles,nQtd)
Local nFor	:= 0
Local lEspera := .T.
Default aLckFiles := {}
Default nQtd := 1

If Len(aLckFiles) > 0

	For nFor := 1 TO Len(aLckFiles) 

		If FOpen(aLckFiles[nFor],16) >= 0
			FClose(aLckFiles[nFor])
			lEspera := .F.
			Exit
		EndIf
		
		If lEspera 
			Sleep(3000)					
		EndIf

	Next nFor

EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} PL270LocDg
F3 da listagem dos locais de atendimento

@author  Lucas Nonato
@version P11
@since   30/03/17
/*/
//-------------------------------------------------------------------
Function PL270LocDg(cDado)
Local oDlg		:= Nil
Local cSql		:= ""
Local aConjunto	:= {}
Local nFor		:= 0
Local nOpc		:= 0
Local bOK		:= { || nOpc := 1, oDlg:End() }
Local bCancel	:= { || oDlg:End() }
Default cDado	:= ''

cSql := " SELECT BCG_CODLDP, BCG_DESCRI"
cSql += "   FROM "+ RetSQLName("BCG")
cSql += "  WHERE BCG_FILIAL = '" + xFilial("BCG") + "' "
cSql += "  	 AND D_E_L_E_T_ <> '*' ORDER BY BCG_CODLDP"

cStm := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cStm),"TRB",.F.,.T.)

While !TRB->( Eof() )
	aAdd( aConjunto , { TRB->BCG_CODLDP,TRB->BCG_DESCRI,.F. } )
	TRB->( DbSkip() )
EndDo
TRB->( DbCloseArea() )

DEFINE MSDIALOG oDlg TITLE 'Locais a processar' FROM 008.0,010.3 TO 036.4,100.3 OF GetWndDefault()
@ 020,012 SAY oSay PROMPT 'Selecione os locais a serem procesados' SIZE 100,010 OF oDlg PIXEL COLOR CLR_HBLUE
oConjunto := TcBrowse():New( 035, 012, 330, 150,,,, oDlg,,,,,,,,,,,, .F.,, .T.,, .F., )
oConjunto:AddColumn(TcColumn():New(" "			,{ || IF(aConjunto[oConjunto:nAt,3],LoadBitmap( GetResources(), "LBOK" ),LoadBitmap( GetResources(), "LBNO" )) }	,"@!",Nil,Nil,Nil,015,.T.,.T.,Nil,Nil,Nil,.T.,Nil))     
oConjunto:AddColumn(TcColumn():New('Codigo'		,{ || OemToAnsi(aConjunto[oConjunto:nAt,1]) }																		,"@!",Nil,Nil,Nil,020,.F.,.F.,Nil,Nil,Nil,.F.,Nil))     
oConjunto:AddColumn(TcColumn():New('Descricao'	,{ || OemToAnsi(aConjunto[oConjunto:nAt,2]) }																		,"@!",Nil,Nil,Nil,200,.F.,.F.,Nil,Nil,Nil,.F.,Nil))     
oConjunto:SetArray(aConjunto)         
oConjunto:bLDblClick := { || aConjunto[oConjunto:nAt,3] := Eval( { || nIteMar := 0, aEval(aConjunto, {|x| IIf(x[3], nIteMar++, )}), IIf(nIteMar < 50 .Or. aConjunto[oConjunto:nAt, 3],IF(aConjunto[oConjunto:nAt,3],.F.,.T.),.F.) })}
ACTIVATE MSDIALOG oDlg ON INIT EnChoiceBar(oDlg,bOK,bCancel,.F.,{})

If nOpc == 1
                  
   cDado := ""
   For nFor := 1 To Len(aConjunto)
       If aConjunto[nFor,3]
          cDado += aConjunto[nFor,1]+","
       Endif 
   Next

Endif
                                  
//Tira a virgula do final
If Subs(cDado,Len(cDado),1) == ","
	cDado := Subs(cDado,1,Len(cDado)-1)
EndIf 

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} TotalizaGuia
Atualiza os campos da tabela B4N de acordo com os itens na B4O

@author  timoteo.bega
@version P11
@since   06/04/2017
/*/
//-------------------------------------------------------------------
Static Function TotalizaGuia(aLote,cGuiaProc)
Local cSql				:= ""
Local nB4N_VLTPRO		:= 0
Local aCampos			:= {}
Local lGrvMonit		:= .F.
Default aLote			:= {}
Default	cGuiaProc	:= ""

If Len(aLote) >= 0 .And. !Empty(cGuiaProc)

	cSql := "SELECT B4N.R_E_C_N_O_ RECB4N, SUM(B4O_VLRINF) B4O_VLRINF, SUM(B4O_VLPGPR) B4O_VLPGPR, SUM(B4O_VLRPGF) B4O_VLRPGF , SUM(B4O_VLRCOP) B4O_VLRCOP "
	cSql += "FROM " + RetSqlName("B4O") + " B4O, " + RetSqlName("B4N") + " B4N "
	cSql += "WHERE B4O_FILIAL	= B4N_FILIAL AND B4O_SUSEP	= B4N_SUSEP AND B4O_CMPLOT	= B4N_CMPLOT AND B4O_NUMLOT = B4N_NUMLOT AND B4O_NMGOPE	= B4N_NMGOPE AND B4O_CODRDA = B4N_CODRDA "
	cSql += "AND B4O_FILIAL = '" + xFilial("B4O") + "' "	
	cSql += "AND B4O_SUSEP	= '" + aLote[3] + "' "	
	cSql += "AND B4O_CMPLOT	= '" + aLote[2] + "' " 
	cSql += "AND B4O_NUMLOT	= '" + aLote[1] + "' " 
	cSql += "AND B4O_NMGOPE	= '" + cGuiaProc + "' "
	cSql += "AND B4O.D_E_L_E_T_=' ' AND B4N.D_E_L_E_T_=' ' "
	cSql += "GROUP BY B4N.R_E_C_N_O_ "
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TB4O",.F.,.T.)
	
	If !TB4O->(Eof())

		B4N->(dbSetOrder(1))
		B4N->(dbGoTo(TB4O->RECB4N))
		nB4N_VLTPRO := TB4O->B4O_VLRINF - B4N->B4N_VLTGLO
		aAdd( aCampos,{ "B4N_VLTINF", TB4O->B4O_VLRINF							} )//Valor total informado
		aAdd( aCampos,{ "B4N_VLTFOR", TB4O->B4O_VLRPGF							} )//Valor pago fornecedores
		aAdd( aCampos,{ "B4N_VLTCOP", TB4O->B4O_VLRCOP							} )//Valor total coparticipacao
		aAdd( aCampos,{ "B4N_VLTPRO", nB4N_VLTPRO								} )//Valor processado
		lGrvMonit := gravaMonit( 4,aCampos,'MODEL_B4N','PLSM270B4N' )
		delClassInf()
		If !lGrvMonit
			lGrvMonit := lGrvMonit
		EndIf

	EndIf
	
	TB4O->(dbCloseArea())

EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} getFiles
Pega arquivos de lock do monitoramento

@author  Lucas Nonato
@version P11
@since   07/04/2017
/*/
//-------------------------------------------------------------------
Static Function getFiles(lReenv)

Local nX		:= 1
Local aFiles	:= {}
Local cFile		:= ""
Local cNmArq	:= "plslockmonit_"
DEFAULT lReenv 	:= .F.

If lReenv
	cNmArq := "plslockmonreenv_"
EndIf

For nX := 1 to THREADSLOCK

	cFile := getPathSemaforo() + cNmArq + allTrim(str(nX)) + ".lck"

	aAdd(aFiles,cFile)

Next nX

Return aFiles

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSM270JOB
Faz o processamento do Monitoramento em Job

@author  Lucas Nonato
@version P11
@since   07/04/2017
/*/
//-------------------------------------------------------------------
Function PLSM270JOB(lEnd)

Local aLckFiles := getFiles()
Local nX		:= 1
Local nY		:= 1
Local nOpcao	:= 1
Local cLote		:= ""
Local cLotGrv	:= ""
Local cNumDe	:= ""
Local cNumAte	:= ""
Local cini		:= time()
Local cfim		
Local aLote		:= {}
Local lEmpty	:= .T.
Local lPeg10k	:= .F.

oProcess:SetRegua1( 6 ) //Alimenta a primeira barra de progresso

__nTotalGuiasLote := 0

For nOpcao := 1 To 6
	aPeg := getPeg(PL270QUERY(.T.,,nOpcao))
	oProcess:IncRegua1( "Processando Lote: " + cLote ) 
	If Len(aPeg) == 0 
		If lEmpty .And. nOpcao == 6
			Alert("Não foram encontrados registros para a competencia selecionada.")
		EndIf
	Else
		lEmpty := .F.
		oProcess:SetRegua2( len(aPeg) ) //Alimenta a segunda barra de progresso
		While nY <= len(aPeg)
	        
			cLote := getLote( aPeg[nY], cLote, @aLote, @cLotGrv,,,@lPeg10k,@cNumDe,@cNumAte )
	        oProcess:IncRegua1( "Processando Lote: [" + aLote[2] + "] " + cLote  )      
					
			For nX := 1 to len(aLckFiles)
	            
	            if( lEnd )
					alert( 'Execução cancelada pelo usuário.' )
					exit
				endIf
	              
				nHdl := semafControl( aLckFiles[nX] )
	               
				If ( nHdl >= 0 .Or. THREADSLOCK == 1)
	                
	                oProcess:IncRegua2("Lendo PEG: " + aPeg[nY][1])	                               
					openExecuteProc( nHdl, aLckFiles[nX], aPeg[nY][1], cLote, @lEnd, aLote, nOpcao,,,lPeg10k,cNumDe,cNumAte )                     
					sleep(1000)
					exit                                               
				Else
	                               
					If ( nX == len(aLckFiles) )
						nX := 0
					EndIf
	                               
				EndIf     
				
				sleep(1000)
			Next nX
			
			If !lPeg10k
				nY++
				cNumDe := ""
				cNumAte:= ""
			EndIf
		EndDo                
	EndIf

Next

EsperaCab(aLckFiles,1)

If Len(aLote) > 0  .And. !excLotAlt(aLote)
	PLVLDMON( aLote )
	cfim := time()
	Aviso( "Resumo","Lote(s) criado(s): " + CRLF + cLotGrv + CRLF + 'Inicio: ' + cvaltochar( cini ) + "  -  " + 'Fim: ' + cvaltochar( cfim ) ,{ "Ok" }, 2 )
EndIf

cfim := time()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} getLote
Faz o controle dos 10.000 guias por lote e retorna o lote de trabalho

@author  Lucas Nonato
@version P11
@param	[aPeg]		, array	, Array com informações da PEG em processamento de envio
@param	[cLote]		, char	, lote exibido na barra de processo.
@param	[aLote]		, array	, numéro do lote, competencia e susep.	
@param	[cLotGrv]	, char	, lotes criados neste processamento.
@param	[nTpProc]	, numer	, 1=Envio;2-Reenvio.
@param	[aGuias]	, array	, Guias para serem reprocessadas.	
@param	[lPeg10k]	, boolean, PEG tem mais de 1000 guias.
@param	[cNumDe]	, char, BD5/BE4_NUMERO DE.
@param	[cNumAte]	, char, BD5/BE4_NUMERO ATE.
@since   07/04/2017
/*/
//-------------------------------------------------------------------
Static Function getLote( aPeg, cLote, aLote, cLotGrv,nTpProc, aGuias,lPeg10k,cNumDe,cNumAte )
Local nGuiasNew := 0
Local nQtdMaxGui:= GetNewPar("MV_PLQTMON",10000)

DEFAULT nTpProc := 1
DEFAULT aGuias	:= {}
DEFAULT lPeg10k	:= .F.
DEFAULT cNumDe	:= ""
DEFAULT cNumAte	:= ""

If Empty(cLote)
	procLote( aLote,nTpProc, allTrim( __aRet[ 2 ] + __aRet[ 3 ] ) )
	cLote := aLote[1]
	cLotGrv += "[" + aLote[2] + "] " + aLote[1] + CRLF
EndIf

nTotalGuias := __nTotalGuiasLote	

If nTpProc == 1

	nGuiasNew := getQtdPeg(aPeg) 
	
	//Ajuste para PEGS com mais de 10.000 guias
	If nGuiasNew > nQtdMaxGui 		
		
		If (  nTotalGuias  >= nQtdMaxGui  ) 	
			procLote( aLote,nTpProc, allTrim( __aRet[ 2 ] + __aRet[ 3 ] ) )
			cLote := aLote[1]   
			cLotGrv += "[" + aLote[2] + "] " + aLote[1] + CRLF   
			nTotalGuias := 0	
		EndIf
		
		lPeg10k := 	Iif((nGuiasNew - Val(cNumAte)) > 0, .T., .F. )	
		cNumDe 	:= StrZero(Val( Iif(Empty(cNumAte), '1', cNumAte )),8)	
		cNumAte	:= Iif((nQtdMaxGui + Val(cNumDe) ) - nTotalGuias >  nGuiasNew, Soma1(cNumDe), StrZero((nQtdMaxGui + Val(cNumDe) ) - nTotalGuias ,8))		
		nGuiasNew := (Val(cNumAte) - Val(cNumDe))
	ElseIf ( ( nTotalGuias + nGuiasNew ) > nQtdMaxGui  ) 				
		
		procLote( aLote,nTpProc, allTrim( __aRet[ 2 ] + __aRet[ 3 ] ) )
		cLote := aLote[1]   
		cLotGrv += "[" + aLote[2] + "] " + aLote[1] + CRLF   
		nTotalGuias := 0
		lPeg10k := .F.
           
	EndIf
Else // Reenvio
	nGuiasNew := Len(aGuias)
	
	If ( ( nTotalGuias + nGuiasNew ) > nQtdMaxGui )
	    procLote( aLote,nTpProc, allTrim( __aRet[ 2 ] + __aRet[ 3 ] ) )
		cLote := aLote[1]   
		cLotGrv += "[" + aLote[2] + "] " + aLote[1] + CRLF   
		nTotalGuias := 0
	           
	EndIf
EndIf
__nTotalGuiasLote := nTotalGuias + nGuiasNew

Return cLote

//-------------------------------------------------------------------
/*/{Protheus.doc} getQtdPeg
Retorna a quantidade de guias da PEG

@author  Lucas Nonato
@version P11
@since   07/04/2017
/*/
//-------------------------------------------------------------------

Static Function getQtdPeg(aPeg)
Local cSql 		:= ""
Local cSituac	:= __aRet[ 15 ]
Local nQtd		:= 0

//BD7_FILIAL, BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_ORIMOV, BD7_FASE
cSql += " SELECT COUNT(DISTINCT BD7_CODOPE||BD7_CODLDP||BD7_CODPEG||BD7_NUMERO||BD7_CODRDA) AS QTD "
cSql += " FROM " + RetSqlName("BD7") + " BD7" 
cSql += " WHERE BD7.BD7_FILIAL = '" + xFilial("BD7") + "' "
cSql += " AND BD7.BD7_CODOPE = '" + aPeg[3] + "' "
cSql += " AND BD7.BD7_CODLDP = '" + aPeg[4] + "' "
cSql += " AND BD7.BD7_CODPEG = '" + aPeg[1] + "' "
If cSituac == "1"
	cSql += " AND BD7.BD7_SITUAC <> '2' "
Else
	cSql += " AND BD7.BD7_SITUAC = '1' "
EndIf
cSql += " AND BD7.BD7_FASE IN ('3','4') "
cSql += " AND BD7.BD7_TIPGUI <> '10' "
cSql += " AND D_E_L_E_T_ = ' ' "

cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TrbQtd",.F.,.T.)

nQtd := TrbQtd->QTD

TrbQtd->(dbCloseArea())
Return nQtd

//-------------------------------------------------------------------
/*/{Protheus.doc} openExecuteProc
Dispara o JOB

@author  Lucas Nonato
@version P11
@since   07/04/2017
/*/
//-------------------------------------------------------------------
Static Function openExecuteProc( nHdl, cLockFile, cPeg, cLote,lEnd, aLote, nOpcao, nTpProc, aGuias, lPeg10k, cNumDe, cNumAte )
DEFAULT nTpProc := 1
DEFAULT aGuias 	:= {}
DEFAULT lPeg10k	:= .F.
DEFAULT cNumDe	:= ""
DEFAULT cNumAte	:= ""

semafControl( cLockFile, .T., nHdl )

If nTpProc == 1   
	If THREADSLOCK > 1 
 		startJob("PLPROCMONIT",GetEnvServer(),.F.,cLockFile, cPeg, cLote, cEmpAnt, cFilAnt, __aRet, lEnd, aLote, nOpcao, THREADSLOCK, lPeg10k, cNumDe, cNumAte)
 	Else
 	   	PLPROCMONIT( cLockFile, cPeg, cLote, cEmpAnt, cFilAnt, __aRet, lEnd, aLote, nOpcao, THREADSLOCK, lPeg10k, cNumDe, cNumAte) 
 	EndIf	
ElseIf nTpProc == 2
	If THREADSLOCK > 1 
		startJob("PLREENVMON",GetEnvServer(),.F.,cLockFile, cPeg, cLote, cEmpAnt, cFilAnt, __aRet, lEnd, aLote, nOpcao, aGuias, nTpProc, THREADSLOCK)
	Else	
		PLREENVMON(cLockFile, cPeg, cLote, cEmpAnt, cFilAnt, __aRet, lEnd, aLote, nOpcao, aGuias, nTpProc, THREADSLOCK)                            
	EndIf	
Else
	If THREADSLOCK > 1 
		startJob("PLREENVMON",GetEnvServer(),.F.,cLockFile, cPeg, cLote, cEmpAnt, cFilAnt, __aRet, lEnd, aLote, nOpcao, aGuias, nTpProc, THREADSLOCK)
	Else	
		PLREENVMON(cLockFile, cPeg, cLote, cEmpAnt, cFilAnt, __aRet, lEnd, aLote, nOpcao, aGuias, nTpProc, THREADSLOCK)                            
	EndIf	
EndIf
	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} semafControl
Controle de semaforo dos arquivos .lck

@author  Lucas Nonato
@version P11
@since   07/04/2017
/*/
//-------------------------------------------------------------------

Static Function semafControl( cLock, lLibera, nHdl )

DEFAULT lLibera := .F.
DEFAULT nHdl	:= 0

If lLibera

	FClose(nHdl)
	FErase(cLock)

Else

	If File(cLock)
		nHdl := FOPen(cLock,FO_READ)
	Else
		nHdl := FCreate(cLock,0,,.F.)
	EndIf 

EndIf

return nHdl

//-------------------------------------------------------------------
/*/{Protheus.doc} PLPROCMONIT
Dispara a chamada da rotina de processamento de dados

@author  Lucas Nonato
@version P11
@since   07/04/2017
/*/
//-------------------------------------------------------------------

Function PLPROCMONIT( cLockFile, cPeg, cLote, cEmpAnt, cFilAnt, aRet, lEnd, aLote, nOpcao, nThreads, lPeg10k, cNumDe, cNumAte)

Local cAlias := ""
Local nHdl
DEFAULT lPeg10k	:= .F.
DEFAULT cNumDe	:= ""
DEFAULT cNumAte	:= ""

Private __aRet := aRet

nHdl := semafControl( cLockFile )

If nThreads > 1
	ptInternal(1,"[Monitoramento TISS] Processando PEG: " + cPeg + " - Data: " + DtoC(date()) + " Hora: " + time()) 
	rpcSetType(3)    
	rpcSetEnv( cEmpAnt, cFilAnt,,,'PLS',, )   
EndIf 

cAlias := PL270QUERY(.F.,cPeg, nOpcao, lPeg10k, cNumDe, cNumAte)	

processaDados( cAlias,lEnd,nOpcao,aLote,.F.,0,1,,cLote,.F.)

semafControl( cLockFile, .T., nHdl )

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} getPeg
Retorna o array de PEGS da competencia

@author  Lucas Nonato
@version P11
@since   07/04/2017
/*/
//-------------------------------------------------------------------
Static Function getPeg(cAlias)
Local aPegs := {}	

While !(cAlias)->(Eof())
	
	If aScan(aPegs,{|x| AllTrim(x[1]) == (cAlias)->BD6_CODPEG}) <= 0 
		aAdd(aPegs,{(cAlias)->BD6_CODPEG,(cAlias)->BD6_TIPGUI,(cAlias)->BD6_CODOPE, (cAlias)->BD6_CODLDP})
	EndIf
	
	(cAlias)->(dbSkip())
	
EndDo

(cAlias)->(dbCloseArea())

Return aPegs 

//-------------------------------------------------------------------
/*/{Protheus.doc} PLREENVMON
Dispara a chamada da rotina de processamento de dados para o reenvio.

@author  Lucas Nonato
@version P11
@since   07/04/2017
/*/
//-------------------------------------------------------------------

Function PLREENVMON( cLockFile, cPeg, cLote, cEmpAnt, cFilAnt, aRet, lEnd, aLote, nOpcao, aGuias, nTpProcess, nThreads)
Local lDTHRLB	:= .F. 
Local cSql		:= ""
Local nHdl		:= 0 
Local nX		:=1	
Local cSituac	:= ""
Local lOdonto	:= .F. 
Private __aRet 	:= aRet
DEFAULT nTpProcess := 2

nHdl := semafControl( cLockFile )

If nThreads > 1
	ptInternal(1,"[Monitoramento TISS] Processando Guia: " + aGuias[1][2] + aGuias[1][3] + aGuias[1][4] + aGuias[1][5] + " - Data: " + DtoC(date()) + " Hora: " + time()) 	
	rpcSetType(3)    
	rpcSetEnv( cEmpAnt, cFilAnt,,,'PLS',, )   
EndIf

lOdonto := GetNewPar("MV_PLATIOD","0") == "1"

lDTHRLB := IIf( (BCI->(FieldPos("BCI_DTHRLB")) > 0 .And. GetNewPar("MV_STATISS",.F.)) , .T., .F.)
cSituac := __aRet[15]

For nX := 1 To Len(aGuias)
	If AllTrim(aGuias[nX][1]) <> '3'
		nOpcao := 1
		cSql := " SELECT "
		//--< DADOS DO PROTOCOLO >---
		cSql += " BCI_DATREC, "
		//--< DADOS DA GUIA >---
		cSql += " BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_TIPGUI, BD5_TPGRV, BD5_TIPADM, BD5_TIPPRE, BD5_NUMIMP, BD6_SEQIMP, "
		cSql += " BD6_TPGRV, BD5_INDACI, BD5_TIPATE, BD5_DTPAGT, BD6_VLRAPR, BD7_VLRMAN, BD5_TIPCON, BD7_MOTBLO, BD5_GUESTO, BD5_ESTORI, BD5_LOTMOE, BD5_LOTMOP, "
		cSql += " BD5_DATSOL, BD5.R_E_C_N_O_ REG, BD6_OPEORI, BD6_VLRPAG, BD6_VLRGLO, BD6_BLOCPA, BD7_PERCEN, BD5_TIPFAT, BD5_LOTMOF, "
		//--< DADOS DA REDE DE ATENDIMENTO >---
		cSql += " BD6_CODRDA, BD5_TIPPRE, BD5_CODLOC, BD5_LOCAL, BD5_CODESP, BD7_CODESP, BAU_MUN, BAU_OBRPTO, BAU_CODIGO, BAU_TIPPRE, BAU_CNES, "
		//--< DADOS DO BENEFICIARIO >---
		cSql += " BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO, "
		//--< DADOS DO PROCEDIMENTO >---
		cSql += " BD6_CODPRO, BD6_QTDPRO, BD6_DATPRO, BR8_TPPROC, BD7_VLRAPR, BD5_DATPRO, BD6_DENREG, BD6_FADENT, BD6_CODPAD, BD6_CODTAB, "
		cSql += " BR8_CODPSA, BR8_CODPAD, BD7_DATPRO, " + Iif(lOdonto,"B04_TIPO,","") +  " BR8_ODONTO,  "
		//--< VALORES DE COPARTICIPACAO >---
		cSql += " BD6_VLRPF, BD6_VLRTPF, BD7_VLRTPF, "
		//--< VALORES DE PAGAMENTO >---
		cSql += " BD7_VLRPAG, BD7_CODRDA, BD6_NFE, BD7_LIBERA, BD7_FASE, BD7_SITUAC, BD7_BLOPAG,BD7_RECSIP, BD7_OPELOT, BD7_NUMLOT, BD5_GUIINT, BD5_GUIPRI, "
		//--< VALORES DE GLOSA >---
		cSql += " BD7_VLRGLO, BD5_DTDIGI, " 
		//--< VARIAVEIS AUXILIARES >---
		cSql += " BD7_OPELOT, BD7_NUMLOT, BD7_CODRDA, BD7_CODUNM " + Iif(lDTHRLB,",BCI_DTHRLB","")

		cSql += " FROM " + RetSqlName("BA0") + " BA0 "
		//TIPOS DE GUIA
		cSql += " INNER JOIN " + RetSqlName("BCL") + " BCL "
		cSql += " ON BCL_FILIAL = '" + xFilial("BCL") + "' "
		cSql += " AND BCL_CODOPE = BA0_CODIDE || BA0_CODINT "
		cSql += " AND BCL.D_E_L_E_T_ = ' ' "
		//LOCAIS DE ATENDIMENTO
		cSql += " INNER JOIN " + RetSqlName("BCG") + " BCG "
		cSql += " ON BCG_FILIAL = '" + xFilial("BCG") + "' "
		cSql += " AND BCG_CODOPE = BCL_CODOPE "
		cSql += " AND BCG.D_E_L_E_T_ = ' ' "
		//RDAs DA OPERADORA
		cSql += " INNER JOIN " + RetSqlName("BAW") + " BAW "
		cSql += " ON BAW_FILIAL = '" + xFilial("BAW") + "' "
		cSql += " AND BAW_CODINT = BCL_CODOPE "
		cSql += " AND BAW.D_E_L_E_T_ = ' ' "
		//RDA
		cSql += " INNER JOIN " + RetSqlName("BAU") + " BAU "
		cSql += " ON BAU_FILIAL = '" + xFilial("BAU") + "' "

		cSql += " AND BAU_CODIGO = BAW_CODIGO "
		cSql += " AND BAU.D_E_L_E_T_ = ' ' "

		//PROTOCOLOS (indice F - BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODRDA+BCI_TIPGUI+DTOS(BCI_DTDIGI) )
		cSql += " INNER JOIN " + RetSqlName("BCI") + " BCI "
		cSql += " ON BCI_FILIAL = '" + xFilial("BCI") + "' "	
		cSql += " AND BCI_CODPEG = '" + aGuias[nX][4] + "' " 	
		cSql += " AND BCI_CODOPE = BCL_CODOPE "
		cSql += " AND BCI_CODLDP = BCG_CODLDP"  
		cSql += " AND BCI_CODRDA = BAU_CODIGO "
		cSql += " AND BCI_TIPGUI = BCL_TIPGUI "
		cSql += " AND BCI.D_E_L_E_T_ = ' ' "	
		cSql += " INNER JOIN " + RetSqlName("BD5") + " BD5 "
		cSql += " ON BD5_FILIAL = '" + xFilial("BD5") + "' "
		cSql += " AND BD5_CODOPE = '" + aGuias[nX][2] + "'"
		cSql += " AND BD5_CODLDP = '" + aGuias[nX][3] + "'"
		cSql += " AND BD5_CODPEG = '" + aGuias[nX][4] + "'"
		cSql += " AND BD5_NUMERO = '" + aGuias[nX][5] + "'"
		If cSituac == "1"
			cSql += " AND BD5_SITUAC <> '2' " //1=Ativa;2=Cancelada;3=Bloqueada
		Else
			cSql += " AND BD5_SITUAC = '1' " //1=Ativa;2=Cancelada;3=Bloqueada
		EndIf
		If lDTHRLB
			cSql += " AND BD5_FASE = '4' "
		Else	
			cSql += " AND BD5_FASE IN ('3','4') "
		EndIf
		cSql += " AND BD5_CODRDA = BCI_CODRDA "
		cSql += " AND BD5_TIPGUI NOT IN ('04','10') " // Reembolso e Recurso de Glosa "
		cSql += " AND BD5.D_E_L_E_T_ = ' ' "

		cSql += " INNER JOIN " + RetSqlName("BD6") + " BD6 "
		cSql += " ON BD6_FILIAL = '" + xFilial("BD6") + "' "
		cSql += " AND BD6_CODOPE = BD5_CODOPE "
		cSql += " AND BD6_CODLDP = BD5_CODLDP "
		cSql += " AND BD6_CODPEG = BD5_CODPEG "
		cSql += " AND BD6_NUMERO = BD5_NUMERO "
		cSql += " AND BD6_ORIMOV = BD5_ORIMOV "
		cSql += " AND BD6.D_E_L_E_T_ = ' ' "

		cSql += " INNER JOIN " + RetSqlName("BD7") + " BD7 "
		cSql += " ON BD7_FILIAL = '" + xFilial("BD7") + "' "
		cSql += " AND BD7_CODOPE = BD6_CODOPE "
		cSql += " AND BD7_CODLDP = BD6_CODLDP "
		cSql += " AND BD7_CODPEG = BD6_CODPEG "
		cSql += " AND BD7_NUMERO = BD6_NUMERO "
		cSql += " AND BD7_ORIMOV = BD6_ORIMOV "
		cSql += " AND BD7_SEQUEN = BD6_SEQUEN "
		cSql += " AND BD7_BLOPAG <> '1' "
		cSql += " AND BD7_VLRPAG > 0 "
		cSql += " AND BD7.D_E_L_E_T_ = ' ' "

		cSql += " INNER JOIN " + RetSqlName("BR8") + " BR8 "
		cSql += " ON BR8.BR8_FILIAL = '" + xFilial("BR8") + "' "
		cSql += " AND BR8.BR8_CODPAD = BD6.BD6_CODPAD "
		cSql += " AND BR8.BR8_CODPSA = BD6.BD6_CODPRO "
		cSql += " AND BR8.D_E_L_E_T_ = ' ' "

		If lOdonto
			cSql += " LEFT OUTER JOIN " + RetSqlName("B04") + " B04 "
			cSql += " ON B04.B04_FILIAL  = '" + xFilial("B04") + "' "
			cSql += " AND B04.B04_CODIGO = BD6.BD6_DENREG "
			cSql += " AND B04.D_E_L_E_T_ = ' ' "
		EndIf

		cSql += " WHERE BA0_FILIAL = '" + xFilial("BA0") + "' "
		cSql += " AND BA0_CODIDE || BA0_CODINT  = '" + __aRet[ 1 ] + "' "
		cSql += " AND BA0.D_E_L_E_T_ = ' ' "

		If !lDTHRLB	
			cSql += " ORDER BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO "
		Endif

		If lDTHRLB

			cSql += " UNION "
			//==============================================================
			// INICIO Reembolso 
			//==============================================================

			cSql += " SELECT "
			//--< DADOS DO PROTOCOLO >---
			cSql += " BCI_DATREC, "
			//--< DADOS DA GUIA >---
			cSql += " BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_TIPGUI, BD5_TPGRV, BD5_TIPADM, BD5_TIPPRE, BD5_NUMIMP, BD6_SEQIMP, "
			cSql += " BD6_TPGRV, BD5_INDACI, BD5_TIPATE, BD5_DTPAGT, BD6_VLRAPR, BD7_VLRMAN, BD5_TIPCON, BD7_MOTBLO, BD5_GUESTO, BD5_ESTORI, BD5_LOTMOE, BD5_LOTMOP, "
			cSql += " BD5_DATSOL, BD5.R_E_C_N_O_ REG, BD6_OPEORI, BD6_VLRPAG, BD6_VLRGLO, BD6_BLOCPA, BD7_PERCEN, BD5_TIPFAT, BD5_LOTMOF, "
			//--< DADOS DA REDE DE ATENDIMENTO >---
			cSql += " BD6_CODRDA, BD5_TIPPRE, BD5_CODLOC, BD5_LOCAL, BD5_CODESP, BD7_CODESP, BAU_MUN, BAU_OBRPTO, BAU_CODIGO, BAU_TIPPRE, BAU_CNES, "
			//--< DADOS DO BENEFICIARIO >---
			cSql += " BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO, "
			//--< DADOS DO PROCEDIMENTO >---
			cSql += " BD6_CODPRO, BD6_QTDPRO, BD6_DATPRO, BR8_TPPROC, BD7_VLRAPR, BD5_DATPRO, BD6_DENREG, BD6_FADENT, BD6_CODPAD, BD6_CODTAB, "
			cSql += " BR8_CODPSA, BR8_CODPAD, BD7_DATPRO, " + Iif(lOdonto,"B04_TIPO,","") +  " BR8_ODONTO,  "
			//--< VALORES DE COPARTICIPACAO >---
			cSql += " BD6_VLRPF, BD6_VLRTPF, BD7_VLRTPF, "
			//--< VALORES DE PAGAMENTO >---
			cSql += " BD7_VLRPAG, BD7_CODRDA, BD6_NFE, BD7_LIBERA, BD7_FASE, BD7_SITUAC, BD7_BLOPAG,BD7_RECSIP, BD7_OPELOT, BD7_NUMLOT, BD5_GUIINT, BD5_GUIPRI, "
			//--< VALORES DE GLOSA >---
			cSql += " BD7_VLRGLO, BD5_DTDIGI, " 
			//--< VARIAVEIS AUXILIARES >---
			cSql += " BD7_OPELOT, BD7_NUMLOT, BD7_CODRDA, BD7_CODUNM " + Iif(lDTHRLB,",BCI_DTHRLB","")

			cSql += " FROM " + RetSqlName("BA0") + " BA0 "
			//TIPOS DE GUIA
			cSql += " INNER JOIN " + RetSqlName("BCL") + " BCL "
			cSql += " ON BCL_FILIAL = '" + xFilial("BCL") + "' "
			cSql += " AND BCL_CODOPE = BA0_CODIDE || BA0_CODINT "
			cSql += " AND BCL.D_E_L_E_T_ = ' ' "
			//LOCAIS DE ATENDIMENTO
			cSql += " INNER JOIN " + RetSqlName("BCG") + " BCG "
			cSql += " ON BCG_FILIAL = '" + xFilial("BCG") + "' "
			cSql += " AND BCG_CODOPE = BCL_CODOPE "
			cSql += " AND BCG.D_E_L_E_T_ = ' ' "
			//RDAs DA OPERADORA
			cSql += " INNER JOIN " + RetSqlName("BAW") + " BAW "
			cSql += " ON BAW_FILIAL = '" + xFilial("BAW") + "' "
			cSql += " AND BAW_CODINT = BCL_CODOPE "
			cSql += " AND BAW.D_E_L_E_T_ = ' ' "
			//RDA
			cSql += " INNER JOIN " + RetSqlName("BAU") + " BAU "
			cSql += " ON BAU_FILIAL = '" + xFilial("BAU") + "' "

			cSql += " AND BAU_CODIGO = BAW_CODIGO "
			cSql += " AND BAU.D_E_L_E_T_ = ' ' "

			//PROTOCOLOS (indice F - BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODRDA+BCI_TIPGUI+DTOS(BCI_DTDIGI) )
			cSql += " INNER JOIN " + RetSqlName("BCI") + " BCI "
			cSql += " ON BCI_FILIAL = '" + xFilial("BCI") + "' "	
			cSql += " AND BCI_CODPEG = '" + aGuias[nX][4] + "' " 	
			cSql += " AND BCI_CODOPE = BCL_CODOPE "
			cSql += " AND BCI_CODLDP = BCG_CODLDP"  
			cSql += " AND BCI_CODRDA = BAU_CODIGO "
			cSql += " AND BCI_TIPGUI = BCL_TIPGUI "
			cSql += " AND BCI.D_E_L_E_T_ = ' ' "	

			cSql += " INNER JOIN " + RetSqlName("BD5") + " BD5 "
			cSql += " ON BD5_FILIAL = '" + xFilial("BD5") + "' "
			cSql += " AND BD5_CODOPE = '" + aGuias[nX][2] + "'"
			cSql += " AND BD5_CODLDP = '" + aGuias[nX][3] + "'"
			cSql += " AND BD5_CODPEG = '" + aGuias[nX][4] + "'"
			cSql += " AND BD5_NUMERO = '" + aGuias[nX][5] + "'"
			If cSituac == "1"
				cSql += " AND BD5_SITUAC <> '2' "//1=Ativa;2=Cancelada;3=Bloqueada		
			Else
				cSql += " AND BD5_SITUAC = '1' "//1=Ativa;2=Cancelada;3=Bloqueada
			EndIf		
			cSql += " AND BD5_FASE IN ('3','4') "		
			cSql += " AND BD5_TIPGUI = '04' "// Reembolso
			cSql += " AND BD5.D_E_L_E_T_ = ' ' "

			cSql += " INNER JOIN " + RetSqlName("BD6") + " BD6 "
			cSql += " ON BD6_FILIAL = '" + xFilial("BD6") + "' "
			cSql += " AND BD6_CODOPE = BD5_CODOPE "
			cSql += " AND BD6_CODLDP = BD5_CODLDP "
			cSql += " AND BD6_CODPEG = BD5_CODPEG "
			cSql += " AND BD6_NUMERO = BD5_NUMERO "
			cSql += " AND BD6_ORIMOV = BD5_ORIMOV "
			cSql += " AND BD6.D_E_L_E_T_ = ' ' "

			cSql += " INNER JOIN " + RetSqlName("BD7") + " BD7 "
			cSql += " ON BD7_FILIAL = '" + xFilial("BD7") + "' "
			cSql += " AND BD7_CODOPE = BD6_CODOPE "
			cSql += " AND BD7_CODLDP = BD6_CODLDP "
			cSql += " AND BD7_CODPEG = BD6_CODPEG "
			cSql += " AND BD7_NUMERO = BD6_NUMERO "
			cSql += " AND BD7_ORIMOV = BD6_ORIMOV "
			cSql += " AND BD7_SEQUEN = BD6_SEQUEN "
			cSql += " AND BD7_BLOPAG <> '1' "
			cSql += " AND BD7_VLRPAG > 0 "
			cSql += " AND BD7.D_E_L_E_T_ = ' ' "

			cSql += " INNER JOIN " + RetSqlName("BR8") + " BR8 "
			cSql += " ON BR8.BR8_FILIAL = '" + xFilial("BR8") + "' "
			cSql += " AND BR8.BR8_CODPAD = BD6.BD6_CODPAD "
			cSql += " AND BR8.BR8_CODPSA = BD6.BD6_CODPRO "
			cSql += " AND BR8.D_E_L_E_T_ = ' ' "

			//B44_FILIAL+B44_CODPEG+B44_NUMGUI                                                                                                                                
			cSql += " INNER  JOIN " + RetSqlName("B44") + " B44 "
			cSql += " ON B44.B44_FILIAL = '" + xFilial("B44") + "' "
			cSql += " AND B44.B44_CODPEG = BD6.BD6_CODPEG "
			cSql += " AND B44.B44_NUMGUI = BD6.BD6_NUMERO "
			If B44->(FieldPos('B44_DTLBFN')) > 0 //CAMPO SOMENTE DA V12
				cSql += " AND B44.B44_DTLBFN BETWEEN '" + __aRet[ 2 ] + __aRet[ 3 ] + "01' AND '" + __aRet[ 2 ] + __aRet[ 3 ] + "31' "
			Else				
				cSql += " AND B44.B44_DTDIGI BETWEEN '" + __aRet[ 2 ] + __aRet[ 3 ] + "01' AND '" + __aRet[ 2 ] + __aRet[ 3 ] + "31' "	
			EndIf
			cSql += " AND B44.B44_PREFIX <> ' ' "
			cSql += " AND B44.B44_NUM <> ' ' "	
			cSql += " AND B44_STATUS = '2' "	
			cSql += " AND B44.D_E_L_E_T_ = ' ' "

			If lOdonto
				cSql += " LEFT OUTER JOIN " + RetSqlName("B04") + " B04 "
				cSql += " ON B04.B04_FILIAL  = '" + xFilial("B04") + "' "
				cSql += " AND B04.B04_CODIGO = BD6.BD6_DENREG "
				cSql += " AND B04.D_E_L_E_T_ = ' ' "
			EndIf

			cSql += " WHERE BA0_FILIAL = '" + xFilial("BA0") + "' "
			cSql += " AND BA0_CODIDE || BA0_CODINT  = '" + __aRet[ 1 ] + "' "
			cSql += " AND BA0.D_E_L_E_T_ = ' ' "

			cSql += " ORDER BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO "

		EndIf
		//==============================================================
		// FIM Reembolso com MV_STATISS ATIVO
		//==============================================================	

	Else	
		nOpcao := 2
		cSql := " SELECT "
		 //--< DADOS DO PROTOCOLO >--- 
		cSql += " BCI_DATREC, "	
		//--< DADOS DA GUIA >--- 
		cSql += " BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_TIPGUI, BE4.BE4_TIPADM, BE4.BE4_TIPPRE, BE4.BE4_NUMIMP, BD6_SEQIMP, BD6_TPGRV, BE4.BE4_DTFIMF, BE4.BE4_DIASIN, BE4.BE4_DIASPR, "
		cSql += " BD6_VLRAPR, BD7_VLRMAN, BE4.BE4_DTPAGT, BE4.BE4_DTALTA, BE4.BE4_CODOPE, BE4.BE4_ANOINT, BE4.BE4_MESINT, BE4.BE4_NUMINT, BE4.BE4_GRPINT, BE4.BE4_REGINT, BE4.BE4_CIDREA, "
		cSql += " BE4.BE4_CID, BE4.BE4_TIPALT, BE4.BE4_ATERNA, BE4.BE4_NRDCNV, BE4.BE4_NRDCOB, BE4.BE4_TIPFAT, BE4.BE4_INDACI, BE4.BE4_PRVINT, BD7_MOTBLO, BE4.BE4_CODPEG, BE4.BE4_CODLDP, "
		cSql += " BE4.BE4_NUMERO, BE4.BE4_GUIINT, BE4.BE4_GUESTO, BE4.BE4_ESTORI, BE4.BE4_LOTMOE, BE4.BE4_LOTMOP, BE4.BE4_LOTMOF, BE4.R_E_C_N_O_ REG, BD6_OPEORI, BD6_VLRPAG, BD6_VLRGLO, BD6_BLOCPA, "	
		//--< DADOS DA SOLICITACAO >--- 
		cSql += " BE4.BE4_DTDIGI DTSOLINT, "	
		//--< DADOS DA REDE DE ATENDIMENTO >--- 
		cSql += " BD6_CODRDA, BE4.BE4_CODLOC, BE4.BE4_LOCAL, BE4.BE4_CODESP, BD7_CODESP, BAU_MUN, BAU_OBRPTO, BAU_CODIGO, BAU_TIPPRE, BAU_CNES, "	
		//--< DADOS DO BENEFICIARIO >--- 
		cSql += " BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO, "	
		//--< DADOS DO PROCEDIMENTO >--- 
		cSql += " BD6_CODPRO, BD6_QTDPRO, BD6_DATPRO, BR8_TPPROC, BD7_VLRAPR, BD6_DENREG, BD6_FADENT, BD6_CODPAD, BD6_CODTAB, BE4.BE4_DTINIF,"
		cSql += " BE4.BE4_DATPRO, BD6_SEQUEN, BR8_TIPDIA, BR8_CODPSA, BR8_CODPAD, BD7_DATPRO, " + Iif(lOdonto,"B04_TIPO,","") +  " BR8_ODONTO, "	
		//--< VALORES DE COPARTICIPACAO >--- 
		cSql += " BD6_VLRPF, BD6_VLRTPF, BD7_VLRTPF, "	
		//--< VALORES DE PAGAMENTO >--- 
		cSql += " BD7_VLRPAG, BD7_CODRDA, BD6_NFE, BD7_LIBERA, BD7_FASE, BD7_SITUAC, BD7_BLOPAG, BD7_PERCEN, BD7_OPELOT, BD7_NUMLOT,"	
		//--< VALORES DE GLOSA >--- 
		cSql += " BD7_VLRGLO " + Iif(lDTHRLB,",BCI_DTHRLB","")

		cSql += " FROM " + RetSqlName("BA0") + " BA0 "

		//TIPOS DE GUIA 
		cSql += " INNER JOIN " + RetSqlName("BCL") + " BCL "
		cSql += " ON BCL_FILIAL = '" + xFilial("BCL") + "' "
		cSql += " AND BCL_CODOPE =  BA0_CODIDE || BA0_CODINT "
		cSql += " AND BCL.D_E_L_E_T_ = ' '  "

		//LOCAIS DE ATENDIMENTO 
		cSql += " INNER JOIN " + RetSqlName("BCG") + " BCG "
		cSql += " ON BCG_FILIAL = '" + xFilial("BCG") + "' "
		cSql += " AND BCG_CODOPE = BCL_CODOPE "
		cSql += " AND BCG.D_E_L_E_T_ = ' '  "

		//RDAs DA OPERADORA "
		cSql += " INNER JOIN " + RetSqlName("BAW") + " BAW "
		cSql += " ON BAW_FILIAL = '" + xFilial("BAW") + "' "
		cSql += " AND BAW_CODINT = BCL_CODOPE "
		cSql += " AND BAW.D_E_L_E_T_ = ' '  "

		//RDA "
		cSql += " INNER JOIN " + RetSqlName("BAU") + " BAU "
		cSql += " ON BAU_FILIAL = '" + xFilial("BAU") + "' "

		cSql += " AND BAU_CODIGO = BAW_CODIGO "
		cSql += " AND BAU.D_E_L_E_T_ = ' '  "

		//PROTOCOLOS (indice F - BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODRDA+BCI_TIPGUI+DTOS(BCI_DTDIGI) ) "
		cSql += " INNER JOIN " + RetSqlName("BCI") + " BCI "
		cSql += " ON BCI_FILIAL = '" + xFilial("BCI") + "' "

		cSql += " AND BCI_CODPEG = '" + aGuias[nX][4] + "' " 

		cSql += " AND BCI_CODOPE = BCL_CODOPE "
		cSql += " AND BCI_CODLDP = BCG_CODLDP " 
		cSql += " AND BCI_CODRDA = BAU_CODIGO "
		cSql += " AND BCI_TIPGUI = BCL_TIPGUI "
		cSql += " AND BCI.D_E_L_E_T_ = ' '  "

		//Resumo, Honoario e SADT "
		cSql += " INNER JOIN " + RetSqlName("BE4") + " BE4 "
		cSql += " ON BE4.BE4_FILIAL = '" + xFilial("BE4") + "' "
		cSql += " AND BE4_CODOPE = '" + aGuias[nX][2] + "'"
		cSql += " AND BE4_CODLDP = '" + aGuias[nX][3] + "'"
		cSql += " AND BE4_CODPEG = '" + aGuias[nX][4] + "'"
		cSql += " AND BE4_NUMERO = '" + aGuias[nX][5] + "'"
		If cSituac == "1"
			cSql += " AND BE4.BE4_SITUAC <> '2' " //1=Ativa;2=Cancelada;3=Bloqueada "
		Else
			cSql += " AND BE4.BE4_SITUAC = '1' " //1=Ativa;2=Cancelada;3=Bloqueada "
		EndIf
		If lDTHRLB
			cSql += " AND BE4.BE4_FASE = '4' "
		Else	
			cSql += " AND BE4.BE4_FASE IN ('3','4') "
		EndIf
		cSql += " AND BE4.D_E_L_E_T_ = ' '  "

		cSql += " INNER JOIN " + RetSqlName("BD6") + " BD6 "
		cSql += " ON BD6_FILIAL = '" + xFilial("BD6") + "' "
		cSql += " AND BD6_CODOPE = BE4.BE4_CODOPE "
		cSql += " AND BD6_CODLDP = BE4.BE4_CODLDP "
		cSql += " AND BD6_CODPEG = BE4.BE4_CODPEG "
		cSql += " AND BD6_NUMERO = BE4.BE4_NUMERO "
		cSql += " AND BD6_ORIMOV = BE4.BE4_ORIMOV "
		cSql += " AND BD6.D_E_L_E_T_ = ' '  "

		cSql += " INNER JOIN " + RetSqlName("BD7") + " BD7 "
		cSql += " ON BD7_FILIAL = '" + xFilial("BD7") + "' "
		cSql += " AND BD7_CODOPE = BD6_CODOPE "
		cSql += " AND BD7_CODLDP = BD6_CODLDP "
		cSql += " AND BD7_CODPEG = BD6_CODPEG "
		cSql += " AND BD7_NUMERO = BD6_NUMERO "
		cSql += " AND BD7_ORIMOV = BD6_ORIMOV "
		cSql += " AND BD7_SEQUEN = BD6_SEQUEN "
		cSql += " AND BD7_BLOPAG <> '1' "
		cSql += " AND BD7_VLRPAG > 0 "
		cSql += " AND BD7.D_E_L_E_T_ = ' '  "

		cSql += " INNER JOIN " + RetSqlName("BR8") + " BR8 "
		cSql += " ON BR8.BR8_FILIAL = '" + xFilial("BR8") + "' "
		cSql += " AND BR8.BR8_CODPAD = BD6.BD6_CODPAD "
		cSql += " AND BR8.BR8_CODPSA = BD6.BD6_CODPRO "
		cSql += " AND BR8.D_E_L_E_T_ = ' '  "

		If lOdonto
			cSql += " LEFT OUTER JOIN " + RetSqlName("B04") + " B04 "
			cSql += " ON B04.B04_FILIAL  = '" + xFilial("B04") + "' "
			cSql += " AND B04.B04_CODIGO = BD6.BD6_DENREG "
			cSql += " AND B04.D_E_L_E_T_ = ' '  "
		EndIf

		cSql += " WHERE BA0_FILIAL = '" + xFilial("BA0") + "' "
		cSql += " AND BA0_CODIDE || BA0_CODINT  = '" + __aRet[ 1 ] + "' "
		cSql += " AND BA0.D_E_L_E_T_ = ' '  "

		cSql += "ORDER BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO "
	EndIf

	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TrbReenv",.F.,.T.)

	processaDados( "TrbReenv",lEnd,nOpcao,aLote,.F.,0,nTpProcess,,cLote,.T.,aGuias[nX][6]+aGuias[nX][7])

	semafControl( cLockFile, .T., nHdl )

	TrbReenv->(dbCloseArea())
Next

Return	

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PegaDataProc
Retorna a data de 1 - procesamento, 2- data de pagamento

@param		nCampo		1-Data de Processamento; 2-Data de Pagamento
@param		cTipGui		Tipo de guia - BD6_TIPGUI
@param		cRecno		Recno do cabecalho da guia
@param		cOpeLot		Operadora do lote de pagamento
@param		cNumLot 	Numero do lote de pagamento
@param		cCodRDA		Codigo da rede de atendimento
@author	timoteo.bega
@since		13/04/2017
/*/
//------------------------------------------------------------------------------------------
Static Function PegaDataProc(nTpDtProc,cTipGui,cRecno,cOpeLot,cNumLot,cCodRDA,lDTHRLB)
Local cData			:= ""
Local cSql			:= ""
Local cAliSql		:= GetNextAlias()
Default nTpDtProc	:= 1
Default cTipGui	:= ""
Default cRecno	:= 0
Default cOpeLot	:= ""
Default cNumLot	:= ""
Default cCodRDA	:= ""
Default lDTHRLB := .F.

If nTpDtProc == 2 .Or. lDTHRLB

	/* PAGAMENTO VIA FINANCEIRO */
	cSql := "SELECT E2_VALOR, E2_SALDO, E2_EMISSAO, E2_VENCTO, E2_BAIXA FROM " + RetSqlName("SE2") + " WHERE E2_FILIAL = '" + xFilial("SE2") + "' AND E2_PLOPELT = '" + cOpeLot + "' AND E2_PLLOTE = '" + cNumLot + "' AND E2_CODRDA = '" + cCodRDA + "' AND D_E_L_E_T_ = ' '" 

	If PLSM270QRY(cSql,cAliSql) .And. !Empty((cAliSql)->E2_BAIXA)
		cData := (cAliSql)->E2_BAIXA
	EndIf
	
	(cAliSql)->(dbCloseArea())

	/* PAGAMENTO VIA PEDIDO DE COMPRA */
	If Empty(cData)
		cAliSql	:= GetNextAlias()
		cSql := "SELECT D1_FILIAL, D1_DOC, D1_FORNECE, D1_LOJA, D1_DTDIGIT, C7_NUM, C7_PLOPELT, C7_LOTPLS, C7_CODRDA "
		cSql += "FROM " + RetSqlName("SC7") + " SC7 INNER JOIN " + RetSqlName("SD1") + " SD1 ON "
		cSql += "SD1.D1_FILIAL = SC7.C7_FILIAL AND SD1.D1_PEDIDO = SC7.C7_NUM AND SD1.D1_ITEMPC = SC7.C7_ITEM AND SD1.D_E_L_E_T_ = ' ' " 
		cSql += "WHERE SC7.C7_FILIAL = '" + xFilial("SC7") + "' AND SC7.C7_LOTPLS = '" + cNumLot + "' AND SC7.C7_CODRDA = '" + cCodRDA + "' AND SC7.C7_PLOPELT = '"  + cOpeLot + "' AND  SC7.D_E_L_E_T_ = ' '"
		If PLSM270QRY(cSql,cAliSql)//TODO revisar indice utilizado 
			cSql := "SELECT E2_VALOR, E2_SALDO, E2_EMISSAO, E2_VENCTO, E2_BAIXA FROM " + RetSqlName("SE2") + " WHERE E2_FILIAL = '" + xFilial("SE2") + "' "
			cSql += "AND E2_FILORIG = '" + (cAliSql)->D1_FILIAL + "' AND E2_NUM = '" + (cAliSql)->D1_DOC + "' AND E2_FORNECE = '" + (cAliSql)->D1_FORNECE + "' "
			cSql += "AND E2_LOJA = '" + (cAliSql)->D1_LOJA + "' AND E2_EMIS1 = '" + (cAliSql)->D1_DTDIGIT + "' AND D_E_L_E_T_ = ' '"
			cAliSq2	:= GetNextAlias()
			If PLSM270QRY(cSql,cAliSq2) .And. !Empty((cAliSq2)->E2_BAIXA)
				cData := (cAliSq2)->E2_BAIXA
			EndIf 
			(cAliSq2)->(dbCloseArea())
		EndIf
		(cAliSql)->(dbCloseArea())
	EndIf                     

EndIf               

Return STOD(cData)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSM270QRY
Funcao criada para executar o ChangeQuery e abrir a area de trabalho para as querys

@param		cSql		Instrucao sql a ser executada
@param		cAliSql		Nome da area de trabalho a ser criada
@author		timoteo.bega
@since		15/04/2017
/*/
//------------------------------------------------------------------------------------------
Function PLSM270QRY(cSql,cAliSql)
Local lRet	:= .F.

If !Empty(cSql) .And. !Empty(cAliSql)

	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cAliSql,.F.,.T.)
	
	If !(cAliSql)->(Eof())
		lRet := .T.
	EndIf
	
EndIf

Return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PegaDataReemb
Retorna a data de emissao e pagamento do titulo de reembolso

@author		Lucas Nonato
@since		23/04/2017
/*/
//------------------------------------------------------------------------------------------
Static Function PegaDataReemb(nTpDtProc,cAlias)
Local cDatEmissao		:= ""
Local cDatPagt			:= ""

Default nTpDtProc	:= 1
B44->(dbSetOrder(5)) // B44_FILIAL+B44_CODPEG+B44_NUMGUI    
SE2->(dbSetOrder(1)) // E2_FILIAL, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_FORNECE, E2_LOJA, R_E_C_D_E_L_
SE1->(dbSetOrder(1)) // E1_FILIAL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, R_E_C_D_E_L_	
If nTpDtProc == 2		
	If B44->(MsSeek(xFilial("B44") + (cAlias)->(BD6_CODPEG + BD6_NUMERO))) .And. SE2->(MsSeek(xFilial("SE2") + B44->(B44_PREFIX + B44_NUM  )))
		cDatEmissao := SE2->E2_EMISSAO		 
		cDatPagt 	:= SE2->E2_BAIXA		
	EndIf
Else
	If B44->(MsSeek(xFilial("B44") + (cAlias)->(BD6_CODPEG + BD6_NUMERO))) 
		cDatEmissao := B44->B44_DTDIGI
		If SE2->(MsSeek(xFilial("SE2") + B44->(B44_PREFIX + B44_NUM  )))
			cDatPagt 	:= SE2->E2_EMISSAO	
		// Caso não achou na SE2, procuro na SE1 pois pode ter abatido o valor no titulo de cobrança da mensalidade	
		ElseIf SE1->(MsSeek(xFilial("SE1") + B44->(B44_PREFIX + B44_NUM  )))
			cDatPagt 	:= SE1->E1_EMISSAO				
		EndIf
	EndIf	
EndIf   

Return {cDatEmissao,cDatPagt}


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} reprocMon
Reprocessa um lote criticado pelo sistema

@author    Lucas Nonato
@version   1.xx
@since     25/04/2017

/*/
//------------------------------------------------------------------------------------------
Static Function reprocMon()
Local lEnd := .F.
Private oProcess

__nTotalGuiasLote	:= 0
If B4N->(FieldPos("B4N_DIAUTI")) <= 0		
	Aviso( "Atenção","Para a execução da rotina, é necessária a criação do(s) campo(s): B4N_DIAUTI",{ "Ok" }, 2 )
	Return	
EndIf

oProcess := msNewProcess():New( { | lEnd | PLSM270REP( @lEnd ) } , "Reprocessando" , "Aguarde..." , .F. )
oProcess:Activate()

return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSM270REP
Reprocessa um lote criticado pelo sistema

@author    Lucas Nonato
@version   1.xx
@since     25/04/2017

/*/
//------------------------------------------------------------------------------------------
Function PLSM270REP( lEnd )
Local aLckFiles := getFiles(.T.)
Local nOpcao	:= 1
Local aLote	    := {}
Local aCampos	:= {}
Local aAlias 	:= {"B4U","B4P","B4O","B4N"}
Local cSql		:= ""
Local cLote		:= ""
Local cini		:= time()
Local cfim		
Local cLotGrv   := ""
Local aGuias	:= {}
Local nY		:= 1
Local nX		:= 1
Local nThreads	:= 1
Local nRep   	:= 0

If B4M->B4M_STATUS <> '2'
	Alert("Lote não criticado pelo sistema.")
	Return .F.
EndIf

//Busca lote com guias criticadas
cSql += " SELECT B4N_TPEVAT,B4N_NMGOPE,B4N_CODOPE,B4N_CODLDP,B4N_CODPEG,B4N_NUMERO,B4N_CMPLOT,B4N_NUMLOT,B4N_SUSEP,B4N_CODRDA   " 
cSql += " FROM " + RetSqlName('B4N') + " B4N "
cSql += " WHERE B4N_FILIAL =  '" + xFilial('B4N') + "' " 
cSql += " AND B4N_SUSEP  = '" + B4M->B4M_SUSEP + "' "
cSql += " AND B4N_CMPLOT = '" + B4M->B4M_CMPLOT + "' "
cSql += " AND B4N_NUMLOT = '" + B4M->B4M_NUMLOT + "' "
cSql += " AND B4N_STATUS <> '1' "
cSql += " AND B4N.D_E_L_E_T_ = ' ' "


cSql := ChangeQuery(cSql)

If GetNewPar("MV_PMONLOG",.F.)
	PlsPtuLog("-----------------------------------------------", "Monit.log")
	PlsPtuLog("reprocMon", "Monit.log")    
	PlsPtuLog(cSql, "Monit.log")
	PlsPtuLog("-----------------------------------------------", "Monit.log")
EndIf

If Select("TrbRp") > 0
	TrbR->(dbCloseArea())
EndIf

dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TrbRp",.F.,.T.)

If TrbRp->(Eof())
	Alert("Não foram encontrados registros para a competencia selecionada.")
	TrbRp->(dbCloseArea())
	Return
EndIf

While !TrbRp->(Eof())
	If nThreads > THREADSLOCK
		nThreads := 1
	EndIf
	
	// Por questões de performance vou quebrar o array aGuias dinamicamente pela quantidade de threads parametrizada
	If Len(aGuias) < nThreads
		aAdd(aGuias,{})
	EndIf

	aAdd(aGuias[nThreads],{TrbRp->B4N_TPEVAT,TrbRp->B4N_CODOPE,TrbRp->B4N_CODLDP,TrbRp->B4N_CODPEG,TrbRp->B4N_NUMERO,TrbRp->B4N_CMPLOT,TrbRp->B4N_NUMLOT})
	nThreads++
	nRep++
	 If Len(aLote) == 0
    	cLote := TrbRp->B4N_NUMLOT
    	aAdd(aLote, TrbRp->B4N_NUMLOT) // cNumLote,cCompet,cSusep
    	aAdd(aLote, TrbRp->B4N_CMPLOT)
    	aAdd(aLote, TrbRp->B4N_SUSEP)
    	cLotGrv += "[" + aLote[2] + "] " + aLote[1]
    		
		//Vou ajustar o array de perguntas para o padrao da rotina
		aAdd(/*01*/__aRet,TrbRp->B4N_CODOPE)	//Operadora
		aAdd(/*02*/__aRet,SubStr(TrbRp->B4N_CMPLOT,1,4))	//Ano Competência
		aAdd(/*03*/__aRet,SubStr(TrbRp->B4N_CMPLOT,5,2))	//Mês Competência
		aAdd(/*04*/__aRet,TrbRp->B4N_NUMLOT)//Lote De
		aAdd(/*05*/__aRet,TrbRp->B4N_NUMLOT)//Lote Ate		
		aAdd(/*06*/__aRet,"")//Local de Digitação
		aAdd(/*07*/__aRet,"")//Protocolo De
		aAdd(/*08*/__aRet,"")//Protocolo Ate
		aAdd(/*09*/__aRet,"2")//Considera Guias Estornadas -> 2-Nao
		aAdd(/*10*/__aRet,"2")//Gerar como exclusao -> 2-Nao
		aAdd(/*11*/__aRet,"2")//Somente Us.Inf.ANS -> 2-Nao
		aAdd(/*12*/__aRet,"0")//Qtd. Dias Retroativo
    	aAdd(/*13*/__aRet,"1")//Cons Data de Process
    	aAdd(/*14*/__aRet,"1")//Tipo de envio
		aAdd(/*15*/__aRet,"1")//Situacao da guia
    EndIf
	
	//Exclui guia
	PLSM270DEL(aAlias, TrbRp->B4N_SUSEP+TrbRp->B4N_CMPLOT+TrbRp->B4N_NUMLOT+TrbRp->B4N_NMGOPE, .T.,TrbRp->B4N_NMGOPE ) 
	
	TrbRp->(dbSkip())
EndDo

oProcess:SetRegua1( 1 ) //Alimenta a primeira barra de progresso
For nY := 1 to len(aGuias)   
    
	oProcess:IncRegua1( "Processando Lote: [" + aLote[2] + "] " + cLote  ) 
    oProcess:SetRegua2( len(aGuias) ) //Alimenta a segunda barra de progresso      

	For nX := 1 to len(aLckFiles)
        
        if( lEnd )
			alert( 'Execução cancelada pelo usuário.' )
			exit
		endIf
          
		nHdl := semafControl( aLckFiles[nX] )
           
		If ( nHdl >= 0 .Or. THREADSLOCK == 1)
            
            oProcess:IncRegua2("Lendo PEG: " +  aGuias[nY][1][4]  )	                               
			openExecuteProc( nHdl, aLckFiles[nX], "", cLote, @lEnd, aLote, nOpcao, 3, aGuias[nY])                     
			sleep(1000)
			exit                                               
		Else
                           
			If ( nX == len(aLckFiles) )
				nX := 0
			EndIf
                           
		EndIf     

		sleep(1000)
	Next nX

Next nY

TrbRp->(dbCloseArea())

EsperaCab(aLckFiles,1)

If !excLotAlt(aLote)
	PLVLDMON( aLote )
	cfim := time()
	Aviso( "Resumo","Lote(s) reprocessado: " + CRLF + cLotGrv + CRLF + cValToChar(nRep) + " Guia(s) Reprocessada(s)" + CRLF + 'Inicio: ' + cvaltochar( cini ) + "  -  " + 'Fim: ' + cvaltochar( cfim ) ,{ "Ok" }, 2 )
	B4P->( dbSetOrder( 1 ) ) // B4P_FILIAL + B4P_SUSEP + B4P_CMPLOT + B4P_NUMLOT + B4P_NMGOPE + B4P_CODPAD + B4P_CODPRO + B4P_CDCMER
	If( B4P->( dbSeek( xFilial( "B4P" ) + B4M->B4M_SUSEP + B4M->B4M_CMPLOT + B4M->B4M_NUMLOT ) ) )
		cStatus := "2" // Processado (criticado)
	Else
		cStatus := "1" // Processado (sem Criticas)
	EndIf

	aCampos := { }
	aAdd( aCampos,{ "B4M_FILIAL"	,xFilial( "B4M" ) } )	// filial
	aAdd( aCampos,{ "B4M_SUSEP"		,B4M->B4M_SUSEP } )		// operadora
	aAdd( aCampos,{ "B4M_CMPLOT"	,B4M->B4M_CMPLOT } )	// competencia lote
	aAdd( aCampos,{ "B4M_NUMLOT"	,B4M->B4M_NUMLOT } )	// numero de lote
	aAdd( aCampos,{ "B4M_STATUS"	,cStatus } )			// status
	gravaMonit( 4,aCampos,'MODEL_B4M','PLSM270' )
	delClassInf()
EndIf

cfim := time()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} verQtdLote
Verifica se o lote tem realmente a quantidade de guias parametrizada.

@author  Lucas Nonato
@version P11
@since   27/04/2017
/*/
//-------------------------------------------------------------------
Static Function verQtdLote(aLote)

Local cSql 		:= ""
Local nQtd		:= 0

cSql += " SELECT "
cSql += "  COUNT(*) AS QTD"
cSql += " FROM " + RetSqlName("B4N") +  " B4N " 
cSql += " WHERE B4N_FILIAL =  '" + xFilial('B4N') + "' " 
cSql += " AND B4N_SUSEP  = '" + aLote[3] + "' "
cSql += " AND B4N_CMPLOT = '" + aLote[2] + "' "	
cSql += " AND B4N_NUMLOT = '" + aLote[1] + "' "
cSql += " AND D_E_L_E_T_ = ' ' "

cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TrbQtd",.F.,.T.)

nQtd := TrbQtd->QTD

TrbQtd->(dbCloseArea())
Return nQtd

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PROVLRPREE
Consulta os contratos preestabelecidos cadastrados e chama a gravacao da B8Q

@author    timoteo.bega
@since     04/05/2017
/*/
//------------------------------------------------------------------------------------------
Static Function PROVLRPREE()
Local aLote			:= {}
Local cCompet		:= allTrim( __aRet[ 2 ] + __aRet[ 3 ] )
Local cCodInt		:= allTrim( __aRet[ 1 ] )
Local cRdaDe		:= allTrim( __aRet[ 4 ] )
Local cRdaAte		:= allTrim( __aRet[ 5 ] )
Local cNumLot		:= ""
Local cSql			:= ""
Local cAliSql		:= GetNextAlias()
Local cSusep		:= ""

If procLote( aLote,1, cCompet, 4 )
	cNumLot := aLote[1]
EndIf

cSql := "SELECT BAU_CNES, BAU_MUN, BAU_CPFCGC, B8O_IDCOPR, B8O_VLRCON, B8O_VIGINI, B8O_VIGFIM, BAU_NREDUZ FROM " + RetSqlName("B8O") + " B8O INNER JOIN " + RetSqlName("BAW") + " BAW ON "
cSql += "BAW_FILIAL = '" + xFilial("BAW") + "' AND BAW_CODINT = '" + cCodInt + "' AND BAW_CODIGO = B8O_CODRDA AND BAW.D_E_L_E_T_ = ' ' "
cSql += "INNER JOIN " + RetSqlName("BAU") + " BAU ON BAU_FILIAL = '" + xFilial('BAU') + "' AND BAU_CODIGO BETWEEN '" + cRdaDe + "' AND '" + cRdaAte + "' AND BAU.D_E_L_E_T_ = ' ' WHERE "
cSql += "B8O_FILIAL = '" + xFilial('B8O') + "' AND B8O_CODINT = BAW_CODINT AND B8O_CODRDA = BAU_CODIGO "
cSql += "AND B8O_VIGINI <= '" + cCompet + "31' AND (B8O_VIGFIM <= '" + cCompet + "31' OR B8O_VIGFIM = ' ') AND B8O.D_E_L_E_T_ = ' '"

If PLSM270QRY(cSql,cAliSql)

	If BA0->(dbSeek(xFilial("BA0")+cCodInt))
		cSusep := BA0->BA0_SUSEP 
	EndIf
	
	cIdePre := Iif(Len(AllTrim((cAliSql)->BAU_CPFCGC))==14,"1","2")
	
	While !(cAliSql)->(Eof())

		PLSM270B8Q(cAliSql,cSusep,cCompet,cNumLot)
		(cAliSql)->(dbSkip())

	EndDo

	MsgInfo("Processamento de contratos concluido com sucesso!")

Else
	MsgInfo("Nenhum contrato encontrado para ser processado!")
EndIf

Return
/**/
