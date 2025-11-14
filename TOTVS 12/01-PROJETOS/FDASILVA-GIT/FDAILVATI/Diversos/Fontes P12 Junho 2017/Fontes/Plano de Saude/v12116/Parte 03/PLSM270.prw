// #########################################################################################
// Projeto: Monitoramento TISS
// Modulo : Plano de Saude - SIGAPLS
// Fonte  : PLSM270
// ---------+-------------------+-----------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+-----------------------------------------------------------
// 11/08/16 | Jonatas Almeida	| Monitoramento TISS
// ---------+-------------------+-----------------------------------------------------------
#DEFINE CRLF chr( 13 ) + chr( 10 )
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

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
	
	/*** CORES DISPONIVEIS PARA LEGENDA ***
	GREEN	- Para a cor Verde
	RED		- Para a cor Vermelha
	YELLOW	- Para a cor Amarela
	ORANGE	- Para a cor Laranja
	BLUE	- Para a cor Azul
	GRAY	- Para a cor Cinza
	BROWN	- Para a cor Marrom
	BLACK	- Para a cor Preta
	PINK	- Para a cor Rosa
	WHITE	- Para a cor Branca*/
	
	oBrwPrinc:addLegend( "B4M_STATUS == '1'", "WHITE",	"Processado (sem críticas)" )
	oBrwPrinc:addLegend( "B4M_STATUS == '2'", "PINK",	"Processado (criticado)" )
	oBrwPrinc:addLegend( "B4M_STATUS == '3'", "BROWN",	"Arq. envio (sem críticas)" )
	oBrwPrinc:addLegend( "B4M_STATUS == '4'", "BLACK",	"Arq. envio (criticado)" )
	
	//oBrwPrinc:addLegend( "B4M_STATUS == '4'", "GREEN",	"Enviado" )
	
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
	ADD OPTION aRotina Title 'Excluir'				Action 'staticCall( PLSM270,PLSM270DEL )'	OPERATION MODEL_OPERATION_DELETE ACCESS 0	
	ADD OPTION aRotina Title 'Reenvio Guias Criticadas' Action 'staticCall( PLSM270,envCritANS )'	OPERATION MODEL_OPERATION_INSERT ACCESS 0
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
	
	local aCoors	:= FWGetDialogSize( oMainWnd )
	local aSize		:= {}
	local aObjects	:= {}
	local aInfo		:= {}
	local aPosObj	:= {}
	
	local cAliasB4N	:= getNextAlias()
	local cAliasB4O	:= getNextAlias()
	local cAliasB4P	:= getNextAlias()
	
	local lOpenB4N	:= .F.
	local lOpenB4O	:= .F.
	local lOpenB4P	:= .F.

	local aColB4N	:= {}
	local aColB4O	:= {}
	local aColB4P	:= {}
	
	private oDlgSec
	
	DEFINE MSDIALOG oDlgSec TITLE ".:: Monitoramento TISS - Arquivos ::." FROM aCoors[ 1 ], aCoors[ 2 ] TO aCoors[ 3 ], aCoors[ 4 ] PIXEL
	
	//--< Define tamanho das abas superiores >---
	aSize := msAdvSize()
	
	aadd( aObjects,{ 100,100,.T.,.T. } )
	
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := msObjSize( aInfo,aObjects,.T. )

	//--< Cria as abas superiores >---
	aTFolder := { 'Guias','Qualidade' }
	oTFolder := TFolder():New( 0,0,aTFolder,,oPnlUpGuia,,,,.T.,,aPosObj[ 1 ][ 4 ],aPosObj[ 1 ][ 3 ] )

	//--< *** GUIAS *** >-------------------------------------------------------------------------------------------------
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
	oBrwUpGuia:SetMenuDef( '' )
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
		{ "B4P_SUSEP","B4N_SUSEP"	},;
		{ "B4P_NUMLOT","B4N_NUMLOT"	},;
		{ "B4P_CMPLOT","B4N_CMPLOT"	},;		
		{ "B4P_NMGOPE","B4N_NMGOPE"	} } )
	oReGuiaB4P:Activate()

	//--< *** QUALIDADE *** >-------------------------------------------------------------------------------------------------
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
	
	//oDlgSec:bInit := {|| EnchoiceBar(oDlgSec, {||oDlgSec:End()}, {||oDlgSec:End()},,)}
	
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
local cTexto	:= CRLF + CRLF +;
	"Esta é a opção que irá efetuar a leitura das tabelas de contas médicas do PLS," + CRLF +;
	"processar as informações encontradas para a gravação das tabelas de" + CRLF +;
	"monitoramento com as informações a serem enviadas."
local aOpcoes	:= { "Processar","Cancelar" }
local nTaman	:= 3
local nOpc		:= aviso( cTitulo,cTexto,aOpcoes,nTaman )
local nOpcao	:= 1
local lRet		:= .T.
local nI

Private oProcess

if( nOpc == 1 )
	if( pergEnvio() )
			//--< Cria registro no Monitoramento TISS - B4M >---
			oProcess := msNewProcess():New( { | lEnd | carregaDados( @lEnd ) } , "Processando" , "Aguarde..." , .F. )
			oProcess:Activate()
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
static function pergEnvio()
	local lRet			:= .F.
	
	local aPergs		:= {}
	local aMesRef
	
	local cOperadora	:= space( 04 )
	local cAno			:= space( 04 )
	local cMes			:= space( 02 )
	local cRDADe		:= space( 06 )
	local cRDAAte		:= space( 06 )
	local cProtDe		:= space( 08 )
	local cProtAte		:= space( 08 )
	local cANS			:= "1"
	local cGuiBlq		:= "0"
	
	local nEstorno		:= 2
	local nExclusao		:= 2
	
	aadd( aPergs,{ 1,"Operadora",cOperadora,"@!",'.T.','B39PLS',/*'.T.'*/,40,.T. } )
	aadd( aPergs,{ 1,"Ano Competência",cAno,"@R 9999",'.T.',,/*'.T.'*/,40,.T. } )
	aadd( aPergs,{ 1,"Mês Competência",cMes,"@R 99",'.T.',,/*'.T.'*/,40,.T. } )
	aadd( aPergs,{ 1,"RDA De",cRDADe,"@!",'.T.','BAUPLS',/*'.T.'*/,40,.F. } )
	aadd( aPergs,{ 1,"RDA Até",cRDAAte,"@!",'.T.','BAUPLS',/*'.T.'*/,40,.T. } )
	aadd( aPergs,{ 1,"Protocolo De",cProtDe,"@!",'.T.','BC1PLS',/*'.T.'*/,40,.F. } )
	aadd( aPergs,{ 1,"Protocolo Até",cProtAte,"@!",'.T.','BC1PLS',/*'.T.'*/,40,.T. } )
	aadd( aPergs,{ 2,"Considera Guias Estornadas",nEstorno,{ "1=Sim","2=Nao" },50,/*'.T.'*/,.T. } )
	aadd( aPergs,{ 2,"Gerar como Exclusão",nExclusao,{ "1=Sim","2=Nao" },50,/*'.T.'*/,.T. } )
	aadd( aPergs,{ 2,"Somente Us.Inf.ANS",cANS,{ "1=Sim","2=Nao" },50,/*'.T.'*/,.T. } )
	//aadd( aPergs,{ 2,"Considera guias bloqueadas",cGuiBlq,{ "1=Sim","2=Nao" },50,/*'.T.'*/,.T. } )
	
	if( paramBox( aPergs,"Parâmetros - Processa arquivo de envio ANS",__aRet,/*bOK*/,/*aButtons*/,/*lCentered*/,/*nPosX*/,/*nPosy*/,/*oDlgWizard*/,/*cLoad*/'PLSM270',/*lCanSave*/.T.,/*lUserSave*/.T. ) )
		if( validPergEnvio( __aRet ) )
			lRet := .T.
		else
			lRet := pergEnvio()
		endIf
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
static function validPergEnvio( __aRet )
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
		endIf
	next nx
	
	if( !lRet )
		alert( cMsgErro )
	endIf
return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} carregaDados
Permite a manutenção de dados armazenados em .

@author    Jonatas Almeida
@version   1.xx
@since     18/08/2016

