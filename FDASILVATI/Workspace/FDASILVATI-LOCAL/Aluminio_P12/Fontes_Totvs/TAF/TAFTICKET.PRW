#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TAFTICKET.CH"

// --------------------------------------------------------------------------------------------------------
//DEFINIÇÕES DE LAYOUT DO ARQUIVO LAYOUT.DEF
#DEFINE Z1_LAYOUT		01
#DEFINE Z1_DESC		02
#DEFINE Z1_ADAPT		03
#DEFINE Z1_TABLE		04
#DEFINE Z1_DESTAB		05
#DEFINE Z1_ORDER		06
#DEFINE Z1_MVCOPT		07
#DEFINE Z1_MVCMET		08
#DEFINE Z1_CHANELS	09

#DEFINE Z2_CHANEL		01
#DEFINE Z2_SUPER		02
#DEFINE Z3_RELAC		03
#DEFINE Z3_DESC		04
#DEFINE Z3_IDOUT		05
#DEFINE Z3_OCCURS		06
#DEFINE Z3_ORDER		07
#DEFINE Z3_FIELDS		08

#DEFINE Z4_SEQ		01
#DEFINE Z4_FIELD		02
#DEFINE Z4_DESC		03
#DEFINE Z4_TYPFLD		04
#DEFINE Z4_SOURCE		05
#DEFINE Z4_EXEC		06

STATIC	aCodErro	:=	TAFCodErr()
STATIC	aLayXAlias	:=	{}

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFTicket

Gerenciador de informações de integração e validação.

@Param		lInteg	->	Informa se rotina foi chamada via Job 2.
			lValid	->	Informa se rotina foi chamada via Job 3.

@Author	Felipe C. Seolin
@Since		06/04/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Function TAFTicket( lInteg, lValid )

Local oDlg			:=	Nil
Local oLayer		:=	Nil
Local oPanel04	:=	Nil
Local nI			:=	0
Local aSize		:=	FWGetDialogSize( oMainWnd )
Local aErros  	:= {}

Private oChart01		:=	Nil
Private oChart02		:=	Nil
Private oBrowse01		:=	Nil
Private oBrowse02		:=	Nil
Private cDataDe		:=	SToD( "  /  /    " )
Private cDataAte		:=	SToD( "  /  /    " )
Private cST2Alias		:=	GetNextAlias()
Private cXERPAlias	:=	GetNextAlias()
Private aArqTemp		:=	{}
Private aIndTemp		:=	{}

Default lInteg	:=	.F.
Default lValid	:=	.F.

xTAFCriaTB(,,"TAFST2" ,cST2Alias,,,,,,,,@aErros )
xTAFCriaTB(,,"TAFXERP",cXERPAlias,,,,,,,,@aErros )

If !Empty( aErros )
	Aviso( STR0012, aErros[1,6], { STR0013 }, 3 ) //##"Erro Encontrado" ##"Ok"
Else
	oDlg := MsDialog():New( aSize[1], aSize[2], aSize[3], aSize[4], STR0001,,,, nOr( WS_VISIBLE, WS_POPUP ),,,,, .T.,,,, .F. ) //"Gerenciador de Integração e Validação"

	oLayer := FWLayer():New()

	oLayer:Init( oDlg, .T. )

	oLayer:AddLine( "LINE01", 35 )
	oLayer:AddLine( "LINE02", 65 )

	oLayer:AddCollumn( "BOX01", 22,, "LINE01" )
	oLayer:AddCollumn( "BOX02", 39,, "LINE01" )
	oLayer:AddCollumn( "BOX03", 39,, "LINE01" )
	oLayer:AddCollumn( "BOX04", 100,, "LINE02" )

	oLayer:AddWindow( "BOX01", "PANEL01", STR0002, 100, .F.,,, "LINE01" ) //"Filtros"
	oLayer:AddWindow( "BOX02", "PANEL02", STR0003, 100, .F.,,, "LINE01" ) //"Gráfico Ticket - Por Lote"
	oLayer:AddWindow( "BOX03", "PANEL03", STR0004, 100, .F.,,, "LINE01" ) //"Gráfico Ticket - Por Registro"
	oLayer:AddWindow( "BOX04", "PANEL04", STR0065, 100, .F.,,, "LINE02" ) //"Monitor"

	If lInteg
		aTFolder := { STR0005 } //"Monitor de Integração"
	ElseIf lValid
		aTFolder := { STR0006 } //"Monitor de Validação"
	Else
		aTFolder := { STR0005, STR0006 } //##"Monitor de Integração" ##"Monitor de Validação"
	EndIf

	oPanel04 := oLayer:GetWinPanel( "BOX04", "PANEL04", "LINE02" )

	oFolder := TFolder():New( 0, 0, aTFolder,, oPanel04,,,, .T.,, oPanel04:nWidth / 2, oPanel04:nHeight / 2 )

	FPanel01( oLayer:GetWinPanel( "BOX01", "PANEL01", "LINE01" ) ) //Contrução do Painel de Filtros
	FPanel02( oLayer:GetWinPanel( "BOX02", "PANEL02", "LINE01" ) ) //Contrução do Painel de Gráfico Ticket - Por Lote
	FPanel03( oLayer:GetWinPanel( "BOX03", "PANEL03", "LINE01" ) ) //Contrução do Painel de Gráfico Ticket - Por Registro

	If lInteg
		FPanel04( oFolder:aDialogs[1] ) //Contrução do Painel de Monitor de Integração
	ElseIf lValid
		FPanel05( oFolder:aDialogs[1] ) //Contrução do Painel de Monitor de Validação
	Else
		FPanel04( oFolder:aDialogs[1] ) //Contrução do Painel de Monitor de Integração
		FPanel05( oFolder:aDialogs[2] ) //Contrução do Painel de Monitor de Validação
	EndIf

	oDlg:Activate()

	( cST2Alias )->( DBCloseArea() )
	( cXERPAlias )->( DBCloseArea() )

	//----------------------------
	// Apaga arquivos temporários
	//----------------------------
	For nI := 1 to Len( aArqTemp )
		( aArqTemp[nI] )->( DBCloseArea() )
		FErase( aArqTemp[nI] + GetDBExtension() )
	Next nI

	//---------------------------
	// Apaga índices temporários
	//---------------------------
	For nI := 1 to Len( aIndTemp )
		FErase( aIndTemp[nI] + OrdBagExt() )
	Next nI

	TAFEncArr( @aSize )
	TAFEncArr( @aErros )
	TAFEncArr( @aArqTemp )
	TAFEncArr( @aIndTemp )

EndIf

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} FPanel01

Painel de Filtros.

@Param		oPanel	->	Janela para criação de interface

@Author	Felipe C. Seolin
@Since		09/04/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FPanel01( oPanel )

Local nStrip	:=	0
Local nTop		:=	0
Local nLeft	:=	0
Local nHeight	:=	0
Local nWidth	:=	0
Local bButton	:=	{ || Processa( { || FUpdPanel( .T., .T., .T., .T. ), STR0007, STR0008 } ) } //##"Processando" ##"Aplicando Filtros"

/*Divido o painél em 6 faixas verticais, onde 3 faixas estarão livres e 3 com objetos
 --------------------
|						|
 --------------------
|	Data de			|
 --------------------
|	Data Até			|
 --------------------
|						|
 --------------------
|			Aplicar	|
 --------------------
|						|
 --------------------
*/
nStrip := oPanel:nHeight / 6

//Altura dos objetos de acordo com o tamanho total do painél
//Fator de 25 encontrado manualmente
nHeight := oPanel:nHeight / 25

//Posição do primeiro objeto, utilizando a faixa 2 do painél
nTop := nStrip / 2

//Posição a esquerda dos objetos Say e Get
//Fator de 1.6 encontrado manualmente
nLeft := oPanel:nLeft * 1.6

//Largura dos objetos Say e Get
//Fator de 2.33 encontrado manualmente
nWidth := oPanel:nWidth / 2.33

TSay():New( nTop, nLeft, { || STR0009 }, oPanel,,,,,, .T.,,, nWidth, nHeight ) //"Data De "

//Soma a altura da faixa para a posição do Get do primeiro objeto, ainda utilizando a faixa 2 do painél
@nTop + nHeight,nLeft MSGET cDataDe  PICTURE "@D" SIZE nWidth, nHeight OF oPanel PIXEL HASBUTTON

//Utiliza fator para encontrar melhor posição do segundo objeto, na faixa 3 do painél
//Fator de 0.75 encontrado manualmente
nTop += nStrip * 0.75

TSay():New( nTop, nLeft, { || STR0010 }, oPanel,,,,,, .T.,,, nWidth, nHeight ) //"Data Até"

//Soma a altura da faixa para a posição do Get do segundo objeto, ainda utilizando a faixa 3 do painél
@nTop + nHeight,nLeft MSGET cDataAte PICTURE "@D" SIZE nWidth, nHeight OF oPanel PIXEL HASBUTTON

//Utiliza soma de faixa para posicionar o objeto Button na Faixa 5
nTop += nStrip

//Posição a esquerda do objeto Button
//Fator de 11.16 encontrado manualmente
nLeft := oPanel:nLeft * 11.16

//Largura do objeto Button
//Fator de 5.14 encontrado manualmente
nWidth := oPanel:nWidth / 5.14

TButton():New( nTop, nLeft, STR0011, oPanel, bButton, nWidth, nHeight,,,, .T. ) //"Aplicar"

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} FPanel02

Painel de Gráfico Ticket - Por Lote.

@Param		oPanel	->	Janela para criação de interface

@Author	Felipe C. Seolin
@Since		06/04/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FPanel02( oPanel )

Local nI		:=	0
Local aSeries	:=	FGetSeries( "PANEL02" )

oChart01 := FWChartFactory():New()
oChart01:SetOwner( oPanel )
oChart01:SetChartDefault( NEWPIECHART )
oChart01:SetLegend( CONTROL_ALIGN_LEFT )

For nI := 1 to Len( aSeries )
	oChart01:AddSerie( aSeries[nI,1], aSeries[nI,2] )
Next nI

oChart01:Activate()

TAFEncArr( @aSeries )

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} FPanel03

Painel de Gráfico Ticket - Por Registro.

@Param		oPanel	->	Janela para criação de interface

@Author	Felipe C. Seolin
@Since		06/04/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FPanel03( oPanel )

Local nI		:=	0
Local aSeries	:=	FGetSeries( "PANEL03" )

oChart02 := FWChartFactory():New()
oChart02:SetOwner( oPanel )
oChart02:SetChartDefault( NEWPIECHART )
oChart02:SetLegend( CONTROL_ALIGN_LEFT )

For nI := 1 to Len( aSeries )
	oChart02:AddSerie( aSeries[nI,1], aSeries[nI,2] )
Next nI

oChart02:Activate()

TAFEncArr( @aSeries )

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} FPanel04

Painel de Monitor de Integração.

@Param		oPanel	->	Janela para criação de interface

@Author	Felipe C. Seolin
@Since		07/04/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FPanel04( oPanel )

Local cAlias		:=	""
Local cSql			:=	FGetQuery( "PANEL04" )
Local nI			:=	0
Local aStruct		:=	FGetStruct( "PANEL04", @cAlias, cSql )
Local bExpandir	:=	{ || Iif( ( oBrowse01:Alias() )->( !Eof() ), Processa( { || ( FBrwView( oBrowse01 ), FUpdPanel( .T., .T., .T., .T. ) ), STR0007, STR0014 } ), ) } //##"Processando" ##"Construindo Interface"
Local bExcluir	:=	{ || Iif( ( oBrowse01:Alias() )->( !Eof() ), FDirect( oBrowse01 ), ) }
Local bAtualizar	:=	{ || Processa( { || FUpdPanel( ,, .T. ), STR0007, STR0020 } ) } //##"Processando" ##"Atualizando Informações"

oBrowse01 := FWFormBrowse():New()
oBrowse01:SetOwner( oPanel )
oBrowse01:SetDataTable()
oBrowse01:SetAlias( cAlias )
oBrowse01:SetTemporary()
oBrowse01:DisableDetails()
oBrowse01:DisableReport()
oBrowse01:DisableConfig()
oBrowse01:SetSeek()
oBrowse01:SetDBFFilter() 
oBrowse01:SetUseFilter()
oBrowse01:SetDoubleClick( bExpandir )

For nI := 1 to Len( aStruct[1] )
	oBrowse01:AddLegend( aStruct[1,nI,1], aStruct[1,nI,2], aStruct[1,nI,3] )
Next nI

oBrowse01:SetColumns( aStruct[2] )

oBrowse01:AddButton( STR0017, bExcluir ) //"Excluir"
oBrowse01:AddButton( STR0018, bExpandir ) //"Expandir"
oBrowse01:AddButton( STR0019, bAtualizar ) //"Atualizar"

oBrowse01:Activate()

TAFEncArr( @aStruct )

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} FDirect

