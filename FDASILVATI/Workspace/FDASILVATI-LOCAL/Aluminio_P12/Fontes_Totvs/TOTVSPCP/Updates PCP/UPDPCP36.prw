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
/*/{Protheus.doc} UPDPCP36
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  10/03/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function UPDPCP36( cEmpAmb, cFilAmb )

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
					MsgStop( "Atualização Realizada.", "UPDPCP" )
				Else
					MsgStop( "Atualização não Realizada.", "UPDPCP" )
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
			MsgStop( "Atualização não Realizada.", "UPDPCP" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "UPDPCP" )

	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  10/03/2016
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
			// Atualiza o dicionário SX3
			//------------------------------------
			FSAtuSX3()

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

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX1         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de perguntas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX1()

			//------------------------------------
			// Atualiza o dicionário SXB
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de consultas padrão" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXB()


			//------------------------------------
			// Atualiza os helps
			//------------------------------------
			oProcess:IncRegua1( "Helps de Campo" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuHlp()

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
@since  10/03/2016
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
Local cTexto    := ""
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
// Campos Tabela CZE
//
aAdd( aSX3, { ;
	{'CZE'																	, .T.}, ; //X3_ARQUIVO
	{'03'																	, .T.}, ; //X3_ORDEM
	{'CZE_CDAB'																, .T.}, ; //X3_CAMPO
	{'C'																	, .T.}, ; //X3_TIPO
	{10																		, .T.}, ; //X3_TAMANHO
	{0																		, .T.}, ; //X3_DECIMAL
	{'Atributo'																, .T.}, ; //X3_TITULO
	{'Atributo'																, .T.}, ; //X3_TITSPA
	{'Attribute'															, .T.}, ; //X3_TITENG
	{'Atributo'																, .T.}, ; //X3_DESCRIC
	{'Atributo'																, .T.}, ; //X3_DESCSPA
	{'Attribute'															, .T.}, ; //X3_DESCENG
	{'9999999999'															, .T.}, ; //X3_PICTURE
	{'PCPA102VAL()'															, .T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, .T.}, ; //X3_USADO
	{''																		, .T.}, ; //X3_RELACAO
	{'CZB003'																, .T.}, ; //X3_F3
	{1																		, .T.}, ; //X3_NIVEL
	{Chr(135) + Chr(128)													, .T.}, ; //X3_RESERV
	{''																		, .T.}, ; //X3_CHECK
	{'S'																	, .T.}, ; //X3_TRIGGER
	{''																		, .T.}, ; //X3_PROPRI
	{'S'																	, .T.}, ; //X3_BROWSE
	{'A'																	, .T.}, ; //X3_VISUAL
	{'R'																	, .T.}, ; //X3_CONTEXT
	{''																		, .T.}, ; //X3_OBRIGAT
	{''																		, .T.}, ; //X3_VLDUSER
	{''																		, .T.}, ; //X3_CBOX
	{''																		, .T.}, ; //X3_CBOXSPA
	{''																		, .T.}, ; //X3_CBOXENG
	{''																		, .T.}, ; //X3_PICTVAR
	{'PCPA102WAB()'															, .T.}, ; //X3_WHEN
	{''																		, .T.}, ; //X3_INIBRW
	{''																		, .T.}, ; //X3_GRPSXG
	{''																		, .T.}, ; //X3_FOLDER
	{''																		, .T.}, ; //X3_CONDSQL
	{''																		, .T.}, ; //X3_CHKSQL
	{'S'																	, .T.}, ; //X3_IDXSRV
	{'N'																	, .T.}, ; //X3_ORTOGRA
	{''																		, .T.}, ; //X3_TELA
	{'1'																	, .T.}, ; //X3_POSLGT
	{'N'																	, .T.}, ; //X3_IDXFLD
	{''																		, .T.}, ; //X3_AGRUP
	{'S'																	, .T.}, ; //X3_MODAL
	{'S'																	, .T.}} ) //X3_PYME

//
// Campos Tabela NNR
//
aAdd( aSX3, { ;
	{'NNR'																	, .T.} , ; //X3_ARQUIVO
	{'10'																	, .T.} , ; //X3_ORDEM
	{'NNR_ARMALT'															, .T.} , ; //X3_CAMPO
	{'C'																	, .T.} , ; //X3_TIPO
	{1																		, .T.} , ; //X3_TAMANHO
	{0																		, .T.} , ; //X3_DECIMAL
	{'Ver Sld Alt'															, .T.} , ; //X3_TITULO
	{'Ver Sld Alt'															, .T.} , ; //X3_TITSPA
	{'Ver Sld Alt'															, .T.} , ; //X3_TITENG
	{'Verifica sld. alternativo'											, .T.} , ; //X3_DESCRIC
	{'Verifica sld. alternativo'											, .T.} , ; //X3_DESCSPA
	{'Verifica sld. alternativo'											, .T.} , ; //X3_DESCENG
	{''																		, .T.} , ; //X3_PICTURE
	{''																		, .T.} , ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T.} , ; //X3_USADO
	{'2'																	, .T.} , ; //X3_RELACAO
	{''																		, .T.} , ; //X3_F3
	{0																		, .T.} , ; //X3_NIVEL
	{Chr(254) + Chr(192)													, .T.} , ; //X3_RESERV
	{''																		, .T.} , ; //X3_CHECK
	{''																		, .T.} , ; //X3_TRIGGER
	{'U'																	, .T.} , ; //X3_PROPRI
	{'N'																	, .T.} , ; //X3_BROWSE
	{'A'																	, .T.} , ; //X3_VISUAL
	{'R'																	, .T.} , ; //X3_CONTEXT
	{''																		, .T.} , ; //X3_OBRIGAT
	{''																		, .T.} , ; //X3_VLDUSER
	{'1=Sim;2=Nao;'															, .T.} , ; //X3_CBOX
	{''																		, .T.} , ; //X3_CBOXSPA
	{''																		, .T.} , ; //X3_CBOXENG
	{''																		, .T.} , ; //X3_PICTVAR
	{''																		, .T.} , ; //X3_WHEN
	{''																		, .T.} , ; //X3_INIBRW
	{''																		, .T.} , ; //X3_GRPSXG
	{''																		, .T.} , ; //X3_FOLDER
	{''																		, .T.} , ; //X3_CONDSQL
	{''																		, .T.} , ; //X3_CHKSQL
	{''																		, .T.} , ; //X3_IDXSRV
	{'N'																	, .T.} , ; //X3_ORTOGRA
	{''																		, .T.} , ; //X3_TELA
	{'1'																	, .T.} , ; //X3_POSLGT
	{'N'																	, .T.} , ; //X3_IDXFLD
	{''																		, .T.} , ; //X3_AGRUP
	{''																		, .T.} , ; //X3_MODAL
	{''																		, .T.} } ) //X3_PYME

//
// Campos Tabela SG2
//
aAdd( aSX3, { ;
	{'SG2'																	, .T.} , ; //X3_ARQUIVO
	{'42'																	, .T.} , ; //X3_ORDEM
	{'G2_DTINI'																, .T.} , ; //X3_CAMPO
	{'D'																	, .T.} , ; //X3_TIPO
	{8																		, .T.} , ; //X3_TAMANHO
	{0																		, .T.} , ; //X3_DECIMAL
	{'Dt Vl Ini'															, .T.} , ; //X3_TITULO
	{'Dt Vl Ini'															, .T.} , ; //X3_TITSPA
	{'Dt Vl Ini'															, .T.} , ; //X3_TITENG
	{'Data de validade inicial'												, .T.} , ; //X3_DESCRIC
	{'Data de validade inicial'												, .T.} , ; //X3_DESCSPA
	{'Data de validade inicial'												, .T.} , ; //X3_DESCENG
	{''																		, .T.} , ; //X3_PICTURE
	{''																		, .T.} , ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T.} , ; //X3_USADO
	{''																		, .T.} , ; //X3_RELACAO
	{''																		, .T.} , ; //X3_F3
	{0																		, .T.} , ; //X3_NIVEL
	{Chr(254) + Chr(192)													, .T.} , ; //X3_RESERV
	{''																		, .T.} , ; //X3_CHECK
	{''																		, .T.} , ; //X3_TRIGGER
	{'U'																	, .T.} , ; //X3_PROPRI
	{'N'																	, .T.} , ; //X3_BROWSE
	{'A'																	, .T.} , ; //X3_VISUAL
	{'R'																	, .T.} , ; //X3_CONTEXT
	{''																		, .T.} , ; //X3_OBRIGAT
	{''																		, .T.} , ; //X3_VLDUSER
	{''																		, .T.} , ; //X3_CBOX
	{''																		, .T.} , ; //X3_CBOXSPA
	{''																		, .T.} , ; //X3_CBOXENG
	{''																		, .T.} , ; //X3_PICTVAR
	{''																		, .T.} , ; //X3_WHEN
	{''																		, .T.} , ; //X3_INIBRW
	{''																		, .T.} , ; //X3_GRPSXG
	{''																		, .T.} , ; //X3_FOLDER
	{''																		, .T.} , ; //X3_CONDSQL
	{''																		, .T.} , ; //X3_CHKSQL
	{''																		, .T.} , ; //X3_IDXSRV
	{'N'																	, .T.} , ; //X3_ORTOGRA
	{''																		, .T.} , ; //X3_TELA
	{'1'																	, .T.} , ; //X3_POSLGT
	{'N'																	, .T.} , ; //X3_IDXFLD
	{''																		, .T.} , ; //X3_AGRUP
	{''																		, .T.} , ; //X3_MODAL
	{''																		, .T.} } ) //X3_PYME

aAdd( aSX3, { ;
	{'SG2'																	, .T.} , ; //X3_ARQUIVO
	{'43'																	, .T.} , ; //X3_ORDEM
	{'G2_DTFIM'																, .T.} , ; //X3_CAMPO
	{'D'																	, .T.} , ; //X3_TIPO
	{8																		, .T.} , ; //X3_TAMANHO
	{0																		, .T.} , ; //X3_DECIMAL
	{'Dt Vl Fim'															, .T.} , ; //X3_TITULO
	{'Dt Vl Fim'															, .T.} , ; //X3_TITSPA
	{'Dt Vl Fim'															, .T.} , ; //X3_TITENG
	{'Data de validade final'												, .T.} , ; //X3_DESCRIC
	{'Data de validade final'												, .T.} , ; //X3_DESCSPA
	{'Data de validade final'												, .T.} , ; //X3_DESCENG
	{''																		, .T.} , ; //X3_PICTURE
	{''																		, .T.} , ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T.} , ; //X3_USADO
	{''																		, .T.} , ; //X3_RELACAO
	{''																		, .T.} , ; //X3_F3
	{0																		, .T.} , ; //X3_NIVEL
	{Chr(254) + Chr(192)													, .T.} , ; //X3_RESERV
	{''																		, .T.} , ; //X3_CHECK
	{''																		, .T.} , ; //X3_TRIGGER
	{'U'																	, .T.} , ; //X3_PROPRI
	{'N'																	, .T.} , ; //X3_BROWSE
	{'A'																	, .T.} , ; //X3_VISUAL
	{'R'																	, .T.} , ; //X3_CONTEXT
	{''																		, .T.} , ; //X3_OBRIGAT
	{''																		, .T.} , ; //X3_VLDUSER
	{''																		, .T.} , ; //X3_CBOX
	{''																		, .T.} , ; //X3_CBOXSPA
	{''																		, .T.} , ; //X3_CBOXENG
	{''																		, .T.} , ; //X3_PICTVAR
	{''																		, .T.} , ; //X3_WHEN
	{''																		, .T.} , ; //X3_INIBRW
	{''																		, .T.} , ; //X3_GRPSXG
	{''																		, .T.} , ; //X3_FOLDER
	{''																		, .T.} , ; //X3_CONDSQL
	{''																		, .T.} , ; //X3_CHKSQL
	{''																		, .T.} , ; //X3_IDXSRV
	{'N'																	, .T.} , ; //X3_ORTOGRA
	{''																		, .T.} , ; //X3_TELA
	{'1'																	, .T.} , ; //X3_POSLGT
	{'N'																	, .T.} , ; //X3_IDXFLD
	{''																		, .T.} , ; //X3_AGRUP
	{''																		, .T.} , ; //X3_MODAL
	{''																		, .T.} } ) //X3_PYME

//
// Campos Tabela SHY
//
aAdd( aSX3, { ;
	{'SHY'																	, .T.} , ; //X3_ARQUIVO
	{'18'																	, .T.} , ; //X3_ORDEM
	{'HY_DESCRI'															, .T.} , ; //X3_CAMPO
	{'C'																	, .T.} , ; //X3_TIPO
	{20																		, .T.} , ; //X3_TAMANHO
	{0																		, .T.} , ; //X3_DECIMAL
	{'Descr. Oper.'															, .T.} , ; //X3_TITULO
	{'Descr. Oper.'															, .T.} , ; //X3_TITSPA
	{'Descr. Oper.'															, .T.} , ; //X3_TITENG
	{'Descricao da operacao'												, .T.} , ; //X3_DESCRIC
	{'Descricao da operacao'												, .T.} , ; //X3_DESCSPA
	{'Descricao da operacao'												, .T.} , ; //X3_DESCENG
	{'@!'																	, .T.} , ; //X3_PICTURE
	{''																		, .T.} , ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T.} , ; //X3_USADO
	{''																		, .T.} , ; //X3_RELACAO
	{''																		, .T.} , ; //X3_F3
	{0																		, .T.} , ; //X3_NIVEL
	{Chr(254) + Chr(192)													, .T.} , ; //X3_RESERV
	{''																		, .T.} , ; //X3_CHECK
	{''																		, .T.} , ; //X3_TRIGGER
	{'U'																	, .T.} , ; //X3_PROPRI
	{'N'																	, .T.} , ; //X3_BROWSE
	{'A'																	, .T.} , ; //X3_VISUAL
	{'R'																	, .T.} , ; //X3_CONTEXT
	{''																		, .T.} , ; //X3_OBRIGAT
	{''																		, .T.} , ; //X3_VLDUSER
	{''																		, .T.} , ; //X3_CBOX
	{''																		, .T.} , ; //X3_CBOXSPA
	{''																		, .T.} , ; //X3_CBOXENG
	{''																		, .T.} , ; //X3_PICTVAR
	{''																		, .T.} , ; //X3_WHEN
	{''																		, .T.} , ; //X3_INIBRW
	{''																		, .T.} , ; //X3_GRPSXG
	{''																		, .T.} , ; //X3_FOLDER
	{''																		, .T.} , ; //X3_CONDSQL
	{''																		, .T.} , ; //X3_CHKSQL
	{''																		, .T.} , ; //X3_IDXSRV
	{'N'																	, .T.} , ; //X3_ORTOGRA
	{''																		, .T.} , ; //X3_TELA
	{'1'																	, .T.} , ; //X3_POSLGT
	{'N'																	, .T.} , ; //X3_IDXFLD
	{''																		, .T.} , ; //X3_AGRUP
	{''																		, .T.} , ; //X3_MODAL
	{''																		, .T.} } ) //X3_PYME


//
// Campos Tabela SGF
//
aAdd( aSX3, { ;
	{'SGF'																	, .T.} , ; //X3_ARQUIVO
	{'03'																	, .T.} , ; //X3_ORDEM
	{'GF_ROTEIRO'															, .T.} , ; //X3_CAMPO
	{'C'																	, .T.} , ; //X3_TIPO
	{2																		, .T.} , ; //X3_TAMANHO
	{0																		, .T.} , ; //X3_DECIMAL
	{'Roteiro'																, .T.} , ; //X3_TITULO
	{'Guia'																	, .T.} , ; //X3_TITSPA
	{'Itinerary'															, .T.} , ; //X3_TITENG
	{'Roteiro'																, .T.} , ; //X3_DESCRIC
	{'Guia'																	, .T.} , ; //X3_DESCSPA
	{'Itinerary'															, .T.} , ; //X3_DESCENG
	{'@!'																	, .T.} , ; //X3_PICTURE
	{'NaoVazio() .AND. ExistCpo("SG2",M->GF_PRODUTO+M->GF_ROTEIRO,1)'		, .T.} , ; //X3_VALID
	{Chr(136) + Chr(144) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(129) + Chr(176) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T.} , ; //X3_USADO
	{''																		, .T.} , ; //X3_RELACAO
	{'SG2001'																, .T.} , ; //X3_F3
	{1																		, .T.} , ; //X3_NIVEL
	{Chr(133) + Chr(128)													, .T.} , ; //X3_RESERV
	{''																		, .T.} , ; //X3_CHECK
	{''																		, .T.} , ; //X3_TRIGGER
	{''																		, .T.} , ; //X3_PROPRI
	{'S'																	, .T.} , ; //X3_BROWSE
	{'A'																	, .T.} , ; //X3_VISUAL
	{'R'																	, .T.} , ; //X3_CONTEXT
	{''																		, .T.} , ; //X3_OBRIGAT
	{''																		, .T.} , ; //X3_VLDUSER
	{''																		, .T.} , ; //X3_CBOX
	{''																		, .T.} , ; //X3_CBOXSPA
	{''																		, .T.} , ; //X3_CBOXENG
	{''																		, .T.} , ; //X3_PICTVAR
	{''																		, .T.} , ; //X3_WHEN
	{''																		, .T.} , ; //X3_INIBRW
	{''																		, .T.} , ; //X3_GRPSXG
	{''																		, .T.} , ; //X3_FOLDER
	{''																		, .T.} , ; //X3_CONDSQL
	{''																		, .T.} , ; //X3_CHKSQL
	{'N'																	, .T.} , ; //X3_IDXSRV
	{'N'																	, .T.} , ; //X3_ORTOGRA
	{''																		, .T.} , ; //X3_TELA
	{'1'																	, .T.} , ; //X3_POSLGT
	{'N'																	, .T.} , ; //X3_IDXFLD
	{''																		, .T.} , ; //X3_AGRUP
	{'N'																	, .T.} , ; //X3_MODAL
	{'N'																	, .T.} } ) //X3_PYME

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
	// Verifica se o campo faz parte de um grupo e ajsuta tamanho
	//
	If !Empty( aSX3[nI][nPosSXG][1] )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX3[nI][nPosSXG][1] ) )
			If aSX3[nI][nPosTam][1] <> SXG->XG_SIZE
				aSX3[nI][nPosTam][1] := SXG->XG_SIZE
				cTexto := "O tamanho do campo " + aSX3[nI][nPosCpo][1] + " NÃO atualizado e foi mantido em ["
				cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF
				cTexto += "   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]"
				AutoGrLog( cTexto )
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
        
        AutoGrLog( "Criado o campo " + aSX3[nI][nPosCpo][1] )

	Else

		//
		// Verifica se o campo faz parte de um grupo e ajsuta tamanho
		//
		If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG][1]
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( SX3->X3_GRPSXG ) )
				If aSX3[nI][nPosTam][1] <> SXG->XG_SIZE
					aSX3[nI][nPosTam][1] := SXG->XG_SIZE
					cTexto :=  "O tamanho do campo " + aSX3[nI][nPosCpo][1] + " NÃO atualizado e foi mantido em ["
					cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]"+ CRLF
					cTexto +=  "   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]"
					AutoGrLog( cTexto )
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
				If  aEstrut[nJ][2] > 0 .AND. ;
					PadR( StrTran( AllToChar( SX3->( FieldGet( aEstrut[nJ][2] ) ) ), " ", "" ), 250 ) <> ;
					PadR( StrTran( AllToChar( aSX3[nI][nJ][1]                     ), " ", "" ), 250 ) .AND. ;
					!AllTrim( aEstrut[nJ][1] ) == "X3_ORDEM"

					cMsg := "O campo " + aSX3[nI][nPosCpo][1] + " está com o " + SX3->( FieldName( aEstrut[nJ][2] ) ) + ;
					" com o conteúdo" + CRLF + ;
					"[" + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) )   + "]" + CRLF + ;
					"que será substituído pelo NOVO conteúdo" + CRLF + ;
					"[" + RTrim( AllToChar( aSX3[nI][nJ][1] ) )           + "]" + CRLF + ;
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
						cTexto := "Alterado o campo " + aSX3[nI][nPosCpo][1] + CRLF
						cTexto += "   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + " de [" + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF
						cTexto += "            para [" + AllToChar( aSX3[nI][nJ][1] )          + "]"

                        AutoGrLog( cTexto )

						RecLock( "SX3", .F. )
						FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ][1] )
						dbCommit()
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
/*/{Protheus.doc} FSAtuHlp
Função de processamento da gravação dos Helps de Campos

