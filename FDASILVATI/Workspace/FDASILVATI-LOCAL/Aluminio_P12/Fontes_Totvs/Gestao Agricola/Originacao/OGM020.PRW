#INCLUDE "OGM020.ch"
#include "totvs.ch"
#include "fwmvcdef.ch"

#define COL_BRWENT_MARCA 		1
#define COL_BRWENT_FILIAL 		2
#define COL_BRWENT_CODIGO 		3
#define COL_BRWENT_LOJA			4
#define COL_BRWENT_NOME 			5
#define COL_BRWENT_NOMLOJ 		6
#define COL_BRWENT_CLASSE 		7
#define COL_BRWENT_VAZIO			8
#define COL_BRWENT_TOTAL 		9

#define COL_BRWSLD_MARCA 		1
#define COL_BRWSLD_FILIAL 		2
#define COL_BRWSLD_CODSAF 		3
#define COL_BRWSLD_PRODUTO		4
#define COL_BRWSLD_SALDO 		7
#define COL_BRWSLD_RESERVA		8
#define COL_BRWSLD_DISPONIVEL	9
#define COL_BRWSLD_VAZIO			10
#define COL_BRWSLD_TOTAL 		11


/** {Protheus.doc} OGM020
Rotina para compra de produto em depositado.
Esta rotina tem por objetivo automatizar o processo de devolução de
mercadoria em deposito por terceiro, quando da compra da mesma pela
empresa.

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/1978
@Uso: 		OG - Originação de Grãos
*/
Function OGM020()

	Local lRetorno	:= .t.
	Local aCords 	:= FWGetDialogSize( oMainWnd )
	Local aButtons	:= {}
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

	Local nOpcao	:= 0
	Local nX		:= 0

	Local bKeyF9	:= SetKey( VK_F9 , { || SelectEnt( ) } )
	Local bKeyF10	:= SetKey( VK_F10, { || SelectDst( ) } )
	Local bKeyF11	:= SetKey( VK_F11, { || NegociEnt( ) } )

	Private cCodEnt	:= Space( TamSX3( "NJ0_CODENT" )[1] )
	Private cLojEnt	:= Space( TamSX3( "NJ0_LOJENT" )[1] )
	Private cCodDst	:= Space( TamSX3( "NJ0_CODENT" )[1] )
	Private cLojDst	:= Space( TamSX3( "NJ0_LOJENT" )[1] )

	Private nQtd		:= 0
	Private nQtdRtz	:= 0
	Private nVlrRtz 	:= 0
	Private nVUn		:= 0
	Private nVUnDAP	:= 0
	Private nVlrDAP	:= 0
	Private cCondPg	:= Space( TamSX3( "E4_CODIGO" )[1] )
	Private cCodTra	:= Space( TamSX3( "A4_COD"    )[1] )
	Private cCodVe1	:= Space( TamSX3( "DA3_COD"   )[1] )
	Private cNFPSer	:= Space( TamSX3( "D1_NFPSER" )[1] )
	Private cNFPNum	:= Space( TamSX3( "D1_NFPNUM" )[1] )

	Private cFormProp		:= "1" //Space( TamSX3( "NJI_TPFORM" )[1] )
	Private cMsgDev 		:= Space( TamSX3( "F1_MENNOTA" )[1] )
	Private cMsgEnt		:= Space( TamSX3( "F1_MENNOTA" )[1] )
	Private cNFData		:= CTOD( "  /  /    " )
	Private cNFNumero		:= Space( TamSX3( "NJI_NUMERO" )[1] )
	Private cNFSerie		:= Space( TamSX3( "NJI_SERIE"  )[1] )
	Private cTesDev		:= Space( TamSX3( "F4_CODIGO"  )[1] )
	Private cNFEspecie	:= Space( TamSX3( "NJI_DOCESP"  )[1] )
	Private cChaveNFE		:= Space( TamSX3( "NJI_CHVNFE"  )[1] )
	Private nNFVlrTot		:= 0
	Private nNFVlrUni		:= 0
	
	Private lTransg	:= .f.
	Private lIncDAP	:= .f.
	Private cTrfDst 	:= ""
	Private aRegNJI 	:= {}

	Private oBrwEnt	:= Nil
	Private oBrwSld	:= Nil
	Private oBrwDst	:= Nil
	Private aItsEnt	:= Array( 1, COL_BRWENT_TOTAL )
	Private aItsSld	:= Array( 1, COL_BRWSLD_TOTAL )
	Private aItsDst	:= Array( 1, COL_BRWENT_TOTAL )

	Private cPicQtd	:= "@E 999,999,999.99"
	Private cPicVlr	:= "@E 999,999,999.99"

	oDlg := TDialog():New( aCords[ 1 ], aCords[ 2 ], aCords[ 3 ], aCords[ 4 ], OemToAnsi( STR0001 ), , , , , CLR_BLACK, CLR_WHITE, , , .t. ) //"Transferencia Entre Entidades"

	oFwLayer := FwLayer():New()
	oFwLayer:Init( oDlg, .f., .t. )

	oFwLayer:AddLine( "L1", 20, .t. )
	oFwLayer:AddLine( "L2", 60, .f. )
	oFwLayer:AddLine( "L3", 20, .f. )

	oFwLayer:AddCollumn( "L1C1", 100, .f., "L1" )
	oFwLayer:AddCollumn( "L2C1", 100, .f., "L2" )
	oFwLayer:AddCollumn( "L3C1", 100, .f., "L3" )

	oFwLayer:AddWindow( "L1C1", "JL1C1", OemToAnsi( STR0002 ), 100, .f., .t., {||}, "L1", {||} ) //"Entidade de Origem"
	oFwLayer:AddWindow( "L2C1", "JL2C1", OemToAnsi( STR0003 ), 100, .f., .t., {||}, "L2", {||} ) //"Saldos da Entidade de Origem"
	oFwLayer:AddWindow( "L3C1", "JL3C1", OemToAnsi( STR0004 ), 100, .f., .t., {||}, "L3", {||} ) //"Entidade de Destino"

	oPnL1C1	:= oFwLayer:GetWinPanel( "L1C1", "JL1C1", "L1" )
	oPnL2C1	:= oFwLayer:GetWinPanel( "L2C1", "JL2C1", "L2" )
	oPnL3C1	:= oFwLayer:GetWinPanel( "L3C1", "JL3C1", "L3" )


	oBrwEnt := TCBrowse():New( 01, 01, 260, 156, , , , oPnL1C1, , , , , , , , , , , , .f., ,.t., , .f. )
	oBrwEnt:Align := CONTROL_ALIGN_ALLCLIENT
	oBrwEnt:bLDblClick := {|| SelectEnt( ) }
	oBrwEnt:lHScroll := .f.
	oBrwEnt:lVScroll := .f.

	oBrwEnt:AddColumn( TCColumn():New( ""				, { || IIf( aItsEnt[ oBrwEnt:nAt, COL_BRWENT_MARCA ] == "1", oBrX, oBrO ) }	,,,,"CENTER"	, 040,.t.,.t.,,,,.f.,) )
	oBrwEnt:AddColumn( TCColumn():New( STR0005 		, { || aItsEnt[ oBrwEnt:nAt, COL_BRWENT_FILIAL		] }							,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Filial"
	oBrwEnt:AddColumn( TCColumn():New( STR0006 		, { || aItsEnt[ oBrwEnt:nAt, COL_BRWENT_CODIGO		] }							,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Codigo"
	oBrwEnt:AddColumn( TCColumn():New( STR0007 		, { || aItsEnt[ oBrwEnt:nAt, COL_BRWENT_LOJA		] }							,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Loja"
	oBrwEnt:AddColumn( TCColumn():New( STR0008 		, { || aItsEnt[ oBrwEnt:nAt, COL_BRWENT_NOME		] }							,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Nome"
	oBrwEnt:AddColumn( TCColumn():New( STR0009			, { || aItsEnt[ oBrwEnt:nAt, COL_BRWENT_NOMLOJ		] }							,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Nome da Loja"
	oBrwEnt:AddColumn( TCColumn():New( STR0010			, { || aItsEnt[ oBrwEnt:nAt, COL_BRWENT_CLASSE 	] }							,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Tipo"
	oBrwEnt:AddColumn( TCColumn():New( " "      		, { || aItsEnt[ oBrwEnt:nAt, COL_BRWENT_VAZIO		] }							,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) )


	oBrwSld := TCBrowse():New( 01, 01, 260, 156, , , , oPnL2C1, , , , , , , , , , , , .f., ,.t., , .f. )
	oBrwSld:Align := CONTROL_ALIGN_ALLCLIENT
	oBrwSld:bLDblClick := {|| MarcaUmSld( ) }

	oBrwSld:AddColumn( TCColumn():New( ""				, { || IIf( aItsSld[ oBrwSld:nAt, COL_BRWSLD_MARCA ] == "1", oBrX, oBrO ) } 		,,,,"CENTER"	, 040,.t.,.t.,,,,.f.,) )
	oBrwSld:AddColumn( TCColumn():New( STR0005 		, { || aItsSld[ oBrwSld:nAt, COL_BRWSLD_FILIAL			] }								,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Filial"
	oBrwSld:AddColumn( TCColumn():New( STR0011 		, { || aItsSld[ oBrwSld:nAt, COL_BRWSLD_CODSAF			] }								,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Safra"
	oBrwSld:AddColumn( TCColumn():New( STR0012 		, { || aItsSld[ oBrwSld:nAt, COL_BRWSLD_PRODUTO		] }								,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Produto"
	oBrwSld:AddColumn( TCColumn():New( STR0015			, { || Transform( aItsSld[ oBrwSld:nAt, COL_BRWSLD_SALDO 			], cPicQtd ) }	,,,,"RIGHT"	,    ,.f.,.t.,,,,.f.,) ) //"Saldo"
	oBrwSld:AddColumn( TCColumn():New( STR0016			, { || Transform( aItsSld[ oBrwSld:nAt, COL_BRWSLD_RESERVA 			], cPicQtd ) }	,,,,"RIGHT"	,    ,.f.,.t.,,,,.f.,) ) //"Reserva"
	oBrwSld:AddColumn( TCColumn():New( STR0017			, { || Transform( aItsSld[ oBrwSld:nAt, COL_BRWSLD_DISPONIVEL		], cPicQtd ) }	,,,,"RIGHT"	,    ,.f.,.t.,,,,.f.,) ) //"Disponivel"
	oBrwSld:AddColumn( TCColumn():New( " "      		, { || aItsSld[ oBrwSld:nAt, COL_BRWSLD_VAZIO			] }								,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) )


	oBrwDst := TCBrowse():New( 01, 01, 260, 156, , , , oPnL3C1, , , , , , , , , , , , .f., ,.t., , .f. )
	oBrwDst:Align := CONTROL_ALIGN_ALLCLIENT
	oBrwDst:bLDblClick := {|| SelectDst( ) }
	oBrwDst:lHScroll := .f.
	oBrwDst:lVScroll := .f.

	oBrwDst:AddColumn( TCColumn():New( ""				, { || IIf( aItsDst[ oBrwDst:nAt, COL_BRWENT_MARCA ] == "1", oBrX, oBrO ) }	,,,,"CENTER"	, 040,.t.,.t.,,,,.f.,) )
	oBrwDst:AddColumn( TCColumn():New( STR0005 		, { || aItsDst[ oBrwDst:nAt, COL_BRWENT_FILIAL		] }							,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Filial"
	oBrwDst:AddColumn( TCColumn():New( STR0006 		, { || aItsDst[ oBrwDst:nAt, COL_BRWENT_CODIGO		] }							,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Codigo"
	oBrwDst:AddColumn( TCColumn():New( STR0007 		, { || aItsDst[ oBrwDst:nAt, COL_BRWENT_LOJA		] }							,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Loja"
	oBrwDst:AddColumn( TCColumn():New( STR0008 		, { || aItsDst[ oBrwDst:nAt, COL_BRWENT_NOME		] }							,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Nome"
	oBrwDst:AddColumn( TCColumn():New( STR0009			, { || aItsDst[ oBrwDst:nAt, COL_BRWENT_NOMLOJ		] }							,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Nome da Loja"
	oBrwDst:AddColumn( TCColumn():New( STR0010			, { || aItsDst[ oBrwDst:nAt, COL_BRWENT_CLASSE 	] }							,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) ) //"Tipo"
	oBrwDst:AddColumn( TCColumn():New( " "      		, { || aItsDst[ oBrwDst:nAt, COL_BRWENT_VAZIO		] }							,,,,"LEFT"		,    ,.f.,.t.,,,,.f.,) )

	oDlg:Activate( , , , .t., {|| .t. }, , { || EnchoiceBar( oDlg, {|| nOpcao := 1, oDlg:End() },{|| nOpcao := 0, oDlg:End() },, @aButtons ) } )

	SetKey( VK_F9 , bKeyF9  )
	SetKey( VK_F10, bKeyF10 )
	SetKey( VK_F11, bKeyF11 )

	If nOpcao = 1

/*
	BeginSql Alias "QryNJI"
		Select Max( NJI_TRFDST ) As Proximo
		From %table:NJI% NJI
		Where NJI.NJI_FILIAL = %xFilial:NJI% And NJI.%NotDel%
	EndSql
	If QryNJI->( Eof() )
		cTrfDst := Right( Soma1( StrZero( TamSX3( "NJI_TRFDST" )[1] ) ), TamSX3( "NJI_TRFDST" )[1] )
	Else
		cTrfDst := Right( Soma1( QryNJI->( Proximo ) ), TamSX3( "NJI_TRFDST" )[1] )
	EndIf
	QryNJI->( dbCloseArea( ) )
*/
		
		BEGIN TRANSACTION

			MsgRun( STR0018	, STR0019 	, {|| lRetorno := GeraDevFis(  ) } ) //"Gerando Devolução da Entidade..."###"Movimento Fiscal"

			If .Not. lRetorno
				DisarmTransaction()
			Return( Nil )
			EndIf

			MsgRun( STR0020	, STR0019 	, {|| lRetorno := GeraDepFis(  ) } ) //"Gerando Deposito para Entidade..."###"Movimento Fiscal"

			If .Not. lRetorno
				DisarmTransaction()
			Return( Nil )
			EndIf

		END TRANSACTION

		If lRetorno .And. Len( aRegNJI ) = 2
			For nX := 1 to Len( aRegNJI )
				NJI->( dbGoto( aRegNJI[ nX ] ) )
				//Rotina para geração do documento fiscal (NJI - NNN)
				//NJI->( NJI_TIPO ) $ "3|5|7|9" - ENTRADA - SF1
				OGA240PREP()
			Next nX
		EndIf

	EndIf

Return( Nil )


/** {Protheus.doc} SelectEnt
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

	oDlg 	:= TDialog():New( 0, 0, 25, 455, OemToAnsi( STR0021 ),,,,,CLR_BLACK,CLR_WHITE,,,.t.) //"Selecione a Entidade de Origem"

	oTitEnt := TSay():New( 001, 000, {|| OemToAnsi( STR0022 ) }, oDlg, , , , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 ) //"Entidade"
	oCodEnt := TGet():New( 001, 042, { |u| If( PCount() > 0, cCodEnt := u, cCodEnt ) } , oDlg, 040, 010, "@!", { || .t. }, CLR_BLACK, CLR_WHITE, , .f., , .t., , .f., { || .t. }, .f., .f., , .f., .f., "NJ0"	,"cCodEnt", , , , )
	oLojEnt := TGet():New( 001, 084, { |u| If( PCount() > 0, cLojEnt := u, cLojEnt ) } , oDlg, 020, 010, "@!", { || .t. }, CLR_BLACK, CLR_WHITE, , .f., , .t., , .f., { || .f. }, .f., .f., , .f., .f., ,"cLojEnt", , , , )

	oTButt 	:= TButton():New( 01, 185, STR0023, oDlg, { || nAcao := 1, oDlg:End() }, 040, 010, , , .f., .t., .f., , .f., , , .f. ) //"Confirma"

	oDlg:Activate( , , , .t., { | | .t. }, , { || } )

	If nAcao = 1

		dbSelectArea( "NJ0" )
		dbSetOrder( 1 )
		If dbSeek( FWxFilial( "NJ0" ) + cCodEnt + cLojEnt )
			EnchBrwEnt( )
			EnchBrwSld( )
			lRetorno := .t.
		Else
			LimpBrwEnt( )
			LimpBrwSld( )
			lRetorno := .f.
		EndIf

	EndIf

Return( lRetorno )


/** {Protheus.doc} SelectDst

@param: 	Nil
@return:	lRetorno - Verdadeiro se encontrou a entidade
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		OG - Originação de Grãos
*/
Static Function SelectDst( )

	Local lRetorno	:= .t.
	Local oDlg		:= Nil
	Local nAcao		:= 0

	oDlg 	:= TDialog():New( 0, 0, 25, 455, OemToAnsi( STR0024 ),,,,,CLR_BLACK,CLR_WHITE,,,.t.) //"Selecione a Entidade de Destino"

	oTitDst := TSay():New( 001, 000, {|| OemToAnsi( STR0022 ) }, oDlg, , , , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 ) //"Entidade"
	oCodDst := TGet():New( 001, 042, { |u| If( PCount() > 0, cCodDst := u, cCodDst ) } , oDlg, 040, 010, "@!", { || .t. }, CLR_BLACK, CLR_WHITE, , .f., , .t., , .f., { || .t. }, .f., .f., , .f., .f., "NJ0"	,"cCodDst", , , , )
	oLojDst := TGet():New( 001, 084, { |u| If( PCount() > 0, cLojDst := u, cLojDst ) } , oDlg, 020, 010, "@!", { || .t. }, CLR_BLACK, CLR_WHITE, , .f., , .t., , .f., { || .f. }, .f., .f., , .f., .f., ,"cLojDst", , , , )

	oTButt 	:= TButton():New( 01, 185, STR0023, oDlg, { || nAcao := 1, oDlg:End() }, 040, 010, , , .f., .t., .f., , .f., , , .f. ) //"Confirma"

	oDlg:Activate( , , , .t., { | | .t. }, , { || } )

	If nAcao = 1

		dbSelectArea( "NJ0" )
		dbSetOrder( 1 )
		If dbSeek( FWxFilial( "NJ0" ) + cCodEnt + cLojEnt )
			EnchBrwDst( )
			lRetorno := .t.
		Else
			LimpBrwDst( )
			lRetorno := .f.
		EndIf

	EndIf

Return( lRetorno )

/** {Protheus.doc} NegociEnt

TELA F11 - Quantidade para Transferencia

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
	Local nTamH 		:= ( GetScreenRes()[1] - 500 )	//horizontal
	Local nTamV 		:= ( GetScreenRes()[2] - 400 )	//vertical
	
	Local nX			:= 0
	
	Local oDlg			:= Nil
	Local lExistEnt	:= .f.
	Local lExistSld	:= .f.
	Local lExistDst	:= .f.
	
	Local aSimNao 		:= {"Sim","Nao"}

	Private lRet1		:= .t.
	Private lRet2		:= .f.
	Private lRet3		:= .f.
	Private lRetQ 		:= .f.
	
	
	For nX := 1 to Len( aItsEnt )
		If aItsEnt[ nX, COL_BRWENT_MARCA ] == "1"
			lExistEnt := .t.
		EndIf
	Next nX

	For nX := 1 to Len( aItsSld )
		If aItsSld[ nX, COL_BRWENT_MARCA ] == "1"
			lExistSld := .t.
		EndIf
	Next nX
	
	For nX := 1 to Len( aItsDst )
		If aItsDst[ nX, COL_BRWENT_MARCA ] == "1"
			lExistDst := .t.
		EndIf
	Next nX
	
	If .Not. ( lExistEnt .And. lExistSld .And. lExistDst )
		Return( Nil )
	EndIf
	
	VTESDev()
											//940
	oDlg	:= TDialog():New( 0, 0, 403, 822, OemToAnsi( STR0025 ), , , , , CLR_BLACK, CLR_WHITE, , , .t. ) //"Quantidade para Transferencia"
	oDlg:lEscClose := .f.
	/*
	oLQtd 		:= TSay():New( 010, 010, {|| OemToAnsi( STR0026 ) }		, oDlg, , , , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 ) //"Quantidade:"
	oGQtd 		:= TGet():New( 010, 052, { |u| If( PCount() > 0, nQtd := u, nQtd ) } , oDlg, 080, 010, cPicQtd, { || .t. }, CLR_BLACK, CLR_WHITE, , .f., , .t., , .f., { || .t. }, .f., .f., , .f., .f., ,"nQtd", , , , )
	
	oLCodTra	:= TSay():New( 024, 010, {|| OemToAnsi( STR0027 ) }	, oDlg, , , , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 ) //"Transportadora:"
	oGCodTra	:= TGet():New( 024, 052, { |u| If( PCount() > 0, cCodTra := u, cCodTra ) } , oDlg, 080, 010, "@!", { || .t. }, CLR_BLACK, CLR_WHITE, , .f., , .t., , .f., { || .t. }, .f., .f., , .f., .f., "SA4", "cCodTra", , , , )
	
	oLCodVe1	:= TSay():New( 038, 010, {|| OemToAnsi( STR0028 ) }			, oDlg, , , , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 ) //"Veiculo:"
	oGCodVe1	:= TGet():New( 038, 052, { |u| If( PCount() > 0, cCodVe1 := u, cCodVe1 ) } , oDlg, 080, 010, "@!", { || .t. }, CLR_BLACK, CLR_WHITE, , .f., , .t., , .f., { || .t. }, .f., .f., , .f., .f., "DA3", "cCodVe1", , , , )
	
	oLNFPSer	:= TSay():New( 078, 010, {|| OemToAnsi( STR0029 ) }		, oDlg, , , , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 ) //"NFP Serie:"
	oGNFPSer	:= TGet():New( 078, 052, { |u| If( PCount() > 0, cNFPSer := u, cNFPSer ) } , oDlg, 080, 010, "@!", { || IIf(Substr(cNFPSer,1,1)$' 0',.f.,.t.) }, CLR_BLACK, CLR_WHITE, , .f., , .t., , .f., { || .t. }, .f., .f., , .f., .f., , "cNFPSer", , , , )

	oLNFPNum	:= TSay():New( 092, 010, {|| OemToAnsi( STR0030 ) }		, oDlg, , , , , , .t., CLR_BLACK, CLR_WHITE, 040, 010 ) //"NFP Numero:"
	oGNFPNum	:= TGet():New( 092, 052, { |u| If( PCount() > 0, cNFPNum := u, cNFPNum ) } , oDlg, 080, 010, "@!", { || .t. }, CLR_BLACK, CLR_WHITE, , .f., , .t., , .f., { || .t. }, .f., .f., , .f., .f., , "cNFPNum", , , , )
	
	*/
	
	//Grupo 1 - Transferencia 		040 470 
	oLQtd	:= TGroup():New( 004,004,030,410,OemToAnsi( STR0031 ),oDlg,CLR_BLACK,CLR_WHITE,.T.,.F. ) //"Transferência"
			
		@ 014,012 SAY(OemToAnsi( STR0026 )) PIXEL
		@ 014,048 MSGET nQtd PICTURE cPicQtd OF oDlg HASBUTTON PIXEL ON CHANGE (ValidQtdVlr('1'))
	
		@ 014,124 SAY(OemToAnsi( STR0027 )) PIXEL
		@ 014,168 MSGET cCodTra PICTURE "@!" OF oDlg F3 "SA4" HASBUTTON PIXEL
	    
		@ 014,248 SAY(OemToAnsi( STR0028 )) PIXEL
		@ 014,272 MSGET cCodVe1 PICTURE "@!" OF oDlg F3 "DA3" HASBUTTON PIXEL
	
	//Grupo 2 - Devolução de Depósito //084
	oLQtd	:= TGroup():New( 030,004,074,410,OemToAnsi( STR0032 ),oDlg,CLR_BLACK,CLR_WHITE,.T.,.F. ) //"Devolução de Depósito"
			
		//052	
		@ 042,012 SAY(OemToAnsi( STR0033 )) PIXEL	//"TES"
		@ 042,048 MSGET cTesDev PICTURE "@!" OF oDlg F3 "SF4" HASBUTTON PIXEL 
		//68
		@ 058,012 SAY(OemToAnsi( STR0034 )) PIXEL	//"Mens.p/ Nota"
		@ 058,048 MSGET cMsgDev PICTURE "@!" OF oDlg PIXEL
	
	//Grupo 3 - Entrada para Depósito//216
	oLQtd	:= TGroup():New( 074,004,181,410,OemToAnsi( STR0035 ),oDlg,CLR_BLACK,CLR_WHITE,.T.,.F. ) //"Entrada para Depósito"
	
		//CONTROLA COMBO BOX - SIM E NAO - PARA VALIDAÇÃO DOS CAMPOS ABAIXO - SE ALTERA 
		@ 85,012 SAY(OemToAnsi( STR0036 )) PIXEL	//"Form. Prop."
		@ 85,048 COMBOBOX cFormProp ITEMS aSimNao SIZE 45,7 OF oDlg PIXEL ON CHANGE (ValidForm())
		
		//120
		@ 101,012 SAY(OemToAnsi( STR0029 )) PIXEL	 //"NFP Série"
		@ 101,048 MSGET cNFPSer PICTURE "@!" OF oDlg PIXEL WHEN lRet1
	
		@ 101,124 SAY(OemToAnsi( STR0030 )) PIXEL	 //"NFP Numero:"
		@ 101,160 MSGET cNFPNum PICTURE "@!" OF oDlg PIXEL WHEN lRet1
		
		@ 117,012 SAY(OemToAnsi( STR0037 )) PIXEL	//"Série"
		@ 117,048 MSGET cNFSerie PICTURE "@!" OF oDlg PIXEL WHEN lRet2
	
		@ 117,124 SAY(OemToAnsi( STR0038 )) PIXEL	//"Número"
		@ 117,160 MSGET cNFNumero PICTURE "@!" OF oDlg PIXEL WHEN lRet2
	    				 
		@ 117,230 SAY(OemToAnsi( STR0039 )) PIXEL	//"Data Emissão"
		@ 117,272 MSGET cNFData  PICTURE "99/99/9999" OF oDlg  PIXEL WHEN lRet2
	 
	 	@ 117,330 SAY(OemToAnsi( STR0043 )) PIXEL	//"Espécie:"
		@ 117,360 MSGET cNFEspecie  PICTURE "@!" OF oDlg F3 "42" HASBUTTON PIXEL WHEN lRet2 
	    
		@ 133,012 SAY(OemToAnsi( STR0040 )) PIXEL	//"Valor Unitário"
		@ 133,048 MSGET nNFVlrUni PICTURE cPicVlr OF oDlg HASBUTTON PIXEL WHEN lRet2 ON CHANGE (ValidQtdVlr('1'))	
	    
		@ 133,124 SAY(OemToAnsi( STR0041 )) PIXEL	//"Valor Total"
		@ 133,160 MSGET nNFVlrTot PICTURE cPicVlr OF oDlg HASBUTTON PIXEL WHEN lRet2 ON CHANGE (ValidQtdVlr('2'))	
	
		@ 149,012 SAY(OemToAnsi( STR0042 )) PIXEL	//"Mens.p/ Nota"
		@ 149,048 MSGET cMsgEnt PICTURE "@!" OF oDlg PIXEL //WHEN lRet2  
	
		@ 165,012 SAY(OemToAnsi( STR0044 )) PIXEL	//"Chave NFE:"
		@ 165,048 MSGET cChaveNFE PICTURE "@!" OF oDlg PIXEL WHEN lRet2 .AND. cFormProp='Nao' .AND. cNFEspecie='SPED'
														 
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||  nOpcao := 1,If(!OGM020TOK(),nOpcao := 0, oDlg:End()) },{|| oDlg:End() }) CENTERED
	
	RestArea( aAreaAtu )
Return( .T. )


/*
############################################################################
# Função   : OGM020TOK                                                     #
# Descrição: Consistências finais do grid                                  #
# Autor    : Ana Laura Olegini                                             #
# Data     : 18/07/2014                                                    #  
############################################################################
*/
Static Function OGM020TOK()
	
	If nQtd = 0
		MSGINFO("STR0045")
		Return .F.
	EndIf 
	
Return .T.

/** {Protheus.doc} ValidQtdVlr

@param: 	Nil
@return:	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		OG - Originação de Grãos
*/
Static Function ValidQtdVlr(cCond)
	
	If nQtd = 0 
		MSGINFO("STR0045")
	Else 
		If cCond = '1'
			nNFVlrTot	:= nQtd*nNFVlrUni
		ElseIf cCond = '2'
			nNFVlrUni	:= nNFVlrTot/nQtd
		EndIf

	EndIf 
	
Return

/** {Protheus.doc} ValidForm
* Valida se o formulario será ou nao preenchido

@param: 	Nil
@return:	Nil
@author: 	Ana Laura Olegini
@since: 	08/06/2010
@Uso: 		OG - Originação de Grãos
*/
Static Function ValidForm()

	//Formulario Proprio? 
	If cFormProp = "Sim"
		lRet1 := .T.
		lRet2 := .F.
		
		//Limpa tela
		cMsgEnt	:= Space( TamSX3( "F1_MENNOTA" )[1] )
		cNFData	:= CTOD( "  /  /    " )
		cNFNumero	:= Space( TamSX3( "NJI_NUMERO" )[1] )
		cNFSerie	:= Space( TamSX3( "NJI_SERIE"  )[1] )
		cNFEspecie	:= Space( TamSX3( "NJI_DOCESP"  )[1] )
		cChaveNFE 	:= Space( TamSX3( "NJI_CHVNFE"  )[1] )
		nNFVlrTot	:= 0
		nNFVlrUni	:= 0
	ElseIf cFormProp = "Nao"  //Não->trava os campos NFP Série e NFP Numero
		lRet1	:= .F.
		lRet2 	:= .T.
		
		//Limpa tela
		cNFPSer	:= Space( TamSX3( "D1_NFPSER" )[1] )
		cNFPNum	:= Space( TamSX3( "D1_NFPNUM" )[1] )
	EndIf
	
	lRefresh := .T.
Return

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
		aAux[ Len( aAux ), COL_BRWENT_LOJA 			] := Qry1->( NJ0_LOJENT   )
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


/** {Protheus.doc} EnchBrwDst

@param: 	Nil
@return:	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		OG - Originação de Grãos
*/
Static Function EnchBrwDst( )

	Local aAux	:= {}

	BeginSql Alias "Qry1"
		Select
		NJ0.*
		From
		%Table:NJ0% NJ0
		Where
		NJ0.NJ0_CODENT  = %exp:cCodDst% And
		NJ0.NJ0_LOJENT  = %exp:cLojDst% And
		NJ0.%NotDel%
	EndSql
	
	Qry1->( dbGoTop() )
	While .Not. Qry1->( Eof() )

		aAdd( aAux, Array( COL_BRWENT_TOTAL ) )
		aAux[ Len( aAux ), COL_BRWENT_MARCA			] := "1"
		aAux[ Len( aAux ), COL_BRWENT_FILIAL		] := FWFilialName( , Qry1->( NJ0_FILIAL ), 1 )
		aAux[ Len( aAux ), COL_BRWENT_CODIGO 		] := Qry1->( NJ0_CODENT )
		aAux[ Len( aAux ), COL_BRWENT_LOJA 			] := Qry1->( NJ0_LOJENT   )
		aAux[ Len( aAux ), COL_BRWENT_NOME 			] := Qry1->( NJ0_NOME   )
		aAux[ Len( aAux ), COL_BRWENT_NOMLOJ 		] := Qry1->( NJ0_NOMLOJ )
		aAux[ Len( aAux ), COL_BRWENT_CLASSE 		] := X3Combo( "NJ0_CLASSE" , Qry1->( NJ0_CLASSE ) )
		aAux[ Len( aAux ), COL_BRWENT_TOTAL 		] := Qry1->( R_E_C_N_O_ )

		Qry1->( dbSkip() )
	EndDo
	
	Qry1->( dbCloseArea() )

	aItsDst := aClone( aAux )
	oBrwDst:SetArray( aItsDst )
	oBrwDst:Refresh()

Return( Nil )


/** {Protheus.doc} LimpBrwDst

@param: 	Nil
@return:	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		OG - Originação de Grãos
*/
Static Function LimpBrwDst( )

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

	BeginSql Alias "Qry1"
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
		NJ4.NJ4_CODSAF
	EndSql
	
	Qry1->( dbGoTop() )
	While .Not. Qry1->( Eof() )

		aAdd( aAux, Array( COL_BRWSLD_TOTAL ) )
		aAux[ Len( aAux ), COL_BRWSLD_MARCA			] := "0"
		aAux[ Len( aAux ), COL_BRWSLD_FILIAL		] := FWFilialName( cEmpAnt, Qry1->( NJ4_FILIAL ), 1 )
		aAux[ Len( aAux ), COL_BRWSLD_CODSAF 		] := Qry1->( NJ4_CODSAF )
		aAux[ Len( aAux ), COL_BRWSLD_PRODUTO 		] := Qry1->( NJ4_DESPRO )
		aAux[ Len( aAux ), COL_BRWSLD_SALDO 		] := Qry1->( NJ4_SLDFIS  )
		aAux[ Len( aAux ), COL_BRWSLD_RESERVA 		] := Qry1->( NJ4_SLDRES )
		aAux[ Len( aAux ), COL_BRWSLD_DISPONIVEL 	] := Qry1->( NJ4_SLDFIS - NJ4_SLDRES )
		aAux[ Len( aAux ), COL_BRWSLD_VAZIO 		] := ""
		aAux[ Len( aAux ), COL_BRWSLD_TOTAL 		] := Qry1->( R_E_C_N_O_ )

		Qry1->( dbSkip() )
	EndDo
	
	
	Qry1->( dbCloseArea() )

	aItsSld := aClone( aAux )
	oBrwSld:SetArray( aItsSld )
	oBrwSld:Refresh()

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

	If aItsSld[ nLinha, COL_BRWSLD_MARCA ] = "1"
		aItsSld[ nLinha, COL_BRWSLD_MARCA ] := "0"
	Else
		For nX := 1 to Len( aItsSld )
			aItsSld[ nX, COL_BRWSLD_MARCA ] := "0"
		Next nX
		aItsSld[ nLinha, COL_BRWSLD_MARCA ] := "1"
		NJ4->( dbGoTo( aItsSld[ nLinha, COL_BRWSLD_TOTAL ] ) )
	EndIf

	oBrwSld:Refresh()

Return( Nil )




/** {Protheus.doc} GeraDevFis
//"Gerando Devolução da Entidade..."###"Movimento Fiscal"

@param: 	Nil
@return:	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		OG - Originação de Grãos
*/
Static Function GeraDevFis(  )

	Local lRetorno		:= .t.

	Local aAreaAtu		:= GetArea()
	Local oMdlNJI		:= Nil
	Local oNJI			:= Nil
	Local oNNN			:= Nil

	Local nLinha      	:= 0
	Local cItem      	:= ""
	Local cPlaca 		:= ""
	Local cCodCtr		:= OGX010BC( "3", NJ4->( NJ4_CODIGO ), NJ4->( NJ4_LOJA ), NJ4->( NJ4_CODSAF ), NJ4->( NJ4_CODPRO ) )

	//Contrato
	dbSelectArea("NJR")
	NJR->( dbSetOrder( 1 ) )
	NJR->( dbSeek( FWxFilial( "NJR" ) + cCodCtr ) )

	//Movimentos Fiscais
	oMdlNJI := FWLoadModel( "OGA240" )
	oMdlNJI:SetOperation( MODEL_OPERATION_INSERT )
	oMdlNJI:Activate()
	oNJI := oMdlNJI:GetModel( "NJIUNICO" )
	oNNN := oMdlNJI:GetModel( "NNNUNICO" )

	//Veiculos
	DA3->( dbSetOrder( 1 ) )
	if DA3->( dbSeek( FWxFilial( "DA3" ) + cCodVe1 ) )
		cPlaca := DA3->( DA3_PLACA )
	EndIf

	//Transportadora 
	SA4->( dbSetOrder( 1 ) )
	If !SA4->( dbSeek( FWxFilial( "SA4" ) + cCodTra ) )
		cCodTra := ""
	EndIF
	
	//Alimenta os campos - Movimentos Fiscais
	oNJI:SetValue( "NJI_MODELO" , "S" )
	oNJI:SetValue( "NJI_TIPO" 	, "6" )
	oNJI:SetValue( "NJI_CODENT"	, NJ4->( NJ4_CODIGO ) )
	oNJI:SetValue( "NJI_LOJENT"	, NJ4->( NJ4_LOJA   ) )
	oNJI:SetValue( "NJI_TABELA"	, NJR->( NJR_TABELA ) )
	oNJI:SetValue( "NJI_PLACA"	, cPlaca )
	oNJI:SetValue( "NJI_CODTRA"	, cCodTra )
	oNJI:SetValue( "NJI_TPFORM"	, "1" )
	oNJI:SetValue( "NJI_QTDFCO"	, nQtd 					)
	oNJI:SetValue( "NJI_QTDFIS"	, nQtd 					)
	oNJI:SetValue( "NJI_MSGNF1"	, cMsgDev				)

	//Alimenta os campos - Itens Movimentos Fiscais 
	nLinha := oNNN:AddLine( )
	oNNN:GoLine( nLinha )
	cItem := StrZero( nLinha, TamSX3( "NNN_ITEM" )[1] )
	oNNN:SetValue( "NNN_ITEM"	, cItem					)
	oNNN:SetValue( "NNN_CODCTR"	, cCodCtr				)
	oNNN:SetValue( "NNN_QTDFCO"	, nQtd					)
	oNNN:SetValue( "NNN_QTDFIS"	, nQtd					)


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
			//Funcao padrao para exibição e gravação automatica das mensagens de erros ocorridas nos modelos do modulo de originação.
			OGX007E( oMdlNJI )
			lRetorno := .f.
		EndIf
	EndIf
	oMdlNJI:DeActivate()

	RestArea( aAreaAtu )
Return( lRetorno )


/** {Protheus.doc} GeraComFis
//"Gerando Deposito para Entidade..."###"Movimento Fiscal"

@param: 	Nil
@return:	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		OG - Originação de Grãos
*/
Static Function GeraDepFis(  )

	Local lRetorno		:= .t.

	Local aAreaAtu		:= GetArea()
	Local oMdlNJI		:= Nil
	Local oNJI			:= Nil
	Local oNNN			:= Nil

	Local nLinha      	:= 0
	Local cItem      	:= ""
	Local cPlaca		:= ""
	Local cCtrDst		:= OGX010BC( "3", cCodDst, cLojDst, NJ4->( NJ4_CODSAF ), NJ4->( NJ4_CODPRO ) )

	OGX010AD( cCtrDst, nQtd, dDataBase )

	//Contrato
	NJR->( dbSetOrder( 1 ) )
	NJR->( dbSeek( FWxFilial( "NJR" ) + cCtrDst ) )

	//Movimentos Fiscais	
	oMdlNJI := FWLoadModel( "OGA240" )
	oMdlNJI:SetOperation( MODEL_OPERATION_INSERT )
	oMdlNJI:Activate()
	oNJI := oMdlNJI:GetModel( "NJIUNICO" )
	oNNN := oMdlNJI:GetModel( "NNNUNICO" )

	//Veiculos
	DA3->( dbSetOrder( 1 ) )
	if DA3->( dbSeek( FWxFilial( "DA3" ) + cCodVe1 ) )
		cPlaca := DA3->( DA3_PLACA )
	EndIf

	//Transportadora 
	SA4->( dbSetOrder( 1 ) )
	If !SA4->( dbSeek( FWxFilial( "SA4" ) + cCodTra ) )
		cCodTra := ""
	EndIF

	If cFormProp = "Sim"
		cTpForm := "1"
	ElseIf cFormProp = "Nao"
		cTpForm := "2"
	EndIf
	
	//Alimenta os campos - Movimentos Fiscais
	oNJI:SetValue( "NJI_MODELO" , "E" )
	oNJI:SetValue( "NJI_TIPO" 	, "3" )
	oNJI:SetValue( "NJI_CODENT"	, cCodDst )
	oNJI:SetValue( "NJI_LOJENT"	, cLojDst )
	oNJI:SetValue( "NJI_TABELA"	, NJR->( NJR_TABELA ) )
	oNJI:SetValue( "NJI_PLACA"	, cPlaca )
	oNJI:SetValue( "NJI_CODTRA"	, cCodTra )
	oNJI:SetValue( "NJI_TPFORM"	, "1" )
	oNJI:SetValue( "NJI_QTDFCO"	, nQtd 					)
	oNJI:SetValue( "NJI_QTDFIS"	, nQtd 					)
	oNJI:SetValue( "NJI_TRFDST"	, cTrfDst 				)
	oNJI:SetValue( "NJI_MSGNF1"	, cMsgEnt				)

	//Se Tp. Formulario Proprio for 1=NAO altera campos abaixo
	If cTpForm = "2"
		oNJI:SetValue( "NJI_SERIE"	, cNFSerie			)
		oNJI:SetValue( "NJI_NUMERO"	, cNFNumero		)
		oNJI:SetValue( "NJI_DTEMIS"	, cNFData			)
		oNJI:SetValue( "NJI_VLRUNI"	, nNFVlrUni		)
		oNJI:SetValue( "NJI_VLRTOT"	, nNFVlrTot		)
		oNJI:SetValue( "NJI_DOCESP"	, cNFEspecie		)
		If !Empty (cChaveNFE)
			oNJI:SetValue( "NJI_CHVNFE"	, cChaveNFE 		)
		EndIf
	EndIf
	
	nLinha := oNNN:AddLine( )
	oNNN:GoLine( nLinha )
	cItem := StrZero( nLinha, TamSX3( "NNN_ITEM" )[1] )
	oNNN:SetValue( "NNN_ITEM"	, cItem					)
	oNNN:SetValue( "NNN_CODCTR"	, cCtrDst				)
	oNNN:SetValue( "NNN_QTDFCO"	, nQtd					)
	oNNN:SetValue( "NNN_QTDFIS"	, nQtd					)

	//Se Tp. Formulario Proprio for 2=SIM altera campos abaixo
	If cTpForm = "1"
		oNNN:SetValue( "NNN_NFPSER"	, cNFPSer				)
		oNNN:SetValue( "NNN_NFPNUM"	, cNFPNum				)
	ElseIF cTpForm = "2"
		oNNN:SetValue( "NNN_VLRUNI"	, nNFVlrUni		)
		oNNN:SetValue( "NNN_VLRTOT"	, nNFVlrTot		)
	EndIf

		If lRetorno
			If oMdlNJI:VldData()
				lRetorno 	:= oMdlNJI:CommitData()
				If lRetorno
					aAdd( aRegNJI, NJI->( Recno() ) )
				EndIf
			Else
			//Funcao padrao para exibição e gravação automatica das mensagens de erros ocorridas nos modelos do modulo de originação.
				OGX007E( oMdlNJI )
				lRetorno := .f.
			EndIf
		EndIf
		oMdlNJI:DeActivate()

		RestArea( aAreaAtu )
	Return( lRetorno )

/** {Protheus.doc} VTESDev

Verifica se existe TES

@param: 	Nil
@return:	Nil
@author: 	Ana Laura Olegini
@since: 	08/08/2014
@Uso: 		OG - Originação de Grãos
*/
Static Function VTESDev()
	
	Local cCodigo 		:= OGX010BC( "3", NJ4->( NJ4_CODIGO ), NJ4->( NJ4_LOJA ), NJ4->( NJ4_CODSAF ), NJ4->( NJ4_CODPRO ) )
	
	//Contrato
	dbSelectArea("NJR")
	NJR->( dbSetOrder( 1 ) )
	If NJR->( dbSeek( FWxFilial( "NJR" ) + cCodigo ) )
	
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
	
Return cTesDev