Direciona a operação desejado pelo usuário.

@Param		oBrowse01	- Browse em execução

@Author	Felipe C. Seolin
@Since		19/12/2016
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FDirect( oBrowse01 )

Local cAlias		:=	oBrowse01:Alias()
Local nOperation	:=	0
Local lExec		:=	FSelect( @nOperation )

If lExec
	If nOperation == 1 //Excluir Ticket e Registros da Base
		If MsgYesNo( STR0155, STR0103 ) //##"Esta opção excluirá o Ticket e todos os registros pertencentes a ele permanentemente da base de dados. Deseja confirmar a operação?" ##"Atenção"
			Processa( { || ( TAFDelTicket( { ( cAlias )->TAFTICKET } ), FUpdPanel( .T., .T., .T., .T. ) ), STR0007, STR0163 } ) //##"Processando" ##"Executando Rotina de Exclusão"
		EndIf
	ElseIf nOperation == 2 //Excluir apenas os Registros da Base
		Processa( { || ( FBrwMark( oBrowse01 ), FUpdPanel( .T., .T., .T., .T. ) ), STR0007, STR0014 } ) //##"Processando" ##"Construindo Interface"
	EndIf
EndIf

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} FSelect

Interface de seleção da opção de exclusão do Ticket.

@Param		nOperation	- Operação a ser executada

@Return	lRet		- Indica se a interface foi encerrada por ação em botão

@Author	Felipe C. Seolin
@Since		19/12/2016
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FSelect( nOperation )

Local oDialog		:=	Nil
Local oMultiGet	:=	Nil
Local cEnter		:=	Chr( 13 ) + Chr( 10 )
Local cTexto		:=	""
Local nTop			:=	0
Local nLeft		:=	0
Local aSize		:=	FWGetDialogSize( oMainWnd )
Local aRadio		:=	{}
Local aTexto		:=	{}
Local lRet			:=	.F.

nTop	:=	( aSize[1] + aSize[3] ) / 5
nLeft	:=	( aSize[2] + aSize[4] ) / 5

aAdd( aRadio, STR0156 ) //"Excluir Ticket e Registros da Base de Dados"
aAdd( aRadio, STR0157 ) //"Excluir apenas os Registros da Base de Dados"

aAdd( aTexto, STR0156 + cEnter + cEnter + STR0158 ) //##"Excluir Ticket e Registros da Base de Dados" ##"Selecionando esta opção, o Ticket será excluído, assim como todos os registros pertencentes a ele."
aAdd( aTexto, STR0157 + cEnter + cEnter + STR0159 ) //##"Excluir apenas os Registros da Base de Dados" ##"Selecionando esta opção, o Ticket permanecerá na base de dados, mas todos os registros pertencentes a ele serão excluídos."

oDialog := MsDialog():New( nTop, nLeft, 390, 600, STR0017,,,,,,,,, .T.,,,, .F. ) //"Excluir"

TRadMenu():New( 010, 010, aRadio, { |x| Iif( PCount() == 0, nOperation, nOperation := x ) }, oDialog,, { || cTexto := aTexto[nOperation], oMultiGet:Refresh() },,,,,, 200, 030,,,, .T. )

oMultiGet := TMultiGet():New( 035, 010, { || cTexto }, oDialog, 160, 050,, .T. ,,,, .T.,,,,,, .T.,,,,, .T. )

TButton():New( 095, 100, STR0160, oDialog, { || Iif( lRet := ValidOk( nOperation ), oDialog:End(), ) }, 030, 012,,,, .T. ) //"Confirmar"
TButton():New( 095, 140, STR0161, oDialog, { || oDialog:End() }, 030, 012,,,, .T. ) //"Cancelar"

oDialog:Activate()

TAFEncArr( @aSize )
TAFEncArr( @aRadio )
TAFEncArr( @aTexto )

Return( lRet )

//---------------------------------------------------------------------
/*/{Protheus.doc} ValidOk

Validação da seleção da opção de exclusão do Ticket.

@Param		nOperation	- Item selecionado

@Return	lRet		- Indica se todas as condições foram respeitadas

@Author	Felipe C. Seolin
@Since		19/12/2016
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function ValidOk( nOperation )

Local lRet	:=	.T.

If nOperation <= 0
	MsgInfo( STR0162 ) //"Selecione uma operação para confirmar."
	lRet := .F.
EndIf

Return( lRet )

//---------------------------------------------------------------------
/*/{Protheus.doc} FPanel05

Painel de Monitor de Validação.

@Param		oPanel	->	Janela para criação de interface

@Author	Felipe C. Seolin
@Since		13/04/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FPanel05( oPanel )

Local cAlias		:=	""
Local cSql			:=	FGetQuery( "PANEL05" )
Local nI			:=	0
Local aStruct		:=	FGetStruct( "PANEL05", @cAlias, cSql )
Local bVisual		:=	{ || Iif( ( oBrowse02:Alias() )->( !Eof() ), Processa( { |lOk| ( lOk := FGoToView( "VALIDACAO", 1, oBrowse02 ), Iif( lOk, FUpdPanel( ,,, .T. ), ) ), STR0007, STR0014 } ), ) } //##"Processando" ##"Construindo Interface"
Local bUpdate		:=	{ || Iif( ( oBrowse02:Alias() )->( !Eof() ), Processa( { |lOk| ( lOk := FGoToView( "VALIDACAO", 4, oBrowse02 ), Iif( lOk, FUpdPanel( ,,, .T. ), ) ), STR0007, STR0014 } ), ) } //##"Processando" ##"Construindo Interface"
Local bUpdView		:=	{ || Processa( { || FUpdPanel( ,,, .T. ), STR0007, STR0020 } ) } //##"Processando" ##"Atualizando Informações"

oBrowse02 := FWFormBrowse():New()
oBrowse02:SetOwner( oPanel )
oBrowse02:SetDataTable()
oBrowse02:SetAlias( cAlias )
oBrowse02:SetTemporary()
oBrowse02:DisableDetails()
oBrowse02:DisableReport()
oBrowse02:DisableConfig()
oBrowse02:SetSeek()
oBrowse02:SetDBFFilter()
oBrowse02:SetUseFilter()

For nI := 1 to Len( aStruct[1] )
	oBrowse02:AddLegend( aStruct[1,nI,1], aStruct[1,nI,2], aStruct[1,nI,3] )
Next nI

oBrowse02:SetColumns( aStruct[2] )

oBrowse02:AddButton( STR0021, bVisual ) //"Visualizar"
oBrowse02:AddButton( STR0022, bUpdate ) //"Corrigir"
oBrowse02:AddButton( STR0019, bUpdView ) //"Atualizar"

oBrowse02:Activate()

TAFEncArr( @aStruct )

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} FUpdPanel

Atualiza as informações dos painéis de acordo com filtro corrente.

@Param		lRefresh1	->	Informa se deve atualizar Painel de Gráfico Ticket - Por Lote
			lRefresh2	->	Informa se deve atualizar Painel de Gráfico Ticket - Por Registro
			lRefresh3	->	Informa se deve atualizar Painel de Monitor de Integração
			lRefresh4	->	Informa se deve atualizar Painel de Monitor de Validação

@Author	Felipe C. Seolin
@Since		14/04/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FUpdPanel( lRefresh1, lRefresh2, lRefresh3, lRefresh4 )

Local cAlias	:=	""
Local cSql		:=	""
Local nRegua	:=	0
Local nI		:=	0
Local aSeries	:=	{}

Default lRefresh1	:=	.F.
Default lRefresh2	:=	.F.
Default lRefresh3	:=	.F.
Default lRefresh4	:=	.F.

If lRefresh3 .and. ValType( oBrowse01 ) == "U"
	lRefresh3 := .F.
ElseIf lRefresh4 .and. ValType( oBrowse02 ) == "U"
	lRefresh4 := .F.
EndIf

If lRefresh1
	nRegua += 1
EndIf

If lRefresh2
	nRegua += 1
EndIf

If lRefresh3
	nRegua += 1
EndIf

If lRefresh4
	nRegua += 1
EndIf

ProcRegua( nRegua )

//--------------------------------------------------
// Atualiza Painel de Gráfico Ticket - Por Lote
//--------------------------------------------------
If lRefresh1
	aSeries := FGetSeries( "PANEL02" )

	oChart01:DeActivate()

	For nI := 1 to Len( aSeries )
		oChart01:AddSerie( aSeries[nI,1], aSeries[nI,2] )
	Next nI

	oChart01:Activate()

	IncProc()
EndIf

//--------------------------------------------------
// Atualiza Painel de Gráfico Ticket - Por Registro
//--------------------------------------------------
If lRefresh2
	aSeries := FGetSeries( "PANEL03" )

	oChart02:DeActivate()

	For nI := 1 to Len( aSeries )
		oChart02:AddSerie( aSeries[nI,1], aSeries[nI,2] )
	Next nI

	oChart02:Activate()

	IncProc()
EndIf

//--------------------------------------------------
// Atualiza Monitor de Integração
//--------------------------------------------------
If lRefresh3
	cSql := FGetQuery( "PANEL04" )
	FGetStruct( "PANEL04", @cAlias, cSql )
	oBrowse01:SetAlias( cAlias )
	oBrowse01:Refresh()

	IncProc()
EndIf

//--------------------------------------------------
// Atualiza Monitor de Validação
//--------------------------------------------------
If lRefresh4
	cSql := FGetQuery( "PANEL05" )
	FGetStruct( "PANEL05", @cAlias, cSql )
	oBrowse02:SetAlias( cAlias )
	oBrowse02:Refresh()

	IncProc()
EndIf

TAFEncArr( @aSeries )

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} FGetSeries

Intervalos e valores dos gráficos.

@Param		cPanel		->	Indica o painel desejado para retorno de estrutura

@Return	aSeries	->	Array com os intervalos e valores do gráfico

@Author	Felipe C. Seolin
@Since		06/04/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FGetSeries( cPanel )

Local cAlias	:=	GetNextAlias()
Local cSql		:=	""
Local nCount1	:=	0
Local nCount2	:=	0
Local nCount3	:=	0
Local nCount4	:=	0
Local aSeries	:=	{}

cSql := FGetQuery( cPanel )

DBUseArea( .T., "TOPCONN", TCGenQry( ,, cSql ), cAlias )

If cPanel == "PANEL02"
	
	While ( cAlias )->( !Eof() )

		If ( cAlias )->TAFSTATUS == "3"
			nCount1 += ( cAlias )->COUNT
		Else
			nCount2 += ( cAlias )->COUNT
		EndIf

		( cAlias )->( DBSkip() )
	EndDo

	aAdd( aSeries, { STR0023, nCount1 } ) //"Integrados"
	aAdd( aSeries, { STR0024, nCount2 } ) //"Pendentes"

ElseIf cPanel == "PANEL03"

	While ( cAlias )->( !Eof() )

		If ( cAlias )->TAFSTATUS == "1"
			nCount1 += ( cAlias )->COUNT
		ElseIf ( cAlias )->TAFSTATUS == "2"
			nCount2 += ( cAlias )->COUNT
		ElseIf ( cAlias )->TAFSTATUS == "3"
			nCount3 += ( cAlias )->COUNT
		Else
			nCount4 += ( cAlias )->COUNT
		EndIf

		( cAlias )->( DBSkip() )
	EndDo

	aAdd( aSeries, { STR0025, nCount1 } ) //"Incluídos"
	aAdd( aSeries, { STR0026, nCount2 } ) //"Alterados"
	aAdd( aSeries, { STR0027, nCount3 } ) //"Excluídos"
	aAdd( aSeries, { STR0028, nCount4 } ) //"Inconsistentes"

EndIf

( cAlias )->( DBCloseArea() )

Return( aSeries )