@author TOTVS Protheus
@since  10/03/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuHlp()
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

AutoGrLog( "Ínicio da Atualização" + " " + "Helps de Campos" + CRLF )


oProcess:IncRegua2( "Atualizando Helps de Campos ..." )

//
// Helps Tabela CZE
//
//
// Helps Tabela NNR
//
aHlpPor := {}
aAdd( aHlpPor, 'Verifica saldo alternativo.' )
aAdd( aHlpPor, 'Indica se durante a criação da ordem de' )
aAdd( aHlpPor, 'produção, o saldo do produto' )
aAdd( aHlpPor, 'alternativoserá considerado neste' )
aAdd( aHlpPor, 'armazém.         Este campo somente terá' )
aAdd( aHlpPor, 'efeito quando o parâmetro MV_ARMALTE' )
aAdd( aHlpPor, 'estiver ativo, e   não for o armazém' )
aAdd( aHlpPor, 'padrão do produto.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PNNR_ARMALT", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "NNR_ARMALT" )

//
// Helps Tabela SG2
//
aHlpPor := {}
aAdd( aHlpPor, 'Indica a data de validade inicial da' )
aAdd( aHlpPor, 'operação. Se a data de validade inicial' )
aAdd( aHlpPor, 'for maior que a data de utilização da' )
aAdd( aHlpPor, 'operação, a operação será' )
aAdd( aHlpPor, 'desconsiderada.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PG2_DTINI  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "G2_DTINI" )

aHlpPor := {}
aAdd( aHlpPor, 'Indica a data de validade final da' )
aAdd( aHlpPor, 'operação. Se a data de validade final' )
aAdd( aHlpPor, 'for menor que a data de utilização da' )
aAdd( aHlpPor, 'operação, a operação será' )
aAdd( aHlpPor, 'desconsiderada.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PG2_DTFIM  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "G2_DTFIM" )

//
// Helps Tabela SHY
//
aHlpPor := {}
aAdd( aHlpPor, 'Descrição da operaçao.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PHY_DESCRI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( "Atualizado o Help do campo " + "HY_DESCRI" )

AutoGrLog( CRLF + "Final da Atualização" + " " + "Helps de Campos" + CRLF + Replicate( "-", 128 ) + CRLF )

Return {}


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
@since  10/03/2016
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
@since  10/03/2016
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
	'MV_ARMALTE'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Considera o saldo dos produtos alternativos em tod'					, ; //X6_DESCRIC
	'Considera saldo de Prod. Alternativos en todos los'					, ; //X6_DSCSPA
	'Considers alternative product balance in all'							, ; //X6_DSCENG
	'os os armazens durante a criacao das ordens de pro'					, ; //X6_DESC1
	'almacenes durante creación de Órd. de Prod.'							, ; //X6_DSCSPA1
	'warehouse during the creation of production'							, ; //X6_DSCENG1
	'ducao. 1=Nao;2=Sim.'													, ; //X6_DESC2
	'1=No;2=Sí.'															, ; //X6_DSCSPA2
	'orders. 1=No;2=Yes.'													, ; //X6_DSCENG2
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSX1 º Autor ³ TOTVS Protheus     º Data ³  20/09/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX1 - Perguntas     ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX1   - Gerado por COMPADIC / Upd. V.4.10.6 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSX1()
Local aEstrut   := {}
Local aSX1      := {}
Local aStruDic  := SX1->( dbStruct() )
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTam1     := Len( SX1->X1_GRUPO )
Local nTam2     := Len( SX1->X1_ORDEM )
Local cTexto    := ""
cTexto  += "Inicio Atualizacao " + cAlias + CRLF + CRLF

aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
             "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
             "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
             "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
             "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
             "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
             "X1_IDFIL"   }


aAdd( aSX1, { ;
	'MTR820'																, ; //X1_GRUPO
	'13'																	, ; //X1_ORDEM
	'Imprime operações vencidas?'											, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	2																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR13'																, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Sí'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	'Não'																	, ; //X1_DEF02
	'No'																	, ; //X1_DEFSPA2
	'No'																	, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'.MTR82013.'															, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL
//
//PCPA104A
//
aAdd( aSX1, {'PCPA104A','01','Produto de?','','','MV_CH0','C',15,0,0,'G','','MV_PAR01','','','','','','','','','','','','','','','','','','','','','','','','','SB1','','','.PCPA104A01.','@!',''} )
aAdd( aSX1, {'PCPA104A','02','Produto ate?','','','MV_CH0','C',15,0,0,'G','','MV_PAR02','','','','ZZZZZZZZZZZZZZZ','','','','','','','','','','','','','','','','','','','','','SB1','','','.PCPA104A02.','@!',''} )
aAdd( aSX1, {'PCPA104A','03','Recurso de?','','','MV_CH0','C',6,0,0,'G','','MV_PAR03','','','','','','','','','','','','','','','','','','','','','','','','','SH1','','','.PCPA104A03.','@!',''} )
aAdd( aSX1, {'PCPA104A','04','Recurso ate?','','','MV_CH0','C',6,0,0,'G','','MV_PAR04','','','','ZZZZZZ','','','','','','','','','','','','','','','','','','','','','SH1','','','.PCPA104A04.','@!',''} )
aAdd( aSX1, {'PCPA104A','05','Grupo de estoque de?','','','MV_CH0','C',4,0,0,'G','','MV_PAR05','','','','','','','','','','','','','','','','','','','','','','','','','SBM','','','.PCPA104A05.','@!',''} )
aAdd( aSX1, {'PCPA104A','06','Grupo de estoque ate?','','','MV_CH0','C',4,0,0,'G','','MV_PAR06','','','','ZZZZ','','','','','','','','','','','','','','','','','','','','','SBM','','','.PCPA104A06.','@!',''} )
aAdd( aSX1, {'PCPA104A','07','Tipo de material de?','','','MV_CH0','C',2,0,0,'G','','MV_PAR07','','','','','','','','','','','','','','','','','','','','','','','','','02','','','.PCPA104A07.','@!',''} )
aAdd( aSX1, {'PCPA104A','08','Tipo de material ate?','','','MV_CH0','C',2,0,0,'G','','MV_PAR08','','','','ZZ','','','','','','','','','','','','','','','','','','','','','02','','','.PCPA104A08.','@!',''} )
aAdd( aSX1, {'PCPA104A','09','Familia tecnica de?','','','MV_CH0','C',5,0,0,'G','','MV_PAR09','','','','','','','','','','','','','','','','','','','','','','','','','CZL001','','','.PCPA104A09.','@!',''} )
aAdd( aSX1, {'PCPA104A','10','Familia tecnica ate?','','','MV_CH1','C',5,0,0,'G','','MV_PAR10','','','','ZZZZZ','','','','','','','','','','','','','','','','','','','','','CZL001','','','.PCPA104A10.','@!',''} )
aAdd( aSX1, {'PCPA104A','11','Versao ficha de?','','','MV_CH1','C',5,0,0,'G','','MV_PAR11','','','','','','','','','','','','','','','','','','','','','','','','','','','','.PCPA104A11.','@!',''} )
aAdd( aSX1, {'PCPA104A','12','Versao fica ate?','','','MV_CH1','C',5,0,0,'G','','MV_PAR12','','','','99999','','','','','','','','','','','','','','','','','','','','','','','','.PCPA104A12.','@!',''} )
aAdd( aSX1, {'PCPA104A','13','Data ficha de?','','','MV_CH1','D',8,0,0,'G','','MV_PAR13','','','','','','','','','','','','','','','','','','','','','','','','','','','','.PCPA104A13.','',''} )
aAdd( aSX1, {'PCPA104A','14','Data ficha ate?','','','MV_CH1','D',8,0,0,'G','','MV_PAR14','','','','99991231','','','','','','','','','','','','','','','','','','','','','','','','.PCPA104A14.','',''} )
aAdd( aSX1, {'PCPA104A','15','Template de?','','','MV_CH1','C',5,0,0,'G','','MV_PAR15','','','','','','','','','','','','','','','','','','','','','','','','','CZD001','','','.PCPA104A15.','@!',''} )
aAdd( aSX1, {'PCPA104A','16','Template ate?','','','MV_CH1','C',5,0,0,'G','','MV_PAR16','','','','ZZZZZ','','','','','','','','','','','','','','','','','','','','','CZD001','','','.PCPA104A16.','@!',''} )

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX1 ) )

dbSelectArea( "SX1" )
SX1->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX1 )

	oProcess:IncRegua2( "Atualizando perguntas..." )

	If !SX1->( dbSeek( PadR( aSX1[nI][1], nTam1 ) + PadR( aSX1[nI][2], nTam2 ) ) )
		cTexto +=  "Pergunta Criada. Grupo/Ordem "  + aSX1[nI][1] + "/" + aSX1[nI][2] + CRLF
		RecLock( "SX1", .T. )
	Else
		cTexto +=  "Pergunta Alterada. Grupo/Ordem " + aSX1[nI][1] + "/" + aSX1[nI][2] + CRLF
		RecLock( "SX1", .F. )
	EndIf

	For nJ := 1 To Len( aSX1[nI] )
		If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
			SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aSX1[nI][nJ] ) )
		EndIf
	Next nJ

	MsUnLock()

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SX1" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF
AutoGrLog( cTexto )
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
// Consulta SG2001
//
aAdd( aSXB, { ;
    'SG2001'                                                                , ; //XB_ALIAS
    '1'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    'RE'                                                                    , ; //XB_COLUNA
    'Roteiro de operacoes'                                                  , ; //XB_DESCRI
    'Proced. Operac.'	                                                    , ; //XB_DESCSPA
    'Operation Script'                                                      , ; //XB_DESCENG
    'SG2'                                                                   } ) //XB_CONTEM