@param	   nOpcao: 1-Default SADT, 2-Internacao
/*/
//------------------------------------------------------------------------------------------
static function carregaDados( lEnd )
	
	local cAlias	:= getNextAlias()
	local cSusep    := ""
	local cLotGrv	:= ""
	local nCmpAlt	:= GetNewPar( "MV_PLMONAL", 90)
	local nOpcao	:= 1
	local aLote  	:= {}
	local lEmpty	:= .T.
	local nQtdGui   := 0
	
	BA0->( dbSetOrder( 1 ) )	// BA0_FILIAL, BA0_CODIDE, BA0_CODINT
	BA0->( dbSeek( xFilial( "BA0" ) + allTrim( __aRet[ 1 ] ) ) )
	cSusep := BA0->BA0_SUSEP
	
	For nOpcao := 1 to 6
		
		if( nOpcao == 1 ) //Primeiro processamento da guia BD5_LOTMOP e BD5_LOTMOF vazios
			
			BeginSql Alias cAlias
				
				SELECT
				//--< DADOS DO PROTOCOLO >---
				BCI_DATREC,
				//--< DADOS DA GUIA >---
				BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_TIPGUI, BD5_TPGRV, BD5_TIPADM, BD5_TIPPRE, BD5_NUMIMP, BD6_SEQIMP,
				BD6_TPGRV, BD5_INDACI, BD5_TIPATE, BD5_DTPAGT, BD6_VLRAPR, BD7_VLRMAN, BD5_TIPCON, BD7_MOTBLO, BD5_GUESTO, BD5_ESTORI, BD5_LOTMOE, BD5_LOTMOP,
				BD5_DATSOL, BD5.R_E_C_N_O_ REG, BD6_OPEORI, BD6_VLRPAG, BD6_VLRGLO, BD6_BLOCPA, BD7_PERCEN,
				//--< DADOS DA REDE DE ATENDIMENTO >---
				BD6_CODRDA, BD5_TIPPRE, BD5_CODLOC, BD5_LOCAL, BD5_CODESP, BD7_CODESP, BAU_MUN, BAU_OBRPTO, BAU_CODIGO, BAU_TIPPRE,
				//--< DADOS DO BENEFICIARIO >---
				BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO,
				//--< DADOS DO PROCEDIMENTO >---
				BD6_CODPRO, BD6_QTDPRO, BD6_DATPRO, BR8_TPPROC, BD7_VLRAPR, BD5_DATPRO, BD6_DENREG, BD6_FADENT, BD6_CODPAD, BD6_CODTAB, BD6_QTDAPR,
				BR8_CODPSA, BR8_CODPAD, BD7_DATPRO, B04_TIPO,
				//--< VALORES DE COPARTICIPACAO >---
				BD6_VLRPF, BD6_VLRTPF, BD7_VLRTPF,
				//--< VALORES DE PAGAMENTO >---
				BD7_VLRPAG, BD7_CODRDA, BD6_NFE, BD7_LIBERA, BD7_FASE, BD7_SITUAC, BD7_BLOPAG,BD7_RECSIP,
				//--< VALORES DE GLOSA >---
				BD7_VLRGLO, BD5_DTDIGI
				
				FROM %table:BA0% BA0
				
				//TIPOS DE GUIA
				INNER JOIN %table:BCL% BCL
				ON BCL_FILIAL = %xfilial:BCL%
				AND BCL_CODOPE = BA0_CODIDE+BA0_CODINT
				AND BCL.%notDel%
				
				//LOCAIS DE ATENDIMENTO
				INNER JOIN %table:BCG% BCG
				ON BCG_FILIAL = %xfilial:BCG%
				AND BCG_CODOPE = BCL_CODOPE
				AND BCG.%notDel%
				
				//RDAs DA OPERADORA
				INNER JOIN %table:BAW% BAW
				ON BAW_FILIAL = %xfilial:BAW%
				AND BAW_CODINT = BCL_CODOPE
				AND BAW.%notDel%
				
				//RDA
				INNER JOIN %table:BAU% BAU
				ON BAU_FILIAL = %xfilial:BAU%
				AND BAU_CODIGO BETWEEN %exp:__aRet[ 4 ]% AND %exp:__aRet[ 5 ]% //RDA de ? RDA ate ?
				AND BAU_CODIGO = BAW_CODIGO
				AND BAU.%notDel%
				
				//PROTOCOLOS (indice F - BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODRDA+BCI_TIPGUI+DTOS(BCI_DTDIGI) )
				INNER JOIN %table:BCI% BCI
				ON BCI_FILIAL = %xfilial:BCI%
				AND BCI_CODPEG BETWEEN %exp:__aRet[ 6 ]% AND %exp:__aRet[ 7 ]% //Protocolo de ? Protocolo ate ?
				AND BCI_CODOPE = BCL_CODOPE
				AND BCI_CODLDP = BCG_CODLDP
				AND BCI_CODRDA = BAU_CODIGO
				AND BCI_TIPGUI = BCL_TIPGUI
				AND BCI_DTDIGI BETWEEN %exp:__aRet[ 2 ] + __aRet[ 3 ] + '01'% AND %exp:__aRet[ 2 ] + __aRet[ 3 ] + '31'%
				AND BCI.%notDel%
				
				INNER JOIN %table:BD5% BD5
				ON BD5_FILIAL = %xfilial:BD5%
				AND BD5_CODOPE = BCI_CODOPE
				AND BD5_CODLDP = BCI_CODLDP
				AND BD5_CODPEG = BCI_CODPEG
				AND BD5_CODRDA = BCI_CODRDA
				AND BD5_SITUAC <> '2'//1=Ativa;2=Cancelada;3=Bloqueada
				AND BD5_FASE IN ('3','4')
				AND (BD5_LOTMOP = ' ' AND BD5_LOTMOF = ' ')
				AND BD5_TIPGUI <> '10' // Recurso de Glosa
				AND BD5.%notDel%
				
				INNER JOIN %table:BD6% BD6
				ON BD6_FILIAL = %xfilial:BD6%
				AND BD6_CODOPE = BD5_CODOPE
				AND BD6_CODLDP = BD5_CODLDP
				AND BD6_CODPEG = BD5_CODPEG
				AND BD6_NUMERO = BD5_NUMERO
				AND BD6_ORIMOV = BD5_ORIMOV
				AND BD6.%notDel%
				
				INNER JOIN %table:BD7% BD7
				ON BD7_FILIAL = %xfilial:BD7%
				AND BD7_CODOPE = BD6_CODOPE
				AND BD7_CODLDP = BD6_CODLDP
				AND BD7_CODPEG = BD6_CODPEG
				AND BD7_NUMERO = BD6_NUMERO
				AND BD7_ORIMOV = BD6_ORIMOV
				AND BD7_SEQUEN = BD6_SEQUEN
				AND BD7_BLOPAG <> '1'
				AND BD7_VLRPAG > 0
				AND BD7.%notDel%
				
				INNER JOIN %table:BR8% BR8
				ON BR8.BR8_FILIAL = BD6.BD6_FILIAL
				AND BR8.BR8_CODPAD = BD6.BD6_CODPAD
				AND BR8.BR8_CODPSA = BD6.BD6_CODPRO
				AND BR8.%notDel%
				
				LEFT OUTER JOIN %table:B04% B04
				ON B04.B04_FILIAL = BD6.BD6_FILIAL
				AND B04.B04_CODIGO = BD6.BD6_DENREG
				AND B04.%notDel%
				
				WHERE BA0_FILIAL = %xfilial:BA0%
				AND BA0_CODIDE + BA0_CODINT  = %exp:__aRet[ 1 ]%
				AND BA0.%notDel%
				
				ORDER BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO
				
			EndSQL
			
		elseif nOpcao == 2 //Primeiro processamento da guia BE4_LOTMOP e BE4_LOTMOF vazios
			
			BeginSql Alias cAlias
				
				SELECT
				//--< DADOS DO PROTOCOLO >---
				BCI_DATREC,
				//--< DADOS DA GUIA >---
				BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_TIPGUI, BE4A.BE4_TIPADM, BE4A.BE4_TIPPRE, BE4A.BE4_NUMIMP, BD6_SEQIMP, BD6_TPGRV, BE4A.BE4_DTFIMF,
				BD6_VLRAPR, BD7_VLRMAN, BE4A.BE4_DTDIGI, BE4A.BE4_DTPAGT, BE4A.BE4_DTALTA, BE4A.BE4_CODOPE, BE4A.BE4_ANOINT, BE4A.BE4_MESINT, BE4A.BE4_NUMINT, BE4A.BE4_GRPINT, BE4A.BE4_REGINT, BE4A.BE4_CIDREA,
				BE4A.BE4_CID, BE4A.BE4_TIPALT, BE4A.BE4_ATERNA, BE4A.BE4_NRDCNV, BE4A.BE4_NRDCOB, BE4A.BE4_TIPFAT, BE4A.BE4_INDACI, BE4A.BE4_PRVINT, BD7_MOTBLO, BE4A.BE4_CODPEG, BE4A.BE4_CODLDP,
				BE4A.BE4_NUMERO, BE4A.BE4_GUIINT, BE4A.BE4_GUESTO, BE4A.BE4_ESTORI, BE4A.BE4_LOTMOE, BE4A.BE4_LOTMOP, BE4A.R_E_C_N_O_ REG, BD6_OPEORI, BD6_VLRPAG, BD6_VLRGLO, BD6_BLOCPA,
				//--< DADOS DA SOLICITACAO >---
				BE4B.BE4_DTDIGI DTSOLINT,
				//--< DADOS DA REDE DE ATENDIMENTO >---
				BD6_CODRDA, BE4A.BE4_CODLOC, BE4A.BE4_LOCAL, BE4A.BE4_CODESP, BD7_CODESP, BAU_MUN, BAU_OBRPTO, BAU_CODIGO, BAU_TIPPRE,
				//--< DADOS DO BENEFICIARIO >---
				BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO,
				//--< DADOS DO PROCEDIMENTO >---
				BD6_CODPRO, BD6_QTDPRO, BD6_DATPRO, BR8_TPPROC, BD7_VLRAPR, BD6_DENREG, BD6_FADENT, BD6_CODPAD, BD6_CODTAB, BE4A.BE4_DTINIF, BD6_QTDAPR,
				BE4A.BE4_DATPRO, BD6_SEQUEN, BR8_TIPDIA, BR8_CODPSA, BR8_CODPAD, BD7_DATPRO, B04_TIPO,
				//--< VALORES DE COPARTICIPACAO >---
				BD6_VLRPF, BD6_VLRTPF, BD7_VLRTPF,
				//--< VALORES DE PAGAMENTO >---
				BD7_VLRPAG, BD7_CODRDA, BD6_NFE, BD7_LIBERA, BD7_FASE, BD7_SITUAC, BD7_BLOPAG, BD7_PERCEN,
				//--< VALORES DE GLOSA >---
				BD7_VLRGLO
				
				FROM %table:BA0% BA0
				
				//TIPOS DE GUIA
				INNER JOIN %table:BCL% BCL
				ON BCL_FILIAL = %xfilial:BCL%
				AND BCL_CODOPE = BA0_CODIDE+BA0_CODINT
				AND BCL.%notDel%
				
				//LOCAIS DE ATENDIMENTO
				INNER JOIN %table:BCG% BCG
				ON BCG_FILIAL = %xfilial:BCG%
				AND BCG_CODOPE = BCL_CODOPE
				AND BCG.%notDel%
				
				//RDAs DA OPERADORA
				INNER JOIN %table:BAW% BAW
				ON BAW_FILIAL = %xfilial:BAW%
				AND BAW_CODINT = BCL_CODOPE
				AND BAW.%notDel%
				
				//RDA
				INNER JOIN %table:BAU% BAU
				ON BAU_FILIAL = %xfilial:BAU%
				AND BAU_CODIGO BETWEEN %exp:__aRet[ 4 ]% AND %exp:__aRet[ 5 ]% //RDA de ? RDA ate ?
				AND BAU_CODIGO = BAW_CODIGO
				AND BAU.%notDel%
				
				//PROTOCOLOS (indice F - BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODRDA+BCI_TIPGUI+DTOS(BCI_DTDIGI) )
				INNER JOIN %table:BCI% BCI
				ON BCI_FILIAL = %xfilial:BCI%
				AND BCI_CODPEG BETWEEN %exp:__aRet[ 6 ]% AND %exp:__aRet[ 7 ]% //Protocolo de ? Protocolo ate ?
				AND BCI_CODOPE = BCL_CODOPE
				AND BCI_CODLDP = BCG_CODLDP
				AND BCI_CODRDA = BAU_CODIGO
				AND BCI_TIPGUI = BCL_TIPGUI
				AND BCI_DTDIGI BETWEEN %exp:__aRet[ 2 ] + __aRet[ 3 ] + '01'% AND %exp:__aRet[ 2 ] + __aRet[ 3 ] + '31'%
				AND BCI.%notDel%
				
				//Resumo, Honoario e SADT
				INNER JOIN %table:BE4% BE4A
				ON BE4A.BE4_FILIAL = %xfilial:BE4%
				AND BE4A.BE4_CODOPE = BCI_CODOPE
				AND BE4A.BE4_CODLDP = BCI_CODLDP
				AND BE4A.BE4_CODPEG = BCI_CODPEG
				AND BE4A.BE4_CODRDA = BCI_CODRDA
				AND BE4A.BE4_SITUAC <> '2'//1=Ativa;2=Cancelada;3=Bloqueada
				AND BE4A.BE4_FASE IN ('3','4')
				AND (BE4A.BE4_LOTMOP = ' ' AND BE4A.BE4_LOTMOF = ' ')
				AND BE4A.BE4_TIPGUI <> '03'
				AND BE4A.%notDel%
				
				//Solicitacao de internacao
				LEFT JOIN %table:BE4% BE4B
				ON BE4B.BE4_FILIAL = BE4A.BE4_FILIAL
				AND BE4B.BE4_CODOPE = SUBSTRING(BE4A.BE4_GUIINT,01,4)
				AND BE4B.BE4_CODLDP = SUBSTRING(BE4A.BE4_GUIINT,05,4)
				AND BE4B.BE4_CODPEG = SUBSTRING(BE4A.BE4_GUIINT,09,8)
				AND BE4B.BE4_NUMERO = SUBSTRING(BE4A.BE4_GUIINT,17,8)
				AND BE4B.BE4_TIPGUI = '03'
				AND BE4B.%notDel%
				
				INNER JOIN %table:BD6% BD6
				ON BD6_FILIAL = %xfilial:BD6%
				AND BD6_CODOPE = BE4A.BE4_CODOPE
				AND BD6_CODLDP = BE4A.BE4_CODLDP
				AND BD6_CODPEG = BE4A.BE4_CODPEG
				AND BD6_NUMERO = BE4A.BE4_NUMERO
				AND BD6_ORIMOV = BE4A.BE4_ORIMOV
				AND BD6.%notDel%
				
				INNER JOIN %table:BD7% BD7
				ON BD7_FILIAL = %xfilial:BD7%
				AND BD7_CODOPE = BD6_CODOPE
				AND BD7_CODLDP = BD6_CODLDP
				AND BD7_CODPEG = BD6_CODPEG
				AND BD7_NUMERO = BD6_NUMERO
				AND BD7_ORIMOV = BD6_ORIMOV
				AND BD7_SEQUEN = BD6_SEQUEN
				AND BD7_BLOPAG <> '1'
				AND BD7_VLRPAG > 0
				AND BD7.%notDel%
				
				INNER JOIN %table:BR8% BR8
				ON BR8.BR8_FILIAL = BD6.BD6_FILIAL
				AND BR8.BR8_CODPAD = BD6.BD6_CODPAD
				AND BR8.BR8_CODPSA = BD6.BD6_CODPRO
				AND BR8.%notDel%
				
				LEFT OUTER JOIN %table:B04% B04
				ON B04.B04_FILIAL = BD6.BD6_FILIAL
				AND B04.B04_CODIGO = BD6.BD6_DENREG
				AND B04.%notDel%
				
				WHERE BA0_FILIAL = %xfilial:BA0%
				AND BA0_CODIDE + BA0_CODINT  = %exp:__aRet[ 1 ]%
				AND BA0.%notDel%
				
				ORDER BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO
				
			EndSql
			
		ElseIf nOpcao == 3 //Segundo processamento da guia BD5_LOTMOP preenchido e BD5_LOTMOF vazio, FASE somente 4
			
			BeginSql Alias cAlias
				
				SELECT
				//--< DADOS DO PROTOCOLO >---
				BCI_DATREC,
				//--< DADOS DA GUIA >---
				BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_TIPGUI, BD5_TPGRV, BD5_TIPADM, BD5_TIPPRE, BD5_NUMIMP, BD6_SEQIMP,
				BD6_TPGRV, BD5_INDACI, BD5_TIPATE, BD5_DTPAGT, BD6_VLRAPR, BD7_VLRMAN, BD5_TIPCON, BD7_MOTBLO, BD5_GUESTO, BD5_ESTORI, BD5_LOTMOE, BD5_LOTMOP,
				BD5_DATSOL, BD5.R_E_C_N_O_ REG, BD6_OPEORI, BD6_VLRPAG, BD6_VLRGLO, BD6_BLOCPA, BD7_PERCEN,
				//--< DADOS DA REDE DE ATENDIMENTO >---
				BD6_CODRDA, BD5_TIPPRE, BD5_CODLOC, BD5_LOCAL, BD5_CODESP, BD7_CODESP, BAU_MUN, BAU_OBRPTO, BAU_CODIGO, BAU_TIPPRE,
				//--< DADOS DO BENEFICIARIO >---
				BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO,
				//--< DADOS DO PROCEDIMENTO >---
				BD6_CODPRO, BD6_QTDPRO, BD6_DATPRO, BR8_TPPROC, BD7_VLRAPR, BD5_DATPRO, BD6_DENREG, BD6_FADENT, BD6_CODPAD, BD6_CODTAB, BD6_QTDAPR,
				BR8_CODPSA, BR8_CODPAD, BD7_DATPRO, B04_TIPO,
				//--< VALORES DE COPARTICIPACAO >---
				BD6_VLRPF, BD6_VLRTPF, BD7_VLRTPF,
				//--< VALORES DE PAGAMENTO >---
				BD7_VLRPAG, BD7_CODRDA, BD6_NFE, BD7_LIBERA, BD7_FASE, BD7_SITUAC, BD7_BLOPAG,BD7_RECSIP,
				//--< VALORES DE GLOSA >---
				BD7_VLRGLO, BD5_DTDIGI
				
				FROM %table:BA0% BA0
				
				//TIPOS DE GUIA
				INNER JOIN %table:BCL% BCL
				ON BCL_FILIAL = %xfilial:BCL%
				AND BCL_CODOPE = BA0_CODIDE+BA0_CODINT
				AND BCL.%notDel%
				
				//LOCAIS DE ATENDIMENTO
				INNER JOIN %table:BCG% BCG
				ON BCG_FILIAL = %xfilial:BCG%
				AND BCG_CODOPE = BCL_CODOPE
				AND BCG.%notDel%
				
				//RDAs DA OPERADORA
				INNER JOIN %table:BAW% BAW
				ON BAW_FILIAL = %xfilial:BAW%
				AND BAW_CODINT = BCL_CODOPE
				AND BAW.%notDel%
				
				//RDA
				INNER JOIN %table:BAU% BAU
				ON BAU_FILIAL = %xfilial:BAU%
				AND BAU_CODIGO BETWEEN %exp:__aRet[ 4 ]% AND %exp:__aRet[ 5 ]% //RDA de ? RDA ate ?
				AND BAU_CODIGO = BAW_CODIGO
				AND BAU.%notDel%
				
				//PROTOCOLOS (indice F - BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODRDA+BCI_TIPGUI+DTOS(BCI_DTDIGI) )
				INNER JOIN %table:BCI% BCI
				ON BCI_FILIAL = %xfilial:BCI%
				AND BCI_CODPEG BETWEEN %exp:__aRet[ 6 ]% AND %exp:__aRet[ 7 ]% //Protocolo de ? Protocolo ate ?
				AND BCI_CODOPE = BCL_CODOPE
				AND BCI_CODLDP = BCG_CODLDP
				AND BCI_CODRDA = BAU_CODIGO
				AND BCI_TIPGUI = BCL_TIPGUI
				AND BCI.%notDel%
				
				INNER JOIN %table:BD5% BD5
				ON BD5_FILIAL = %xfilial:BD5%
				AND BD5_CODOPE = BCI_CODOPE
				AND BD5_CODLDP = BCI_CODLDP
				AND BD5_CODPEG = BCI_CODPEG
				AND BD5_CODRDA = BCI_CODRDA
				AND BD5_SITUAC <> '2'//1=Ativa;2=Cancelada;3=Bloqueada
				AND BD5_FASE = '4'
				AND BD5_LOTMOP <> ' '
				AND BD5_LOTMOF = ' '
				AND BD5_TIPGUI <> '10' // Recurso de Glosa
				AND BD5.%notDel%
				
				INNER JOIN %table:BD6% BD6
				ON BD6_FILIAL = %xfilial:BD6%
				AND BD6_CODOPE = BD5_CODOPE
				AND BD6_CODLDP = BD5_CODLDP
				AND BD6_CODPEG = BD5_CODPEG
				AND BD6_NUMERO = BD5_NUMERO
				AND BD6_ORIMOV = BD5_ORIMOV
				AND BD6.%notDel%
				
				INNER JOIN %table:BD7% BD7
				ON BD7_FILIAL = %xfilial:BD7%
				AND BD7_CODOPE = BD6_CODOPE
				AND BD7_CODLDP = BD6_CODLDP
				AND BD7_CODPEG = BD6_CODPEG
				AND BD7_NUMERO = BD6_NUMERO
				AND BD7_ORIMOV = BD6_ORIMOV
				AND BD7_SEQUEN = BD6_SEQUEN
				AND BD7_OPELOT = %exp:__aRet[ 1 ]%
				AND BD7_NUMLOT BETWEEN %exp:__aRet[ 2 ] + __aRet[ 3 ] + '0000'% AND %exp:__aRet[ 2 ] + __aRet[ 3 ] + '9999'%
				AND BD7_BLOPAG <> '1'
				AND BD7_VLRPAG > 0
				AND BD7.%notDel%
				
				INNER JOIN %table:BR8% BR8
				ON BR8.BR8_FILIAL = BD6.BD6_FILIAL
				AND BR8.BR8_CODPAD = BD6.BD6_CODPAD
				AND BR8.BR8_CODPSA = BD6.BD6_CODPRO
				AND BR8.%notDel%
				
				LEFT OUTER JOIN %table:B04% B04
				ON B04.B04_FILIAL = BD6.BD6_FILIAL
				AND B04.B04_CODIGO = BD6.BD6_DENREG
				AND B04.%notDel%
				
				WHERE BA0_FILIAL = %xfilial:BA0%
				AND BA0_CODIDE + BA0_CODINT  = %exp:__aRet[ 1 ]%
				AND BA0.%notDel%
				
				ORDER BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO
				
			EndSQL
			
		ElseIf nOpcao == 4 //Segundo processamento da guia BE4_LOTMOP preenchido e BE4_LOTMOF vazio FASE somente 4
			
			BeginSql Alias cAlias
				
				SELECT
				//--< DADOS DO PROTOCOLO >---
				BCI_DATREC,
				//--< DADOS DA GUIA >---
				BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_TIPGUI, BE4A.BE4_TIPADM, BE4A.BE4_TIPPRE, BE4A.BE4_NUMIMP, BD6_SEQIMP, BD6_TPGRV, BE4A.BE4_DTFIMF,
				BD6_VLRAPR, BD7_VLRMAN, BE4A.BE4_DTDIGI, BE4A.BE4_DTPAGT, BE4A.BE4_DTALTA, BE4A.BE4_CODOPE, BE4A.BE4_ANOINT, BE4A.BE4_MESINT, BE4A.BE4_NUMINT, BE4A.BE4_GRPINT, BE4A.BE4_REGINT, BE4A.BE4_CIDREA,
				BE4A.BE4_CID, BE4A.BE4_TIPALT, BE4A.BE4_ATERNA, BE4A.BE4_NRDCNV, BE4A.BE4_NRDCOB, BE4A.BE4_TIPFAT, BE4A.BE4_INDACI, BE4A.BE4_PRVINT, BD7_MOTBLO, BE4A.BE4_CODPEG, BE4A.BE4_CODLDP,
				BE4A.BE4_NUMERO, BE4A.BE4_GUIINT, BE4A.BE4_GUESTO, BE4A.BE4_ESTORI, BE4A.BE4_LOTMOE, BE4A.BE4_LOTMOP, BE4A.R_E_C_N_O_ REG, BD6_OPEORI, BD6_VLRPAG, BD6_VLRGLO, BD6_BLOCPA,
				//--< DADOS DA SOLICITACAO >---
				BE4B.BE4_DTDIGI DTSOLINT,
				//--< DADOS DA REDE DE ATENDIMENTO >---
				BD6_CODRDA, BE4A.BE4_CODLOC, BE4A.BE4_LOCAL, BE4A.BE4_CODESP, BD7_CODESP, BAU_MUN, BAU_OBRPTO, BAU_CODIGO, BAU_TIPPRE,
				//--< DADOS DO BENEFICIARIO >---
				BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO,
				//--< DADOS DO PROCEDIMENTO >---
				BD6_CODPRO, BD6_QTDPRO, BD6_DATPRO, BR8_TPPROC, BD7_VLRAPR, BD6_DENREG, BD6_FADENT, BD6_CODPAD, BD6_CODTAB, BE4A.BE4_DTINIF, BD6_QTDAPR,
				BE4A.BE4_DATPRO, BD6_SEQUEN, BR8_TIPDIA, BR8_CODPSA, BR8_CODPAD, BD7_DATPRO, B04_TIPO,
				//--< VALORES DE COPARTICIPACAO >---
				BD6_VLRPF, BD6_VLRTPF, BD7_VLRTPF,
				//--< VALORES DE PAGAMENTO >---
				BD7_VLRPAG, BD7_CODRDA, BD6_NFE, BD7_LIBERA, BD7_FASE, BD7_SITUAC, BD7_BLOPAG, BD7_PERCEN,
				//--< VALORES DE GLOSA >---
				BD7_VLRGLO
				
				FROM %table:BA0% BA0
				
				//TIPOS DE GUIA
				INNER JOIN %table:BCL% BCL
				ON BCL_FILIAL = %xfilial:BCL%
				AND BCL_CODOPE = BA0_CODIDE+BA0_CODINT
				AND BCL.%notDel%
				
				//LOCAIS DE ATENDIMENTO
				INNER JOIN %table:BCG% BCG
				ON BCG_FILIAL = %xfilial:BCG%
				AND BCG_CODOPE = BCL_CODOPE
				AND BCG.%notDel%
				
				//RDAs DA OPERADORA
				INNER JOIN %table:BAW% BAW
				ON BAW_FILIAL = %xfilial:BAW%
				AND BAW_CODINT = BCL_CODOPE
				AND BAW.%notDel%
				
				//RDA
				INNER JOIN %table:BAU% BAU
				ON BAU_FILIAL = %xfilial:BAU%
				AND BAU_CODIGO BETWEEN %exp:__aRet[ 4 ]% AND %exp:__aRet[ 5 ]% //RDA de ? RDA ate ?
				AND BAU_CODIGO = BAW_CODIGO
				AND BAU.%notDel%
				
				//PROTOCOLOS (indice F - BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODRDA+BCI_TIPGUI+DTOS(BCI_DTDIGI) )
				INNER JOIN %table:BCI% BCI
				ON BCI_FILIAL = %xfilial:BCI%
				AND BCI_CODPEG BETWEEN %exp:__aRet[ 6 ]% AND %exp:__aRet[ 7 ]% //Protocolo de ? Protocolo ate ?
				AND BCI_CODOPE = BCL_CODOPE
				AND BCI_CODLDP = BCG_CODLDP
				AND BCI_CODRDA = BAU_CODIGO
				AND BCI_TIPGUI = BCL_TIPGUI
				//AND BCI_DTDIGI BETWEEN %exp:__aRet[ 2 ] + __aRet[ 3 ] + '01'% AND %exp:__aRet[ 2 ] + __aRet[ 3 ] + '31'%
				AND BCI.%notDel%
				
				//Resumo, Honoario e SADT
				INNER JOIN %table:BE4% BE4A
				ON BE4A.BE4_FILIAL = %xfilial:BE4%
				AND BE4A.BE4_CODOPE = BCI_CODOPE
				AND BE4A.BE4_CODLDP = BCI_CODLDP
				AND BE4A.BE4_CODPEG = BCI_CODPEG
				AND BE4A.BE4_CODRDA = BCI_CODRDA
				AND BE4A.BE4_SITUAC <> '2'//1=Ativa;2=Cancelada;3=Bloqueada
				AND BE4A.BE4_FASE = '4'
				AND BE4A.BE4_LOTMOP <> ' '
				AND BE4A.BE4_LOTMOF = ' '
				AND BE4A.BE4_TIPGUI <> '03'
				AND BE4A.%notDel%
				
				//Solicitacao de internacao
				LEFT JOIN %table:BE4% BE4B
				ON BE4B.BE4_FILIAL = BE4A.BE4_FILIAL
				AND BE4B.BE4_CODOPE = SUBSTRING(BE4A.BE4_GUIINT,01,4)
				AND BE4B.BE4_CODLDP = SUBSTRING(BE4A.BE4_GUIINT,05,4)
				AND BE4B.BE4_CODPEG = SUBSTRING(BE4A.BE4_GUIINT,09,8)
				AND BE4B.BE4_NUMERO = SUBSTRING(BE4A.BE4_GUIINT,17,8)
				AND BE4B.BE4_TIPGUI = '03'
				AND BE4B.%notDel%
				
				INNER JOIN %table:BD6% BD6
				ON BD6_FILIAL = %xfilial:BD6%
				AND BD6_CODOPE = BE4A.BE4_CODOPE
				AND BD6_CODLDP = BE4A.BE4_CODLDP
				AND BD6_CODPEG = BE4A.BE4_CODPEG
				AND BD6_NUMERO = BE4A.BE4_NUMERO
				AND BD6_ORIMOV = BE4A.BE4_ORIMOV
				AND BD6.%notDel%
				
				INNER JOIN %table:BD7% BD7
				ON BD7_FILIAL = %xfilial:BD7%
				AND BD7_CODOPE = BD6_CODOPE
				AND BD7_CODLDP = BD6_CODLDP
				AND BD7_CODPEG = BD6_CODPEG
				AND BD7_NUMERO = BD6_NUMERO
				AND BD7_ORIMOV = BD6_ORIMOV
				AND BD7_SEQUEN = BD6_SEQUEN
				AND BD7_OPELOT = %exp:__aRet[ 1 ]%
				AND BD7_NUMLOT BETWEEN %exp:__aRet[ 2 ] + __aRet[ 3 ] + '0000'% AND %exp:__aRet[ 2 ] + __aRet[ 3 ] + '9999'%
				AND BD7_BLOPAG <> '1'
				AND BD7_VLRPAG > 0
				AND BD7.%notDel%
				
				INNER JOIN %table:BR8% BR8
				ON BR8.BR8_FILIAL = BD6.BD6_FILIAL
				AND BR8.BR8_CODPAD = BD6.BD6_CODPAD
				AND BR8.BR8_CODPSA = BD6.BD6_CODPRO
				AND BR8.%notDel%
				
				LEFT OUTER JOIN %table:B04% B04
				ON B04.B04_FILIAL = BD6.BD6_FILIAL
				AND B04.B04_CODIGO = BD6.BD6_DENREG
				AND B04.%notDel%
				
				WHERE BA0_FILIAL = %xfilial:BA0%
				AND BA0_CODIDE + BA0_CODINT  = %exp:__aRet[ 1 ]%
				AND BA0.%notDel%
				
				ORDER BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO
				
			EndSql
		
		ElseIf nOpcao == 5 // Guias de Alteração
			
			BeginSql Alias cAlias
				
				SELECT
				//--< DADOS DO PROTOCOLO >---
				BCI_DATREC,
				//--< DADOS DA GUIA >---
				BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_TIPGUI, BD5_TPGRV, BD5_TIPADM, BD5_TIPPRE, BD5_NUMIMP, BD6_SEQIMP,
				BD6_TPGRV, BD5_INDACI, BD5_TIPATE, BD5_DTPAGT, BD6_VLRAPR, BD7_VLRMAN, BD5_TIPCON, BD7_MOTBLO, BD5_GUESTO, BD5_ESTORI, BD5_LOTMOE, BD5_LOTMOP,
				BD5_DATSOL, BD5.R_E_C_N_O_ REG, BD6_OPEORI, BD6_VLRPAG, BD6_VLRGLO, BD6_BLOCPA, BD7_PERCEN, BD5_LOTMOF, BD5_DTANAL, BA0_SUSEP,
				//--< DADOS DA REDE DE ATENDIMENTO >---
				BD6_CODRDA, BD5_TIPPRE, BD5_CODLOC, BD5_LOCAL, BD5_CODESP, BD7_CODESP, BAU_MUN, BAU_OBRPTO, BAU_CODIGO, BAU_TIPPRE,
				//--< DADOS DO BENEFICIARIO >---
				BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO,
				//--< DADOS DO PROCEDIMENTO >---
				BD6_CODPRO, BD6_QTDPRO, BD6_DATPRO, BR8_TPPROC, BD7_VLRAPR, BD5_DATPRO, BD6_DENREG, BD6_FADENT, BD6_CODPAD, BD6_CODTAB, BD6_QTDAPR,
				BR8_CODPSA, BR8_CODPAD, BD7_DATPRO, B04_TIPO,
				//--< VALORES DE COPARTICIPACAO >---
				BD6_VLRPF, BD6_VLRTPF, BD7_VLRTPF,
				//--< VALORES DE PAGAMENTO >---
				BD7_VLRPAG, BD7_CODRDA, BD6_NFE, BD7_LIBERA, BD7_FASE, BD7_SITUAC, BD7_BLOPAG,BD7_RECSIP,
				//--< VALORES DE GLOSA >---
				BD7_VLRGLO, BD5_DTDIGI
				
				FROM %table:BA0% BA0
				
				//TIPOS DE GUIA
				INNER JOIN %table:BCL% BCL
				ON BCL_FILIAL = %xfilial:BCL%
				AND BCL_CODOPE = BA0_CODIDE+BA0_CODINT
				AND BCL.%notDel%
				
				//LOCAIS DE ATENDIMENTO
				INNER JOIN %table:BCG% BCG
				ON BCG_FILIAL = %xfilial:BCG%
				AND BCG_CODOPE = BCL_CODOPE
				AND BCG.%notDel%
				
				//RDAs DA OPERADORA
				INNER JOIN %table:BAW% BAW
				ON BAW_FILIAL = %xfilial:BAW%
				AND BAW_CODINT = BCL_CODOPE
				AND BAW.%notDel%
				
				//RDA
				INNER JOIN %table:BAU% BAU
				ON BAU_FILIAL = %xfilial:BAU%
				AND BAU_CODIGO BETWEEN %exp:__aRet[ 4 ]% AND %exp:__aRet[ 5 ]% //RDA de ? RDA ate ?
				AND BAU_CODIGO = BAW_CODIGO
				AND BAU.%notDel%
				
				//PROTOCOLOS (indice F - BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODRDA+BCI_TIPGUI+DTOS(BCI_DTDIGI) )
				INNER JOIN %table:BCI% BCI
				ON BCI_FILIAL = %xfilial:BCI%
				AND BCI_CODPEG BETWEEN %exp:__aRet[ 6 ]% AND %exp:__aRet[ 7 ]% //Protocolo de ? Protocolo ate ?
				AND BCI_CODOPE = BCL_CODOPE
				AND BCI_CODLDP = BCG_CODLDP
				AND BCI_CODRDA = BAU_CODIGO
				AND BCI_TIPGUI = BCL_TIPGUI
				AND BCI_DTDIGI BETWEEN %exp: calDtAlter(__aRet[ 2 ],__aRet[ 3 ],nCmpAlt) % AND %exp:__aRet[ 2 ] + __aRet[ 3 ] + '31'%
				AND BCI.%notDel%
				
				INNER JOIN %table:BD5% BD5
				ON BD5_FILIAL = %xfilial:BD5%
				AND BD5_CODOPE = BCI_CODOPE
				AND BD5_CODLDP = BCI_CODLDP
				AND BD5_CODPEG = BCI_CODPEG
				AND BD5_CODRDA = BCI_CODRDA
				AND BD5_SITUAC <> '2'//1=Ativa;2=Cancelada;3=Bloqueada
				AND BD5_FASE IN ('3','4')
				AND (BD5_LOTMOP <> ' ' OR BD5_LOTMOF <> ' ')
				AND BD5_TIPGUI <> '10' // Recurso de Glosa
				AND BD5.%notDel%
				
				INNER JOIN %table:BD6% BD6
				ON BD6_FILIAL = %xfilial:BD6%
				AND BD6_CODOPE = BD5_CODOPE
				AND BD6_CODLDP = BD5_CODLDP
				AND BD6_CODPEG = BD5_CODPEG
				AND BD6_NUMERO = BD5_NUMERO
				AND BD6_ORIMOV = BD5_ORIMOV
				AND BD6.%notDel%
				
				INNER JOIN %table:BD7% BD7
				ON BD7_FILIAL = %xfilial:BD7%
				AND BD7_CODOPE = BD6_CODOPE
				AND BD7_CODLDP = BD6_CODLDP
				AND BD7_CODPEG = BD6_CODPEG
				AND BD7_NUMERO = BD6_NUMERO
				AND BD7_ORIMOV = BD6_ORIMOV
				AND BD7_SEQUEN = BD6_SEQUEN
				AND BD7_BLOPAG <> '1'
				AND BD7_VLRPAG > 0
				AND BD7.%notDel%
				
				INNER JOIN %table:BR8% BR8
				ON BR8.BR8_FILIAL = BD6.BD6_FILIAL
				AND BR8.BR8_CODPAD = BD6.BD6_CODPAD
				AND BR8.BR8_CODPSA = BD6.BD6_CODPRO
				AND BR8.%notDel%
				
				INNER JOIN %table:B4M% B4M
				ON B4M_FILIAL  = %xfilial:B4M%
				AND B4M_SUSEP  = %exp:cSusep%
				AND ((B4M.B4M_CMPLOT = SUBSTRING(BD5.BD5_LOTMOP,01,6)
				AND B4M_NUMLOT = SUBSTRING(BD5.BD5_LOTMOP,07,12) )
				OR (B4M.B4M_CMPLOT = SUBSTRING(BD5.BD5_LOTMOF,01,6)
				AND B4M_NUMLOT = SUBSTRING(BD5.BD5_LOTMOF,07,12) ))
				AND B4M.B4M_DTPREN < BD5.BD5_DTANAL
				AND B4M.%notDel%
				
				LEFT OUTER JOIN %table:B04% B04
				ON B04.B04_FILIAL = BD6.BD6_FILIAL
				AND B04.B04_CODIGO = BD6.BD6_DENREG
				AND B04.%notDel%
				
				WHERE BA0_FILIAL = %xfilial:BA0%
				AND BA0_CODIDE + BA0_CODINT  = %exp:__aRet[ 1 ]%
				AND BA0.%notDel%
				
				ORDER BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO
				
			EndSQL
		ElseIf nOpcao == 6
			
			BeginSql Alias cAlias
				
				SELECT
				//--< DADOS DO PROTOCOLO >---
				BCI_DATREC,
				//--< DADOS DA GUIA >---
				BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_TIPGUI, BE4A.BE4_TIPADM, BE4A.BE4_TIPPRE, BE4A.BE4_NUMIMP, BD6_SEQIMP, BD6_TPGRV, BE4A.BE4_DTFIMF,
				BD6_VLRAPR, BD7_VLRMAN, BE4A.BE4_DTDIGI, BE4A.BE4_DTPAGT, BE4A.BE4_DTALTA, BE4A.BE4_CODOPE, BE4A.BE4_ANOINT, BE4A.BE4_MESINT, BE4A.BE4_NUMINT, BE4A.BE4_GRPINT, BE4A.BE4_REGINT, BE4A.BE4_CIDREA,
				BE4A.BE4_CID, BE4A.BE4_TIPALT, BE4A.BE4_ATERNA, BE4A.BE4_NRDCNV, BE4A.BE4_NRDCOB, BE4A.BE4_TIPFAT, BE4A.BE4_INDACI, BE4A.BE4_PRVINT, BD7_MOTBLO, BE4A.BE4_CODPEG, BE4A.BE4_CODLDP,
				BE4A.BE4_NUMERO, BE4A.BE4_GUIINT, BE4A.BE4_GUESTO, BE4A.BE4_ESTORI, BE4A.BE4_LOTMOE, BE4A.BE4_LOTMOP, BE4A.R_E_C_N_O_ REG, BD6_OPEORI, BD6_VLRPAG, BD6_VLRGLO, BD6_BLOCPA,
				//--< DADOS DA SOLICITACAO >---
				BE4B.BE4_DTDIGI DTSOLINT,
				//--< DADOS DA REDE DE ATENDIMENTO >---
				BD6_CODRDA, BE4A.BE4_CODLOC, BE4A.BE4_LOCAL, BE4A.BE4_CODESP, BD7_CODESP, BAU_MUN, BAU_OBRPTO, BAU_CODIGO, BAU_TIPPRE,
				//--< DADOS DO BENEFICIARIO >---
				BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO,
				//--< DADOS DO PROCEDIMENTO >---
				BD6_CODPRO, BD6_QTDPRO, BD6_DATPRO, BR8_TPPROC, BD7_VLRAPR, BD6_DENREG, BD6_FADENT, BD6_CODPAD, BD6_CODTAB, BE4A.BE4_DTINIF, BD6_QTDAPR,
				BE4A.BE4_DATPRO, BD6_SEQUEN, BR8_TIPDIA, BR8_CODPSA, BR8_CODPAD, BD7_DATPRO, B04_TIPO,
				//--< VALORES DE COPARTICIPACAO >---
				BD6_VLRPF, BD6_VLRTPF, BD7_VLRTPF,
				//--< VALORES DE PAGAMENTO >---
				BD7_VLRPAG, BD7_CODRDA, BD6_NFE, BD7_LIBERA, BD7_FASE, BD7_SITUAC, BD7_BLOPAG, BD7_PERCEN,
				//--< VALORES DE GLOSA >---
				BD7_VLRGLO
				
				FROM %table:BA0% BA0
				
				//TIPOS DE GUIA
				INNER JOIN %table:BCL% BCL
				ON BCL_FILIAL = %xfilial:BCL%
				AND BCL_CODOPE = BA0_CODIDE+BA0_CODINT
				AND BCL.%notDel%
				
				//LOCAIS DE ATENDIMENTO
				INNER JOIN %table:BCG% BCG
				ON BCG_FILIAL = %xfilial:BCG%
				AND BCG_CODOPE = BCL_CODOPE
				AND BCG.%notDel%
				
				//RDAs DA OPERADORA
				INNER JOIN %table:BAW% BAW
				ON BAW_FILIAL = %xfilial:BAW%
				AND BAW_CODINT = BCL_CODOPE
				AND BAW.%notDel%
				
				//RDA
				INNER JOIN %table:BAU% BAU
				ON BAU_FILIAL = %xfilial:BAU%
				AND BAU_CODIGO BETWEEN %exp:__aRet[ 4 ]% AND %exp:__aRet[ 5 ]% //RDA de ? RDA ate ?
				AND BAU_CODIGO = BAW_CODIGO
				AND BAU.%notDel%
				
				//PROTOCOLOS (indice F - BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODRDA+BCI_TIPGUI+DTOS(BCI_DTDIGI) )
				INNER JOIN %table:BCI% BCI
				ON BCI_FILIAL = %xfilial:BCI%
				AND BCI_CODPEG BETWEEN %exp:__aRet[ 6 ]% AND %exp:__aRet[ 7 ]% //Protocolo de ? Protocolo ate ?
				AND BCI_CODOPE = BCL_CODOPE
				AND BCI_CODLDP = BCG_CODLDP
				AND BCI_CODRDA = BAU_CODIGO
				AND BCI_TIPGUI = BCL_TIPGUI
				AND BCI_DTDIGI BETWEEN %exp: calDtAlter(__aRet[ 2 ],__aRet[ 3 ],nCmpAlt) % AND %exp:__aRet[ 2 ] + __aRet[ 3 ] + '31'%
				AND BCI.%notDel%
				
				//Resumo, Honoario e SADT
				INNER JOIN %table:BE4% BE4A
				ON BE4A.BE4_FILIAL = %xfilial:BE4%
				AND BE4A.BE4_CODOPE = BCI_CODOPE
				AND BE4A.BE4_CODLDP = BCI_CODLDP
				AND BE4A.BE4_CODPEG = BCI_CODPEG
				AND BE4A.BE4_CODRDA = BCI_CODRDA
				AND BE4A.BE4_SITUAC <> '2'//1=Ativa;2=Cancelada;3=Bloqueada
				AND BE4A.BE4_FASE IN ('3','4')
				AND (BE4A.BE4_LOTMOP <> ' ' OR BE4A.BE4_LOTMOF <> ' ')
				AND BE4A.BE4_TIPGUI <> '03'
				AND BE4A.%notDel%
				
				//Solicitacao de internacao
				LEFT JOIN %table:BE4% BE4B
				ON BE4B.BE4_FILIAL = BE4A.BE4_FILIAL
				AND BE4B.BE4_CODOPE = SUBSTRING(BE4A.BE4_GUIINT,01,4)
				AND BE4B.BE4_CODLDP = SUBSTRING(BE4A.BE4_GUIINT,05,4)
				AND BE4B.BE4_CODPEG = SUBSTRING(BE4A.BE4_GUIINT,09,8)
				AND BE4B.BE4_NUMERO = SUBSTRING(BE4A.BE4_GUIINT,17,8)
				AND BE4B.BE4_TIPGUI = '03'
				AND BE4B.%notDel%
				
				INNER JOIN %table:BD6% BD6
				ON BD6_FILIAL = %xfilial:BD6%
				AND BD6_CODOPE = BE4A.BE4_CODOPE
				AND BD6_CODLDP = BE4A.BE4_CODLDP
				AND BD6_CODPEG = BE4A.BE4_CODPEG
				AND BD6_NUMERO = BE4A.BE4_NUMERO
				AND BD6_ORIMOV = BE4A.BE4_ORIMOV
				AND BD6.%notDel%
				
				INNER JOIN %table:BD7% BD7
				ON BD7_FILIAL = %xfilial:BD7%
				AND BD7_CODOPE = BD6_CODOPE
				AND BD7_CODLDP = BD6_CODLDP
				AND BD7_CODPEG = BD6_CODPEG
				AND BD7_NUMERO = BD6_NUMERO
				AND BD7_ORIMOV = BD6_ORIMOV
				AND BD7_SEQUEN = BD6_SEQUEN
				AND BD7_BLOPAG <> '1'
				AND BD7_VLRPAG > 0
				AND BD7.%notDel%
				
				INNER JOIN %table:BR8% BR8
				ON BR8.BR8_FILIAL = BD6.BD6_FILIAL
				AND BR8.BR8_CODPAD = BD6.BD6_CODPAD
				AND BR8.BR8_CODPSA = BD6.BD6_CODPRO
				AND BR8.%notDel%
				
				INNER JOIN %table:B4M% B4M
				ON B4M_FILIAL  = %xfilial:B4M%
				AND B4M_SUSEP  = %exp:cSusep%
				AND ((B4M.B4M_CMPLOT = SUBSTRING(BE4A.BE4_LOTMOP,01,6)
				AND B4M_NUMLOT = SUBSTRING(BE4A.BE4_LOTMOP,07,12) )
				OR (B4M.B4M_CMPLOT = SUBSTRING(BE4A.BE4_LOTMOF,01,6)
				AND B4M_NUMLOT = SUBSTRING(BE4A.BE4_LOTMOF,07,12) ))
				AND B4M.B4M_DTPREN < BE4A.BE4_DTANAL
				AND B4M.%notDel%
				
				LEFT OUTER JOIN %table:B04% B04
				ON B04.B04_FILIAL = BD6.BD6_FILIAL
				AND B04.B04_CODIGO = BD6.BD6_DENREG
				AND B04.%notDel%
				
				WHERE BA0_FILIAL = %xfilial:BA0%
				AND BA0_CODIDE + BA0_CODINT  = %exp:__aRet[ 1 ]%
				AND BA0.%notDel%
				
				ORDER BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO
				
			EndSql
			
		EndIf //nOpcao
		
		cDebug := getLastQuery()[ 2 ]		//Para debugar a query
		
		( cAlias )->( dbGoTop() )
		
		If ( cAlias )->( Eof() ) .And. nOpcao == 6
			processaDados( cAlias,lEnd,nOpcao,@aLote,@lEmpty,@nQtdGui,,,@cLotGrv )
		Else
			While ( cAlias )->( !eof() )
				If nOpcao == 5
					lEmpty := .T.
				Else
					lEmpty := .F.
				EndIf
				processaDados( cAlias,lEnd,nOpcao,@aLote,@lEmpty,@nQtdGui,,,@cLotGrv )
			EndDo
		EndIf
		( cAlias )->( dbCloseArea() )
	Next
	
	
return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} processaDados
Processa os dados da query.

@author    Jonatas Almeida
@version   1.xx
@since     18/08/2016
/*/
//------------------------------------------------------------------------------------------
static function processaDados( cAlias,lEnd,nOpcao,aLote,lEmpty,nQtdGui,nTpProcess,aLotesOri,cLotGrv)
	local nTotReg	:= 0
	local cini		:= time()
	local cfim	
	local cAliasGui :=  PlRetAlias( ( cAlias )->( BD6_CODOPE ),( cAlias )->( BD6_TIPGUI ) )
	local aUsuario	:= { .F.,{ },"" }
	local aRDA		:= { .F.,{ } }
	local lAtuProc := .F.
	local lRet		:= .F.
	local lRetGui	:= .F.
	local lContinua	:= .T.
	local cStatus	:= ""
	local cSequen	:= ""
	local cGuia		:= ""
	local nQtdReg	:= 0
	local lProcLote := .T.
	local cGuiaProc := ""
	local cDtProGui := ""
	local nQtdMaxGui:= GetNewPar("MV_PLQTMON",10000)
	local aCampos   := {}
	local nX        := 0
	local nRecAux   := 0
	DEFAULT cAlias 	:= ""
	DEFAULT lEnd	:= .F.
	DEFAULT nTpProcess := 1
	DEFAULT aLotesOri  := {} 
	DEFAULT cLotGrv    := ""
	
	count to nTotReg
	
	//--< DADOS DA TABELA DE MONITORAMENTO >---
	if( (nOpcao <> 5 .And. nOpcao <> 6) .And. len( aLote ) == 0 )
		if( ( cAlias )->( !eof() ) )  
			lRet := procLote( aLote, nTpProcess  )
			cLotGrv += "[" + aLote[2] + "] " + aLote[1] + CRLF
		elseIf ( (nTpProcess == 1 .And. nOpcao == 6) .Or. (nTpProcess == 2 .And. nOpcao == 2) ) .And. lEmpty
			MsgInfo( "Nenhuma Guia encontrada para a competencia informada!" )
		endIf
	endIf
	
	oProcess:SetRegua1( nTotReg ) //Alimenta a primeira barra de progresso
	
	while( ( cAlias )->( !eof() ) )	
	
		//--< DADOS DA TABELA DE MONITORAMENTO >---
		If nOpcao == 5 .Or. nOpcao == 6
			cDtProGui := Iif((cAlias)->BD7_FASE == "4", (cAlias)->&(cAliasGui+"_DTPAGT"),(cAlias)->&(cAliasGui+"_DTDIGI"))
			If Len( aLote ) > 0
				If SubStr(cDtProGui,1,6) <> aLote[2]
					excLotAlt(aLote)
					if( lRetGui )
						procValida( aLote )
					endIf
					
					lRet := procLote( aLote, nTpProcess, SubStr(cDtProGui,1,6) )
				EndIf
			Else
				lRet := procLote( aLote, nTpProcess, SubStr(cDtProGui,1,6) )
			EndIf
		EndIf
		oProcess:IncRegua1( "Processando Lote: " + aLote[ 1 ] )	
		oProcess:SetRegua2( FT_FLastRec() ) //Alimenta a segunda barra de progresso
		if( lEnd )
			alert( 'Execução cancelada pelo usuário.' )
			exit
		endIf
		// Caso não considere guias estornadas
		If SubStr(cValToChar(__aRet[8]),1,1) == '2' .And. !Empty(( cAlias )->( &(cAliasGui+ "_GUESTO") )) .And. ( cAlias )->( &(cAliasGui+ "_ESTORI") ) == "1"
			( cAlias )->( dbSkip() )
			Loop
		EndIf
		
		//Obrigatorio protocolo - regra do plsmpag
		If PLSOBRPRDA((cAlias)->BAU_CODIGO) .And. (cAlias)->BD6_CODLDP == PLSRETLDP(9)
			( cAlias )->( dbSkip() )
			Loop
		EndIf
		
		//--< DADOS DO BENEFICIARIO >---
		if( !aUsuario[ 1 ] .or. ( cAlias )->( BD6_OPEUSR ) + ( cAlias )->( BD6_CODEMP ) + ( cAlias )->( BD6_MATRIC ) + ( cAlias )->( BD6_TIPREG ) + ( cAlias )->( BD6_DIGITO ) <> aUsuario[ 2 ][ 1 ] + aUsuario[ 2 ][ 2 ] + aUsuario[ 2 ][ 3 ] + aUsuario[ 2 ][ 4 ] + aUsuario[ 2 ][ 5 ] )
			aUsuario := getUsuario( ( cAlias )->( BD6_OPEUSR ), ( cAlias )->( BD6_CODEMP ), ( cAlias )->( BD6_MATRIC ), ( cAlias )->( BD6_TIPREG ), ( cAlias )->( BD6_DIGITO ) )
			lRet	:= aUsuario[1]
		endIf
		
		//--< DADOS DA REDE DE ATENDIMENTO >---
		if lRet .And. (!aRDA[ 1 ] .or. ( cAlias )->( BD7_CODRDA ) <> aRDA[ 2 ][ 1 ] )
			aRDA 	:= getRDA( ( cAlias )->( BD7_CODRDA ) )
			lRet	:= aRDA[ 1 ]
		endIf		
		
		If (nOpcao == 5 .Or. nOpcao == 6)
			If !PL270ALT(cAlias, aLote, aUsuario, aRDA)
				( cAlias )->(dbSkip())
				If !lEmpty // Inicio como .T. na opção 5, validação para caso estiver como .F. não voltar para .T.
					lEmpty := .T.
				EndIF
				Loop
			Else
				cLotGrv += "[" + aLote[2] + "] " + aLote[1] + CRLF
				lEmpty := .F.
			EndIf
		EndIf
	
		If (nOpcao == 1 .Or. nOpcao == 3)
			If ( (cAlias)->(BD7_FASE) == "3" .And. SubStr((cAlias)->(BD5_DTDIGI),1,6) <> aLote[2] ) .Or. ( (cAlias)->(BD7_FASE) == "4" .And. SubStr((cAlias)->(BD5_DTPAGT),1,6) <> aLote[2] )  
				( cAlias )->( dbSkip() )
				loop
			EndIf
		EndIf		
		
		If (nOpcao == 2 .Or. nOpcao == 4)
			If ( (cAlias)->(BD7_FASE) == "3" .And. SubStr((cAlias)->(BE4_DTDIGI),1,6) <> aLote[2] ) .Or. ( (cAlias)->(BD7_FASE) == "4" .And. SubStr((cAlias)->(BE4_DTPAGT),1,6) <> aLote[2] )  
				( cAlias )->( dbSkip() )
				loop
			EndIf
		EndIf
		
		// Ponto Entrada para validar se processa guia.
		if( existBlock( "PLSTMON1" ) )
			lContinua:= execBlock( "PLSTMON1",.F.,.F.,{ cAlias,( cAlias )->( REG ),nOpcao } )
			if( !lContinua )  
				( cAlias )->( dbSkip() )
				loop
			endif
		endIf
		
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
			
			//Verifico se atingiu o maximo de guias por lote
			If nQtdGui > nQtdMaxGui           
		 		nQtdGui   := 0   
				lProcLote := .F.   
				lAtuProc  := .F.
				Exit
			Else		
				If procGuia( cAlias,aRDA,aUsuario,aLote,lAtuProc )
					lRetGui := .T.            
					cGuiaProc := (cAlias)->(BD6_CODLDP+BD6_CODPEG+BD6_NUMERO ) 
					
					If nTpProcess == 2
						nRecAux := B4N->(Recno())
						B4N->(DbSetOrder(2))//B4N_FILIAL+B4N_CMPLOT+B4N_NUMLOT+B4N_NMGOPE+B4N_NMGPRE
						If B4N->(MsSeek(xFilial("B4N")+(cAlias)->(B4P_CMPLOT+B4P_NUMLOT)+cGuiaProc))   
							aCampos := { }
							aAdd( aCampos,{ "B4N_LOTREP",Iif(len(aLote)>0,__aRet[ 2 ]+__aRet[ 3 ]+aLote[1],"") } )
		   					gravaMonit( 4,aCampos,'MODEL_B4N','PLSM270B4N' )  
		   					
		   					//Adiciona lotes origem alterados 
		   					If AScan(aLotesOri,aLote[3]+Iif(nOpcao == 1,(cAlias)->BD5_LOTMOP,(cAlias)->BE4_LOTMOP) ) == 0 
		   						Aadd(aLotesOri,aLote[3]+Iif(nOpcao == 1,(cAlias)->BD5_LOTMOP,(cAlias)->BE4_LOTMOP) )
		   					EndIf	
						EndIf 
						B4N->(DbGoTo(nRecAux))
					EndIf
				Else 
					nQtdGui := nQtdGui - 1
				EndIf	    
			EndIf

		EndIf			
		
		( cAlias )->( dbSkip() )
	endDo
	
	if( lRetGui )
		procValida( aLote )
	endIf
	
	if lEmpty .And. (( nOpcao == 6 .And. nTpProcess == 1 ) .Or. (nOpcao == 2 .And. nTpProcess == 2) .Or. !lProcLote )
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
		else
			//--< ATUALIZA STATUS B4M - Arquivo de envio processado (com criticas) >---
			B4P->( dbSetOrder( 1 ) ) // B4P_FILIAL + B4P_SUSEP + B4P_CMPLOT + B4P_NUMLOT + B4P_NMGOPE + B4P_CODPAD + B4P_CODPRO + B4P_CDCMER
			if( B4P->( dbSeek( xFilial( "B4P" ) + B4M->B4M_SUSEP + B4M->B4M_CMPLOT + B4M->B4M_NUMLOT ) ) )
				cStatus := "2" // Processado (criticado)
			else
				cStatus := "1" // Processado (sem Criticas)
			endIf

			aCampos := { }
			aadd( aCampos,{ "B4M_FILIAL"	,xFilial( "B4M" ) } )	// filial
			aadd( aCampos,{ "B4M_SUSEP"	,B4M->B4M_SUSEP } )		// operadora
			aadd( aCampos,{ "B4M_CMPLOT"	,B4M->B4M_CMPLOT } )	// competencia lote
			aadd( aCampos,{ "B4M_NUMLOT"	,B4M->B4M_NUMLOT } )	// numero de lote
			aadd( aCampos,{ "B4M_STATUS"	,cStatus } )			// status
			gravaMonit( 4,aCampos,'MODEL_B4M','PLSM270' )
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

		EndIf

	EndIf
	
	//Atualiza lote original com status de reprocessado
	If nTpProcess == 2 .And. nOpcao == 2 .And. len(aLotesOri) > 0
		nRecAux := B4M->(Recno())
		B4M->(DbSetOrder(1))//B4M_FILIAL+B4M_SUSEP+B4M_CMPLOT+B4M_NUMLOT+B4M_NMAREN
		For nX := 1 to len(aLotesOri)
			If B4M->(MsSeek(xFilial("B4M")+aLotesOri[nX]))    
				aCampos := { }
				aadd( aCampos,{ "B4M_STATUS", "9" } )			// status    
				gravaMonit( 4,aCampos,'MODEL_B4M','PLSM270' )   
			EndIf
		Next
	EndIf	
		
	//Se atingiu o limite de guias, devo gerar um novo lote
	If !lProcLote
		aLote := {}     
	EndIf
	
	cfim := time()

	If (nOpcao == 6 .Or. (nTpProcess == 2 .And. nOpcao == 2) ) .And. !Empty(cLotGrv)
		Aviso( "Resumo","Lote(s) criado(s): " + CRLF + cLotGrv,{ "Ok" }, 2 )
	EndIf

	conout( 'inicio: ' + cvaltochar( cini ) )
	conout( 'fim: ' + cvaltochar( cfim ) )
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
						
						autoGrLog( "Id do formulário de origem:" 	+ ' [' + AllToChar( aErro[ 1 ] ) + ']' )
						autoGrLog( "Id do campo de origem: " 		+ ' [' + AllToChar( aErro[ 2 ] ) + ']' )
						autoGrLog( "Id do formulário de erro: " 	+ ' [' + AllToChar( aErro[ 3 ] ) + ']' )
						autoGrLog( "Id do campo de erro: " 			+ ' [' + AllToChar( aErro[ 4 ] ) + ']' )
						autoGrLog( "Id do erro: " 					+ ' [' + AllToChar( aErro[ 5 ] ) + ']' )
						autoGrLog( "Mensagem do erro: " 			+ ' [' + AllToChar( aErro[ 6 ] ) + ']' )
						
						mostraErro()
						disarmTransaction()
						exit
					endif
				endIf
			next nI
		end Transaction
	endIf		
	
	if( lRet := oModel:vldData() )
		oModel:commitData()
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
	default cSusep	:= ""
	default cCompet	:= allTrim( __aRet[ 2 ] + __aRet[ 3 ] )
	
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
static function procLote( aLote,nTpProcess, cCompet )
	local aCampos	:= {}	
	local lRet		:= .F.
	local cModel	:= "MODEL_B4M"
	local cSusep	:= ""	
	default nTpProcess := 1         
	default cCompet	:= allTrim( __aRet[ 2 ] + __aRet[ 3 ] )
	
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
	BA0->( dbCloseArea() )
	
	lRet := gravaMonit( 3,aCampos,cModel,'PLSM270' )
	