//---------------------------------------------------------------------
/*/{Protheus.doc} FBrwView

Interface com detalhes do Ticket e opções de manipular dados.

@Param		oBrowse01	->	Browse em execução

@Author	Felipe C. Seolin
@Since		16/04/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FBrwView( oBrowse01 )

Local oDlg			:=	Nil
Local oBrowse		:=	Nil
Local cAliasMon	:=	oBrowse01:Alias()
Local cAlias		:=	""
Local cSql			:=	FGetQuery( "PANELTICKET", ( cAliasMon )->TAFTICKET )
Local nTop			:=	0
Local nLeft		:=	0
Local nI			:=	0
Local aSize		:=	FWGetDialogSize( oMainWnd )
Local aStruct		:=	FGetStruct( "PANELTICKET", @cAlias, cSql )
Local bShowReg	:=	{ || Iif( ( oBrowse:Alias() )->( !Eof() ), Processa( { || FShowReg( oBrowse ), STR0007, STR0031 } ), ) } //##"Processando" ##"Buscando Informações"
Local bFilReg		:=	{ || Iif( ( oBrowse:Alias() )->( !Eof() ), Processa( { || FBrwFiltro( @oBrowse, ( cAliasMon )->TAFTICKET ), STR0007, STR0031 } ), ) } //##"Processando" ##"Buscando Informações"
Local bViewVis	:=	{ || Processa( { || Iif( ( oBrowse:Alias() )->TAFSTATUS $ "1|2",;
													FGoToView( "INTEGRACAO", 1, oBrowse ),;
													Iif( ( oBrowse:Alias() )->TAFSTATUS == "3",;
															Aviso( STR0034, STR0035, { STR0036 }, 3 ),;
															Aviso( STR0037, STR0038, { STR0036 }, 3 ) ) ), STR0007, STR0014 } ) } //#STR0034#"Registro Excluído" #STR0035#"Este registro foi excluído do TAF. Não é possível realizar operações." #STR0036#"Fechar" #STR0037#"Registro Não Integrado" #STR0038#"Este registro não foi integrado ao TAF. Verifique a inconsistência informada e realize a correção." #STR0036#"Fechar" #STR0007#"Processando" #STR0014#"Construindo Interface"
Local bViewUpd	:=	{ || Processa( { || Iif( ( oBrowse:Alias() )->TAFSTATUS $ "1|2",;
													( FGoToView( "INTEGRACAO", 4, oBrowse ),;
														cSql := FGetQuery( "PANELTICKET", ( cAliasMon )->TAFTICKET ),;
														FGetStruct( "PANELTICKET", @cAlias, cSql ),;
														oBrowse:SetAlias( cAlias ),;
														oBrowse:Refresh() ),;
													Iif( ( oBrowse:Alias() )->TAFSTATUS == "3",;
															Aviso( STR0034, STR0035, { STR0036 }, 3 ),;
															Aviso( STR0037, STR0038, { STR0036 }, 3 ) ) ), STR0007, STR0014 } ) } //#STR0034#"Registro Excluído" #STR0035#"Este registro foi excluído do TAF. Não é possível realizar operações." #STR0036#"Fechar" #STR0037#"Registro Não Integrado" #STR0038#"Este registro não foi integrado ao TAF. Verifique a inconsistência informada e realize a correção." #STR0036#"Fechar" #STR0007#"Processando" #STR0014#"Construindo Interface"
Local bViewExc	:=	{ || Processa( { || Iif( ( oBrowse:Alias() )->TAFSTATUS $ "1|2",;
													( FGoToView( "INTEGRACAO", 5, oBrowse ),;
														cSql := FGetQuery( "PANELTICKET", ( cAliasMon )->TAFTICKET ),;
														FGetStruct( "PANELTICKET", @cAlias, cSql ),;
														oBrowse:SetAlias( cAlias ),;
														oBrowse:GoTop(),;
														oBrowse:Refresh() ),;
													Iif( ( oBrowse:Alias() )->TAFSTATUS == "3",;
															Aviso( STR0034, STR0035, { STR0036 }, 3 ),;
															Aviso( STR0037, STR0038, { STR0036 }, 3 ) ) ), STR0007, STR0014 } ) } //#STR0034#"Registro Excluído" #STR0035#"Este registro foi excluído do TAF. Não é possível realizar operações." #STR0036#"Fechar" #STR0037#"Registro Não Integrado" #STR0038#"Este registro não foi integrado ao TAF. Verifique a inconsistência informada e realize a correção." #STR0036#"Fechar" #STR0007#"Processando" #STR0014#"Construindo Interface"
Local bDebug		:=	{ || Iif( ( oBrowse:Alias() )->( !Eof() ) .and. ( oBrowse:Alias() )->TAFSTATUS == "9" .and. ( oBrowse:Alias() )->TAFCODERR == "000005",;
									Processa( { || FDebug( oBrowse ), STR0007, STR0031 } ),;
									Aviso( STR0083, STR0084, { STR0036 }, 3 ) ) } //##"Operação inválida" ##"Não há informações a serem depuradas neste registro!" ##"Fechar"

nTop	:=	( aSize[1] + aSize[3] ) / 5
nLeft	:=	( aSize[2] + aSize[4] ) / 5

oDlg := MsDialog():New( nTop, nLeft, aSize[3], aSize[4], STR0029,,,,,,,,, .T.,,,, .F. ) //"Gerenciador do Ticket"

oBrowse := FWFormBrowse():New()
oBrowse:SetOwner( oDlg )
oBrowse:SetDataTable()
oBrowse:SetAlias( cAlias )
oBrowse:SetTemporary()
oBrowse:DisableDetails()
oBrowse:DisableReport()
oBrowse:DisableConfig()
oBrowse:SetSeek()
oBrowse:SetDBFFilter() 
oBrowse:SetUseFilter()
oBrowse:SetDoubleClick( bShowReg )

For nI := 1 to Len( aStruct[1] )
	oBrowse:AddLegend( aStruct[1,nI,1], aStruct[1,nI,2], aStruct[1,nI,3] )
Next nI

oBrowse:SetColumns( aStruct[2] )

oBrowse:AddButton( STR0021, bViewVis ) //"Visualizar"
oBrowse:AddButton( STR0032, bViewUpd ) //"Alterar"
oBrowse:AddButton( STR0017, bViewExc ) //"Excluir"
oBrowse:AddButton( STR0033, bShowReg ) //"Exibir Mensagem"
oBrowse:AddButton( STR0056, bFilReg ) //"Filtrar"
oBrowse:AddButton( STR0085, bDebug ) //"Depurar"

oBrowse:Activate()

oDlg:Activate()

TAFEncArr( @aSize )
TAFEncArr( @aStruct )

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} FDebug

Exibe a mensagem de depuração do registro posicionado.

@Param		oBrowse	->	Browse em execução

@Author	Felipe C. Seolin
@Since		15/03/2016
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FDebug( oBrowse )

Local oModal	:=	Nil
Local cDuplic	:=	FGetDuplic( oBrowse )

oModal := FWDialogModal():New()
oModal:SetTitle( STR0085 ) //"Depurar"
oModal:SetFreeArea( 250, 250 )
oModal:SetEscClose( .T. )
oModal:SetBackground( .T. )
oModal:CreateDialog()

TMultiGet():New( 030, 020, { || cDuplic }, oModal:GetPanelMain(), 210, 190,, .T. ,,,, .T.,,,,,, .T.,,,,, .T. )

oModal:Activate()

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} FGetDuplic

Interpreta a mensagem de integração e analisa linhas duplicadas.

@Param		oBrowse	->	Browse em execução
			lPosiciona -> Indica se deve realizar o posicionamento na tabela TAFST2, se .F. já esta posicionado
			lShowAllmsg  -> Indica se deve retornar todas as linhas duplicadas na mensagem
			aDadosST2    -> Array com as informações populadas
			lTafErrorLog -> Variável de controle do erro utilizada na TAFPROCMT

@Return	cMensagem	->	Mensagem interpretada de linhas duplicadas

@Author	Felipe C. Seolin
@Since		15/03/2016
@Version	1.0
/*/
//---------------------------------------------------------------------
Function FGetDuplic( oBrowse, lPosiciona, lShowAllmsg, aDadosST2, lTafErrorLog, aLayout )

Local cAlias		:=	''
Local cRegistro	:=	""
Local cLine		:=	""
Local cEnter		:=	Chr( 13 ) + Chr( 10 )
Local cChannel	:=	""
Local cCpoAlias	:=	""
Local cUniqueKey	:=	""
Local cFldsIndex	:=	""
Local cKey			:=	""
Local cMensagem	:=	""
Local nRecno		:=	0
Local nI			:=	0
Local nJ			:=	0
Local nSource		:=	0
Local nChannel	:=	0
Local nSeq			:=	0
Local nPos			:=	0
Local nType		:=	0

Local aFldsIndex	:=	{}
Local aLines		:=	{}
Local aDuplicate	:=	{}
Local aMensagem	:=	{}
Local aArea		:=	{}
Local cChave		:=''

local bTafError   := nil

default lPosiciona  := .T.
default lShowAllmsg := .T. 
default lTafErrorLog  := .F.

bTafError := ErrorBlock( { |Obj| FErrorTaf( Obj, @lTafErrorLog ) } ) //Tratamento para quando ocorre error log

if lPosiciona

	cAlias		:=	oBrowse:Alias()
	aDadosST2	:=	{}
	aArea		:=	( cST2Alias )->( GetArea() )
	nRecno		:=	( cAlias )->RECNOST2
	( cST2Alias )->( DBGoTo( nRecno ) )
	cChave := (cST2Alias)->(TAFKEY)
	( cST2Alias )->(dbsetorder(3))
	( cST2Alias )->(MSSEEK(TAFSTATUS+TAFCODMSG+TAFKEY+'001'))//posiciona na primeira sequencia para correr para as demais
	While ( cST2Alias )->(TAFKEY) == cChave
		// -----------------------------------------------
		// Quebra a mensagem completa em linhas e colunas
		// -----------------------------------------------
		cRegistro := Upper( ( cST2Alias )->TAFMSG )
	
		While .T.
			If SubStr( cRegistro, 1, 1 ) = "|"
				cRegistro := SubStr( cRegistro, 2 )
			EndIf
	
			If At( cEnter, cRegistro ) > 0
				cLine := SubStr( cRegistro, 1, At( cEnter, cRegistro ) - 1 )
			Else
				cLine := cRegistro
			EndIf
	
			aAdd( aDadosST2, Str2Arr( cLine, "|" ) )
			aAdd( aMensagem, cLine )
	
			cRegistro := SubStr( cRegistro, Len( cLine ) + 3 )
	
			If Empty( cRegistro )
				Exit
			EndIf
		EndDo
		( cST2Alias )->(DBSkip())
	EndDo
	
endif

// ----------------------------------------------------------------------
// Processa as linhas, identificando as colunas que fazem parte da chave
// ----------------------------------------------------------------------
For nI := 1 to Len( aDadosST2 )

	nSeq += 1 //Identifica a linha da mensagem

	cChannel := aDadosST2[nI,1]

	//Carrega o respectivo layout, verificando se já não está em memória
	If nI == 1
		If Empty( aLayout ) .or. ( AllTrim( SubStr( aLayout[1,Z1_DESC], 1, At( "-", aLayout[1,Z1_DESC] ) - 1 ) ) <> cChannel .and. lPosiciona )
			aLayout := TAFLoadLay( cChannel )
		EndIf
		nFather := aScan( aLayout, { |x| AllTrim( SubStr( x[Z1_DESC], 1, At( "-", x[Z1_DESC] ) - 1 ) ) == cChannel } )
	EndIf

	nChannel := aScan( aLayout[nFather][Z1_CHANELS], { |x| AllTrim( x[Z2_CHANEL] ) == cChannel } )

	If nChannel > 0
		cCpoAlias := SubStr( aLayout[nFather][Z1_CHANELS][nChannel][Z3_FIELDS][1][Z4_FIELD], 1, 3 )
		cKey := ""

		If SX2->( MsSeek( cCpoAlias ) )
			cUniqueKey := AllTrim( SX2->X2_UNICO )
		Else
			cUniqueKey := ""
		EndIf

		cFldsIndex := cUniqueKey
		cFldsIndex := StrTran( cFldsIndex, "DTOS(", "" )
		cFldsIndex := StrTran( cFldsIndex, "STR(", "" )
		cFldsIndex := StrTran( cFldsIndex, ")", "" )

		aFldsIndex := Str2Arr( cFldsIndex, "+" )

		//Laço para interpretar as informações que fazem parte da chave
		For nJ := 1 to Len( aFldsIndex )

			//Tratamento para retirar possíveis "vírgulas" deixadas pela função Str
			aFldsIndex[nJ] := IIf( ( nPosAux := At( ",", aFldsIndex[nJ] ) ) > 0, SubStr( aFldsIndex[nJ], 1, nPosAux - 1 ), aFldsIndex[nJ] )

			nFoundCpo := aScan( aLayout[nFather][Z1_CHANELS][nChannel][Z3_FIELDS], { |x| AllTrim( x[Z4_FIELD] ) == AllTrim( aFldsIndex[nJ] ) } )

			If nFoundCpo > 0

				If At( ";", aLayout[nFather][Z1_CHANELS][nChannel][Z3_FIELDS][nFoundCpo][Z4_SOURCE] ) > 0

					//Tratamento para quando o campo seja numérico e faça parte da chave, seja alterado
					//o valor de "," para ".", para que o Seek não falhe, duplicando as informações.	
					cAuxKey := ''
					If aLayout[nFather][Z1_CHANELS][nChannel][Z3_FIELDS][nFoundCpo][Z4_TYPFLD] == "N"
						if len( aDadosST2[nI] ) >= Val( aLayout[nFather][Z1_CHANELS][nChannel][Z3_FIELDS][nFoundCpo][Z4_SOURCE] )
							cAuxKey := StrTran( aDadosST2[nI][Val( aLayout[nFather][Z1_CHANELS][nChannel][Z3_FIELDS][nFoundCpo][Z4_SOURCE] )], ",", "." )
						endif
					Else
						if len( aDadosST2[nI] ) >=  Val( aLayout[nFather][Z1_CHANELS][nChannel][Z3_FIELDS][nFoundCpo][Z4_SOURCE] )
							cAuxKey := aDadosST2[nI][Val( aLayout[nFather][Z1_CHANELS][nChannel][Z3_FIELDS][nFoundCpo][Z4_SOURCE] )]
						endif
					EndIf

					if !empty( cAuxKey )
						cKey += PadR( cAuxKey, TamSX3( aLayout[nFather][Z1_CHANELS][nChannel][Z3_FIELDS][nFoundCpo][Z4_FIELD] )[1] )
					endif

				Else

					//Tratamento para quando o campo seja numérico e faça parte da chave, seja alterado
					//o valor de "," para ".", para que o Seek não falhe, duplicando as informações.	
					cAuxKey := ''
					If aLayout[nFather][Z1_CHANELS][nChannel][Z3_FIELDS][nFoundCpo][Z4_TYPFLD] == "N"

						if len( aDadosST2[nI] ) >=  Val( aLayout[nFather][Z1_CHANELS][nChannel][Z3_FIELDS][nFoundCpo][Z4_SOURCE] )
							cAuxKey := StrTran( aDadosST2[nI][Val( aLayout[nFather][Z1_CHANELS][nChannel][Z3_FIELDS][nFoundCpo][Z4_SOURCE] )], ",", "." )
						endif

					Else

						if len( aDadosST2[nI] ) >= Val( aLayout[nFather][Z1_CHANELS][nChannel][Z3_FIELDS][nFoundCpo][Z4_SOURCE] )
							cAuxKey := aDadosST2[nI][Val( aLayout[nFather][Z1_CHANELS][nChannel][Z3_FIELDS][nFoundCpo][Z4_SOURCE] )]
						endif
					EndIf

					if !empty( cAuxKey )
						cKey += PadR( cAuxKey, TamSX3( aLayout[nFather][Z1_CHANELS][nChannel][Z3_FIELDS][nFoundCpo][Z4_FIELD] )[1] )
					endif

				EndIf

			EndIf

		Next nJ

	EndIf

	//Estrutura lógica para identificação de mudança na posição hierárquica do registro
	If nI > 1 .and. aLines[nI - 1,2] <> cChannel
		nType += 1
	EndIf

	aAdd( aLines, { nSeq, cChannel, nType, cKey } )