aAdd( aSXB, { ;
    'SG2001'                                                                , ; //XB_ALIAS
    '2'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''	                                                                    , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'MATA637SG2()'                                                          } ) //XB_CONTEM

aAdd( aSXB, { ;
    'SG2001'                                                                , ; //XB_ALIAS
    '5'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''	                                                                    , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'SG2->G2_CODIGO'                                                        } ) //XB_CONTEM

//
// Consulta CZB003
//
aAdd( aSXB, { ;
    'CZB003'                                                                , ; //XB_ALIAS
    '1'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    'RE'                                                                    , ; //XB_COLUNA
    'Atributos'                                                             , ; //XB_DESCRI
    'Atributos'	                                                            , ; //XB_DESCSPA
    'Features'                                                              , ; //XB_DESCENG
    'CZB'                                                                   } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CZB003'                                                                , ; //XB_ALIAS
    '2'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    '01'                                                                    , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''	                                                                    , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'PCPA102ATB()'                                                          } ) //XB_CONTEM

aAdd( aSXB, { ;
    'CZB003'                                                                , ; //XB_ALIAS
    '5'                                                                     , ; //XB_TIPO
    '01'                                                                    , ; //XB_SEQ
    ''                                                                      , ; //XB_COLUNA
    ''                                                                      , ; //XB_DESCRI
    ''	                                                                    , ; //XB_DESCSPA
    ''                                                                      , ; //XB_DESCENG
    'CZB->CZB_CDAB'                                                         } ) //XB_CONTEM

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