return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} getUsuario
Retorna os dados do usuario caso ele tenha que ser enviado no monitoramento

@author    Jonatas Almeida
@version   1.xx
@since     16/08/2016
/*/
//------------------------------------------------------------------------------------------
static function getUsuario( cCodInt,cCodEmp,cMatric,cTipReg,cDigito )

local cAliasBA1 := GetNextAlias()
local cAliasBI3 := GetNextAlias()
local cExpCod	:= ""
local cExpVer	:= ""
local cRegProd	:= ""
local cInfANS	:= ""
local lRet		:= .F.
local aReturn	:= {}
	
if( allTrim( __aRet[ 10 ] ) == '2' )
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
	SELECT BI3_SUSEP, BI3_SCPA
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
		
	if     !empty((cAliasBI3)->BI3_SUSEP)
		cRegProd := (cAliasBI3)->BI3_SUSEP
	elseIf !empty((cAliasBI3)->BI3_SCPA)
		cRegProd := (cAliasBI3)->BI3_SCPA
	else
		cRegProd := "999999"
	endIf
		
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
		( cAliasBA1 )->( BTS_DENAVI ) } )				//[ 2,14 ] - Dcl. nascido vivo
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
	Local cCampos := ""
	Local nI 		:= 1
	Local nJ 		:= 1
	Local aArea		:= getArea()
	Local aAreaSX3	:= SX3->( getArea() )
	Local aColumns	:= { }
	Local aOptions	:= { }
	Local aCombo	:= { }
	Local cCombo	:= ""
	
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
				
				//if( SX3->X3_TIPO == "D" )
				//	aColumns[ nJ ]:setData( &( "{|| StoD( "+aCampos[ nI ]+" ) }" ) )
				//else
				//	aColumns[ nJ ]:setData( &( "{||" + aCampos[ nI ] + "}" ) )
				//EndIf
			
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
/*/{Protheus.doc} PLSM270DEL
Excluisao do monitoramento