Next nI

// --------------------------------------------------------------------
// Compara todas as linhas verificando existência de chaves duplicadas
// --------------------------------------------------------------------
For nI := 1 to Len( aLines )
	nType := aLines[nI,3]
	cKey := aLines[nI,4] 

	If ( nPos := aScan( aLines, { |x| x[4] == cKey .and. x[1] <> nI .and. x[3] == nType } ) ) > 0
		aAdd( aDuplicate, { nI, nPos } )
	EndIf
Next nI

if lShowAllmsg
	// -------------------------------------------------------------------------
	// Monta a mensagem a ser exibida com a identificação das linhas duplicadas
	// -------------------------------------------------------------------------
	For nI := 1 to Len( aMensagem )
		If aScan( aDuplicate, { |x| x[1] == nI } ) > 0
			cMensagem += STR0086 + " -> |" + aMensagem[nI] + cEnter //"Linha duplicada"
		Else
			cMensagem += "                              |" + aMensagem[nI] + cEnter
		EndIf
	Next nI
	
	RestArea( aArea )

	TAFEncArr( @aDadosST2 )
	
else

	if len( aDuplicate ) > 0
		cMensagem := 'Chave Duplicada no TAFKEY '
	endif
endif

TAFEncArr( @aFldsIndex )
TAFEncArr( @aLines )
TAFEncArr( @aDuplicate )
TAFEncArr( @aMensagem )
TAFEncArr( @aArea )

ErrorBlock( bTafError )

Return( cMensagem )


//---------------------------------------------------------------------
/*/{Protheus.doc} FBrwMark

Interface com detalhes do Ticket e opção para exclusão em massa.

@Param		oBrowse01	->	Browse em execução

@Author	Felipe C. Seolin
@Since		16/04/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FBrwMark( oBrowse01 )

Local oDlg			:=	Nil
Local oBrowse		:=	Nil
Local cAliasMon	:=	oBrowse01:Alias()
Local cAlias		:=	""
Local cMark		:=	GetMark()
Local cSql			:=	FGetQuery( "PANELMARK", ( cAliasMon )->TAFTICKET, cMark )
Local nTop			:=	0
Local nLeft		:=	0
Local nI			:=	0
Local aSize		:=	FWGetDialogSize( oMainWnd )
Local aStruct		:=	FGetStruct( "PANELMARK", @cAlias, cSql )
Local bDblClick	:=	{ || Iif( ( oBrowse:Alias() )->( !Eof() ), Processa( { || FGoToView( "INTEGRACAO", 1, oBrowse ), STR0007, STR0014 } ), ) } //##"Processando" ##"Construindo Interface"
Local bMarkExc	:=	{ || Iif( ( oBrowse:Alias() )->( !Eof() .and. MsgYesNo( STR0102, STR0103 ) ),;
								Processa( { || ( FMarkExc( oBrowse, cMark ),;
									cSql := FGetQuery( "PANELMARK", ( cAliasMon )->TAFTICKET, cMark ),;
									FGetStruct( "PANELMARK", @cAlias, cSql ),;
									oBrowse:SetAlias( cAlias ),;
									oBrowse:GoTop(),;
									oBrowse:Refresh(),;
									oDlg:End() ), STR0007, STR0030 } ),;
								) } //##"Processando" ##"Excluindo Informações"

If ( cAlias )->( !Eof() )

	nTop	:=	( aSize[1] + aSize[3] ) / 5
	nLeft	:=	( aSize[2] + aSize[4] ) / 5

	oDlg := MsDialog():New( nTop, nLeft, aSize[3], aSize[4], STR0029,,,,,,,,, .T.,,,, .F. ) //"Gerenciador do Ticket"

	oBrowse := FWMarkBrowse():New()
	oBrowse:SetOwner( oDlg )
	oBrowse:SetDataTable()
	oBrowse:SetAlias( cAlias )
	oBrowse:SetMenuDef( "" )
	oBrowse:SetWalkThru( .F. )
	oBrowse:SetAmbiente( .F. )
	oBrowse:DisableReport()
	oBrowse:DisableConfig()
	oBrowse:SetSeek( .T. )
	oBrowse:SetDBFFilter()
	oBrowse:SetUseFilter()
	oBrowse:SetDoubleClick( bDblClick )

	For nI := 1 to Len( aStruct[1] )
		oBrowse:AddLegend( aStruct[1,nI,1], aStruct[1,nI,2], aStruct[1,nI,3] )
	Next nI

	oBrowse:SetFieldMark( "MARK" )
	oBrowse:SetAllMark( { || FMarkAll( oBrowse ) } )
	oBrowse:SetColumns( aStruct[2] )

	oBrowse:AddButton( STR0017, bMarkExc ) //"Excluir"

	oBrowse:Activate()

	oDlg:Activate()

Else
	Help( ,, "HELP",, STR0164, 1, 0 ) //"Não existem dados para exclusão do Ticket selecionado."
EndIf

TAFEncArr( @aSize )
TAFEncArr( @aStruct )

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} FMarkAll

Inverte a indicação de seleção de todos registros do Browse.

@Param		oBrowse	->	Objeto contendo campo de seleção

@Return	Nil

@Author	Felipe C. Seolin
@Since		15/04/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FMarkAll( oBrowse )

Local cAlias	:=	oBrowse:Alias()
Local cMark	:=	oBrowse:Mark()
Local nRecno	:=	( cAlias )->( Recno() )

( cAlias )->( DBGoTop() )

While ( cAlias )->( !Eof() )

	If RecLock( cAlias, .F. )
		( cAlias )->MARK := Iif( ( cAlias )->MARK == cMark, "  ", cMark )
		( cAlias )->( MsUnlock() )
	EndIf

	( cAlias )->( DBSkip() )
EndDo

( cAlias )->( DBGoTo( nRecno ) )

oBrowse:Refresh()

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} FMarkExc

Realiza a exclusão dos registros selecionados da base do TAF, inclusive
as informações de validação destes registros na tabela CU0. 

@Param		oBrowse	->	Objeto contendo campo de seleção

@Return	Nil

@Author	Felipe C. Seolin
@Since		16/04/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FMarkExc( oBrowse )

Local oProcess	:=	Nil
Local cAlias		:=	""
Local cAliasBrw	:=	oBrowse:Alias()
Local cLayout		:=	""
Local cEscopo		:=	""
Local cMark		:=	oBrowse:Mark()
Local nRecno		:=	0
Local aArea		:=	( cXERPAlias )->( GetArea() )
Local aInfo		:=	{}
Local aRegExc		:=	{}
Local aCU0			:=	{}
Local lEnd			:=	.F.

( cAliasBrw )->( DBGoTop() )

While ( cAliasBrw )->( !Eof() )

	If ( cAliasBrw )->MARK == cMark

		cAlias := ( cAliasBrw )->TAFALIAS
		nRecno := ( cAliasBrw )->TAFRECNO

		aInfo := TAFRotinas( cAlias, 3, .F., 0 )
		cLayout := aInfo[4]
		cEscopo := aInfo[5]

		aAdd( aRegExc, { cLayout, cAlias, nRecno, cEscopo } )

		( cXERPAlias )->( DBGoTo( ( cAliasBrw )->RECNOXERP ) )
		TafGrvTick( cXERPAlias, "2",,,,, "3" )

		aAdd( aCU0, { cAlias, nRecno } )

	EndIf

	( cAliasBrw )->( DBSkip() )
EndDo

If !Empty( aRegExc )
	oProcess := TAFProgress():New( { |lEnd| TAFExcReg( @lEnd, @oProcess, aRegExc ) }, STR0030 ) //"Excluindo Informações"
	oProcess:Activate()

	GravaCU0( 3, aCU0 )
EndIf

( cAliasBrw )->( DBGoTop() )

RestArea( aArea )

TAFEncArr( @aArea )
TAFEncArr( @aInfo )
TAFEncArr( @aRegExc )
TAFEncArr( @aCU0 )

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} FGetStatus

Verifica a descrição a ser exibida de acordo com status e
código de erro para cada registro submetido à integração.

@Param		cCodErro	->	Indica o código de erro para registros inconsistentes
			cStatus	->	Indica o status do registro

@Author	Felipe C. Seolin
@Since		15/04/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FGetStatus( cCodErro, cStatus )

Local cMensagem	:=	""
Local nPos			:=	0

If Empty( cCodErro )
	If cStatus == "1"
		cMensagem := STR0039 //"Registro Incluído com Sucesso"
	ElseIf cStatus == "2"
		cMensagem := STR0040 //"Registro Alterado com Sucesso"
	ElseIf cStatus == "3"
		cMensagem := STR0041 //"Registro Excluído com Sucesso"
	EndIf
Else

	If ( nPos := aScan( aCodErro, { |x| x[1] == cCodErro } ) ) > 0
		cMensagem := aCodErro[nPos,2]
	EndIf

EndIf

Return( cMensagem )

//---------------------------------------------------------------------
/*/{Protheus.doc} FShowReg

Exibe a mensagem de integração referente à um registro da tabela TAFST2.

@Param		oBrowse	->	Browse em execução

@Author	Felipe C. Seolin
@Since		17/04/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FShowReg( oBrowse )

Local oModal		:=	Nil
Local cMsg			:=	""
Local cErro		:=	""
Local cAlias		:=	oBrowse:Alias()
Local nRecnoST2	:=	( cAlias )->RECNOST2
Local nRecnoXERP	:=	( cAlias )->RECNOXERP
Local aAreaST2	:=	( cST2Alias )->( GetArea() )
Local aAreaXERP	:=	( cXERPAlias )->( GetArea() )

oModal := FWDialogModal():New()
oModal:SetTitle( STR0042 ) //"Mensagem de Integração"
oModal:SetFreeArea( 250, 250 )
oModal:SetEscClose( .T. )
oModal:SetBackground( .T. )
oModal:CreateDialog()

( cXERPAlias )->( DBGoTo( nRecnoXERP ) )
cErro := ( cXERPAlias )->TAFERR

( cST2Alias )->( DBGoTo( nRecnoST2 ) )
cMsg := ( cST2Alias )->TAFMSG

//Nos casos em que exista mensagem de erro do registro, a tela exibe as duas informações
If Empty( cErro )
	TMultiGet():New( 030, 020, { || cMsg }, oModal:GetPanelMain(), 210, 190,, .T. ,,,, .T.,,,,,, .T.,,,,, .T. )
