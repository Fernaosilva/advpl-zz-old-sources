#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

#DEFINE CSSBOTAO	"QPushButton { color: #024670; "+;
"    border-image: url(rpo:fwstd_btn_nml.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"+;
"QPushButton:pressed {	color: #FFFFFF; "+;
"    border-image: url(rpo:fwstd_btn_prd.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"

//--------------------------------------------------------------------
/*/{Protheus.doc} UPDSFC
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  25/01/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function UPSFC012( cEmpAmb, cFilAmb )

Local   aSay      := {}
Local   aButton   := {}
Local   aMarcadas := {}
Local   cTitulo   := "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"
Local   cDesc1    := "Esta rotina tem como função fazer  a atualização  dos dicionários do Sistema ( SX?/SIX )"
Local   cDesc2    := "Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros"
Local   cDesc3    := "usuários  ou  jobs utilizando  o sistema.  É EXTREMAMENTE recomendavél  que  se  faça um"
Local   cDesc4    := "BACKUP  dos DICIONÁRIOS  e da  BASE DE DADOS antes desta atualização, para que caso "
Local   cDesc5    := "ocorram eventuais falhas, esse backup possa ser restaurado."
Local   cDesc6    := ""
Local   cDesc7    := ""
Local   lOk       := .F.
Local   lAuto     := ( cEmpAmb <> NIL .or. cFilAmb <> NIL )

Private oMainWnd  := NIL
Private oProcess  := NIL

#IFDEF TOP
    TCInternal( 5, "*OFF" ) // Desliga Refresh no Lock do Top
#ENDIF

__cInterNet := NIL
__lPYME     := .F.

Set Dele On

// Mensagens de Tela Inicial
aAdd( aSay, cDesc1 )
aAdd( aSay, cDesc2 )
aAdd( aSay, cDesc3 )
aAdd( aSay, cDesc4 )
aAdd( aSay, cDesc5 )
//aAdd( aSay, cDesc6 )
//aAdd( aSay, cDesc7 )

// Botoes Tela Inicial
aAdd(  aButton, {  1, .T., { || lOk := .T., FechaBatch() } } )
aAdd(  aButton, {  2, .T., { || lOk := .F., FechaBatch() } } )

If lAuto
	lOk := .T.
Else
	FormBatch(  cTitulo,  aSay,  aButton )
EndIf

If lOk
	If lAuto
		aMarcadas :={{ cEmpAmb, cFilAmb, "" }}
	Else
		aMarcadas := EscEmpresa()
	EndIf

	If !Empty( aMarcadas )
		If lAuto .OR. MsgNoYes( "Confirma a atualização dos dicionários ?", cTitulo )
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas, lAuto ) }, "Atualizando", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

			If lAuto
				If lOk
					MsgStop( "Atualização Realizada.", "UPDSFC" )
				Else
					MsgStop( "Atualização não Realizada.", "UPDSFC" )
				EndIf
				dbCloseAll()
			Else
				If lOk
					Final( "Atualização Concluída." )
				Else
					Final( "Atualização não Realizada." )
				EndIf
			EndIf

		Else
			MsgStop( "Atualização não Realizada.", "UPDSFC" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "UPDSFC" )

	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  25/01/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSTProc( lEnd, aMarcadas, lAuto )
Local   aInfo     := {}
Local   aRecnoSM0 := {}
Local   cAux      := ""
Local   cFile     := ""
Local   cFileLog  := ""
Local   cMask     := "Arquivos Texto" + "(*.TXT)|*.txt|"
Local   cTCBuild  := "TCGetBuild"
Local   cTexto    := ""
Local   cTopBuild := ""
Local   lOpen     := .F.
Local   lRet      := .T.
Local   nI        := 0
Local   nPos      := 0
Local   nRecno    := 0
Local   nX        := 0
Local   oDlg      := NIL
Local   oFont     := NIL
Local   oMemo     := NIL

Private aArqUpd   := {}

If ( lOpen := MyOpenSm0(.T.) )

	dbSelectArea( "SM0" )
	dbGoTop()

	While !SM0->( EOF() )
		// Só adiciona no aRecnoSM0 se a empresa for diferente
		If aScan( aRecnoSM0, { |x| x[2] == SM0->M0_CODIGO } ) == 0 ;
		   .AND. aScan( aMarcadas, { |x| x[1] == SM0->M0_CODIGO } ) > 0
			aAdd( aRecnoSM0, { Recno(), SM0->M0_CODIGO } )
		EndIf
		SM0->( dbSkip() )
	End

	SM0->( dbCloseArea() )

	If lOpen

		For nI := 1 To Len( aRecnoSM0 )

			If !( lOpen := MyOpenSm0(.F.) )
				MsgStop( "Atualização da empresa " + aRecnoSM0[nI][2] + " não efetuada." )
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( Replicate( " ", 128 ) )
			AutoGrLog( "LOG DA ATUALIZAÇÃO DOS DICIONÁRIOS" )
			AutoGrLog( Replicate( " ", 128 ) )
			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( " " )
			AutoGrLog( " Dados Ambiente" )
			AutoGrLog( " --------------------" )
			AutoGrLog( " Empresa / Filial...: " + cEmpAnt + "/" + cFilAnt )
			AutoGrLog( " Nome Empresa.......: " + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) )
			AutoGrLog( " Nome Filial........: " + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) )
			AutoGrLog( " DataBase...........: " + DtoC( dDataBase ) )
			AutoGrLog( " Data / Hora Ínicio.: " + DtoC( Date() )  + " / " + Time() )
			AutoGrLog( " Environment........: " + GetEnvServer()  )
			AutoGrLog( " StartPath..........: " + GetSrvProfString( "StartPath", "" ) )
			AutoGrLog( " RootPath...........: " + GetSrvProfString( "RootPath" , "" ) )
			AutoGrLog( " Versão.............: " + GetVersao(.T.) )
			AutoGrLog( " Usuário TOTVS .....: " + __cUserId + " " +  cUserName )
			AutoGrLog( " Computer Name......: " + GetComputerName() )

			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				AutoGrLog( " " )
				AutoGrLog( " Dados Thread" )
				AutoGrLog( " --------------------" )
				AutoGrLog( " Usuário da Rede....: " + aInfo[nPos][1] )
				AutoGrLog( " Estação............: " + aInfo[nPos][2] )
				AutoGrLog( " Programa Inicial...: " + aInfo[nPos][5] )
				AutoGrLog( " Environment........: " + aInfo[nPos][6] )
				AutoGrLog( " Conexão............: " + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) ) )
			EndIf
			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( " " )

			If !lAuto
				AutoGrLog( Replicate( "-", 128 ) )
				AutoGrLog( "Empresa : " + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF )
			EndIf

			oProcess:SetRegua1( 8 )

			//------------------------------------
			// Atualiza o dicionário SX2
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de arquivos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX2()

			//------------------------------------
			// Atualiza o dicionário SX3
			//------------------------------------
			FSAtuSX3()

			//------------------------------------
			// Atualiza o dicionário SIX
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de índices" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSIX()

			oProcess:IncRegua1( "Dicionário de dados" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			oProcess:IncRegua2( "Atualizando campos/índices" )

			// Alteração física dos arquivos
			__SetX31Mode( .F. )

			If FindFunction(cTCBuild)
				cTopBuild := &cTCBuild.()
			EndIf

			For nX := 1 To Len( aArqUpd )

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					If ( ( aArqUpd[nX] >= "NQ " .AND. aArqUpd[nX] <= "NZZ" ) .OR. ( aArqUpd[nX] >= "O0 " .AND. aArqUpd[nX] <= "NZZ" ) ) .AND.;
						!aArqUpd[nX] $ "NQD,NQF,NQP,NQT"
						TcInternal( 25, "CLOB" )
					EndIf
				EndIf

				If Select( aArqUpd[nX] ) > 0
					dbSelectArea( aArqUpd[nX] )
					dbCloseArea()
				EndIf

				X31UpdTable( aArqUpd[nX] )

				If __GetX31Error()
					Alert( __GetX31Trace() )
					MsgStop( "Ocorreu um erro desconhecido durante a atualização da tabela : " + aArqUpd[nX] + ". Verifique a integridade do dicionário e da tabela.", "ATENÇÃO" )
					AutoGrLog( "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : " + aArqUpd[nX] )
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX

			//------------------------------------
			// Atualiza o dicionário SX6
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de parâmetros" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX6()

			//------------------------------------
			// Atualiza o dicionário SXB
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de consultas padrão" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXB()

			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( " Data / Hora Final.: " + DtoC( Date() ) + " / " + Time() )
			AutoGrLog( Replicate( "-", 128 ) )

			RpcClearEnv()

		Next nI

		If !lAuto

			cTexto := LeLog()

			Define Font oFont Name "Mono AS" Size 5, 12

			Define MsDialog oDlg Title "Atualização concluida." From 3, 0 to 340, 417 Pixel

			@ 5, 5 Get oMemo Var cTexto Memo Size 200, 145 Of oDlg Pixel
			oMemo:bRClicked := { || AllwaysTrue() }
			oMemo:oFont     := oFont

			Define SButton From 153, 175 Type  1 Action oDlg:End() Enable Of oDlg Pixel // Apaga
			Define SButton From 153, 145 Type 13 Action ( cFile := cGetFile( cMask, "" ), If( cFile == "", .T., ;
			MemoWrite( cFile, cTexto ) ) ) Enable Of oDlg Pixel

			Activate MsDialog oDlg Center

		EndIf

	EndIf

Else

	lRet := .F.

EndIf

Return lRet


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX2
Função de processamento da gravação do SX2 - Arquivos

@author TOTVS Protheus
@since  25/01/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX2()
Local aEstrut   := {}
Local aSX2      := {}
Local cAlias    := ""
Local cCpoUpd   := "X2_ROTINA /X2_UNICO  /X2_DISPLAY/X2_SYSOBJ /X2_USROBJ /X2_POSLGT /"
Local cEmpr     := ""
Local cPath     := ""
Local nI        := 0
Local nJ        := 0

AutoGrLog( "Ínicio da Atualização" + " SX2" + CRLF )

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"   , "X2_NOMESPA", "X2_NOMEENG", "X2_MODO"   , ;
             "X2_TTS"    , "X2_ROTINA" , "X2_PYME"   , "X2_UNICO"  , "X2_DISPLAY", "X2_SYSOBJ" , "X2_USROBJ" , ;
             "X2_POSLGT" , "X2_CLOB"   , "X2_AUTREC" , "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }


dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela CZH
//
aAdd( aSX2, { ;
	'CZH'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'CZH'+cEmpr																, ; //X2_ARQUIVO
	'Movimentação da Produção'												, ; //X2_NOME
	'Movimiento de Produccion'												, ; //X2_NOMESPA
	'Production Movement'													, ; //X2_NOMEENG
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'CZH_FILIAL+CZH_NRORPO+CZH_IDAT+CZH_IDATQO+CZH_CDTR+CZH_CDOE+DTOS(CZH_DTRPBG)+CZH_HRRPBG', ; //X2_UNICO
	''																		, ; //X2_DISPLAY
	''																		, ; //X2_SYSOBJ
	''																		, ; //X2_USROBJ
	'1'																		, ; //X2_POSLGT
	'2'																		, ; //X2_CLOB
	'2'																		, ; //X2_AUTREC
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	79																		} ) //X2_MODULO

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( "SX2" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	oProcess:IncRegua2( "Atualizando Arquivos (SX2)..." )

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + "/"
			AutoGrLog( "Foi incluída a tabela " + aSX2[nI][1] )
		EndIf

		RecLock( "SX2", .T. )
		For nJ := 1 To Len( aSX2[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				If AllTrim( aEstrut[nJ] ) == "X2_ARQUIVO"
					FieldPut( FieldPos( aEstrut[nJ] ), SubStr( aSX2[nI][nJ], 1, 3 ) + cEmpAnt +  "0" )
				Else
					FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )
				EndIf
			EndIf
		Next nJ
		MsUnLock()

	Else

		If  !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), " ", "" ) == StrTran( Upper( AllTrim( aSX2[nI][12]  ) ), " ", "" ) )
			RecLock( "SX2", .F. )
			SX2->X2_UNICO := aSX2[nI][12]
			MsUnlock()

			If MSFILE( RetSqlName( aSX2[nI][1] ),RetSqlName( aSX2[nI][1] ) + "_UNQ"  )
				TcInternal( 60, RetSqlName( aSX2[nI][1] ) + "|" + RetSqlName( aSX2[nI][1] ) + "_UNQ" )
			EndIf

			AutoGrLog( "Foi alterada a chave única da tabela " + aSX2[nI][1] )
		EndIf

		RecLock( "SX2", .F. )
		For nJ := 1 To Len( aSX2[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				If PadR( aEstrut[nJ], 10 ) $ cCpoUpd
					FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )
				EndIf

			EndIf
		Next nJ
		MsUnLock()

	EndIf

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  25/01/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX3()
Local aEstrut   := {}
Local aSX3      := {}
Local cAlias    := ""
Local cAliasAtu := ""
Local cMsg      := ""
Local cSeqAtu   := ""
Local cX3Campo  := ""
Local cX3Dado   := ""
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0
Local nPosArq   := 0
Local nPosCpo   := 0
Local nPosOrd   := 0
Local nPosSXG   := 0
Local nPosTam   := 0
Local nPosVld   := 0
Local nSeqAtu   := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )

AutoGrLog( "Ínicio da Atualização" + " SX3" + CRLF )

aEstrut := { { "X3_ARQUIVO", 0 }, { "X3_ORDEM"  , 0 }, { "X3_CAMPO"  , 0 }, { "X3_TIPO"   , 0 }, { "X3_TAMANHO", 0 }, { "X3_DECIMAL", 0 }, { "X3_TITULO" , 0 }, ;
             { "X3_TITSPA" , 0 }, { "X3_TITENG" , 0 }, { "X3_DESCRIC", 0 }, { "X3_DESCSPA", 0 }, { "X3_DESCENG", 0 }, { "X3_PICTURE", 0 }, { "X3_VALID"  , 0 }, ;
             { "X3_USADO"  , 0 }, { "X3_RELACAO", 0 }, { "X3_F3"     , 0 }, { "X3_NIVEL"  , 0 }, { "X3_RESERV" , 0 }, { "X3_CHECK"  , 0 }, { "X3_TRIGGER", 0 }, ;
             { "X3_PROPRI" , 0 }, { "X3_BROWSE" , 0 }, { "X3_VISUAL" , 0 }, { "X3_CONTEXT", 0 }, { "X3_OBRIGAT", 0 }, { "X3_VLDUSER", 0 }, { "X3_CBOX"   , 0 }, ;
             { "X3_CBOXSPA", 0 }, { "X3_CBOXENG", 0 }, { "X3_PICTVAR", 0 }, { "X3_WHEN"   , 0 }, { "X3_INIBRW" , 0 }, { "X3_GRPSXG" , 0 }, { "X3_FOLDER" , 0 }, ;
             { "X3_CONDSQL", 0 }, { "X3_CHKSQL" , 0 }, { "X3_IDXSRV" , 0 }, { "X3_ORTOGRA", 0 }, { "X3_TELA"   , 0 }, { "X3_POSLGT" , 0 }, { "X3_IDXFLD" , 0 }, ;
             { "X3_AGRUP"  , 0 }, { "X3_MODAL"  , 0 }, { "X3_PYME"   , 0 } }

aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )


//
// Campos Tabela CZH
//
aAdd( aSX3, { ;
	'CZH'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'CZH_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial'																, ; //X3_DESCRIC
	'Sucursal'																, ; //X3_DESCSPA
	'Branch'																, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(144)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'S'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		, ; //X3_MODAL
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CZH'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'CZH_NRORPO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ordem Prod'															, ; //X3_TITULO
	'Orden Prod.'															, ; //X3_TITSPA
	'Prod Order'															, ; //X3_TITENG
	'Ordem de Produção'														, ; //X3_DESCRIC
	'Orden de produccion'													, ; //X3_DESCSPA
	'Production Order'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'S'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		, ; //X3_MODAL
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CZH'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'CZH_IDAT'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Operação'																, ; //X3_TITULO
	'Operacion'																, ; //X3_TITSPA
	'Operation'																, ; //X3_TITENG
	'Operação'																, ; //X3_DESCRIC
	'Operacion'																, ; //X3_DESCSPA
	'Operation'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'S'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		, ; //X3_MODAL
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CZH'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'CZH_IDATQO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Split'																	, ; //X3_TITULO
	'Split'																	, ; //X3_TITSPA
	'Split'																	, ; //X3_TITENG
	'Split'																	, ; //X3_DESCRIC
	'Split'																	, ; //X3_DESCSPA
	'Split'																	, ; //X3_DESCENG
	'99999'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'S'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		, ; //X3_MODAL
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CZH'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'CZH_CDOE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Operador'																, ; //X3_TITULO
	'Operador'																, ; //X3_TITSPA
	'Operator'																, ; //X3_TITENG
	'Código Operador'														, ; //X3_DESCRIC
	'Codigo operador'														, ; //X3_DESCSPA
	'Operator Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		, ; //X3_MODAL
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CZH'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'CZH_CDTR'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Transação'																, ; //X3_TITULO
	'Transaccion'															, ; //X3_TITSPA
	'Transaction'															, ; //X3_TITENG
	'Código Transação'														, ; //X3_DESCRIC
	'Codigo Transaccion'													, ; //X3_DESCSPA
	'Transaction Code'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		, ; //X3_MODAL
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CZH'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'CZH_TPTR'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Transac'															, ; //X3_TITULO
	'Tipo Transac'															, ; //X3_TITSPA
	'Transac.Type'															, ; //X3_TITENG
	'Tipo Transação'														, ; //X3_DESCRIC
	'Tipo Transaccion'														, ; //X3_DESCSPA
	'Transaction Type'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		, ; //X3_MODAL
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CZH'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'CZH_CDMQ'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Máquina'																, ; //X3_TITULO
	'Maquina'																, ; //X3_TITSPA
	'Machine'																, ; //X3_TITENG
	'Código Máquina'														, ; //X3_DESCRIC
	'Codigo Maquina'														, ; //X3_DESCSPA
	'Machine Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		, ; //X3_MODAL
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CZH'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'CZH_QTAPRP'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	4																		, ; //X3_DECIMAL
	'Quantidade'															, ; //X3_TITULO
	'Cantidad'																, ; //X3_TITSPA
	'Quantity'																, ; //X3_TITENG
	'Quantidade Reportada'													, ; //X3_DESCRIC
	'Cantidad Reportada'													, ; //X3_DESCSPA
	'Reported Quantity'														, ; //X3_DESCENG
	'@E 9,999,999.9999'														, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		, ; //X3_MODAL
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CZH'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'CZH_DTRPBG'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Início'															, ; //X3_TITULO
	'Fecha Inicio'															, ; //X3_TITSPA
	'Start Date'															, ; //X3_TITENG
	'Data de Início Reporte'												, ; //X3_DESCRIC
	'Fecha de Inicio Reporte'												, ; //X3_DESCSPA
	'Report Start Date'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'S'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		, ; //X3_MODAL
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CZH'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'CZH_HRRPBG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hora Início'															, ; //X3_TITULO
	'Hora inicio'															, ; //X3_TITSPA
	'Start Time'															, ; //X3_TITENG
	'Hora de Início'														, ; //X3_DESCRIC
	'Hora de inicio'														, ; //X3_DESCSPA
	'Start Time'															, ; //X3_DESCENG
	'99:99:99'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'S'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		, ; //X3_MODAL
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CZH'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'CZH_DTRPED'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt. Final'																, ; //X3_TITULO
	'Fc.Final'																, ; //X3_TITSPA
	'End Date'																, ; //X3_TITENG
	'Data Final do Reporte'													, ; //X3_DESCRIC
	'Fecha final del informe'												, ; //X3_DESCSPA
	'Report End Date'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		, ; //X3_MODAL
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CZH'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'CZH_HRRPED'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hr. Final'																, ; //X3_TITULO
	'Hr. Final'																, ; //X3_TITSPA
	'End Time'																, ; //X3_TITENG
	'Hora Final do Reporte'													, ; //X3_DESCRIC
	'Hora final del informe'												, ; //X3_DESCSPA
	'Report End time'														, ; //X3_DESCENG
	'99:99:99'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		, ; //X3_MODAL
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CZH'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'CZH_CDLOSR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Lote/Série'															, ; //X3_TITULO
	'Lote/Serie'															, ; //X3_TITSPA
	'Lot/Series'															, ; //X3_TITENG
	'Lote/Série'															, ; //X3_DESCRIC
	'Lote/Serie'															, ; //X3_DESCSPA
	'Lot/Series'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		, ; //X3_MODAL
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CZH'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'CZH_DTVDLO'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt. Val. Lot'															, ; //X3_TITULO
	'Fch.Val.Lote'															, ; //X3_TITSPA
	'Lot Valid Dt'															, ; //X3_TITENG
	'Data Validade Lote'													, ; //X3_DESCRIC
	'Fecha validez lote'													, ; //X3_DESCSPA
	'Lot Validity Date'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		, ; //X3_MODAL
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CZH'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'CZH_CDRF'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Refugo'																, ; //X3_TITULO
	'Desecho'																, ; //X3_TITSPA
	'Scrap'																	, ; //X3_TITENG
	'Motivo Refugo'															, ; //X3_DESCRIC
	'Motivo Desecho'														, ; //X3_DESCSPA
	'Scrap Reason'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		, ; //X3_MODAL
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CZH'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'CZH_STTR'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Situação'																, ; //X3_TITULO
	'Situacion'																, ; //X3_TITSPA
	'Status'																, ; //X3_TITENG
	'Situação Transação'													, ; //X3_DESCRIC
	'Situacion Transaccion'													, ; //X3_DESCSPA
	'Transaction Status'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'N'																		, ; //X3_MODAL
	'S'																		} ) //X3_PYME


//
// Atualizando dicionário
//
nPosArq := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ARQUIVO" } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ORDEM"   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_CAMPO"   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_TAMANHO" } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_GRPSXG"  } )
nPosVld := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_VALID"   } )

aSort( aSX3,,, { |x,y| x[nPosArq]+x[nPosOrd]+x[nPosCpo] < y[nPosArq]+y[nPosOrd]+y[nPosCpo] } )

oProcess:SetRegua2( Len( aSX3 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 )
cAliasAtu := ""

For nI := 1 To Len( aSX3 )

	//
	// Verifica se o campo faz parte de um grupo e ajusta tamanho
	//
	If !Empty( aSX3[nI][nPosSXG] )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX3[nI][nPosSXG] ) )
			If aSX3[nI][nPosTam] <> SXG->XG_SIZE
				aSX3[nI][nPosTam] := SXG->XG_SIZE
				AutoGrLog( "O tamanho do campo " + aSX3[nI][nPosCpo] + " NÃO atualizado e foi mantido em [" + ;
				AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF + ;
				" por pertencer ao grupo de campos [" + SXG->XG_GRUPO + "]" + CRLF )
			EndIf
		EndIf
	EndIf

	SX3->( dbSetOrder( 2 ) )

	If !( aSX3[nI][nPosArq] $ cAlias )
		cAlias += aSX3[nI][nPosArq] + "/"
		aAdd( aArqUpd, aSX3[nI][nPosArq] )
	EndIf

	If !SX3->( dbSeek( PadR( aSX3[nI][nPosCpo], nTamSeek ) ) )

		//
		// Busca ultima ocorrencia do alias
		//
		If ( aSX3[nI][nPosArq] <> cAliasAtu )
			cSeqAtu   := "00"
			cAliasAtu := aSX3[nI][nPosArq]

			dbSetOrder( 1 )
			SX3->( dbSeek( cAliasAtu + "ZZ", .T. ) )
			dbSkip( -1 )

			If ( SX3->X3_ARQUIVO == cAliasAtu )
				cSeqAtu := SX3->X3_ORDEM
			EndIf

			nSeqAtu := Val( RetAsc( cSeqAtu, 3, .F. ) )
		EndIf

		nSeqAtu++
		cSeqAtu := RetAsc( Str( nSeqAtu ), 2, .T. )

		RecLock( "SX3", .T. )
		For nJ := 1 To Len( aSX3[nI] )
			If     nJ == nPosOrd  // Ordem
				SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), cSeqAtu ) )

			ElseIf aEstrut[nJ][2] > 0
				SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ] ) )

			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

		AutoGrLog( "Criado campo " + aSX3[nI][nPosCpo] )

	EndIf

	oProcess:IncRegua2( "Atualizando Campos de Tabelas (SX3)..." )

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSIX
Função de processamento da gravação do SIX - Indices

@author TOTVS Protheus
@since  25/01/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSIX()
Local aEstrut   := {}
Local aSIX      := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0

AutoGrLog( "Ínicio da Atualização" + " SIX" + CRLF )

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }

//
// Tabela CZH
//
aAdd( aSIX, { ;
	'CZH'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'CZH_FILIAL+CZH_NRORPO+CZH_IDAT+CZH_IDATQO+CZH_CDTR+CZH_CDOE+DTOS(CZH_DTRPBG)+CZH_HRRPBG', ; //CHAVE
	'Ordem Prod + Operação + Split + Transação + Operador + Data Início + H'	, ; //DESCRICAO
	'Orden Prod. + Operacion + Split + Transaccion + Operador + Fecha Inici'	, ; //DESCSPA
	'Prod Order + Operation + Split + Transaction + Operator + Start Date +'	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'CZH'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'CZH_FILIAL+CZH_NRORPO+CZH_IDAT+CZH_IDATQO+CZH_CDMQ+CZH_CDTR'			, ; //CHAVE
	'Ordem Prod + Operação + Split + Máquina + Transação'					, ; //DESCRICAO
	'Orden Prod. + Operacion + Split + Maquina + Transaccion'				, ; //DESCSPA
	'Prod Order + Operation + Split + Machine + Transaction'				, ; //DESCENG
	'S'																		, ; //PROPRI
	'Filial + O.P. + Operacao + Split + Maquina + Transacao'				, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'CZH'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'CZH_FILIAL+CZH_CDMQ+CZH_CDTR'											, ; //CHAVE
	'Máquina + Transação'													, ; //DESCRICAO
	'Maquina + Transaccion'													, ; //DESCSPA
	'Machine + Transaction'													, ; //DESCENG
	'S'																		, ; //PROPRI
	'Filial + Maquina + Transacao'											, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'CZH'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'CZH_FILIAL+CZH_NRORPO+CZH_IDAT+CZH_IDATQO+CZH_STTR'					, ; //CHAVE
	'Ordem Prod + Operação + Split + Situação'								, ; //DESCRICAO
	'Orden Prod. + Operacion + Split + Situacion'							, ; //DESCSPA
	'Prod Order + Operation + Split + Status'								, ; //DESCENG
	'S'																		, ; //PROPRI
	'Filial + O.P. + Operacao + Split + Maquina + Situacao'					, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( "SIX" )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt    := .F.
	lDelInd := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		AutoGrLog( "Índice criado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] )
	Else
		lAlt := .T.
		aAdd( aArqUpd, aSIX[nI][1] )
		If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "" ) == ;
		    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
			AutoGrLog( "Chave do índice alterado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] )
			lDelInd := .T. // Se for alteração precisa apagar o indice do banco
		EndIf
	EndIf

	RecLock( "SIX", !lAlt )
	For nJ := 1 To Len( aSIX[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
		EndIf
	Next nJ
	MsUnLock()

	dbCommit()

	If lDelInd
		TcInternal( 60, RetSqlName( aSIX[nI][1] ) + "|" + RetSqlName( aSIX[nI][1] ) + aSIX[nI][2] )
	EndIf

	oProcess:IncRegua2( "Atualizando índices..." )

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX6
Função de processamento da gravação do SX6 - Parâmetros

@author TOTVS Protheus
@since  25/01/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX6()
Local aEstrut   := {}
Local aSX6      := {}
Local cAlias    := ""
Local lContinua := .T.
Local lReclock  := .T.
Local nI        := 0
Local nJ        := 0
Local nTamFil   := Len( SX6->X6_FIL )
Local nTamVar   := Len( SX6->X6_VAR )

AutoGrLog( "Ínicio da Atualização" + " SX6" + CRLF )

aEstrut := { "X6_FIL"    , "X6_VAR"    , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , ;
             "X6_DSCSPA1", "X6_DSCENG1", "X6_DESC2"  , "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", ;
             "X6_CONTENG", "X6_PROPRI" , "X6_VALID"  , "X6_INIT"   , "X6_DEFPOR" , "X6_DEFSPA" , "X6_DEFENG" , ;
             "X6_PYME"   }

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_SFCAPON'															, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	'Determina se o apontamento no SIGAACD será efetuad'					, ; //X6_DESCRIC
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	'o de modo online. (.T.) - Não solicita data/hora n'					, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	'o apontamento. (.F.) - Solicita data/hora.        '					, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'.T.'																	, ; //X6_CONTEUD
	'.T.'																	, ; //X6_CONTSPA
	'.T.'																	, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		, ; //X6_VALID
	''																		, ; //X6_INIT
	''																		, ; //X6_DEFPOR
	''																		, ; //X6_DEFSPA
	''																		, ; //X6_DEFENG
	'S'																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_SFCFEA'																, ; //X6_VAR
	'N'																		, ; //X6_TIPO
	'Tratamento das ferramentas no apontamento. 1=Utili'					, ; //X6_DESCRIC
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	'za a primeira ferramenta cadastrada para a máquina'					, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	'2=Informa; 3=Todas as ferramentas.                '					, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'1'																		, ; //X6_CONTEUD
	'1'																		, ; //X6_CONTSPA
	'1'																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		, ; //X6_VALID
	''																		, ; //X6_INIT
	''																		, ; //X6_DEFPOR
	''																		, ; //X6_DEFSPA
	''																		, ; //X6_DEFENG
	'S'																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_SFCOEA'																, ; //X6_VAR
	'N'																		, ; //X6_TIPO
	'Tipo de reporte de mão de obra para equipe ou oper'					, ; //X6_DESCRIC
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	'ador. 1=Utiliza o primeiro cadastrado para a maqui'					, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	'na; 2=Informa; 3=Todos os cadastrados.            '					, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'1'																		, ; //X6_CONTEUD
	'1'																		, ; //X6_CONTSPA
	'1'																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		, ; //X6_VALID
	''																		, ; //X6_INIT
	''																		, ; //X6_DEFPOR
	''																		, ; //X6_DEFSPA
	''																		, ; //X6_DEFENG
	'S'																		} ) //X6_PYME

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX6 ) )

dbSelectArea( "SX6" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX6 )
	lContinua := .F.
	lReclock  := .F.

	If !SX6->( dbSeek( PadR( aSX6[nI][1], nTamFil ) + PadR( aSX6[nI][2], nTamVar ) ) )
		lContinua := .T.
		lReclock  := .T.
		AutoGrLog( "Foi incluído o parâmetro " + aSX6[nI][1] + aSX6[nI][2] + " Conteúdo [" + AllTrim( aSX6[nI][13] ) + "]" )
	EndIf

	If lContinua
		If !( aSX6[nI][1] $ cAlias )
			cAlias += aSX6[nI][1] + "/"
		EndIf

		RecLock( "SX6", lReclock )
		For nJ := 1 To Len( aSX6[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX6[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
	EndIf

	oProcess:IncRegua2( "Atualizando Arquivos (SX6)..." )

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXB
Função de processamento da gravação do SXB - Consultas Padrao

@author TOTVS Protheus
@since  22/08/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXB()
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ""
Local cMsg      := ""
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0

AutoGrLog( "Ínicio da Atualização" + " SXB" + CRLF )

aEstrut := { "XB_ALIAS",  "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , ;
             "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }

//
// Consulta CYB311
//
aAdd( aSXB, { ;
    'CYB311'                                                                , ; //XB_ALIAS
    '1'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    'DB'                                                                    , ; //XB_COLUNA
    'Máquina Parada ACD'                                                    , ; //XB_DESCRI
    'Máquina Parada ACD'                                                    , ; //XB_DESCSPA
    'ACD Stopped Machine'                                                   , ; //XB_DESCENG
    'CYB'                                                                   } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYB311'                                                                , ; //XB_ALIAS
    '2'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    'Máquina'                                                               , ; //XB_DESCRI
    'Máquina'                                                               , ; //XB_DESCSPA
    'Machine'                                                               , ; //XB_DESCENG
    ''                                                                      } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYB311'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    'Máquina'                                                               , ; //XB_DESCRI
    'Máquina'                                                               , ; //XB_DESCSPA
    'Machine'                                                               , ; //XB_DESCENG
    'CYB_CDMQ'                                                              } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYB311'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '02'                                                                    , ; //XB_COLUNA
    'Descrição'                                                             , ; //XB_DESCRI
    'Descripcion'                                                           , ; //XB_DESCSPA
    'Description'                                                           , ; //XB_DESCENG
    'CYB_DSMQ'                                                              } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYB311'                                                                , ; //XB_ALIAS
    '5'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'CYB->CYB_CDMQ'                                                         } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYB311'                                                                , ; //XB_ALIAS
    '6'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    "ACDV311FIL()"                                                          } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYB311'                                                                , ; //XB_ALIAS
    '9'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    'AC'                                                                    , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'ACDV311'                                                               } ) //XB_CONTEM


//
// Consulta CYB312
//
aAdd( aSXB, { ;
    'CYB312'                                                                , ; //XB_ALIAS
    '1'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    'DB'                                                                    , ; //XB_COLUNA
    'Máquina Item Control'                                                  , ; //XB_DESCRI
    'Maquina Item Control'                                                  , ; //XB_DESCSPA
    'Control Item Machine'                                                  , ; //XB_DESCENG
    'CYB'                                                                   } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYB312'                                                                , ; //XB_ALIAS
    '2'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    'Máquina'                                                               , ; //XB_DESCRI
    'Máquina'                                                               , ; //XB_DESCSPA
    'Machine'                                                               , ; //XB_DESCENG
    ''                                                                      } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYB312'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    'Máquina'                                                               , ; //XB_DESCRI
    'Máquina'                                                               , ; //XB_DESCSPA
    'Machine'                                                               , ; //XB_DESCENG
    'CYB_CDMQ'                                                              } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYB312'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '02'                                                                    , ; //XB_COLUNA
    'Descrição'                                                             , ; //XB_DESCRI
    'Descripcion'                                                           , ; //XB_DESCSPA
    'Description'                                                           , ; //XB_DESCENG
    'CYB_DSMQ'                                                              } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYB312'                                                                , ; //XB_ALIAS
    '5'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'CYB->CYB_CDMQ'                                                         } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYB312'                                                                , ; //XB_ALIAS
    '6'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    "ACDV312FIL()"                                                          } ) //XB_CONTEM

//
// Consulta CY2001
//
aAdd( aSXB, { ;
    'CY2001'                                                                , ; //XB_ALIAS
    '1'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    'DB'                                                                    , ; //XB_COLUNA
    'Tabela resultado'                                                      , ; //XB_DESCRI
    'Tabela resultado'                                                      , ; //XB_DESCSPA
    'Tabela resultado'                                                      , ; //XB_DESCENG
    'CY2'                                                                   } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CY2001'                                                                , ; //XB_ALIAS
    '2'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    'Tabela + Sequencia'                                                    , ; //XB_DESCRI
    'Tabla + Secuencia'                                                     , ; //XB_DESCSPA
    'Table + Sequence'                                                      , ; //XB_DESCENG
    ''                                                                      } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CY2001'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    'Descrição'                                                             , ; //XB_DESCRI
    'Descripcion'                                                           , ; //XB_DESCSPA
    'Description'                                                           , ; //XB_DESCENG
    'CY2_DSRS'                                                              } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CY2001'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '02'                                                                    , ; //XB_COLUNA
    'Valor'                                                                 , ; //XB_DESCRI
    'Valor'                                                                 , ; //XB_DESCSPA
    'Value'                                                                 , ; //XB_DESCENG
    'CY2_VLRS'                                                              } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CY2001'                                                                , ; //XB_ALIAS
    '5'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'CY2->CY2_DSRS'                                                         } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CY2001'                                                                , ; //XB_ALIAS
    '6'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    "ACDV312CY2()"                                                          } ) //XB_CONTEM

//
// Consulta CYQ002
//
aAdd( aSXB, { ;
    'CYQ002'                                                                , ; //XB_ALIAS
    '1'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    'DB'                                                                    , ; //XB_COLUNA
    'Ordem de Produção'                                                     , ; //XB_DESCRI
    'Orden de produccion'                                                   , ; //XB_DESCSPA
    'Production Order'                                                      , ; //XB_DESCENG
    'CYQ'                                                                   } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYQ002'                                                                , ; //XB_ALIAS
    '2'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    'Ordem Prod'                                                            , ; //XB_DESCRI
    'Ordem Prod.'                                                           , ; //XB_DESCSPA
    'Prod Order'                                                            , ; //XB_DESCENG
    ''                                                                      } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYQ002'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    'Ordem Prod'                                                            , ; //XB_DESCRI
    'Ordem Prod.'                                                           , ; //XB_DESCSPA
    'Prod Order'                                                            , ; //XB_DESCENG
    'CYQ_NRORPO'                                                            } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYQ002'                                                                , ; //XB_ALIAS
    '5'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'CYQ->CYQ_NRORPO'                                                       } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYQ002'                                                                , ; //XB_ALIAS
    '6'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'CYQ_TPST $ "123"'                                                      } ) //XB_CONTEM

//
// Consulta CY9002
//
aAdd( aSXB, { ;
    'CY9002'                                                                , ; //XB_ALIAS
    '1'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    'DB'                                                                    , ; //XB_COLUNA
    'Operação da ordem'                                                     , ; //XB_DESCRI
    'Operacao da ordem'                                                     , ; //XB_DESCSPA
    'Operacao da ordem'                                                     , ; //XB_DESCENG
    'CY9'                                                                   } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CY9002'                                                                , ; //XB_ALIAS
    '2'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    'Ord Prod + Id Operac'                                                  , ; //XB_DESCRI
    'Ord Prod + Id Operac'                                                  , ; //XB_DESCSPA
    'Ord Prod + Id Operac'                                                  , ; //XB_DESCENG
    ''                                                                      } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CY9002'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    'Operação'                                                              , ; //XB_DESCRI
    'Operacion'                                                             , ; //XB_DESCSPA
    'Operation'                                                             , ; //XB_DESCENG
    'CY9_CDAT'                                                              } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CY9002'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '02'                                                                    , ; //XB_COLUNA
    'Descrição'                                                             , ; //XB_DESCRI
    'Descripcion'                                                           , ; //XB_DESCSPA
    'Description'                                                           , ; //XB_DESCENG
    'CY9_DSAT'                                                              } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CY9002'                                                                , ; //XB_ALIAS
    '5'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'CY9->CY9_IDAT'                                                         } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CY9002'                                                                , ; //XB_ALIAS
    '6'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'CY9->CY9_NRORPO==CYQ->CYQ_NRORPO'                                      } ) //XB_CONTEM

//
// Consulta CYY003
//
aAdd( aSXB, { ;
    'CYY003'                                                                , ; //XB_ALIAS
    '1'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    'DB'                                                                    , ; //XB_COLUNA
    'Split'                                                                 , ; //XB_DESCRI
    'Split'                                                                 , ; //XB_DESCSPA
    'Split'                                                                 , ; //XB_DESCENG
    'CYY'                                                                   } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYY003'                                                                , ; //XB_ALIAS
    '2'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    'Ord Prod + Id Oper S'                                                  , ; //XB_DESCRI
    'Ord.prod. + Id Oper'                                                   , ; //XB_DESCSPA
    'Prod. Order + Id Sfc'                                                  , ; //XB_DESCENG
    ''                                                                      } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYY003'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    'Split'                                                                 , ; //XB_DESCRI
    'Split'                                                                 , ; //XB_DESCSPA
    'Split'                                                                 , ; //XB_DESCENG
    'CYY_IDATQO'                                                            } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYY003'                                                                , ; //XB_ALIAS
    '5'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'CYY->CYY_IDATQO'                                                       } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYY003'                                                                , ; //XB_ALIAS
    '6'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'CYY->CYY_NRORPO==CYQ->CYQ_NRORPO .And. CYY->CYY_IDAT==CY9->CY9_IDAT'   } ) //XB_CONTEM


//
// Consulta CYB003
//
aAdd( aSXB, { ;
    'CYB003'                                                                , ; //XB_ALIAS
    '1'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    'DB'                                                                    , ; //XB_COLUNA
    'Máquinas por CT'                                                       , ; //XB_DESCRI
    'Maquinas por CT'                                                       , ; //XB_DESCSPA
    'Machines by CT'                                                        , ; //XB_DESCENG
    'CYB'                                                                   } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYB003'                                                                , ; //XB_ALIAS
    '2'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '02'                                                                    , ; //XB_COLUNA
    'Maquina x Centro de '                                                  , ; //XB_DESCRI
    'Maquina vs. Centro d'                                                  , ; //XB_DESCSPA
    'Machine x Center    '                                                  , ; //XB_DESCENG
    ''                                                                      } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYB003'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    'Código Máquina'                                                        , ; //XB_DESCRI
    'Código Máquina'                                                        , ; //XB_DESCSPA
    'Machine Code'                                                          , ; //XB_DESCENG
    'CYB_CDMQ'                                                              } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYB003'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '02'                                                                    , ; //XB_COLUNA
    'Descrição Máquina'                                                     , ; //XB_DESCRI
    'Descripcion Maquina'                                                   , ; //XB_DESCSPA
    'Machine Description'                                                   , ; //XB_DESCENG
    'CYB_DSMQ'                                                              } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYB003'                                                                , ; //XB_ALIAS
    '5'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'CYB->CYB_CDMQ'                                                         } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYB003'                                                                , ; //XB_ALIAS
    '6'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'ACDV314FCT()'                                                          } ) //XB_CONTEM

//
// Consulta CYO002
//
aAdd( aSXB, { ;
    'CYO002'                                                                , ; //XB_ALIAS
    '1'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    'DB'                                                                    , ; //XB_COLUNA
    'Motivos de Refugo'                                                     , ; //XB_DESCRI
    'Motivos de chatarra'                                                   , ; //XB_DESCSPA
    'Scrap Reasons'                                                         , ; //XB_DESCENG
    'CYO'                                                                   } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYO002'                                                                , ; //XB_ALIAS
    '2'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    'Refugo'                                                                , ; //XB_DESCRI
    'Chatarra'                                                              , ; //XB_DESCSPA
    'Scrap'                                                                 , ; //XB_DESCENG
    ''                                                                      } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYO002'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    'Refugo'                                                                , ; //XB_DESCRI
    'Chatarra'                                                              , ; //XB_DESCSPA
    'Scrap'                                                                 , ; //XB_DESCENG
    'CYO_CDRF'                                                              } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYO002'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '02'                                                                    , ; //XB_COLUNA
    'Descrição'                                                             , ; //XB_DESCRI
    'Descripcion'                                                           , ; //XB_DESCSPA
    'Description'                                                           , ; //XB_DESCENG
    'CYO_DSRF'                                                              } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYO002'                                                                , ; //XB_ALIAS
    '5'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'CYO->CYO_CDRF'                                                         } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYO002'                                                                , ; //XB_ALIAS
    '6'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'ACDV314CYO()'                                                          } ) //XB_CONTEM

//
// Consulta CYC007
//
aAdd( aSXB, { ;
    'CYC007'                                                                , ; //XB_ALIAS
    '1'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    'DB'                                                                    , ; //XB_COLUNA
    'Maquina X Operador'                                                    , ; //XB_DESCRI
    'Maquina X Operador'                                                    , ; //XB_DESCSPA
    'Maquina X Operador'                                                    , ; //XB_DESCENG
    'CYC'                                                                   } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYC007'                                                                , ; //XB_ALIAS
    '2'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    'Maquina + Tipo Recur'                                                  , ; //XB_DESCRI
    'Maquina + Tipo Recur'                                                  , ; //XB_DESCSPA
    'Machine + Type Resou'                                                  , ; //XB_DESCENG
    ''                                                                      } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYC007'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    'Recurso'                                                               , ; //XB_DESCRI
    'Recurso'                                                               , ; //XB_DESCSPA
    'Resource'                                                              , ; //XB_DESCENG
    'CYC_CDRC'                                                              } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYC007'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '02'                                                                    , ; //XB_COLUNA
    'Descrição'                                                             , ; //XB_DESCRI
    'Descripcion'                                                           , ; //XB_DESCSPA
    'Description'                                                           , ; //XB_DESCENG
    'POSICIONE("CYH",2,XFILIAL("CYH")+CYC->CYC_IDRC, "CYH_NMRC")'           } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYC007'                                                                , ; //XB_ALIAS
    '5'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'CYC->CYC_CDRC'                                                         } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYC007'                                                                , ; //XB_ALIAS
    '6'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'CYC->CYC_TPRC=="1" .And. CYC->CYC_CDMQ==CYB->CYB_CDMQ'                 } ) //XB_CONTEM

//
// Consulta CYC008
//
aAdd( aSXB, { ;
    'CYC008'                                                                , ; //XB_ALIAS
    '1'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    'DB'                                                                    , ; //XB_COLUNA
    'Maquina X Equipe'                                                      , ; //XB_DESCRI
    'Maquina X Equipe'                                                      , ; //XB_DESCSPA
    'Maquina X Equipe'                                                      , ; //XB_DESCENG
    'CYC'                                                                   } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYC008'                                                                , ; //XB_ALIAS
    '2'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    'Maquina + Tipo Recur'                                                  , ; //XB_DESCRI
    'Maquina + Tipo Recur'                                                  , ; //XB_DESCSPA
    'Machine + Type Resou'                                                  , ; //XB_DESCENG
    ''                                                                      } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYC008'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    'Recurso'                                                               , ; //XB_DESCRI
    'Recurso'                                                               , ; //XB_DESCSPA
    'Resource'                                                              , ; //XB_DESCENG
    'CYC_CDRC'                                                              } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYC008'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '02'                                                                    , ; //XB_COLUNA
    'Descrição'                                                             , ; //XB_DESCRI
    'Descripcion'                                                           , ; //XB_DESCSPA
    'Description'                                                           , ; //XB_DESCENG
    'POSICIONE("CYH",2,XFILIAL("CYH")+CYC->CYC_IDRC, "CYH_NMRC")'           } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYC008'                                                                , ; //XB_ALIAS
    '5'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'CYC->CYC_CDRC'                                                         } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYC008'                                                                , ; //XB_ALIAS
    '6'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'CYC->CYC_TPRC=="3" .And. CYC->CYC_CDMQ==CYB->CYB_CDMQ'                 } ) //XB_CONTEM

//
// Consulta CYC009
//
aAdd( aSXB, { ;
    'CYC009'                                                                , ; //XB_ALIAS
    '1'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    'DB'                                                                    , ; //XB_COLUNA
    'Maquina X Ferramenta'                                                  , ; //XB_DESCRI
    'Maquina X Ferramenta'                                                  , ; //XB_DESCSPA
    'Maquina X Ferramenta'                                                  , ; //XB_DESCENG
    'CYC'                                                                   } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYC009'                                                                , ; //XB_ALIAS
    '2'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    'Maquina + Tipo Recur'                                                  , ; //XB_DESCRI
    'Maquina + Tipo Recur'                                                  , ; //XB_DESCSPA
    'Machine + Type Resou'                                                  , ; //XB_DESCENG
    ''                                                                      } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYC009'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    'Ferramenta'                                                            , ; //XB_DESCRI
    'Ferramenta'                                                            , ; //XB_DESCSPA
    'Ferramenta'                                                            , ; //XB_DESCENG
    'CYC_CDRC'                                                              } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYC009'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '02'                                                                    , ; //XB_COLUNA
    'Descrição'                                                             , ; //XB_DESCRI
    'Descripcion'                                                           , ; //XB_DESCSPA
    'Description'                                                           , ; //XB_DESCENG
    'POSICIONE("CYH",1,XFILIAL("CYH")+"2"+CYC->CYC_CDRC, "CYH_NMRC")'       } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYC009'                                                                , ; //XB_ALIAS
    '5'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'CYC->CYC_CDRC'                                                         } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYC009'                                                                , ; //XB_ALIAS
    '6'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'ACDV314FER()'                                                          } ) //XB_CONTEM

//
// Consulta CYV004
//
aAdd( aSXB, { ;
    'CYV004'                                                                , ; //XB_ALIAS
    '1'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    'DB'                                                                    , ; //XB_COLUNA
    'Sequencias de Report'                                                  , ; //XB_DESCRI
    'Secuencias de Report'                                                  , ; //XB_DESCSPA
    'Report Sequence'                                                       , ; //XB_DESCENG
    'CYV'                                                                   } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYV004'                                                                , ; //XB_ALIAS
    '2'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    'Seq Reporte'                                                           , ; //XB_DESCRI
    'Sec Reporte'                                                           , ; //XB_DESCSPA
    'Report Seq.'                                                           , ; //XB_DESCENG
    ''                                                                      } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYV004'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    'Seq Reporte'                                                           , ; //XB_DESCRI
    'Sec Reporte'                                                           , ; //XB_DESCSPA
    'Report Seq.'                                                           , ; //XB_DESCENG
    'CYV_NRSQRP'                                                            } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYV004'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '02'                                                                    , ; //XB_COLUNA
    'Ord Prod'                                                              , ; //XB_DESCRI
    'Ord Prod'                                                              , ; //XB_DESCSPA
    'Prod.Ord.'                                                             , ; //XB_DESCENG
    'CYV_NRORPO'                                                            } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYV004'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '03'                                                                    , ; //XB_COLUNA
    'ID Oper SFC'                                                           , ; //XB_DESCRI
    'ID Oper SFC'                                                           , ; //XB_DESCSPA
    'SFC Oper. ID'                                                          , ; //XB_DESCENG
    'CYV_IDAT'                                                              } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYV004'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '04'                                                                    , ; //XB_COLUNA
    'Split'                                                                 , ; //XB_DESCRI
    'Split'                                                                 , ; //XB_DESCSPA
    'Split'                                                                 , ; //XB_DESCENG
    'CYV_IDATQO'                                                            } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYV004'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '05'                                                                    , ; //XB_COLUNA
    'Máquina'                                                               , ; //XB_DESCRI
    'Maquina'                                                               , ; //XB_DESCSPA
    'Machine'                                                               , ; //XB_DESCENG
    'CYV_CDMQ'                                                              } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYV004'                                                                , ; //XB_ALIAS
    '5'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'CYV->CYV_NRSQRP'                                                       } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYV004'                                                                , ; //XB_ALIAS
    '6'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'CYV->CYV_LGRPEO == .F.'                                                } ) //XB_CONTEM

//
// Consulta CYQ001
//
aAdd( aSXB, { ;
    'CYQ001'                                                                , ; //XB_ALIAS
    '1'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    'DB'                                                                    , ; //XB_COLUNA
    'Ordem de Produção'                                                     , ; //XB_DESCRI
    'Orden de Produccion'                                                   , ; //XB_DESCSPA
    'Production Order'                                                      , ; //XB_DESCENG
    'CYQ'                                                                   } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYQ001'                                                                , ; //XB_ALIAS
    '2'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    'Ordem de Produção'                                                     , ; //XB_DESCRI
    'Orden de Produccion'                                                   , ; //XB_DESCSPA
    'Production Order'                                                      , ; //XB_DESCENG
    ''                                                                      } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYQ001'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    'Ord Prod'                                                              , ; //XB_DESCRI
    'Ord Prod'                                                              , ; //XB_DESCSPA
    'Prod Ord'                                                              , ; //XB_DESCENG
    'CYQ_NRORPO'                                                            } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYQ001'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '02'                                                                    , ; //XB_COLUNA
    'Item Fabric'                                                           , ; //XB_DESCRI
    'Item Fabric'                                                           , ; //XB_DESCSPA
    'Manufact Item'                                                         , ; //XB_DESCENG
    'CYQ_CDAC'                                                              } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYQ001'                                                                , ; //XB_ALIAS
    '5'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'CYQ->CYQ_NRORPO'                                                       } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYQ001'                                                                , ; //XB_ALIAS
    '6'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'CYQ->CYQ_TPST != "5"'                                                  } ) //XB_CONTEM

//
// Consulta CYI002
//
aAdd( aSXB, { ;
    'CYI002'                                                                , ; //XB_ALIAS
    '1'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    'DB'                                                                    , ; //XB_COLUNA
    'C.T. da Area'                                                          , ; //XB_DESCRI
    'C.T. de Area'                                                          , ; //XB_DESCSPA
    'Area CT'                                                               , ; //XB_DESCENG
    'CYI'                                                                   } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYI002'                                                                , ; //XB_ALIAS
    '2'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    'CYI_FILIAL+CYI_CDCET'                                                  , ; //XB_DESCRI
    'CYI_FILIAL+CYI_CDCET'                                                  , ; //XB_DESCSPA
    'CYI_FILIAL+CYI_CDCET'                                                  , ; //XB_DESCENG
    ''                                                                      } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYI002'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    'Código'                                                                , ; //XB_DESCRI
    'Codigo'                                                                , ; //XB_DESCSPA
    'Code'                                                                  , ; //XB_DESCENG
    'CYI_CDCETR'                                                            } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYI002'                                                                , ; //XB_ALIAS
    '4'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '02'                                                                    , ; //XB_COLUNA
    'Descrição'                                                             , ; //XB_DESCRI
    'Descripcion'                                                           , ; //XB_DESCSPA
    'Description'                                                           , ; //XB_DESCENG
    'CYI_DSCETR'                                                            } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYI002'                                                                , ; //XB_ALIAS
    '5'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'CYI->CYI_CDCETR'                                                       } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CYI002'                                                                , ; //XB_ALIAS
    '6'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''                                                                      , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'ACDV317FTA()'                                                          } ) //XB_CONTEM

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSXB ) )

dbSelectArea( "SXB" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXB )

    If !Empty( aSXB[nI][1] )

        If !SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )

            If !( aSXB[nI][1] $ cAlias )
                cAlias += aSXB[nI][1] + "/"
                AutoGrLog( "Foi incluída a consulta padrão " + aSXB[nI][1] )
            EndIf

            RecLock( "SXB", .T. )

            For nJ := 1 To Len( aSXB[nI] )
                If !Empty( FieldName( FieldPos( aEstrut[nJ] ) ) )
                    FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
                EndIf
            Next nJ

            dbCommit()
            MsUnLock()

        Else

            //
            // Verifica todos os campos
            //
            For nJ := 1 To Len( aSXB[nI] )

                //
                // Se o campo estiver diferente da estrutura
                //
                If aEstrut[nJ] == SXB->( FieldName( nJ ) ) .AND. ;
                    !StrTran( AllToChar( SXB->( FieldGet( nJ ) ) ), " ", "" ) == ;
                     StrTran( AllToChar( aSXB[nI][nJ]            ), " ", "" )

                    cMsg := "A consulta padrão " + aSXB[nI][1] + " está com o " + SXB->( FieldName( nJ ) ) + ;
                    " com o conteúdo" + CRLF + ;
                    "[" + RTrim( AllToChar( SXB->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;
                    ", e este é diferente do conteúdo" + CRLF + ;
                    "[" + RTrim( AllToChar( aSXB[nI][nJ] ) ) + "]" + CRLF +;
                    "Deseja substituir ? "

                    If      lTodosSim
                        nOpcA := 1
                    ElseIf  lTodosNao
                        nOpcA := 2
                    Else
                        nOpcA := Aviso( "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS", cMsg, { "Sim", "Não", "Sim p/Todos", "Não p/Todos" }, 3, "Diferença de conteúdo - SXB" )
                        lTodosSim := ( nOpcA == 3 )
                        lTodosNao := ( nOpcA == 4 )

                        If lTodosSim
                            nOpcA := 1
                            lTodosSim := MsgNoYes( "Foi selecionada a opção de REALIZAR TODAS alterações no SXB e NÃO MOSTRAR mais a tela de aviso." + CRLF + "Confirma a ação [Sim p/Todos] ?" )
                        EndIf

                        If lTodosNao
                            nOpcA := 2
                            lTodosNao := MsgNoYes( "Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SXB que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso." + CRLF + "Confirma esta ação [Não p/Todos]?" )
                        EndIf

                    EndIf

                    If nOpcA == 1
                        RecLock( "SXB", .F. )
                        FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
                        dbCommit()
                        MsUnLock()

                            If !( aSXB[nI][1] $ cAlias )
                                cAlias += aSXB[nI][1] + "/"
                                AutoGrLog( "Foi alterada a consulta padrão " + aSXB[nI][1] )
                            EndIf

                    EndIf

                EndIf

            Next

        EndIf

    EndIf

    oProcess:IncRegua2( "Atualizando Consultas Padrões (SXB)..." )

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} EscEmpresa
Função genérica para escolha de Empresa, montada pelo SM0

@return aRet Vetor contendo as seleções feitas.
             Se não for marcada nenhuma o vetor volta vazio

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function EscEmpresa()

//---------------------------------------------
// Parâmetro  nTipo
// 1 - Monta com Todas Empresas/Filiais
// 2 - Monta só com Empresas
// 3 - Monta só com Filiais de uma Empresa
//
// Parâmetro  aMarcadas
// Vetor com Empresas/Filiais pré marcadas
//
// Parâmetro  cEmpSel
// Empresa que será usada para montar seleção
//---------------------------------------------
Local   aRet      := {}
Local   aSalvAmb  := GetArea()
Local   aSalvSM0  := {}
Local   aVetor    := {}
Local   cMascEmp  := "??"
Local   cVar      := ""
Local   lChk      := .F.
Local   lOk       := .F.
Local   lTeveMarc := .F.
Local   oNo       := LoadBitmap( GetResources(), "LBNO" )
Local   oOk       := LoadBitmap( GetResources(), "LBOK" )
Local   oDlg, oChkMar, oLbx, oMascEmp, oSay
Local   oButDMar, oButInv, oButMarc, oButOk, oButCanc

Local   aMarcadas := {}


If !MyOpenSm0(.F.)
	Return aRet
EndIf


dbSelectArea( "SM0" )
aSalvSM0 := SM0->( GetArea() )
dbSetOrder( 1 )
dbGoTop()

While !SM0->( EOF() )

	If aScan( aVetor, {|x| x[2] == SM0->M0_CODIGO} ) == 0
		aAdd(  aVetor, { aScan( aMarcadas, {|x| x[1] == SM0->M0_CODIGO .and. x[2] == SM0->M0_CODFIL} ) > 0, SM0->M0_CODIGO, SM0->M0_CODFIL, SM0->M0_NOME, SM0->M0_FILIAL } )
	EndIf

	dbSkip()
End

RestArea( aSalvSM0 )

Define MSDialog  oDlg Title "" From 0, 0 To 280, 395 Pixel

oDlg:cToolTip := "Tela para Múltiplas Seleções de Empresas/Filiais"

oDlg:cTitle   := "Selecione a(s) Empresa(s) para Atualização"

@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", "Empresa" Size 178, 095 Of oDlg Pixel
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt "Todos" Message "Marca / Desmarca"+ CRLF + "Todos" Size 40, 007 Pixel Of oDlg;
on Click MarcaTodos( lChk, @aVetor, oLbx )

// Marca/Desmarca por mascara
@ 113, 51 Say   oSay Prompt "Empresa" Size  40, 08 Of oDlg Pixel
@ 112, 80 MSGet oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message "Máscara Empresa ( ?? )"  Of oDlg
oSay:cToolTip := oMascEmp:cToolTip

@ 128, 10 Button oButInv    Prompt "&Inverter"  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Inverter Seleção" Of oDlg
oButInv:SetCss( CSSBOTAO )
@ 128, 50 Button oButMarc   Prompt "&Marcar"    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Marcar usando" + CRLF + "máscara ( ?? )"    Of oDlg
oButMarc:SetCss( CSSBOTAO )
@ 128, 80 Button oButDMar   Prompt "&Desmarcar" Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Desmarcar usando" + CRLF + "máscara ( ?? )" Of oDlg
oButDMar:SetCss( CSSBOTAO )
@ 112, 157  Button oButOk   Prompt "Processar"  Size 32, 12 Pixel Action (  RetSelecao( @aRet, aVetor ), oDlg:End()  ) ;
Message "Confirma a seleção e efetua" + CRLF + "o processamento" Of oDlg
oButOk:SetCss( CSSBOTAO )
@ 128, 157  Button oButCanc Prompt "Cancelar"   Size 32, 12 Pixel Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) ;
Message "Cancela o processamento" + CRLF + "e abandona a aplicação" Of oDlg
oButCanc:SetCss( CSSBOTAO )

Activate MSDialog  oDlg Center

RestArea( aSalvAmb )
dbSelectArea( "SM0" )
dbCloseArea()

Return  aRet


//--------------------------------------------------------------------
/*/{Protheus.doc} MarcaTodos
Função auxiliar para marcar/desmarcar todos os ítens do ListBox ativo