@author    Jonatas Almeida
@version   1.xx
@since     17/01/2016
/*/
//------------------------------------------------------------------------------------------
static function PLSM270DEL()
	local aCampos	:= { }
	local aAlias	:= { "B4U","B4P","B4O","B4N","B4M" }
	local lRet		:= .F.
	local lProc		:= .T.
	local cAlias	:= ""
	local cChaveOri	:= ""
	local cMsg		:= ""
	Local cSql      := ""
	local nx		:= 0
	
	local cSusep	:= B4M->B4M_SUSEP
	local cCmpLote	:= B4M->B4M_CMPLOT
	local cNumLote	:= B4M->B4M_NUMLOT
	local cReenvio  := B4M->B4M_REENVI  
	
	//--< NAO PERMITE EXCLUSAO PARA ARQUIVOS ENVIADOS >-----------
	if( ! empty( B4M->B4M_NMAREN ) )
		msgAlert( "O arquivo não pode ser excluído!" )
		lProc := .F.
	endIf
	
	//--< CONFIRMA A EXCLUSAO COM O USUARIO >-----------
	if( lProc )
		cMsg := "Deseja excluir o registro de monitoramento?" + CRLF + CRLF
		cMsg += "SUSEP: " + cSusep + CRLF
		cMsg += "Comp. Lote: " + cCmpLote + CRLF
		cMsg += "Num. Lote: " + cNumLote + CRLF
		
		if(! msgYesNo( cMsg ) )
			lProc := .F.
		endIf
	endIf
	
	if( lProc )
		cChaveOri := cSusep + cCmpLote + cNumLote

		for nx := 1 to len( aAlias )
			cAlias := aAlias[ nx ]
			
			//B4M_FILIAL + B4M_SUSEP + B4M_CMPLOT + B4M_NUMLOT + B4M_NMAREN
			//B4N_FILIAL + B4N_SUSEP + B4N_CMPLOT + B4N_NUMLOT + B4N_NMGOPE + B4N_CODRDA
			//B4O_FILIAL + B4O_SUSEP + B4O_CMPLOT + B4O_NUMLOT + B4O_NMGOPE + B4O_CODGRU + B4O_CODTAB + B4O_CODPRO + B4O_CODRDA
			//B4P_FILIAL + B4P_SUSEP + B4P_CMPLOT + B4P_NUMLOT + B4P_NMGOPE + B4P_CODPAD + B4P_CODPRO + B4P_CDCMER
			//B4U_FILIAL + B4U_SUSEP + B4U_CMPLOT + B4U_NUMLOT + B4U_NMGOPE + B4U_CDTBPC + B4U_CDPRPC + B4U_CDTBIT + B4U_CDPRIT
			( cAlias )->( dbSetOrder( 1 ) )
			
			if( ( cAlias )->( dbSeek( xFilial( cAlias ) + cChaveOri ) ) )
				while( ! ( cAlias )->( eof() ) .and. xFilial( cAlias ) + cChaveOri == xFilial( cAlias ) + ( cAlias )->&( cAlias + "_SUSEP" ) + ( cAlias )->&( cAlias + "_CMPLOT" ) + ( cAlias )->&( cAlias + "_NUMLOT" ) )
					aCampos := { }
			
					aadd( aCampos,{ ( cAlias ) + "_FILIAL"	,xFilial( cAlias )	} )	// filial
					aadd( aCampos,{ ( cAlias ) + "_SUSEP"	,cSusep 			} ) // operadora
					aadd( aCampos,{ ( cAlias ) + "_CMPLOT"	,cCmpLote 			} )	// competencia lote
					aadd( aCampos,{ ( cAlias ) + "_NUMLOT"	,cNumLote 			} )	// numero de lote
							
					lRet := gravaMonit( 5,aCampos,'MODEL_' + ( cAlias ),iif( ( cAlias ) == "B4M",'PLSM270','PLSM270' + ( cAlias ) ) )
					
					( cAlias )->( dbSkip() )
				endDo
			endIf
		next nx
	endIf
	
	//Ajusto lote original quando for excluido um lote de reenvio
	If lRet .And. cReenvio == "1"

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
	
	if( lRet )
		cMsg := "Exclusão efetuada com sucesso!" + CRLF + CRLF
		cMsg += "SUSEP: " + cSusep + CRLF
		cMsg += "Comp. Lote: " + cCmpLote + CRLF
		cMsg += "Num. Lote: " + cNumLote + CRLF
		
		msgInfo( cMsg )
	endIf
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
	"Esta é a opção que irá efetuar a leitura das tabelas de contas médicas do PLS," + CRLF +;
	"processar as informações encontradas de guias que foram criticadas" + CRLF +;
	"pelo arquivo de Retorno da ANS."
local aOpcoes	:= { "Processar","Cancelar" }
local nTaman	:= 3
local nOpc		:= aviso( cTitulo,cTexto,aOpcoes,nTaman )
local nOpcao	:= 1
local lRet		:= .T.
local nI

Private oProcess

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
	local aMesRef
	
	local cOperadora	:= space( 04 )
	local cAno			:= space( 04 )
	local cMes			:= space( 02 )
	local cLoteDe		:= space( 12 )
	local cLoteAte		:= space( 12 )
	local cANS			:= "1"
	local cGuiBlq		:= "0"
	
	local nEstorno		:= 2
	local nExclusao		:= 2
	
	aadd( aPergs,{ 1,"Operadora",cOperadora,"@!",'.T.','B39PLS',/*'.T.'*/,40,.T. } )
	aadd( aPergs,{ 1,"Ano Competência",cAno,"@R 9999",'.T.',,/*'.T.'*/,40,.T. } )
	aadd( aPergs,{ 1,"Mês Competência",cMes,"@R 99",'.T.',,/*'.T.'*/,40,.T. } )
	aadd( aPergs,{ 1,"Lote De" ,cLoteDe ,"@!",'.T.','',/*'.T.'*/,40,.F. } )
	aadd( aPergs,{ 1,"Lote Ate",cLoteAte,"@!",'.T.','',/*'.T.'*/,40,.T. } )
	
	if( paramBox( aPergs,"Parâmetros - Processa arquivo de envio ANS",__aRet,/*bOK*/,/*aButtons*/,/*lCentered*/,/*nPosX*/,/*nPosy*/,/*oDlgWizard*/,/*cLoad*/'PLSM270',/*lCanSave*/.T.,/*lUserSave*/.T. ) )
		//Vou ajustar o array de perguntas para o padrao da rotina
		Aadd(__aRet,"")//Protocolo De
		Aadd(__aRet,"")//Protocolo Ate
		Aadd(__aRet,"2")//Considera Guias Estornadas -> 2-Nao
		Aadd(__aRet,"2")//Gerar como exclusao -> 2-Nao
		Aadd(__aRet,"2")//Somente Us.Inf.ANS -> 2-Nao
		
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
	Local dDtPrGu	:= dDataBase
	
	B4N->(dbSetOrder(1)) // B4N_FILIAL, B4N_SUSEP, B4N_CMPLOT, B4N_NUMLOT, B4N_NMGOPE, B4N_CODRDA
	
	If !B4N->(MsSeek(xFilial("B4N") + aLote[3] + aLote[2] + aLote[1] + (cAlias)->(BD6_CODLDP+BD6_CODPEG+BD6_NUMERO) ))
		
		If B4N->(MsSeek(xFilial("B4N") + (cAlias)->(BA0_SUSEP) + cChave +  (cAlias)->(BD6_CODLDP+BD6_CODPEG+BD6_NUMERO) ))
			
			If (cAlias)->BD7_FASE == "4"
				dDtPrGu := STOD((cAlias)->(BD5_DTPAGT))
			Else//Fase 3
				dDtPrGu := STOD((cAlias)->(BD5_DTDIGI))
			EndIf
			
			// 	Código Nacional de Estabelecimento de Saúde
			If BB8->( dbSeek( xFilial("BB8")+(cAlias)->(BD7_CODRDA+BD6_CODOPE+ &(cAliasGui + "_CODLOC") ) ))
				If !Empty(BB8->BB8_CNES)
					cCNES		:= BB8->BB8_CNES
				EndIf
				cCodMunEx	:= Iif( !Empty( BB8->BB8_CODMUN ),BB8->BB8_CODMUN,(cAlias)->(BAU_MUN) )
			EndIf
			
			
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
			
			cAlter += IIf( B4N->B4N_NUMCNS == aUsuario[2,10]  	,"", "B4N_NUMCNS;")
			cAlter += IIf( B4N->B4N_SEXO   == aUsuario[2,11]  	,"", "B4N_SEXO;")
			cAlter += IIf( B4N->B4N_DATNAS == STOD(aUsuario[2,12])  ,"", "B4N_DATNAS;")
			cAlter += IIf( B4N->B4N_CDMNRS == aUsuario[2,13]  	,"", "B4N_CDMNRS;")
			cAlter += IIf( AllTrim(B4N->B4N_SCPRPS) == AllTrim(aUsuario[3]) 		,"", "B4N_SCPRPS;")
			cAlter += IIf( B4N->B4N_FORENV == (cAlias)->(BD6_TPGRV)  	,"", "B4N_FORENV;")
			cAlter += IIf( B4N->B4N_CODRDA == (cAlias)->(BD7_CODRDA)  	,"", "B4N_CODRDA;")
			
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
	
	B4N->( dbSetOrder( 1 ) ) //B4N_FILIAL + B4N_SUSEP + B4N_CMPLOT + B4N_NUMLOT + B4N_NMGOPE + B4N_CODRDA
	if( ! B4N->( dbSeek( xFilial( "B4N" ) + aLote[3] + aLote[2] + aLote[1] ) ) )
		aCampos := { }
		aadd( aCampos,{ "B4M_FILIAL"	,xFilial( "B4M" ) } )	// filial
		aadd( aCampos,{ "B4M_SUSEP"		,B4M->B4M_SUSEP } )		// operadora
		aadd( aCampos,{ "B4M_CMPLOT"	,B4M->B4M_CMPLOT } )	// competencia lote
		aadd( aCampos,{ "B4M_NUMLOT"	,B4M->B4M_NUMLOT } )	// numero de lote
		
		if( gravaMonit( 5,aCampos,'MODEL_B4M','PLSM270' ) )
			msgAlert( "Nenhuma Guia encontrada ao processar o envio de dados!" )
			lRetGui := .F.
		endIf
	endIf
	