Else
	TSay():New( 010, 020, { || STR0087 }, oModal:GetPanelMain(),,,,,, .T.,,, 210, 010 ) //"Ocorrência(s) de erro"
	TMultiGet():New( 020, 020, { || cErro }, oModal:GetPanelMain(), 210, 095,, .T. ,,,, .T.,,,,,, .T.,,,,, .T. )
	TSay():New( 125, 020, { || STR0088 }, oModal:GetPanelMain(),,,,,, .T.,,, 210, 010 ) //"Mensagem"
	TMultiGet():New( 135, 020, { || cMsg }, oModal:GetPanelMain(), 210, 095,, .T. ,,,, .T.,,,,,, .T.,,,,, .T. )
EndIf

oModal:Activate()

RestArea( aAreaST2 )
RestArea( aAreaXERP )

TAFEncArr( @aAreaST2 )
TAFEncArr( @aAreaXERP )

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} FBrwFiltro

Cria interface para seleção do filtro usado na tela de detalhes do Ticket

@Param		oBrowse	->	Objeto Browse referente a dela de detalhes do Ticket
			cTicket	->	Código do Ticket

@Author	Paulo V.B. Santana
@Since		01/10/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FBrwFiltro( oBrowse, cTicket )

Local oDlg			:=	Nil
Local oBrwFil		:=	Nil
Local cAliasMon	:=	""
Local cAlias		:=	""
Local cMark		:=	GetMark()
Local cSqlMon		:=	""
Local cSql			:=	FGetQuery( "PANELFILTRO", cTicket, cMark )
Local nTop			:=	0
Local nLeft		:=	0
Local nI			:=	0
Local aSize		:= FWGetDialogSize( oMainWnd )
Local aStruct		:= FGetStruct( "PANELFILTRO", @cAlias, cSql )
Local bMarkFil	:=	{ || Processa( { ||	( cStatus := FStatSel( oBrwFil ),;
												cCodErr := FRetErr( oBrwFil ),;
												cSqlMon := FGetQuery( "PANELTICKET", cTicket,, cStatus, cCodErr ),;
												FGetStruct( "PANELTICKET", @cAliasMon, cSqlMon ),;
												oBrowse:SetAlias( cAliasMon ),;
												oBrowse:GoTop(),;
												oBrowse:Refresh(),;
												oDlg:End() ),;
							STR0007, STR0008 } ) } //##"Processando" ##"Aplicando Filtros"

nTop	:=	( aSize[1] + aSize[3] ) / 2
nLeft	:=	( aSize[2] + aSize[4] ) / 2

oDlg := MsDialog():New( nTop, nLeft, aSize[3], aSize[4], STR0055,,,,,,,,, .T.,,,, .F. ) //"Status do Registro

oBrwFil := FWMarkBrowse():New()
oBrwFil:SetOwner( oDlg )
oBrwFil:SetDataTable()
oBrwFil:SetAlias( cAlias )
oBrwFil:SetMenuDef( "" )
oBrwFil:SetWalkThru( .F. )
oBrwFil:SetAmbiente( .F. )
oBrwFil:DisableReport()
oBrwFil:DisableConfig()

For nI := 1 to Len( aStruct[1] )
	oBrwFil:AddLegend( aStruct[1,nI,1], aStruct[1,nI,2], aStruct[1,nI,3] )
Next nI

oBrwFil:SetFieldMark( "MARK" )
oBrwFil:SetAllMark( { || FMarkAll( oBrwFil ) } )
oBrwFil:SetColumns( aStruct[2] )

oBrwFil:AddButton( STR0056, bMarkFil ) //"Filtrar"

oBrwFil:Activate()

oDlg:Activate()

TAFEncArr( @aSize )
TAFEncArr( @aStruct )

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} FStatSel

Rotina para retornar o Status selecionado

@Param		oBrowse	->	Objeto Browse contendo o Mark do filtro

@Return	cStatus	->	Status selecionado

@Author	Paulo V.B. Santana
@Since		05/10/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FStatSel( oBrowse )

Local cAlias	:=	oBrowse:Alias()
Local cMark	:=	oBrowse:Mark()
Local cStatus	:=	""
Local nRecno	:=	( cAlias )->( Recno() )

( cAlias )->( DBGoTop() )

While ( cAlias )->( !Eof() )
	If ( cAlias )->MARK == cMark
		If !Empty( ( cAlias )->TAFSTATUS )
			cStatus += ( cAlias )->TAFSTATUS + "', '"
		EndIf
	EndIf

	( cAlias )->( DBSkip() )
EndDo

cStatus := SubStr( cStatus, 1 , Len( cStatus ) - 4 )

( cAlias )->( DBGoTo( nRecno ) )

Return( cStatus )

//---------------------------------------------------------------------
/*/{Protheus.doc} FRetErr

Rotina para retornar o Status Selecionados

@Param		oBrowse	->	Objeto Browse contendo o Mark do filtro

@Return	cCodErr	->	Erro selecionado

@Author	Paulo V.B. Santana
@Since		05/10/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FRetErr( oBrowse )

Local cAlias	:=	oBrowse:Alias()
Local cMark	:=	oBrowse:Mark()
Local cCodErr	:=	""
Local nRecno	:=	( cAlias )->( Recno() )

( cAlias )->( DBGoTop() )

While ( cAlias )->( !Eof() )
	If ( cAlias )->MARK == cMark
		If !Empty( ( cAlias )->TAFCODERR )
			cCodErr += ( cAlias )->TAFCODERR + "', '"
		EndIf
	EndIf
	( cAlias )->( DBSkip() )
EndDo

cCodErr := SubStr( cCodErr, 1 , Len( cCodErr ) - 4 )

( cAlias )->( DBGoTo( nRecno ) )

Return( cCodErr )

//---------------------------------------------------------------------
/*/{Protheus.doc} FRetDescr

Rotina para retornar a descrição do status do Ticket

@Param		cStatus	->	Indica o status do registro

@Return	cDescr		->	Descrição do status do registro na TAFXERP

@Author	Paulo V.B. Santana
@Since		05/10/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FRetDescr( cStatus )

Local cDescr	:=	""

If AllTrim( cStatus ) == "1"
	cDescr := STR0039 //"Registro Incluído com Sucesso"
ElseIf AllTrim( cStatus ) == "2"
	cDescr := STR0040 //"Registro Alterado com Sucesso"
ElseIf AllTrim( cStatus ) == "3"
	cDescr := STR0041 //"Registro Excluído com Sucesso"
ElseIf AllTrim( cStatus ) == "8"
	cDescr := STR0066 //"Filial não cadastrada no Cadastro de Complemento de Empresa do TAF"
ElseIf AllTrim( cStatus ) == "9"
	cDescr := STR0067 //"Processo de Integração Abortado"
EndIf

Return( cDescr )

//---------------------------------------------------------------------
/*/{Protheus.doc} FGoToView

Executa interface para manutenção de informações nos cadastros do TAF.

@Param		cMonitor	->	Indica o monitor da operação executada
			nOpc		->	Indica a operação a ser realizada
			oBrowse	->	Browse em execução

@Author	Felipe C. Seolin
@Since		14/04/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FGoToView( cMonitor, nOpc, oBrowse )

Local cAliasMon	:=	oBrowse:Alias()
Local cAlias		:=	""
Local cRotina		:=	""
Local cValidF3	:=	""
Local cEscopo		:=	""
Local nRecno		:=	0
Local nOperation	:=	0
Local nI			:=	0
Local nOk			:=	0
Local aButtons	:=	{ { .T., Nil }, { .T., Nil }, { .T., Nil }, { .T., Nil }, { .T., Nil }, { .T., Nil }, { .T., Nil }, { .T., Nil }, { .T., Nil }, { .T., Nil }, { .T., Nil }, { .T., Nil }, { .T., Nil }, { .T., Nil } }
Local aLogErro	:=	{}
Local aArea		:=	{}
Local aCU0			:=	{}
Local aInfo		:=	{}
Local lRet			:=	.F.

If cMonitor == "VALIDACAO"

	If nOpc == 1
		cAlias := "CU0"
		nRecno := ( cAliasMon )->RECNO
	ElseIf nOpc == 4
		cAlias := ( cAliasMon )->CU0_ALIAS
		nRecno := ( cAliasMon )->CU0_RECNO
	EndIf

ElseIf cMonitor == "INTEGRACAO"

	cAlias := ( cAliasMon )->TAFALIAS
	nRecno := ( cAliasMon )->TAFRECNO

EndIf

If cMonitor == "INTEGRACAO"

	aInfo := TAFRotinas( cAlias, 3, .F., 0 )
	cRotina := aInfo[1]

	DBSelectArea( cAlias )
	( cAlias )->( DBGoTo( nRecno ) )

	If ( cAlias )->( Deleted() )

		Aviso( STR0051, STR0052, { STR0036 }, 3 ) //#STR0034#"Registro Não Encontrado" #STR0035#"O registro selecionado se refere a um registro que não existe na base de dados." #STR0036#"Fechar"

		aAdd( aCU0, { cAlias, nRecno } )
		GravaCU0( 3, aCU0 )

		lRet := .T.

	Else
		//Visualizar
		If nOpc == 1
			nOperation := MODEL_OPERATION_VIEW
		//Alterar
		ElseIf nOpc == 4
			nOperation := MODEL_OPERATION_UPDATE
		//Excluir
		ElseIf nOpc == 5
			nOperation := MODEL_OPERATION_DELETE
		EndIf

		nOk := FWExecView( STR0005, cRotina, nOperation,,,, 25, aButtons ) //"Monitor de Integração"

		If nOk == 0

			aArea := ( cXERPAlias )->( GetArea() )

			( cXERPAlias )->( DBGoTo( ( cAliasMon )->RECNOXERP ) )

			If nOpc == 4
				TafGrvTick( cXERPAlias, "2",,,,, "2" )

				aAdd( aCU0, { cAlias, nRecno } )
				GravaCU0( 3, aCU0 )

				cRotina := aInfo[2]
				cEscopo := aInfo[5]
				aLogErro := &cRotina.( cAlias, nRecno,, .T. )

				If !Empty( aLogErro )
					aCU0 := {}
					For nI := 1 to Len( aLogErro )
						cValidF3 := Iif( cEscopo == "3", xVldECFStr( aLogErro[nI,2] ), xValStrEr( aLogErro[nI,2] ) )
						aAdd( aCU0, { aLogErro[nI,3], aLogErro[nI,4], "1", aLogErro[nI,2], cValidF3, "", "3", aLogErro[nI,1], Iif( Len( aLogErro[nI] ) == 5, aLogErro[nI,5], "" ) } )
					Next nI

					GravaCU0( 1, aCU0,,,, .T. )
				EndIf

				lRet := .T.

			ElseIf nOpc == 5
				TafGrvTick( cXERPAlias, "2",,,,, "3" )

				aAdd( aCU0, { cAlias, nRecno } )
				GravaCU0( 3, aCU0 )

				lRet := .T.
			EndIf

			RestArea( 	aArea )

		EndIf

	EndIf

	( cAlias )->( DBCloseArea() )

ElseIf cMonitor == "VALIDACAO"

	If cAlias == "CU0"
		DBSelectArea( cAlias )
		( cAlias )->( DBGoTo( nRecno ) )

		cAlias := CU0->CU0_ALIAS
		nRecno := CU0->CU0_RECNO
	EndIf

	DBSelectArea( cAlias )
	( cAlias )->( DBGoTo( nRecno ) )

	If ( cAlias )->( Deleted() )

		Aviso( STR0051, STR0052, { STR0036 }, 3 ) //#STR0034#"Registro Não Encontrado" #STR0035#"O registro selecionado se refere a um registro que não existe na base de dados." #STR0036#"Fechar"

		aAdd( aCU0, { cAlias, nRecno } )
		GravaCU0( 3, aCU0 )

		lRet := .T.

	Else

		//Visualizar
		If nOpc == 1
			nOperation := MODEL_OPERATION_VIEW
			cRotina := "TAFMONVIEW"
		//Corrigir
		ElseIf nOpc == 4
			nOperation := MODEL_OPERATION_UPDATE
			aInfo := TAFRotinas( cAlias, 3, .F., 0 )
			cRotina := aInfo[1]
		EndIf

		nOk := FWExecView( STR0006, cRotina, nOperation,,{|| .T.},, 25, aButtons ) //"Monitor de Validação"

		If nOk == 0

			If nOpc == 4

				aAdd( aCU0, { cAlias, nRecno } )
				GravaCU0( 3, aCU0 )

				cRotina := aInfo[2]
				cEscopo := aInfo[5]
				aLogErro := &cRotina.( cAlias, nRecno,, .T. )

				If !Empty( aLogErro )
					aCU0 := {}
					For nI := 1 to Len( aLogErro )
						cValidF3 := Iif( cEscopo == "3", xVldECFStr( aLogErro[nI,2] ), xValStrEr( aLogErro[nI,2] ) )
						aAdd( aCU0, { aLogErro[nI,3], aLogErro[nI,4], "1", aLogErro[nI,2], cValidF3, "", "3", aLogErro[nI,1], Iif( Len( aLogErro[nI] ) == 5, aLogErro[nI,5], "" ) } )
					Next nI

					GravaCU0( 1, aCU0,,,, .T. )
				EndIf

				lRet := .T.

			EndIf

		EndIf

	EndIf

	( cAlias )->( DBCloseArea() )

EndIf

TAFEncArr( @aButtons )
TAFEncArr( @aArea )
TAFEncArr( @aCU0 )

Return( lRet )

//---------------------------------------------------------------------
/*/{Protheus.doc} FGetStruct

