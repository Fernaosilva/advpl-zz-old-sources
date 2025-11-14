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
/*/{Protheus.doc} UPTRA
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  28/04/2017
@obs    Gerado por COMPADIC - V.4.15.10.6 EFS / Upd. V.4.19.13 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function UPTR3( cEmpAmb, cFilAmb )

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
					MsgStop( "Atualização Realizada.", "UPTRA" )
				Else
					MsgStop( "Atualização não Realizada.", "UPTRA" )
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
			MsgStop( "Atualização não Realizada.", "UPTRA" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "UPTRA" )

	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  28/04/2017
@obs    Gerado por COMPADIC - V.4.15.10.6 EFS / Upd. V.4.19.13 EFS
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
			// Atualiza o dicionário SX3
			//------------------------------------
			FSAtuSX3()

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
/*/{Protheus.doc} FSAtuSX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  28/04/2017
@obs    Gerado por COMPADIC - V.4.15.10.6 EFS / Upd. V.4.19.13 EFS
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
// Campos Tabela NKH
//
aAdd( aSX3, { ;
	{ 'NKH'																	, .F. }, ;  //X3_ARQUIVO
	{ '01'																	, .F. }, ;  //X3_ORDEM
	{ 'NKH_FILIAL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Filial'																, .F. }, ;  //X3_TITULO
	{ 'Sucursal'															, .T. }, ;  //X3_TITSPA
	{ 'Branch'																, .T. }, ;  //X3_TITENG
	{ 'Filial'																, .F. }, ;  //X3_DESCRIC
	{ 'Sucursal'															, .T. }, ;  //X3_DESCSPA
	{ 'Branch'																, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '033'																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKH'																	, .F. }, ;  //X3_ARQUIVO
	{ '02'																	, .F. }, ;  //X3_ORDEM
	{ 'NKH_CODCTR'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Contrato'															, .F. }, ;  //X3_TITULO
	{ 'Contrato'															, .T. }, ;  //X3_TITSPA
	{ 'Contract'															, .T. }, ;  //X3_TITENG
	{ 'Codigo do Contrato'													, .F. }, ;  //X3_DESCRIC
	{ 'Código del contrato'													, .T. }, ;  //X3_DESCSPA
	{ 'Contract Code'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('NJR')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'NJR'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKH'																	, .F. }, ;  //X3_ARQUIVO
	{ '03'																	, .F. }, ;  //X3_ORDEM
	{ 'NKH_ITEM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 3																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Item'																, .F. }, ;  //X3_TITULO
	{ 'Ítem'																, .T. }, ;  //X3_TITSPA
	{ 'Item'																, .T. }, ;  //X3_TITENG
	{ 'Item da Previsao'													, .F. }, ;  //X3_DESCRIC
	{ 'Ítem de la previsión'												, .T. }, ;  //X3_DESCSPA
	{ 'Estimate Item'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKH'																	, .F. }, ;  //X3_ARQUIVO
	{ '04'																	, .F. }, ;  //X3_ORDEM
	{ 'NKH_CODIMP'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 3																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Cod. Imp.'															, .F. }, ;  //X3_TITULO
	{ 'Cod. Imp.'															, .T. }, ;  //X3_TITSPA
	{ 'Tax Code'															, .T. }, ;  //X3_TITENG
	{ 'Codigo do Imposto'													, .F. }, ;  //X3_DESCRIC
	{ 'Código del impuesto'													, .T. }, ;  //X3_DESCSPA
	{ 'Code of Tax'															, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKH'																	, .F. }, ;  //X3_ARQUIVO
	{ '05'																	, .F. }, ;  //X3_ORDEM
	{ 'NKH_DESIMP'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 20																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Des. Imp.'															, .F. }, ;  //X3_TITULO
	{ 'Des. Imp.'															, .T. }, ;  //X3_TITSPA
	{ 'Tax Descr.'															, .T. }, ;  //X3_TITENG
	{ '0'																	, .F. }, ;  //X3_DESCRIC
	{ '0'																	, .T. }, ;  //X3_DESCSPA
	{ '0'																	, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKH'																	, .F. }, ;  //X3_ARQUIVO
	{ '06'																	, .F. }, ;  //X3_ORDEM
	{ 'NKH_VLRBAS'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Val. Bas.'															, .F. }, ;  //X3_TITULO
	{ 'Val. Bas.'															, .T. }, ;  //X3_TITSPA
	{ 'Tax Base'															, .T. }, ;  //X3_TITENG
	{ 'Valor da Base do Imposto'											, .F. }, ;  //X3_DESCRIC
	{ 'Valor Base del Impuesto'												, .T. }, ;  //X3_DESCSPA
	{ 'Tax Base Value'														, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKH'																	, .F. }, ;  //X3_ARQUIVO
	{ '07'																	, .F. }, ;  //X3_ORDEM
	{ 'NKH_VLRALQ'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Val. Aliq.'															, .F. }, ;  //X3_TITULO
	{ 'Val. Alicuot'														, .T. }, ;  //X3_TITSPA
	{ 'Tax Rate'															, .T. }, ;  //X3_TITENG
	{ 'Valor da Aliquota do Impo'											, .F. }, ;  //X3_DESCRIC
	{ 'Valor Alícuota Impuesto'												, .T. }, ;  //X3_DESCSPA
	{ 'Tax Rate Value'														, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKH'																	, .F. }, ;  //X3_ARQUIVO
	{ '08'																	, .F. }, ;  //X3_ORDEM
	{ 'NKH_VLRIMP'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Val. Imp.'															, .F. }, ;  //X3_TITULO
	{ 'Val. Imp.'															, .T. }, ;  //X3_TITSPA
	{ 'Tax Value'															, .T. }, ;  //X3_TITENG
	{ 'Valor do Imposto'													, .F. }, ;  //X3_DESCRIC
	{ 'Valor del impusto'													, .T. }, ;  //X3_DESCSPA
	{ 'Tax Value'															, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NKI
//
aAdd( aSX3, { ;
	{ 'NKI'																	, .F. }, ;  //X3_ARQUIVO
	{ '01'																	, .F. }, ;  //X3_ORDEM
	{ 'NKI_FILIAL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Filial'																, .F. }, ;  //X3_TITULO
	{ 'Sucursal'															, .T. }, ;  //X3_TITSPA
	{ 'Branch'																, .T. }, ;  //X3_TITENG
	{ 'Filial'																, .F. }, ;  //X3_DESCRIC
	{ 'Sucursal'															, .T. }, ;  //X3_DESCSPA
	{ 'Branch'																, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(132) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '033'																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'S'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'S'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKI'																	, .F. }, ;  //X3_ARQUIVO
	{ '02'																	, .F. }, ;  //X3_ORDEM
	{ 'NKI_TIPAMO'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 3																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Tipo Amos.'															, .F. }, ;  //X3_TITULO
	{ 'Tipo Muestr.'														, .T. }, ;  //X3_TITSPA
	{ 'Sample Type'															, .T. }, ;  //X3_TITENG
	{ 'Tipo da Amostra'														, .F. }, ;  //X3_DESCRIC
	{ 'Tipo de muestra'														, .T. }, ;  //X3_DESCSPA
	{ 'Sample Type'															, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistChav('NKI',M->NKI_TIPAMO)"										, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(133) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'S'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'S'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKI'																	, .F. }, ;  //X3_ARQUIVO
	{ '03'																	, .F. }, ;  //X3_ORDEM
	{ 'NKI_DESCRI'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 25																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Descricao'															, .F. }, ;  //X3_TITULO
	{ 'Descripción'															, .T. }, ;  //X3_TITSPA
	{ 'Description'															, .T. }, ;  //X3_TITENG
	{ 'Descricao da Amostra'												, .F. }, ;  //X3_DESCRIC
	{ 'Descripción de muestra'												, .T. }, ;  //X3_DESCSPA
	{ 'Sample Description'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(133) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKI'																	, .F. }, ;  //X3_ARQUIVO
	{ '04'																	, .F. }, ;  //X3_ORDEM
	{ 'NKI_TIPREL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Tip. Rel'															, .F. }, ;  //X3_TITULO
	{ 'Tip. Rel'															, .T. }, ;  //X3_TITSPA
	{ 'Rel Type'															, .T. }, ;  //X3_TITENG
	{ 'Tipo da Relacao'														, .F. }, ;  //X3_DESCRIC
	{ 'Tipo de relación'													, .T. }, ;  //X3_DESCSPA
	{ 'Relationship Type'													, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ "Pertence('123')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(133) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '1=Não Possui;2=Lib.CTR;3=Contrato'									, .F. }, ;  //X3_CBOX
	{ '1=No tiene;2=Lib.CTR;3=Contrato'										, .T. }, ;  //X3_CBOXSPA
	{ '1=Does not have;2=Rel.CTR;3=Contract'								, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'S'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'S'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NKJ
//
aAdd( aSX3, { ;
	{ 'NKJ'																	, .F. }, ;  //X3_ARQUIVO
	{ '01'																	, .F. }, ;  //X3_ORDEM
	{ 'NKJ_FILIAL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Filial'																, .F. }, ;  //X3_TITULO
	{ 'Sucursal'															, .T. }, ;  //X3_TITSPA
	{ 'Branch'																, .T. }, ;  //X3_TITENG
	{ 'Filial'																, .F. }, ;  //X3_DESCRIC
	{ 'Sucursal'															, .T. }, ;  //X3_DESCSPA
	{ 'Branch'																, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '033'																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKJ'																	, .F. }, ;  //X3_ARQUIVO
	{ '02'																	, .F. }, ;  //X3_ORDEM
	{ 'NKJ_PAREC'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Id. Parecer'															, .F. }, ;  //X3_TITULO
	{ 'Id. Parecer'															, .T. }, ;  //X3_TITSPA
	{ 'Report Id'															, .T. }, ;  //X3_TITENG
	{ 'Identificação Parecer'												, .F. }, ;  //X3_DESCRIC
	{ 'Identificación parecer'												, .T. }, ;  //X3_DESCSPA
	{ 'Report Identification'												, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKJ'																	, .F. }, ;  //X3_ARQUIVO
	{ '03'																	, .F. }, ;  //X3_ORDEM
	{ 'NKJ_DESCRI'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 40																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Descrição'															, .F. }, ;  //X3_TITULO
	{ 'Descripción'															, .T. }, ;  //X3_TITSPA
	{ 'Descr'																, .T. }, ;  //X3_TITENG
	{ 'Descrição do Parecer'												, .F. }, ;  //X3_DESCRIC
	{ 'Descripción del parecer'												, .T. }, ;  //X3_DESCSPA
	{ 'Report Description'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKJ'																	, .F. }, ;  //X3_ARQUIVO
	{ '04'																	, .F. }, ;  //X3_ORDEM
	{ 'NKJ_NQAST'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Status NQA'															, .F. }, ;  //X3_TITULO
	{ 'Estatus NCA'															, .T. }, ;  //X3_TITSPA
	{ 'Status NQA'															, .T. }, ;  //X3_TITENG
	{ 'Status Nível Qual. Aceit.'											, .F. }, ;  //X3_DESCRIC
	{ 'Estatus nivel Cal. Acept.'											, .T. }, ;  //X3_DESCSPA
	{ 'Acceptance Qual Level Sta'											, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '1=Abaixo;2=Mínima;3=Padrão;4=Superior'								, .F. }, ;  //X3_CBOX
	{ '1=Abajo;2=Mínima;3=Estándar;4=Superior'								, .T. }, ;  //X3_CBOXSPA
	{ '1=Below;2=Minimum;3=Standard;4=Superior'								, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKJ'																	, .F. }, ;  //X3_ARQUIVO
	{ '05'																	, .F. }, ;  //X3_ORDEM
	{ 'NKJ_LIBQLD'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Liberado?'															, .F. }, ;  //X3_TITULO
	{ '¿Liberado?'															, .T. }, ;  //X3_TITSPA
	{ 'Released?'															, .T. }, ;  //X3_TITENG
	{ 'Liberado?'															, .F. }, ;  //X3_DESCRIC
	{ '¿Liberado?'															, .T. }, ;  //X3_DESCSPA
	{ 'Released?'															, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'V'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '1=Sim;2=Não'															, .F. }, ;  //X3_CBOX
	{ '1=Sí;2=No'															, .T. }, ;  //X3_CBOXSPA
	{ '1=Yes;2=No'															, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'S'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'S'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NKK
//
aAdd( aSX3, { ;
	{ 'NKK'																	, .F. }, ;  //X3_ARQUIVO
	{ '01'																	, .F. }, ;  //X3_ORDEM
	{ 'NKK_FILIAL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Filial'																, .F. }, ;  //X3_TITULO
	{ 'Sucursal'															, .T. }, ;  //X3_TITSPA
	{ 'Branch'																, .T. }, ;  //X3_TITENG
	{ 'Filial do Sistema'													, .F. }, ;  //X3_DESCRIC
	{ 'Sucursal del sistema'												, .T. }, ;  //X3_DESCSPA
	{ 'System Branch'														, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(132) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '033'																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKK'																	, .F. }, ;  //X3_ARQUIVO
	{ '02'																	, .F. }, ;  //X3_ORDEM
	{ 'NKK_OPOR'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Cod.OP/OR'															, .F. }, ;  //X3_TITULO
	{ 'Cód.OP/OR'															, .T. }, ;  //X3_TITSPA
	{ 'OP/OR Code'															, .T. }, ;  //X3_TITENG
	{ 'Código de OP/OR'														, .F. }, ;  //X3_DESCRIC
	{ 'Código de OP/OR'														, .T. }, ;  //X3_DESCSPA
	{ 'OP/OR Code'															, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKK'																	, .F. }, ;  //X3_ARQUIVO
	{ '03'																	, .F. }, ;  //X3_ORDEM
	{ 'NKK_ITOPOR'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Item OP/OR'															, .F. }, ;  //X3_TITULO
	{ 'Ítem OP/OR'															, .T. }, ;  //X3_TITSPA
	{ 'OP/OR Item'															, .T. }, ;  //X3_TITENG
	{ 'Item OP/OR Origem Lqdação'											, .F. }, ;  //X3_DESCRIC
	{ 'Ítem OP/OR Origen Liq.'												, .T. }, ;  //X3_DESCSPA
	{ 'Sett. Orig. OP/OR Item'												, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKK'																	, .F. }, ;  //X3_ARQUIVO
	{ '04'																	, .F. }, ;  //X3_ORDEM
	{ 'NKK_ITEM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 4																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Item'																, .F. }, ;  //X3_TITULO
	{ 'Ítem'																, .T. }, ;  //X3_TITSPA
	{ 'Item'																, .T. }, ;  //X3_TITENG
	{ 'Sequência Título Lqd'												, .F. }, ;  //X3_DESCRIC
	{ 'Secuencia título Liquid.'											, .T. }, ;  //X3_DESCSPA
	{ 'Sett. Bill Sequence'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKK'																	, .F. }, ;  //X3_ARQUIVO
	{ '05'																	, .F. }, ;  //X3_ORDEM
	{ 'NKK_CODROM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 10																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Romaneio'															, .F. }, ;  //X3_TITULO
	{ 'List.Embarq.'														, .T. }, ;  //X3_TITSPA
	{ 'Manif.'																, .T. }, ;  //X3_TITENG
	{ 'Romaneio Ref. Liquição'												, .F. }, ;  //X3_DESCRIC
	{ 'Lista Embarq. Ref. Liquid'											, .T. }, ;  //X3_DESCSPA
	{ 'Settlem. Ref. Manifest'												, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKK'																	, .F. }, ;  //X3_ARQUIVO
	{ '06'																	, .F. }, ;  //X3_ORDEM
	{ 'NKK_ITEROM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Item Rom.'															, .F. }, ;  //X3_TITULO
	{ 'Ítem List Em'														, .T. }, ;  //X3_TITSPA
	{ 'Manif Item'															, .T. }, ;  //X3_TITENG
	{ 'Item do Romaneio'													, .F. }, ;  //X3_DESCRIC
	{ 'Ítem de lista de embarque'											, .T. }, ;  //X3_DESCSPA
	{ 'Manifest Item'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKK'																	, .F. }, ;  //X3_ARQUIVO
	{ '07'																	, .F. }, ;  //X3_ORDEM
	{ 'NKK_VRLQDF'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vr.Fixad.Lqd'														, .F. }, ;  //X3_TITULO
	{ 'Val.Fijad.Li'														, .T. }, ;  //X3_TITSPA
	{ 'SettFixedVal'														, .T. }, ;  //X3_TITENG
	{ 'Vr.Fixado Liquidado'													, .F. }, ;  //X3_DESCRIC
	{ 'Val.Fijado liquidado'												, .T. }, ;  //X3_DESCSPA
	{ 'Settled Fixed Valiur'												, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKK'																	, .F. }, ;  //X3_ARQUIVO
	{ '08'																	, .F. }, ;  //X3_ORDEM
	{ 'NKK_FRELQD'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vr.Frete.Lqd'														, .F. }, ;  //X3_TITULO
	{ 'Val.Flete.Li'														, .T. }, ;  //X3_TITSPA
	{ 'Set.FrghtVal'														, .T. }, ;  //X3_TITENG
	{ 'Vr.Frete Liquidado'													, .F. }, ;  //X3_DESCRIC
	{ 'Val. Flete liquidado'												, .T. }, ;  //X3_DESCSPA
	{ 'Settled Freight Value'												, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKK'																	, .F. }, ;  //X3_ARQUIVO
	{ '09'																	, .F. }, ;  //X3_ORDEM
	{ 'NKK_SEGLQD'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vr.Segur.Lqd'														, .F. }, ;  //X3_TITULO
	{ 'Val.Seg.Liq.'														, .T. }, ;  //X3_TITSPA
	{ 'Sett.Ins.Val'														, .T. }, ;  //X3_TITENG
	{ 'Vr.Seguro Liquidado'													, .F. }, ;  //X3_DESCRIC
	{ 'Val. Seguro liquidado'												, .T. }, ;  //X3_DESCSPA
	{ 'Settled Insurance Value'												, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKK'																	, .F. }, ;  //X3_ARQUIVO
	{ '10'																	, .F. }, ;  //X3_ORDEM
	{ 'NKK_DSPLQD'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vr.Despe.Lqd'														, .F. }, ;  //X3_TITULO
	{ 'Val.Dism.Liq'														, .T. }, ;  //X3_TITSPA
	{ 'Set.Exp.Val.'														, .T. }, ;  //X3_TITENG
	{ 'Vr.Despesa Liquidado'												, .F. }, ;  //X3_DESCRIC
	{ 'Val. Disminución Liquidac'											, .T. }, ;  //X3_DESCSPA
	{ 'Settled Expense Value'												, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKK'																	, .F. }, ;  //X3_ARQUIVO
	{ '11'																	, .F. }, ;  //X3_ORDEM
	{ 'NKK_SLDTIT'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 16																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Sldo Título'															, .F. }, ;  //X3_TITULO
	{ 'Sald Título'															, .T. }, ;  //X3_TITSPA
	{ 'Bill Bal'															, .T. }, ;  //X3_TITENG
	{ 'Saldo do Título'														, .F. }, ;  //X3_DESCRIC
	{ 'Saldo del título'													, .T. }, ;  //X3_DESCSPA
	{ 'Bill Balance'														, .T. }, ;  //X3_DESCENG
	{ '@E 9,999,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKK'																	, .F. }, ;  //X3_ARQUIVO
	{ '12'																	, .F. }, ;  //X3_ORDEM
	{ 'NKK_SLDFIX'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 16																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Sldo Título'															, .F. }, ;  //X3_TITULO
	{ 'Sald.Título'															, .T. }, ;  //X3_TITSPA
	{ 'Bill Bal'															, .T. }, ;  //X3_TITENG
	{ 'Sld.Fixado Antes Lqd'												, .F. }, ;  //X3_DESCRIC
	{ 'Saldo fijado antes Liq.'												, .T. }, ;  //X3_DESCSPA
	{ 'Fixed Bal. Before Sett.'												, .T. }, ;  //X3_DESCENG
	{ '@E 9,999,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKK'																	, .F. }, ;  //X3_ARQUIVO
	{ '13'																	, .F. }, ;  //X3_ORDEM
	{ 'NKK_SLDFRE'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 16																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Sldo Frete'															, .F. }, ;  //X3_TITULO
	{ 'Sald. Flete'															, .T. }, ;  //X3_TITSPA
	{ 'Frght Bal'															, .T. }, ;  //X3_TITENG
	{ 'Sld.Frete Antes Lqd'													, .F. }, ;  //X3_DESCRIC
	{ 'Sald.Flete antes Liq.'												, .T. }, ;  //X3_DESCSPA
	{ 'Freight Bal. Before Sett.'											, .T. }, ;  //X3_DESCENG
	{ '@E 9,999,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKK'																	, .F. }, ;  //X3_ARQUIVO
	{ '14'																	, .F. }, ;  //X3_ORDEM
	{ 'NKK_SLDSEG'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 16																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Sldo Seguro'															, .F. }, ;  //X3_TITULO
	{ 'Saldo seguro'														, .T. }, ;  //X3_TITSPA
	{ 'Ins Bal'																, .T. }, ;  //X3_TITENG
	{ 'Sld.Seguro Antes Lqd'												, .F. }, ;  //X3_DESCRIC
	{ 'Sald.Seguro antes Liq.'												, .T. }, ;  //X3_DESCSPA
	{ 'Insur. Bal. Before Sett.'											, .T. }, ;  //X3_DESCENG
	{ '@E 9,999,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKK'																	, .F. }, ;  //X3_ARQUIVO
	{ '15'																	, .F. }, ;  //X3_ORDEM
	{ 'NKK_SLDDSP'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 16																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Sldo Despesa'														, .F. }, ;  //X3_TITULO
	{ 'Sald. Gastos'														, .T. }, ;  //X3_TITSPA
	{ 'Exp Bal'																, .T. }, ;  //X3_TITENG
	{ 'Sld.Despesa Antes Lqd'												, .F. }, ;  //X3_DESCRIC
	{ 'Sald.Gastos antes Liq.'												, .T. }, ;  //X3_DESCSPA
	{ 'Expense Bal. Before Settt'											, .T. }, ;  //X3_DESCENG
	{ '@E 9,999,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKK'																	, .F. }, ;  //X3_ARQUIVO
	{ '16'																	, .F. }, ;  //X3_ORDEM
	{ 'NKK_ACRESC'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 16																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Acréscimo'															, .F. }, ;  //X3_TITULO
	{ 'Aumento'																, .T. }, ;  //X3_TITSPA
	{ 'Increase'															, .T. }, ;  //X3_TITENG
	{ 'Vr.Acréscimo na Lqd'													, .F. }, ;  //X3_DESCRIC
	{ 'Val. Aumento en Liquidac.'											, .T. }, ;  //X3_DESCSPA
	{ 'Settlem. Increase Value'												, .T. }, ;  //X3_DESCENG
	{ '@E 9,999,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKK'																	, .F. }, ;  //X3_ARQUIVO
	{ '17'																	, .F. }, ;  //X3_ORDEM
	{ 'NKK_DECRES'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 16																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Decrescimo'															, .F. }, ;  //X3_TITULO
	{ 'Disminución'															, .T. }, ;  //X3_TITSPA
	{ 'Decrease'															, .T. }, ;  //X3_TITENG
	{ 'Vr.Decrescimo na Lqd'												, .F. }, ;  //X3_DESCRIC
	{ 'Val.Disminución Liquid.'												, .T. }, ;  //X3_DESCSPA
	{ 'Settlem. Decrease Value'												, .T. }, ;  //X3_DESCENG
	{ '@E 9,999,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKK'																	, .F. }, ;  //X3_ARQUIVO
	{ '18'																	, .F. }, ;  //X3_ORDEM
	{ 'NKK_TABORG'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 3																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Tb.Org.Tít'															, .F. }, ;  //X3_TITULO
	{ 'Tb.Orig.Tít'															, .T. }, ;  //X3_TITSPA
	{ 'Ori. Bill Tb'														, .T. }, ;  //X3_TITENG
	{ 'Tab.Origem Tít.NNC/NKC'												, .F. }, ;  //X3_DESCRIC
	{ 'Tab.Origen Tít.NNC/NKC'												, .T. }, ;  //X3_DESCSPA
	{ 'Origin Bill Tab. NNC/NKC'											, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKK'																	, .F. }, ;  //X3_ARQUIVO
	{ '19'																	, .F. }, ;  //X3_ORDEM
	{ 'NKK_CPOORG'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 200																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Cpo.Org.Tit'															, .F. }, ;  //X3_TITULO
	{ 'CPO.Org.Tít'															, .T. }, ;  //X3_TITSPA
	{ 'B Org Cpos'															, .T. }, ;  //X3_TITENG
	{ 'Cpos. Ref.Chv.Org.Tit'												, .F. }, ;  //X3_DESCRIC
	{ 'CPOS Ref.Clav.Org.Tít'												, .T. }, ;  //X3_DESCSPA
	{ 'Bill Org Key Ref Cpos'												, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(132) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKK'																	, .F. }, ;  //X3_ARQUIVO
	{ '20'																	, .F. }, ;  //X3_ORDEM
	{ 'NKK_CHVORG'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 50																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Chv.Org.Tít'															, .F. }, ;  //X3_TITULO
	{ 'Clav.Org.Tít'														, .T. }, ;  //X3_TITSPA
	{ 'Bill Org Key'														, .T. }, ;  //X3_TITENG
	{ 'Chv.Tab.Origem Título'												, .F. }, ;  //X3_DESCRIC
	{ 'Clav.Tab.Origen Título'												, .T. }, ;  //X3_DESCSPA
	{ 'Bill Origin Tab. Key'												, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKK'																	, .F. }, ;  //X3_ARQUIVO
	{ '21'																	, .F. }, ;  //X3_ORDEM
	{ 'NKK_TABLQD'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 3																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Tab.Título'															, .F. }, ;  //X3_TITULO
	{ 'Tab.Título'															, .T. }, ;  //X3_TITSPA
	{ 'Bill Tab.'															, .T. }, ;  //X3_TITENG
	{ 'Tab. do Título Liquidado'											, .F. }, ;  //X3_DESCRIC
	{ 'Tab. del título liquidado'											, .T. }, ;  //X3_DESCSPA
	{ 'Settled Bill Tab.'													, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKK'																	, .F. }, ;  //X3_ARQUIVO
	{ '22'																	, .F. }, ;  //X3_ORDEM
	{ 'NKK_CPOTIT'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 200																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Cpo. Titulo'															, .F. }, ;  //X3_TITULO
	{ 'CPO Título'															, .T. }, ;  //X3_TITSPA
	{ 'Bill Cpos'															, .T. }, ;  //X3_TITENG
	{ 'Cpos. Ref. Chv. Tit'													, .F. }, ;  //X3_DESCRIC
	{ 'CPO. Ref. Clav. Tít'													, .T. }, ;  //X3_DESCSPA
	{ 'Bill Key Ref Cpos'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(132) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKK'																	, .F. }, ;  //X3_ARQUIVO
	{ '23'																	, .F. }, ;  //X3_ORDEM
	{ 'NKK_CHVTIT'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 40																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Chv.Título'															, .F. }, ;  //X3_TITULO
	{ 'Clav.Título'															, .T. }, ;  //X3_TITSPA
	{ 'Bill Key'															, .T. }, ;  //X3_TITENG
	{ 'Chv Ref. 1o. Índice Tít.'											, .F. }, ;  //X3_DESCRIC
	{ 'Clav Ref. 1º Índice Tít.'											, .T. }, ;  //X3_DESCSPA
	{ '1st Bill Index Ref Key'												, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NKL
//
aAdd( aSX3, { ;
	{ 'NKL'																	, .F. }, ;  //X3_ARQUIVO
	{ '01'																	, .F. }, ;  //X3_ORDEM
	{ 'NKL_FILIAL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Filial'																, .F. }, ;  //X3_TITULO
	{ 'Sucursal'															, .T. }, ;  //X3_TITSPA
	{ 'Branch'																, .T. }, ;  //X3_TITENG
	{ 'Filial'																, .F. }, ;  //X3_DESCRIC
	{ 'Sucursal'															, .T. }, ;  //X3_DESCSPA
	{ 'Branch'																, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '033'																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKL'																	, .F. }, ;  //X3_ARQUIVO
	{ '02'																	, .F. }, ;  //X3_ORDEM
	{ 'NKL_TIPOMV'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Tipo Movimen'														, .F. }, ;  //X3_TITULO
	{ 'Tipo Movimie'														, .T. }, ;  //X3_TITSPA
	{ 'Trans Type'															, .T. }, ;  //X3_TITENG
	{ 'Tipo da Movimentação'												, .F. }, ;  //X3_DESCRIC
	{ 'Tipo de movimiento'													, .T. }, ;  //X3_DESCSPA
	{ 'Transaction Type'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistChav('NKL',M->NKL_TIPOMV)"										, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(183) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKL'																	, .F. }, ;  //X3_ARQUIVO
	{ '03'																	, .F. }, ;  //X3_ORDEM
	{ 'NKL_DESCRI'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 40																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Descrição'															, .F. }, ;  //X3_TITULO
	{ 'Descripción'															, .T. }, ;  //X3_TITSPA
	{ 'Description'															, .T. }, ;  //X3_TITENG
	{ 'Descricao do Tipo de Mov.'											, .F. }, ;  //X3_DESCRIC
	{ 'Descrip; del tipo de Movi'											, .T. }, ;  //X3_DESCSPA
	{ 'Trans Tp Description'												, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(183) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKL'																	, .F. }, ;  //X3_ARQUIVO
	{ '04'																	, .F. }, ;  //X3_ORDEM
	{ 'NKL_ATIVO'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Cad. Ativo?'															, .F. }, ;  //X3_TITULO
	{ '¿Reg.Activo?'														, .T. }, ;  //X3_TITSPA
	{ 'Active Reg?'															, .T. }, ;  //X3_TITENG
	{ 'Cadastro Ativo?'														, .F. }, ;  //X3_DESCRIC
	{ '¿Registro activo?'													, .T. }, ;  //X3_DESCSPA
	{ 'Active Register?'													, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ "Pertence('12')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "'1'"																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(159) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '1=Ativo;2=Inativo'													, .F. }, ;  //X3_CBOX
	{ '1=Activo;2=Inactivo'													, .T. }, ;  //X3_CBOXSPA
	{ '1=Active;2=Inactive'													, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NKM
//
aAdd( aSX3, { ;
	{ 'NKM'																	, .F. }, ;  //X3_ARQUIVO
	{ '01'																	, .F. }, ;  //X3_ORDEM
	{ 'NKM_FILIAL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Filial'																, .F. }, ;  //X3_TITULO
	{ 'Sucursal'															, .T. }, ;  //X3_TITSPA
	{ 'Branch'																, .T. }, ;  //X3_TITENG
	{ 'Filial'																, .F. }, ;  //X3_DESCRIC
	{ 'Sucursal'															, .T. }, ;  //X3_DESCSPA
	{ 'Branch'																, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '033'																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKM'																	, .F. }, ;  //X3_ARQUIVO
	{ '02'																	, .F. }, ;  //X3_ORDEM
	{ 'NKM_IDMOV'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 10																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'ID Moviment.'														, .F. }, ;  //X3_TITULO
	{ 'ID Movimient'														, .T. }, ;  //X3_TITSPA
	{ 'Trans ID'															, .T. }, ;  //X3_TITENG
	{ 'ID Movimentação'														, .F. }, ;  //X3_DESCRIC
	{ 'ID Movimiento'														, .T. }, ;  //X3_DESCSPA
	{ 'Transaction ID'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistChav('NKM',M->NKM_IDMOV)"										, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "GetSXENum('NKM','NKM_IDMOV')"										, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKM'																	, .F. }, ;  //X3_ARQUIVO
	{ '03'																	, .F. }, ;  //X3_ORDEM
	{ 'NKM_TIPOMV'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Tipo Movimen'														, .F. }, ;  //X3_TITULO
	{ 'Tipo Movimie'														, .T. }, ;  //X3_TITSPA
	{ 'Trans Tp'															, .T. }, ;  //X3_TITENG
	{ 'Tipo Movimentação'													, .F. }, ;  //X3_DESCRIC
	{ 'Tipo de movimiento'													, .T. }, ;  //X3_DESCSPA
	{ 'Transaction Type'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('NKL',M->NKM_TIPOMV)"										, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(159) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ 'S'																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKM'																	, .F. }, ;  //X3_ARQUIVO
	{ '04'																	, .F. }, ;  //X3_ORDEM
	{ 'NKM_DESTIP'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 40																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Desc. Tipo'															, .F. }, ;  //X3_TITULO
	{ 'Desc. Tipo'															, .T. }, ;  //X3_TITSPA
	{ 'Type Descr'															, .T. }, ;  //X3_TITENG
	{ 'Descricao do Tipo de Mov.'											, .F. }, ;  //X3_DESCRIC
	{ 'Descripción tipo de movim'											, .T. }, ;  //X3_DESCSPA
	{ 'Tran Tp Description'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "IF(!INCLUI,POSICIONE('NKL',1,XFILIAL('NKL')+FWFLDGET('NKM_TIPOMV'),'NKL_DESCRI'),' ')", .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'V'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ "POSICIONE('NKL',1,XFILIAL('NKL')+NKM->NKM_TIPOMV,'NKL_DESCRI')"		, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKM'																	, .F. }, ;  //X3_ARQUIVO
	{ '05'																	, .F. }, ;  //X3_ORDEM
	{ 'NKM_DATA'															, .F. }, ;  //X3_CAMPO
	{ 'D'																	, .F. }, ;  //X3_TIPO
	{ 8																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Dt. Inclusao'														, .F. }, ;  //X3_TITULO
	{ 'Fch. Inclus.'														, .T. }, ;  //X3_TITSPA
	{ 'Addition Tp'															, .T. }, ;  //X3_TITENG
	{ 'Data de Inclusão'													, .F. }, ;  //X3_DESCRIC
	{ 'Fecha de inclusión'													, .T. }, ;  //X3_DESCSPA
	{ 'Addition Date'														, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ 'dDataBase'															, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKM'																	, .F. }, ;  //X3_ARQUIVO
	{ '06'																	, .F. }, ;  //X3_ORDEM
	{ 'NKM_RESUMO'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 200																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Desc. Resum.'														, .F. }, ;  //X3_TITULO
	{ 'Desc. Resum.'														, .T. }, ;  //X3_TITSPA
	{ 'Summary Desc'														, .T. }, ;  //X3_TITENG
	{ 'Descricao Resumida da Mov'											, .F. }, ;  //X3_DESCRIC
	{ 'Descrip. Resumida Movim.'											, .T. }, ;  //X3_DESCSPA
	{ 'Trans Summarized Descript'											, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKM'																	, .F. }, ;  //X3_ARQUIVO
	{ '07'																	, .F. }, ;  //X3_ORDEM
	{ 'NKM_STATUS'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Status'																, .F. }, ;  //X3_TITULO
	{ 'Estatus'																, .T. }, ;  //X3_TITSPA
	{ 'Status'																, .T. }, ;  //X3_TITENG
	{ 'Status Movimentacao'													, .F. }, ;  //X3_DESCRIC
	{ 'Estatus Movimiento'													, .T. }, ;  //X3_DESCSPA
	{ 'Transaction Status'													, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ "Pertence('123')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "'1'"																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(159) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '1=Aberta;2=Encerrada;3=Cancelada'									, .F. }, ;  //X3_CBOX
	{ '1=Abierta;2=Finalizada;3=Anulada'									, .T. }, ;  //X3_CBOXSPA
	{ '1=Pending;2=Closed;3=Canceled'										, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NKN
//
aAdd( aSX3, { ;
	{ 'NKN'																	, .F. }, ;  //X3_ARQUIVO
	{ '01'																	, .F. }, ;  //X3_ORDEM
	{ 'NKN_FILIAL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Filial'																, .F. }, ;  //X3_TITULO
	{ 'Sucursal'															, .T. }, ;  //X3_TITSPA
	{ 'Branch'																, .T. }, ;  //X3_TITENG
	{ 'Filial do Sistema'													, .F. }, ;  //X3_DESCRIC
	{ 'Sucursal del sistema'												, .T. }, ;  //X3_DESCSPA
	{ 'System Branch'														, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '033'																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'S'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'S'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKN'																	, .F. }, ;  //X3_ARQUIVO
	{ '02'																	, .F. }, ;  //X3_ORDEM
	{ 'NKN_CODSIM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Código Sim.'															, .F. }, ;  //X3_TITULO
	{ 'Código Sim.'															, .T. }, ;  //X3_TITSPA
	{ 'Sim Code'															, .T. }, ;  //X3_TITENG
	{ 'Código da Simulação'													, .F. }, ;  //X3_DESCRIC
	{ 'Código del simulacro'												, .T. }, ;  //X3_DESCSPA
	{ 'Simulation Code'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistChav('NKN',M->NKN_CODSIM)"										, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "GetSXENum('NKN','NKN_CODSIM')"										, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'S'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'S'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKN'																	, .F. }, ;  //X3_ARQUIVO
	{ '03'																	, .F. }, ;  //X3_ORDEM
	{ 'NKN_DESSIM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 40																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Descrição'															, .F. }, ;  //X3_TITULO
	{ 'Descripción'															, .T. }, ;  //X3_TITSPA
	{ 'Description'															, .T. }, ;  //X3_TITENG
	{ 'Descrição Simulação'													, .F. }, ;  //X3_DESCRIC
	{ 'Descripción simulacro'												, .T. }, ;  //X3_DESCSPA
	{ 'Simulation Description'												, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKN'																	, .F. }, ;  //X3_ARQUIVO
	{ '04'																	, .F. }, ;  //X3_ORDEM
	{ 'NKN_CODPRO'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 15																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Cód. Produto'														, .F. }, ;  //X3_TITULO
	{ 'Cód. Product'														, .T. }, ;  //X3_TITSPA
	{ 'Prod Code'															, .T. }, ;  //X3_TITENG
	{ 'Código do Produto'													, .F. }, ;  //X3_DESCRIC
	{ 'Código del producto'													, .T. }, ;  //X3_DESCSPA
	{ 'Product Code'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'SB1'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ 'S'																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '030'																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'S'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'S'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKN'																	, .F. }, ;  //X3_ARQUIVO
	{ '05'																	, .F. }, ;  //X3_ORDEM
	{ 'NKN_DESPRO'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 30																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Des. Produto'														, .F. }, ;  //X3_TITULO
	{ 'Des. Product'														, .T. }, ;  //X3_TITSPA
	{ 'Prod Desc'															, .T. }, ;  //X3_TITENG
	{ 'Descrição do Produto'												, .F. }, ;  //X3_DESCRIC
	{ 'Descripción del producto'											, .T. }, ;  //X3_DESCSPA
	{ 'Product Description'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "If (Inclui,' ',Posicione('SB1',1,xFilial('SB1')+NKN->NKN_CODPRO,'B1_DESC'))", .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'V'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ "Posicione('SB1',1,xFilial('SB1')+NKN->NKN_CODPRO,'B1_DESC')"			, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKN'																	, .F. }, ;  //X3_ARQUIVO
	{ '06'																	, .F. }, ;  //X3_ORDEM
	{ 'NKN_UM1PRO'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Unid.Medida'															, .F. }, ;  //X3_TITULO
	{ 'Unid.Medida'															, .T. }, ;  //X3_TITSPA
	{ 'Meas Unit'															, .T. }, ;  //X3_TITENG
	{ 'Unidade Medida Produto'												, .F. }, ;  //X3_DESCRIC
	{ 'Unidad medida producto'												, .T. }, ;  //X3_DESCSPA
	{ 'Product Measuring Unit'												, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('SAH')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'SAH'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKN'																	, .F. }, ;  //X3_ARQUIVO
	{ '07'																	, .F. }, ;  //X3_ORDEM
	{ 'NKN_UM1PRE'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Und.Med.Pre.'														, .F. }, ;  //X3_TITULO
	{ 'Und.Med.Pre.'														, .T. }, ;  //X3_TITSPA
	{ 'Price MeasUn'														, .T. }, ;  //X3_TITENG
	{ 'Unidade Medida Preço'												, .F. }, ;  //X3_DESCRIC
	{ 'Unidad medida precio'												, .T. }, ;  //X3_DESCSPA
	{ 'Price Measuring Unit'												, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('SAH')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'SAH'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKN'																	, .F. }, ;  //X3_ARQUIVO
	{ '08'																	, .F. }, ;  //X3_ORDEM
	{ 'NKN_QTDSIM'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 12																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Quantidade'															, .F. }, ;  //X3_TITULO
	{ 'Cantidad'															, .T. }, ;  //X3_TITSPA
	{ 'Quantity'															, .T. }, ;  //X3_TITENG
	{ 'Quantidade da Simulação'												, .F. }, ;  //X3_DESCRIC
	{ 'Cantidad de simulacro'												, .T. }, ;  //X3_DESCSPA
	{ 'Simulation Quantity'													, .T. }, ;  //X3_DESCENG
	{ '@E 999,999,999.99'													, .F. }, ;  //X3_PICTURE
	{ 'Positivo()'															, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKN'																	, .F. }, ;  //X3_ARQUIVO
	{ '09'																	, .F. }, ;  //X3_ORDEM
	{ 'NKN_DATINI'															, .F. }, ;  //X3_CAMPO
	{ 'D'																	, .F. }, ;  //X3_TIPO
	{ 8																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Entrega Ini.'														, .F. }, ;  //X3_TITULO
	{ 'Entrega Ini.'														, .T. }, ;  //X3_TITSPA
	{ 'Srt Deliv'															, .T. }, ;  //X3_TITENG
	{ 'Data Inicial Entrega'												, .F. }, ;  //X3_DESCRIC
	{ 'Fecha inicial entrega'												, .T. }, ;  //X3_DESCSPA
	{ 'Start Delivery Date'													, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKN'																	, .F. }, ;  //X3_ARQUIVO
	{ '10'																	, .F. }, ;  //X3_ORDEM
	{ 'NKN_DATFIM'															, .F. }, ;  //X3_CAMPO
	{ 'D'																	, .F. }, ;  //X3_TIPO
	{ 8																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Entrega Fim'															, .F. }, ;  //X3_TITULO
	{ 'Entrega Fina'														, .T. }, ;  //X3_TITSPA
	{ 'End Deliv'															, .T. }, ;  //X3_TITENG
	{ 'Data Entrega Final'													, .F. }, ;  //X3_DESCRIC
	{ 'Fecha entrega final'													, .T. }, ;  //X3_DESCSPA
	{ 'End Delivery Date'													, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKN'																	, .F. }, ;  //X3_ARQUIVO
	{ '11'																	, .F. }, ;  //X3_ORDEM
	{ 'NKN_MOEDA'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Moeda'																, .F. }, ;  //X3_TITULO
	{ 'Moneda'																, .T. }, ;  //X3_TITSPA
	{ 'Currency'															, .T. }, ;  //X3_TITENG
	{ 'Código da Moeda'														, .F. }, ;  //X3_DESCRIC
	{ 'Código de la moneda'													, .T. }, ;  //X3_DESCSPA
	{ 'Currency Code'														, .T. }, ;  //X3_DESCENG
	{ '@E 99'																, .F. }, ;  //X3_PICTURE
	{ 'OGX010Moed(M->NKN_MOEDA)'											, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ '1'																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKN'																	, .F. }, ;  //X3_ARQUIVO
	{ '12'																	, .F. }, ;  //X3_ORDEM
	{ 'NKN_TIPSIM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Tipo Sim.'															, .F. }, ;  //X3_TITULO
	{ 'Tipo Sim.'															, .T. }, ;  //X3_TITSPA
	{ 'Sim Type'															, .T. }, ;  //X3_TITENG
	{ 'Tipo da Simulação'													, .F. }, ;  //X3_DESCRIC
	{ 'Tipo de simulacro'													, .T. }, ;  //X3_DESCSPA
	{ 'Simulation Type'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "Pertence('12')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '1=Compra;2=Venda'													, .F. }, ;  //X3_CBOX
	{ '1=Compra;2=Venta'													, .T. }, ;  //X3_CBOXSPA
	{ '1=Pruchase;2=Sale'													, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKN'																	, .F. }, ;  //X3_ARQUIVO
	{ '13'																	, .F. }, ;  //X3_ORDEM
	{ 'NKN_UNCUM1'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 6																		, .F. }, ;  //X3_DECIMAL
	{ 'Un.Calc.UM1'															, .F. }, ;  //X3_TITULO
	{ 'Un.Cálc.UM1'															, .T. }, ;  //X3_TITSPA
	{ 'Un.Calc.UM1'															, .T. }, ;  //X3_TITENG
	{ 'Vr. Un. Calc. Um1'													, .F. }, ;  //X3_DESCRIC
	{ 'Vr. Un. Cálc. Um1'													, .T. }, ;  //X3_DESCSPA
	{ 'Un. Vl. Calc. Um1'													, .T. }, ;  //X3_DESCENG
	{ '@E 9,999,999.999999'													, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKN'																	, .F. }, ;  //X3_ARQUIVO
	{ '15'																	, .F. }, ;  //X3_ORDEM
	{ 'NKN_UNCUMP'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 6																		, .F. }, ;  //X3_DECIMAL
	{ 'Un.Calc.UMP'															, .F. }, ;  //X3_TITULO
	{ 'Un.Cálc.UMP'															, .T. }, ;  //X3_TITSPA
	{ 'Un.Calc.UMP'															, .T. }, ;  //X3_TITENG
	{ 'Vr.Un. Calc. Um Preço'												, .F. }, ;  //X3_DESCRIC
	{ 'Vr.Un. Cálc. Um Precio'												, .T. }, ;  //X3_DESCSPA
	{ 'Un.Vl.Calc. Price'													, .T. }, ;  //X3_DESCENG
	{ '@E 9,999,999.999999'													, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKN'																	, .F. }, ;  //X3_ARQUIVO
	{ '17'																	, .F. }, ;  //X3_ORDEM
	{ 'NKN_TOCUM1'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 6																		, .F. }, ;  //X3_DECIMAL
	{ 'Tot.Cal.UM1'															, .F. }, ;  //X3_TITULO
	{ 'Tot.Cál.UM1'															, .T. }, ;  //X3_TITSPA
	{ 'Tot.Cal.UM1'															, .T. }, ;  //X3_TITENG
	{ 'Total Calc.Um1'														, .F. }, ;  //X3_DESCRIC
	{ 'Total Cálc.Um1'														, .T. }, ;  //X3_DESCSPA
	{ 'Total Calc.Um1'														, .T. }, ;  //X3_DESCENG
	{ '@E 9,999,999.999999'													, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKN'																	, .F. }, ;  //X3_ARQUIVO
	{ '19'																	, .F. }, ;  //X3_ORDEM
	{ 'NKN_UNPUM1'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 6																		, .F. }, ;  //X3_DECIMAL
	{ 'Un.Prop.UM1'															, .F. }, ;  //X3_TITULO
	{ 'Un.Prop.UM1'															, .T. }, ;  //X3_TITSPA
	{ 'Un.Prop.UM1'															, .T. }, ;  //X3_TITENG
	{ 'Vr. Un. Proposto UM1'												, .F. }, ;  //X3_DESCRIC
	{ 'Vr. Un. Propuesto UM1'												, .T. }, ;  //X3_DESCSPA
	{ 'Un.Vl. Proposed UM1'													, .T. }, ;  //X3_DESCENG
	{ '@E 9,999,999.999999'													, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKN'																	, .F. }, ;  //X3_ARQUIVO
	{ '21'																	, .F. }, ;  //X3_ORDEM
	{ 'NKN_UNPUMP'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 6																		, .F. }, ;  //X3_DECIMAL
	{ 'Un.Prop.UMP'															, .F. }, ;  //X3_TITULO
	{ 'Un.Prop.UMP'															, .T. }, ;  //X3_TITSPA
	{ 'UMP Prop Un'															, .T. }, ;  //X3_TITENG
	{ 'Vr.Un. Prop. Um Preço'												, .F. }, ;  //X3_DESCRIC
	{ 'Vr.Un. Prop. Um Precio'												, .T. }, ;  //X3_DESCSPA
	{ 'Price Prop Un Value'													, .T. }, ;  //X3_DESCENG
	{ '@E 9,999,999.999999'													, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKN'																	, .F. }, ;  //X3_ARQUIVO
	{ '22'																	, .F. }, ;  //X3_ORDEM
	{ 'NKN_TOPUM1'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 6																		, .F. }, ;  //X3_DECIMAL
	{ 'Tot.Prop.UM1'														, .F. }, ;  //X3_TITULO
	{ 'Tot.Prop.UM1'														, .T. }, ;  //X3_TITSPA
	{ 'Tot.Prop.UM1'														, .T. }, ;  //X3_TITENG
	{ 'Total Prop.Um1'														, .F. }, ;  //X3_DESCRIC
	{ 'Total Prop.Um1'														, .T. }, ;  //X3_DESCSPA
	{ 'Total Prop.Um1'														, .T. }, ;  //X3_DESCENG
	{ '@E 9,999,999.999999'													, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NKO
//
aAdd( aSX3, { ;
	{ 'NKO'																	, .F. }, ;  //X3_ARQUIVO
	{ '01'																	, .F. }, ;  //X3_ORDEM
	{ 'NKO_FILIAL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Filial'																, .F. }, ;  //X3_TITULO
	{ 'Sucursal'															, .T. }, ;  //X3_TITSPA
	{ 'Branch'																, .T. }, ;  //X3_TITENG
	{ 'Filial'																, .F. }, ;  //X3_DESCRIC
	{ 'Sucursal'															, .T. }, ;  //X3_DESCSPA
	{ 'Branch'																, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '033'																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKO'																	, .F. }, ;  //X3_ARQUIVO
	{ '02'																	, .F. }, ;  //X3_ORDEM
	{ 'NKO_TRCNUM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Codigo'																, .F. }, ;  //X3_TITULO
	{ 'Código'																, .T. }, ;  //X3_TITSPA
	{ 'Code'																, .T. }, ;  //X3_TITENG
	{ 'Codigo da Troca'														, .F. }, ;  //X3_DESCRIC
	{ 'Código del cambio'													, .T. }, ;  //X3_DESCSPA
	{ 'Exchange Code'														, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ "NaoVazio().And.ExistChav('NKT')"										, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(159) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKO'																	, .F. }, ;  //X3_ARQUIVO
	{ '03'																	, .F. }, ;  //X3_ORDEM
	{ 'NKO_ITEM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Item'																, .F. }, ;  //X3_TITULO
	{ 'Ítem'																, .T. }, ;  //X3_TITSPA
	{ 'Item'																, .T. }, ;  //X3_TITENG
	{ 'Item da Troca'														, .F. }, ;  //X3_DESCRIC
	{ 'Ítem del cambio'														, .T. }, ;  //X3_DESCSPA
	{ 'Exchange Item'														, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(159) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKO'																	, .F. }, ;  //X3_ARQUIVO
	{ '04'																	, .F. }, ;  //X3_ORDEM
	{ 'NKO_CODPRO'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 15																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Produto'																, .F. }, ;  //X3_TITULO
	{ 'Producto'															, .T. }, ;  //X3_TITSPA
	{ 'Product'																, .T. }, ;  //X3_TITENG
	{ 'Código do Produto'													, .F. }, ;  //X3_DESCRIC
	{ 'Código del producto'													, .T. }, ;  //X3_DESCSPA
	{ 'Product Code'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "A093Prod().And.ExistCpo('SB1') .And. FOG300VLD4()"					, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'SB1'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(159) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKO'																	, .F. }, ;  //X3_ARQUIVO
	{ '05'																	, .F. }, ;  //X3_ORDEM
	{ 'NKO_DESPRO'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 30																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Descrição'															, .F. }, ;  //X3_TITULO
	{ 'Descripción'															, .T. }, ;  //X3_TITSPA
	{ 'Description'															, .T. }, ;  //X3_TITENG
	{ 'Descriçao do Produto'												, .F. }, ;  //X3_DESCRIC
	{ 'Descripción del producto'											, .T. }, ;  //X3_DESCSPA
	{ 'Product Description'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "If (Inclui,' ',Posicione('SB1',1,xFilial('SB1')+NKO->NKO_CODPRO,'B1_DESC'))", .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'V'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ "Posicione('SB1',1,xFilial('SB1')+NKO->NKO_CODPRO,'B1_DESC')"			, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKO'																	, .F. }, ;  //X3_ARQUIVO
	{ '06'																	, .F. }, ;  //X3_ORDEM
	{ 'NKO_UM'																, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'UM'																	, .F. }, ;  //X3_TITULO
	{ 'UM'																	, .T. }, ;  //X3_TITSPA
	{ 'UM'																	, .T. }, ;  //X3_TITENG
	{ 'Unidade'																, .F. }, ;  //X3_DESCRIC
	{ 'Unidad'																, .T. }, ;  //X3_DESCSPA
	{ 'Unit'																, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(159) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKO'																	, .F. }, ;  //X3_ARQUIVO
	{ '07'																	, .F. }, ;  //X3_ORDEM
	{ 'NKO_QUANT'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 9																		, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Quantidade'															, .F. }, ;  //X3_TITULO
	{ 'Cantidad'															, .T. }, ;  //X3_TITSPA
	{ 'Quantity'															, .T. }, ;  //X3_TITENG
	{ 'Quantidade Contrata'													, .F. }, ;  //X3_DESCRIC
	{ 'Cantidad contrata'													, .T. }, ;  //X3_DESCSPA
	{ 'Contract Quantity'													, .T. }, ;  //X3_DESCENG
	{ '@E 999,999.99'														, .F. }, ;  //X3_PICTURE
	{ 'POSITIVO()'															, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(159) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKO'																	, .F. }, ;  //X3_ARQUIVO
	{ '08'																	, .F. }, ;  //X3_ORDEM
	{ 'NKO_PARIUM'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 8																		, .F. }, ;  //X3_TAMANHO
	{ 4																		, .F. }, ;  //X3_DECIMAL
	{ 'Parid. em Um'														, .F. }, ;  //X3_TITULO
	{ 'Parid. en UM'														, .T. }, ;  //X3_TITSPA
	{ 'Parity in UM'														, .T. }, ;  //X3_TITENG
	{ 'Paridade em UM'														, .F. }, ;  //X3_DESCRIC
	{ 'Paridad en UM'														, .T. }, ;  //X3_DESCSPA
	{ 'Parity in UM'														, .T. }, ;  //X3_DESCENG
	{ '@E 999.9999'															, .F. }, ;  //X3_PICTURE
	{ 'POSITIVO()'															, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ "M->NKT_TPPARD == '2'"												, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKO'																	, .F. }, ;  //X3_ARQUIVO
	{ '09'																	, .F. }, ;  //X3_ORDEM
	{ 'NKO_PRCVEN'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Preço Venda'															, .F. }, ;  //X3_TITULO
	{ 'Precio venta'														, .T. }, ;  //X3_TITSPA
	{ 'Sales Price'															, .T. }, ;  //X3_TITENG
	{ 'Preço de Venda'														, .F. }, ;  //X3_DESCRIC
	{ 'Precio de venta'														, .T. }, ;  //X3_DESCSPA
	{ 'Sales Price'															, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ 'POSITIVO()'															, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(159) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKO'																	, .F. }, ;  //X3_ARQUIVO
	{ '10'																	, .F. }, ;  //X3_ORDEM
	{ 'NKO_TOTAL'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 12																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Total'																, .F. }, ;  //X3_TITULO
	{ 'Total'																, .T. }, ;  //X3_TITSPA
	{ 'Total'																, .T. }, ;  //X3_TITENG
	{ 'Total de Venda'														, .F. }, ;  //X3_DESCRIC
	{ 'Total de venta'														, .T. }, ;  //X3_DESCSPA
	{ 'Sales Total'															, .T. }, ;  //X3_DESCENG
	{ '@E 999,999,999.99'													, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(159) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKO'																	, .F. }, ;  //X3_ARQUIVO
	{ '11'																	, .F. }, ;  //X3_ORDEM
	{ 'NKO_IDXPAR'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 11																	, .F. }, ;  //X3_TAMANHO
	{ 4																		, .F. }, ;  //X3_DECIMAL
	{ 'Ind.Paridade'														, .F. }, ;  //X3_TITULO
	{ 'Índ.Paridad'															, .T. }, ;  //X3_TITSPA
	{ 'Parity Index'														, .T. }, ;  //X3_TITENG
	{ 'Indice de Paridade'													, .F. }, ;  //X3_DESCRIC
	{ 'Índice de paridad'													, .T. }, ;  //X3_DESCSPA
	{ 'Parity Index'														, .T. }, ;  //X3_DESCENG
	{ '@E 999,999.9999'														, .F. }, ;  //X3_PICTURE
	{ 'POSITIVO()'															, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(191) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKO'																	, .F. }, ;  //X3_ARQUIVO
	{ '12'																	, .F. }, ;  //X3_ORDEM
	{ 'NKO_QTTRC'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 12																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Qtdade [OM]'															, .F. }, ;  //X3_TITULO
	{ 'Ctdad [OM]'															, .T. }, ;  //X3_TITSPA
	{ 'Qty [OM]'															, .T. }, ;  //X3_TITENG
	{ 'Qt.Receber Troca em OM.'												, .F. }, ;  //X3_DESCRIC
	{ 'Ct.Recibir cambio en OM.'											, .T. }, ;  //X3_DESCSPA
	{ 'Qty Rec Exch in IOM'													, .T. }, ;  //X3_DESCENG
	{ '@E 999,999,999.99'													, .F. }, ;  //X3_PICTURE
	{ 'POSITIVO()'															, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(159) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKO'																	, .F. }, ;  //X3_ARQUIVO
	{ '13'																	, .F. }, ;  //X3_ORDEM
	{ 'NKO_TES'																, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 3																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'TES'																	, .F. }, ;  //X3_TITULO
	{ 'TES'																	, .T. }, ;  //X3_TITSPA
	{ 'TIO'																	, .T. }, ;  //X3_TITENG
	{ 'Tp. Entrada/Saida'													, .F. }, ;  //X3_DESCRIC
	{ 'Tp. Entrada/Salida'													, .T. }, ;  //X3_DESCSPA
	{ 'Inflow/Outflow Tp'													, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('SF4')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'SF4'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(143) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKO'																	, .F. }, ;  //X3_ARQUIVO
	{ '14'																	, .F. }, ;  //X3_ORDEM
	{ 'NKO_LOCAL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Armazem'																, .F. }, ;  //X3_TITULO
	{ 'Almacén'																, .T. }, ;  //X3_TITSPA
	{ 'Warehouse'															, .T. }, ;  //X3_TITENG
	{ 'Armazem'																, .F. }, ;  //X3_DESCRIC
	{ 'Almacén'																, .T. }, ;  //X3_DESCSPA
	{ 'Warehouse'															, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('NNR')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'NNR'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKO'																	, .F. }, ;  //X3_ARQUIVO
	{ '15'																	, .F. }, ;  //X3_ORDEM
	{ 'NKO_CULTRA'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 10																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Cultura'																, .F. }, ;  //X3_TITULO
	{ 'Cultura'																, .T. }, ;  //X3_TITSPA
	{ 'Culture'																, .T. }, ;  //X3_TITENG
	{ 'Cultura'																, .F. }, ;  //X3_DESCRIC
	{ 'Cultura'																, .T. }, ;  //X3_DESCSPA
	{ 'Culture'																, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('NP3',M->NKO_CULTRA,1) .and. fOg300SeOK('NKO_CULTRA') .OR. Vazio()", .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'NP3'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKO'																	, .F. }, ;  //X3_ARQUIVO
	{ '16'																	, .F. }, ;  //X3_ORDEM
	{ 'NKO_CTVAR'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 10																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Cultivar'															, .F. }, ;  //X3_TITULO
	{ 'Cultivar'															, .T. }, ;  //X3_TITSPA
	{ 'Cultivate'															, .T. }, ;  //X3_TITENG
	{ 'Cultivar'															, .F. }, ;  //X3_DESCRIC
	{ 'Cultivar'															, .T. }, ;  //X3_DESCSPA
	{ 'Cultivate'															, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('NP4',M->NKO_CTVAR,1)"										, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'NP4'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKO'																	, .F. }, ;  //X3_ARQUIVO
	{ '17'																	, .F. }, ;  //X3_ORDEM
	{ 'NKO_CATEG'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Categoria'															, .F. }, ;  //X3_TITULO
	{ 'Categoría'															, .T. }, ;  //X3_TITSPA
	{ 'Category'															, .T. }, ;  //X3_TITENG
	{ 'Categoria'															, .F. }, ;  //X3_DESCRIC
	{ 'Categoría'															, .T. }, ;  //X3_DESCSPA
	{ 'Category'															, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('SX5','K1'+M->NKO_CATEG,1)"									, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'K1'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKO'																	, .F. }, ;  //X3_ARQUIVO
	{ '18'																	, .F. }, ;  //X3_ORDEM
	{ 'NKO_PENE'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 4																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Peneira'																, .F. }, ;  //X3_TITULO
	{ 'Tamiz'																, .T. }, ;  //X3_TITSPA
	{ 'Sieve'																, .T. }, ;  //X3_TITENG
	{ 'Peneira'																, .F. }, ;  //X3_DESCRIC
	{ 'Tamiz'																, .T. }, ;  //X3_DESCSPA
	{ 'Sieve'																, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('NP7',M->NKO_PENE,1)"										, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'NP7'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKO'																	, .F. }, ;  //X3_ARQUIVO
	{ '19'																	, .F. }, ;  //X3_ORDEM
	{ 'NKO_VRPAUT'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 16																	, .F. }, ;  //X3_TAMANHO
	{ 6																		, .F. }, ;  //X3_DECIMAL
	{ 'Vr.Pauta Un.'														, .F. }, ;  //X3_TITULO
	{ 'Vl.Tarifa Un'														, .T. }, ;  //X3_TITSPA
	{ 'Un Sched Vr'															, .T. }, ;  //X3_TITENG
	{ 'Vr. de pauta Un. do Item'											, .F. }, ;  //X3_DESCRIC
	{ 'Vl. de Tarifa Un del Ítem'											, .T. }, ;  //X3_DESCSPA
	{ 'Item Un. Schedule Vr'												, .T. }, ;  //X3_DESCENG
	{ '@E 999,999,999.999999'												, .F. }, ;  //X3_PICTURE
	{ 'POSITIVO()'															, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(159) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKO'																	, .F. }, ;  //X3_ARQUIVO
	{ '20'																	, .F. }, ;  //X3_ORDEM
	{ 'NKO_VVNDTB'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vr. tabela'															, .F. }, ;  //X3_TITULO
	{ 'Vl. Tabla'															, .T. }, ;  //X3_TITSPA
	{ 'Table Vr'															, .T. }, ;  //X3_TITENG
	{ 'Vr. de Venda na Tabela'												, .F. }, ;  //X3_DESCRIC
	{ 'Vl. de Venta en la tabla'											, .T. }, ;  //X3_DESCSPA
	{ 'Table Sales Var.'													, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ 'POSITIVO()'															, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NKP
//
aAdd( aSX3, { ;
	{ 'NKP'																	, .F. }, ;  //X3_ARQUIVO
	{ '01'																	, .F. }, ;  //X3_ORDEM
	{ 'NKP_FILIAL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Filial'																, .F. }, ;  //X3_TITULO
	{ 'Sucursal'															, .T. }, ;  //X3_TITSPA
	{ 'Branch'																, .T. }, ;  //X3_TITENG
	{ 'Filial'																, .F. }, ;  //X3_DESCRIC
	{ 'Sucursal'															, .T. }, ;  //X3_DESCSPA
	{ 'Branch'																, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '033'																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKP'																	, .F. }, ;  //X3_ARQUIVO
	{ '02'																	, .F. }, ;  //X3_ORDEM
	{ 'NKP_CODTSE'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 4																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Tab.Servico'															, .F. }, ;  //X3_TITULO
	{ 'Tab.Servicio'														, .T. }, ;  //X3_TITSPA
	{ 'Service Tabl'														, .T. }, ;  //X3_TITENG
	{ 'Codigo da Tabela de Servi'											, .F. }, ;  //X3_DESCRIC
	{ 'Codigo de Tabla Servicio'											, .T. }, ;  //X3_DESCSPA
	{ 'Serv Table Code'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistChav('NKP',M->NKP_CODTSE)"										, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(159) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKP'																	, .F. }, ;  //X3_ARQUIVO
	{ '03'																	, .F. }, ;  //X3_ORDEM
	{ 'NKP_DESTSE'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 40																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Descrição'															, .F. }, ;  //X3_TITULO
	{ 'Descripcion'															, .T. }, ;  //X3_TITSPA
	{ 'Description'															, .T. }, ;  //X3_TITENG
	{ 'Descricao da Tabela de Se'											, .F. }, ;  //X3_DESCRIC
	{ 'Descripcion de Tabla Se'												, .T. }, ;  //X3_DESCSPA
	{ 'Series Table Description'											, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKP'																	, .F. }, ;  //X3_ARQUIVO
	{ '04'																	, .F. }, ;  //X3_ORDEM
	{ 'NKP_DATINI'															, .F. }, ;  //X3_CAMPO
	{ 'D'																	, .F. }, ;  //X3_TIPO
	{ 8																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Dt Inicial'															, .F. }, ;  //X3_TITULO
	{ 'Fch. Inicial'														, .T. }, ;  //X3_TITSPA
	{ 'Start Dt'															, .T. }, ;  //X3_TITENG
	{ 'Data Inicial da Tabela de'											, .F. }, ;  //X3_DESCRIC
	{ 'Fecha Inicial de Tabla de'											, .T. }, ;  //X3_DESCSPA
	{ 'Start Date Table of'													, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ 'dDataBase'															, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKP'																	, .F. }, ;  //X3_ARQUIVO
	{ '05'																	, .F. }, ;  //X3_ORDEM
	{ 'NKP_DATFIM'															, .F. }, ;  //X3_CAMPO
	{ 'D'																	, .F. }, ;  //X3_TIPO
	{ 8																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Dt Final'															, .F. }, ;  //X3_TITULO
	{ 'Fch. Final'															, .T. }, ;  //X3_TITSPA
	{ 'End Dt'																, .T. }, ;  //X3_TITENG
	{ 'Data Final da Tabela de S'											, .F. }, ;  //X3_DESCRIC
	{ 'Fch Final de Tabela de S'											, .T. }, ;  //X3_DESCSPA
	{ 'End Date Table of'													, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ 'dDataBase'															, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NKQ
//
aAdd( aSX3, { ;
	{ 'NKQ'																	, .F. }, ;  //X3_ARQUIVO
	{ '01'																	, .F. }, ;  //X3_ORDEM
	{ 'NKQ_FILIAL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Filial'																, .F. }, ;  //X3_TITULO
	{ 'Sucursal'															, .T. }, ;  //X3_TITSPA
	{ 'Branch'																, .T. }, ;  //X3_TITENG
	{ 'Filial'																, .F. }, ;  //X3_DESCRIC
	{ 'Sucursal'															, .T. }, ;  //X3_DESCSPA
	{ 'Branch'																, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '033'																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKQ'																	, .F. }, ;  //X3_ARQUIVO
	{ '02'																	, .F. }, ;  //X3_ORDEM
	{ 'NKQ_CODTSE'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 4																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Tab.Serviço'															, .F. }, ;  //X3_TITULO
	{ 'Tab.Servicio'														, .T. }, ;  //X3_TITSPA
	{ 'Serv Tab'															, .T. }, ;  //X3_TITENG
	{ 'Codigo da Tabela Servicos'											, .F. }, ;  //X3_DESCRIC
	{ 'Codigo de la Tabla Serv'												, .T. }, ;  //X3_DESCSPA
	{ 'Services Table Code'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('NKP')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ 'NKP->NKP_CODTSE'														, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(159) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKQ'																	, .F. }, ;  //X3_ARQUIVO
	{ '03'																	, .F. }, ;  //X3_ORDEM
	{ 'NKQ_ITETSE'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 3																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Sequencia'															, .F. }, ;  //X3_TITULO
	{ 'Secuencia'															, .T. }, ;  //X3_TITSPA
	{ 'Sequence'															, .T. }, ;  //X3_TITENG
	{ 'Sequencia Tabela de Servi'											, .F. }, ;  //X3_DESCRIC
	{ 'Secuencia taela de Serv'												, .T. }, ;  //X3_DESCSPA
	{ 'Service Table Sequence'												, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(159) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKQ'																	, .F. }, ;  //X3_ARQUIVO
	{ '04'																	, .F. }, ;  //X3_ORDEM
	{ 'NKQ_ORDEM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Ord.Calculo'															, .F. }, ;  //X3_TITULO
	{ 'Ord.Calculo'															, .T. }, ;  //X3_TITSPA
	{ 'Calc Order'															, .T. }, ;  //X3_TITENG
	{ 'Ordem Cálculo'														, .F. }, ;  //X3_DESCRIC
	{ 'Orden calculo'														, .T. }, ;  //X3_DESCSPA
	{ 'Calculation Order'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKQ'																	, .F. }, ;  //X3_ARQUIVO
	{ '05'																	, .F. }, ;  //X3_ORDEM
	{ 'NKQ_CODDES'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 3																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Despesa'																, .F. }, ;  //X3_TITULO
	{ 'Gasto'																, .T. }, ;  //X3_TITSPA
	{ 'Expense'																, .T. }, ;  //X3_TITENG
	{ 'Codigo do Tipo da Despesa'											, .F. }, ;  //X3_DESCRIC
	{ 'Codigo del tipo del gasto'											, .T. }, ;  //X3_DESCSPA
	{ 'Expense Type Code'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('NJT')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'NJT'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKQ'																	, .F. }, ;  //X3_ARQUIVO
	{ '06'																	, .F. }, ;  //X3_ORDEM
	{ 'NKQ_DESDES'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 40																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Descricao'															, .F. }, ;  //X3_TITULO
	{ 'Descripcion'															, .T. }, ;  //X3_TITSPA
	{ 'Description'															, .T. }, ;  //X3_TITENG
	{ 'Descricao do Tipo da Desp'											, .F. }, ;  //X3_DESCRIC
	{ 'Descripcion tipo de gasto'											, .T. }, ;  //X3_DESCSPA
	{ 'Expense Type Description'											, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "IF(!INCLUI,POSICIONE('NJT',1,XFILIAL('NJT')+NKQ->NKQ_CODDES,'NJT_DESCRI'),' ')", .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'V'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKQ'																	, .F. }, ;  //X3_ARQUIVO
	{ '07'																	, .F. }, ;  //X3_ORDEM
	{ 'NKQ_FATGER'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Fato Gerador'														, .F. }, ;  //X3_TITULO
	{ 'Hecho Gener.'														, .T. }, ;  //X3_TITSPA
	{ 'Gener Fact'															, .T. }, ;  //X3_TITENG
	{ 'Fato Gerador'														, .F. }, ;  //X3_DESCRIC
	{ 'Hecho generador'														, .T. }, ;  //X3_DESCSPA
	{ 'Generator Factor'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "Pertence('012')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "'1'"																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '0=Entrada;1=Saida;2=Saldo'											, .F. }, ;  //X3_CBOX
	{ '0=Entrada;1=Salida;2=Saldo'											, .T. }, ;  //X3_CBOXSPA
	{ '0=Inflow;1=Outflow;2=Balance'										, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKQ'																	, .F. }, ;  //X3_ARQUIVO
	{ '08'																	, .F. }, ;  //X3_ORDEM
	{ 'NKQ_FATMUL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Fat.Multipl'															, .F. }, ;  //X3_TITULO
	{ 'Fact.Multipl'														, .T. }, ;  //X3_TITSPA
	{ 'Multipl Inv'															, .T. }, ;  //X3_TITENG
	{ 'Fator Multiplicador Tarif'											, .F. }, ;  //X3_DESCRIC
	{ 'Factor multiplicador Tari'											, .T. }, ;  //X3_DESCSPA
	{ 'Task Multipl Factor'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "Pertence('01')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "'0'"																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '0=Peso;1=Unidade'													, .F. }, ;  //X3_CBOX
	{ '0=Peso;1=Unidad'														, .T. }, ;  //X3_CBOXSPA
	{ '0=Weight;1=Unit'														, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKQ'																	, .F. }, ;  //X3_ARQUIVO
	{ '09'																	, .F. }, ;  //X3_ORDEM
	{ 'NKQ_TIPPES'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Tipo Peso'															, .F. }, ;  //X3_TITULO
	{ 'Tipo Peso'															, .T. }, ;  //X3_TITSPA
	{ 'Weight Tp'															, .T. }, ;  //X3_TITENG
	{ 'Tipo Peso'															, .F. }, ;  //X3_DESCRIC
	{ 'Tipo Peso'															, .T. }, ;  //X3_DESCSPA
	{ 'Weigth Type'															, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "Pertence('01')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "'0'"																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '0=Liquido;1=Bruto'													, .F. }, ;  //X3_CBOX
	{ '0=Neto;1=Bruto'														, .T. }, ;  //X3_CBOXSPA
	{ '0=Net;1=Gross'														, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKQ'																	, .F. }, ;  //X3_ARQUIVO
	{ '10'																	, .F. }, ;  //X3_ORDEM
	{ 'NKQ_CONFIS'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Contr Fisico'														, .F. }, ;  //X3_TITULO
	{ 'Contr Fisico'														, .T. }, ;  //X3_TITSPA
	{ 'Phys Contr'															, .T. }, ;  //X3_TITENG
	{ 'Inside sobre Tipo de Cont'											, .F. }, ;  //X3_DESCRIC
	{ 'Incide sobre tipo de Cta'											, .T. }, ;  //X3_DESCSPA
	{ 'Levy on Cont Type'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "Pertence('01')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "'1'"																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '0=Nao;1=Sim'															, .F. }, ;  //X3_CBOX
	{ '0=No;1=Si'															, .T. }, ;  //X3_CBOXSPA
	{ '0=No;1=Yes'															, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKQ'																	, .F. }, ;  //X3_ARQUIVO
	{ '11'																	, .F. }, ;  //X3_ORDEM
	{ 'NKQ_CONSIM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Contr Simbol'														, .F. }, ;  //X3_TITULO
	{ 'Contr Simbol'														, .T. }, ;  //X3_TITSPA
	{ 'Symb Contr'															, .T. }, ;  //X3_TITENG
	{ 'Inside sobre Tipo de Cont'											, .F. }, ;  //X3_DESCRIC
	{ 'Incide sobre tipo de Cta'											, .T. }, ;  //X3_DESCSPA
	{ 'Levy on Cont Type'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "Pertence('01')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "'1'"																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '0=Nao;1=Sim'															, .F. }, ;  //X3_CBOX
	{ '0=No;1=Si'															, .T. }, ;  //X3_CBOXSPA
	{ '0=No;1=Yes'															, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKQ'																	, .F. }, ;  //X3_ARQUIVO
	{ '12'																	, .F. }, ;  //X3_ORDEM
	{ 'NKQ_ATIVO'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Ativo'																, .F. }, ;  //X3_TITULO
	{ 'Activo'																, .T. }, ;  //X3_TITSPA
	{ 'Asset'																, .T. }, ;  //X3_TITENG
	{ 'Ativo'																, .F. }, ;  //X3_DESCRIC
	{ 'Activo'																, .T. }, ;  //X3_DESCSPA
	{ 'Asset'																, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "Pertence('01')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "'1'"																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '0=Nao;1=Sim'															, .F. }, ;  //X3_CBOX
	{ '0=No;1=Si'															, .T. }, ;  //X3_CBOXSPA
	{ '0=No;1=Yes'															, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKQ'																	, .F. }, ;  //X3_ARQUIVO
	{ '13'																	, .F. }, ;  //X3_ORDEM
	{ 'NKQ_DIACAR'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 3																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Dias Carenc'															, .F. }, ;  //X3_TITULO
	{ 'Dias Carenc'															, .T. }, ;  //X3_TITSPA
	{ 'Grace Days'															, .T. }, ;  //X3_TITENG
	{ 'Dias Carência'														, .F. }, ;  //X3_DESCRIC
	{ 'Dias carencia'														, .T. }, ;  //X3_DESCSPA
	{ 'Grace Days'															, .T. }, ;  //X3_DESCENG
	{ '@E 999'																, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ "M->NKQ_FATGER='1'.Or.M->NKQ_FATGER='2'"								, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '2'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKQ'																	, .F. }, ;  //X3_ARQUIVO
	{ '14'																	, .F. }, ;  //X3_ORDEM
	{ 'NKQ_TIPCAR'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Tip.Carenc'															, .F. }, ;  //X3_TITULO
	{ 'Tip.Carenc'															, .T. }, ;  //X3_TITSPA
	{ 'Grace Tp'															, .T. }, ;  //X3_TITENG
	{ 'Tipo Carencia'														, .F. }, ;  //X3_DESCRIC
	{ 'Tipo carencia'														, .T. }, ;  //X3_DESCSPA
	{ 'Grace Type'															, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "Pertence('01')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "'1'"																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '0=Primeira Entrega;1=Cada Entrega'									, .F. }, ;  //X3_CBOX
	{ '0=Primera entrega;1=Cada entrega'									, .T. }, ;  //X3_CBOXSPA
	{ '0=First Delivery;1=Each Delivery'									, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ "M->NKQ_FATGER='1'.Or.M->NKQ_FATGER='2'"								, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '2'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKQ'																	, .F. }, ;  //X3_ARQUIVO
	{ '15'																	, .F. }, ;  //X3_ORDEM
	{ 'NKQ_TIPCOB'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Tip.Cobranca'														, .F. }, ;  //X3_TITULO
	{ 'Tip.Cobro'															, .T. }, ;  //X3_TITSPA
	{ 'Collect Tp'															, .T. }, ;  //X3_TITENG
	{ 'Tipo Cobrança'														, .F. }, ;  //X3_DESCRIC
	{ 'Tipo cobro'															, .T. }, ;  //X3_DESCSPA
	{ 'Collection Type'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "Pertence('01')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "'1'"																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '0=Valor;1=Retencao'													, .F. }, ;  //X3_CBOX
	{ '0=Valor;1=Retencion'													, .T. }, ;  //X3_CBOXSPA
	{ '0=Value;1=Withholding'												, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '2'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKQ'																	, .F. }, ;  //X3_ARQUIVO
	{ '16'																	, .F. }, ;  //X3_ORDEM
	{ 'NKQ_PERRET'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 9																		, .F. }, ;  //X3_TAMANHO
	{ 5																		, .F. }, ;  //X3_DECIMAL
	{ 'Perc Ret'															, .F. }, ;  //X3_TITULO
	{ 'Porc Ret'															, .T. }, ;  //X3_TITSPA
	{ 'Witth Perc'															, .T. }, ;  //X3_TITENG
	{ 'Percentual de Retencao'												, .F. }, ;  //X3_DESCRIC
	{ 'Porcentaje de retencion'												, .T. }, ;  //X3_DESCSPA
	{ 'Withholding Percentage'												, .T. }, ;  //X3_DESCENG
	{ '@E 999.99999'														, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ "M->NKQ_TIPCOB='1'"													, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '2'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKQ'																	, .F. }, ;  //X3_ARQUIVO
	{ '17'																	, .F. }, ;  //X3_ORDEM
	{ 'NKQ_TIPRET'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Tip.Ret.'															, .F. }, ;  //X3_TITULO
	{ 'Tip.Ret.'															, .T. }, ;  //X3_TITSPA
	{ 'Withh Tp'															, .T. }, ;  //X3_TITENG
	{ 'Tipo Retenção'														, .F. }, ;  //X3_DESCRIC
	{ 'Tipo retencion'														, .T. }, ;  //X3_DESCSPA
	{ 'Withholding Type'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "Pertence('01')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "'0'"																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '0=Quebra Tecnica;1=Cobranca'											, .F. }, ;  //X3_CBOX
	{ '0=Division tecnica;1=Cobro'											, .T. }, ;  //X3_CBOXSPA
	{ '0=Technical Break;1=Collection'										, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ "M->NKQ_TIPCOB='1'"													, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '2'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKQ'																	, .F. }, ;  //X3_ARQUIVO
	{ '18'																	, .F. }, ;  //X3_ORDEM
	{ 'NKQ_DESCPE'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Descto.Per.'															, .F. }, ;  //X3_TITULO
	{ 'Descto.Per.'															, .T. }, ;  //X3_TITSPA
	{ 'Per Disc'															, .T. }, ;  //X3_TITENG
	{ 'Desconta Período'													, .F. }, ;  //X3_DESCRIC
	{ 'Descuenta periodo'													, .T. }, ;  //X3_DESCSPA
	{ 'Discount Period'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "Pertence('01')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "'1'"																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '0=Nao;1=Sim'															, .F. }, ;  //X3_CBOX
	{ '0=No;1=Si'															, .T. }, ;  //X3_CBOXSPA
	{ '0=No;1=Yes'															, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ "M->NKQ_TIPCOB='1'"													, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '2'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKQ'																	, .F. }, ;  //X3_ARQUIVO
	{ '19'																	, .F. }, ;  //X3_ORDEM
	{ 'NKQ_VALTAR'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 15																	, .F. }, ;  //X3_TAMANHO
	{ 5																		, .F. }, ;  //X3_DECIMAL
	{ 'Valor Tarifa'														, .F. }, ;  //X3_TITULO
	{ 'Valor Tarifa'														, .T. }, ;  //X3_TITSPA
	{ 'Task Value'															, .T. }, ;  //X3_TITENG
	{ 'Valor Tarifa'														, .F. }, ;  //X3_DESCRIC
	{ 'Valor tarifa'														, .T. }, ;  //X3_DESCSPA
	{ 'Task Value'															, .T. }, ;  //X3_DESCENG
	{ '@E 999,999,999.99999'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ "M->NKQ_TIPCOB='0'"													, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '2'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKQ'																	, .F. }, ;  //X3_ARQUIVO
	{ '20'																	, .F. }, ;  //X3_ORDEM
	{ 'NKQ_UMTAR'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Unid.Med.'															, .F. }, ;  //X3_TITULO
	{ 'Unid.Med.'															, .T. }, ;  //X3_TITSPA
	{ 'Meas Unit'															, .T. }, ;  //X3_TITENG
	{ 'Unidade de Medida Tarifa'											, .F. }, ;  //X3_DESCRIC
	{ 'Unidad de medida tarifa'												, .T. }, ;  //X3_DESCSPA
	{ 'Task Measure Unit'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('SAH')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'SAH'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ "M->NKQ_TIPCOB='0'"													, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '2'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKQ'																	, .F. }, ;  //X3_ARQUIVO
	{ '21'																	, .F. }, ;  //X3_ORDEM
	{ 'NKQ_PERCOB'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Per.Cobranca'														, .F. }, ;  //X3_TITULO
	{ 'Per.Cobro'															, .T. }, ;  //X3_TITSPA
	{ 'Collect Perc'														, .T. }, ;  //X3_TITENG
	{ 'Periodicidade Cobranca'												, .F. }, ;  //X3_DESCRIC
	{ 'Periodicidad cobro'													, .T. }, ;  //X3_DESCSPA
	{ 'Collection Periodicity'												, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "Pertence('012')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "'0'"																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '0=Diario;1=Quinzenal;2=Mensal'										, .F. }, ;  //X3_CBOX
	{ '0=Diario;1=Quincenal;2=Mensual'										, .T. }, ;  //X3_CBOXSPA
	{ '0=Daily;1=Fortnightly;2=Monthly'										, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '2'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKQ'																	, .F. }, ;  //X3_ARQUIVO
	{ '22'																	, .F. }, ;  //X3_ORDEM
	{ 'NKQ_FATMPE'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Fat.Mult.Per'														, .F. }, ;  //X3_TITULO
	{ 'Fact.Mult.Pe'														, .T. }, ;  //X3_TITSPA
	{ 'Per Mult Inv'														, .T. }, ;  //X3_TITENG
	{ 'Fator Multiplicador Perio'											, .F. }, ;  //X3_DESCRIC
	{ 'Factor Multiplicador Peri'											, .T. }, ;  //X3_DESCSPA
	{ 'Period Multipl Factor'												, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "Pertence('01')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "'0'"																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '0=Qt.Periodos;1=Unidade'												, .F. }, ;  //X3_CBOX
	{ '0=Cant.Periodos;1=Unidad'											, .T. }, ;  //X3_CBOXSPA
	{ '0=Qt.Periods;1=Unit'													, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ "M->NKQ_FATGER='1'.Or.M->NKQ_FATGER='2'"								, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '2'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKQ'																	, .F. }, ;  //X3_ARQUIVO
	{ '23'																	, .F. }, ;  //X3_ORDEM
	{ 'NKQ_PEPARC'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Cob.Per.Par.'														, .F. }, ;  //X3_TITULO
	{ 'Cob.Per.Par.'														, .T. }, ;  //X3_TITSPA
	{ 'Part Per Cov'														, .T. }, ;  //X3_TITENG
	{ 'Cobranca Periodo Parcial'											, .F. }, ;  //X3_DESCRIC
	{ 'Cobro periodo parcial'												, .T. }, ;  //X3_DESCSPA
	{ 'Partial Period Collection'											, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "Pertence('012')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "'0'"																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '0=Livre;1=Cheia;2=Proporcional'										, .F. }, ;  //X3_CBOX
	{ '0=Libre;1=Completa;2=Proporcional'									, .T. }, ;  //X3_CBOXSPA
	{ '0=Free;1=Full;2=Proportional'										, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ "M->NKQ_FATGER >= '1' .AND. M->NKQ_FATMPE = '0'"						, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '2'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKQ'																	, .F. }, ;  //X3_ARQUIVO
	{ '24'																	, .F. }, ;  //X3_ORDEM
	{ 'NKQ_APROV'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Aprovação'															, .F. }, ;  //X3_TITULO
	{ 'Aprobacion'															, .T. }, ;  //X3_TITSPA
	{ 'Aproval'																, .T. }, ;  //X3_TITENG
	{ 'Aprovação'															, .F. }, ;  //X3_DESCRIC
	{ 'Aprobacion'															, .T. }, ;  //X3_DESCSPA
	{ 'Approval'															, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "Pertence('01')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "'0'"																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '0=Automatica;1=Manual'												, .F. }, ;  //X3_CBOX
	{ '0=Automatica;1=Manual'												, .T. }, ;  //X3_CBOXSPA
	{ '0=Automatic;1=Manual'												, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '2'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKQ'																	, .F. }, ;  //X3_ARQUIVO
	{ '25'																	, .F. }, ;  //X3_ORDEM
	{ 'NKQ_COTCAR'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Cont Caren'															, .F. }, ;  //X3_TITULO
	{ 'Cont Caren'															, .T. }, ;  //X3_TITSPA
	{ 'Grc per coun'														, .T. }, ;  //X3_TITENG
	{ 'Contagem Carencia'													, .F. }, ;  //X3_DESCRIC
	{ 'Conteo carencia'														, .T. }, ;  //X3_DESCSPA
	{ 'Grace period counting'												, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "Pertence('01')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "'0'"																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(132) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ 'S'																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '0=Dias Corridos;1=Quinzenal'											, .F. }, ;  //X3_CBOX
	{ '0=Días corridos;1=Quincenal'											, .T. }, ;  //X3_CBOXSPA
	{ '0=Conseq days;1=every 2 weeks'										, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ "M->NKQ_FATGER='1'.Or.M->NKQ_FATGER='2'"								, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '2'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NKR
//
aAdd( aSX3, { ;
	{ 'NKR'																	, .F. }, ;  //X3_ARQUIVO
	{ '01'																	, .F. }, ;  //X3_ORDEM
	{ 'NKR_FILIAL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Filial'																, .F. }, ;  //X3_TITULO
	{ 'Sucursal'															, .T. }, ;  //X3_TITSPA
	{ 'Branch'																, .T. }, ;  //X3_TITENG
	{ 'Filial'																, .F. }, ;  //X3_DESCRIC
	{ 'Sucursal'															, .T. }, ;  //X3_DESCSPA
	{ 'Branch'																, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '033'																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKR'																	, .F. }, ;  //X3_ARQUIVO
	{ '02'																	, .F. }, ;  //X3_ORDEM
	{ 'NKR_CODTSE'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 4																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'CODTSE'																, .F. }, ;  //X3_TITULO
	{ 'CODTSE'																, .T. }, ;  //X3_TITSPA
	{ 'CODTSE'																, .T. }, ;  //X3_TITENG
	{ 'Codigo da Tabela de Servi'											, .F. }, ;  //X3_DESCRIC
	{ 'Codigo de Tabla de Servic'											, .T. }, ;  //X3_DESCSPA
	{ 'Service Table Code'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ 'NKQ->NKQ_CODTSE'														, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKR'																	, .F. }, ;  //X3_ARQUIVO
	{ '03'																	, .F. }, ;  //X3_ORDEM
	{ 'NKR_ITETSE'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 3																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Sequencia'															, .F. }, ;  //X3_TITULO
	{ 'Secuencia'															, .T. }, ;  //X3_TITSPA
	{ 'Sequence'															, .T. }, ;  //X3_TITENG
	{ 'Sequencia da Tabela de Se'											, .F. }, ;  //X3_DESCRIC
	{ 'Scuencia de Tabla de Se'												, .T. }, ;  //X3_DESCSPA
	{ 'Se Table Sequence'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ 'NKQ->NKQ_ITETSE'														, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKR'																	, .F. }, ;  //X3_ARQUIVO
	{ '04'																	, .F. }, ;  //X3_ORDEM
	{ 'NKR_ITEDES'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 3																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Seq.Ana'																, .F. }, ;  //X3_TITULO
	{ 'Sec.Ana'																, .T. }, ;  //X3_TITSPA
	{ 'Ana. Seq.'															, .T. }, ;  //X3_TITENG
	{ 'Seq Tarifa por Análise'												, .F. }, ;  //X3_DESCRIC
	{ 'Descripcion descuento'												, .T. }, ;  //X3_DESCSPA
	{ 'Task Seq per Analysis'												, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistChav('NKR',M->NKR_CODTSE+M->NKR_ITETSE+M->NKR_ITEDES)"			, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKR'																	, .F. }, ;  //X3_ARQUIVO
	{ '05'																	, .F. }, ;  //X3_ORDEM
	{ 'NKR_CODDES'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Desconto'															, .F. }, ;  //X3_TITULO
	{ 'Descuento'															, .T. }, ;  //X3_TITSPA
	{ 'Discount'															, .T. }, ;  //X3_TITENG
	{ 'Codigo do Tipo do Descont'											, .F. }, ;  //X3_DESCRIC
	{ 'Codigo Tipo del Descuento'											, .T. }, ;  //X3_DESCSPA
	{ 'Discount Type Code'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('NNH')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'NNH'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ 'S'																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKR'																	, .F. }, ;  //X3_ARQUIVO
	{ '06'																	, .F. }, ;  //X3_ORDEM
	{ 'NKR_DESDES'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 25																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Desc.Descont'														, .F. }, ;  //X3_TITULO
	{ 'Desc.Descuen'														, .T. }, ;  //X3_TITSPA
	{ 'DiscountDesc'														, .T. }, ;  //X3_TITENG
	{ 'Descrição Desconto'													, .F. }, ;  //X3_DESCRIC
	{ 'Descripcion descuento'												, .T. }, ;  //X3_DESCSPA
	{ 'Discount Description'												, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "If (Inclui,' ',Posicione('NNH',1,xFilial('NNH')+NKR->NKR_CODDES,'NNH_DESCRI'))", .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ "Posicione('NNH',1,xFilial('NNH')+NKR->NKR_CODDES,'NNH_DESCRI')"		, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKR'																	, .F. }, ;  //X3_ARQUIVO
	{ '07'																	, .F. }, ;  //X3_ORDEM
	{ 'NKR_PERINI'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ '% Inicial'															, .F. }, ;  //X3_TITULO
	{ '% Inicial'															, .T. }, ;  //X3_TITSPA
	{ 'Start %'																, .T. }, ;  //X3_TITENG
	{ '% Inicial'															, .F. }, ;  //X3_DESCRIC
	{ '% Inicial'															, .T. }, ;  //X3_DESCSPA
	{ 'Start %'																, .T. }, ;  //X3_DESCENG
	{ '@E 999.99'															, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKR'																	, .F. }, ;  //X3_ARQUIVO
	{ '08'																	, .F. }, ;  //X3_ORDEM
	{ 'NKR_PERFIM'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ '% Final'																, .F. }, ;  //X3_TITULO
	{ '% Final'																, .T. }, ;  //X3_TITSPA
	{ 'End %'																, .T. }, ;  //X3_TITENG
	{ '% Final'																, .F. }, ;  //X3_DESCRIC
	{ '% Final'																, .T. }, ;  //X3_DESCSPA
	{ 'End %'																, .T. }, ;  //X3_DESCENG
	{ '@E 999.99'															, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKR'																	, .F. }, ;  //X3_ARQUIVO
	{ '09'																	, .F. }, ;  //X3_ORDEM
	{ 'NKR_VALTAR'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 15																	, .F. }, ;  //X3_TAMANHO
	{ 5																		, .F. }, ;  //X3_DECIMAL
	{ 'Valor Tarifa'														, .F. }, ;  //X3_TITULO
	{ 'Valor Tarifa'														, .T. }, ;  //X3_TITSPA
	{ 'Fee Value'															, .T. }, ;  //X3_TITENG
	{ 'Valor Tarifa'														, .F. }, ;  //X3_DESCRIC
	{ 'Valor Tarifa'														, .T. }, ;  //X3_DESCSPA
	{ 'Fee Value'															, .T. }, ;  //X3_DESCENG
	{ '@E 999,999,999.99999'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ 'OGA135IWHEN()'														, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKR'																	, .F. }, ;  //X3_ARQUIVO
	{ '10'																	, .F. }, ;  //X3_ORDEM
	{ 'NKR_PERRET'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 9																		, .F. }, ;  //X3_TAMANHO
	{ 5																		, .F. }, ;  //X3_DECIMAL
	{ 'Perc Ret'															, .F. }, ;  //X3_TITULO
	{ 'Porc Ret'															, .T. }, ;  //X3_TITSPA
	{ 'Withh.Perc.'															, .T. }, ;  //X3_TITENG
	{ 'Percentual de Retencao'												, .F. }, ;  //X3_DESCRIC
	{ 'Porcentaje de retencion'												, .T. }, ;  //X3_DESCSPA
	{ 'Withheld Percent'													, .T. }, ;  //X3_DESCENG
	{ '@E 999.99999'														, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ 'OGA135IWHEN()'														, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NKS
//
aAdd( aSX3, { ;
	{ 'NKS'																	, .F. }, ;  //X3_ARQUIVO
	{ '01'																	, .F. }, ;  //X3_ORDEM
	{ 'NKS_FILIAL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Filial'																, .F. }, ;  //X3_TITULO
	{ 'Sucursal'															, .T. }, ;  //X3_TITSPA
	{ 'Branch'																, .T. }, ;  //X3_TITENG
	{ 'Filial'																, .F. }, ;  //X3_DESCRIC
	{ 'Sucursal'															, .T. }, ;  //X3_DESCSPA
	{ 'Branch'																, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '033'																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKS'																	, .F. }, ;  //X3_ARQUIVO
	{ '02'																	, .F. }, ;  //X3_ORDEM
	{ 'NKS_FECSER'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 8																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Fech.Ser.'															, .F. }, ;  //X3_TITULO
	{ 'Cierre Ser.'															, .T. }, ;  //X3_TITSPA
	{ 'Serv.Clos.'															, .T. }, ;  //X3_TITENG
	{ 'Numero Fechamento Servico'											, .F. }, ;  //X3_DESCRIC
	{ 'Numero cierre servicio'												, .T. }, ;  //X3_DESCSPA
	{ 'Service Closing Number'												, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "GetSXENum('NKS','NKS_FECSER')"										, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKS'																	, .F. }, ;  //X3_ARQUIVO
	{ '03'																	, .F. }, ;  //X3_ORDEM
	{ 'NKS_CODDEV'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Cod.Dev.'															, .F. }, ;  //X3_TITULO
	{ 'Cod.Deu.'															, .T. }, ;  //X3_TITSPA
	{ 'Deb.Code'															, .T. }, ;  //X3_TITENG
	{ 'Codigo da Entidade Devedo'											, .F. }, ;  //X3_DESCRIC
	{ 'Codigo del ente deudor'												, .T. }, ;  //X3_DESCSPA
	{ 'Debtor Entity Code'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'NJ0'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ 'S'																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '001'																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKS'																	, .F. }, ;  //X3_ARQUIVO
	{ '04'																	, .F. }, ;  //X3_ORDEM
	{ 'NKS_NOMDEV'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 40																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Nome'																, .F. }, ;  //X3_TITULO
	{ 'Nombre'																, .T. }, ;  //X3_TITSPA
	{ 'Name'																, .T. }, ;  //X3_TITENG
	{ 'Nome da Entidade'													, .F. }, ;  //X3_DESCRIC
	{ 'Nombre del ente'														, .T. }, ;  //X3_DESCSPA
	{ 'Entity Name'															, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "If (Inclui,' ',Posicione('NJ0',1,xFilial('NJ0')+NKS->NKS_CODDEV+NKS->NKS_LOJDEV,'NJ0_NOME'))", .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'V'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKS'																	, .F. }, ;  //X3_ARQUIVO
	{ '05'																	, .F. }, ;  //X3_ORDEM
	{ 'NKS_LOJDEV'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Loj.Dev.'															, .F. }, ;  //X3_TITULO
	{ 'Tienda Deu.'															, .T. }, ;  //X3_TITSPA
	{ 'Debtor Store'														, .T. }, ;  //X3_TITENG
	{ 'Loja da Entidade Devedora'											, .F. }, ;  //X3_DESCRIC
	{ 'Tienda del ente deudor'												, .T. }, ;  //X3_DESCSPA
	{ 'Debtor Entity Store'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('NJ0',FwFldGet('NKS_CODDEV')+FwFldGet('NKS_LOJDEV'))"		, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ 'S'																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '002'																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKS'																	, .F. }, ;  //X3_ARQUIVO
	{ '06'																	, .F. }, ;  //X3_ORDEM
	{ 'NKS_NLJDEV'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 25																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'N. Loja'																, .F. }, ;  //X3_TITULO
	{ 'N. Tienda'															, .T. }, ;  //X3_TITSPA
	{ 'Store No.'															, .T. }, ;  //X3_TITENG
	{ 'Nome da Loja da Entidade'											, .F. }, ;  //X3_DESCRIC
	{ 'Nombre tienda del ente'												, .T. }, ;  //X3_DESCSPA
	{ 'Entity Store Name'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "If (Inclui,' ',Posicione('NJ0',1,xFilial('NJ0')+NKS->NKS_CODDEV+NKS->NKS_LOJDEV,'NJ0_NOMLOJ'))", .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'V'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ "Posicione('NJ0',1,xFilial('NJ0')+NKS->NKS_CODDEV+NKS->NKS_LOJDEV,'NJ0_NOMLOJ')", .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKS'																	, .F. }, ;  //X3_ARQUIVO
	{ '07'																	, .F. }, ;  //X3_ORDEM
	{ 'NKS_DOCEMI'															, .F. }, ;  //X3_CAMPO
	{ 'D'																	, .F. }, ;  //X3_TIPO
	{ 8																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Dt.Fechto'															, .F. }, ;  //X3_TITULO
	{ 'Fch. Cierre'															, .T. }, ;  //X3_TITSPA
	{ 'Closing Date'														, .T. }, ;  //X3_TITENG
	{ 'Data Fechamento'														, .F. }, ;  //X3_DESCRIC
	{ 'Fecha de cierre'														, .T. }, ;  //X3_DESCSPA
	{ 'Closing Date'														, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '2'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKS'																	, .F. }, ;  //X3_ARQUIVO
	{ '08'																	, .F. }, ;  //X3_ORDEM
	{ 'NKS_STATUS'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Status'																, .F. }, ;  //X3_TITULO
	{ 'Estatus'																, .T. }, ;  //X3_TITSPA
	{ 'Status'																, .T. }, ;  //X3_TITENG
	{ 'Status do Fechamento'												, .F. }, ;  //X3_DESCRIC
	{ 'Estatus del cierre'													, .T. }, ;  //X3_DESCSPA
	{ 'Closure Status'														, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ "Pertence('123')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "'1'"																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '1=Gerado;2=Cancelado;3=Vinculado'									, .F. }, ;  //X3_CBOX
	{ '1=Generado;2=Anulado;3=Vinculado'									, .T. }, ;  //X3_CBOXSPA
	{ '1=Generated;2=Canceled;3=Linked'										, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKS'																	, .F. }, ;  //X3_ARQUIVO
	{ '09'																	, .F. }, ;  //X3_ORDEM
	{ 'NKS_VALSER'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 12																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Val. Serviço'														, .F. }, ;  //X3_TITULO
	{ 'Val Servicio'														, .T. }, ;  //X3_TITSPA
	{ 'Service Vl.'															, .T. }, ;  //X3_TITENG
	{ 'Valor Serviço'														, .F. }, ;  //X3_DESCRIC
	{ 'Valor servicio'														, .T. }, ;  //X3_DESCSPA
	{ 'Service Value'														, .T. }, ;  //X3_DESCENG
	{ '@E 999,999,999.99'													, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '2'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKS'																	, .F. }, ;  //X3_ARQUIVO
	{ '10'																	, .F. }, ;  //X3_ORDEM
	{ 'NKS_QTDRET'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 12																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Qtd.Reten.'															, .F. }, ;  //X3_TITULO
	{ 'Cant.Reten.'															, .T. }, ;  //X3_TITSPA
	{ 'Withh.Qty'															, .T. }, ;  //X3_TITENG
	{ 'Quantidade Retencao'													, .F. }, ;  //X3_DESCRIC
	{ 'Cantidad retencion'													, .T. }, ;  //X3_DESCSPA
	{ 'Withheld Quantity'													, .T. }, ;  //X3_DESCENG
	{ '@E 999,999,999.99'													, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKS'																	, .F. }, ;  //X3_ARQUIVO
	{ '11'																	, .F. }, ;  //X3_ORDEM
	{ 'NKS_DOCSER'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 3																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Serie'																, .F. }, ;  //X3_TITULO
	{ 'Serie'																, .T. }, ;  //X3_TITSPA
	{ 'Series'																, .T. }, ;  //X3_TITENG
	{ 'Serie do Documento Fiscal'											, .F. }, ;  //X3_DESCRIC
	{ 'Serie del documento Fisc'											, .T. }, ;  //X3_DESCSPA
	{ 'Invoice Series'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKS'																	, .F. }, ;  //X3_ARQUIVO
	{ '12'																	, .F. }, ;  //X3_ORDEM
	{ 'NKS_DOCNUM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 9																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Documento'															, .F. }, ;  //X3_TITULO
	{ 'Documento'															, .T. }, ;  //X3_TITSPA
	{ 'Invoice'																, .T. }, ;  //X3_TITENG
	{ 'Numero do Documento Fisca'											, .F. }, ;  //X3_DESCRIC
	{ 'Numero del documento Fisc'											, .T. }, ;  //X3_DESCSPA
	{ 'Invoice Number'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '018'																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKS'																	, .F. }, ;  //X3_ARQUIVO
	{ '13'																	, .F. }, ;  //X3_ORDEM
	{ 'NKS_PEDIDO'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Pedido'																, .F. }, ;  //X3_TITULO
	{ 'Pedido'																, .T. }, ;  //X3_TITSPA
	{ 'Order'																, .T. }, ;  //X3_TITENG
	{ 'Codigo do Pedido de Venda'											, .F. }, ;  //X3_DESCRIC
	{ 'Codigo del pedido de Vent'											, .T. }, ;  //X3_DESCSPA
	{ 'Sales Order Code'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKS'																	, .F. }, ;  //X3_ARQUIVO
	{ '14'																	, .F. }, ;  //X3_ORDEM
	{ 'NKS_CLIENT'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Cliente'																, .F. }, ;  //X3_TITULO
	{ 'Cliente'																, .T. }, ;  //X3_TITSPA
	{ 'Customer'															, .T. }, ;  //X3_TITENG
	{ 'Codigo do Cliente'													, .F. }, ;  //X3_DESCRIC
	{ 'Codigo del cliente'													, .T. }, ;  //X3_DESCSPA
	{ 'Customer Code'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '001'																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKS'																	, .F. }, ;  //X3_ARQUIVO
	{ '15'																	, .F. }, ;  //X3_ORDEM
	{ 'NKS_LOJA'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Loja'																, .F. }, ;  //X3_TITULO
	{ 'Tienda'																, .T. }, ;  //X3_TITSPA
	{ 'Store'																, .T. }, ;  //X3_TITENG
	{ 'Loja do Cliente'														, .F. }, ;  //X3_DESCRIC
	{ 'Tienda del cliente'													, .T. }, ;  //X3_DESCSPA
	{ 'Customer Store'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '002'																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKS'																	, .F. }, ;  //X3_ARQUIVO
	{ '16'																	, .F. }, ;  //X3_ORDEM
	{ 'NKS_TPFORM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Form.Prop.'															, .F. }, ;  //X3_TITULO
	{ 'Form.Prop.'															, .T. }, ;  //X3_TITSPA
	{ 'Form Type'															, .T. }, ;  //X3_TITENG
	{ 'Tipo do Formulario'													, .F. }, ;  //X3_DESCRIC
	{ 'Tipo del formulario'													, .T. }, ;  //X3_DESCSPA
	{ 'Form Type'															, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "Pertence('12')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "'1'"																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '1=Sim;2=Nao'															, .F. }, ;  //X3_CBOX
	{ '1=Sim;2=Não'															, .T. }, ;  //X3_CBOXSPA
	{ '1=Yes;2=No'															, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKS'																	, .F. }, ;  //X3_ARQUIVO
	{ '17'																	, .F. }, ;  //X3_ORDEM
	{ 'NKS_CODROM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 10																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Romaneio'															, .F. }, ;  //X3_TITULO
	{ 'L Embarque'															, .T. }, ;  //X3_TITSPA
	{ 'Manifest'															, .T. }, ;  //X3_TITENG
	{ 'Codigo do Romaneio Retorn'											, .F. }, ;  //X3_DESCRIC
	{ 'Codigo de L Embarque Ret'											, .T. }, ;  //X3_DESCSPA
	{ 'Return Manifest Code'												, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('NJJ')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'NJJ'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKS'																	, .F. }, ;  //X3_ARQUIVO
	{ '18'																	, .F. }, ;  //X3_ORDEM
	{ 'NKS_ITEROM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Seq.Rom.'															, .F. }, ;  //X3_TITULO
	{ 'Sec. LEmb.'															, .T. }, ;  //X3_TITSPA
	{ 'Seq.Item'															, .T. }, ;  //X3_TITENG
	{ 'Item de Sequencia'													, .F. }, ;  //X3_DESCRIC
	{ 'Item de secuencia'													, .T. }, ;  //X3_DESCSPA
	{ 'Sequence Item'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKS'																	, .F. }, ;  //X3_ARQUIVO
	{ '19'																	, .F. }, ;  //X3_ORDEM
	{ 'NKS_TES'																, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 3																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'TES'																	, .F. }, ;  //X3_TITULO
	{ 'TES'																	, .T. }, ;  //X3_TITSPA
	{ 'TES'																	, .T. }, ;  //X3_TITENG
	{ 'Cod. TES p/ Mov. Estoque'											, .F. }, ;  //X3_DESCRIC
	{ 'Cod. TES p/ Mov. Stock'												, .T. }, ;  //X3_DESCSPA
	{ 'TES Code for Stock Trans.'											, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "Vazio().Or.ExistCpo('SF4')"											, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'SF4'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKS'																	, .F. }, ;  //X3_ARQUIVO
	{ '20'																	, .F. }, ;  //X3_ORDEM
	{ 'NKS_OBSNF'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 128																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Obs.NF'																, .F. }, ;  //X3_TITULO
	{ 'Obs.Fact'															, .T. }, ;  //X3_TITSPA
	{ 'Inv. Note'															, .T. }, ;  //X3_TITENG
	{ 'Observacao NF'														, .F. }, ;  //X3_DESCRIC
	{ 'Observacion Fact'													, .T. }, ;  //X3_DESCSPA
	{ 'Invoice Note'														, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NKT
//
aAdd( aSX3, { ;
	{ 'NKT'																	, .F. }, ;  //X3_ARQUIVO
	{ '01'																	, .F. }, ;  //X3_ORDEM
	{ 'NKT_FILIAL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Filial'																, .F. }, ;  //X3_TITULO
	{ 'Sucursal'															, .T. }, ;  //X3_TITSPA
	{ 'Branch'																, .T. }, ;  //X3_TITENG
	{ 'Filial'																, .F. }, ;  //X3_DESCRIC
	{ 'Sucursal'															, .T. }, ;  //X3_DESCSPA
	{ 'Branch'																, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '033'																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKT'																	, .F. }, ;  //X3_ARQUIVO
	{ '02'																	, .F. }, ;  //X3_ORDEM
	{ 'NKT_TRCNUM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Codigo'																, .F. }, ;  //X3_TITULO
	{ 'Código'																, .T. }, ;  //X3_TITSPA
	{ 'Code'																, .T. }, ;  //X3_TITENG
	{ 'Codigo da Troca'														, .F. }, ;  //X3_DESCRIC
	{ 'Código del cambio'													, .T. }, ;  //X3_DESCSPA
	{ 'Trade Code'															, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ "NaoVazio().And.ExistChav('NKT')"										, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "GETSXENUM('NKT','NKT_TRCNUM')"										, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(159) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKT'																	, .F. }, ;  //X3_ARQUIVO
	{ '03'																	, .F. }, ;  //X3_ORDEM
	{ 'NKT_DTNEG'															, .F. }, ;  //X3_CAMPO
	{ 'D'																	, .F. }, ;  //X3_TIPO
	{ 8																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Negociado em'														, .F. }, ;  //X3_TITULO
	{ 'Negociado el'														, .T. }, ;  //X3_TITSPA
	{ 'Negot. in'															, .T. }, ;  //X3_TITENG
	{ 'Dt. Negociação'														, .F. }, ;  //X3_DESCRIC
	{ 'Fch. Negociación'													, .T. }, ;  //X3_DESCSPA
	{ 'Negotiation Date'													, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ 'ddatabase'															, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKT'																	, .F. }, ;  //X3_ARQUIVO
	{ '04'																	, .F. }, ;  //X3_ORDEM
	{ 'NKT_TPPARD'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Tp Paridade'															, .F. }, ;  //X3_TITULO
	{ 'Tp Paridad'															, .T. }, ;  //X3_TITSPA
	{ 'Parity Tp'															, .T. }, ;  //X3_TITENG
	{ 'Tp.Parid. P/Calc.Idx.Prc'											, .F. }, ;  //X3_DESCRIC
	{ 'Tp.Parid. P/Calc.Idx.Prc'											, .T. }, ;  //X3_DESCSPA
	{ 'Par Type F/Calc. Idx Inst'											, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ "PERTENCE('12') .and. fOg300Vld3()"									, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(159) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '1=Por Prc.Venda;2=Por Unidade'										, .F. }, ;  //X3_CBOX
	{ '1=Por Prc.Venta;2=Por unidad'										, .T. }, ;  //X3_CBOXSPA
	{ '1=Per Inst.Sales;2=Per Unit'											, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ "'INCLUI'"															, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKT'																	, .F. }, ;  //X3_ARQUIVO
	{ '05'																	, .F. }, ;  //X3_ORDEM
	{ 'NKT_UMPAR'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'UM Paridade'															, .F. }, ;  //X3_TITULO
	{ 'UM Paridad'															, .T. }, ;  //X3_TITSPA
	{ 'Parity MU'															, .T. }, ;  //X3_TITENG
	{ 'Unid. Medida da Paridade'											, .F. }, ;  //X3_DESCRIC
	{ 'Unid. Medida de paridad'												, .T. }, ;  //X3_DESCSPA
	{ 'Meas. Unit of Parity'												, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ "EXISTCPO('SAH')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'SAH'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ "INCLUI .AND. M->NKT_TPPARD == '2'"									, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKT'																	, .F. }, ;  //X3_ARQUIVO
	{ '06'																	, .F. }, ;  //X3_ORDEM
	{ 'NKT_CODCTR'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Ctr. Compra'															, .F. }, ;  //X3_TITULO
	{ 'Ctr. Compra'															, .T. }, ;  //X3_TITSPA
	{ 'Purchase Ctr'														, .T. }, ;  //X3_TITENG
	{ 'Contrato de Compra'													, .F. }, ;  //X3_DESCRIC
	{ 'Contrato de compra'													, .T. }, ;  //X3_DESCSPA
	{ 'Purchase Contract'													, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('NJR')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'NJR001'																, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(159) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKT'																	, .F. }, ;  //X3_ARQUIVO
	{ '07'																	, .F. }, ;  //X3_ORDEM
	{ 'NKT_CODSAF'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 15																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Safra'																, .F. }, ;  //X3_TITULO
	{ 'Cosecha'																, .T. }, ;  //X3_TITSPA
	{ 'Crop'																, .T. }, ;  //X3_TITENG
	{ 'Código da Safra'														, .F. }, ;  //X3_DESCRIC
	{ 'Código de la cosecha'												, .T. }, ;  //X3_DESCSPA
	{ 'Crop Code'															, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('NJU')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'NJU'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKT'																	, .F. }, ;  //X3_ARQUIVO
	{ '08'																	, .F. }, ;  //X3_ORDEM
	{ 'NKT_MOEDA'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Moeda Troca'															, .F. }, ;  //X3_TITULO
	{ 'Moneda Camb'															, .T. }, ;  //X3_TITSPA
	{ 'Trade Curr.'															, .T. }, ;  //X3_TITENG
	{ 'Moeda  de Troca'														, .F. }, ;  //X3_DESCRIC
	{ 'Moneda  de cambio'													, .T. }, ;  //X3_DESCSPA
	{ 'Trade Currency'														, .T. }, ;  //X3_DESCENG
	{ '99'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKT'																	, .F. }, ;  //X3_ARQUIVO
	{ '09'																	, .F. }, ;  //X3_ORDEM
	{ 'NKT_VRVNDP'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vr.Vnd.Prev'															, .F. }, ;  //X3_TITULO
	{ 'Vl.Vnt.Prev'															, .T. }, ;  //X3_TITSPA
	{ 'Vl.Sales Pre'														, .T. }, ;  //X3_TITENG
	{ 'Valor Venda Previsto'												, .F. }, ;  //X3_DESCRIC
	{ 'Valor venta previsto'												, .T. }, ;  //X3_DESCSPA
	{ 'Vl. Sales Expected'													, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(159) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ 'INCLUI'																, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKT'																	, .F. }, ;  //X3_ARQUIVO
	{ '10'																	, .F. }, ;  //X3_ORDEM
	{ 'NKT_VRPAUT'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vr. Pauta'															, .F. }, ;  //X3_TITULO
	{ 'Vl. Tarifa'															, .T. }, ;  //X3_TITSPA
	{ 'Sched. Vl.'															, .T. }, ;  //X3_TITENG
	{ 'Vr. Pauta'															, .F. }, ;  //X3_DESCRIC
	{ 'Val. Tarifa'															, .T. }, ;  //X3_DESCSPA
	{ 'Schedule Vl.'														, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(159) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ 'INCLUI'																, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKT'																	, .F. }, ;  //X3_ARQUIVO
	{ '11'																	, .F. }, ;  //X3_ORDEM
	{ 'NKT_CODCLI'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Cliente'																, .F. }, ;  //X3_TITULO
	{ 'Cliente'																, .T. }, ;  //X3_TITSPA
	{ 'Customer'															, .T. }, ;  //X3_TITENG
	{ 'Código do Cliente'													, .F. }, ;  //X3_DESCRIC
	{ 'Código del cliente'													, .T. }, ;  //X3_DESCSPA
	{ 'Customer Code'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '001'																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKT'																	, .F. }, ;  //X3_ARQUIVO
	{ '12'																	, .F. }, ;  //X3_ORDEM
	{ 'NKT_LOJCLI'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Loja'																, .F. }, ;  //X3_TITULO
	{ 'Tienda'																, .T. }, ;  //X3_TITSPA
	{ 'Store'																, .T. }, ;  //X3_TITENG
	{ 'Loja do Cliente'														, .F. }, ;  //X3_DESCRIC
	{ 'Tienda del cliente'													, .T. }, ;  //X3_DESCSPA
	{ 'Customer Store'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '002'																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKT'																	, .F. }, ;  //X3_ARQUIVO
	{ '13'																	, .F. }, ;  //X3_ORDEM
	{ 'NKT_CLINOM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 40																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Cliente Nome'														, .F. }, ;  //X3_TITULO
	{ 'Cliente Nomb'														, .T. }, ;  //X3_TITSPA
	{ 'Cust Name'															, .T. }, ;  //X3_TITENG
	{ 'Nome do Cliente'														, .F. }, ;  //X3_DESCRIC
	{ 'Nombre del cliente'													, .T. }, ;  //X3_DESCSPA
	{ 'Customer Name'														, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(150) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'V'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKT'																	, .F. }, ;  //X3_ARQUIVO
	{ '14'																	, .F. }, ;  //X3_ORDEM
	{ 'NKT_CODPRO'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 15																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Produto'																, .F. }, ;  //X3_TITULO
	{ 'Producto'															, .T. }, ;  //X3_TITSPA
	{ 'Product'																, .T. }, ;  //X3_TITENG
	{ 'Codigo do Produto'													, .F. }, ;  //X3_DESCRIC
	{ 'Código del producto'													, .T. }, ;  //X3_DESCSPA
	{ 'Product Code'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '030'																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKT'																	, .F. }, ;  //X3_ARQUIVO
	{ '15'																	, .F. }, ;  //X3_ORDEM
	{ 'NKT_UMPRC'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'UM Preço'															, .F. }, ;  //X3_TITULO
	{ 'UM Precio'															, .T. }, ;  //X3_TITSPA
	{ 'Price MU'															, .T. }, ;  //X3_TITENG
	{ 'Unidade Medida de Preço'												, .F. }, ;  //X3_DESCRIC
	{ 'Unidad medida de precio'												, .T. }, ;  //X3_DESCSPA
	{ 'Meas. Price Unit'													, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKT'																	, .F. }, ;  //X3_ARQUIVO
	{ '16'																	, .F. }, ;  //X3_ORDEM
	{ 'NKT_DESPRO'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 30																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Descriçao'															, .F. }, ;  //X3_TITULO
	{ 'Descripción'															, .T. }, ;  //X3_TITSPA
	{ 'Description'															, .T. }, ;  //X3_TITENG
	{ 'Descrição do Produto'												, .F. }, ;  //X3_DESCRIC
	{ 'Descripción del producto'											, .T. }, ;  //X3_DESCSPA
	{ 'Product Description'													, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(150) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'V'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKT'																	, .F. }, ;  //X3_ARQUIVO
	{ '17'																	, .F. }, ;  //X3_ORDEM
	{ 'NKT_QTTRC'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 12																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Quantidade'															, .F. }, ;  //X3_TITULO
	{ 'Cantidad'															, .T. }, ;  //X3_TITSPA
	{ 'Quantity'															, .T. }, ;  //X3_TITENG
	{ 'Qt. produto de troca'												, .F. }, ;  //X3_DESCRIC
	{ 'Ct. Producto de cambio'												, .T. }, ;  //X3_DESCSPA
	{ 'Qty. trade product'													, .T. }, ;  //X3_DESCENG
	{ '@E 999,999,999.99'													, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKT'																	, .F. }, ;  //X3_ARQUIVO
	{ '18'																	, .F. }, ;  //X3_ORDEM
	{ 'NKT_CONDPG'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 3																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Cond. Pagto'															, .F. }, ;  //X3_TITULO
	{ 'Cond. Pago'															, .T. }, ;  //X3_TITSPA
	{ 'Cond. Paym'															, .T. }, ;  //X3_TITENG
	{ 'Condicao de pagamento'												, .F. }, ;  //X3_DESCRIC
	{ 'Condición de pago'													, .T. }, ;  //X3_DESCSPA
	{ 'Payment condition'													, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('SE4').And. MaVldTabPrc(M->NKT_TBPRA ,M->NKT_CONDPG,,M->NKT_DTNEG)", .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'SE4'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKT'																	, .F. }, ;  //X3_ARQUIVO
	{ '19'																	, .F. }, ;  //X3_ORDEM
	{ 'NKT_TBPRAT'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 3																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Tabela'																, .F. }, ;  //X3_TITULO
	{ 'Tabla'																, .T. }, ;  //X3_TITSPA
	{ 'Table'																, .T. }, ;  //X3_TITENG
	{ 'Tabela de Preço'														, .F. }, ;  //X3_DESCRIC
	{ 'Lista de precio'														, .T. }, ;  //X3_DESCSPA
	{ 'Price Table'															, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ 'MaVldTabPrc(M->NKT_TBPRAT,M->NKT_CONDPG,,M->NKT_DTNEG )'				, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ "INCLUI .AND. M->NKT_TPPARD == '1'"									, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKT'																	, .F. }, ;  //X3_ARQUIVO
	{ '20'																	, .F. }, ;  //X3_ORDEM
	{ 'NKT_DTVCTO'															, .F. }, ;  //X3_CAMPO
	{ 'D'																	, .F. }, ;  //X3_TIPO
	{ 8																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Vencto em'															, .F. }, ;  //X3_TITULO
	{ 'Vencto el'															, .T. }, ;  //X3_TITSPA
	{ 'Expir. in'															, .T. }, ;  //X3_TITENG
	{ 'Dt. Vencto do Ctr. Troca'											, .F. }, ;  //X3_DESCRIC
	{ 'Fch. Vencto del Ctr. Camb'											, .T. }, ;  //X3_DESCSPA
	{ 'Exp. Date of Trade Ctr.'												, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ 'ddatabase'															, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NKV
//
aAdd( aSX3, { ;
	{ 'NKV'																	, .F. }, ;  //X3_ARQUIVO
	{ '01'																	, .F. }, ;  //X3_ORDEM
	{ 'NKV_FILIAL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Filial'																, .F. }, ;  //X3_TITULO
	{ 'Sucursal'															, .T. }, ;  //X3_TITSPA
	{ 'Branch'																, .T. }, ;  //X3_TITENG
	{ 'Filial'																, .F. }, ;  //X3_DESCRIC
	{ 'Sucursal'															, .T. }, ;  //X3_DESCSPA
	{ 'Branch'																, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '033'																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKV'																	, .F. }, ;  //X3_ARQUIVO
	{ '02'																	, .F. }, ;  //X3_ORDEM
	{ 'NKV_USUARI'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Usuario'																, .F. }, ;  //X3_TITULO
	{ 'Usuario'																, .T. }, ;  //X3_TITSPA
	{ 'User'																, .T. }, ;  //X3_TITENG
	{ 'Usuario'																, .F. }, ;  //X3_DESCRIC
	{ 'Usuario'																, .T. }, ;  //X3_DESCSPA
	{ 'User'																, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ 'UsrExist(M->NKV_USUARI) .And. AGRA920LAY()'							, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'USR'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKV'																	, .F. }, ;  //X3_ARQUIVO
	{ '03'																	, .F. }, ;  //X3_ORDEM
	{ 'NKV_NOME'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 25																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Nome'																, .F. }, ;  //X3_TITULO
	{ 'Nombre'																, .T. }, ;  //X3_TITSPA
	{ 'Name'																, .T. }, ;  //X3_TITENG
	{ 'Nome'																, .F. }, ;  //X3_DESCRIC
	{ 'Nombre'																, .T. }, ;  //X3_DESCSPA
	{ 'Name'																, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ 'UsrRetName(NKV->NKV_USUARI)'											, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'V'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKV'																	, .F. }, ;  //X3_ARQUIVO
	{ '04'																	, .F. }, ;  //X3_ORDEM
	{ 'NKV_LAYOUT'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 4																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Cod. Layout'															, .F. }, ;  //X3_TITULO
	{ 'Cód. Layout'															, .T. }, ;  //X3_TITSPA
	{ 'Layout Code'															, .T. }, ;  //X3_TITENG
	{ 'Codigo do Layout'													, .F. }, ;  //X3_DESCRIC
	{ 'Código del layout'													, .T. }, ;  //X3_DESCSPA
	{ 'Layout Code'															, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKV'																	, .F. }, ;  //X3_ARQUIVO
	{ '05'																	, .F. }, ;  //X3_ORDEM
	{ 'NKV_TIPO'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Tipo'																, .F. }, ;  //X3_TITULO
	{ 'Tipo'																, .T. }, ;  //X3_TITSPA
	{ 'Type'																, .T. }, ;  //X3_TITENG
	{ 'Tipo de Interaçao'													, .F. }, ;  //X3_DESCRIC
	{ 'Tipo de interacción'													, .T. }, ;  //X3_DESCSPA
	{ 'Interaction Type'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "'1'"																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '1=Visualizar;2=Alterar'												, .F. }, ;  //X3_CBOX
	{ '1=Visualizar;2=Modificar'											, .T. }, ;  //X3_CBOXSPA
	{ '1=View;2=Change'														, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NKW
//
aAdd( aSX3, { ;
	{ 'NKW'																	, .F. }, ;  //X3_ARQUIVO
	{ '01'																	, .F. }, ;  //X3_ORDEM
	{ 'NKW_FILIAL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Filial'																, .F. }, ;  //X3_TITULO
	{ 'Sucursal'															, .T. }, ;  //X3_TITSPA
	{ 'Branch'																, .T. }, ;  //X3_TITENG
	{ 'Filial do sistema'													, .F. }, ;  //X3_DESCRIC
	{ 'Sucursal del sistema'												, .T. }, ;  //X3_DESCSPA
	{ 'Branch of System'													, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(132) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '033'																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKW'																	, .F. }, ;  //X3_ARQUIVO
	{ '02'																	, .F. }, ;  //X3_ORDEM
	{ 'NKW_COMPON'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 15																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Componente'															, .F. }, ;  //X3_TITULO
	{ 'Componente'															, .T. }, ;  //X3_TITSPA
	{ 'Component'															, .T. }, ;  //X3_TITENG
	{ 'Codigo do Componente'												, .F. }, ;  //X3_DESCRIC
	{ 'Código del componente'												, .T. }, ;  //X3_DESCSPA
	{ 'Component Code'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '030'																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKW'																	, .F. }, ;  //X3_ARQUIVO
	{ '03'																	, .F. }, ;  //X3_ORDEM
	{ 'NKW_DESCOM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 20																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Descricao'															, .F. }, ;  //X3_TITULO
	{ 'Descripción'															, .T. }, ;  //X3_TITSPA
	{ 'Description'															, .T. }, ;  //X3_TITENG
	{ 'Descricao do componente'												, .F. }, ;  //X3_DESCRIC
	{ 'Descripción del component'											, .T. }, ;  //X3_DESCSPA
	{ 'Component Description'												, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'V'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ 'Posicione("SB1",1,xFilial("SB1")+NKX->NKX_COMPON,"B1_DESC")'			, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKW'																	, .F. }, ;  //X3_ARQUIVO
	{ '04'																	, .F. }, ;  //X3_ORDEM
	{ 'NKW_DOCUME'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 9																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Documento'															, .F. }, ;  //X3_TITULO
	{ 'Documento'															, .T. }, ;  //X3_TITSPA
	{ 'Document'															, .T. }, ;  //X3_TITENG
	{ 'Documento'															, .F. }, ;  //X3_DESCRIC
	{ 'Documento'															, .T. }, ;  //X3_DESCSPA
	{ 'Document'															, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ 'AGRA980VD()'															, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '018'																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKW'																	, .F. }, ;  //X3_ARQUIVO
	{ '05'																	, .F. }, ;  //X3_ORDEM
	{ 'NKW_DESDOC'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 40																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Descricao'															, .F. }, ;  //X3_TITULO
	{ 'Descripción'															, .T. }, ;  //X3_TITSPA
	{ 'Description'															, .T. }, ;  //X3_TITENG
	{ 'Descricao do documento'												, .F. }, ;  //X3_DESCRIC
	{ 'Descripción del documento'											, .T. }, ;  //X3_DESCSPA
	{ 'Document Description'												, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'V'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ 'Posicione("SB1",1,xFilial("SB1")+NKX->NKX_COMPON,"B1_DESC")'			, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKW'																	, .F. }, ;  //X3_ARQUIVO
	{ '06'																	, .F. }, ;  //X3_ORDEM
	{ 'NKW_IMPRIM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Imprime Doc.'														, .F. }, ;  //X3_TITULO
	{ 'Imprime Doc.'														, .T. }, ;  //X3_TITSPA
	{ 'Print Doc.'															, .T. }, ;  //X3_TITENG
	{ 'Indica se imprime documen'											, .F. }, ;  //X3_DESCRIC
	{ 'Indica si imprime documen'											, .T. }, ;  //X3_DESCSPA
	{ 'Whether to print document'											, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "PERTENCE('SN')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ 'S=Sim;N=Nao'															, .F. }, ;  //X3_CBOX
	{ 'S=Si;N=No'															, .T. }, ;  //X3_CBOXSPA
	{ 'S=Yes.2=No'															, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NKX
//
aAdd( aSX3, { ;
	{ 'NKX'																	, .F. }, ;  //X3_ARQUIVO
	{ '01'																	, .F. }, ;  //X3_ORDEM
	{ 'NKX_FILIAL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Filial'																, .F. }, ;  //X3_TITULO
	{ 'Sucursal'															, .T. }, ;  //X3_TITSPA
	{ 'Branch'																, .T. }, ;  //X3_TITENG
	{ 'Filial do Sistema'													, .F. }, ;  //X3_DESCRIC
	{ 'Sucursal del sistema'												, .T. }, ;  //X3_DESCSPA
	{ 'Branch of System'													, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(132) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '033'																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKX'																	, .F. }, ;  //X3_ARQUIVO
	{ '02'																	, .F. }, ;  //X3_ORDEM
	{ 'NKX_DOCUME'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 9																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Documento'															, .F. }, ;  //X3_TITULO
	{ 'Documento'															, .T. }, ;  //X3_TITSPA
	{ 'Document'															, .T. }, ;  //X3_TITENG
	{ 'Codigo do Documento'													, .F. }, ;  //X3_DESCRIC
	{ 'Codigo del documento'												, .T. }, ;  //X3_DESCSPA
	{ 'Document Code'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ 'AGR980DOC()'															, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '018'																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKX'																	, .F. }, ;  //X3_ARQUIVO
	{ '03'																	, .F. }, ;  //X3_ORDEM
	{ 'NKX_DESCRI'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 40																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Descricao'															, .F. }, ;  //X3_TITULO
	{ 'Descripción'															, .T. }, ;  //X3_TITSPA
	{ 'Description'															, .T. }, ;  //X3_TITENG
	{ 'Descricao do Documento'												, .F. }, ;  //X3_DESCRIC
	{ 'Descripción del documento'											, .T. }, ;  //X3_DESCSPA
	{ 'Document Description'												, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKX'																	, .F. }, ;  //X3_ARQUIVO
	{ '04'																	, .F. }, ;  //X3_ORDEM
	{ 'NKX_ONDEIM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Onde Imprime'														, .F. }, ;  //X3_TITULO
	{ 'Dónde Imprim'														, .T. }, ;  //X3_TITSPA
	{ 'Where Print'															, .T. }, ;  //X3_TITENG
	{ 'Onde Imprime'														, .F. }, ;  //X3_DESCRIC
	{ 'Dónde Imprime'														, .T. }, ;  //X3_DESCSPA
	{ 'Where to Print'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ 'PERTENCE("LSA")'														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ 'L=Lote;S=Saida;A=Ambos'												, .F. }, ;  //X3_CBOX
	{ 'L=Lote;S=Salida;A=Ambos'												, .T. }, ;  //X3_CBOXSPA
	{ 'L=Lot;S=Outflow;A=Both'												, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NKY
//
aAdd( aSX3, { ;
	{ 'NKY'																	, .F. }, ;  //X3_ARQUIVO
	{ '01'																	, .F. }, ;  //X3_ORDEM
	{ 'NKY_FILIAL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Filial'																, .F. }, ;  //X3_TITULO
	{ 'Sucursal'															, .T. }, ;  //X3_TITSPA
	{ 'Branch'																, .T. }, ;  //X3_TITENG
	{ 'Filial'																, .F. }, ;  //X3_DESCRIC
	{ 'Sucursal'															, .T. }, ;  //X3_DESCSPA
	{ 'Branch'																, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(132) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '033'																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKY'																	, .F. }, ;  //X3_ARQUIVO
	{ '02'																	, .F. }, ;  //X3_ORDEM
	{ 'NKY_DOCUME'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 9																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Documento'															, .F. }, ;  //X3_TITULO
	{ 'Documento'															, .T. }, ;  //X3_TITSPA
	{ 'Document'															, .T. }, ;  //X3_TITENG
	{ 'Documento'															, .F. }, ;  //X3_DESCRIC
	{ 'Documento'															, .T. }, ;  //X3_DESCSPA
	{ 'Document'															, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(132) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '018'																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKY'																	, .F. }, ;  //X3_ARQUIVO
	{ '03'																	, .F. }, ;  //X3_ORDEM
	{ 'NKY_SEQUEN'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 3																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Sequencia'															, .F. }, ;  //X3_TITULO
	{ 'Secuencia'															, .T. }, ;  //X3_TITSPA
	{ 'Sequence'															, .T. }, ;  //X3_TITENG
	{ 'Sequencia na impressao'												, .F. }, ;  //X3_DESCRIC
	{ 'Secuencia en la impresión'											, .T. }, ;  //X3_DESCSPA
	{ 'Printing Sequence'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKY'																	, .F. }, ;  //X3_ARQUIVO
	{ '04'																	, .F. }, ;  //X3_ORDEM
	{ 'NKY_CODTA'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Tipo Analise'														, .F. }, ;  //X3_TITULO
	{ 'Tipo Anális.'														, .T. }, ;  //X3_TITSPA
	{ 'AnalysisType'														, .T. }, ;  //X3_TITENG
	{ 'Codigo de Tipo de Analise'											, .F. }, ;  //X3_DESCRIC
	{ 'Código Tipo de Analisis'												, .T. }, ;  //X3_DESCSPA
	{ 'Analysis Type Code'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ 'Vazio() .Or. ExistCPO("NPU")'										, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKY'																	, .F. }, ;  //X3_ARQUIVO
	{ '05'																	, .F. }, ;  //X3_ORDEM
	{ 'NKY_NCODTA'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 20																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Descricao'															, .F. }, ;  //X3_TITULO
	{ 'Descripción'															, .T. }, ;  //X3_TITSPA
	{ 'Description'															, .T. }, ;  //X3_TITENG
	{ 'Descricao da analise'												, .F. }, ;  //X3_DESCRIC
	{ 'Descrición del análisis'												, .T. }, ;  //X3_DESCSPA
	{ 'Analysis Description'												, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'V'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKY'																	, .F. }, ;  //X3_ARQUIVO
	{ '06'																	, .F. }, ;  //X3_ORDEM
	{ 'NKY_CAMPO'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 10																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Variavel'															, .F. }, ;  //X3_TITULO
	{ 'Variable'															, .T. }, ;  //X3_TITSPA
	{ 'Variable'															, .T. }, ;  //X3_TITENG
	{ 'Codigo da Variavel de Ana'											, .F. }, ;  //X3_DESCRIC
	{ 'Código Variable Análisis'											, .T. }, ;  //X3_DESCSPA
	{ 'Analysis Variable Code'												, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ 'AGRA980VNPU()'														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKY'																	, .F. }, ;  //X3_ARQUIVO
	{ '07'																	, .F. }, ;  //X3_ORDEM
	{ 'NKY_MACRO'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 10																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Macro'																, .F. }, ;  //X3_TITULO
	{ 'Macro'																, .T. }, ;  //X3_TITSPA
	{ 'Macro'																, .T. }, ;  //X3_TITENG
	{ 'Codigo da macro'														, .F. }, ;  //X3_DESCRIC
	{ 'Código de la macro'													, .T. }, ;  //X3_DESCSPA
	{ 'Code of Macro'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ 'NAOVAZIO()'															, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NN0
//
aAdd( aSX3, { ;
	{ 'NN0'																	, .F. }, ;  //X3_ARQUIVO
	{ '01'																	, .F. }, ;  //X3_ORDEM
	{ 'NN0_FILIAL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Filial'																, .F. }, ;  //X3_TITULO
	{ 'Sucursal'															, .T. }, ;  //X3_TITSPA
	{ 'Branch'																, .T. }, ;  //X3_TITENG
	{ 'Filial'																, .F. }, ;  //X3_DESCRIC
	{ 'Sucursal'															, .T. }, ;  //X3_DESCSPA
	{ 'Branch'																, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '033'																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN0'																	, .F. }, ;  //X3_ARQUIVO
	{ '02'																	, .F. }, ;  //X3_ORDEM
	{ 'NN0_CODENT'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Codigo'																, .F. }, ;  //X3_TITULO
	{ 'Codigo'																, .T. }, ;  //X3_TITSPA
	{ 'Code'																, .T. }, ;  //X3_TITENG
	{ 'Codigo da Entidade'													, .F. }, ;  //X3_DESCRIC
	{ 'Codigo del ente'														, .T. }, ;  //X3_DESCSPA
	{ 'Entity Code'															, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('NJ0')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'NJ0'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '001'																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN0'																	, .F. }, ;  //X3_ARQUIVO
	{ '03'																	, .F. }, ;  //X3_ORDEM
	{ 'NN0_ITEM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Item'																, .F. }, ;  //X3_TITULO
	{ 'Item'																, .T. }, ;  //X3_TITSPA
	{ 'Item'																, .T. }, ;  //X3_TITENG
	{ 'Item de Sequencia'													, .F. }, ;  //X3_DESCRIC
	{ 'Item de secuencia'													, .T. }, ;  //X3_DESCSPA
	{ 'Sequence Item'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistChav('NN0',M->NN0_CODENT+M->NN0_ITEM)"							, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN0'																	, .F. }, ;  //X3_ARQUIVO
	{ '04'																	, .F. }, ;  //X3_ORDEM
	{ 'NN0_CODBCO'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 3																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Banco'																, .F. }, ;  //X3_TITULO
	{ 'Banco'																, .T. }, ;  //X3_TITSPA
	{ 'Bank'																, .T. }, ;  //X3_TITENG
	{ 'Codigo do Banco'														, .F. }, ;  //X3_DESCRIC
	{ 'Codigo del banco'													, .T. }, ;  //X3_DESCSPA
	{ 'Bank Code'															, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'K6'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '007'																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN0'																	, .F. }, ;  //X3_ARQUIVO
	{ '05'																	, .F. }, ;  //X3_ORDEM
	{ 'NN0_CODAGE'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 5																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Agencia'																, .F. }, ;  //X3_TITULO
	{ 'Agencia'																, .T. }, ;  //X3_TITSPA
	{ 'Branch'																, .T. }, ;  //X3_TITENG
	{ 'Codigo da Agencia'													, .F. }, ;  //X3_DESCRIC
	{ 'Codigo de la agencia'												, .T. }, ;  //X3_DESCSPA
	{ 'Branch Code'															, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '008'																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN0'																	, .F. }, ;  //X3_ARQUIVO
	{ '06'																	, .F. }, ;  //X3_ORDEM
	{ 'NN0_DVAGE'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'DV Agencia'															, .F. }, ;  //X3_TITULO
	{ 'DV Agencia'															, .T. }, ;  //X3_TITSPA
	{ 'Branch DV'															, .T. }, ;  //X3_TITENG
	{ 'Digito Verificador da Age'											, .F. }, ;  //X3_DESCRIC
	{ 'Digito verificador Agenc'											, .T. }, ;  //X3_DESCSPA
	{ 'Branch Verifying Digit'												, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN0'																	, .F. }, ;  //X3_ARQUIVO
	{ '07'																	, .F. }, ;  //X3_ORDEM
	{ 'NN0_CODCTA'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 10																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Conta'																, .F. }, ;  //X3_TITULO
	{ 'Cuenta'																, .T. }, ;  //X3_TITSPA
	{ 'Account'																, .T. }, ;  //X3_TITENG
	{ 'Codigo da Conta'														, .F. }, ;  //X3_DESCRIC
	{ 'Codigo de la cuenta'													, .T. }, ;  //X3_DESCSPA
	{ 'Account Code'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '009'																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN0'																	, .F. }, ;  //X3_ARQUIVO
	{ '08'																	, .F. }, ;  //X3_ORDEM
	{ 'NN0_DVCTA'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'DV Conta'															, .F. }, ;  //X3_TITULO
	{ 'DV Cuenta'															, .T. }, ;  //X3_TITSPA
	{ 'Account DV'															, .T. }, ;  //X3_TITENG
	{ 'Digito Verificador da Con'											, .F. }, ;  //X3_DESCRIC
	{ 'Digito verificador cuenta'											, .T. }, ;  //X3_DESCSPA
	{ 'Account Verifying Digit'												, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NN2
//
aAdd( aSX3, { ;
	{ 'NN2'																	, .F. }, ;  //X3_ARQUIVO
	{ '14'																	, .F. }, ;  //X3_ORDEM
	{ 'NN2_ARM'																, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Arm. Padrao'															, .F. }, ;  //X3_TITULO
	{ 'Dep. estand.'														, .T. }, ;  //X3_TITSPA
	{ 'Stand. Wareh'														, .T. }, ;  //X3_TITENG
	{ 'Armazem Padrao'														, .F. }, ;  //X3_DESCRIC
	{ 'Deposito estandar'													, .T. }, ;  //X3_DESCSPA
	{ 'Standard Warehouse'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "Vazio() .Or. ExistCpo('NNR')"										, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'NNR'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(154) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ 'S'																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ ''																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ ''																	, .F. }, ;  //X3_POSLGT
	{ ''																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ ''																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NN5
//
aAdd( aSX3, { ;
	{ 'NN5'																	, .F. }, ;  //X3_ARQUIVO
	{ '01'																	, .F. }, ;  //X3_ORDEM
	{ 'NN5_FILIAL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Filial'																, .F. }, ;  //X3_TITULO
	{ 'Sucursal'															, .T. }, ;  //X3_TITSPA
	{ 'Branch'																, .T. }, ;  //X3_TITENG
	{ 'Filial'																, .F. }, ;  //X3_DESCRIC
	{ 'Sucursal'															, .T. }, ;  //X3_DESCSPA
	{ 'Branch'																, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(132) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '033'																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN5'																	, .F. }, ;  //X3_ARQUIVO
	{ '02'																	, .F. }, ;  //X3_ORDEM
	{ 'NN5_CODOPG'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Codigo'																, .F. }, ;  //X3_TITULO
	{ 'Codigo'																, .T. }, ;  //X3_TITSPA
	{ 'Code'																, .T. }, ;  //X3_TITENG
	{ 'Codigo da Ordem Financeir'											, .F. }, ;  //X3_DESCRIC
	{ 'Codigo de la orden Financ'											, .T. }, ;  //X3_DESCSPA
	{ 'Finance Order Code'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistChave('NN5')"													, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "GetSXENum('NN5','NN5_CODOPG')"										, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN5'																	, .F. }, ;  //X3_ARQUIVO
	{ '03'																	, .F. }, ;  //X3_ORDEM
	{ 'NN5_DATA'															, .F. }, ;  //X3_CAMPO
	{ 'D'																	, .F. }, ;  //X3_TIPO
	{ 8																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Data'																, .F. }, ;  //X3_TITULO
	{ 'Fecha'																, .T. }, ;  //X3_TITSPA
	{ 'Date'																, .T. }, ;  //X3_TITENG
	{ 'Data da Ordem Financeira'											, .F. }, ;  //X3_DESCRIC
	{ 'Fecha de la orden Financ'											, .T. }, ;  //X3_DESCSPA
	{ 'Finance Order Date'													, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ 'dDataBase'															, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN5'																	, .F. }, ;  //X3_ARQUIVO
	{ '04'																	, .F. }, ;  //X3_ORDEM
	{ 'NN5_TIPO'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Tipo'																, .F. }, ;  //X3_TITULO
	{ 'Tipo'																, .T. }, ;  //X3_TITSPA
	{ 'Type'																, .T. }, ;  //X3_TITENG
	{ 'Tipo da Ordem Financeira'											, .F. }, ;  //X3_DESCRIC
	{ 'Tipo de la orden Financ'												, .T. }, ;  //X3_DESCSPA
	{ 'Finance Order Type'													, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ "Pertence('12')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '1=Recebimento;2=Pagamento'											, .F. }, ;  //X3_CBOX
	{ '1=Cobro;2=Pago'														, .T. }, ;  //X3_CBOXSPA
	{ '1=Receipt;2=Payment'													, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN5'																	, .F. }, ;  //X3_ARQUIVO
	{ '05'																	, .F. }, ;  //X3_ORDEM
	{ 'NN5_FORMA'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Forma'																, .F. }, ;  //X3_TITULO
	{ 'Forma'																, .T. }, ;  //X3_TITSPA
	{ 'Method'																, .T. }, ;  //X3_TITENG
	{ '1=Normal;2=Antecipada'												, .F. }, ;  //X3_DESCRIC
	{ '1=Normal;2=Anticipada'												, .T. }, ;  //X3_DESCSPA
	{ '1=Regular;2=Anticipated'												, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ "Pertence('12')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "'1'"																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(132) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '1=Normal;2=Antecipada'												, .F. }, ;  //X3_CBOX
	{ '1=Normal;2=Anticipada'												, .T. }, ;  //X3_CBOXSPA
	{ '1=Regular;2=Anticipated'												, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN5'																	, .F. }, ;  //X3_ARQUIVO
	{ '06'																	, .F. }, ;  //X3_ORDEM
	{ 'NN5_CODCTR'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Contrato'															, .F. }, ;  //X3_TITULO
	{ 'Contrato'															, .T. }, ;  //X3_TITSPA
	{ 'Contract'															, .T. }, ;  //X3_TITENG
	{ 'Codigo do Contrato'													, .F. }, ;  //X3_DESCRIC
	{ 'Codigo del contrato'													, .T. }, ;  //X3_DESCSPA
	{ 'Contract Code'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN5'																	, .F. }, ;  //X3_ARQUIVO
	{ '07'																	, .F. }, ;  //X3_ORDEM
	{ 'NN5_CODFIX'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 3																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Fixacao'																, .F. }, ;  //X3_TITULO
	{ 'Fijacion'															, .T. }, ;  //X3_TITSPA
	{ 'Fixing'																, .T. }, ;  //X3_TITENG
	{ 'Codigo da Fixacao'													, .F. }, ;  //X3_DESCRIC
	{ 'Codigo de la fijacion'												, .T. }, ;  //X3_DESCSPA
	{ 'Fixing Code'															, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ 'S'																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN5'																	, .F. }, ;  //X3_ARQUIVO
	{ '08'																	, .F. }, ;  //X3_ORDEM
	{ 'NN5_MOEDA'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Moeda'																, .F. }, ;  //X3_TITULO
	{ 'Moneda'																, .T. }, ;  //X3_TITSPA
	{ 'Currency'															, .T. }, ;  //X3_TITENG
	{ 'Codigo da Moeda'														, .F. }, ;  //X3_DESCRIC
	{ 'Codigo de la moneda'													, .T. }, ;  //X3_DESCSPA
	{ 'Currency Code'														, .T. }, ;  //X3_DESCENG
	{ '@E 99'																, .F. }, ;  //X3_PICTURE
	{ 'OGX010Moed(M->NN5_MOEDA)'											, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ '1'																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN5'																	, .F. }, ;  //X3_ARQUIVO
	{ '09'																	, .F. }, ;  //X3_ORDEM
	{ 'NN5_DTEXEC'															, .F. }, ;  //X3_CAMPO
	{ 'D'																	, .F. }, ;  //X3_TIPO
	{ 8																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Dt.Exec.'															, .F. }, ;  //X3_TITULO
	{ 'Fch.Ejec.'															, .T. }, ;  //X3_TITSPA
	{ 'Execution Dt'														, .T. }, ;  //X3_TITENG
	{ 'Data de Execucao'													, .F. }, ;  //X3_DESCRIC
	{ 'Fecha de ejecucion'													, .T. }, ;  //X3_DESCSPA
	{ 'Execution Date'														, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN5'																	, .F. }, ;  //X3_ARQUIVO
	{ '10'																	, .F. }, ;  //X3_ORDEM
	{ 'NN5_QTDFIN'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 12																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Qtd. P/R'															, .F. }, ;  //X3_TITULO
	{ 'Cant. P/R'															, .T. }, ;  //X3_TITSPA
	{ 'P/R Qty.'															, .T. }, ;  //X3_TITENG
	{ 'Quantidade para P/R'													, .F. }, ;  //X3_DESCRIC
	{ 'Cantidad para P/R'													, .T. }, ;  //X3_DESCSPA
	{ 'P/R Quantity'														, .T. }, ;  //X3_DESCENG
	{ '@E 999,999,999.99'													, .F. }, ;  //X3_PICTURE
	{ 'Positivo()'															, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN5'																	, .F. }, ;  //X3_ARQUIVO
	{ '12'																	, .F. }, ;  //X3_ORDEM
	{ 'NN5_VLRUNI'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Val.Unit.'															, .F. }, ;  //X3_TITULO
	{ 'Val.Unit.'															, .T. }, ;  //X3_TITSPA
	{ 'Unit Value'															, .T. }, ;  //X3_TITENG
	{ 'Valor Unitario'														, .F. }, ;  //X3_DESCRIC
	{ 'Valor unitario'														, .T. }, ;  //X3_DESCSPA
	{ 'Unit Value'															, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN5'																	, .F. }, ;  //X3_ARQUIVO
	{ '13'																	, .F. }, ;  //X3_ORDEM
	{ 'NN5_VRFIXT'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vr.Fix.Total'														, .F. }, ;  //X3_TITULO
	{ 'Vl.Fij.Total'														, .T. }, ;  //X3_TITSPA
	{ 'Tot Fix Val'															, .T. }, ;  //X3_TITENG
	{ 'Vr. Fixado Total'													, .F. }, ;  //X3_DESCRIC
	{ 'Vl. Fijado total'													, .T. }, ;  //X3_DESCSPA
	{ 'Total Fixed Value'													, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(132) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'S'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'S'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN5'																	, .F. }, ;  //X3_ARQUIVO
	{ '14'																	, .F. }, ;  //X3_ORDEM
	{ 'NN5_FRETE'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vr.Ref.Frete'														, .F. }, ;  //X3_TITULO
	{ 'Vl.Ref.Flete'														, .T. }, ;  //X3_TITSPA
	{ 'FrghtRefVal'															, .T. }, ;  //X3_TITENG
	{ 'Vr. OP/OR Ref. Frete'												, .F. }, ;  //X3_DESCRIC
	{ 'Vl. OP/OR Ref. Flete'												, .T. }, ;  //X3_DESCSPA
	{ 'Freight Ref. OP/OR Val'												, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(132) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'S'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'S'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN5'																	, .F. }, ;  //X3_ARQUIVO
	{ '15'																	, .F. }, ;  //X3_ORDEM
	{ 'NN5_SEGURO'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vr.Ref.Segu.'														, .F. }, ;  //X3_TITULO
	{ 'Vl.Ref.Segu.'														, .T. }, ;  //X3_TITSPA
	{ 'InsurRefVal'															, .T. }, ;  //X3_TITENG
	{ 'Vr. OP/OR Ref. Seguro'												, .F. }, ;  //X3_DESCRIC
	{ 'Vl. OP/OR Ref. Seguro'												, .T. }, ;  //X3_DESCSPA
	{ 'Insurance Ref OP/OR Val'												, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(132) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'S'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'S'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN5'																	, .F. }, ;  //X3_ARQUIVO
	{ '16'																	, .F. }, ;  //X3_ORDEM
	{ 'NN5_DESPES'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vr.Ref.Desp.'														, .F. }, ;  //X3_TITULO
	{ 'Vl.Ref.Gast.'														, .T. }, ;  //X3_TITSPA
	{ 'Exp.Ref.Val.'														, .T. }, ;  //X3_TITENG
	{ 'Vr. OP/OR Ref.Despesa'												, .F. }, ;  //X3_DESCRIC
	{ 'Vl. OP/OR Ref.Gastos'												, .T. }, ;  //X3_DESCSPA
	{ 'Expense Ref. OP/OR Val'												, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(132) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'S'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'S'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN5'																	, .F. }, ;  //X3_ARQUIVO
	{ '17'																	, .F. }, ;  //X3_ORDEM
	{ 'NN5_VLRTOT'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Val.Total'															, .F. }, ;  //X3_TITULO
	{ 'Val.Total'															, .T. }, ;  //X3_TITSPA
	{ 'Total Value'															, .T. }, ;  //X3_TITENG
	{ 'Valor Total'															, .F. }, ;  //X3_DESCRIC
	{ 'Valor total'															, .T. }, ;  //X3_DESCSPA
	{ 'Total Value'															, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN5'																	, .F. }, ;  //X3_ARQUIVO
	{ '18'																	, .F. }, ;  //X3_ORDEM
	{ 'NN5_PERJUR'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 8																		, .F. }, ;  //X3_TAMANHO
	{ 4																		, .F. }, ;  //X3_DECIMAL
	{ '% Juros'																, .F. }, ;  //X3_TITULO
	{ '% Interes'															, .T. }, ;  //X3_TITSPA
	{ 'Interest %'															, .T. }, ;  //X3_TITENG
	{ 'Percentual de Juros'													, .F. }, ;  //X3_DESCRIC
	{ 'Porcentaje de interes'												, .T. }, ;  //X3_DESCSPA
	{ 'Interest Percent'													, .T. }, ;  //X3_DESCENG
	{ '@E 999.9999'															, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN5'																	, .F. }, ;  //X3_ARQUIVO
	{ '19'																	, .F. }, ;  //X3_ORDEM
	{ 'NN5_STATUS'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Status'																, .F. }, ;  //X3_TITULO
	{ 'Estatus'																, .T. }, ;  //X3_TITSPA
	{ 'Status'																, .T. }, ;  //X3_TITENG
	{ 'Status da Ordem Financeir'											, .F. }, ;  //X3_DESCRIC
	{ 'Estatus de la orden Finan'											, .T. }, ;  //X3_DESCSPA
	{ 'Finance Order Status'												, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ "Pertence('123')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "'1'"																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '1=Programada;2=Parciamente Executada;3=Totalmente Executada'			, .F. }, ;  //X3_CBOX
	{ '1=Programada;2=Parciamente ejecutada;3=Totalmente ejecutada'			, .T. }, ;  //X3_CBOXSPA
	{ '1=Programmed;2=Parcially Executed;3=Totally Executed'				, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN5'																	, .F. }, ;  //X3_ARQUIVO
	{ '20'																	, .F. }, ;  //X3_ORDEM
	{ 'NN5_CONPAG'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 3																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Cond. Pagto'															, .F. }, ;  //X3_TITULO
	{ 'Cond. Pago'															, .T. }, ;  //X3_TITSPA
	{ 'Pymt. Cond.'															, .T. }, ;  //X3_TITENG
	{ 'Condicao de pagto'													, .F. }, ;  //X3_DESCRIC
	{ 'Condicion de pago'													, .T. }, ;  //X3_DESCSPA
	{ 'Payment Condition'													, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('SE4')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'SE4'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ 'S'																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN5'																	, .F. }, ;  //X3_ARQUIVO
	{ '21'																	, .F. }, ;  //X3_ORDEM
	{ 'NN5_TPLIQ'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'TP.Liquidaca'														, .F. }, ;  //X3_TITULO
	{ 'TP.Liquidac'															, .T. }, ;  //X3_TITSPA
	{ 'Settl. Tp.'															, .T. }, ;  //X3_TITENG
	{ 'Tp.Sel.Tits.P/Liquidação'											, .F. }, ;  //X3_DESCRIC
	{ 'Tp.Sel.Tits.P/Liquidac.'												, .T. }, ;  //X3_DESCSPA
	{ 'Tp.Sel.Bill for Settlem.'											, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "VAZIO() .OR. PERTEMCE('1')"											, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(132) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '1=Atual'																, .F. }, ;  //X3_CBOX
	{ '1=Actual'															, .T. }, ;  //X3_CBOXSPA
	{ '1=Current'															, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'S'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'S'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN5'																	, .F. }, ;  //X3_ARQUIVO
	{ '22'																	, .F. }, ;  //X3_ORDEM
	{ 'NN5_VRACRE'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 16																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vr. Acresc.'															, .F. }, ;  //X3_TITULO
	{ 'Vl. Aument.'															, .T. }, ;  //X3_TITSPA
	{ 'Increase Val'														, .T. }, ;  //X3_TITENG
	{ 'Vr. Acrescimo da OP/OR'												, .F. }, ;  //X3_DESCRIC
	{ 'Vl. Aumento de la OP/OR'												, .T. }, ;  //X3_DESCSPA
	{ 'OP/OR Increase Value'												, .T. }, ;  //X3_DESCENG
	{ '@E 9,999,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(132) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'S'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'S'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN5'																	, .F. }, ;  //X3_ARQUIVO
	{ '23'																	, .F. }, ;  //X3_ORDEM
	{ 'NN5_VRDECR'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 16																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vr. Decresc.'														, .F. }, ;  //X3_TITULO
	{ 'Vl. Decrem.'															, .T. }, ;  //X3_TITSPA
	{ 'Decreas. Val'														, .T. }, ;  //X3_TITENG
	{ 'Vr. Derescimo da OP/OR'												, .F. }, ;  //X3_DESCRIC
	{ 'Vl. Decremento de OP/OR'												, .T. }, ;  //X3_DESCSPA
	{ 'OP/OR Decrease Value'												, .T. }, ;  //X3_DESCENG
	{ '@E 9,999,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(132) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'S'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'S'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NN6
//
aAdd( aSX3, { ;
	{ 'NN6'																	, .F. }, ;  //X3_ARQUIVO
	{ '01'																	, .F. }, ;  //X3_ORDEM
	{ 'NN6_FILIAL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Filial'																, .F. }, ;  //X3_TITULO
	{ 'Sucursal'															, .T. }, ;  //X3_TITSPA
	{ 'Branch'																, .T. }, ;  //X3_TITENG
	{ 'Filial'																, .F. }, ;  //X3_DESCRIC
	{ 'Sucursal'															, .T. }, ;  //X3_DESCSPA
	{ 'Branch'																, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '033'																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN6'																	, .F. }, ;  //X3_ARQUIVO
	{ '02'																	, .F. }, ;  //X3_ORDEM
	{ 'NN6_CODOPG'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Código'																, .F. }, ;  //X3_TITULO
	{ 'Codigo'																, .T. }, ;  //X3_TITSPA
	{ 'Code'																, .T. }, ;  //X3_TITENG
	{ 'Codigo da Ordem de Pagame'											, .F. }, ;  //X3_DESCRIC
	{ 'Codigo de orden de pago'												, .T. }, ;  //X3_DESCSPA
	{ 'Payment Order Code'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('NN5')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN6'																	, .F. }, ;  //X3_ARQUIVO
	{ '03'																	, .F. }, ;  //X3_ORDEM
	{ 'NN6_ITEM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Item'																, .F. }, ;  //X3_TITULO
	{ 'Item'																, .T. }, ;  //X3_TITSPA
	{ 'Item'																, .T. }, ;  //X3_TITENG
	{ 'Item da Ordem de Pagament'											, .F. }, ;  //X3_DESCRIC
	{ 'Item de orden de pago'												, .T. }, ;  //X3_DESCSPA
	{ 'Payment Order Item'													, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN6'																	, .F. }, ;  //X3_ARQUIVO
	{ '04'																	, .F. }, ;  //X3_ORDEM
	{ 'NN6_CODFAV'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Favorecido'															, .F. }, ;  //X3_TITULO
	{ 'Favorecido'															, .T. }, ;  //X3_TITSPA
	{ 'Beneficiary'															, .T. }, ;  //X3_TITENG
	{ 'Codigo do Favorecido'												, .F. }, ;  //X3_DESCRIC
	{ 'Codigo del favorecido'												, .T. }, ;  //X3_DESCSPA
	{ 'Beneficiary Code'													, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'NJ0'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN6'																	, .F. }, ;  //X3_ARQUIVO
	{ '05'																	, .F. }, ;  //X3_ORDEM
	{ 'NN6_LOJFAV'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Loja'																, .F. }, ;  //X3_TITULO
	{ 'Tienda'																, .T. }, ;  //X3_TITSPA
	{ 'Store'																, .T. }, ;  //X3_TITENG
	{ 'Codigo da Loja'														, .F. }, ;  //X3_DESCRIC
	{ 'Codigo de la tienda'													, .T. }, ;  //X3_DESCSPA
	{ 'Store Code'															, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '002'																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN6'																	, .F. }, ;  //X3_ARQUIVO
	{ '06'																	, .F. }, ;  //X3_ORDEM
	{ 'NN6_NOMFAV'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 40																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Nome Fav.'															, .F. }, ;  //X3_TITULO
	{ 'Nombre Fav.'															, .T. }, ;  //X3_TITSPA
	{ 'Benef.Name'															, .T. }, ;  //X3_TITENG
	{ 'Nome do Favorecido'													, .F. }, ;  //X3_DESCRIC
	{ 'Nombre del favorecido'												, .T. }, ;  //X3_DESCSPA
	{ 'Beneficiary Name'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "If(Inclui,' ',Posicione('NJ0',1,xFilial('NJ0')+NN6->(NN6_CODFAV+NN6_LOJFAV),'NJ0_NOME'))", .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'V'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ "Posicione('NJ0',1,xFilial('NJ0')+NN7->(NN6_CODFAV+NN6_LOJFAV),'NJ0_NOME')", .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN6'																	, .F. }, ;  //X3_ARQUIVO
	{ '07'																	, .F. }, ;  //X3_ORDEM
	{ 'NN6_NLJFAV'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 25																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Nome Loj.'															, .F. }, ;  //X3_TITULO
	{ 'Nombre Tiend'														, .T. }, ;  //X3_TITSPA
	{ 'Store Name'															, .T. }, ;  //X3_TITENG
	{ 'Nome da Loja'														, .F. }, ;  //X3_DESCRIC
	{ 'Nombre de la tienda'													, .T. }, ;  //X3_DESCSPA
	{ 'Store Name'															, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "If(Inclui,' ',Posicione('NJ0',1,xFilial('NJ0')+NN6->(NN6_CODFAV+NN6_LOJFAV),'NJ0_NOMLOJ'))", .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'V'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ "Posicione('NJ0',1,xFilial('NJ0')+NN6->(NN6_CODFAV+NN6_LOJFAV),'NJ0_NOMLOJ')", .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN6'																	, .F. }, ;  //X3_ARQUIVO
	{ '08'																	, .F. }, ;  //X3_ORDEM
	{ 'NN6_NATFIN'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 10																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Nat. Fin.'															, .F. }, ;  //X3_TITULO
	{ 'Mod. Fin.'															, .T. }, ;  //X3_TITSPA
	{ 'Fin.Class'															, .T. }, ;  //X3_TITENG
	{ 'Natureza Financeira'													, .F. }, ;  //X3_DESCRIC
	{ 'Modalidad financiera'												, .T. }, ;  //X3_DESCSPA
	{ 'Finance Class'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('SED') .and. FinVldNat( .F., M->NN6_NATFIN, 2 )"			, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'SED'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN6'																	, .F. }, ;  //X3_ARQUIVO
	{ '09'																	, .F. }, ;  //X3_ORDEM
	{ 'NN6_VALOR'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Valor'																, .F. }, ;  //X3_TITULO
	{ 'Valor'																, .T. }, ;  //X3_TITSPA
	{ 'Value'																, .T. }, ;  //X3_TITENG
	{ 'Valor para Pagamento'												, .F. }, ;  //X3_DESCRIC
	{ 'Valor para pago'														, .T. }, ;  //X3_DESCSPA
	{ 'Payment Value'														, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN6'																	, .F. }, ;  //X3_ARQUIVO
	{ '10'																	, .F. }, ;  //X3_ORDEM
	{ 'NN6_CODBCO'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 3																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Banco'																, .F. }, ;  //X3_TITULO
	{ 'Banco'																, .T. }, ;  //X3_TITSPA
	{ 'Bank'																, .T. }, ;  //X3_TITENG
	{ 'Codigo do Banco'														, .F. }, ;  //X3_DESCRIC
	{ 'Codigo del banco'													, .T. }, ;  //X3_DESCSPA
	{ 'Bank Code'															, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('SX5','K6'+M->NN6_CODBCO)"									, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'NN01'																, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '007'																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN6'																	, .F. }, ;  //X3_ARQUIVO
	{ '10'																	, .F. }, ;  //X3_ORDEM
	{ 'NN6_DATVNC'															, .F. }, ;  //X3_CAMPO
	{ 'D'																	, .F. }, ;  //X3_TIPO
	{ 8																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Dt.Vencto.'															, .F. }, ;  //X3_TITULO
	{ ''																	, .T. }, ;  //X3_TITSPA
	{ ''																	, .T. }, ;  //X3_TITENG
	{ 'Data de Vencimento'													, .F. }, ;  //X3_DESCRIC
	{ ''																	, .T. }, ;  //X3_DESCSPA
	{ ''																	, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ '!M->NN6_DATVNC < DDATABASE'											, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 0																		, .F. }, ;  //X3_NIVEL
	{ Chr(147) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ 'S'																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ ''																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ ''																	, .F. }, ;  //X3_POSLGT
	{ ''																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ ''																	, .F. }, ;  //X3_MODAL
	{ ''																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN6'																	, .F. }, ;  //X3_ARQUIVO
	{ '11'																	, .F. }, ;  //X3_ORDEM
	{ 'NN6_CODAGE'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 5																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Agencia'																, .F. }, ;  //X3_TITULO
	{ 'Agencia'																, .T. }, ;  //X3_TITSPA
	{ 'Branch'																, .T. }, ;  //X3_TITENG
	{ 'Codigo da Agencia'													, .F. }, ;  //X3_DESCRIC
	{ 'Codigo de la agencia'												, .T. }, ;  //X3_DESCSPA
	{ 'Branch Code'															, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '008'																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN6'																	, .F. }, ;  //X3_ARQUIVO
	{ '12'																	, .F. }, ;  //X3_ORDEM
	{ 'NN6_DVAGE'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'DV Agencia'															, .F. }, ;  //X3_TITULO
	{ 'DV Agencia'															, .T. }, ;  //X3_TITSPA
	{ 'Branch DV'															, .T. }, ;  //X3_TITENG
	{ 'Digito Verificador da Age'											, .F. }, ;  //X3_DESCRIC
	{ 'Digito verificador de Age'											, .T. }, ;  //X3_DESCSPA
	{ 'Branch Verifying Digit'												, .T. }, ;  //X3_DESCENG
	{ 'X'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN6'																	, .F. }, ;  //X3_ARQUIVO
	{ '13'																	, .F. }, ;  //X3_ORDEM
	{ 'NN6_CODCTA'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 10																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Conta'																, .F. }, ;  //X3_TITULO
	{ 'Cuenta'																, .T. }, ;  //X3_TITSPA
	{ 'Account'																, .T. }, ;  //X3_TITENG
	{ 'Codigo da Conta'														, .F. }, ;  //X3_DESCRIC
	{ 'Codigo de la cuenta'													, .T. }, ;  //X3_DESCSPA
	{ 'Account Code'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '009'																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN6'																	, .F. }, ;  //X3_ARQUIVO
	{ '14'																	, .F. }, ;  //X3_ORDEM
	{ 'NN6_DVCTA'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'DV Conta'															, .F. }, ;  //X3_TITULO
	{ 'DV Cuenta'															, .T. }, ;  //X3_TITSPA
	{ 'Account DV'															, .T. }, ;  //X3_TITENG
	{ 'Digito Verificador da Con'											, .F. }, ;  //X3_DESCRIC
	{ 'Digito verificador de Cta'											, .T. }, ;  //X3_DESCSPA
	{ 'Account Verifying Digit'												, .T. }, ;  //X3_DESCENG
	{ 'X'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ 'S'																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN6'																	, .F. }, ;  //X3_ARQUIVO
	{ '15'																	, .F. }, ;  //X3_ORDEM
	{ 'NN6_CSSCRD'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Cessao Crd.'															, .F. }, ;  //X3_TITULO
	{ 'Conces Crd.'															, .T. }, ;  //X3_TITSPA
	{ 'Cred. Grant'															, .T. }, ;  //X3_TITENG
	{ 'Codigo da Cessao de Credi'											, .F. }, ;  //X3_DESCRIC
	{ 'Codigo de Conces de Cred'											, .T. }, ;  //X3_DESCSPA
	{ 'Credit Grant Code'													, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN6'																	, .F. }, ;  //X3_ARQUIVO
	{ '16'																	, .F. }, ;  //X3_ORDEM
	{ 'NN6_RECLIQ'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 12																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Liquid.Reg.'															, .F. }, ;  //X3_TITULO
	{ 'Liquid.Reg.'															, .T. }, ;  //X3_TITSPA
	{ 'Net Record'															, .T. }, ;  //X3_TITENG
	{ 'Nr.Registro C.Pagar'													, .F. }, ;  //X3_DESCRIC
	{ 'Nº Registro C.Pagar'													, .T. }, ;  //X3_DESCSPA
	{ 'Record No. C. Pay'													, .T. }, ;  //X3_DESCENG
	{ '999999999999'														, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN6'																	, .F. }, ;  //X3_ARQUIVO
	{ '17'																	, .F. }, ;  //X3_ORDEM
	{ 'NN6_STATUS'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Status'																, .F. }, ;  //X3_TITULO
	{ 'Estatus'																, .T. }, ;  //X3_TITSPA
	{ 'Status'																, .T. }, ;  //X3_TITENG
	{ 'Status do Item da OP'												, .F. }, ;  //X3_DESCRIC
	{ 'Estatus del item de la OP'											, .T. }, ;  //X3_DESCSPA
	{ 'OP Item Status'														, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ "Pertence('12')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "'1'"																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '1=Programada;2=Executada'											, .F. }, ;  //X3_CBOX
	{ '1=Programada;2=Ejecutada'											, .T. }, ;  //X3_CBOXSPA
	{ '1=Scheduled;2=Executed'												, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NN7
//
aAdd( aSX3, { ;
	{ 'NN7'																	, .F. }, ;  //X3_ARQUIVO
	{ '01'																	, .F. }, ;  //X3_ORDEM
	{ 'NN7_FILIAL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Filial'																, .F. }, ;  //X3_TITULO
	{ 'Sucursal'															, .T. }, ;  //X3_TITSPA
	{ 'Branch'																, .T. }, ;  //X3_TITENG
	{ 'Filial'																, .F. }, ;  //X3_DESCRIC
	{ 'Sucursal'															, .T. }, ;  //X3_DESCSPA
	{ 'Branch'																, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '033'																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN7'																	, .F. }, ;  //X3_ARQUIVO
	{ '02'																	, .F. }, ;  //X3_ORDEM
	{ 'NN7_CODCTR'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Contrato'															, .F. }, ;  //X3_TITULO
	{ 'Contrato'															, .T. }, ;  //X3_TITSPA
	{ 'Contract'															, .T. }, ;  //X3_TITENG
	{ 'Codigo do Contrato'													, .F. }, ;  //X3_DESCRIC
	{ 'Codigo del contrato'													, .T. }, ;  //X3_DESCSPA
	{ 'Contract Code'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('NJR')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'NJR'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN7'																	, .F. }, ;  //X3_ARQUIVO
	{ '03'																	, .F. }, ;  //X3_ORDEM
	{ 'NN7_ITEM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 3																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Item'																, .F. }, ;  //X3_TITULO
	{ 'Item'																, .T. }, ;  //X3_TITSPA
	{ 'Item'																, .T. }, ;  //X3_TITENG
	{ 'Item da Previsao'													, .F. }, ;  //X3_DESCRIC
	{ 'Item de la prevision'												, .T. }, ;  //X3_DESCSPA
	{ 'Prevision Item'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN7'																	, .F. }, ;  //X3_ARQUIVO
	{ '04'																	, .F. }, ;  //X3_ORDEM
	{ 'NN7_PARCEL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Parcela'																, .F. }, ;  //X3_TITULO
	{ 'Cuota'																, .T. }, ;  //X3_TITSPA
	{ 'Installment'															, .T. }, ;  //X3_TITENG
	{ 'Numero da Parcela'													, .F. }, ;  //X3_DESCRIC
	{ 'Numero de la cuota'													, .T. }, ;  //X3_DESCSPA
	{ 'Installment Number'													, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN7'																	, .F. }, ;  //X3_ARQUIVO
	{ '04'																	, .F. }, ;  //X3_ORDEM
	{ 'NN7_CODCOM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Cod.Comp.'															, .F. }, ;  //X3_TITULO
	{ 'Cod.Comp.'															, .T. }, ;  //X3_TITSPA
	{ 'Cod.Comp.'															, .T. }, ;  //X3_TITENG
	{ 'Codigo do Componente'												, .F. }, ;  //X3_DESCRIC
	{ 'Codigo do Componente'												, .T. }, ;  //X3_DESCSPA
	{ 'Codigo do Componente'												, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(146) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ 'S'																	, .F. }, ;  //X3_TRIGGER
	{ 'S'																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ ''																	, .F. }, ;  //X3_IDXSRV
	{ 'N'																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ ''																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ ''																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN7'																	, .F. }, ;  //X3_ARQUIVO
	{ '05'																	, .F. }, ;  //X3_ORDEM
	{ 'NN7_DTVENC'															, .F. }, ;  //X3_CAMPO
	{ 'D'																	, .F. }, ;  //X3_TIPO
	{ 8																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Dt. Vencto'															, .F. }, ;  //X3_TITULO
	{ 'Fch. Vencto'															, .T. }, ;  //X3_TITSPA
	{ 'Due Date'															, .T. }, ;  //X3_TITENG
	{ 'Data de Vencimento'													, .F. }, ;  //X3_DESCRIC
	{ 'Fecha de vencimiento'												, .T. }, ;  //X3_DESCSPA
	{ 'Due Date'															, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ 'dDataBase'															, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN7'																	, .F. }, ;  //X3_ARQUIVO
	{ '05'																	, .F. }, ;  //X3_ORDEM
	{ 'NN7_DESCOM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 30																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Des.Compont.'														, .F. }, ;  //X3_TITULO
	{ 'Des.Compont.'														, .T. }, ;  //X3_TITSPA
	{ 'Des.Compont.'														, .T. }, ;  //X3_TITENG
	{ 'Descrição Componente'												, .F. }, ;  //X3_DESCRIC
	{ 'Descrição Componente'												, .T. }, ;  //X3_DESCSPA
	{ 'Descrição Componente'												, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "IF(INCLUI,'',POSICIONE('NK7',1,XFILIAL('NK7')+NN7->NN7_CODCOM,'NK7_DESCRI'))", .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(146) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ 'S'																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ "Posicione('NK7',1,xFilial('NK7')+NN7->NN7_CODCOM,'NK7_DESCRI')"		, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ ''																	, .F. }, ;  //X3_IDXSRV
	{ 'N'																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ ''																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ ''																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN7'																	, .F. }, ;  //X3_ARQUIVO
	{ '06'																	, .F. }, ;  //X3_ORDEM
	{ 'NN7_VALOR'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Valor'																, .F. }, ;  //X3_TITULO
	{ 'Valor'																, .T. }, ;  //X3_TITSPA
	{ 'Value'																, .T. }, ;  //X3_TITENG
	{ 'Valor da Previsao'													, .F. }, ;  //X3_DESCRIC
	{ 'Valor de la prevision'												, .T. }, ;  //X3_DESCSPA
	{ 'Prevision Value'														, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN7'																	, .F. }, ;  //X3_ARQUIVO
	{ '06'																	, .F. }, ;  //X3_ORDEM
	{ 'NN7_ITMCOM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 4																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Item Comp.'															, .F. }, ;  //X3_TITULO
	{ 'Item Comp.'															, .T. }, ;  //X3_TITSPA
	{ 'Item Comp.'															, .T. }, ;  //X3_TITENG
	{ 'Item do Componente'													, .F. }, ;  //X3_DESCRIC
	{ 'Item do Componente'													, .T. }, ;  //X3_DESCSPA
	{ 'Item do Componente'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(146) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ 'S'																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ ''																	, .F. }, ;  //X3_IDXSRV
	{ 'N'																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ ''																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ ''																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN7'																	, .F. }, ;  //X3_ARQUIVO
	{ '07'																	, .F. }, ;  //X3_ORDEM
	{ 'NN7_CODBCO'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 3																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Banco'																, .F. }, ;  //X3_TITULO
	{ 'Banco'																, .T. }, ;  //X3_TITSPA
	{ 'Bank'																, .T. }, ;  //X3_TITENG
	{ 'Codigo do Banco'														, .F. }, ;  //X3_DESCRIC
	{ 'Codigo del banco'													, .T. }, ;  //X3_DESCSPA
	{ 'Bank Code'															, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('SX5','K6'+GDFieldGet('NN7_CODBCO'))"						, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'NN0'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '007'																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN7'																	, .F. }, ;  //X3_ARQUIVO
	{ '08'																	, .F. }, ;  //X3_ORDEM
	{ 'NN7_CODAGE'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 5																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Agencia'																, .F. }, ;  //X3_TITULO
	{ 'Agencia'																, .T. }, ;  //X3_TITSPA
	{ 'Branch'																, .T. }, ;  //X3_TITENG
	{ 'Codigo da Agencia'													, .F. }, ;  //X3_DESCRIC
	{ 'Codigo de la agencia'												, .T. }, ;  //X3_DESCSPA
	{ 'Branch Code'															, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '008'																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN7'																	, .F. }, ;  //X3_ARQUIVO
	{ '09'																	, .F. }, ;  //X3_ORDEM
	{ 'NN7_DVAGE'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'DV Agencia'															, .F. }, ;  //X3_TITULO
	{ 'DV Agencia'															, .T. }, ;  //X3_TITSPA
	{ 'Branch VD'															, .T. }, ;  //X3_TITENG
	{ 'Digito Verificador da Age'											, .F. }, ;  //X3_DESCRIC
	{ 'Digito verificador de Age'											, .T. }, ;  //X3_DESCSPA
	{ 'Branch Verifying Digit'												, .T. }, ;  //X3_DESCENG
	{ 'X'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN7'																	, .F. }, ;  //X3_ARQUIVO
	{ '10'																	, .F. }, ;  //X3_ORDEM
	{ 'NN7_CODCTA'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 10																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Conta'																, .F. }, ;  //X3_TITULO
	{ 'Cuenta'																, .T. }, ;  //X3_TITSPA
	{ 'Account'																, .T. }, ;  //X3_TITENG
	{ 'Codigo da Conta'														, .F. }, ;  //X3_DESCRIC
	{ 'Codigo de la cuenta'													, .T. }, ;  //X3_DESCSPA
	{ 'Account Code'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '009'																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN7'																	, .F. }, ;  //X3_ARQUIVO
	{ '11'																	, .F. }, ;  //X3_ORDEM
	{ 'NN7_DVCTA'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'DV Conta'															, .F. }, ;  //X3_TITULO
	{ 'DV Cuenta'															, .T. }, ;  //X3_TITSPA
	{ 'Account VD'															, .T. }, ;  //X3_TITENG
	{ 'Digito Verificador da Con'											, .F. }, ;  //X3_DESCRIC
	{ 'Digito verificador de Cta'											, .T. }, ;  //X3_DESCSPA
	{ 'Account Verifying Digit'												, .T. }, ;  //X3_DESCENG
	{ 'X'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN7'																	, .F. }, ;  //X3_ARQUIVO
	{ '12'																	, .F. }, ;  //X3_ORDEM
	{ 'NN7_CODFAV'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Favorecido'															, .F. }, ;  //X3_TITULO
	{ 'Favorecido'															, .T. }, ;  //X3_TITSPA
	{ 'Beneficiary'															, .T. }, ;  //X3_TITENG
	{ 'Codigo do Favorecido'												, .F. }, ;  //X3_DESCRIC
	{ 'Codigo del favorecido'												, .T. }, ;  //X3_DESCSPA
	{ 'Beneficiary Code'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'NJ0'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '001'																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN7'																	, .F. }, ;  //X3_ARQUIVO
	{ '13'																	, .F. }, ;  //X3_ORDEM
	{ 'NN7_LOJFAV'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Loja'																, .F. }, ;  //X3_TITULO
	{ 'Tienda'																, .T. }, ;  //X3_TITSPA
	{ 'Store'																, .T. }, ;  //X3_TITENG
	{ 'Codigo da Loja'														, .F. }, ;  //X3_DESCRIC
	{ 'Codigo de la tienda'													, .T. }, ;  //X3_DESCSPA
	{ 'Store Code'															, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('NJ0',GDFieldGet('NN7_CODFAV')+GDFieldGet('NN7_LOJFAV'))"		, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ 'S'																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '002'																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN7'																	, .F. }, ;  //X3_ARQUIVO
	{ '14'																	, .F. }, ;  //X3_ORDEM
	{ 'NN7_NOMFAV'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 40																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Nome Fav.'															, .F. }, ;  //X3_TITULO
	{ 'Nombre Fav.'															, .T. }, ;  //X3_TITSPA
	{ 'Ben. Name'															, .T. }, ;  //X3_TITENG
	{ 'Nome do Favorecido'													, .F. }, ;  //X3_DESCRIC
	{ 'Nombre del favorecido'												, .T. }, ;  //X3_DESCSPA
	{ 'Beneficiary Name'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "IF(INCLUI,' ',POSICIONE('NJ0',1,XFILIAL('NJ0')+ NN7->(NN7_CODFAV+NN7_LOJFAV),'NJ0_NOME'))", .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'V'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ "POSICIONE('NJ0',1,XFILIAL('NJ0')+ NN7->(NN7_CODFAV+NN7_LOJFAV),'NJ0_NOME')", .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN7'																	, .F. }, ;  //X3_ARQUIVO
	{ '15'																	, .F. }, ;  //X3_ORDEM
	{ 'NN7_NLJFAV'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 20																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Nome Loj.'															, .F. }, ;  //X3_TITULO
	{ 'Nombre Tiend'														, .T. }, ;  //X3_TITSPA
	{ 'Store Name'															, .T. }, ;  //X3_TITENG
	{ 'Nome da Loja'														, .F. }, ;  //X3_DESCRIC
	{ 'Nombre de la tienda'													, .T. }, ;  //X3_DESCSPA
	{ 'Store Name'															, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "IF(INCLUI,' ',POSICIONE('NJ0',1,XFILIAL('NJ0')+ NN7->(NN7_CODFAV+NN7_LOJFAV),'NJ0_NOMLOJ'))", .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'V'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ "POSICIONE('NJ0',1,XFILIAL('NJ0')+ NN7->(NN7_CODFAV+NN7_LOJFAV),'NJ0_NOMLOJ')", .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN7'																	, .F. }, ;  //X3_ARQUIVO
	{ '16'																	, .F. }, ;  //X3_ORDEM
	{ 'NN7_NATURE'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 10																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'natureza'															, .F. }, ;  //X3_TITULO
	{ 'modalidad'															, .T. }, ;  //X3_TITSPA
	{ 'Nature'																, .T. }, ;  //X3_TITENG
	{ 'Codigo da natureza'													, .F. }, ;  //X3_DESCRIC
	{ 'Codigo de la modalidad'												, .T. }, ;  //X3_DESCSPA
	{ 'Nature Code'															, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ 'FinVldNat( .F., M->NN7_NATURE,2)'									, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'SED'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN7'																	, .F. }, ;  //X3_ARQUIVO
	{ '17'																	, .F. }, ;  //X3_ORDEM
	{ 'NN7_CCD'																, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 9																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'C.Custo Deb.'														, .F. }, ;  //X3_TITULO
	{ 'C.Costo Deb'															, .T. }, ;  //X3_TITSPA
	{ 'Debit C.Cent'														, .T. }, ;  //X3_TITENG
	{ 'C.Custo a Debito'													, .F. }, ;  //X3_DESCRIC
	{ 'C.Costo a Debito'													, .T. }, ;  //X3_DESCSPA
	{ 'Debit Cost Center'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ 'Vazio() .or. CTB105CC()'												, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'CTT'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '004'																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NN8
//
aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '01'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_FILIAL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Filial'																, .F. }, ;  //X3_TITULO
	{ 'Sucursal'															, .T. }, ;  //X3_TITSPA
	{ 'Branch'																, .T. }, ;  //X3_TITENG
	{ 'Filial'																, .F. }, ;  //X3_DESCRIC
	{ 'Sucursal'															, .T. }, ;  //X3_DESCSPA
	{ 'Branch'																, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(132) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '033'																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '02'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_CODCTR'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Contrato'															, .F. }, ;  //X3_TITULO
	{ 'Contrato'															, .T. }, ;  //X3_TITSPA
	{ 'Contract'															, .T. }, ;  //X3_TITENG
	{ 'Código do Contrato'													, .F. }, ;  //X3_DESCRIC
	{ 'Codigo del contrato'													, .T. }, ;  //X3_DESCSPA
	{ 'Contract Code'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('NJR')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'NJR'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '03'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_ITEMFX'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 3																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Fixacao'																, .F. }, ;  //X3_TITULO
	{ 'Fijacion'															, .T. }, ;  //X3_TITSPA
	{ 'Fixing'																, .T. }, ;  //X3_TITENG
	{ 'Item da Fixação'														, .F. }, ;  //X3_DESCRIC
	{ 'Item de la fijacion'													, .T. }, ;  //X3_DESCSPA
	{ 'Fixing Item'															, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistChav('NN8',M->NN8_CODCTR+M->NN8_ITEMFX)"						, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '04'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_TIPOFX'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Tipo Fix.'															, .F. }, ;  //X3_TITULO
	{ 'Tipo Fij.'															, .T. }, ;  //X3_TITSPA
	{ 'Fix. Type'															, .T. }, ;  //X3_TITENG
	{ 'Tipo da Fixação'														, .F. }, ;  //X3_DESCRIC
	{ 'Tipo de la fijacion'													, .T. }, ;  //X3_DESCSPA
	{ 'Fix Type'															, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ "Pertence('01')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "'1'"																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '0=Prevista;1=Firme'													, .F. }, ;  //X3_CBOX
	{ '0=Prevista;1=En firme'												, .T. }, ;  //X3_CBOXSPA
	{ '0=Expected;1=Steady'													, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '05'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_STATUS'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Status'																, .F. }, ;  //X3_TITULO
	{ 'Estatus'																, .T. }, ;  //X3_TITSPA
	{ 'Status'																, .T. }, ;  //X3_TITENG
	{ 'Status da Fixação'													, .F. }, ;  //X3_DESCRIC
	{ 'Etatus de la fijacion'												, .T. }, ;  //X3_DESCSPA
	{ 'Fixing Status'														, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ "Pertence('0123')"													, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ "'1'"																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '0=Prevista;1=Aberta;2=Parcial;3=Fechada'								, .F. }, ;  //X3_CBOX
	{ '0=Prevista;1=Abierta;2=Parcial;3=Finalizada'							, .T. }, ;  //X3_CBOXSPA
	{ '0=Expected;1=Open;2=Partial;3=Closed'								, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '06'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_DATA'															, .F. }, ;  //X3_CAMPO
	{ 'D'																	, .F. }, ;  //X3_TIPO
	{ 8																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Data'																, .F. }, ;  //X3_TITULO
	{ 'Fecha'																, .T. }, ;  //X3_TITSPA
	{ 'Date'																, .T. }, ;  //X3_TITENG
	{ 'Data da Fixacao'														, .F. }, ;  //X3_DESCRIC
	{ 'Fecha de la fijacion'												, .T. }, ;  //X3_DESCSPA
	{ 'Fixing Date'															, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ 'dDatabase'															, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '07'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_DATINI'															, .F. }, ;  //X3_CAMPO
	{ 'D'																	, .F. }, ;  //X3_TIPO
	{ 8																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Dt.Ini.Ent.'															, .F. }, ;  //X3_TITULO
	{ 'Fch.Ini.Ent.'														, .T. }, ;  //X3_TITSPA
	{ 'Del.Str.Date'														, .T. }, ;  //X3_TITENG
	{ 'Data Inicio Entrega'													, .F. }, ;  //X3_DESCRIC
	{ 'Fecha inicial entrega'												, .T. }, ;  //X3_DESCSPA
	{ 'Delivery Start Date'													, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '08'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_DATFIN'															, .F. }, ;  //X3_CAMPO
	{ 'D'																	, .F. }, ;  //X3_TIPO
	{ 8																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Dt.Fin.Ent.'															, .F. }, ;  //X3_TITULO
	{ 'Fch.Fin.Ent.'														, .T. }, ;  //X3_TITSPA
	{ 'Del.Due Date'														, .T. }, ;  //X3_TITENG
	{ 'Data Final Entrega'													, .F. }, ;  //X3_DESCRIC
	{ 'Fecha final entrega'													, .T. }, ;  //X3_DESCSPA
	{ 'Delivery Due Date'													, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '09'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_QTDFIX'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 12																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Qtd. Fixada'															, .F. }, ;  //X3_TITULO
	{ 'Cant. Fijada'														, .T. }, ;  //X3_TITSPA
	{ 'Amount Fix.'															, .T. }, ;  //X3_TITENG
	{ 'Quantidade Fixada'													, .F. }, ;  //X3_DESCRIC
	{ 'Cantidad fijada'														, .T. }, ;  //X3_DESCSPA
	{ 'Amount Fixed'														, .T. }, ;  //X3_DESCENG
	{ '@E 999,999,999.99'													, .F. }, ;  //X3_PICTURE
	{ 'Positivo()'															, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(151) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '10'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_QTDENT'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 12																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Qtd.Entregue'														, .F. }, ;  //X3_TITULO
	{ 'Cant. Entreg'														, .T. }, ;  //X3_TITSPA
	{ 'Amount Del.'															, .T. }, ;  //X3_TITENG
	{ 'Qtde Entregue da Fixacao'											, .F. }, ;  //X3_DESCRIC
	{ 'Cant Entregada de la Fija'											, .T. }, ;  //X3_DESCSPA
	{ 'Fixing Amount Delivered'												, .T. }, ;  //X3_DESCENG
	{ '@E 999,999,999.99'													, .F. }, ;  //X3_PICTURE
	{ 'Positivo()'															, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '11'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_QTDRES'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 12																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Qtd. Reserva'														, .F. }, ;  //X3_TITULO
	{ 'Cant. Reserv'														, .T. }, ;  //X3_TITSPA
	{ 'Reserv. Qty.'														, .T. }, ;  //X3_TITENG
	{ 'Quantidade Reservada'												, .F. }, ;  //X3_DESCRIC
	{ 'Cantidad reservada'													, .T. }, ;  //X3_DESCSPA
	{ 'Reservation Quantity'												, .T. }, ;  //X3_DESCENG
	{ '@E 999,999,999.99'													, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '12'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_QTENAF'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 12																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Ent. a Fixar'														, .F. }, ;  //X3_TITULO
	{ 'Ent. por Fij'														, .T. }, ;  //X3_TITSPA
	{ 'Del. to Fix'															, .T. }, ;  //X3_TITENG
	{ 'QT. Entrega a Fixar'													, .F. }, ;  //X3_DESCRIC
	{ 'Cant. Entrega por fijar'												, .T. }, ;  //X3_DESCSPA
	{ 'Deliv. Amt. to Fix'													, .T. }, ;  //X3_DESCENG
	{ '@E 999,999,999.99'													, .F. }, ;  //X3_PICTURE
	{ 'Positivo()'															, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '13'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_CODIDX'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Indice'																, .F. }, ;  //X3_TITULO
	{ 'Indice'																, .T. }, ;  //X3_TITSPA
	{ 'Rate'																, .T. }, ;  //X3_TITENG
	{ 'Indice de Mercado'													, .F. }, ;  //X3_DESCRIC
	{ 'Indice de mercado'													, .T. }, ;  //X3_DESCSPA
	{ 'Market Rate'															, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('NK0')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'NK0'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ 'INCLUI'																, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '14'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_MOEDA'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Moeda'																, .F. }, ;  //X3_TITULO
	{ 'Moneda'																, .T. }, ;  //X3_TITSPA
	{ 'Currency'															, .T. }, ;  //X3_TITENG
	{ 'Código da Moeda'														, .F. }, ;  //X3_DESCRIC
	{ 'Codigo de la moneda'													, .T. }, ;  //X3_DESCSPA
	{ 'Currency Code'														, .T. }, ;  //X3_DESCENG
	{ '@E 99'																, .F. }, ;  //X3_PICTURE
	{ 'OGX010Moed(M->NN8_MOEDA)'											, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ '1'																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ "Empty(FwFldGet('NN8_CODIDX'))"										, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '15'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_TXMOED'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 10																	, .F. }, ;  //X3_TAMANHO
	{ 6																		, .F. }, ;  //X3_DECIMAL
	{ 'Tx. Moeda'															, .F. }, ;  //X3_TITULO
	{ 'Ts. Moneda'															, .T. }, ;  //X3_TITSPA
	{ 'CurrencyRate'														, .T. }, ;  //X3_TITENG
	{ 'Taxa da Moeda'														, .F. }, ;  //X3_DESCRIC
	{ 'Tasa de la moneda'													, .T. }, ;  //X3_DESCSPA
	{ 'Currency Rate'														, .T. }, ;  //X3_DESCENG
	{ '@E 999.999999'														, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ "Empty(FwFldGet('NN8_CODIDX')).And.FwFldGet('NN8_MOEDA')<>1"			, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '16'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_VLRUNI'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vlr. Unit.'															, .F. }, ;  //X3_TITULO
	{ 'Vlr. Unit.'															, .T. }, ;  //X3_TITSPA
	{ 'Unit Value'															, .T. }, ;  //X3_TITENG
	{ 'Valor Unit. na Moeda 1'												, .F. }, ;  //X3_DESCRIC
	{ 'Valor Unit. en moneda 1'												, .T. }, ;  //X3_DESCSPA
	{ 'Unit Value in Currency 1'											, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '17'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_VALUNI'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Val. Unit.'															, .F. }, ;  //X3_TITULO
	{ 'Val. Unit.'															, .T. }, ;  //X3_TITSPA
	{ 'Unit Value'															, .T. }, ;  //X3_TITENG
	{ 'Valor Unitario da Fixacao'											, .F. }, ;  //X3_DESCRIC
	{ 'Valor unitario Fijacion'												, .T. }, ;  //X3_DESCSPA
	{ 'Fixing Unit Value'													, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '18'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_VLRTOT'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vlr. Total'															, .F. }, ;  //X3_TITULO
	{ 'Vlr. Total'															, .T. }, ;  //X3_TITSPA
	{ 'Total Value'															, .T. }, ;  //X3_TITENG
	{ 'Valor Total na Moeda 1'												, .F. }, ;  //X3_DESCRIC
	{ 'Valor total en moneda 1'												, .T. }, ;  //X3_DESCSPA
	{ 'Total Value in Currency 1'											, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '19'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_VALTOT'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Val. Total'															, .F. }, ;  //X3_TITULO
	{ 'Val. Total'															, .T. }, ;  //X3_TITSPA
	{ 'Total Value'															, .T. }, ;  //X3_TITENG
	{ 'Valor Total da Fixacao'												, .F. }, ;  //X3_DESCRIC
	{ 'Valor total Fijacion'												, .T. }, ;  //X3_DESCSPA
	{ 'Fixing Total Value'													, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '20'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_VLENT'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Val. Tot. En'														, .F. }, ;  //X3_TITULO
	{ 'Val. Tot. En'														, .T. }, ;  //X3_TITSPA
	{ 'Tot.Val.Del.'														, .T. }, ;  //X3_TITENG
	{ 'Valor Total Entregue'												, .F. }, ;  //X3_DESCRIC
	{ 'Valor total entregado'												, .T. }, ;  //X3_DESCSPA
	{ 'Total Value Delivered'												, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '21'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_VLRLIQ'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vlr. Liqu.'															, .F. }, ;  //X3_TITULO
	{ 'Val. Neto'															, .T. }, ;  //X3_TITSPA
	{ 'Net Value'															, .T. }, ;  //X3_TITENG
	{ 'Valor Liquido na Moeda 1'											, .F. }, ;  //X3_DESCRIC
	{ 'Valor neto en la moneda 1'											, .T. }, ;  //X3_DESCSPA
	{ 'Net Value in Currency 1'												, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '22'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_VALLIQ'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Val. Liqu.'															, .F. }, ;  //X3_TITULO
	{ 'Val. Neto'															, .T. }, ;  //X3_TITSPA
	{ 'Net Value'															, .T. }, ;  //X3_TITENG
	{ 'Valor Liquido da Fixacao'											, .F. }, ;  //X3_DESCRIC
	{ 'Valor neto de la fijacion'											, .T. }, ;  //X3_DESCSPA
	{ 'Fixing Net Value'													, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '23'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_VALLQT'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Total Fix.Lq'														, .F. }, ;  //X3_TITULO
	{ 'Total Fij.Lq'														, .T. }, ;  //X3_TITSPA
	{ 'Set Fix Tot'															, .T. }, ;  //X3_TITENG
	{ 'Total Fix. Liq.S/Imposto'											, .F. }, ;  //X3_DESCRIC
	{ 'Total Fij. Liq.S/Impuesto'											, .T. }, ;  //X3_DESCSPA
	{ 'Total Fix Settl w/o Tax'												, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '24'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_QTDFIN'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 12																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Qtd. Financ.'														, .F. }, ;  //X3_TITULO
	{ 'Cant Financ.'														, .T. }, ;  //X3_TITSPA
	{ 'Fin Qty'																, .T. }, ;  //X3_TITENG
	{ 'Quantidade Financeira'												, .F. }, ;  //X3_DESCRIC
	{ 'Cantidad financiera'													, .T. }, ;  //X3_DESCSPA
	{ 'Financial Quantity'													, .T. }, ;  //X3_DESCENG
	{ '@E 999,999,999.99'													, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '25'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_VLRFIN'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 12																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Val. Financ.'														, .F. }, ;  //X3_TITULO
	{ 'Val. Financ.'														, .T. }, ;  //X3_TITSPA
	{ 'Finance Vl.'															, .T. }, ;  //X3_TITENG
	{ 'Valor Financeira'													, .F. }, ;  //X3_DESCRIC
	{ 'Valor financiero'													, .T. }, ;  //X3_DESCSPA
	{ 'Finance Value'														, .T. }, ;  //X3_DESCENG
	{ '@E 999,999,999.99'													, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '26'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_VLRLQT'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vlr. Total'															, .F. }, ;  //X3_TITULO
	{ 'Vlr. Total'															, .T. }, ;  //X3_TITSPA
	{ 'Total Vl'															, .T. }, ;  //X3_TITENG
	{ 'Valor Total na Moeda 1'												, .F. }, ;  //X3_DESCRIC
	{ 'Valor total en moneda 1'												, .T. }, ;  //X3_DESCSPA
	{ 'Total Value in Currency 1'											, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '27'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_FREFIN'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Fre.Em.OP/OR'														, .F. }, ;  //X3_TITULO
	{ 'Fle.en.OP/OR'														, .T. }, ;  //X3_TITSPA
	{ 'OP/OR Frght'															, .T. }, ;  //X3_TITENG
	{ 'Vr. Frete em OP/OR'													, .F. }, ;  //X3_DESCRIC
	{ 'Vl. Flete en OP/OR'													, .T. }, ;  //X3_DESCSPA
	{ 'OP/OR Freight Value'													, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '28'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_SEGFIN'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Seg.Em.OP/OR'														, .F. }, ;  //X3_TITULO
	{ 'Seg.en.OP/OR'														, .T. }, ;  //X3_TITSPA
	{ 'OP/OR Insur.'														, .T. }, ;  //X3_TITENG
	{ 'Vr. Seguro em OP/OR'													, .F. }, ;  //X3_DESCRIC
	{ 'Vl. Seguro en OP/OR'													, .T. }, ;  //X3_DESCSPA
	{ 'OP/OR Insurance Value'												, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '29'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_DSPFIN'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'DSP.Em.OP/OR'														, .F. }, ;  //X3_TITULO
	{ 'DSP.en OP/OR'														, .T. }, ;  //X3_TITSPA
	{ 'OP/OR Exp.'															, .T. }, ;  //X3_TITENG
	{ 'Vr. Despesa em OP/OR'												, .F. }, ;  //X3_DESCRIC
	{ 'Vl. Gastos en OP/OR'													, .T. }, ;  //X3_DESCSPA
	{ 'OP/OR Expense Value'													, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NN8'																	, .F. }, ;  //X3_ARQUIVO
	{ '30'																	, .F. }, ;  //X3_ORDEM
	{ 'NN8_DTPAGT'															, .F. }, ;  //X3_CAMPO
	{ 'D'																	, .F. }, ;  //X3_TIPO
	{ 8																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'DT.Pagto.Prv'														, .F. }, ;  //X3_TITULO
	{ 'Fch.Pago.Pr'															, .T. }, ;  //X3_TITSPA
	{ 'Est Paym Dt'															, .T. }, ;  //X3_TITENG
	{ 'DT. Prevista para Pagto.'											, .F. }, ;  //X3_DESCRIC
	{ 'Fch Prevista para pago'												, .T. }, ;  //X3_DESCSPA
	{ 'Payment Estimated Date'												, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NNA
//
aAdd( aSX3, { ;
	{ 'NNA'																	, .F. }, ;  //X3_ARQUIVO
	{ '07'																	, .F. }, ;  //X3_ORDEM
	{ 'NNA_NICK'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 20																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Apelido'																, .F. }, ;  //X3_TITULO
	{ 'Apelido'																, .T. }, ;  //X3_TITSPA
	{ 'Apelido'																, .T. }, ;  //X3_TITENG
	{ 'Apelido'																, .F. }, ;  //X3_DESCRIC
	{ 'Apelido'																, .T. }, ;  //X3_DESCSPA
	{ 'Apelido'																, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(154) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ 'S'																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ ''																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ ''																	, .F. }, ;  //X3_POSLGT
	{ ''																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ ''																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNA'																	, .F. }, ;  //X3_ARQUIVO
	{ '08'																	, .F. }, ;  //X3_ORDEM
	{ 'NNA_CPF'																, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 11																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'CPF'																	, .F. }, ;  //X3_TITULO
	{ 'CPF'																	, .T. }, ;  //X3_TITSPA
	{ 'CPF'																	, .T. }, ;  //X3_TITENG
	{ 'CPF do Trabalhador'													, .F. }, ;  //X3_DESCRIC
	{ 'CPF do Trabalhador'													, .T. }, ;  //X3_DESCSPA
	{ 'CPF do Trabalhador'													, .T. }, ;  //X3_DESCENG
	{ '@R 999.999.999-99'													, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(154) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ 'S'																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ ''																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ ''																	, .F. }, ;  //X3_POSLGT
	{ ''																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ ''																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNA'																	, .F. }, ;  //X3_ARQUIVO
	{ '09'																	, .F. }, ;  //X3_ORDEM
	{ 'NNA_TIPO'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Tipo'																, .F. }, ;  //X3_TITULO
	{ 'Tipo'																, .T. }, ;  //X3_TITSPA
	{ 'Tipo'																, .T. }, ;  //X3_TITENG
	{ 'Tipo da Mao de Obra'													, .F. }, ;  //X3_DESCRIC
	{ 'Tipo da Mao de Obra'													, .T. }, ;  //X3_DESCSPA
	{ 'Tipo da Mao de Obra'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(154) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ 'S'																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ "Pertence('12345')"													, .F. }, ;  //X3_VLDUSER
	{ '1=Funcionario;2=Terceiro;3=Motorista;4=Diarista'						, .F. }, ;  //X3_CBOX
	{ '1=Funcionario;2=Terceiro;3=Motorista;4=Diarista'						, .T. }, ;  //X3_CBOXSPA
	{ '1=Funcionario;2=Terceiro;3=Motorista;4=Diarista'						, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ ''																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ ''																	, .F. }, ;  //X3_POSLGT
	{ ''																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ ''																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNA'																	, .F. }, ;  //X3_ARQUIVO
	{ '10'																	, .F. }, ;  //X3_ORDEM
	{ 'NNA_CHAVE'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 20																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Chave'																, .F. }, ;  //X3_TITULO
	{ 'Chave'																, .T. }, ;  //X3_TITSPA
	{ 'Chave'																, .T. }, ;  //X3_TITENG
	{ 'Chave'																, .F. }, ;  //X3_DESCRIC
	{ 'Chave'																, .T. }, ;  //X3_DESCSPA
	{ 'Chave'																, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(154) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ 'S'																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ ''																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ ''																	, .F. }, ;  //X3_POSLGT
	{ ''																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ ''																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NNB
//
aAdd( aSX3, { ;
	{ 'NNB'																	, .F. }, ;  //X3_ARQUIVO
	{ '09'																	, .F. }, ;  //X3_ORDEM
	{ 'NNB_CODMOT'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Motorista'															, .F. }, ;  //X3_TITULO
	{ 'Motorista'															, .T. }, ;  //X3_TITSPA
	{ 'Motorista'															, .T. }, ;  //X3_TITENG
	{ 'Codigo do Motorista'													, .F. }, ;  //X3_DESCRIC
	{ 'Codigo do Motorista'													, .T. }, ;  //X3_DESCSPA
	{ 'Codigo do Motorista'													, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "Vazio() .Or. ExistCpo('NNA')"										, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'NNA'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(154) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ 'S'																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ ''																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ ''																	, .F. }, ;  //X3_POSLGT
	{ ''																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ ''																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNB'																	, .F. }, ;  //X3_ARQUIVO
	{ '10'																	, .F. }, ;  //X3_ORDEM
	{ 'NNB_PESCRG'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Peso Carga'															, .F. }, ;  //X3_TITULO
	{ 'Peso Carga'															, .T. }, ;  //X3_TITSPA
	{ 'Peso Carga'															, .T. }, ;  //X3_TITENG
	{ 'Peso Estimado de Carga'												, .F. }, ;  //X3_DESCRIC
	{ 'Peso Estimado de Carga'												, .T. }, ;  //X3_DESCSPA
	{ 'Peso Estimado de Carga'												, .T. }, ;  //X3_DESCENG
	{ '@E 999,999,999.99'													, .F. }, ;  //X3_PICTURE
	{ 'Positivo()'															, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(154) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ 'S'																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ ''																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ ''																	, .F. }, ;  //X3_POSLGT
	{ ''																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ ''																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNB'																	, .F. }, ;  //X3_ARQUIVO
	{ '11'																	, .F. }, ;  //X3_ORDEM
	{ 'NNB_CODBEM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 16																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Cod. Bem'															, .F. }, ;  //X3_TITULO
	{ 'Cod. Bem'															, .T. }, ;  //X3_TITSPA
	{ 'Cod. Bem'															, .T. }, ;  //X3_TITENG
	{ 'Codigo do Bem'														, .F. }, ;  //X3_DESCRIC
	{ 'Codigo do Bem'														, .T. }, ;  //X3_DESCSPA
	{ 'Codigo do Bem'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'ST9'																	, .F. }, ;  //X3_F3
	{ 9																		, .F. }, ;  //X3_NIVEL
	{ Chr(154) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ 'S'																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ ''																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ ''																	, .F. }, ;  //X3_POSLGT
	{ ''																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ ''																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NNC
//
aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '01'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_FILIAL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'NNC_FILIAL'															, .F. }, ;  //X3_TITULO
	{ 'NNC_FILIAL'															, .T. }, ;  //X3_TITSPA
	{ 'NNC_BRANCH'															, .T. }, ;  //X3_TITENG
	{ 'NNC_FILIAL'															, .F. }, ;  //X3_DESCRIC
	{ 'NNC_FILIAL'															, .T. }, ;  //X3_DESCSPA
	{ 'NNC_BRANCH'															, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '033'																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '02'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_CODCTR'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 6																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Contrato'															, .F. }, ;  //X3_TITULO
	{ 'Contrato'															, .T. }, ;  //X3_TITSPA
	{ 'Contract'															, .T. }, ;  //X3_TITENG
	{ 'Codigo do Contrato'													, .F. }, ;  //X3_DESCRIC
	{ 'Codigo del contrato'													, .T. }, ;  //X3_DESCSPA
	{ 'Contract Code'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('NJR')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'NJR'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '03'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_ITEMFX'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 3																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Fixacao'																, .F. }, ;  //X3_TITULO
	{ 'Fijacion'															, .T. }, ;  //X3_TITSPA
	{ 'Contract Fix'														, .T. }, ;  //X3_TITENG
	{ 'Fixacao do Contrato'													, .F. }, ;  //X3_DESCRIC
	{ 'Fijacion del contrato'												, .T. }, ;  //X3_DESCSPA
	{ 'Contract Fixing'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('NN8',M->NNC_CODCTR+M->NNC_ITEMFX)"							, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ 'NN8'																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '04'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_CODROM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 10																	, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Romaneio'															, .F. }, ;  //X3_TITULO
	{ 'L Embarque'															, .T. }, ;  //X3_TITSPA
	{ 'Manifest'															, .T. }, ;  //X3_TITENG
	{ 'Romaneio'															, .F. }, ;  //X3_DESCRIC
	{ 'Lista de embarque'													, .T. }, ;  //X3_DESCSPA
	{ 'Manifest'															, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ "ExistCpo('NJI')"														, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '05'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_ITEROM'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 2																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Item Roman.'															, .F. }, ;  //X3_TITULO
	{ 'Item L Emb.'															, .T. }, ;  //X3_TITSPA
	{ 'ManifestItem'														, .T. }, ;  //X3_TITENG
	{ 'Item Romaneio'														, .F. }, ;  //X3_DESCRIC
	{ 'Item L de Embarque'													, .T. }, ;  //X3_DESCSPA
	{ 'Manifest Item'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(135) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '06'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_QTDENT'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 11																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Qtd.Entregue'														, .F. }, ;  //X3_TITULO
	{ 'Cant.Entreg'															, .T. }, ;  //X3_TITSPA
	{ 'Qty.Deliv.'															, .T. }, ;  //X3_TITENG
	{ 'Quantidade Entr.'													, .F. }, ;  //X3_DESCRIC
	{ 'Cantidad Entr.'														, .T. }, ;  //X3_DESCSPA
	{ 'Delivered Quantity'													, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999.99'													, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '07'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_VLENT'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Val. Tot. En'														, .F. }, ;  //X3_TITULO
	{ 'Val. Tot. En'														, .T. }, ;  //X3_TITSPA
	{ 'Del.Total Vl'														, .T. }, ;  //X3_TITENG
	{ 'Valor Total Entregue'												, .F. }, ;  //X3_DESCRIC
	{ 'Valor total entregado'												, .T. }, ;  //X3_DESCSPA
	{ 'Total Delivered Value'												, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '09'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_QTDRES'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 11																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Qtd. Reser.'															, .F. }, ;  //X3_TITULO
	{ 'Cant. Reser.'														, .T. }, ;  //X3_TITSPA
	{ 'Reserv. Qty.'														, .T. }, ;  //X3_TITENG
	{ 'Quantidade Reservada'												, .F. }, ;  //X3_DESCRIC
	{ 'Cantidad reservada'													, .T. }, ;  //X3_DESCSPA
	{ 'Reserved Quantity'													, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999.99'													, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(132) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '2'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '10'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_QTDFIX'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 11																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Qtd. Fix.'															, .F. }, ;  //X3_TITULO
	{ 'Cant. Fij.'															, .T. }, ;  //X3_TITSPA
	{ 'Fixed Qty.'															, .T. }, ;  //X3_TITENG
	{ 'Quantidade Fixada'													, .F. }, ;  //X3_DESCRIC
	{ 'Cantidad fijada'														, .T. }, ;  //X3_DESCSPA
	{ 'Fixed Quantity'														, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999.99'													, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(132) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '11'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_SERDOC'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 3																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Serie'																, .F. }, ;  //X3_TITULO
	{ 'Serie'																, .T. }, ;  //X3_TITSPA
	{ 'Series'																, .T. }, ;  //X3_TITENG
	{ 'Serie Doc.Fiscal'													, .F. }, ;  //X3_DESCRIC
	{ 'Serie Doc.Fiscal'													, .T. }, ;  //X3_DESCSPA
	{ 'Invoice Series'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '12'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_NUMDOC'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 9																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Numero'																, .F. }, ;  //X3_TITULO
	{ 'Numero'																, .T. }, ;  //X3_TITSPA
	{ 'Number'																, .T. }, ;  //X3_TITENG
	{ 'Numero Doc. Fiscal'													, .F. }, ;  //X3_DESCRIC
	{ 'Numero Doc. Fiscal'													, .T. }, ;  //X3_DESCSPA
	{ 'Invoice Number'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ '018'																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '13'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_DOCVUN'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vr.Un.Doc.'															, .F. }, ;  //X3_TITULO
	{ 'Vr.Un.Doc.'															, .T. }, ;  //X3_TITSPA
	{ 'Doc Un Vl'															, .T. }, ;  //X3_TITENG
	{ 'Vr. Unit. Nota Fiscal'												, .F. }, ;  //X3_DESCRIC
	{ 'Val. Unit. Factura'													, .T. }, ;  //X3_DESCSPA
	{ 'Invoice Unit Vl'														, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '14'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_FORMUL'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Form.Proprio'														, .F. }, ;  //X3_TITULO
	{ 'Form.Propio'															, .T. }, ;  //X3_TITSPA
	{ 'Spec Form'															, .T. }, ;  //X3_TITENG
	{ 'Formulario Proprio'													, .F. }, ;  //X3_DESCRIC
	{ 'Formulario propio'													, .T. }, ;  //X3_DESCSPA
	{ 'Specific Form'														, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ 'Vazio().Or.Pertence("SN ")'											, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'A'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ '1'																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '15'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_VLIMPE'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vr.Imp.Entr.'														, .F. }, ;  //X3_TITULO
	{ 'Vl.Imp.Entr.'														, .T. }, ;  //X3_TITSPA
	{ 'DelivTaxVal'															, .T. }, ;  //X3_TITENG
	{ 'Vr. Imposto na Entrega'												, .F. }, ;  //X3_DESCRIC
	{ 'Vl. Impuesto en entrega'												, .T. }, ;  //X3_DESCSPA
	{ 'Delivery Tax Value'													, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '16'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_VLFIXB'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Val. Fixacao'														, .F. }, ;  //X3_TITULO
	{ 'Val. Fijac.'															, .T. }, ;  //X3_TITSPA
	{ 'Fixing Val'															, .T. }, ;  //X3_TITENG
	{ 'Valor Ref. Fixação'													, .F. }, ;  //X3_DESCRIC
	{ 'Valor Ref. Fijación'													, .T. }, ;  //X3_DESCSPA
	{ 'Fixing Ref. Value'													, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '17'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_VRENPF'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vl. Ent. Par'														, .F. }, ;  //X3_TITULO
	{ 'Vl. Ent. Cta'														, .T. }, ;  //X3_TITSPA
	{ 'ParDelivVal'															, .T. }, ;  //X3_TITENG
	{ 'Vr. Entrega usado na fixa'											, .F. }, ;  //X3_DESCRIC
	{ 'Vl. Entrega usado en fija'											, .T. }, ;  //X3_DESCSPA
	{ 'Deliv Val Used in Fix.'												, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '18'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_VLIMPF'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vr.Imp.Parc.'														, .F. }, ;  //X3_TITULO
	{ 'Vl.Imp.Cta.'															, .T. }, ;  //X3_TITSPA
	{ 'ParTaxVal'															, .T. }, ;  //X3_TITENG
	{ 'Vr. Imp. Considerado'												, .F. }, ;  //X3_DESCRIC
	{ 'Vl. Imp. Considerado'												, .T. }, ;  //X3_DESCSPA
	{ 'Considered Tax Value'												, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '19'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_VLNFFR'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vr. Frete'															, .F. }, ;  //X3_TITULO
	{ 'Val. Flete'															, .T. }, ;  //X3_TITSPA
	{ 'Freight Val'															, .T. }, ;  //X3_TITENG
	{ 'Vr. Frete Docto'														, .F. }, ;  //X3_DESCRIC
	{ 'Vl. Flete Docto'														, .T. }, ;  //X3_DESCSPA
	{ 'Doct Freight Value'													, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '20'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_VLNFSE'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vr. Seguro'															, .F. }, ;  //X3_TITULO
	{ 'Vl. Seguro'															, .T. }, ;  //X3_TITSPA
	{ 'Insur Val'															, .T. }, ;  //X3_TITENG
	{ 'Vr. Seguro Docto'													, .F. }, ;  //X3_DESCRIC
	{ 'Vl. Seguro Docto'													, .T. }, ;  //X3_DESCSPA
	{ 'Doct Insurance Value'												, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '21'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_VLNFDA'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vr. D.Acess.'														, .F. }, ;  //X3_TITULO
	{ 'Vl. Gast.Adi'														, .T. }, ;  //X3_TITSPA
	{ 'ConsultExVal'														, .T. }, ;  //X3_TITENG
	{ 'Vr. Desp. Acessorias'												, .F. }, ;  //X3_DESCRIC
	{ 'Vl. Gastos adicionales'												, .T. }, ;  //X3_DESCSPA
	{ 'Consultancy Exp Value'												, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '22'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_VLFRET'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vr.Fret.Fix.'														, .F. }, ;  //X3_TITULO
	{ 'Vl.Flet.Fij.'														, .T. }, ;  //X3_TITSPA
	{ 'FixFrghtVal'															, .T. }, ;  //X3_TITENG
	{ 'Vr.Frete Qt.Fixada'													, .F. }, ;  //X3_DESCRIC
	{ 'Vl.Flete Cant.Fijada'												, .T. }, ;  //X3_DESCSPA
	{ 'Fixed Qty Freight Val'												, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '23'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_VLSEGU'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vr.Segur.Fix'														, .F. }, ;  //X3_TITULO
	{ 'Vl.Segur.Fij'														, .T. }, ;  //X3_TITSPA
	{ 'FixInsVal'															, .T. }, ;  //X3_TITENG
	{ 'Vr. Seguro Qt.Fixada'												, .F. }, ;  //X3_DESCRIC
	{ 'Vl. Seguro Cant.Fijada'												, .T. }, ;  //X3_DESCSPA
	{ 'Fixed Qty Insurance Val'												, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '24'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_VLDESP'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vr.Despe.Fix'														, .F. }, ;  //X3_TITULO
	{ 'Vl.Gastos Fi'														, .T. }, ;  //X3_TITSPA
	{ 'Fix Exp Val'															, .T. }, ;  //X3_TITENG
	{ 'Vr. D.Aces.Qt.fixada'												, .F. }, ;  //X3_DESCRIC
	{ 'Vl. Gast.Adic.Cant.Fijada'											, .T. }, ;  //X3_DESCSPA
	{ 'Fix Qty Acc D Val'													, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '25'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_VLCMPL'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vr.Complem.'															, .F. }, ;  //X3_TITULO
	{ 'Vl.Complem.'															, .T. }, ;  //X3_TITSPA
	{ 'Compl Val'															, .T. }, ;  //X3_TITENG
	{ 'Vr. Complementado'													, .F. }, ;  //X3_DESCRIC
	{ 'Vl. Complementado'													, .T. }, ;  //X3_DESCSPA
	{ 'Complemented Value'													, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'S'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '26'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_VLIMPC'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vr.Imp.Cmpl.'														, .F. }, ;  //X3_TITULO
	{ 'Vl.Imp.Cmpl.'														, .T. }, ;  //X3_TITSPA
	{ 'ComplTaxVal'															, .T. }, ;  //X3_TITENG
	{ 'Vr. Imposto Complemento'												, .F. }, ;  //X3_DESCRIC
	{ 'Vl. Impuesto complemento'											, .T. }, ;  //X3_DESCSPA
	{ 'Complement Tax Value'												, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '27'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_VLFBAJ'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vr.Fix.Ajus.'														, .F. }, ;  //X3_TITULO
	{ 'Vl.Fij.Ajus.'														, .T. }, ;  //X3_TITSPA
	{ 'Adj Fix Val'															, .T. }, ;  //X3_TITENG
	{ 'Vr. Fix.Bruto Ajustado'												, .F. }, ;  //X3_DESCRIC
	{ 'Vl. Fij.Bruto ajustado'												, .T. }, ;  //X3_DESCSPA
	{ 'Adjusted Gross Fix Val'												, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '28'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_VRFIN'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Vr.Fix.Liqd.'														, .F. }, ;  //X3_TITULO
	{ 'Vl.Fij.Liqd.'														, .T. }, ;  //X3_TITSPA
	{ 'SettlFixVal'															, .T. }, ;  //X3_TITENG
	{ 'Vr.Fixado  Em OP/OR'													, .F. }, ;  //X3_DESCRIC
	{ 'Vl.Fijado  en OP/OR'													, .T. }, ;  //X3_DESCSPA
	{ 'Fixed Val in OP/OR'													, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '29'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_FREFIN'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Frete Liqd.'															, .F. }, ;  //X3_TITULO
	{ 'Flete Liqd.'															, .T. }, ;  //X3_TITSPA
	{ 'Settl Frght'															, .T. }, ;  //X3_TITENG
	{ 'Vr. Frete Em OP/OR'													, .F. }, ;  //X3_DESCRIC
	{ 'Vl. Flete en OP/OR'													, .T. }, ;  //X3_DESCSPA
	{ 'Freight Val in OP/OR'												, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '30'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_SEGFIN'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Seguro Liqd.'														, .F. }, ;  //X3_TITULO
	{ 'Seguro Liqd.'														, .T. }, ;  //X3_TITSPA
	{ 'Settl Ins'															, .T. }, ;  //X3_TITENG
	{ 'Vr. Seguro Em OP/OR'													, .F. }, ;  //X3_DESCRIC
	{ 'Vl. Seguro en OP/OR'													, .T. }, ;  //X3_DESCSPA
	{ 'Insurance Val in OP/OR'												, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '31'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_DSPFIN'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 14																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Despes/Liqd.'														, .F. }, ;  //X3_TITULO
	{ 'Gastos/Liqd.'														, .T. }, ;  //X3_TITSPA
	{ 'Expens/Settl'														, .T. }, ;  //X3_TITENG
	{ 'Vr. Seguro Em OP/OR'													, .F. }, ;  //X3_DESCRIC
	{ 'Vl. Seguro en OP/OR'													, .T. }, ;  //X3_DESCSPA
	{ 'Insurance Val in OP/OR'												, .T. }, ;  //X3_DESCENG
	{ '@E 99,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '32'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_ACRFIN'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 16																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Acresc. Fin.'														, .F. }, ;  //X3_TITULO
	{ 'Aument. Fin.'														, .T. }, ;  //X3_TITSPA
	{ 'Fin Increase'														, .T. }, ;  //X3_TITENG
	{ 'Acrescimo Financeiro'												, .F. }, ;  //X3_DESCRIC
	{ 'Aumento financiero'													, .T. }, ;  //X3_DESCSPA
	{ 'Financial Increase'													, .T. }, ;  //X3_DESCENG
	{ '@E 9,999,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(192)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '2'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '33'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_STATUS'															, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 1																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Status Fisca'														, .F. }, ;  //X3_TITULO
	{ 'Estatus Fisc'														, .T. }, ;  //X3_TITSPA
	{ 'Tax Status'															, .T. }, ;  //X3_TITENG
	{ 'Status Fiscal'														, .F. }, ;  //X3_DESCRIC
	{ 'Estatus fiscal'														, .T. }, ;  //X3_DESCSPA
	{ 'Tax Status'															, .T. }, ;  //X3_DESCENG
	{ '@!'																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ '1=Requer NF.Compl/Propria;2=Requer NF.Compl/Produtor;3=Não Requer NF.Compl.;4=Nf. Compl.Emitida;5=VR.Fixação a Menor', .F. }, ;  //X3_CBOX
	{ '1=Requier Fact.Comp/Propia;2=Requier Fact.Compl/Productor;3=No Requier Fact.Compl.;4=Fact. Compl.Emitida;5=VR.Fijación menor', .T. }, ;  //X3_CBOXSPA
	{ '1=Require Inv .Compl/Own;2=Require Inv. Compl/Producer;3=Do not Requerire Inv. Compl.;4=Inv. Compl.Issued;5=VR. Under Fixing', .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '34'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_OK'																, .F. }, ;  //X3_CAMPO
	{ 'C'																	, .F. }, ;  //X3_TIPO
	{ 4																		, .F. }, ;  //X3_TAMANHO
	{ 0																		, .F. }, ;  //X3_DECIMAL
	{ 'Ident. Selec'														, .F. }, ;  //X3_TITULO
	{ 'Ident. Selec'														, .T. }, ;  //X3_TITSPA
	{ 'Selec Ident'															, .T. }, ;  //X3_TITENG
	{ 'Identificador de Selecao'											, .F. }, ;  //X3_DESCRIC
	{ 'Identificador selección'												, .T. }, ;  //X3_DESCSPA
	{ 'Selection Identifier'												, .T. }, ;  //X3_DESCENG
	{ ''																	, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(128) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ 'N'																	, .F. }, ;  //X3_BROWSE
	{ 'V'																	, .F. }, ;  //X3_VISUAL
	{ 'R'																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NNC'																	, .F. }, ;  //X3_ARQUIVO
	{ '35'																	, .F. }, ;  //X3_ORDEM
	{ 'NNC_DECFIN'															, .F. }, ;  //X3_CAMPO
	{ 'N'																	, .F. }, ;  //X3_TIPO
	{ 16																	, .F. }, ;  //X3_TAMANHO
	{ 2																		, .F. }, ;  //X3_DECIMAL
	{ 'Decres. Fin.'														, .F. }, ;  //X3_TITULO
	{ 'Decres. Fin.'														, .T. }, ;  //X3_TITSPA
	{ 'Fin Decrease'														, .T. }, ;  //X3_TITENG
	{ 'Decrescimo Financeiro'												, .F. }, ;  //X3_DESCRIC
	{ 'Decremento financiero'												, .T. }, ;  //X3_DESCSPA
	{ 'Financial Decrease'													, .T. }, ;  //X3_DESCENG
	{ '@E 9,999,999,999,999.99'												, .F. }, ;  //X3_PICTURE
	{ ''																	, .F. }, ;  //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ;  //X3_USADO
	{ ''																	, .F. }, ;  //X3_RELACAO
	{ ''																	, .F. }, ;  //X3_F3
	{ 1																		, .F. }, ;  //X3_NIVEL
	{ Chr(158) + Chr(128)													, .F. }, ;  //X3_RESERV
	{ ''																	, .F. }, ;  //X3_CHECK
	{ ''																	, .F. }, ;  //X3_TRIGGER
	{ ''																	, .F. }, ;  //X3_PROPRI
	{ ''																	, .F. }, ;  //X3_BROWSE
	{ ''																	, .F. }, ;  //X3_VISUAL
	{ ''																	, .F. }, ;  //X3_CONTEXT
	{ ''																	, .F. }, ;  //X3_OBRIGAT
	{ ''																	, .F. }, ;  //X3_VLDUSER
	{ ''																	, .F. }, ;  //X3_CBOX
	{ ''																	, .T. }, ;  //X3_CBOXSPA
	{ ''																	, .T. }, ;  //X3_CBOXENG
	{ ''																	, .F. }, ;  //X3_PICTVAR
	{ ''																	, .F. }, ;  //X3_WHEN
	{ ''																	, .F. }, ;  //X3_INIBRW
	{ ''																	, .F. }, ;  //X3_GRPSXG
	{ ''																	, .F. }, ;  //X3_FOLDER
	{ ''																	, .F. }, ;  //X3_CONDSQL
	{ ''																	, .F. }, ;  //X3_CHKSQL
	{ 'N'																	, .F. }, ;  //X3_IDXSRV
	{ ''																	, .F. }, ;  //X3_ORTOGRA
	{ ''																	, .F. }, ;  //X3_TELA
	{ '1'																	, .F. }, ;  //X3_POSLGT
	{ 'N'																	, .F. }, ;  //X3_IDXFLD
	{ ''																	, .F. }, ;  //X3_AGRUP
	{ 'N'																	, .F. }, ;  //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME




//
// Atualizando dicionário
//
nPosArq := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ARQUIVO" } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ORDEM"   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_CAMPO"   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_TAMANHO" } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_GRPSXG"  } )
nPosVld := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_VALID"   } )

aSort( aSX3,,, { |x,y| x[nPosArq][1]+x[nPosOrd][1]+x[nPosCpo][1] < y[nPosArq][1]+y[nPosOrd][1]+y[nPosCpo][1] } )

oProcess:SetRegua2( Len( aSX3 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 )
cAliasAtu := ""

For nI := 1 To Len( aSX3 )

	//
	// Verifica se o campo faz parte de um grupo e ajusta tamanho
	//
	If !Empty( aSX3[nI][nPosSXG][1] )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX3[nI][nPosSXG][1] ) )
			If aSX3[nI][nPosTam][1] <> SXG->XG_SIZE
				aSX3[nI][nPosTam][1] := SXG->XG_SIZE
				AutoGrLog( "O tamanho do campo " + aSX3[nI][nPosCpo][1] + " NÃO atualizado e foi mantido em [" + ;
				AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF + ;
				" por pertencer ao grupo de campos [" + SXG->XG_GRUPO + "]" + CRLF )
			EndIf
		EndIf
	EndIf

	SX3->( dbSetOrder( 2 ) )

	If !( aSX3[nI][nPosArq][1] $ cAlias )
		cAlias += aSX3[nI][nPosArq][1] + "/"
		aAdd( aArqUpd, aSX3[nI][nPosArq][1] )
	EndIf

	If !SX3->( dbSeek( PadR( aSX3[nI][nPosCpo][1], nTamSeek ) ) )

		//
		// Busca ultima ocorrencia do alias
		//
		If ( aSX3[nI][nPosArq][1] <> cAliasAtu )
			cSeqAtu   := "00"
			cAliasAtu := aSX3[nI][nPosArq][1]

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
				SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ][1] ) )

			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

		AutoGrLog( "Criado campo " + aSX3[nI][nPosCpo][1] )

	Else

		//
		// Verifica se o campo faz parte de um grupo e ajsuta tamanho
		//
		If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG][1]
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( SX3->X3_GRPSXG ) )
				If aSX3[nI][nPosTam][1] <> SXG->XG_SIZE
					aSX3[nI][nPosTam][1] := SXG->XG_SIZE
					AutoGrLog( "O tamanho do campo " + aSX3[nI][nPosCpo][1] + " NÃO atualizado e foi mantido em [" + ;
					AllTrim( Str( SXG->XG_SIZE ) ) + "]"+ CRLF + ;
					"   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]" + CRLF )
				EndIf
			EndIf
		EndIf

		//
		// Verifica todos os campos
		//
		For nJ := 1 To Len( aSX3[nI] )

			//
			// Se o campo estiver diferente da estrutura
			//
			If aSX3[nI][nJ][2]
				cX3Campo := AllTrim( aEstrut[nJ][1] )
				cX3Dado  := SX3->( FieldGet( aEstrut[nJ][2] ) )

				If  aEstrut[nJ][2] > 0 .AND. ;
					PadR( StrTran( AllToChar( cX3Dado ), " ", "" ), 250 ) <> ;
					PadR( StrTran( AllToChar( aSX3[nI][nJ][1] ), " ", "" ), 250 ) .AND. ;
					!cX3Campo == "X3_ORDEM"

					cMsg := "O campo " + aSX3[nI][nPosCpo][1] + " está com o " + cX3Campo + ;
					" com o conteúdo" + CRLF + ;
					"[" + RTrim( AllToChar( cX3Dado ) ) + "]" + CRLF + ;
					"que será substituído pelo NOVO conteúdo" + CRLF + ;
					"[" + RTrim( AllToChar( aSX3[nI][nJ][1] ) ) + "]" + CRLF + ;
					"Deseja substituir ? "

					If      lTodosSim
						nOpcA := 1
					ElseIf  lTodosNao
						nOpcA := 2
					Else
						nOpcA := Aviso( "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS", cMsg, { "Sim", "Não", "Sim p/Todos", "Não p/Todos" }, 3, "Diferença de conteúdo - SX3" )
						lTodosSim := ( nOpcA == 3 )
						lTodosNao := ( nOpcA == 4 )

						If lTodosSim
							nOpcA := 1
							lTodosSim := MsgNoYes( "Foi selecionada a opção de REALIZAR TODAS alterações no SX3 e NÃO MOSTRAR mais a tela de aviso." + CRLF + "Confirma a ação [Sim p/Todos] ?" )
						EndIf

						If lTodosNao
							nOpcA := 2
							lTodosNao := MsgNoYes( "Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SX3 que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso." + CRLF + "Confirma esta ação [Não p/Todos]?" )
						EndIf

					EndIf

					If nOpcA == 1
						AutoGrLog( "Alterado campo " + aSX3[nI][nPosCpo][1] + CRLF + ;
						"   " + PadR( cX3Campo, 10 ) + " de [" + AllToChar( cX3Dado ) + "]" + CRLF + ;
						"            para [" + AllToChar( aSX3[nI][nJ][1] )           + "]" + CRLF )

						RecLock( "SX3", .F. )
						FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ][1] )
						MsUnLock()
					EndIf

				EndIf

			EndIf

		Next

	EndIf

	oProcess:IncRegua2( "Atualizando Campos de Tabelas (SX3)..." )

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF )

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
@since  28/04/2017
@obs    Gerado por COMPADIC - V.4.15.10.6 EFS / Upd. V.4.19.13 EFS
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
@since  28/04/2017
@obs    Gerado por COMPADIC - V.4.15.10.6 EFS / Upd. V.4.19.13 EFS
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
