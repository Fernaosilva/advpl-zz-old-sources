#INCLUDE "OGM010.ch"
#include "totvs.ch"
#include "fwmvcdef.ch"


#define COL_BRWENT_MARCA 		1
#define COL_BRWENT_FILIAL 		2
#define COL_BRWENT_CODIGO 		3
#define COL_BRWENT_LOJA			4
#define COL_BRWENT_NOME 		5
#define COL_BRWENT_NOMLOJ 		6
#define COL_BRWENT_CLASSE 		7
#define COL_BRWENT_VAZIO		8
#define COL_BRWENT_TOTAL 		9

#define COL_BRWSLD_MARCA 		1
#define COL_BRWSLD_FILIAL 		2
#define COL_BRWSLD_CODSAF 		3
#define COL_BRWSLD_PRODUTO		4
//#define COL_BRWSLD_ESPECIE 		5
//#define COL_BRWSLD_LOCAL		6
#define COL_BRWSLD_SALDO 		7
#define COL_BRWSLD_RESERVA		8
#define COL_BRWSLD_SERVICO		9
#define COL_BRWSLD_DISPONIVEL	10
#define COL_BRWSLD_RETIDO		11
#define COL_BRWSLD_VAZIO			12
#define COL_BRWSLD_TOTAL 		13

#define COL_BRWCTR_MARCA 		1
#define COL_BRWCTR_FILIAL 		2
#define COL_BRWCTR_MODELO 		3
#define COL_BRWCTR_CODIGO 		4
#define COL_BRWCTR_DESCRICAO		5
#define COL_BRWCTR_INDICE 		6
#define COL_BRWCTR_DESCIND 		7
#define COL_BRWCTR_UM1NK0 		8
#define COL_BRWCTR_VLRIDX		9
#define COL_BRWCTR_CONDPG 		10
#define COL_BRWCTR_VAZIO		11
#define COL_BRWCTR_UM1NJR 		12
#define COL_BRWCTR_TOTAL 		13

#define COL_BRWNEG_ITEM 		1
#define COL_BRWNEG_DESCRICAO 		2
#define COL_BRWNEG_VALOR 		3
#define COL_BRWNEG_VAZIO 		4
#define COL_BRWNEG_TOTAL 		5

#define LIN_BRWNEG_QUANTIDADE		2
#define LIN_BRWNEG_VALUNIT		3
#define LIN_BRWNEG_VALBRUTO		4
#define LIN_BRWNEG_MAISDAP		6
#define LIN_BRWNEG_MENOSIMP		7
#define LIN_BRWNEG_MENOSRTZ		8
#define LIN_BRWNEG_VALLIQU		10
#define LIN_BRWNEG_QTDSERV		13
#define LIN_BRWNEG_VALSERV		14

#define COL_ASERV_CODDESP		1
#define COL_ASERV_DESDESP		2
#define COL_ASERV_QTDDESP		3


/** {Protheus.doc} OGM010
Rotina para compra de produto em depositado.
Esta rotina tem por objetivo automatizar o processo de devolução de
mercadoria em deposito por terceiro, quando da compra da mesma pela
empresa.

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/1978
@Uso: 		OG - Originação de Grãos
*/
Function OGM010()
Local aCords 	:= FWGetDialogSize( oMainWnd )
Local aButtons := {}
Local oDlg		:= Nil
Local oFwLayer	:= Nil
Local oPnL1C1	:= Nil
Local oPnL2C1	:= Nil
Local oPnL2C2	:= Nil
Local oPnL3C1	:= Nil
Local oPnL3C2	:= Nil

Local oBrO		:= LoadBitmap( GetResources(), "br_branco" )
Local oBrX		:= LoadBitmap( GetResources(), "br_verde" )
Local oStO		:= LoadBitmap( GetResources(), "unchecked_15" )
Local oStX		:= LoadBitmap( GetResources(), "checked_15" )

Local nX		:= 0

Local bKeyF10	:= SetKey( VK_F10, { || NegociEnt( ) } )
Local bKeyF11	:= SetKey( VK_F11, { || SelectEnt( ) } )

Private cCodEnt	:= Space( TamSX3( "NJ0_CODENT" )[1] )
Private cLojEnt	:= Space( TamSX3( "NJ0_LOJENT" )[1] )

Private nQtd	:= 0
Private nVlr	 	:= 0
Private nQtdRtz	:= 0
Private nVlrRtz := 0
Private nVUn	:= 0
Private nVUnDAP	:= 0
Private nVlrDAP	:= 0

Private cCtrCom	:= Space( TamSX3( "NJR_CODCTR" )[1] )
Private cCondPg	:= Space( TamSX3( "E4_CODIGO"  )[1] )
Private cCodTra	:= Space( TamSX3( "A4_COD"     )[1] )
Private cCodVe1	:= Space( TamSX3( "DA3_COD"    )[1] )
Private cNFPSer	:= Space( TamSX3( "D1_NFPSER"  )[1] )
Private cNFPNum	:= Space( TamSX3( "D1_NFPNUM"  )[1] )

Private nQtdSrv	:= 0
Private nVlrSrv	:= 0
Private cCondPgSv	:= Space( TamSX3( "E4_CODIGO"  )[1] )
Private cNFPSerSv	:= Space( TamSX3( "D1_NFPSER"  )[1] )
Private cNFPNumSv	:= Space( TamSX3( "D1_NFPNUM"  )[1] )
Private aServicos := {}

Private lTransg	:= .f.
Private lIncDAP	:= .f.
Private lSldMar	:= .f.
Private cTrfDst := ""
Private aRegNJI := {}
Private oBrwEnt	:= Nil
Private oBrwSld	:= Nil
Private oBrwCtr	:= Nil
Private oBrwNeg	:= Nil
Private aItsEnt	:= Array( 1, COL_BRWENT_TOTAL )
Private aItsSld	:= Array( 1, COL_BRWSLD_TOTAL )
Private aItsCtr	:= Array( 1, COL_BRWCTR_TOTAL )
Private aItsNeg	:= Array( 1, COL_BRWCTR_TOTAL )

Private cPicQtd	:= "@E 999,999,999.99"
Private cPicVlr	:= "@E 999,999,999.99"
Private cAliasPVSV := ""
Private nRecnoPVSV := 0
Private cPVServ	:= ""

oDlg := TDialog():New( aCords[ 1 ], aCords[ 2 ], aCords[ 3 ], aCords[ 4 ], OemToAnsi( STR0001 ), , , , , CLR_BLACK, CLR_WHITE, , , .t. ) //"Compra de Produto em Depósito"

oFwLayer := FwLayer():New()
oFwLayer:Init( oDlg, .f., .t. )

oFwLayer:AddLine( "L1", 20, .t. )
oFwLayer:AddLine( "L2", 30, .f. )
oFwLayer:AddLine( "L3", 50, .f. )

oFwLayer:AddCollumn( "L1C1", 100, .f., "L1" )
oFwLayer:AddCollumn( "L2C1", 050, .f., "L2" )
oFwLayer:AddCollumn( "L2C2", 050, .f., "L2" )
oFwLayer:AddCollumn( "L3C1", 050, .f., "L3" )
oFwLayer:AddCollumn( "L3C2", 050, .f., "L3" )

oFwLayer:AddWindow( "L1C1", "JL1C1", OemToAnsi( STR0002 ), 100, .f., .t., {||}, "L1", {||} ) //"Entidade"
oFwLayer:AddWindow( "L2C1", "JL2C1", OemToAnsi( STR0003 ), 100, .f., .t., {||}, "L2", {||} ) //"Saldos da Entidade"
oFwLayer:AddWindow( "L2C2", "JL2C2", OemToAnsi( STR0004 ), 100, .f., .t., {||}, "L2", {||} ) //"Contratos da Entidade"
oFwLayer:AddWindow( "L3C1", "JL3C1", OemToAnsi( STR0005 ), 100, .f., .t., {||}, "L3", {||} ) //"Resultado"
oFwLayer:AddWindow( "L3C2", "JL3C2", OemToAnsi( "" ), 100, .f., .t., {||}, "L3", {||} )

oPnL1C1	:= oFwLayer:GetWinPanel( "L1C1", "JL1C1", "L1" )
oPnL2C1	:= oFwLayer:GetWinPanel( "L2C1", "JL2C1", "L2" )
oPnL2C2	:= oFwLayer:GetWinPanel( "L2C2", "JL2C2", "L2" )
oPnL3C1	:= oFwLayer:GetWinPanel( "L3C1", "JL3C1", "L3" )
oPnL3C2	:= oFwLayer:GetWinPanel( "L3C2", "JL3C2", "L3" )


oBrwEnt := TCBrowse():New( 01, 01, 260, 156, , , , oPnL1C1, , , , , , , , , , , , .f., ,.t., , .f. )
oBrwEnt:Align := CONTROL_ALIGN_ALLCLIENT
oBrwEnt:bLDblClick := {|| SelectEnt( ) }
oBrwEnt:lHScroll := .f.
oBrwEnt:lVScroll := .f.