Estrutura para construção das interfaces.

@Param		cPanel		->	Indica o painel desejado para retorno de estrutura
			cAlias		->	Alias para utilização como referência
			cSql		->	Estrutura da consulta

@Return	aStruct	->	Array com a estrutura para objeto Browse
								[4] - Array de Legendas
								[5] - Array de Colunas( Campos )

@Author	Felipe C. Seolin
@Since		24/04/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FGetStruct( cPanel, cAlias, cSql )

Local cBancoDB	:=	Upper( AllTrim( TCGetDB() ) )
Local aStruct		:=	{}
Local aField		:=	{}
Local aLegend		:=	{}
Local aIndex		:=	{}
Local aColumn		:=	{}

//----------------------------------------------
// Estrutura para criação de arquivo temporário
// [01] - Nome
// [02] - Tipo
// [03] - Tamanho
// [04] - Decimal
// [05] - Descrição
// [06] - Picture
// [07] - Indica exibição na Browse
// [08] - Indica índice de ordenação
//----------------------------------------------
If cPanel == "PANEL04"

	aAdd( aField, { "LEGEND"		, "C", 01, 0, STR0068, "", .F., "" } ) //"Legenda"
	aAdd( aField, { "TAFTICKET"	, "C", 36, 0, STR0069, "", .T., "1" } ) //"Ticket"
	aAdd( aField, { "TAFDATA"	, "D", 08, 0, STR0070, "", .T., "2" } ) //"Data"
	aAdd( aField, { "TAFHORA"	, "C", 08, 0, STR0071, "", .T., "" } ) //"Hora"

	aAdd( aIndex, "TAFTICKET" )
	aAdd( aIndex, "DTOS( TAFDATA ) + TAFHORA" )

	If !( cBancoDB $ "POSTGRES" )
		aAdd( aLegend, { { || LEGEND == "1" }, "YELLOW"	, STR0016 } ) //"Ticket Pendente"
		aAdd( aLegend, { { || LEGEND == "2" }, "RED"		, STR0090 } ) //"Ticket com Inconsistência(s)"
		aAdd( aLegend, { { || LEGEND == "3" }, "GREEN"	, STR0015 } ) //"Ticket Integrado"
	EndIf

	aColumn := FGetColumn( aField )

ElseIf cPanel == "PANEL05"

	aAdd( aField, { "CU0_DTOCOR"	, "D", TamSX3( "CU0_DTOCOR" )[1]	, TamSX3( "CU0_DTOCOR" )[2]	, Eval( { || SX3->( MsSeek( "CU0_DTOCOR" ) ), X3Titulo() } )	, PesqPict( "CU0", "CU0_DTOCOR" )	, .T., "1" } )
	aAdd( aField, { "CU0_MENU"		, "C", 80								, 0								, STR0072																, ""									, .T., "2" } ) //"Menu"
	aAdd( aField, { "CU0_CPOERR"	, "C", TamSX3( "CU0_CPOERR" )[1]	, TamSX3( "CU0_CPOERR" )[2]	, Eval( { || SX3->( MsSeek( "CU0_CPOERR" ) ), X3Titulo() } )	, PesqPict( "CU0", "CU0_CPOERR" )	, .T., "" } )
	aAdd( aField, { "CU0_DESCRI"	, "C", 220								, 0								, STR0091																, ""									, .T., "" } ) //"Descrição"
	aAdd( aField, { "CU0_ERRO"		, "C", 220								, 0								, STR0073																, ""									, .T., "" } ) //"Erro"
	aAdd( aField, { "CU0_ALIAS"		, "C", TamSX3( "CU0_ALIAS" )[1]		, TamSX3( "CU0_ALIAS" )[2]	, Eval( { || SX3->( MsSeek( "CU0_ALIAS" ) ), X3Titulo() } )		, PesqPict( "CU0", "CU0_ALIAS" )	, .F., "" } )
	aAdd( aField, { "CU0_RECNO"		, "N", TamSX3( "CU0_RECNO" )[1]		, TamSX3( "CU0_RECNO" )[2]	, Eval( { || SX3->( MsSeek( "CU0_RECNO" ) ), X3Titulo() } )		, PesqPict( "CU0", "CU0_RECNO" )	, .F., "" } )
	aAdd( aField, { "RECNO"			, "N", 008								, 0								, STR0074																, ""									, .F., "" } ) //"Recno"

	aAdd( aIndex, "CU0_DTOCOR" )
	aAdd( aIndex, "CU0_MENU" )
	//aAdd( aIndex, "CU0_CPOERR" )

	aColumn := FGetColumn( aField )

	DBSelectArea( "CU0" )

ElseIf cPanel == "PANELTICKET"

	aAdd( aField, { "TAFSTATUS"	, "C", 001, 0, STR0068,, .F., "" } ) //"Legenda"
	aAdd( aField, { "TAFKEY"	, "C", 060, 0, STR0075,, .T., "1" } ) //"Chave"
	aAdd( aField, { "TAFTPREG"	, "C", 040, 0, STR0093,, .T., "" } ) //"Cadastro"
	aAdd( aField, { "TAFCODERR"	, "C", 006, 0, STR0076,, .T., "" } ) //"Status"
	aAdd( aField, { "RECNOST2"	, "N", 008, 0, STR0077,, .F., "" } ) //"Recno ST2"
	aAdd( aField, { "TAFALIAS"	, "C", 003, 0, STR0078,, .F., "" } ) //"Alias"
	aAdd( aField, { "TAFRECNO"	, "N", 008, 0, STR0074,, .F., "" } ) //"Recno"
	aAdd( aField, { "RECNOXERP"	, "N", 008, 0, STR0079,, .F., "" } ) //"Recno XERP"

	aAdd( aIndex, "TAFKEY" )

	aAdd( aLegend, { { || TAFSTATUS == "1" }							, "GREEN"	, STR0047 } ) //"Inclusão"
	aAdd( aLegend, { { || TAFSTATUS == "2" }							, "YELLOW"	, STR0048 } ) //"Alteração"
	aAdd( aLegend, { { || TAFSTATUS == "3" }							, "GRAY"	, STR0049 } ) //"Exclusão"
	aAdd( aLegend, { { || TAFSTATUS == "8" .or. TAFSTATUS == "9" }	, "RED"	, STR0050 } ) //"Inconsistência"

	aColumn := FGetColumn( aField )

ElseIf cPanel == "PANELMARK"

	aAdd( aField, { "MARK"		, "C", 002, 0, STR0080,, .F., "" } ) //"Mark"
	aAdd( aField, { "TAFSTATUS"	, "C", 001, 0, STR0068,, .F., "" } ) //"Legenda"
	aAdd( aField, { "TAFKEY"		, "C", 060, 0, STR0075,, .T., "1" } ) //"Chave"
	aAdd( aField, { "TAFTPREG"	, "C", 040, 0, STR0093,, .T., "" } ) //"Cadastro"
	aAdd( aField, { "TAFCODERR"	, "C", 006, 0, STR0076,, .T., "" } ) //"Status"
	aAdd( aField, { "RECNOST2"	, "N", 008, 0, STR0077,, .F., "" } ) //"Recno ST2"
	aAdd( aField, { "TAFALIAS"	, "C", 003, 0, STR0078,, .F., "" } ) //"Alias"
	aAdd( aField, { "TAFRECNO"	, "N", 008, 0, STR0074,, .F., "" } ) //"Recno"
	aAdd( aField, { "RECNOXERP"	, "N", 008, 0, STR0079,, .F., "" } ) //"Recno XERP"

	aAdd( aIndex, "TAFKEY" )

	aAdd( aLegend, { { || TAFSTATUS == "1" }, "GREEN" , STR0047 } ) //"Inclusão"
	aAdd( aLegend, { { || TAFSTATUS == "2" }, "YELLOW", STR0048 } ) //"Alteração"

	aColumn := FGetColumn( aField )

ElseIf cPanel == "PANELFILTRO"

	aAdd( aField, { "MARK"		, "C", 002, 0, STR0080,, .F., "" } ) //"Mark"
	aAdd( aField, { "TAFSTATUS"	, "C", 001, 0, STR0076,, .T., "" } ) //"Status"
	aAdd( aField, { "TAFCODERR"	, "C", 006, 0, STR0081,, .T., "1" } ) //"Tipo de Inconsistência"

	aAdd( aIndex, "TAFCODERR" )

	aColumn := FGetColumn( aField )

EndIf

//-------------------------------------------
// Cria e popula arquivo de dados temporário
//-------------------------------------------
FBuildTemp( cPanel, @cAlias, cSql, aField, aIndex )

//----------------------
// Estrutura de colunas
//----------------------
aAdd( aStruct, aClone( aLegend ) )
aAdd( aStruct, aClone( aColumn ) )

//---------------------------------
// Limpeza de variáveis em memória
//---------------------------------
TAFEncArr( @aField )
TAFEncArr( @aLegend )
TAFEncArr( @aIndex )
TAFEncArr( @aColumn )

Return( aStruct )

//---------------------------------------------------------------------
/*/{Protheus.doc} FGetColumn

Carrega estrutura de colunas da uma Browse.

@Param		aStruct	->	Array com a estrutura de campos

@Return	aColumns	->	Array com a estrutura de colunas objeto Browse

@Author	Felipe C. Seolin
@Since		10/11/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FGetColumn( aStruct )

Local cCombo		:=	""
Local nPos			:=	0
Local nI			:=	0
Local aColumns		:=	{}
Local aCombo		:=	{}

For nI := 1 to Len( aStruct )
	If aStruct[nI,7]

		nPos ++

		aAdd( aColumns, FWBrwColumn():New() )

		If aStruct[nI,1] == "TAFCODERR"
			aColumns[nPos]:SetData( { || Iif( !Empty( TAFCODERR ), TAFCODERR + " - ", "" ) + FGetStatus( TAFCODERR, TAFSTATUS ) } )
		ElseIf aStruct[nI,1] == "TAFSTATUS"
			aColumns[nPos]:SetData( { || TAFSTATUS + " - " + FRetDescr( TAFSTATUS ) } )
		Else
			aColumns[nPos]:SetData( &( "{ || " + aStruct[nI,1] + " }" ) )
		EndIf

		aColumns[nPos]:SetTitle( aStruct[nI,5] )
		aColumns[nPos]:SetSize( aStruct[nI,3] )
		aColumns[nPos]:SetDecimal( aStruct[nI,4] )
		aColumns[nPos]:SetPicture( aStruct[nI,6] )
		aColumns[nPos]:SetType( aStruct[nI,2] )
		aColumns[nPos]:SetAlign( Iif( aStruct[nI,2] == "N", 2, 1 ) )

		If aStruct[nI,2] == "C"
			DBSelectArea( "SX3" )
			SX3->( DBSetOrder( 2 ) )
			If SX3->( MsSeek( aStruct[nI,1] ) )
				cCombo := X3Cbox()
			EndIf

			If !Empty( cCombo )
				aCombo := StrToKarr( cCombo, ";" )
				aColumns[nPos]:SetOptions( aCombo )
			EndIf
		EndIf

/*		If !Empty( aStruct[nI,8] )
			aColumns[nPos]:SetHeaderClick( { |oBrw| FColOrd( oBrw ) } )
			//aColumns[nPos]:SetHeaderClick( &( "{ |oBrw| DBSetOrder( " + aStruct[nI,8] + " ), aEval( oBrw:aColumns, { |oBrw,x| Iif( !Empty( oBrw:aColumns[x]:cHeaderImage ), Iif( oBrw:aColumns[x]:nOrder == " + AllTrim( Str( nI ) ) + ", oBrw:aColumns[x]:cHeaderImage := 'COLDOWN', oBrw:aColumns[x]:cHeaderImage :=  'COLRIGHT' ), Nil ) } ), oBrowse01:Refresh() }" ) )

			If aStruct[nI,8] == "1"
				aColumns[nPos]:SetHeaderImage( "VCDOWN" )
			Else
				aColumns[nPos]:SetHeaderImage( "VCRIGHT" )
			EndIf
		EndIf*/

	EndIf
Next nI

Return( aColumns )