@param lMarca  Contéudo para marca .T./.F.
@param aVetor  Vetor do ListBox
@param oLbx    Objeto do ListBox

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function MarcaTodos( lMarca, aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := lMarca
Next nI

oLbx:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} InvSelecao
Função auxiliar para inverter a seleção do ListBox ativo

@param aVetor  Vetor do ListBox
@param oLbx    Objeto do ListBox

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function InvSelecao( aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := !aVetor[nI][1]
Next nI

oLbx:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} RetSelecao
Função auxiliar que monta o retorno com as seleções

@param aRet    Array que terá o retorno das seleções (é alterado internamente)
@param aVetor  Vetor do ListBox

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function RetSelecao( aRet, aVetor )
Local  nI    := 0

aRet := {}
For nI := 1 To Len( aVetor )
	If aVetor[nI][1]
		aAdd( aRet, { aVetor[nI][2] , aVetor[nI][3], aVetor[nI][2] +  aVetor[nI][3] } )
	EndIf
Next nI

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} MarcaMas
Função para marcar/desmarcar usando máscaras

@param oLbx     Objeto do ListBox
@param aVetor   Vetor do ListBox
@param cMascEmp Campo com a máscara (???)
@param lMarDes  Marca a ser atribuída .T./.F.

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function MarcaMas( oLbx, aVetor, cMascEmp, lMarDes )
Local cPos1 := SubStr( cMascEmp, 1, 1 )
Local cPos2 := SubStr( cMascEmp, 2, 1 )
Local nPos  := oLbx:nAt
Local nZ    := 0