oBrwEnt:AddColumn( TCColumn():New( ""				, { || IIf( aItsEnt[ oBrwEnt:nAt, COL_BRWENT_MARCA ] == "1", oBrX, oBrO ) } 	,,,,"CENTER"	, 040,.t.,.t.,,,,.f.,) )
oBrwEnt:AddColumn( TCColumn():New( STR0006 		, { || aItsEnt[ oBrwEnt:nAt, COL_BRWENT_FILIAL		] }							,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Filial"
oBrwEnt:AddColumn( TCColumn():New( STR0007 		, { || aItsEnt[ oBrwEnt:nAt, COL_BRWENT_CODIGO		] }							,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Codigo"
oBrwEnt:AddColumn( TCColumn():New( STR0008 			, { || aItsEnt[ oBrwEnt:nAt, COL_BRWENT_LOJA		] }							,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Loja"
oBrwEnt:AddColumn( TCColumn():New( STR0009 			, { || aItsEnt[ oBrwEnt:nAt, COL_BRWENT_NOME		] }							,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Nome"
oBrwEnt:AddColumn( TCColumn():New( STR0010	, { || aItsEnt[ oBrwEnt:nAt, COL_BRWENT_NOMLOJ		] }							,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Nome da Loja"
oBrwEnt:AddColumn( TCColumn():New( STR0011			, { || aItsEnt[ oBrwEnt:nAt, COL_BRWENT_CLASSE 		] }							,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Tipo"
oBrwEnt:AddColumn( TCColumn():New( " "      		, { || aItsEnt[ oBrwEnt:nAt, COL_BRWENT_VAZIO		] }							,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) )


oBrwSld := TCBrowse():New( 01, 01, 260, 156, , , , oPnL2C1, , , , , , , , , , , , .f., ,.t., , .f. )
oBrwSld:Align := CONTROL_ALIGN_ALLCLIENT
oBrwSld:bLDblClick := {|| MarcaUmSld( ) }

oBrwSld:AddColumn( TCColumn():New( ""				, { || IIf( aItsSld[ oBrwSld:nAt, COL_BRWSLD_MARCA ] == "1", oBrX, oBrO ) } 		,,,,"CENTER"	, 040,.t.,.t.,,,,.f.,) )
oBrwSld:AddColumn( TCColumn():New( STR0006 		, { || aItsSld[ oBrwSld:nAt, COL_BRWSLD_FILIAL		] }								,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Filial"
oBrwSld:AddColumn( TCColumn():New( STR0012 			, { || aItsSld[ oBrwSld:nAt, COL_BRWSLD_CODSAF		] }								,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Safra"
oBrwSld:AddColumn( TCColumn():New( STR0013 		, { || aItsSld[ oBrwSld:nAt, COL_BRWSLD_PRODUTO		] }								,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Produto"
//oBrwSld:AddColumn( TCColumn():New( STR0014 		, { || aItsSld[ oBrwSld:nAt, COL_BRWSLD_ESPECIE		] }								,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Especie"
//oBrwSld:AddColumn( TCColumn():New( STR0015			, { || aItsSld[ oBrwSld:nAt, COL_BRWSLD_LOCAL		] }								,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Local"
oBrwSld:AddColumn( TCColumn():New( STR0016			, { || Transform( aItsSld[ oBrwSld:nAt, COL_BRWSLD_SALDO 			], cPicQtd ) }	,,,,"RIGHT"		,    ,.f.,.t.,,,,.f.,) ) //"Saldo"
oBrwSld:AddColumn( TCColumn():New( STR0017		, { || Transform( aItsSld[ oBrwSld:nAt, COL_BRWSLD_RESERVA 			], cPicQtd ) }	,,,,"RIGHT"		,    ,.f.,.t.,,,,.f.,) ) //"Reserva"
oBrwSld:AddColumn( TCColumn():New( "Serviço"		, { || Transform( aItsSld[ oBrwSld:nAt, COL_BRWSLD_SERVICO 			], cPicQtd ) }	,,,,"RIGHT"	,    ,.f.,.t.,,,,.f.,) )
oBrwSld:AddColumn( TCColumn():New( STR0018		, { || Transform( aItsSld[ oBrwSld:nAt, COL_BRWSLD_DISPONIVEL		], cPicQtd ) }	,,,,"RIGHT"		,    ,.f.,.t.,,,,.f.,) ) //"Disponivel"
oBrwSld:AddColumn( TCColumn():New( "Retido"		, { || Transform( aItsSld[ oBrwSld:nAt, COL_BRWSLD_RETIDO			], cPicQtd ) }	,,,,"RIGHT"	,    ,.f.,.t.,,,,.f.,) )
oBrwSld:AddColumn( TCColumn():New( " "      		, { || aItsSld[ oBrwSld:nAt, COL_BRWSLD_VAZIO		] }								,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) )


oBrwCtr := TCBrowse():New( 01, 01, 260, 156, , , , oPnL2C2, , , , , , , , , , , , .f., ,.t., , .f. )
oBrwCtr:Align := CONTROL_ALIGN_ALLCLIENT
oBrwCtr:bLDblClick := {|| MarcaUmCtr( ) }

oBrwCtr:AddColumn( TCColumn():New( ""				, { || IIf( aItsCtr[ oBrwCtr:nAt, COL_BRWCTR_MARCA ] == "1", oBrX, oBrO ) } 		,,,,"CENTER"	, 040,.t.,.t.,,,,.f.,) )
oBrwCtr:AddColumn( TCColumn():New( STR0006 		, { || aItsCtr[ oBrwCtr:nAt, COL_BRWCTR_FILIAL		] }								,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Filial"
oBrwCtr:AddColumn( TCColumn():New( STR0011 			, { || aItsCtr[ oBrwCtr:nAt, COL_BRWCTR_MODELO		] }								,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Tipo"
oBrwCtr:AddColumn( TCColumn():New( STR0007 		, { || aItsCtr[ oBrwCtr:nAt, COL_BRWCTR_CODIGO		] }								,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Codigo"
oBrwCtr:AddColumn( TCColumn():New( STR0019 		, { || aItsCtr[ oBrwCtr:nAt, COL_BRWCTR_DESCRICAO	] }								,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Descrição"
oBrwCtr:AddColumn( TCColumn():New( STR0020			, { || aItsCtr[ oBrwCtr:nAt, COL_BRWCTR_INDICE		] }								,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Indice"
oBrwCtr:AddColumn( TCColumn():New( "Desc. Indice"	, { || aItsCtr[ oBrwCtr:nAt, COL_BRWCTR_DESCIND	] }								,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) )
oBrwCtr:AddColumn( TCColumn():New( "U.M."			, { || aItsCtr[ oBrwCtr:nAt, COL_BRWCTR_UM1NK0		] }								,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) )
oBrwCtr:AddColumn( TCColumn():New( STR0021	, { || Transform( aItsCtr[ oBrwCtr:nAt, COL_BRWCTR_VLRIDX			], cPicVlr ) }	,,,,"RIGHT"		,    ,.f.,.t.,,,,.f.,) ) //"Valor Indice"
oBrwCtr:AddColumn( TCColumn():New( STR0022		, { || aItsCtr[ oBrwCtr:nAt, COL_BRWCTR_CONDPG		] }								,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Cond. Pag."
oBrwCtr:AddColumn( TCColumn():New( " "      		, { || aItsCtr[ oBrwCtr:nAt, COL_BRWCTR_VAZIO		] }								,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) )


oBrwNeg := TCBrowse():New( 01, 01, 260, 156, , , , oPnL3C1, , , , , , , , , , , , .f., ,.t., , .f. )
oBrwNeg:Align := CONTROL_ALIGN_ALLCLIENT
oBrwNeg:bLDblClick := {|| NegociEnt( ) }

oBrwNeg:AddColumn( TCColumn():New( STR0023 		, { || aItsNeg[ oBrwNeg:nAt, COL_BRWNEG_ITEM		] }	,,,,"LEFT"		, 020,.f.,.t.,,,,.f.,) ) //"Item"
oBrwNeg:AddColumn( TCColumn():New( STR0019 	, { || aItsNeg[ oBrwNeg:nAt, COL_BRWNEG_DESCRICAO	] }	,,,,"LEFT"		, 100,.f.,.t.,,,,.f.,) ) //"Descrição"
oBrwNeg:AddColumn( TCColumn():New( STR0024		, { || aItsNeg[ oBrwNeg:nAt, COL_BRWNEG_VALOR 		] }	,,,,"RIGHT"		, 050,.f.,.t.,,,,.f.,) ) //"Valor"
oBrwNeg:AddColumn( TCColumn():New( " "      	, { || aItsNeg[ oBrwNeg:nAt, COL_BRWNEG_VAZIO		] }	,,,,"LEFT"		, 020,.f.,.t.,,,,.f.,) )

aadd(aButtons,{'GeraCTR',{|| EnchBrwCtr(.t.)},STR0025}) //'Gera CTR Modelo'

oDlg:Activate( , , , .t., {|| .t. }, , { || EnchoiceBar( oDlg, {|| ExecMovtos() },{|| oDlg:End() },, @aButtons ) } )

SetKey( VK_F10, bKeyF10 )
SetKey( VK_F11, bKeyF11 )

Return( Nil )

/** {Protheus.doc} ExecMovtos

@param: 	Nil
@return:	.T. se tudo ok; .F. caso contrário
@author: 	Marlon Richard Trettin
@since: 	15/07/14
@Uso: 		OG - Originação de Grãos
*/
Static Function ExecMovtos()

Local lRetorno	:= .t.
Local nX := 0
Local aRet := {}

If nQtd <= 0 .And. nQtdSrv <= 0 
	MsgAlert("Não foi informada nenhuma quantidade a ser negociada."+Chr(13)+"Nenhum movimento será gerado.")
	Return( .F. )
EndIf

For nX := 1 to Len( aItsSld )
	If aItsSld[ nX, COL_BRWSLD_MARCA ] == "1"
		Exit
	EndIf
Next nX

If MsgYesNo("Gerar os movimentos fiscais conforme dados do quadro 'Resultados'?")

	BEGIN SEQUENCE
	
	BEGIN TRANSACTION

	If nQtd > 0
	
		MsgRun( "Gerando devolução da Entidade..."	, "Movimento Fiscal" 	, {|| lRetorno := GeraDevFis( nQtd ) } )
		If .Not. lRetorno
			DisarmTransaction()
			BREAK
		EndIf
	
		MsgRun( "Gerando Compra da Entidade..."		, "Movimento Fiscal" 	, {|| lRetorno := GeraComFis( nQtd, cNFPSer, cNFPNum ) } )
		If .Not. lRetorno
			DisarmTransaction()
			BREAK
		EndIf			
	EndIf
	
	If nQtdSrv > 0 
		
		MsgRun( "Atualizando Despesas..."				, "Movimento Fiscal" 	, {|| lRetorno := AtualzZMY() } )
		If .Not. lRetorno
			DisarmTransaction()
			BREAK
		EndIf

		MsgRun( "Gerando Devolução do Serviço..."		, "Movimento Fiscal" 	, {|| lRetorno := GeraDevFis( aItsSld[ nX, COL_BRWSLD_SERVICO ] ) } )
		If .Not. lRetorno
			DisarmTransaction()
			BREAK
		EndIf
	
		MsgRun( "Gerando NF de Compra do Serviço..."	, "Movimento Fiscal" 	, {|| lRetorno := GeraComFis( nQtdSrv, cNFPSerSv, cNFPNumSv ) } )
		If .Not. lRetorno
			DisarmTransaction()
			BREAK
		EndIf

		MsgRun( "Gerando PV de Serviço..."				, "Movimento Fiscal" 	, {|| lRetorno := GeraPVSrv() } )
		If .Not. lRetorno
			DisarmTransaction()
			BREAK
		EndIf

		MsgRun( "Atualizando Retenções..."				, "Movimento Fiscal" 	, {|| lRetorno := AtualzNJK() } )
		If .Not. lRetorno
			DisarmTransaction()
			BREAK
		EndIf

	EndIf
	
	END TRANSACTION

	If lRetorno .And. Len( aRegNJI ) = 2

		For nX := 1 to Len( aRegNJI )
			NJI->( dbGoto( aRegNJI[ nX ] ) )
			OGA240PREP()
		Next nX
		
		// Faz a geração do documento de saída
		If !Empty(cAliasPVSV)
			
			DbSelectArea( "SC5" )
			DbGoTo( nRecnoPVSV )
			MsgRun( "Gerando NF de Serviço..."	, "Movimento Fiscal" 	, {|| aRet := AgrGeraNFS( SC5->C5_NUM ) } )
			lRetorno := ( Len( aRet ) > 0 )
			
			cAliasPVSV := ""
			nRecnoPVSV := 0
		EndIF

	EndIf
	
	// Faz refresh nos browsers
	EnchBrwSld()
	LimpBrwCtr()
	LimpBrwNeg()

	END SEQUENCE

	If lRetorno	
		MsgInfo("Movimentos gerados com sucesso!")
		nQtdSrv := 0
		nVlrSrv := 0
		nQtd 	 := 0
		nVlr 	 := 0
		nQtdRtz := 0
		nVlrRtz := 0
		nVlrDAP := 0
		cPVServ := ""
	Else
		MsgStop("A transação foi desfeita!"+chr(13)+"Nenhum movimento foi gerado.")
	EndIf

EndIf

Return( lRetorno )

/** {Protheus.doc} ValidEnt
Valida entidade selecionada

@param: 	Nil
@return:	lRetorno - Verdadeiro se encontrou a entidade
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		OG - Originação de Grãos
*/
Static Function SelectEnt( )
Local lRetorno	:= .t.
Local oDlg		:= Nil
Local nAcao		:= 0

oDlg 	:= TDialog():New( 0, 0, 28, 350, OemToAnsi( "Selecione a Entidade" ),,,,,CLR_BLACK,CLR_WHITE,,,.t.)

oTitEnt := TSay():New( 004, 004, {|| OemToAnsi( "Entidade" ) }, oDlg, , , , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 )
oCodEnt := TGet():New( 001, 030, { |u| If( PCount() > 0, cCodEnt := u, cCodEnt ) } , oDlg, 040, 010, "@!", { || .t. }, CLR_BLACK, CLR_WHITE, , .f., , .t., , .f., { || .t. }, .f., .f., , .f., .f., "NJ0"	,"cCodEnt", , , , )
oLojEnt := TGet():New( 001, 072, { |u| If( PCount() > 0, cLojEnt := u, cLojEnt ) } , oDlg, 020, 010, "@!", { || .t. }, CLR_BLACK, CLR_WHITE, , .f., , .t., , .f., { || .f. }, .f., .f., , .f., .f., ,"cLojEnt", , , , )

oTButt 	:= TButton():New( 01, 135, "Confirma", oDlg, { || nAcao := 1, oDlg:End() }, 040, 012, , , .f., .t., .f., , .f., , , .f. )

oDlg:Activate( , , , .t., { | | .t. }, , { || } )

If nAcao = 1

	dbSelectArea( "NJ0" )
	dbSetOrder( 1 )
	If dbSeek( FWxFilial( "NJ0" ) + cCodEnt + cLojEnt )
		EnchBrwEnt( )
		EnchBrwSld( )
		LimpBrwCtr( )
		LimpBrwNeg()
		lRetorno := .t.
	Else
		LimpBrwEnt( )
		LimpBrwSld( )
		LimpBrwCtr( )
		LimpBrwNeg()
		lRetorno := .f.
	EndIf

EndIf

Return( lRetorno )


/** {Protheus.doc} NegociEnt


@param: 	Nil
@return:	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		OG - Originação de Grãos
*/
Static Function NegociEnt( )
Local aAreaAtu		:= GetArea()
Local nOpcao		:= 0
Local aButtons		:= {}
Local aAux			:= {}
Local nTamH 		:= 560 // ( GetScreenRes()[1] - 500 )
Local nTamV 		:= 450 // ( GetScreenRes()[2] - 500 )
Local oFont12B 	:= TFont():New('Arial',,-12,,.T.)

Local nX			:= 0

Local oDlg			:= Nil
Local lExistEnt		:= .T.
Local lExistSld		:= .f.
Local lExistCtr		:= .f.
Local lExistSrv		:= .T.

Local nPosSld := nPosCtr := 0
Private nVlrLiq := 0
Private oGQtSv, oGVlSv, oGCnSv, oGSrSv, oGNfSv
Private lChkSrv := ( nQtdSrv > 0 )

CalcVenda() // Calcula os valores de desconto e valor líquido

For nX := 1 to Len( aItsEnt )
	If aItsEnt[ nX, COL_BRWENT_MARCA ] == "1"
		lExistEnt := .t.
		Exit
	EndIf
Next nX

For nX := 1 to Len( aItsSld )
	If aItsSld[ nX, COL_BRWSLD_MARCA ] == "1"
		lExistSld := .t.
		nPosSld := nX
		Exit
	EndIf
Next nX

For nX := 1 to Len( aItsCtr )
	If aItsCtr[ nX, COL_BRWCTR_MARCA ] == "1"
		// Converte a Cotação do Indice (NK0) da unidade de medida do indice para a unidade de medida do Contrato (NJR)
		nVUn 		:= AGRX001(aItsCtr[ nX, COL_BRWCTR_UM1NJR ], aItsCtr[ nX, COL_BRWCTR_UM1NK0 ], aItsCtr[ nX, COL_BRWCTR_VLRIDX ] )
		cCondPg	:= aItsCtr[ nX, COL_BRWCTR_CONDPG ]
		nPosCtr 	:= nX
		lExistCtr	:= .t.
		Exit
	EndIf
Next nX

If .Not. ( lExistEnt .And. lExistSld .And. lExistCtr )
	Return( Nil )
EndIf

lExistSrv := (aItsSld[ nPosSld, COL_BRWSLD_SERVICO ] + aItsSld[ nPosSld, COL_BRWSLD_RETIDO ] > 0)
If lExistSrv 
	cCondPgSv	:= iIf(Empty(cCondPgSv), cCondPg, cCondPgSv)
EndIf

oDlg := TDialog():New( 0, 0, nTamV, nTamH, OemToAnsi( "Valores Negociados" ), , , , , CLR_BLACK, CLR_WHITE, , , .t. )
oDlg:lEscClose := .f.

oSay1  := TSay():New( 005, 005, {|| OemToAnsi( "Safra" ) }									, oDlg, , 			, , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 )
oSay11 := TSay():New( 014, 005, {|| OemToAnsi( aItsSld[ nPosSld, COL_BRWSLD_CODSAF ] ) }	, oDlg, ,oFont12B , , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 )
oSay2  := TSay():New( 005, 050, {|| OemToAnsi( "Produto" ) }									, oDlg, , 			, , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 )
oSay21 := TSay():New( 014, 050, {|| OemToAnsi( aItsSld[ nPosSld, COL_BRWSLD_PRODUTO ] ) }, oDlg, ,oFont12B , , , , .t., CLR_BLACK, CLR_WHITE, 080, 010 )
//oSay3  := TSay():New( 005, 135, {|| OemToAnsi( "Espécie" ) }									, oDlg, , 			, , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 )
//oSay31 := TSay():New( 014, 135, {|| OemToAnsi( aItsSld[ nPosSld, COL_BRWSLD_ESPECIE ] ) }, oDlg, ,oFont12B , , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 )
//oSay4  := TSay():New( 005, 180, {|| OemToAnsi( "Local" ) }									, oDlg, , 			, , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 )
//oSay41 := TSay():New( 014, 180, {|| OemToAnsi( aItsSld[ nPosSld, COL_BRWSLD_LOCAL ] ) }	, oDlg, ,oFont12B , , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 )
oSay5  := TSay():New( 005, 225, {|| OemToAnsi( "Vlr. Unit. (por "+aItsCtr[ nPosCtr, COL_BRWCTR_UM1NJR ]+")" ) }		, oDlg, , , , , , .t., CLR_BLACK, CLR_WHITE, 080, 010 )
oSay51 := TSay():New( 014, 235, {|| OemToAnsi( Transform( nVUn, cPicVlr ) ) }				, oDlg, ,oFont12B , , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 )

@ 027,003 TO 145,280 LABEL " Disponível Venda: "+Transform(aItsSld[ nPosSld, COL_BRWSLD_DISPONIVEL ], cPicQtd)+" "  OF oDlg PIXEL

oLQtd 		:= TSay():New( 042, 010, {|| OemToAnsi( "Quantidade (em "+aItsCtr[ nPosCtr, COL_BRWCTR_UM1NJR ]+"):" ) }		, oDlg, , , , , , .t., CLR_BLACK, CLR_WHITE, 060, 010 )
oGQtd 		:= TGet():New( 040, 070, { |u| If( PCount() > 0, nQtd := u, nQtd ) } , oDlg, 060, 010, cPicQtd, {|| nVlr:=nQtd*nVUn, CalcVenda(), oGVlr:CtrlRefresh(), oGVlrRtz:CtrlRefresh(), oGVlrDAP:CtrlRefresh(), oLVlrLiq:CtrlRefresh(), .t. }, CLR_BLACK, CLR_WHITE, , .f., , .t., , .f., { || .T. }, .f., .f., , .f., .f., ,"nQtd", , , , )

oLVlr		:= TSay():New( 042, 150, {|| OemToAnsi( "Valor:" ) }				, oDlg, , , , , , .t., CLR_BLACK, CLR_WHITE, 060, 010 )
oGVlr		:= TGet():New( 040, 200, { |u| If( PCount() > 0, nVlr := u, nVlr ) } , oDlg, 060, 010, cPicVlr, {|| nQtd:=nVlr/nVUn, CalcVenda(), oGQtd:CtrlRefresh(), oGVlrRtz:CtrlRefresh(), oGVlrDAP:CtrlRefresh(), oLVlrLiq:CtrlRefresh(), .t. }, CLR_BLACK, CLR_WHITE, , .f., , .t., , .f., { || .T. }, .f., .f., , .f., .f., ,"nVlr", , , , )

oLQtdRtz 	:= TSay():New( 057, 010, {|| OemToAnsi( "Cred. Royalties:" ) }	, oDlg, , , , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 )
oGQtdRtz 	:= TGet():New( 055, 070, { |u| If( PCount() > 0, nQtdRtz := u, nQtdRtz ) } , oDlg, 060, 010, cPicQtd, { || CalcVenda(), oGVlrRtz:CtrlRefresh(), oGVlrDAP:CtrlRefresh(), oLVlrLiq:CtrlRefresh(), .t. }, CLR_BLACK, CLR_WHITE, , .f., , .t., , .f., { || lTransg }, .f., .f., , .f., .f., ,"nQtdRtz", , , , )

oLVlrRtz 	:= TSay():New( 057, 150, {|| OemToAnsi( "- Vlr. Royalties:" ) }	, oDlg, , , , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 )
oGVlrRtz 	:= TGet():New( 055, 200, { |u| If( PCount() > 0, nVlrRtz := u, nVlrRtz ) } , oDlg, 060, 010, cPicVlr, { || .t. }, CLR_BLACK, CLR_WHITE, , .f., , .t., , .f., { || .f. }, .f., .f., , .f., .f., ,"nVlrRtz", , , , )

oLVlrDAP	:= TSay():New( 072, 150, {|| OemToAnsi( "+ Vlr. DAP:" ) }		, oDlg, , , , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 )
oGVlrDAP	:= TGet():New( 070, 200, { |u| If( PCount() > 0, nVlrDAP := u, nVlrDAP ) } , oDlg, 060, 010, cPicVlr, { || .t. }, CLR_BLACK, CLR_WHITE, , .f., , .t., , .f., { || .f. }, .f., .f., , .f., .f., ,"nVlrDAP", , , , )

@ 084,150 TO 085,260 LABEL ""  OF oDlg PIXEL
oSay8		:= TSay():New( 088, 150, {|| OemToAnsi( "Valor Líquido:" ) }		, oDlg, , , , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 )
oLVlrLiq 	:= TSay():New( 088, 215, {|| OemToAnsi( Transform( nVlrLiq, cPicVlr ) ) }	, oDlg, ,oFont12B , , , , .t., CLR_BLACK, CLR_WHITE, 060, 010 )

oLCondPg	:= TSay():New( 102, 010, {|| OemToAnsi( "Cond. Pagto:" ) }		, oDlg, , , , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 )
oGCondPg	:= TGet():New( 100, 070, { |u| If( PCount() > 0, cCondPg := u, cCondPg ) } , oDlg, 060, 010, "@!", { || .t. }, CLR_BLACK, CLR_WHITE, , .f., , .t., , .f., { || .t. }, .f., .f., , .f., .f., "SE4", "cCondPg", , , , )

oLCodTra	:= TSay():New( 117, 010, {|| OemToAnsi( "Transportadora:" ) }	, oDlg, , , , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 )
oGCodTra	:= TGet():New( 115, 070, { |u| If( PCount() > 0, cCodTra := u, cCodTra ) } , oDlg, 060, 010, "@!", { || .t. }, CLR_BLACK, CLR_WHITE, , .f., , .t., , .f., { || .t. }, .f., .f., , .f., .f., "SA4", "cCodTra", , , , )

oLCodVe1	:= TSay():New( 117, 150, {|| OemToAnsi( "Veiculo:" ) }			, oDlg, , , , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 )
oGCodVe1	:= TGet():New( 115, 200, { |u| If( PCount() > 0, cCodVe1 := u, cCodVe1 ) } , oDlg, 060, 010, "@!", { || .t. }, CLR_BLACK, CLR_WHITE, , .f., , .t., , .f., { || .t. }, .f., .f., , .f., .f., "DA3", "cCodVe1", , , , )

oLNFPSer	:= TSay():New( 132, 010, {|| OemToAnsi( "NFP Serie:" ) }			, oDlg, , , , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 )
oGNFPSer	:= TGet():New( 130, 070, { |u| If( PCount() > 0, cNFPSer := u, cNFPSer ) } , oDlg, 060, 010, "@!", { || .t. }, CLR_BLACK, CLR_WHITE, , .f., , .t., , .f., { || .t. }, .f., .f., , .f., .f., , "cNFPSer", , , , )

oLNFPNum	:= TSay():New( 132, 150, {|| OemToAnsi( "NFP Numero:" ) }		, oDlg, , , , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 )
oGNFPNum	:= TGet():New( 130, 200, { |u| If( PCount() > 0, cNFPNum := u, cNFPNum ) } , oDlg, 060, 010, "@!", { || .t. }, CLR_BLACK, CLR_WHITE, , .f., , .t., , .f., { || .t. }, .f., .f., , .f., .f., , "cNFPNum", , , , )

@ 152,003 TO 210,280 LABEL "  Serviços: "+Transform(aItsSld[ nPosSld, COL_BRWSLD_SERVICO ], cPicQtd)+" "  OF oDlg PIXEL

oChkSrv := TCheckBox():New( 152, 001, "", {|| lChkSrv },oDlg,10,10,,{|| VldChkSrv(lChkSrv) },,,,,,.T.,"Marque para cobrar os serviços",,{ || lExistSrv }) 

oLQtSv := TSay():New( 167, 010, {|| OemToAnsi( "Quantidade (em "+aItsCtr[ nPosCtr, COL_BRWCTR_UM1NJR ]+"):" ) }		, oDlg, , , , , , .t., CLR_BLACK, CLR_WHITE, 060, 010 )
oGQtSv	:= TGet():New( 165, 070, { |u| If( PCount() > 0, nQtdSrv := u, nQtdSrv ) } , oDlg, 060, 010, cPicQtd, {|| nVlrSrv:=nQtdSrv*nVUn, oGVlSv:CtrlRefresh(), .t. }, CLR_BLACK, CLR_WHITE, , .f., , .t., , .f., { || .F. }, .f., .f., , .f., .f., ,"nQtdSrv", , , , )

oLVlSv	:= TSay():New( 167, 150, {|| OemToAnsi( "Valor:" ) }				, oDlg, , , , , , .t., CLR_BLACK, CLR_WHITE, 060, 010 )
oGVlSv	:= TGet():New( 165, 200, { |u| If( PCount() > 0, nVlrSrv := u, nVlrSrv ) } , oDlg, 060, 010, cPicVlr, {|| nQtdSrv:=nVlrSrv/nVUn, oGQtSv:CtrlRefresh(), .t. }, CLR_BLACK, CLR_WHITE, , .f., , .t., , .f., { || .F. }, .f., .f., , .f., .f., ,"nVlrSrv", , , , )

oSay6	:= TSay():New( 182, 010, {|| OemToAnsi( "Cond. Pagto:" ) }		, oDlg, , , , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 )
oGCnSv	:= TGet():New( 180, 070, { |u| If( PCount() > 0, cCondPgSv := u, cCondPgSv ) } , oDlg, 060, 010, "@!", { || .t. }, CLR_BLACK, CLR_WHITE, , .f., , .t., , .f., { || lChkSrv }, .f., .f., , .f., .f., "SE4", "cCondPgSv", , , , )

oSay7	:= TSay():New( 197, 010, {|| OemToAnsi( "NFP Serie:" ) }			, oDlg, , , , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 )
oGSrSv	:= TGet():New( 195, 070, { |u| If( PCount() > 0, cNFPSerSv := u, cNFPSerSv ) } , oDlg, 060, 010, "@!", { || .t. }, CLR_BLACK, CLR_WHITE, , .f., , .t., , .f., { || lChkSrv }, .f., .f., , .f., .f., , "cNFPSerSv", , , , )

oSay8	:= TSay():New( 197, 150, {|| OemToAnsi( "NFP Numero:" ) }		, oDlg, , , , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 )
oGNfSv	:= TGet():New( 195, 200, { |u| If( PCount() > 0, cNFPNumSv := u, cNFPNumSv ) } , oDlg, 060, 010, "@!", { || .t. }, CLR_BLACK, CLR_WHITE, , .f., , .t., , .f., { || lChkSrv }, .f., .f., , .f., .f., , "cNFPNumSv", , , , )

oDlg:Activate( , , , .t., { || .t. }, , { || EnchoiceBar( oDlg, {|| iIf(TudoOK(nPosSld), (nOpcao:=1, oDlg:End()), NIL) },{|| nOpcao := 0, oDlg:End() },, @aButtons ) } )

If nOpcao = 1

	aItsNeg[ LIN_BRWNEG_QUANTIDADE	, COL_BRWNEG_VALOR ] := Transform( nQtd, cPicQtd )
	aItsNeg[ LIN_BRWNEG_VALUNIT		, COL_BRWNEG_VALOR ] := Transform( nVUn, cPicVlr )
	aItsNeg[ LIN_BRWNEG_VALBRUTO		, COL_BRWNEG_VALOR ] := Transform( nVlr, cPicVlr )
	aItsNeg[ LIN_BRWNEG_MAISDAP		, COL_BRWNEG_VALOR ] := Transform( nVlrDAP, cPicVlr )
	aItsNeg[ LIN_BRWNEG_MENOSRTZ		, COL_BRWNEG_VALOR ] := Transform( nVlrRtz, cPicVlr )
	aItsNeg[ LIN_BRWNEG_VALLIQU		, COL_BRWNEG_VALOR ] := Transform( nVlrLiq, cPicVlr )
	
	If lExistSrv
		aItsNeg[ LIN_BRWNEG_QTDSERV		, COL_BRWNEG_VALOR ] := Transform( nQtdSrv, cPicQtd )
		aItsNeg[ LIN_BRWNEG_VALSERV		, COL_BRWNEG_VALOR ] := Transform( nVlrSrv, cPicVlr )	
		
		If nQtdSrv > 0
			// Retorna num array os totais por tipo de serviço
			aServicos := ExtratServ()
			
			If aItsSld[ nPosSld, COL_BRWSLD_RETIDO ] > 0 // Se possui retenções
				ExtratRet() // Adiciona os códigos de retencões no array aServicos				
			EndIf
			
		Else
			aServicos := {}
		EndIf
			
		aAux := aClone( aItsNeg )
		aItsNeg := {}
		For nX := 1 to LIN_BRWNEG_VALSERV
			aAdd( aItsNeg, Array( COL_BRWNEG_TOTAL ) )
			aItsNeg[ Len( aItsNeg ), COL_BRWNEG_ITEM		] := aAux[ nX, COL_BRWNEG_ITEM ]
			aItsNeg[ Len( aItsNeg ), COL_BRWNEG_DESCRICAO	] := aAux[ nX, COL_BRWNEG_DESCRICAO ]
			aItsNeg[ Len( aItsNeg ), COL_BRWNEG_VALOR		] := aAux[ nX, COL_BRWNEG_VALOR ]
			aItsNeg[ Len( aItsNeg ), COL_BRWNEG_VAZIO 		] := aAux[ nX, COL_BRWNEG_VAZIO ]
		Next nX
		
		If Len(aServicos) > 0
		
			aAdd( aItsNeg, Array( COL_BRWNEG_TOTAL ) )
			aItsNeg[ Len( aItsNeg ), COL_BRWNEG_ITEM		] := StrZero( Len( aItsNeg ), 3 )
			aItsNeg[ Len( aItsNeg ), COL_BRWNEG_DESCRICAO	] := "--- Detalhamento dos Serviços (em "+aItsCtr[ nPosCtr, COL_BRWCTR_UM1NJR ]+") ---"
			aItsNeg[ Len( aItsNeg ), COL_BRWNEG_VALOR		] := "---------------"
			aItsNeg[ Len( aItsNeg ), COL_BRWNEG_VAZIO 		] := ""
				
			For nX := 1 to Len(aServicos)
				aAdd( aItsNeg, Array( COL_BRWNEG_TOTAL ) )
				aItsNeg[ Len( aItsNeg ), COL_BRWNEG_ITEM		] := StrZero( Len( aItsNeg ), 3 )
				aItsNeg[ Len( aItsNeg ), COL_BRWNEG_DESCRICAO	] := aServicos[ nX, COL_ASERV_CODDESP ] + " " + aServicos[ nX, COL_ASERV_DESDESP ]
				aItsNeg[ Len( aItsNeg ), COL_BRWNEG_VALOR		] := aServicos[ nX, COL_ASERV_QTDDESP ]
				aItsNeg[ Len( aItsNeg ), COL_BRWNEG_VAZIO 		] := ""
			Next nX
	
		EndIf
		
	EndIf
	
	oBrwNeg:SetArray( aItsNeg )
	oBrwNeg:Refresh()

EndIf

RestArea( aAreaAtu )
Return( .t. )

/** {Protheus.doc} VldChkSrv

@param: 	Nil
@return:	.T.
@author: 	Marlon Richard Trettin
@since: 	16/07/2014
@Uso: 		OG - Originação de Grãos
*/
Static Function VldChkSrv()
Local nX := 0

lChkSrv := !( lChkSrv )

For nX := 1 to Len( aItsSld )
	If aItsSld[ nX, COL_BRWSLD_MARCA ] == "1"
		Exit
	EndIf
Next nX

If lChkSrv
	nQtdSrv := aItsSld[ nX, COL_BRWSLD_SERVICO ] + aItsSld[ nX, COL_BRWSLD_RETIDO ]
	nVlrSrv := nQtdSrv * nVUn
Else
	nQtdSrv := 0
	nVlrSrv := 0
EndIf

oGNfSv:SetFocus()
oGSrSv:SetFocus()
oGCnSv:SetFocus()
oGQtSv:CtrlRefresh()
oGVlSv:CtrlRefresh()
oGCnSv:CtrlRefresh()
oGSrSv:CtrlRefresh()
oGNfSv:CtrlRefresh()

Return .T.

/** {Protheus.doc} CalcVenda

@param: 	Nil
@return:	Nil
@author: 	Marlon Richard Trettin
@since: 	08/07/2014
@Uso: 		OG - Originação de Grãos
*/
Static Function CalcVenda()

nVlrRtz := 0
nVlrDAP := 0

If lTransg
	If nQtdRtz < nQtd
		nVlrRtz := nQtd - nQtdRtz
		nVlrRtz := ( ( ( nVlrRtz * nVUn ) * 2 ) / 100)
	EndIf
EndIf

If lIncDAP
	nVlrDAP := nQtd * nVUnDAP
EndIf

nVlrLiq := (nVlr - nVlrRtz) + nVlrDAP

Return .T.

/** {Protheus.doc} TudoOK

@param: 	Nil
@return:	Nil
@author: 	Marlon Richard Trettin
@since: 	07/07/2014
@Uso: 		OG - Originação de Grãos
*/
Static Function TudoOK(nPosSld)

If nQtd > aItsSld[ nPosSld, COL_BRWSLD_DISPONIVEL ]
	MsgAlert("Quantidade informada ["+Transform(nQtd, cPicQtd)+"] não pode ser maior que quantidade disponível ["+Transform(aItsSld[ nPosSld, COL_BRWSLD_DISPONIVEL ], cPicQtd)+"] no saldo da entidade. ")
	Return .F.
EndIf
If nQtdSrv > aItsSld[ nPosSld, COL_BRWSLD_SERVICO ] + aItsSld[ nPosSld, COL_BRWSLD_RETIDO ]
	MsgAlert("Quantidade de Serviços informada ["+Transform(nQtdSrv, cPicQtd)+"] não pode ser maior que quantidade de serviços disponível ["+Transform(aItsSld[ nPosSld, COL_BRWSLD_SERVICO ] + aItsSld[ nPosSld, COL_BRWSLD_RETIDO ], cPicQtd)+"] no saldo da entidade.")
	Return .F.
EndIf
If nQtd > 0
	If Empty(cNFPSer)
		MsgAlert("Informe o campo NFP Série da caixa Venda.")
		Return .F.
	EndIf
	If Empty(cNFPNum)
		MsgAlert("Informe o campo NFP Número da caixa Venda.")
		Return .F.
	EndIf
	If Empty(cCondPg)
		MsgAlert("Informe o campo Cond. Pagto. da caixa Venda.")
		Return .F.
	EndIf
	If Substr(cNFPSer,1,1)$' 0'
		MsgAlert("O campo NFP Série da caixa Venda não pode iniciar com espaço ou zero.")
		Return .F.
	EndIf
EndIf
If nQtdSrv > 0
	If Empty(cNFPSerSv)
		MsgAlert("Informe o campo NFP Série da caixa Serviços.")
		Return .F.
	EndIf
	If Empty(cNFPNumSv)
		MsgAlert("Informe o campo NFP Número da caixa Serviços.")
		Return .F.
	EndIf
	If Empty(cCondPgSv)
		MsgAlert("Informe o campo Cond. Pagto. da caixa Serviços.")
		Return .F.
	EndIf
	If Substr(cNFPSerSv,1,1)$' 0'
		MsgAlert("O campo NFP Série da caixa Serviços não pode iniciar com espaço ou zero.")
		Return .F.
	EndIf
EndIf
	
Return .T.

/** {Protheus.doc} EnchBrwEnt

@param: 	Nil
@return:	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		OG - Originação de Grãos
*/
Static Function EnchBrwEnt( )
Local aAux	:= {}

BeginSql Alias "Qry1"
	Select
		NJ0.*
	From
		%Table:NJ0% NJ0		
	Where
		NJ0.NJ0_CODENT  = %exp:cCodEnt% And
		NJ0.NJ0_LOJENT  = %exp:cLojEnt% And
		NJ0.%NotDel%
EndSql
Qry1->( dbGoTop() )
While .Not. Qry1->( Eof() )

	aAdd( aAux, Array( COL_BRWENT_TOTAL ) )
	aAux[ Len( aAux ), COL_BRWENT_MARCA			] := "1"
	aAux[ Len( aAux ), COL_BRWENT_FILIAL		] := FWFilialName( , Qry1->( NJ0_FILIAL ), 1 )
	aAux[ Len( aAux ), COL_BRWENT_CODIGO 		] := Qry1->( NJ0_CODENT ) 
	aAux[ Len( aAux ), COL_BRWENT_LOJA 			] := Qry1->( NJ0_LOJENT )
	aAux[ Len( aAux ), COL_BRWENT_NOME 			] := Qry1->( NJ0_NOME   )
	aAux[ Len( aAux ), COL_BRWENT_NOMLOJ 		] := Qry1->( NJ0_NOMLOJ )
	aAux[ Len( aAux ), COL_BRWENT_CLASSE 		] := X3Combo( "NJ0_CLASSE" , Qry1->( NJ0_CLASSE ) )
	aAux[ Len( aAux ), COL_BRWENT_TOTAL 		] := Qry1->( R_E_C_N_O_ )

	Qry1->( dbSkip() )
EndDo
Qry1->( dbCloseArea() )

aItsEnt := aClone( aAux )
oBrwEnt:SetArray( aItsEnt )
oBrwEnt:Refresh()

Return( Nil )


/** {Protheus.doc} LimpBrwEnt

@param: 	Nil
@return:	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		OG - Originação de Grãos
*/
Static Function LimpBrwEnt( )

	aItsEnt := Array( 1, COL_BRWENT_TOTAL )
	oBrwEnt:SetArray( aItsEnt )
	oBrwEnt:Refresh()

Return( Nil )


/** {Protheus.doc} EnchBrwSld

@param: 	Nil
@return:	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		OG - Originação de Grãos
*/
Static Function EnchBrwSld( )
Local aAux	:= {}
Local nSldServ := 0
Local nSldReserv := 0
Local nSldRetido := 0

/*BeginSql Alias "Qry1"
	Select
		NJ4.*
	From
		%Table:NJ4% NJ4		
	Where
		NJ4.NJ4_CODIGO  = %exp:cCodEnt% And
		NJ4.NJ4_LOJA  = %exp:cLojEnt% And
		NJ4.%NotDel%
	Order By
		NJ4.NJ4_FILIAL,
		NJ4.NJ4_LOJA,
		NJ4.NJ4_CODSAF,
EndSql
Qry1->( dbGoTop() )
While .Not. Qry1->( Eof() )

	// Retorna o saldo de serviço
	nSldServ   := CalcServ()

	nSldReserv := iIf( Qry1->( NJ4_SLDRES ) - nSldServ > 0, Qry1->( NJ4_SLDRES ) - nSldServ, 0 )
	
	// Retorna o saldo de retenções
	nSldRetido := CalcRetido()
	
	aAdd( aAux, Array( COL_BRWSLD_TOTAL ) )
	aAux[ Len( aAux ), COL_BRWSLD_MARCA			] := "0"
	aAux[ Len( aAux ), COL_BRWSLD_FILIAL		] := FWFilialName( cEmpAnt, Qry1->( NJ4_FILIAL ), 1 )
	aAux[ Len( aAux ), COL_BRWSLD_CODSAF 		] := Qry1->( NJ4_CODSAF ) 
	aAux[ Len( aAux ), COL_BRWSLD_PRODUTO 		] := Qry1->( NJ4_DESPRO )
//	aAux[ Len( aAux ), COL_BRWSLD_ESPECIE 		] := Qry1->( NJ4_DESESP )
//	aAux[ Len( aAux ), COL_BRWSLD_LOCAL 		] := Qry1->( NJ4_DESLOC )
	aAux[ Len( aAux ), COL_BRWSLD_SALDO 		] := Qry1->( NJ4_SLDFIS  )
	aAux[ Len( aAux ), COL_BRWSLD_RESERVA 		] := nSldReserv
	aAux[ Len( aAux ), COL_BRWSLD_SERVICO 		] := nSldServ
	aAux[ Len( aAux ), COL_BRWSLD_DISPONIVEL 	] := Qry1->( NJ4_SLDFIS - ( nSldReserv + nSldServ ) )
	aAux[ Len( aAux ), COL_BRWSLD_RETIDO 		] := nSldRetido
	aAux[ Len( aAux ), COL_BRWSLD_VAZIO 		] := ""
	aAux[ Len( aAux ), COL_BRWSLD_TOTAL 		] := Qry1->( R_E_C_N_O_ )

	Qry1->( dbSkip() )
EndDo
Qry1->( dbCloseArea() )

aItsSld := aClone( aAux )
oBrwSld:SetArray( aItsSld )
oBrwSld:Refresh()
*/
Return( Nil )


/** {Protheus.doc} LimpBrwSld
Valida entidade selecionada

@param: 	Nil
@return:	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		OG - Originação de Grãos
*/
Static Function LimpBrwSld( )

	aItsSld := Array( 1, COL_BRWSLD_TOTAL )
	oBrwSld:SetArray( aItsSld )
	oBrwSld:Refresh()

Return( Nil )


/** {Protheus.doc} MarcaUmSld

*/
Static Function MarcaUmSld( )
Local nX		:= 0
Local nLinha	:= oBrwSld:nAt

If Len(aItsSld) > 0
	If aItsSld[ nLinha, COL_BRWSLD_MARCA ] = "1"
		aItsSld[ nLinha, COL_BRWSLD_MARCA ] := "0"
		lSldMar := .f.
		LimpBrwCtr( )
		LimpBrwNeg()
	Else
		For nX := 1 to Len( aItsSld )
			aItsSld[ nX, COL_BRWSLD_MARCA ] := "0"
		Next nX
		aItsSld[ nLinha, COL_BRWSLD_MARCA ] := "1"
		lSldMar := .t.
		EnchBrwCtr(.f.)
		LimpBrwNeg()
	EndIf
EndIf
oBrwSld:Refresh()

Return( Nil )


/** {Protheus.doc} EnchBrwCtr

@param: 	Nil
@return:	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		OG - Originação de Grãos
*/
Static Function EnchBrwCtr( GeraMod )
Local aAux		:= {}
/*Local nRegNJ4	:= aItsSld[ oBrwSld:nAt, COL_BRWSLD_TOTAL ]
Local nValUnit:= 0

If .Not. lSldMar
	Return( Nil )
EndIF

NJ0->( dbSetOrder( 1 ) )
NJ0->( dbSeek( FWxFilial( "NJ0" ) + NJ4->( NJ4_CODIGO ) + NJ4->( NJ4_LOJA ) ) )
If NJ0->( NJ0_ITVDAP ) = "1" .And. NJ0->( NJ0_DTVDAP ) >= dDataBase
	NJV->( dbSetOrder( 1 ) )
	NJV->( dbSeek( FWxFilial( "NJV" ) + NJ4->( NJ4_CODPRO ) ) )
	nVUnDAP := NJV->( NJV_VALOR )
	lIncDAP := .t.
Else
	lIncDAP := .f.
EndIf

OGX010BC( "1", NJ4->( NJ4_CODIGO ), NJ4->( NJ4_LOJA ), NJ4->( NJ4_CODSAF ), NJ4->( NJ4_CODPRO ) )

If GeraMod
	OGX010BD( "1", NJ4->( NJ4_CODIGO ), NJ4->( NJ4_LOJA ), NJ4->( NJ4_CODSAF ), NJ4->( NJ4_CODPRO ) )
EndIf

BeginSql Alias "Qry1"
	Select
		NJR.*
	From
		%Table:NJR% NJR		
	Where
		NJR.NJR_CODENT  = %exp:NJ4->( NJ4_CODIGO )% And
		NJR.NJR_LOJENT  = %exp:NJ4->( NJ4_LOJA )%   And
		NJR.NJR_CODSAF   = %exp:NJ4->( NJ4_CODSAF )%  And
		NJR.NJR_TIPO    = '1' And
		NJR.NJR_STATUS in ( 'P', 'A', 'I' ) And
		NJR.%NotDel%
	Order By
		NJR.NJR_FILIAL,
		NJR.NJR_CODCTR
EndSql
Qry1->( dbGoTop() )
While .Not. Qry1->( Eof() )

	NJR->( dbGoto( Qry1->( R_E_C_N_O_ ) ) )

	aAdd( aAux, Array( COL_BRWCTR_TOTAL ) )
	aAux[ Len( aAux ), COL_BRWCTR_MARCA			] := "0"
	aAux[ Len( aAux ), COL_BRWCTR_FILIAL		] := FWFilialName( cEmpAnt, Qry1->( NJR_FILIAL ), 1 )
	aAux[ Len( aAux ), COL_BRWCTR_MODELO		] := X3Combo( "NJR_MODELO", Qry1->( NJR_MODELO ) )
	aAux[ Len( aAux ), COL_BRWCTR_CODIGO 		] := Qry1->( NJR_CODCTR )
	aAux[ Len( aAux ), COL_BRWCTR_DESCRICAO 	] := Qry1->( NJR_DESCRI )
	aAux[ Len( aAux ), COL_BRWCTR_INDICE 		] := Qry1->( NJR_CODIDX )
	aAux[ Len( aAux ), COL_BRWCTR_DESCIND 		] := Posicione("NK0",1,xFilial("NK0")+Qry1->( NJR_CODIDX ),"NK0_DESCRI")
	aAux[ Len( aAux ), COL_BRWCTR_UM1NK0 		] := Posicione("NK0",1,xFilial("NK0")+Qry1->( NJR_CODIDX ),"NK0_UM1PRO")
	If Qry1->( NJR_MODELO ) == "3" .And. .Not. Empty( Qry1->( NJR_CODIDX ) )
		NK1->( dbSetorder( 1 ) )
		If NK1->( dbSeek( FWxFilial( "NK1" ) + DtoS( dDataBase ) + Qry1->( NJR_CODIDX )  ) )
			aAux[ Len( aAux ), COL_BRWCTR_VLRIDX ] := NK1->( NK1_VALOR )
		Else
			aAux[ Len( aAux ), COL_BRWCTR_VLRIDX ] := 0
		EndIf
	Else
		// Converte a Cotação do contrato (NJR) da unidade de medida do contrato para a unidade de medida do Indice (NK0)
		nValUnit := AGRX001(aAux[Len(aAux),COL_BRWCTR_UM1NK0], Qry1->(NJR_UM1PRO), Qry1->( NJR_VLRUNI ) )
	
		If Qry1->( NJR_TIPFIX ) = "1"
			aAux[ Len( aAux ), COL_BRWCTR_VLRIDX ] := nValUnit //Qry1->( NJR_VLRUNI )
		Else
			aAux[ Len( aAux ), COL_BRWCTR_VLRIDX ] := 0
		EndIf
	EndIf
	aAux[ Len( aAux ), COL_BRWCTR_CONDPG 		] := SuperGetMV( "MV_CONDPAD", .f., "001" )
	aAux[ Len( aAux ), COL_BRWCTR_VAZIO 		] := ""
	aAux[ Len( aAux ), COL_BRWCTR_UM1NJR 		] := Qry1->( NJR_UM1PRO )
	aAux[ Len( aAux ), COL_BRWCTR_TOTAL 		] := Qry1->( R_E_C_N_O_ )

	Qry1->( dbSkip() )
EndDo
Qry1->( dbCloseArea() )

aItsCtr := aClone( aAux )
oBrwCtr:SetArray( aItsCtr )
oBrwCtr:Refresh()
*/
Return( Nil )


/** {Protheus.doc} LimpBrwCtr

@param: 	Nil
@return:	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		OG - Originação de Grãos
*/
Static Function LimpBrwCtr( )

	aItsCtr := Array( 1, COL_BRWCTR_TOTAL )
	oBrwCtr:SetArray( aItsCtr )
	oBrwCtr:Refresh()

Return( Nil )


/** {Protheus.doc} MarcaUmCtr

*/
Static Function MarcaUmCtr( )
Local nX		:= 0
Local nLinha	:= oBrwCtr:nAt

If Len(aItsCtr) > 0
	If aItsCtr[ nLinha, COL_BRWCTR_MARCA ] = "1"
		aItsCtr[ nLinha, COL_BRWCTR_MARCA ] := "0"
		cCtrCom := ""
	Else
		For nX := 1 to Len( aItsCtr )
			aItsCtr[ nX, COL_BRWCTR_MARCA ] := "0"
			cCtrCom := ""
		Next nX
		aItsCtr[ nLinha, COL_BRWCTR_MARCA ] := "1"
		cCtrCom := aItsCtr[ nLinha, COL_BRWCTR_CODIGO ]
		LimpBrwNeg()
		EnchBrwNeg()
	EndIf
EndIf
oBrwCtr:Refresh()

Return( Nil )

/** {Protheus.doc} LimpBrwNeg

@param: 	Nil
@return:	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		OG - Originação de Grãos
*/
Static Function LimpBrwNeg( )

	aItsNeg := Array( 1, COL_BRWNEG_TOTAL )
	oBrwNeg:SetArray( aItsNeg )
	oBrwNeg:Refresh()
	nQtd 	 := 0
	nVlr 	 := 0
	nQtdRtz := 0
	nVlrRtz := 0
	nVlrDAP := 0
	nQtdSrv := 0
	nVlrSrv := 0

Return( Nil )

/** {Protheus.doc} EnchBrwNeg

@param: 	Nil
@return:	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		OG - Originação de Grãos
*/
Static Function EnchBrwNeg( )
Local aAux		:= {}
Local _NJRUM1PRO := aItsCtr[ oBrwCtr:nAt, COL_BRWCTR_UM1NJR ]
Local nX := 0
Local nPosSld := 0

For nX := 1 to Len( aItsSld )
	If aItsSld[ nX, COL_BRWSLD_MARCA ] == "1"
		nPosSld := nX
		Exit
	EndIf
Next nX

nQtd		:= 0
nVlr		:= 0
nQtdRtz	:= 0
nVUn	:= 0
cCondPg	:= Space( TamSX3( "E4_CODIGO" )[1] )
cCodTra	:= Space( TamSX3( "A4_COD" )[1] )
cCodVe1	:= Space( TamSX3( "DA3_COD" )[1] )
cNFPSer	:= Space( TamSX3( "D1_NFPSER" )[1] )
cNFPNum	:= Space( TamSX3( "D1_NFPNUM" )[1] )

aAdd( aAux, Array( COL_BRWNEG_TOTAL ) )
aAux[ Len( aAux ), COL_BRWNEG_ITEM			] := "001"
aAux[ Len( aAux ), COL_BRWNEG_DESCRICAO	] := "===== VENDA ====="
aAux[ Len( aAux ), COL_BRWNEG_VALOR			] := "==============="
aAux[ Len( aAux ), COL_BRWNEG_VAZIO 		] := ""

aAdd( aAux, Array( COL_BRWNEG_TOTAL ) )
aAux[ Len( aAux ), COL_BRWNEG_ITEM			] := "002"
aAux[ Len( aAux ), COL_BRWNEG_DESCRICAO	] := "Quantidade (em "+_NJRUM1PRO+")"
aAux[ Len( aAux ), COL_BRWNEG_VALOR			] := Transform( 0, cPicQtd )
aAux[ Len( aAux ), COL_BRWNEG_VAZIO 		] := ""

aAdd( aAux, Array( COL_BRWNEG_TOTAL ) )
aAux[ Len( aAux ), COL_BRWNEG_ITEM			] := "003"
aAux[ Len( aAux ), COL_BRWNEG_DESCRICAO	] := "Valor Unitario (por "+_NJRUM1PRO+")"
aAux[ Len( aAux ), COL_BRWNEG_VALOR			] := Transform( 0, cPicVlr )
aAux[ Len( aAux ), COL_BRWNEG_VAZIO 		] := ""

aAdd( aAux, Array( COL_BRWNEG_TOTAL ) )
aAux[ Len( aAux ), COL_BRWNEG_ITEM			] := "004"
aAux[ Len( aAux ), COL_BRWNEG_DESCRICAO	] := "Valor Total"
aAux[ Len( aAux ), COL_BRWNEG_VALOR			] := Transform( 0, cPicVlr )
aAux[ Len( aAux ), COL_BRWNEG_VAZIO 		] := ""

aAdd( aAux, Array( COL_BRWNEG_TOTAL ) )
aAux[ Len( aAux ), COL_BRWNEG_ITEM			] := "005"
aAux[ Len( aAux ), COL_BRWNEG_DESCRICAO	] := "------------------------------"
aAux[ Len( aAux ), COL_BRWNEG_VALOR			] := "---------------"
aAux[ Len( aAux ), COL_BRWNEG_VAZIO 		] := ""

aAdd( aAux, Array( COL_BRWNEG_TOTAL ) )
aAux[ Len( aAux ), COL_BRWNEG_ITEM			] := "006"
aAux[ Len( aAux ), COL_BRWNEG_DESCRICAO	] := "Valor Acrescimo DAP"
aAux[ Len( aAux ), COL_BRWNEG_VALOR			] := Transform( 0, cPicVlr )
aAux[ Len( aAux ), COL_BRWNEG_VAZIO 		] := ""

aAdd( aAux, Array( COL_BRWNEG_TOTAL ) )
aAux[ Len( aAux ), COL_BRWNEG_ITEM			] := "007"
aAux[ Len( aAux ), COL_BRWNEG_DESCRICAO	] := "Valor Desconto Impostos"
aAux[ Len( aAux ), COL_BRWNEG_VALOR			] := Transform( 0, cPicVlr )
aAux[ Len( aAux ), COL_BRWNEG_VAZIO 		] := ""

aAdd( aAux, Array( COL_BRWNEG_TOTAL ) )
aAux[ Len( aAux ), COL_BRWNEG_ITEM			] := "008"
aAux[ Len( aAux ), COL_BRWNEG_DESCRICAO	] := "Valor Desconto Royalties"
aAux[ Len( aAux ), COL_BRWNEG_VALOR			] := Transform( 0, cPicVlr )
aAux[ Len( aAux ), COL_BRWNEG_VAZIO 		] := ""

aAdd( aAux, Array( COL_BRWNEG_TOTAL ) )
aAux[ Len( aAux ), COL_BRWNEG_ITEM			] := "009"
aAux[ Len( aAux ), COL_BRWNEG_DESCRICAO	] := "------------------------------"
aAux[ Len( aAux ), COL_BRWNEG_VALOR			] := "---------------"
aAux[ Len( aAux ), COL_BRWNEG_VAZIO 		] := ""

aAdd( aAux, Array( COL_BRWNEG_TOTAL ) )
aAux[ Len( aAux ), COL_BRWNEG_ITEM			] := "010"
aAux[ Len( aAux ), COL_BRWNEG_DESCRICAO	] := "Valor Liquido"
aAux[ Len( aAux ), COL_BRWNEG_VALOR			] := Transform( 0, cPicVlr )
aAux[ Len( aAux ), COL_BRWNEG_VAZIO 		] := ""

aAdd( aAux, Array( COL_BRWNEG_TOTAL ) )
aAux[ Len( aAux ), COL_BRWNEG_ITEM			] := "011"
aAux[ Len( aAux ), COL_BRWNEG_DESCRICAO	] := ""
aAux[ Len( aAux ), COL_BRWNEG_VALOR			] := ""
aAux[ Len( aAux ), COL_BRWNEG_VAZIO 		] := ""

If aItsSld[ nPosSld, COL_BRWSLD_SERVICO ] + aItsSld[ nPosSld, COL_BRWSLD_RETIDO ] > 0

	aAdd( aAux, Array( COL_BRWNEG_TOTAL ) )
	aAux[ Len( aAux ), COL_BRWNEG_ITEM			] := "012"
	aAux[ Len( aAux ), COL_BRWNEG_DESCRICAO	] := "===== SERVIÇOS ====="
	aAux[ Len( aAux ), COL_BRWNEG_VALOR			] := "==============="
	aAux[ Len( aAux ), COL_BRWNEG_VAZIO 		] := ""

	aAdd( aAux, Array( COL_BRWNEG_TOTAL ) )
	aAux[ Len( aAux ), COL_BRWNEG_ITEM			] := "013"
	aAux[ Len( aAux ), COL_BRWNEG_DESCRICAO	] := "Quantidade (em "+_NJRUM1PRO+")"
	aAux[ Len( aAux ), COL_BRWNEG_VALOR			] := Transform( 0, cPicQtd )
	aAux[ Len( aAux ), COL_BRWNEG_VAZIO 		] := ""

	aAdd( aAux, Array( COL_BRWNEG_TOTAL ) )
	aAux[ Len( aAux ), COL_BRWNEG_ITEM			] := "014"
	aAux[ Len( aAux ), COL_BRWNEG_DESCRICAO	] := "Valor Total de Serviços"
	aAux[ Len( aAux ), COL_BRWNEG_VALOR			] := Transform( 0, cPicVlr )
	aAux[ Len( aAux ), COL_BRWNEG_VAZIO 		] := ""

EndIf

aItsNeg := aClone( aAux )
oBrwNeg:SetArray( aItsNeg )
oBrwNeg:Refresh()

Return( Nil )


/** {Protheus.doc} GeraDevFis

@param: 	Nil
@return:	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		OG - Originação de Grãos
*/
Static Function GeraDevFis( pnQtd )
Local lRetorno	:= .t.
Local aAreaAtu	:= GetArea()
Local oMdlNJI		:= Nil
Local oNJI			:= Nil
Local oNNN			:= Nil
Local cPlaca		:= ""
Local nLinha     	:= 0
Local cItem      	:= ""
Local cCodCtr		:= OGX010BC( "3", NJ4->( NJ4_CODIGO ), NJ4->( NJ4_LOJA ), NJ4->( NJ4_CODSAF ), NJ4->( NJ4_CODPRO ) )

If pnQtd <= 0
	RestArea( aAreaAtu )
	Return(.T.)
EndIf

NJR->( dbSetOrder( 1 ) )
NJR->( dbSeek( FWxFilial( "NJR" ) + cCodCtr ) )

oMdlNJI := FWLoadModel( "OGA240" )			
oMdlNJI:SetOperation( MODEL_OPERATION_INSERT )
oMdlNJI:Activate()
oNJI := oMdlNJI:GetModel( "NJIUNICO" )
oNNN := oMdlNJI:GetModel( "NNNUNICO" )

DA3->( dbSetOrder( 1 ) )
if DA3->( dbSeek( FWxFilial( "DA3" ) + cCodVe1 ) )
	cPlaca := DA3->( DA3_PLACA )
EndIf

SA4->( dbSetOrder( 1 ) )
If !SA4->( dbSeek( FWxFilial( "SA4" ) + cCodTra ) )
	cCodTra := ""
EndIF

	//Contrato
	dbSelectArea("NJR")
	NJR->( dbSetOrder( 1 ) )
	If NJR->( dbSeek( FWxFilial( "NJR" ) + cCodCtr ) )
	
		cTesDev := NJR->(NJR_TESEST)
		
		If !Empty(NJR->(NJR_TESRSI))
			cTesDev := NJR->(NJR_TESRSI)	//TES SIMBOLICO
		Else
			//TES DEVOLUCAO
			dbSelectArea("SF4")
			SF4->( dbSetOrder( 1 ) )
			If SF4->( dbSeek( FWxFilial( "SF4" ) + NJR->(NJR_TESEST) ) )
					
				If !Empty (SF4->(F4_TESDV))
					cTesDev := SF4->(F4_TESDV)
				EndIf
					
			EndIf	
		EndIf
	EndIf

oNJI:SetValue( "NJI_MODELO" , "S" )
oNJI:SetValue( "NJI_TIPO" 	, "6" )
oNJI:SetValue( "NJI_CODENT"	, NJ4->( NJ4_CODIGO ) )
oNJI:SetValue( "NJI_LOJENT"	, NJ4->( NJ4_LOJA   ) )
oNJI:SetValue( "NJI_TABELA"	, NJR->( NJR_TABELA ) )
oNJI:SetValue( "NJI_PLACA"	, cPlaca )
oNJI:SetValue( "NJI_CODTRA"	, cCodTra )
oNJI:SetValue( "NJI_TPFORM"	, "1" )
oNJI:SetValue( "NJI_QTDFCO"	, pnQtd 					)
oNJI:SetValue( "NJI_QTDFIS"	, pnQtd 					)

nLinha := oNNN:AddLine( )
oNNN:GoLine( nLinha )
cItem := StrZero( nLinha, TamSX3( "NNN_ITEM" )[1] )
oNNN:SetValue( "NNN_ITEM"	, cItem					)
oNNN:SetValue( "NNN_CODCTR"	, cCodCtr				)
oNNN:SetValue( "NNN_QTDFCO"	, pnQtd					)
oNNN:SetValue( "NNN_QTDFIS"	, pnQtd					)
	oNNN:SetValue( "NNN_TES"		, cTesDev				)  

If lRetorno
	If oMdlNJI:VldData()
		lRetorno 	:= oMdlNJI:CommitData()
		If lRetorno
			aAdd( aRegNJI, NJI->( Recno() ) )
			cTrfDst := NJI->( NJI_CODIGO )  
			If RecLock( "NJI", .f. )
				NJI->( NJI_TRFDST ) := cTrfDst
				msUnLock()
			EndIf
		EndIf
	Else
		OGX007E( oMdlNJI )
		lRetorno := .f.
	EndIf
EndIf
oMdlNJI:DeActivate()

RestArea( aAreaAtu )
Return( lRetorno )


/** {Protheus.doc} GeraComFis

@param: 	Nil
@return:	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		OG - Originação de Grãos
*/
Static Function GeraComFis( pnQtd, pcNFPSer, pcNFPNum )
Local lRetorno	:= .t.
Local aAreaAtu	:= GetArea()
Local oMdlNJI		:= Nil
Local oNJI			:= Nil
Local oNNN			:= Nil
Local cPlaca		:= ""
Local nLinha     	:= 0
Local cItem      	:= ""

If pnQtd <= 0
	RestArea( aAreaAtu )
	Return(.F.)
EndIf

OGX010AD( cCtrCom, nQtd, dDataBase )

oMdlNJI := FWLoadModel( "OGA240" )			
oMdlNJI:SetOperation( MODEL_OPERATION_INSERT )
oMdlNJI:Activate()
oNJI := oMdlNJI:GetModel( "NJIUNICO" )
oNNN := oMdlNJI:GetModel( "NNNUNICO" )

DA3->( dbSetOrder( 1 ) )
if DA3->( dbSeek( FWxFilial( "DA3" ) + cCodVe1 ) )
	cPlaca := DA3->( DA3_PLACA )
EndIf

SA4->( dbSetOrder( 1 ) )
If !SA4->( dbSeek( FWxFilial( "SA4" ) + cCodTra ) )
	cCodTra := ""
EndIF

oNJI:SetValue( "NJI_MODELO" , "E" )
oNJI:SetValue( "NJI_TIPO" 	, "5" )
oNJI:SetValue( "NJI_CODENT"	, NJ4->( NJ4_CODIGO ) )
oNJI:SetValue( "NJI_LOJENT"	, NJ4->( NJ4_LOJA   ) )
oNJI:SetValue( "NJI_TABELA"	, NJR->( NJR_TABELA ) )
oNJI:SetValue( "NJI_PLACA"	, cPlaca				 )
oNJI:SetValue( "NJI_CODTRA"	, cCodTra				 )
oNJI:SetValue( "NJI_TPFORM"	, "1" 					)
oNJI:SetValue( "NJI_QTDFCO"	, pnQtd 					)
oNJI:SetValue( "NJI_QTDFIS"	, pnQtd 					)
oNJI:SetValue( "NJI_VLRUNI" , nVUn 					)
oNJI:SetValue( "NJI_VLRTOT" , pnQtd * nVUn 			)
oNJI:SetValue( "NJI_TRFDST"	, cTrfDst 				)
If NJI->( FieldPos( "NJI_CONDPG" ) ) > 0
	oNJI:SetValue( "NJI_CONDPG"	, cCondPg )
EndIf

nLinha := oNNN:AddLine( )
oNNN:GoLine( nLinha )
cItem := StrZero( nLinha, TamSX3( "NNN_ITEM" )[1] )
oNNN:SetValue( "NNN_ITEM"	, cItem					)
oNNN:SetValue( "NNN_CODCTR"	, cCtrCom				)
oNNN:SetValue( "NNN_QTDFCO"	, pnQtd					)
oNNN:SetValue( "NNN_QTDFIS"	, pnQtd					)
oNNN:SetValue( "NNN_VLRUNI"	, nVUn					)
oNNN:SetValue( "NNN_VLRTOT"	, pnQtd * nVUn			)
oNNN:SetValue( "NNN_NFPSER"	, pcNFPSer				)
oNNN:SetValue( "NNN_NFPNUM"	, pcNFPNum				)

If lRetorno
	If oMdlNJI:VldData()
		lRetorno 	:= oMdlNJI:CommitData()
		If lRetorno
			aAdd( aRegNJI, NJI->( Recno() ) )
		EndIf
	Else
		OGX007E( oMdlNJI )
		lRetorno := .f.
	EndIf
EndIf
oMdlNJI:DeActivate()

RestArea( aAreaAtu )
Return( lRetorno )


/** {Protheus.doc} GeraPVSrv
Gera Pedido de Venda de serviço

@param: 	Nil
@return:	Nil
@author: 	Marlon Richard Trettin
@since: 	10/07/2014
@Uso: 		OG - Originação de Grãos
*/
STATIC FUNCTION GeraPVSrv( )

Local aAreaAtu	:= GetArea()
Local aCabec  := {}
Local aItens  := {}
Local aLinha  := {}
Local cProduto:= ""
Local cTes		:= ""
Local cCodCli := ""
Local cLojCli := ""
Local cItemSeq:= ""
Local cLocal  := ""
Local nX 		:= 0
Local nValUnit:= 0
Local nValUnitRef := 0
Local nValTot := 0  
Local nValImp := 0
Local nValAuxItem := 0
Local nValTotItem := 0

Local _NJ0LSENAR := ""
Local _NJ0LLIMIN := ""

PRIVATE lMsErroAuto := .F.
Private cPergunta := "OGM010"

cPVServ := GetSxeNum("SC5","C5_NUM")

If nQtdSrv <= 0
	RestArea( aAreaAtu )
	Return(.T.)
EndIf

DbSelectArea("NJ0")
DbSetOrder(1)
If DbSeek(xFilial("NJ0")+cCodEnt+cLojEnt)
	SX3->( DbSetOrder(2) ) //X3_CAMPO
	//If SX3->( DbSeek( "NJ0_LSENAR" ) ) // Se o campo existe no dicionário
	//	_NJ0LSENAR := NJ0->NJ0_LSENAR
	//EndIf	
	If SX3->( DbSeek( "NJ0_LLIMIN" ) ) // Se o campo existe no dicionário
		_NJ0LLIMIN := NJ0->NJ0_LLIMIN
	EndIf	

	DbSelectArea("SA1")
	DbSetOrder(1)
	If DbSeek(xFilial("SA1")+NJ0->( NJ0_CODCLI )+NJ0->( NJ0_LOJCLI ))
		cCodCli := SA1->A1_COD
		cLojCli := SA1->A1_LOJA
	Else
		MsgAlert("Não foi encontrado cadastro de cliente associado à Entidade "+NJ4->( NJ4_CODIGO )+"-"+NJ4->( NJ4_LOJA )+", verifique o cadastro da entidade."+Chr(13)+"Toda a transação será desfeita.")
		RestArea( aAreaAtu )
		Return( .F. )
	EndIf
Else
	MsgAlert("Não foi encontrado cadastro da Entidade "+NJ4->( NJ4_CODIGO )+"-"+NJ4->( NJ4_LOJA )+".")
	RestArea( aAreaAtu )
	Return( .F. )
EndIf

//AjustaSX1()
//If Pergunte( cPergunta, .T. )
//	cTes	  := MV_PAR01
//Else
//	MsgAlert("NF de serviços não será gerada!"+Chr(13)+"Toda a transação será desfeita.")
//	RestArea( aAreaAtu )
//	Return( .F. )
//EndIf

// Cabeçalho do pedido
aadd(aCabec,{"C5_NUM"    ,cPVServ	,Nil})
aadd(aCabec,{"C5_TIPO"   ,"N"		,Nil})
aadd(aCabec,{"C5_CLIENTE",cCodCli	,Nil})
aadd(aCabec,{"C5_LOJACLI",cLojCli	,Nil})
aadd(aCabec,{"C5_CLIENT" ,cCodCli	,Nil})
aadd(aCabec,{"C5_LOJAENT",cLojCli	,Nil})
aadd(aCabec,{"C5_CONDPAG",cCondPgSv,Nil})
aadd(aCabec,{"C5_EMISSAO",dDataBase,Nil})	
aadd(aCabec,{"C5_TPFRETE","C"		,Nil})
aAdd(aCabec,{"C5_TIPLIB" ,"2"		,Nil}) //1=Libera por item; 2=Libera por pedido
aAdd(aCabec,{"C5_LIBEROK","S"       ,Nil}) //Pedido liberado total


nAliqImp := 0

If _NJ0LLIMIN == "S" // Se produtor possui liminar para não pagar Funrural
	nAliqImp := 0.002
//	nValUnit := nVUn * 0.998 // Faz desconto de 0,2% do valor total
Else
	nAliqImp := 0.023
//	nValUnit := nVUn * 0.977 // Faz desconto de 2,3% do valor total
EndIf

//// O trecho abaixo foi implementado dessa forma para fechar o valor da NF de serviço com o valor liquido da NF de compra da qtde de serviço
nValTot := Round( nVUn * nQtdSrv, 2 ) 

nValImp := Round( nValTot * nAliqImp, 2 )

nValTot := nValTot - nValImp

nValUnitRef := nValTot / nQtdSrv
////

// Itens do pedido
For nX := 1 to Len(aServicos)

	cProduto := Posicione( "NJT", 1, xFilial("NJT") + aServicos[ nX, COL_ASERV_CODDESP ], "NJT_CODPRO" )
	If Empty( cProduto )
		MsgAlert( "Não existe produto associado ao tipo de despesa: "+aServicos[ nX, COL_ASERV_CODDESP ]+Chr(13)+;
					"Associe um produto ao tipo de despesa no cadastro de Tipos de Despesa antes de tentar novamente.")
		RestArea( aAreaAtu )
		Return( .F. )
	EndIf

	cLocal	  := Posicione( "SB1", 1, xFilial("SB1") + cProduto, "B1_LOCPAD" )
	cTes	  := Posicione( "SB1", 1, xFilial("SB1") + cProduto, "B1_TS" )
	cItemSeq := StrZero( nX, TamSX3( "D2_ITEM" )[1] )

//// O trecho abaixo foi implementado dessa forma para fechar o valor da NF de serviço com o valor liquido da NF de compra da qtde de serviço

	// Valor total do item, calculado conforme padrão da MATA410
	nValTotItem := A410Arred( aServicos[ nX, COL_ASERV_QTDDESP ] * nValUnitRef, "C6_VALOR" )
	
	// Valor total do item, com arredondamento de duas casas decimais
	nValAuxItem := Round( aServicos[ nX, COL_ASERV_QTDDESP ] * nValUnitRef, 2 )

	// Se ao subtrair o valor total do item do valor total do pedido, ainda sobrar saldo ou o saldo for igual a zero 
	If nValTot - nValAuxItem >= 0

		// Atribui o valor do item (calculado com arredondamento de 2 casas) para o valor total do item
	 	nValTotItem := nValAuxItem

	Else

		// Se o resultado deu negativo, atribui o saldo ao valor total do item
		nValTotItem := nValTot

	EndIf

	// Subtrai o valor total do item do valor total do pedido
	nValTot := nValTot - nValTotItem
	
	// Se for o ultimo item
	If nX == Len( aServicos )

		// Verifica se sobrou saldo em nValTot
		If nValTot > 0
			// Acrescenta o saldo ao valor total do último item
			nValTotItem := nValTotItem + nValTot
		EndIf

	EndIf

	// Recalcula o valor unitário do item
	nValUnit := A410Arred( nValTotItem / aServicos[ nX, COL_ASERV_QTDDESP ] , "C6_PRCVEN" )

	// Soma 0,000001 ao valor unitário para fechar a conta com a da rotina MATA410 que não faz arredondamento pra cima
	nValUnit := nValUnit + 0.000001
	
////
	
	If empty(cTes) 
		MsgAlert("O Tipo de Saida do produto ["+cProduto+"] não está preenchido."+Chr(13)+"NF de serviço não será gerada."+Chr(13)+"Toda a transação será desfeita.")
		RestArea( aAreaAtu )
		Return( .F. )
	EndIf 
	
	aLinha := {}
	aAdd( aLinha, { "C6_ITEM"		, cItemSeq			, Nil } )
	aAdd( aLinha, { "C6_PRODUTO"		, cProduto			, Nil } ) 
	aAdd( aLinha, { "C6_TES"			, cTes				, Nil } ) 
	aAdd( aLinha, { "C6_QTDVEN"		, aServicos[ nX, COL_ASERV_QTDDESP ], Nil } )
	aAdd( aLinha, { "C6_QTDLIB"		, aServicos[ nX, COL_ASERV_QTDDESP ], Nil } )
	aAdd( aLinha, { "C6_QTDEMP"		, aServicos[ nX, COL_ASERV_QTDDESP ], Nil } ) /* Faz Liberacao do Pedido se C5_LiberOk = "S" e C6_QtdLib = C6_QtdEmp*/
	aAdd( aLinha, { "C6_PRCVEN"		, nValUnit			, "alwaystrue()" } )
	aAdd( aLinha, { "C6_VALOR"		, nValTotItem			, Nil } )
	aAdd( aLinha, { "C6_LOCAL"		, cLocal			, Nil } )
	aAdd( aLinha, { "C6_CTROG"		, cCtrCom			, Nil } )
//					aAdd( aLinha, { "C6_CODDOC"		, cCodDocC6		, Nil } )
//					aAdd( aLinha, { "C6_ITEDOC"		, cIteDocC6		, Nil } )
	aAdd( aItens, aLinha )
	
Next nX

// Cria o pedido de venda pela rotina automatica
MSExecAuto({ | a, b, c | Mata410( a, b, c ) }, aCabec, aItens, 3 ) // inclusão

If lMsErroAuto
	MostraErro()
	If __lSX8; RollBackSX8(); EndIf
	RestArea( aAreaAtu )
	Return( .f. )
Else
	If __lSX8; ConfirmSX8(); EndIf
	
	cAliasPVSV := Alias()
	nRecnoPVSV := Recno()
EndIf

RestArea( aAreaAtu )

Return( .t. )


/** {Protheus.doc} CalcServ()
	Retorna o total de serviços.
@param: 	Nil
@return:	Nil
@author: 	Marlon Richard Trettin	
@since: 	30/06/2014
@Uso: 		OG - Originação de Grãos
*/
Static Function CalcServ()

Local cFiltro := ""
Local nSldSer := 0

// Total Despesas
cFiltro := " NJR.NJR_CODENT = '" + Qry1->NJ4_CODIGO + "' "
cFiltro += "And NJR.NJR_LOJENT = '" + Qry1->NJ4_LOJA + "' "	
cFiltro += "And NJR.NJR_CODSAF  = '" + Qry1->NJ4_CODSAF + "' "
cFiltro += "And NJR.NJR_CODPRO = '" + Qry1->NJ4_CODPRO + "' "
cFiltro += "And NJR.NJR_CODCTR = NJC.NJC_CODCTR "
cFiltro += "And NJD.NJD_FILIAL = NJC.NJC_FILIAL " 
cFiltro += "And NJD.NJD_CODIGO = NJC.NJC_CODIGO " 
cFiltro += "And NJD.NJD_QTDEXE - NJD.NJD_QTDCOB > 0 " 
cFiltro := "%" + cFiltro + "%"

BeginSql Alias "QryNJD"
		Select
			NJD.*
		From
			%Table:NJD% NJD, %Table:NJR% NJR, %Table:NJC% NJC  
		Where
			NJD.%NotDel% And
			NJC.%NotDel% And
		%Exp:cFiltro%
EndSQL

While .Not. QryNJD->( Eof() )
	nSldSer  += QryNJD->( NJD_QTDEXE )
	QryNJD->( dbSkip() )
EndDo
QryNJD->( dbCloseArea() )

Return( nSldSer )


/** {Protheus.doc} ExtratServ()
	Retorna array com o extrato dos serviços por produto.
@param: 	Nil
@return:	array
@author: 	Marlon Richard Trettin	
@since: 	30/06/2014
@Uso: 		OG - Originação de Grãos
*/
Static Function ExtratServ()

Local aRet := {}
Local cFiltro := ""
Local nX := 0

For nX := 1 to Len( aItsSld )
	If aItsSld[ nX, COL_BRWSLD_MARCA ] == "1"
		Exit
	EndIf
Next nX

NJ4->( dbGoTo( aItsSld[ nX, COL_BRWSLD_TOTAL ] ) )

cFiltro := " NJR.NJR_CODENT = '" + NJ4->NJ4_CODIGO + "' "
cFiltro += "And NJR.NJR_LOJENT = '" + NJ4->NJ4_LOJA + "' "	
cFiltro += "And NJR.NJR_CODSAF  = '" + NJ4->NJ4_CODSAF + "' "
cFiltro += "And NJR.NJR_CODPRO = '" + NJ4->NJ4_CODPRO + "' "
cFiltro += "And NJR.NJR_CODCTR = NJC.NJC_CODCTR "
cFiltro += "And NJD.NJD_FILIAL = NJC.NJC_FILIAL " 
cFiltro += "And NJD.NJD_CODIGO = NJC.NJC_CODIGO " 
cFiltro += "And NJD.NJD_QTDEXE - NJD.NJD_QTDCOB > 0 " 
cFiltro := "%" + cFiltro + "%"

BeginSql Alias "QryNJD"
		Select
			NJD.NJD_TIPO, NJD.NJD_DESCRI, sum(NJD.NJD_QTDEXE) as NJD_QTDEXE
		From
			%Table:NJD% NJD, %Table:NJR% NJR, %Table:NJC% NJC  
		Where
			NJD.%NotDel% And
			NJC.%NotDel% And
		%Exp:cFiltro%
		group by NJD.NJD_TIPO, NJD.NJD_DESCRI
EndSQL

While .Not. QryNJD->( Eof() )
	aAdd( aRet, { QryNJD->( NJD_TIPO ), QryNJD->( NJD_DESCRI ), QryNJD->( NJD_QTDEXE ) } )
	QryNJD->( dbSkip() )
EndDo
QryNJD->( dbCloseArea() )

Return( aRet )


/** {Protheus.doc} CalcRetido()
	Retorna o total de retenções.
@param: 	Nil
@return:	Nil
@author: 	Marlon Richard Trettin	
@since: 	30/06/2014
@Uso: 		OG - Originação de Grãos
*/
Static Function CalcRetido()

Local nSldRet := 0
Local cCodEnt := "" 
Local cLojEnt := ""
Local cCodPro := ""

cCodEnt := Qry1->NJ4_CODIGO
cLojEnt := Qry1->NJ4_LOJA
cCodPro := Qry1->NJ4_CODPRO

BeginSql Alias "QryNJK"

	SELECT SUM(NJK_QTDDES * ( NJM_PERDIV / 100 )) AS NJK_QTDDES FROM
	(
	SELECT NJJ.NJJ_CODROM, NJJ.NJJ_CODPRO, NJM.NJM_ITEROM, NJJ.NJJ_PSLIQU, NJM.NJM_PERDIV, SUM(NJK.NJK_QTDDES - NJK.NJK_QTDCOB) AS NJK_QTDDES 
	  FROM %Table:NJK% NJK
 	 inner join %Table:NJJ% NJJ on NJJ.%notDel% 
								  AND NJJ.NJJ_FILIAL = NJK.NJK_FILIAL 
								  AND NJJ.NJJ_CODROM = NJK.NJK_CODROM 
								  AND NJJ.NJJ_TIPO   = '3'
								  AND NJJ.NJJ_CODPRO = %exp:cCodPro%
	 inner join %Table:NJM% NJM on NJM.%notDel% 
								  AND NJM.NJM_FILIAL = NJK.NJK_FILIAL 
								  AND NJM.NJM_CODROM = NJK.NJK_CODROM 
								  AND NJM.NJM_CODENT = %exp:cCodEnt%
								  AND NJM.NJM_LOJENT = %exp:cLojEnt%
	 inner join %Table:NNH% NNH on NNH.%notDel% 
								  AND NNH.NNH_FILIAL = %XFilial:NNH% 
								  AND NNH.NNH_CODIGO = NJK.NJK_CODDES 
								  AND NNH.NNH_CODDES <> ' '
	 WHERE NJK.%notDel% 
 	   AND NJK.NJK_FILIAL = %XFilial:NJK% 
       AND NJK.NJK_QTDDES - NJK.NJK_QTDCOB > 0 
	 GROUP BY NJJ.NJJ_CODROM, NJJ.NJJ_CODPRO, NJM.NJM_ITEROM, NJJ.NJJ_PSLIQU, NJM.NJM_PERDIV
	) QA1
	   
EndSQL

If !( QryNJK->( Eof() ) )
	nSldRet  += QryNJK->( NJK_QTDDES )
EndIf
QryNJK->( dbCloseArea() )

Return( nSldRet )


/** {Protheus.doc} ExtratRet()
	Retorna array com o extrato das Retençoes por produto.
@param: 	Nil
@return:	array
@author: 	Marlon Richard Trettin	
@since: 	30/06/2014
@Uso: 		OG - Originação de Grãos
*/
Static Function ExtratRet()

Local cCodEnt := "" 
Local cLojEnt := ""
Local cCodPro := ""
Local nX := 0

For nX := 1 to Len( aItsSld )
	If aItsSld[ nX, COL_BRWSLD_MARCA ] == "1"
		Exit
	EndIf
Next nX

NJ4->( dbGoTo( aItsSld[ nX, COL_BRWSLD_TOTAL ] ) )

cCodEnt := NJ4->NJ4_CODIGO
cLojEnt := NJ4->NJ4_LOJA
cCodPro := NJ4->NJ4_CODPRO

BeginSql Alias "QryNJK"

	SELECT NJT_TIPDES, NJT_DESCRI, SUM(NJK_QTDDES * ( NJM_PERDIV / 100 )) AS NJK_QTDDES FROM
	(
	SELECT NJJ.NJJ_CODCOM, NJJ.NJJ_CODPRO, NJM.NJM_ITEROM, NJT.NJT_TIPDES, NJT.NJT_DESCRI, NJJ.NJJ_PSLIQU, NJM.NJM_PERDIV, SUM(NJK.NJK_QTDDES - NJK.NJK_QTDCOB) AS NJK_QTDDES 
	  FROM %Table:NJK% NJK
 	 inner join %Table:NJJ% NJJ on NJJ.%notDel% 
								  AND NJJ.NJJ_FILIAL = NJK.NJK_FILIAL 
								  AND NJJ.NJJ_CODROM = NJK.NJK_CODROM
								  AND NJJ.NJJ_TIPO   = '3'
								  AND NJJ.NJJ_CODPRO = %exp:cCodPro%
	 inner join %Table:NJM% NJM on NJM.%notDel% 
								  AND NJM.NJM_FILIAL = NJK.NJK_FILIAL 
								  AND NJM.NJM_CODROM = NJK.NJK_CODROM 
								  AND NJM.NJM_CODENT = %exp:cCodEnt%
								  AND NJM.NJM_LOJENT = %exp:cLojEnt%
	 inner join %Table:NNH% NNH on NNH.%notDel% 
								  AND NNH.NNH_FILIAL = %XFilial:NNH% 
								  AND NNH.NNH_CODIGO = NJK.NJK_CODDES 
								  AND NNH.NNH_CODDES <> ' '
	 inner join %Table:NJT% NJT on NJT.%notDel% 
								  AND NJT.NJT_FILIAL = %XFilial:NJT% 
								  AND NJT.NJT_TIPDES = NNH.NNH_CODDES 
	 WHERE NJK.%notDel% 
 	   AND NJK.NJK_FILIAL = %XFilial:NJK% 
       AND NJK.NJK_QTDDES - NJK.NJK_QTDCOB > 0 
	 GROUP BY NJJ.NJJ_CODROM, NJJ.NJJ_CODPRO, NJM.NJM_ITEROM, NJT.NJT_TIPDES, NJT.NJT_DESCRI, NJJ.NJJ_PSLIQU, NJM.NJM_PERDIV
	) QA1
	GROUP BY NJT_TIPDES, NJT_DESCRI
	   
EndSQL

While .Not. QryNJK->( Eof() )
	aAdd( aServicos, { QryNJK->( NJT_TIPDES ), QryNJK->( NJT_DESCRI ), QryNJK->( NJK_QTDDES ) } )
	QryNJK->( dbSkip() )
EndDo
QryNJK->( dbCloseArea() )

Return( NIL )

/** {Protheus.doc} AtualzZMY()
	Atualiza a quantidade de despesas de serviços cobradas.
	
@param: 	Nil
@return:	Nil
@author: 	Marlon Richard Trettin	
@since: 	17/07/2014
@Uso: 		OG - Originação de Grãos
*/
Static Function AtualzNJD()

Local lRetorno 	:= .T.
Local aNJD 		:= {}
Local aAreaAtu	:= GetArea()
Local cFiltro 		:= ""
Local nX 			:= 0
Local nQtdSoSrv	:= 0

For nX := 1 to Len( aItsSld )
	If aItsSld[ nX, COL_BRWSLD_MARCA ] == "1"
		Exit
	EndIf
Next nX
nQtdSoSrv := aItsSld[ nX, COL_BRWSLD_SERVICO ]

If nQtdSoSrv = 0
	RestArea( aAreaAtu )
	return .T.
EndIf
 
NJ4->( dbGoTo( aItsSld[ nX, COL_BRWSLD_TOTAL ] ) )

cFiltro := " NJR.NJR_CODENT = '" + NJ4->NJ4_CODIGO + "' "
cFiltro += "And NJR.NJR_LOJENT = '" + NJ4->NJ4_LOJA + "' "	
cFiltro += "And NJR.NJR_CODSAF  = '" + NJ4->NJ4_CODSAF + "' "
cFiltro += "And NJR.NJR_CODPRO = '" + NJ4->NJ4_CODPRO + "' "
cFiltro += "And NJR.NJR_CODCTR = NJC.NJC_CODCTR "
cFiltro += "And NJD.NJD_FILIAL = NJC.NJC_FILIAL " 
cFiltro += "And NJD.NJD_CODIGO = NJC.NJC_CODIGO " 
cFiltro += "And NJD.NJD_QTDEXE-NJD.NJD_QTDCOB > 0 " 
cFiltro := "%" + cFiltro + "%"

BeginSql Alias "QryNJD"
		Select
			NJD.R_E_C_N_O_ as NJD_RECNO
		From
			%Table:NJD% NJD, %Table:NJR% NJR, %Table:NJC% NJC  
		Where
			NJD.%NotDel% And
			NJC.%NotDel% And
		%Exp:cFiltro%
EndSQL

While .Not. QryNJD->( Eof() )
	aAdd( aNJD, QryNJD->( NJD_RECNO ) )
	QryNJD->( dbSkip() )
EndDo
QryNJD->( dbCloseArea() )

For nX := 1 to Len( aNJD )

	NJD->( DbGoTo( aNJD[ nX ]) )
	RecLock("NJD",.F.)
		NJD->NJD_QTDCOB := NJD->NJD_QTDEXE
	MsUnlock("NJD")
	
Next nX

RestArea( aAreaAtu )

Return( lRetorno )


/** {Protheus.doc} AtualzNJK()
	Atualiza a quantidade de retenções cobradas.

@param: 	Nil
@return:	Nil
@author: 	Marlon Richard Trettin	
@since: 	20/08/2014
@Uso: 		OG - Originação de Grãos
*/
Static Function AtualzNJK()

Local aNJK 		:= {}
Local cCodEnt := "" 
Local aAreaAtu	:= GetArea()
Local cLojEnt := ""
Local cCodPro := ""
Local nX := 0

For nX := 1 to Len( aItsSld )
	If aItsSld[ nX, COL_BRWSLD_MARCA ] == "1"
		Exit
	EndIf
Next nX

NJ4->( dbGoTo( aItsSld[ nX, COL_BRWSLD_TOTAL ] ) )

cCodEnt := NJ4->NJ4_CODIGO
cLojEnt := NJ4->NJ4_LOJA
cCodPro := NJ4->NJ4_CODPRO

BeginSql Alias "QryNJK"

	SELECT NJK.R_E_C_N_O_ as NJK_RECNO 
	  FROM %Table:NJK% NJK
 	 inner join %Table:NJJ% NJJ on NJJ.%notDel% 
								  AND NJJ.NJJ_FILIAL = NJK.NJK_FILIAL 
								  AND NJJ.NJJ_CODROM = NJK.NJK_CODROM 
								  AND NJJ.NJJ_TIPO   = '3'
								  AND NJJ.NJJ_CODPRO = %exp:cCodPro%
	 inner join %Table:NJM% NJM on NJM.%notDel% 
								  AND NJM.NJM_FILIAL = NJK.NJK_FILIAL 
								  AND NJM.NJM_CODROM = NJK.NJK_CODROM 
								  AND NJM.NJM_CODENT = %exp:cCodEnt%
								  AND NJM.NJM_LOJENT = %exp:cLojEnt%
	 inner join %Table:NNH% NNH on NNH.%notDel% 
								  AND NNH.NNH_FILIAL = %XFilial:NNH% 
								  AND NNH.NNH_CODIGO = NJK.NJK_CODDES 
								  AND NNH.NNH_CODDES <> ' '
	 WHERE NJK.%notDel% 
 	   AND NJK.NJK_FILIAL = %XFilial:NJK% 
       AND NJK.NJK_QTDDES - NJK.NJK_QTDCOB > 0 
	   
EndSQL

While .Not. QryNJK->( Eof() )
	aAdd( aNJK, QryNJK->( NJK_RECNO ) )
	QryNJK->( dbSkip() )
EndDo
QryNJK->( dbCloseArea() )

For nX := 1 to Len( aNJK )

	NJK->( DbGoTo( aNJK[ nX ]) )
	RecLock("NJK",.F.)
		NJK->NJK_QTDCOB := NJK->NJK_QTDDES
	MsUnlock("NJK")
	
Next nX

RestArea( aAreaAtu )

Return( .T. )

/*
+--------+--------------------------------------------------------------+
| Funcao | AjustaSX1()                                                  |
| Autor  | Marlon Richard Trettin						                    |
| Data   | 17/07/2014                                                   |
| Descri | Ajusta dicionario de perguntas.                              |
+--------+--------------------------------------------------------------+
*/
Static Function AjustaSX1()
Local sAlias	:= Alias()
Local aRegs	:= {}
Local i			:= 0
Local j			:= 0

cPergunta := PADR(cPergunta,10)

dbSelectArea( "SX1" )
dbSetOrder( 1 )

aAdd( aRegs, { cPergunta, "01", OemToAnsi("Tipo de Saída de serviço?"), "", "", "mv_ch1", "C", 03, 0, 0, "G", "", "MV_PAR01", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "SF4", "", "", "", "" } )

For i := 1 to Len( aRegs )
	If .Not. dbSeek( cPergunta + aRegs[ i, 2 ] )
		RecLock( "SX1", .t. )
		For j := 1 to len( aRegs[ i ] )
			FieldPut( j, aRegs[ i, j ] )
		Next j
		MsUnlock()
		dbCommit()
	Endif
Next i
Return  
dbSelectArea( sAlias )
Return( )