Return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} procReenv
Envio do reprocessamento das criticas realizadas pela ANS

@author    Renan Sakai
@version   1.xx
@since     16/02/2017

/*/
//------------------------------------------------------------------------------------------
Static Function procReenv( lEnd )
Local cAlias	 := getNextAlias()
Local nOpcao	 := 1
Local aLote	     := {}
Local lEmpty	 := .T.
Local nQtdGui    := 0
Local cSusep     := ""
Local aLotesOri  := {}
Local cLotGrv    := ""

BA0->( dbSetOrder( 1 ) )	// BA0_FILIAL, BA0_CODIDE, BA0_CODINT
BA0->( dbSeek( xFilial( "BA0" ) + allTrim( __aRet[ 1 ] ) ) )
cSusep := BA0->BA0_SUSEP	
   
	
For nOpcao := 1 to 2
	
	If ( nOpcao == 1 ) //Primeiro processamento da guia BD5_LOTMOP e BD5_LOTMOF vazios
		
		BeginSql Alias cAlias
			
			SELECT
			//--< DADOS DO PROTOCOLO >---
			BCI_DATREC,
			//--< DADOS DA GUIA >---
			BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_TIPGUI, BD5_TPGRV, BD5_TIPADM, BD5_TIPPRE, BD5_NUMIMP, BD6_SEQIMP,
			BD6_TPGRV, BD5_INDACI, BD5_TIPATE, BD5_DTPAGT, BD6_VLRAPR, BD7_VLRMAN, BD5_TIPCON, BD7_MOTBLO, BD5_GUESTO, BD5_ESTORI, BD5_LOTMOE, BD5_LOTMOP,
			BD5_DATSOL, BD5.R_E_C_N_O_ REG, BD6_OPEORI, BD6_VLRPAG, BD6_VLRGLO, BD6_BLOCPA, BD7_PERCEN,
			//--< DADOS DA REDE DE ATENDIMENTO >---
			BD6_CODRDA, BD5_TIPPRE, BD5_CODLOC, BD5_LOCAL, BD5_CODESP, BD7_CODESP, BAU_MUN, BAU_OBRPTO, BAU_CODIGO, BAU_TIPPRE,
			//--< DADOS DO BENEFICIARIO >---
			BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO,
			//--< DADOS DO PROCEDIMENTO >---
			BD6_CODPRO, BD6_QTDPRO, BD6_DATPRO, BR8_TPPROC, BD7_VLRAPR, BD5_DATPRO, BD6_DENREG, BD6_FADENT, BD6_CODPAD, BD6_CODTAB, BD6_QTDAPR,
			BR8_CODPSA, BR8_CODPAD, BD7_DATPRO, B04_TIPO,
			//--< VALORES DE COPARTICIPACAO >---
			BD6_VLRPF, BD6_VLRTPF, BD7_VLRTPF,
			//--< VALORES DE PAGAMENTO >---
			BD7_VLRPAG, BD7_CODRDA, BD6_NFE, BD7_LIBERA, BD7_FASE, BD7_SITUAC, BD7_BLOPAG,BD7_RECSIP,
			//--< VALORES DE GLOSA >---
			BD7_VLRGLO, BD5_DTDIGI, BD5_LOTMOP,
			//--< CAMPOS DE CRITICA >---
			B4P_CMPLOT,B4P_NUMLOT
			
			FROM %table:BA0% BA0
			
			//TIPOS DE GUIA
			INNER JOIN %table:BCL% BCL
			ON BCL_FILIAL = %xfilial:BCL%
			AND BCL_CODOPE = BA0_CODIDE+BA0_CODINT
			AND BCL.%notDel%
			
			//LOCAIS DE ATENDIMENTO
			INNER JOIN %table:BCG% BCG
			ON BCG_FILIAL = %xfilial:BCG%
			AND BCG_CODOPE = BCL_CODOPE
			AND BCG.%notDel%
			
			//RDAs DA OPERADORA
			INNER JOIN %table:BAW% BAW
			ON BAW_FILIAL = %xfilial:BAW%
			AND BAW_CODINT = BCL_CODOPE
			AND BAW.%notDel%
			
			//RDA
			INNER JOIN %table:BAU% BAU
			ON BAU_FILIAL = %xfilial:BAU%
			//AND BAU_CODIGO BETWEEN %exp:__aRet[ 4 ]% AND %exp:__aRet[ 5 ]% //RDA de ? RDA ate ?
			AND BAU_CODIGO = BAW_CODIGO
			AND BAU.%notDel%
			
			//PROTOCOLOS (indice F - BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODRDA+BCI_TIPGUI+DTOS(BCI_DTDIGI) )
			INNER JOIN %table:BCI% BCI
			ON BCI_FILIAL = %xfilial:BCI%
			//AND BCI_CODPEG BETWEEN %exp:__aRet[ 6 ]% AND %exp:__aRet[ 7 ]% //Protocolo de ? Protocolo ate ?
			AND BCI_CODOPE = BCL_CODOPE
			AND BCI_CODLDP = BCG_CODLDP
			AND BCI_CODRDA = BAU_CODIGO
			AND BCI_TIPGUI = BCL_TIPGUI
			//AND BCI_DTDIGI BETWEEN %exp:__aRet[ 2 ] + __aRet[ 3 ] + '01'% AND %exp:__aRet[ 2 ] + __aRet[ 3 ] + '31'%
			AND BCI.%notDel%
			
			INNER JOIN %table:BD5% BD5
			ON BD5_FILIAL = %xfilial:BD5%
			AND BD5_CODOPE = BCI_CODOPE
			AND BD5_CODLDP = BCI_CODLDP
			AND BD5_CODPEG = BCI_CODPEG
			AND BD5_CODRDA = BCI_CODRDA
			AND BD5_SITUAC <> '2'//1=Ativa;2=Cancelada;3=Bloqueada
			AND BD5_FASE IN ('3','4')
			AND BD5_LOTMOP BETWEEN %exp:__aRet[ 2 ]+__aRet[ 3 ]+__aRet[ 4 ]% AND %exp:__aRet[ 2 ]+__aRet[ 3 ]+__aRet[ 5 ]%
			AND BD5.%notDel%
			
			INNER JOIN %table:BD6% BD6
			ON BD6_FILIAL = %xfilial:BD6%
			AND BD6_CODOPE = BD5_CODOPE
			AND BD6_CODLDP = BD5_CODLDP
			AND BD6_CODPEG = BD5_CODPEG
			AND BD6_NUMERO = BD5_NUMERO
			AND BD6_ORIMOV = BD5_ORIMOV
			AND BD6.%notDel%
			
			INNER JOIN %table:BD7% BD7
			ON BD7_FILIAL = %xfilial:BD7%
			AND BD7_CODOPE = BD6_CODOPE
			AND BD7_CODLDP = BD6_CODLDP
			AND BD7_CODPEG = BD6_CODPEG
			AND BD7_NUMERO = BD6_NUMERO
			AND BD7_ORIMOV = BD6_ORIMOV
			AND BD7_SEQUEN = BD6_SEQUEN
			AND BD7_BLOPAG <> '1'
			AND BD7_VLRPAG > 0
			AND BD7.%notDel%
			
			INNER JOIN %table:B4M% B4M
			ON B4M_FILIAL = %xfilial:B4M%
			AND B4M_SUSEP  = %exp:cSusep%
			AND B4M_CMPLOT = %exp:__aRet[ 2 ]+__aRet[ 3 ]%
			AND B4M_NUMLOT BETWEEN %exp:__aRet[ 4 ]% AND %exp:__aRet[ 5 ]%
			AND B4M_STATUS NOT IN ('8','9')
			AND B4M.%notDel%
			
			INNER JOIN %table:B4P% B4P
			ON B4P_FILIAL = %xfilial:B4P%
			AND B4P_SUSEP  = %exp:cSusep%
			AND B4P_CMPLOT = %exp:__aRet[ 2 ]+__aRet[ 3 ]%
			AND B4P_NUMLOT = B4M_NUMLOT
			AND B4P_NMGOPE = BD5_CODLDP+BD5_CODPEG+BD5_NUMERO
			AND B4P_ORIERR = '2'
			AND B4P.%notDel%        
						
			INNER JOIN %table:BR8% BR8
			ON BR8.BR8_FILIAL = BD6.BD6_FILIAL
			AND BR8.BR8_CODPAD = BD6.BD6_CODPAD
			AND BR8.BR8_CODPSA = BD6.BD6_CODPRO
			AND BR8.%notDel%
			
			LEFT OUTER JOIN %table:B04% B04
			ON B04.B04_FILIAL = BD6.BD6_FILIAL
			AND B04.B04_CODIGO = BD6.BD6_DENREG
			AND B04.%notDel%
			
			WHERE BA0_FILIAL = %xfilial:BA0%
			AND BA0_CODIDE + BA0_CODINT  = %exp:__aRet[ 1 ]%
			AND BA0.%notDel%
			
			GROUP BY
			
			BCI_DATREC, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_TIPGUI, BD5_TPGRV, BD5_TIPADM, BD5_TIPPRE, BD5_NUMIMP, BD6_SEQIMP,
			BD6_TPGRV, BD5_INDACI, BD5_TIPATE, BD5_DTPAGT, BD6_VLRAPR, BD7_VLRMAN, BD5_TIPCON, BD7_MOTBLO, BD5_GUESTO, BD5_ESTORI, BD5_LOTMOE, BD5_LOTMOP,
			BD5_DATSOL, BD5.R_E_C_N_O_, BD6_OPEORI, BD6_VLRPAG, BD6_VLRGLO, BD6_BLOCPA, BD7_PERCEN,
			BD6_CODRDA, BD5_TIPPRE, BD5_CODLOC, BD5_LOCAL, BD5_CODESP, BD7_CODESP, BAU_MUN, BAU_OBRPTO, BAU_CODIGO, BAU_TIPPRE,
			BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO,
			BD6_CODPRO, BD6_QTDPRO, BD6_DATPRO, BR8_TPPROC, BD7_VLRAPR, BD5_DATPRO, BD6_DENREG, BD6_FADENT, BD6_CODPAD, BD6_CODTAB, BD6_QTDAPR,
			BR8_CODPSA, BR8_CODPAD, BD7_DATPRO, B04_TIPO,
			BD6_VLRPF, BD6_VLRTPF, BD7_VLRTPF,
			BD7_VLRPAG, BD7_CODRDA, BD6_NFE, BD7_LIBERA, BD7_FASE, BD7_SITUAC, BD7_BLOPAG,BD7_RECSIP,
			BD7_VLRGLO, BD5_DTDIGI, BD5_LOTMOP, B4P_CMPLOT, B4P_NUMLOT
			
		EndSQL
		
		
	elseif nOpcao == 2 
		
		BeginSql Alias cAlias
			
			SELECT
			//--< DADOS DO PROTOCOLO >---
			BCI_DATREC,
			//--< DADOS DA GUIA >---
			BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_TIPGUI, BE4A.BE4_TIPADM, BE4A.BE4_TIPPRE, BE4A.BE4_NUMIMP, BD6_SEQIMP, BD6_TPGRV, BE4A.BE4_DTFIMF,
			BD6_VLRAPR, BD7_VLRMAN, BE4A.BE4_DTDIGI, BE4A.BE4_DTPAGT, BE4A.BE4_DTALTA, BE4A.BE4_CODOPE, BE4A.BE4_ANOINT, BE4A.BE4_MESINT, BE4A.BE4_NUMINT, BE4A.BE4_GRPINT, BE4A.BE4_REGINT, BE4A.BE4_CIDREA,
			BE4A.BE4_CID, BE4A.BE4_TIPALT, BE4A.BE4_ATERNA, BE4A.BE4_NRDCNV, BE4A.BE4_NRDCOB, BE4A.BE4_TIPFAT, BE4A.BE4_INDACI, BE4A.BE4_PRVINT, BD7_MOTBLO, BE4A.BE4_CODPEG, BE4A.BE4_CODLDP,
			BE4A.BE4_NUMERO, BE4A.BE4_GUIINT, BE4A.BE4_GUESTO, BE4A.BE4_ESTORI, BE4A.BE4_LOTMOE, BE4A.BE4_LOTMOP, BE4A.R_E_C_N_O_ REG, BD6_OPEORI, BD6_VLRPAG, BD6_VLRGLO, BD6_BLOCPA,
			//--< DADOS DA SOLICITACAO >---
			BE4B.BE4_DTDIGI DTSOLINT,
			//--< DADOS DA REDE DE ATENDIMENTO >---
			BD6_CODRDA, BE4A.BE4_CODLOC, BE4A.BE4_LOCAL, BE4A.BE4_CODESP, BD7_CODESP, BAU_MUN, BAU_OBRPTO, BAU_CODIGO, BAU_TIPPRE,
			//--< DADOS DO BENEFICIARIO >---
			BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO,
			//--< DADOS DO PROCEDIMENTO >---
			BD6_CODPRO, BD6_QTDPRO, BD6_DATPRO, BR8_TPPROC, BD7_VLRAPR, BD6_DENREG, BD6_FADENT, BD6_CODPAD, BD6_CODTAB, BE4A.BE4_DTINIF, BD6_QTDAPR,
			BE4A.BE4_DATPRO, BD6_SEQUEN, BR8_TIPDIA, BR8_CODPSA, BR8_CODPAD, BD7_DATPRO, B04_TIPO,
			//--< VALORES DE COPARTICIPACAO >---
			BD6_VLRPF, BD6_VLRTPF, BD7_VLRTPF,
			//--< VALORES DE PAGAMENTO >---
			BD7_VLRPAG, BD7_CODRDA, BD6_NFE, BD7_LIBERA, BD7_FASE, BD7_SITUAC, BD7_BLOPAG, BD7_PERCEN,
			//--< VALORES DE GLOSA >---
			BD7_VLRGLO,
			//--< CAMPOS DE CRITICA >---
			B4P_CMPLOT,B4P_NUMLOT
			
			FROM %table:BA0% BA0
			
			//TIPOS DE GUIA
			INNER JOIN %table:BCL% BCL
			ON BCL_FILIAL = %xfilial:BCL%
			AND BCL_CODOPE = BA0_CODIDE+BA0_CODINT
			AND BCL.%notDel%
			
			//LOCAIS DE ATENDIMENTO
			INNER JOIN %table:BCG% BCG
			ON BCG_FILIAL = %xfilial:BCG%
			AND BCG_CODOPE = BCL_CODOPE
			AND BCG.%notDel%
			
			//RDAs DA OPERADORA
			INNER JOIN %table:BAW% BAW
			ON BAW_FILIAL = %xfilial:BAW%
			AND BAW_CODINT = BCL_CODOPE
			AND BAW.%notDel%
			
			//RDA
			INNER JOIN %table:BAU% BAU
			ON BAU_FILIAL = %xfilial:BAU%
			//AND BAU_CODIGO BETWEEN %exp:__aRet[ 4 ]% AND %exp:__aRet[ 5 ]% //RDA de ? RDA ate ?
			AND BAU_CODIGO = BAW_CODIGO
			AND BAU.%notDel%
			
			//PROTOCOLOS (indice F - BCI_FILIAL+BCI_CODOPE+BCI_CODLDP+BCI_CODRDA+BCI_TIPGUI+DTOS(BCI_DTDIGI) )
			INNER JOIN %table:BCI% BCI
			ON BCI_FILIAL = %xfilial:BCI%
			//AND BCI_CODPEG BETWEEN %exp:__aRet[ 6 ]% AND %exp:__aRet[ 7 ]% //Protocolo de ? Protocolo ate ?
			AND BCI_CODOPE = BCL_CODOPE
			AND BCI_CODLDP = BCG_CODLDP
			AND BCI_CODRDA = BAU_CODIGO
			AND BCI_TIPGUI = BCL_TIPGUI
			//AND BCI_DTDIGI BETWEEN %exp:__aRet[ 2 ] + __aRet[ 3 ] + '01'% AND %exp:__aRet[ 2 ] + __aRet[ 3 ] + '31'%
			AND BCI.%notDel%
			
			//Resumo, Honoario e SADT
			INNER JOIN %table:BE4% BE4A
			ON BE4A.BE4_FILIAL = %xfilial:BE4%
			AND BE4A.BE4_CODOPE = BCI_CODOPE
			AND BE4A.BE4_CODLDP = BCI_CODLDP
			AND BE4A.BE4_CODPEG = BCI_CODPEG
			AND BE4A.BE4_CODRDA = BCI_CODRDA
			AND BE4A.BE4_SITUAC <> '2'//1=Ativa;2=Cancelada;3=Bloqueada
			AND BE4A.BE4_FASE IN ('3','4')
			AND BE4A.BE4_LOTMOP BETWEEN %exp:__aRet[ 2 ]+__aRet[ 3 ]+__aRet[ 4 ]% AND %exp:__aRet[ 2 ]+__aRet[ 3 ]+__aRet[ 5 ]%
			AND BE4A.BE4_TIPGUI <> '03'
			AND BE4A.%notDel%
			
			//Solicitacao de internacao
			LEFT JOIN %table:BE4% BE4B
			ON BE4B.BE4_FILIAL = BE4A.BE4_FILIAL
			AND BE4B.BE4_CODOPE = SUBSTRING(BE4A.BE4_GUIINT,01,4)
			AND BE4B.BE4_CODLDP = SUBSTRING(BE4A.BE4_GUIINT,05,4)
			AND BE4B.BE4_CODPEG = SUBSTRING(BE4A.BE4_GUIINT,09,8)
			AND BE4B.BE4_NUMERO = SUBSTRING(BE4A.BE4_GUIINT,17,8)
			AND BE4B.BE4_TIPGUI = '03'
			AND BE4B.%notDel%
			
			INNER JOIN %table:BD6% BD6
			ON BD6_FILIAL = %xfilial:BD6%
			AND BD6_CODOPE = BE4A.BE4_CODOPE
			AND BD6_CODLDP = BE4A.BE4_CODLDP
			AND BD6_CODPEG = BE4A.BE4_CODPEG
			AND BD6_NUMERO = BE4A.BE4_NUMERO
			AND BD6_ORIMOV = BE4A.BE4_ORIMOV
			AND BD6.%notDel%
			
			INNER JOIN %table:BD7% BD7
			ON BD7_FILIAL = %xfilial:BD7%
			AND BD7_CODOPE = BD6_CODOPE
			AND BD7_CODLDP = BD6_CODLDP
			AND BD7_CODPEG = BD6_CODPEG
			AND BD7_NUMERO = BD6_NUMERO
			AND BD7_ORIMOV = BD6_ORIMOV
			AND BD7_SEQUEN = BD6_SEQUEN
			AND BD7_BLOPAG <> '1'
			AND BD7_VLRPAG > 0
			AND BD7.%notDel%
			
			INNER JOIN %table:B4M% B4M
			ON B4M_FILIAL = %xfilial:B4M%
			AND B4M_SUSEP  = %exp:cSusep%
			AND B4M_CMPLOT = %exp:__aRet[ 2 ]+__aRet[ 3 ]%
			AND B4M_NUMLOT BETWEEN %exp:__aRet[ 4 ]% AND %exp:__aRet[ 5 ]%
			AND B4M_STATUS NOT IN ('8','9')
			AND B4M.%notDel%
			
			INNER JOIN %table:B4P% B4P
			ON B4P_FILIAL = %xfilial:B4P%
			AND B4P_SUSEP  = %exp:cSusep%
			AND B4P_CMPLOT = %exp:__aRet[ 2 ]+__aRet[ 3 ]%
			AND B4P_NUMLOT = B4M_NUMLOT
			AND B4P_NMGOPE = BE4A.BE4_CODLDP+BE4A.BE4_CODPEG+BE4A.BE4_NUMERO
			AND B4P_ORIERR = '2'
			AND B4P.%notDel%
	
			INNER JOIN %table:BR8% BR8
			ON BR8.BR8_FILIAL = BD6.BD6_FILIAL
			AND BR8.BR8_CODPAD = BD6.BD6_CODPAD
			AND BR8.BR8_CODPSA = BD6.BD6_CODPRO
			AND BR8.%notDel%
			
			LEFT OUTER JOIN %table:B04% B04
			ON B04.B04_FILIAL = BD6.BD6_FILIAL
			AND B04.B04_CODIGO = BD6.BD6_DENREG
			AND B04.%notDel%
			
			WHERE BA0_FILIAL = %xfilial:BA0%
			AND BA0_CODIDE + BA0_CODINT  = %exp:__aRet[ 1 ]%
			AND BA0.%notDel%
			
			GROUP BY
			
			BCI_DATREC,BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_TIPGUI, BE4A.BE4_TIPADM, BE4A.BE4_TIPPRE, BE4A.BE4_NUMIMP, BD6_SEQIMP, BD6_TPGRV, BE4A.BE4_DTFIMF,
			BD6_VLRAPR, BD7_VLRMAN, BE4A.BE4_DTDIGI, BE4A.BE4_DTPAGT, BE4A.BE4_DTALTA, BE4A.BE4_CODOPE, BE4A.BE4_ANOINT, BE4A.BE4_MESINT, BE4A.BE4_NUMINT, BE4A.BE4_GRPINT, BE4A.BE4_REGINT, BE4A.BE4_CIDREA,
			BE4A.BE4_CID, BE4A.BE4_TIPALT, BE4A.BE4_ATERNA, BE4A.BE4_NRDCNV, BE4A.BE4_NRDCOB, BE4A.BE4_TIPFAT, BE4A.BE4_INDACI, BE4A.BE4_PRVINT, BD7_MOTBLO, BE4A.BE4_CODPEG, BE4A.BE4_CODLDP,
			BE4A.BE4_NUMERO, BE4A.BE4_GUIINT, BE4A.BE4_GUESTO, BE4A.BE4_ESTORI, BE4A.BE4_LOTMOE, BE4A.BE4_LOTMOP, BE4A.R_E_C_N_O_, BD6_OPEORI, BD6_VLRPAG, BD6_VLRGLO, BD6_BLOCPA,
			BE4B.BE4_DTDIGI, BD6_CODRDA, BE4A.BE4_CODLOC, BE4A.BE4_LOCAL, BE4A.BE4_CODESP, BD7_CODESP, BAU_MUN, BAU_OBRPTO, BAU_CODIGO, BAU_TIPPRE,
			BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO,
			BD6_CODPRO, BD6_QTDPRO, BD6_DATPRO, BR8_TPPROC, BD7_VLRAPR, BD6_DENREG, BD6_FADENT, BD6_CODPAD, BD6_CODTAB, BE4A.BE4_DTINIF, BD6_QTDAPR,
			BE4A.BE4_DATPRO, BD6_SEQUEN, BR8_TIPDIA, BR8_CODPSA, BR8_CODPAD, BD7_DATPRO, B04_TIPO,
			BD6_VLRPF, BD6_VLRTPF, BD7_VLRTPF,
			BD7_VLRPAG, BD7_CODRDA, BD6_NFE, BD7_LIBERA, BD7_FASE, BD7_SITUAC, BD7_BLOPAG, BD7_PERCEN,
			BD7_VLRGLO,B4P_CMPLOT,B4P_NUMLOT
			
		EndSql
		
	EndIf
	
	cDebug := getLastQuery()[ 2 ]		//Para debugar a query
	
	( cAlias )->( dbGoTop() )
	
	//Se retorno vazio para nOpcao 2 (reenvio de lotes), entro na rotina para encerrar o lote
	If ( cAlias )->( Eof() ) .And. nOpcao == 2
		processaDados( cAlias,lEnd,nOpcao,@aLote,@lEmpty,@nQtdGui,2,aLotesOri,@cLotGrv )
	Else
		While ( cAlias )->( !eof() )
			lEmpty := .F.
			processaDados( cAlias,lEnd,nOpcao,@aLote,@lEmpty,@nQtdGui,2,aLotesOri,@cLotGrv )
		EndDo
	EndIf
	
	( cAlias )->( dbCloseArea() )
Next

Return