For nZ := 1 To Len( aVetor )
	If cPos1 == "?" .or. SubStr( aVetor[nZ][2], 1, 1 ) == cPos1
		If cPos2 == "?" .or. SubStr( aVetor[nZ][2], 2, 1 ) == cPos2
			aVetor[nZ][1] := lMarDes
		EndIf
	EndIf
Next

oLbx:nAt := nPos
oLbx:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} VerTodos
Função auxiliar para verificar se estão todos marcados ou não

@param aVetor   Vetor do ListBox
@param lChk     Marca do CheckBox do marca todos (referncia)
@param oChkMar  Objeto de CheckBox do marca todos

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function VerTodos( aVetor, lChk, oChkMar )
Local lTTrue := .T.
Local nI     := 0

For nI := 1 To Len( aVetor )
	lTTrue := IIf( !aVetor[nI][1], .F., lTTrue )
Next nI

lChk := IIf( lTTrue, .T., .F. )
oChkMar:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} MyOpenSM0
Função de processamento abertura do SM0 modo exclusivo

@author TOTVS Protheus
@since  25/01/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function MyOpenSM0(lShared)

Local lOpen := .F.
Local nLoop := 0

For nLoop := 1 To 20
	dbUseArea( .T., , "SIGAMAT.EMP", "SM0", lShared, .F. )

	If !Empty( Select( "SM0" ) )
		lOpen := .T.
		dbSetIndex( "SIGAMAT.IND" )
		Exit
	EndIf

	Sleep( 500 )

Next nLoop

If !lOpen
	MsgStop( "Não foi possível a abertura da tabela " + ;
	IIf( lShared, "de empresas (SM0).", "de empresas (SM0) de forma exclusiva." ), "ATENÇÃO" )
EndIf

Return lOpen


//--------------------------------------------------------------------
/*/{Protheus.doc} LeLog
Função de leitura do LOG gerado com limitacao de string

@author TOTVS Protheus
@since  25/01/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function LeLog()
Local cRet  := ""
Local cFile := NomeAutoLog()
Local cAux  := ""

FT_FUSE( cFile )
FT_FGOTOP()

While !FT_FEOF()

	cAux := FT_FREADLN()

	If Len( cRet ) + Len( cAux ) < 1048000
		cRet += cAux + CRLF
	Else
		cRet += CRLF
		cRet += Replicate( "=" , 128 ) + CRLF
		cRet += "Tamanho de exibição maxima do LOG alcançado." + CRLF
		cRet += "LOG Completo no arquivo " + cFile + CRLF
		cRet += Replicate( "=" , 128 ) + CRLF
		Exit
	EndIf

	FT_FSKIP()
End

FT_FUSE()

Return cRet


/////////////////////////////////////////////////////////////////////////////