//---------------------------------------------------------------------
/*/{Protheus.doc} FColOrd

Funcionalidade para ordenação em coluna do Browse.

@Param		oBrw	->	Objeto contendo colunas do Browse

@Return	Nil

@Author	Felipe C. Seolin
@Since		18/11/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FColOrd( oBrw )

Local cAlias	:=	oBrw:Alias()
Local nI		:=	0
Local nInd		:=	( cAlias )->( DBOrderInfo( 9 ) ) //DBOI_OrderCount 
Local nIndKey	:=	( cAlias )->( IndexOrd() )

For nI := 1 to nInd
	If nI == nIndKey
		oBrw:SetHeaderImage( nI + 1, "VCRIGHT" )
	Else
		( cAlias )->( DBSetOrder( nI ) )
		oBrw:SetHeaderImage( nI + 1, "VCDOWN" )
	EndIf
Next nI

oBrowse01:Refresh()
oBrowse02:Refresh()

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} FBuildTemp

Funcionalidade para ordenação em coluna do Browse.

@Param		cPanel		->	Indica o painel desejado para retorno de estrutura
			cAlias		->	Alias para utilização como referência
			cSql		->	Estrutura da consulta
			aField		->	Campos para tabela temporária
			aIndex		->	Índices para tabela temporária

@Return	Nil

@Author	Felipe C. Seolin
@Since		23/11/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FBuildTemp( cPanel, cAlias, cSql, aField, aIndex )

Local cAliasQry	:=	GetNextAlias()
Local cIndex		:=	""
Local cMenu		:=	""
Local cErro		:=	""
Local nI			:=	0
Local nPos			:=	0
Local nPos1		:=	0
Local nPos2		:=	0
Local aTemp		:=	{}
Local aAux			:=	{}
Local xConteudo	:=	Nil

TCQuery cSql New Alias &cAliasQry

If cPanel == "PANEL04"
	TCSetField( cAliasQry, "TAFDATA", "D", 08, 0 )
ElseIf cPanel == "PANEL05"
	TCSetField( cAliasQry, "CU0_DTOCOR", "D", 8, 0 )
EndIf

For nI := 1 to Len( aField )
	aAdd( aTemp, { aField[nI,1], aField[nI,2], aField[nI,3], aField[nI,4] } )
Next nI

cAlias := CriaTrab( aTemp, .T. )
aAdd( aArqTemp, cAlias )

DBUseArea( .T.,, cAlias, cAlias, .T., .F. )

aAux := aClone( aIndex )
aIndex := Array( Len( aAux ) )
nPos := 0

For nI := 1 to Len( aAux )
	nPos := Len( aAux ) - ( nI - 1 )
	aIndex[nPos] := aAux[nI]
Next nI

For nI := 1 to Len( aIndex )
	&( "cIndex" + AllTrim( Str( nI ) ) ) := CriaTrab( , .F. )
	aAdd( aIndTemp, &( "cIndex" + AllTrim( Str( nI ) ) ) )
	IndRegua( cAlias, &( "cIndex" + AllTrim( Str( nI ) ) ), aIndex[nI] )
Next nI

For nI := 1 to Len( aIndex )
	DBSetIndex( &( "cIndex" + AllTrim( Str( nI ) ) ) + OrdBagExt() )
Next nI

While ( cAliasQry )->( !Eof() )

	If cPanel == "PANEL05"
		CU0->( DBGoTo( ( cAliasQry )->RECNO ) )

		aAux := StrToKArr( CU0->CU0_DCODER, "-" )

		For nI := 1 to Len( aAux )
			If nI == 1
				cMenu := aAux[nI]
			ElseIf nI == 3
				cErro := aAux[nI]
			ElseIf nI > 3
				cErro += "-" + aAux[nI]
			EndIf
		Next nI
	EndIf

	If RecLock( cAlias, .T. )

		For nI := 1 to Len( aTemp )
			nPos1 := ( cAlias )->( FieldPos( aTemp[nI,1] ) )

			If aTemp[nI,1] == "CU0_MENU"
				xConteudo := AllTrim( cMenu )
			ElseIf aTemp[nI,1] == "CU0_ERRO"
				xConteudo := AllTrim( cErro )
			ElseIf aTemp[nI,1] == "MARK"
				xConteudo := "  "
			ElseIf aTemp[nI,1] == "CU0_DESCRI"
				xConteudo := AllTrim( Eval( { || SX3->( MsSeek( AllTrim( ( cAliasQry )->CU0_CPOERR ) ) ), X3Descric() } ) )
			ElseIf aTemp[nI,1] == "TAFTPREG"
				xConteudo := FGetX2Nome( AllTrim( ( cAliasQry )->( TAFTPREG ) ) )
			Else
				nPos2 := ( cAliasQry )->( FieldPos( aTemp[nI,1] ) )
				xConteudo := ( cAliasQry )->( FieldGet( nPos2 ) )
			EndIf

			( cAlias )->( FieldPut( nPos1, xConteudo ) )
		Next nI

		( cAlias )->( MsUnLock() )
	EndIf

	( cAliasQry )->( DBSkip() )
EndDo

( cAliasQry )->( DBCloseArea() )

If cPanel == "PANEL05"
	CU0->( DBCloseArea() )
EndIf

( cAlias )->( DBGoTop() )

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} FGetQuery

Construção de consultas para os diversos painéis.

@Param		cPanel		->	Indica o painel desejado para retorno de estrutura
			cTicket	->	Identificação do Ticket para filtro na consulta
			cMark		->	Marca utilizada para identificar seleção
			cStatus	->	Filtro de status do registro
			cCodErr	->	Filtro de código do erro do registro

@Param		cSql		->	Estrutura da consulta

@Author	Felipe C. Seolin
@Since		09/04/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FGetQuery( cPanel, cTicket, cMark, cStatus, cCodErr )

Local cSql		:=	""
Local cCodFil	:=	""
Local nX		:=	0
Local aCodFil	:=	TAFCodFilErp()

If Len( aCodFil ) == 0
	ConOut( ProcName() + " - " + STR0082 ) //"Tabela C1E sem cadastro de filiais."
	//Tratamento para evitar erro na Clausula IN ( SQL )
	cCodFil := Iif( Empty( AllTrim( cCodFil ) ), "''", cCodFil )
Else
	//Atribuo as filiais ( TAFFIL ) relacionadas a empresa que executou
	//o Job a uma string que será utilizada na cláusula WHERE
	For nX := 1 to Len( aCodFil )
		cCodFil += "'" + AllTrim( aCodFil[nX] ) + "', "
	Next nX
	//Retiro os dois últimos caracteres ", "
	cCodFil := SubStr( cCodFil, 1, Len( cCodFil ) - 2 )
EndIf

If cPanel == "PANEL02"

	cSql := "SELECT TAFST2.TAFSTATUS, COUNT( DISTINCT TAFTICKET ) COUNT "
	cSql += "FROM TAFST2 TAFST2 "
	cSql += "WHERE TAFST2.D_E_L_E_T_ = '' "
	cSql += "  AND TAFST2.TAFFIL IN(" + cCodFil + ") "

	If !Empty( DToS( cDataDe ) + DToS( cDataAte ) )
		cSql += "  AND TAFST2.TAFDATA BETWEEN '" + DToS( cDataDe ) +  "' AND '" + DToS( cDataAte ) +  "' "
	EndIf

	cSql += "GROUP BY TAFST2.TAFSTATUS "

ElseIf cPanel == "PANEL03"

	cSql := "SELECT TAFXERP.TAFSTATUS, COUNT(*) COUNT "
	cSql += "FROM TAFXERP TAFXERP "
	cSql += "LEFT JOIN TAFST2 TAFST2 "
	cSql += "  ON TAFST2.TAFFIL IN(" + cCodFil + ") "
	cSql += " AND TAFST2.TAFKEY = TAFXERP.TAFKEY "
	cSql += " AND TAFST2.TAFTICKET = TAFXERP.TAFTICKET "
	cSql += " AND TAFST2.D_E_L_E_T_ = '' "
	cSql += "WHERE TAFXERP.D_E_L_E_T_ = '' "

	If !Empty( DToS( cDataDe ) + DToS( cDataAte ) )
		cSql += "  AND TAFXERP.TAFDATA BETWEEN '" + DToS( cDataDe ) +  "' AND '" + DToS( cDataAte ) +  "' "
	EndIf

	cSql += "GROUP BY TAFXERP.TAFSTATUS "

ElseIf cPanel == "PANEL04"

	cSql := "SELECT TAFST2.TAFTICKET, TAFST2.TAFDATA, TAFST2.TAFHORA "
	cSql += "     , CASE ( SELECT DISTINCT '1' "
	cSql += "              FROM TAFST2 TAFST2B "
	cSql += "              WHERE EXISTS ( SELECT TAFST2C.TAFSTATUS "
	cSql += "                             FROM TAFST2 TAFST2C "
	cSql += "                             WHERE TAFST2C.D_E_L_E_T_ = '' "
	cSql += "                               AND TAFST2C.TAFFIL IN(" + cCodFil + ") "
	cSql += "                               AND TAFST2C.TAFTICKET = TAFST2.TAFTICKET "
	cSql += "                               AND TAFST2C.TAFSTATUS IN ( '1', '2' ) ) ) "
	cSql += "       WHEN '1' THEN '1' "
	cSql += "       ELSE ( CASE ( SELECT DISTINCT '2' "
	cSql += "                     FROM TAFXERP TAFXERP "
	cSql += "                     WHERE EXISTS( SELECT TAFXERPB.TAFSTATUS "
	cSql += "                                   FROM TAFXERP TAFXERPB "
	cSql += "                                   WHERE TAFXERPB.D_E_L_E_T_ = '' "
	cSql += "                                     AND TAFXERPB.TAFTICKET = TAFST2.TAFTICKET "
	cSql += "                                     AND TAFXERPB.TAFSTATUS NOT IN ( '1', '2', '3' ) ) ) "
	cSql += "              WHEN '2' THEN '2' "
	cSql += "              ELSE '3' "
	cSql += "              END ) "
	cSql += "       END AS LEGEND "
	cSql += "FROM TAFST2 TAFST2 "
	cSql += "WHERE TAFST2.D_E_L_E_T_ = '' "
	cSql += " AND TAFST2.TAFFIL IN(" + cCodFil + ") "

	If !Empty( DToS( cDataDe ) + DToS( cDataAte ) )
		cSql += "  AND TAFST2.TAFDATA BETWEEN '" + DToS( cDataDe ) +  "' AND '" + DToS( cDataAte ) +  "' "
	EndIf

	cSql += "GROUP BY TAFST2.TAFTICKET, TAFST2.TAFDATA, TAFST2.TAFHORA "

ElseIf cPanel == "PANEL05"

	cSql := "SELECT CU0.CU0_DTOCOR, CU0.CU0_CPOERR, CU0.CU0_ALIAS, CU0.CU0_RECNO, CU0.R_E_C_N_O_ RECNO "
	cSql += "FROM " + RetSqlName( "CU0" ) + " CU0 "
	cSql += "WHERE CU0.CU0_FILIAL = '" + xFilial( "CU0" ) + "' "
	cSql += "  AND CU0.D_E_L_E_T_ = '' "

	If !Empty( DToS( cDataDe ) + DToS( cDataAte ) )
		cSql += "  AND CU0.CU0_DTOCOR BETWEEN '" + DToS( cDataDe ) +  "' AND '" + DToS( cDataAte ) +  "' "
	EndIf

ElseIf cPanel == "PANELTICKET"

	cSql := "SELECT TAFXERP.TAFKEY, TAFXERP.TAFSTATUS, TAFXERP.TAFCODERR, TAFST2.R_E_C_N_O_ RECNOST2, TAFXERP.TAFALIAS, TAFXERP.TAFRECNO, TAFXERP.R_E_C_N_O_ RECNOXERP, TAFST2.TAFTPREG TAFTPREG "
	cSql += "FROM TAFXERP TAFXERP "
	cSql += "LEFT JOIN TAFST2 TAFST2 "
	cSql += "  ON TAFST2.TAFFIL IN(" + cCodFil + ") "
	cSql += " AND TAFST2.TAFKEY = TAFXERP.TAFKEY "
	cSql += " AND TAFST2.TAFTICKET = TAFXERP.TAFTICKET "
	cSql += " AND TAFST2.D_E_L_E_T_ = '' "
	cSql += "WHERE TAFXERP.TAFTICKET = '" + cTicket + "' "
	cSql += "  AND TAFXERP.D_E_L_E_T_ = '' "

	If !Empty( cStatus )
		cSql += "  AND TAFXERP.TAFSTATUS IN ( '" + cStatus + "' ) "
	EndIf

	If !Empty( cCodErr )
		cSql += "  AND TAFXERP.TAFCODERR IN ( '" + cCodErr + "' ) "
	EndIf	

ElseIf cPanel == "PANELMARK"

	cSql := "SELECT '" + Space( Len( cMark ) ) + "' MARK, TAFXERP.TAFKEY, TAFXERP.TAFSTATUS, TAFXERP.TAFCODERR, TAFST2.R_E_C_N_O_ RECNOST2, TAFXERP.TAFALIAS, TAFXERP.TAFRECNO, TAFXERP.R_E_C_N_O_ RECNOXERP, TAFST2.TAFTPREG TAFTPREG "
	cSql += "FROM TAFXERP TAFXERP "
	cSql += "LEFT JOIN TAFST2 TAFST2 "
	cSql += "  ON TAFST2.TAFFIL IN(" + cCodFil + ") "
	cSql += " AND TAFST2.TAFKEY = TAFXERP.TAFKEY "
	cSql += " AND TAFST2.TAFTICKET = TAFXERP.TAFTICKET "
	cSql += " AND TAFST2.D_E_L_E_T_ = '' "
	cSql += "WHERE TAFXERP.TAFTICKET = '" + cTicket + "' "
	cSql += "  AND TAFXERP.TAFSTATUS IN ( '1', '2' ) "
	cSql += "  AND TAFXERP.TAFALIAS <> 'C1E' "	//Desconsidero o que foi integrado para a C1E para evitar que o Compl. Empresa seja excluído
	cSql += "  AND TAFXERP.D_E_L_E_T_ = '' "

ElseIf cPanel == "PANELFILTRO"

	cSql := "SELECT '" + Space( Len( cMark ) ) + "' MARK, TAFXERP.TAFSTATUS, TAFXERP.TAFCODERR "
	cSql += "FROM TAFXERP TAFXERP "
	cSql += "LEFT JOIN TAFST2 TAFST2 "
	cSql += "  ON TAFST2.TAFFIL IN(" + cCodFil + ") "
	cSql += " AND TAFST2.TAFKEY = TAFXERP.TAFKEY "
	cSql += " AND TAFST2.TAFTICKET = TAFXERP.TAFTICKET "
	cSql += " AND TAFST2.D_E_L_E_T_ = '' "
	cSql += "WHERE TAFXERP.TAFTICKET = '" + cTicket + "' "
	cSql += "GROUP BY TAFXERP.TAFSTATUS, TAFXERP.TAFCODERR "
	cSql += "ORDER BY TAFXERP.TAFSTATUS, TAFXERP.TAFCODERR "

EndIf

cSql := ChangeQuery( cSql )

Return( cSql )

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFGTicket

Geração do código do Ticket.

@Return	cTicket	->	Código do Ticket

@Author	Felipe C. Seolin
@Since		19/03/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Function TAFGTicket()

Local cTicket	:=	FWUUID( "TICKET" )

Return( cTicket )

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFCodErr

Identifica os códigos e descrições de erro para integração.

@Return	aCodErro	->	Array com código e descrição de erro para integração.

@Author	Felipe C. Seolin
@Since		15/04/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Function TAFCodErr()

Local aCodErro := {}

aAdd( aCodErro, { "000001", STR0043 } ) //"Erro de estrutura, favor verificar o Layout TAF."
aAdd( aCodErro, { "000002", STR0044 } ) //"Filial não cadastrada no Cadastro de Complemento de Empresa do TAF."
aAdd( aCodErro, { "000003", STR0045 } ) //"Erro na exclusão do registro."
aAdd( aCodErro, { "000004", STR0046 } ) //"Erro de integridade, registro não pode ser excluído."
aAdd( aCodErro, { "000005", STR0053 } ) //"Erro de duplicidade de registro. Clique em Depurar para mais informações!"
aAdd( aCodErro, { "000006", STR0057 } ) //"Ambiente Desatualizado, o cadastro referente ao evento não existe no repositório de dados do ambiente."
aAdd( aCodErro, { "000007", STR0058 } ) //"A operação solicitada no XML está em desacordo com o cenário do registro na base do TAF"
aAdd( aCodErro, { "000008", STR0059 } ) //"Existem TAG´s do XML com informações duplicadas, a integração não será realizada"
aAdd( aCodErro, { "000009", STR0089 } ) //"Registro não integrado. Duplo clique para mais informações!"
aAdd( aCodErro, { "000010", STR0061 } ) //'Para a integração dos eventos de alteração S-2205 (Alteração de Dados Cadastrais do Trabalhador) ou S-2206 (Alteração de Contrato de Trabalho), é necessário que exista o evento S-2100 (Cadastramento Inicial do Vínculo) ou S-2200 (Admissão de Trabalhador) correspondente ao evento de alteração do trabalhador.'
aAdd( aCodErro, { "000011", STR0062 } ) //'Para a integração do evento de alteração S-2305 (Trabalhador Sem Vínculo - Alteração Contratual) ou término S-2399 (Trabalhador Sem Vínculo - Término), é necessário que exista o evento S-2300 (Trabalhador Sem Vínculo - Início) correspondente ao evento de alteração ou término do trabalhador sem vínculo.'
aAdd( aCodErro, { "000012", STR0063 } ) //'O evento de alteração do trabalhador integrado, S-2205 (Alteração de Dados Cadastrais do Trabalhador) ou S-2206 (Alteração de Contrato de Trabalho), possui um evento pai S-2100 (Cadastramento Inicial do Vínculo) ou S-2200 (Admissão de Trabalhador) com inconsistência ou não validado pelo RET.'
aAdd( aCodErro, { "000013", STR0064 } ) //'O evento de alteração ou término do trabalhador sem vínculo integrado, S-2305 (Trabalhador Sem Vínculo - Alteração Contratual) ou S-2399 (Trabalhador Sem Vínculo - Término), possui o evento pai S-2300 (Trabalhador Sem Vínculo - Início) com inconsistência ou não validado pelo RET.'
aAdd( aCodErro, { "000014", STR0060 } ) //'Existe um registro com essa mesma chave e com data término em branco'
aAdd( aCodErro, { "000015", STR0097 } ) //"Existem campos da chave que não foram enviados na mensagem, não foi possível realizar a integração deste registro"                                                                                                                                                                                                                                                                                                                                                                                                 
aAdd( aCodErro, { "000016", STR0098 } ) //'Ocorreu um erro interno do sistema durante a integração deste registro, tente novamente'
aAdd( aCodErro, { "000017", STR0100 } ) //'Não é possível integrar um evento de Alteração quando houver uma Finalização ativa.'
aAdd( aCodErro, { "000018", STR0101 } ) //'Não é possível integrar este evento, pois existe um 'Cancelamento' ativo para este Afastamento.'
aAdd( aCodErro, { "000019", STR0095 } ) //'Não é permitido a integração deste evento, enquanto houver outra alteração pendente de transmissão'
aAdd( aCodErro, { "000020", STR0099 } ) //'Não é possível integrar um evento de retificação, referente ao Início do Afastamento, quando houver uma Alteração ou Finalização ativa'   
aAdd( aCodErro, { "000021", STR0154 } ) //"Erro de Concorrência - Não foi possível realizar a gravação do registro pois estava reservado por outro usuário'   
aAdd( aCodErro, { "000022", STR0165 } ) //'Erro de chave duplicada, favor verificar as informações que estão sendo integradas.'
aAdd( aCodErro, { "000023", STR0193 } ) //'O Layout informado não existe.'

Return( aCodErro )

//---------------------------------------------------------------------
/*/{Protheus.doc} TafGrvTick

Executa a gravação de dados na tabela TAFXERP.

@Param		cXERPAlias	->	Alias referente à tabela TAFXERP 
			cOper		->	Indica a operação à ser realizada
			cKey		->	Código da Chave
			cTicket	->	Código do Ticket
			cAlias		->	Alias referente ao cadastro do TAF
			nRecno		->	Registro referente ao Alias do cadastro do TAF
			cStatus	->	Informa o status do registro
			cCodErro	->	Indica o código de erro para registros inconsistentes
			cErro		->	Mensagem de erro referente a falha na integração

@Author	Felipe C. Seolin
@Since		20/03/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Function TafGrvTick( cXERPAlias, cOper, cKey, cTicket, cAlias, nRecno, cStatus, cCodErro, cErro )

Local lLock	:=	Iif( cOper == "1", .T., .F. )

//Inclusão
If cOper == "1"

	If RecLock( cXERPAlias, lLock )

		( cXERPAlias )->TAFDATA		:=	Date()
		( cXERPAlias )->TAFHORA		:=	Time()
		( cXERPAlias )->TAFKEY		:=	cKey
		( cXERPAlias )->TAFTICKET	:=	cTicket
		( cXERPAlias )->TAFALIAS	:=	cAlias
		( cXERPAlias )->TAFRECNO	:=	nRecno
		( cXERPAlias )->TAFSTATUS	:=	cStatus
		( cXERPAlias )->TAFCODERR	:=	cCodErro
		( cXERPAlias )->TAFERR		:=	cErro

		( cXERPAlias )->( MsUnLock() )

	EndIf

//Alteração
ElseIf cOper == "2"

	If RecLock( cXERPAlias, lLock )
		( cXERPAlias )->TAFSTATUS	:=	cStatus
		( cXERPAlias )->( MsUnLock() )
	EndIf

//Exclusão
//ElseIf cOper == "3"

EndIf

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFExcKey

Rotina para verificar existência de registro na base de dados e excluí-lo.

@Param		cXERPAlias	->	Alias referente à tabela TAFXERP
			cLayout	->	Indica qual o Layout referente ao registro
			aLayDef	->	Array com a estrutura do arquivo Layout.def

@Return	lDel		->	Indica se a exclusão foi realizada com sucesso

@Author	Felipe C. Seolin
@Since		22/04/2015
@Version	1.0
/*/
//---------------------------------------------------------------------
Function TAFExcKey( cXERPAlias, cLayout, aLayDef )

Local cAlias		:=	""
Local cEscopo		:=	""
Local nRecno		:=	0
Local aArea		:=	( cXERPAlias )->( GetArea() )
Local aRegExc		:=	{}
Local aCU0			:=	{}
Local lDel			:=	.F.

If ( cXERPAlias )->TAFSTATUS $ "1|2"

	cAlias := ( cXERPAlias )->TAFALIAS
	nRecno := ( cXERPAlias )->TAFRECNO

	cEscopo := TAFRotinas( cAlias, 3, .F., 0 )[5]

	aAdd( aRegExc, { cLayout, cAlias, nRecno, cEscopo } )

	TAFExcReg( ,, aRegExc, aLayDef, .T. )

	TafGrvTick( cXERPAlias, "2",,,,, "3" )

	aAdd( aCU0, { cAlias, nRecno } )
	GravaCU0( 3, aCU0 )

	lDel := .T.

EndIf

RestArea( aArea )

TAFEncArr( @aArea )
TAFEncArr( @aRegExc )
TAFEncArr( @aCU0 )

Return( lDel )

//---------------------------------------------------------------------
/*/{Protheus.doc} FGetX2Nome

Função que retornar a descrição da tabela

@Param	cTAFTpReg	->	Código no Layout TOTVS ( conteúdo TAFTPREG )

@Return	cX2Nome		->	Descrição da tabela

@Author	Luccas Curcio
@Since	06/04/2016
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function FGetX2Nome( cTAFTpReg )

Local	cX2Nome		:=	""
Local	cAliasTAF	:=	""
Local	nPosRot		:=	0
Local	aRotinas	:=	{}

Default	cTAFTpReg	:=	""
Default	aLayXAlias	:=	{}

//Caso o Layout não tenha sido informado, retorno mensagem de cadastro não encontrado no TAF
If Empty( cTAFTpReg )
	cX2Nome	:=	STR0092	//"Cadastro não encontrado"

//Caso exista o Layout, utilizo-o para encontrar o Alias do TAF e retornar a descrição utilizando FWX2Nome
Else
	
	//Procuro o alias inicialmente no array estático que possui a relação layout x alias
	If ( nPos := aScan( aLayXAlias , { |x| x[ 1 ] == cTAFTpReg  } ) ) > 0
		cAliasTAF	:=	aLayXAlias[ nPos , 2]
	
	//Se não encontrar utilizo o TAFROTINAS para buscar o alias
	Else
		aRotinas	:=	TAFRotinas( , , .T. )
		
		If ( nPos := aScan( aRotinas , { |x| x[ 4 ] ==  cTAFTpReg } ) ) > 0
			cAliasTAF	:=	aRotinas[ nPos , 3 ]
			
			//Adiciono o layout x alias no array estático
			aAdd( aLayXAlias , { cTAFTpReg , cAliasTAF } )
		Endif
	Endif
	
	If !( Empty( cAliasTAF ) )
		//Se encontrar o alias, busco a descrição através da função FWX2Nome
		cX2Nome	:=	FWX2Nome( cAliasTAF )
	Endif
	
Endif

//Se não encontrar a tabela ou descrição da tabela através da FWX2Nome, utiliza o próprio nome do Layout TOTVS
If Empty( cX2Nome )
	cX2Nome	:=	cTAFTpReg
Endif

Return( cX2Nome )