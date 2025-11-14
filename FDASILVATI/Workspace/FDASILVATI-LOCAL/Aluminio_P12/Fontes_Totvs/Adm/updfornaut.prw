#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDFORNAUT.CH"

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
/*/{Protheus.doc} UPDFORNAUT
Função de update de dicionários para compatibilização
@author William Matos
@since  23/06/2015
@version 1.0
/*/
//--------------------------------------------------------------------
User Function UPDFORNAUT( cEmpAmb, cFilAmb )

Local   aSay      := {}
Local   aButton   := {}
Local   aMarcadas := {}
Local   cTitulo   := STR0001
Local   cDesc1    := STR0002//"Esta rotina tem como função fazer  a atualização  dos dicionários do Sistema ( SX?/SIX )"
Local   cDesc2    := STR0003//"Este processo deve ser executado em modo exclusivo, ou seja não podem haver outros"
Local   cDesc3    := STR0004//"usuários  ou  jobs utilizando  o sistema. É extremamente recomendavél  que  se  faça um"
Local   cDesc4    := STR0005//"backup dos dicionários e da base de dados antes desta atualização, para que caso "
Local   cDesc5    := STR0006//"ocorram eventuais falhas, esse backup possa ser restaurado."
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
		If lAuto .OR. MsgNoYes( STR0007, cTitulo )
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas, lAuto ) }, STR0008, STR0009, .F. )
			oProcess:Activate()

			If lAuto
				If lOk
					MsgStop( STR0010, "" )
				Else
					MsgStop( STR0011, "" )
				EndIf
				dbCloseAll()
			Else
				If lOk
					Final( STR0012 )
				Else
					Final( STR0011 )
				EndIf
			EndIf

		Else
			MsgStop( STR0011, "" )

		EndIf

	Else
		MsgStop( STR0011, "" )

	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos
@author William Matos
@since  23/06/2015
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSTProc( lEnd, aMarcadas, lAuto )
Local   aInfo     := {}
Local   aRecnoSM0 := {}
Local   cAux      := ""
Local   cFile     := ""
Local   cFileLog  := ""
Local   cMask     := STR0015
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
				MsgStop( STR0016 + aRecnoSM0[nI][2] + STR0017 )
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( Replicate( " ", 128 ) )
			AutoGrLog( STR0018 )
			AutoGrLog( Replicate( " ", 128 ) )
			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( " " )
			AutoGrLog( STR0019 )
			AutoGrLog( " --------------------" )
			AutoGrLog( STR0020 + cEmpAnt + "/" + cFilAnt )
			AutoGrLog( STR0021 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) )
			AutoGrLog( STR0022 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) )
			AutoGrLog( STR0023 + DtoC( dDataBase ) )
			AutoGrLog( STR0024 + DtoC( Date() )  + " / " + Time() )
			AutoGrLog( STR0025 + GetEnvServer()  )
			AutoGrLog( STR0026 + GetSrvProfString( "StartPath", "" ) )
			AutoGrLog( STR0027 + GetSrvProfString( "RootPath" , "" ) )
			AutoGrLog( STR0028 + GetVersao(.T.) )
			AutoGrLog( STR0029 + __cUserId + " " +  cUserName )
			AutoGrLog( STR0030 + GetComputerName() )

			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				AutoGrLog( " " )
				AutoGrLog( STR0031 )
				AutoGrLog( " --------------------" )
				AutoGrLog( STR0032 + aInfo[nPos][1] )
				AutoGrLog( STR0033 + aInfo[nPos][2] )
				AutoGrLog( STR0034 + aInfo[nPos][5] )
				AutoGrLog( STR0035 + aInfo[nPos][6] )
				AutoGrLog( STR0036 + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) ) )
			EndIf
			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( " " )

			If !lAuto
				AutoGrLog( Replicate( "-", 128 ) )
				AutoGrLog( STR0037 + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF )
			EndIf

			oProcess:SetRegua1( 8 )

			//------------------------------------
			// Atualiza o dicionário SX3
			//------------------------------------
			FSAtuSX3()

			oProcess:IncRegua1( STR0038 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			oProcess:IncRegua2( STR0039 )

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
					MsgStop( STR0040 + aArqUpd[nX] + STR0041, STR0042 )
					AutoGrLog( STR0043 + aArqUpd[nX] )
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX

			//------------------------------------
			// Atualiza o dicionário SXA
			//------------------------------------
			oProcess:IncRegua1( STR0044 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXA()

			//------------------------------------
			// Atualiza o dicionário SX9
			//------------------------------------
			oProcess:IncRegua1( STR0045 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX9()

			//------------------------------------
			// Atualiza o dicionário SX1
			//------------------------------------
			oProcess:IncRegua1( STR0046 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX1()

			//------------------------------------
			// Atualiza os helps
			//------------------------------------
			oProcess:IncRegua1( STR0047 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuHlp()
			FSAtuHlpX1()

			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( STR0048 + DtoC( Date() ) + " / " + Time() )
			AutoGrLog( Replicate( "-", 128 ) )

			RpcClearEnv()

		Next nI

		If !lAuto

			cTexto := LeLog()

			Define Font oFont Name "Mono AS" Size 5, 12

			Define MsDialog oDlg Title STR0049 From 3, 0 to 340, 417 Pixel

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
@author William Matos
@since  23/06/2015
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX3()
Local aEstrut   := {}
Local aSX3      := {}
Local cAlias    := ""
Local cAliasAtu := ""
Local cSeqAtu   := ""
Local cX3Campo  := ""
Local cX3Dado   := ""
Local nI        := 0
Local nJ        := 0
Local nPosArq   := 0
Local nPosCpo   := 0
Local nPosOrd   := 0
Local nPosSXG   := 0
Local nPosTam   := 0
Local nPosVld   := 0
Local nSeqAtu   := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )

AutoGrLog( STR0050 + " SX3" + CRLF )

aEstrut := { { "X3_ARQUIVO", 0 }, { "X3_ORDEM"  , 0 }, { "X3_CAMPO"  , 0 }, { "X3_TIPO"   , 0 }, { "X3_TAMANHO", 0 }, { "X3_DECIMAL", 0 }, { "X3_TITULO" , 0 }, ;
             { "X3_TITSPA" , 0 }, { "X3_TITENG" , 0 }, { "X3_DESCRIC", 0 }, { "X3_DESCSPA", 0 }, { "X3_DESCENG", 0 }, { "X3_PICTURE", 0 }, { "X3_VALID"  , 0 }, ;
             { "X3_USADO"  , 0 }, { "X3_RELACAO", 0 }, { "X3_F3"     , 0 }, { "X3_NIVEL"  , 0 }, { "X3_RESERV" , 0 }, { "X3_CHECK"  , 0 }, { "X3_TRIGGER", 0 }, ;
             { "X3_PROPRI" , 0 }, { "X3_BROWSE" , 0 }, { "X3_VISUAL" , 0 }, { "X3_CONTEXT", 0 }, { "X3_OBRIGAT", 0 }, { "X3_VLDUSER", 0 }, { "X3_CBOX"   , 0 }, ;
             { "X3_CBOXSPA", 0 }, { "X3_CBOXENG", 0 }, { "X3_PICTVAR", 0 }, { "X3_WHEN"   , 0 }, { "X3_INIBRW" , 0 }, { "X3_GRPSXG" , 0 }, { "X3_FOLDER" , 0 }, ;
             { "X3_CONDSQL", 0 }, { "X3_CHKSQL" , 0 }, { "X3_IDXSRV" , 0 }, { "X3_ORTOGRA", 0 }, { "X3_TELA"   , 0 }, { "X3_POSLGT" , 0 }, { "X3_IDXFLD" , 0 }, ;
             { "X3_AGRUP"  , 0 }, { "X3_MODAL"  , 0 }, { "X3_PYME"   , 0 } }

aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )


//
// Campos Tabela SA2
//
aAdd( aSX3, { ;
	'SA2'																	, ; //X3_ARQUIVO
	'K7'																	, ; //X3_ORDEM
	'A2_CATEG'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Categ. SEFIP'															, ; //X3_TITULO
	'Categ. SEFIP'															, ; //X3_TITSPA
	'SEFIP Cat.'															, ; //X3_TITENG
	'Categoria para SEFIP'													, ; //X3_DESCRIC
	'Categoria para SEFIP'													, ; //X3_DESCSPA
	'Category for SEFIP'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(32) + Chr(32)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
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
	'8'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	''																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		, ; //X3_MODAL
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SA2'																	, ; //X3_ARQUIVO
	'K8'																	, ; //X3_ORDEM
	'A2_CODNIT'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	11																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Num Insc Aut'															, ; //X3_TITULO
	'Num Insc Aut'															, ; //X3_TITSPA
	'Fr.Reg.Nbr.'															, ; //X3_TITENG
	'Numero Inscricao Autonomo'												, ; //X3_DESCRIC
	'Num. Insc. Trabalhador'												, ; //X3_DESCSPA
	'Freelancer Reg. Number'												, ; //X3_DESCENG
	'@R 9999.9999.999'														, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(32) + Chr(32)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'8'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	''																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		, ; //X3_MODAL
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SA2'																	, ; //X3_ARQUIVO
	'K9'																	, ; //X3_ORDEM
	'A2_OCORREN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ocorrencia'															, ; //X3_TITULO
	'Evento'																, ; //X3_TITSPA
	'Occurrence'															, ; //X3_TITENG
	'Ocorrencia Sefip'														, ; //X3_DESCRIC
	'Ocorrencia Sefip'														, ; //X3_DESCSPA
	'Ocorrencia Sefip'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'FHIST()'																, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(32) + Chr(32)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'fOpOcor()'																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'8'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	''																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		, ; //X3_MODAL
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SA2'																	, ; //X3_ARQUIVO
	'L0'																	, ; //X3_ORDEM
	'A2_DTNASC'																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt Nasc'																, ; //X3_TITULO
	'Dt Nasc'																, ; //X3_TITSPA
	'Dt Nasc'																, ; //X3_TITENG
	'Data Nascimento'														, ; //X3_DESCRIC
	'Data Nascimento'														, ; //X3_DESCSPA
	'Data Nascimento'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
	'8'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		, ; //X3_MODAL
	''																		} ) //X3_PYME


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
				AutoGrLog( STR0051 + aSX3[nI][nPosCpo] + STR0052 + ;
				AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF + ;
				STR0053 + SXG->XG_GRUPO + "]" + CRLF )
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

		AutoGrLog( STR0054 + aSX3[nI][nPosCpo] )

	EndIf

	oProcess:IncRegua2( STR0055 )

Next nI

AutoGrLog( CRLF + STR0056 + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXA
Função de processamento da gravação do SXA - Pastas
@author William Matos
@since  23/06/2015
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXA()
Local aEstrut   := {}
Local aSXA      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nPosAgr   := 0
Local lAlterou  := .F.

AutoGrLog( STR0050 + " SXA" + CRLF )

aEstrut := { "XA_ALIAS"  , "XA_ORDEM"  , "XA_DESCRIC", "XA_DESCSPA", "XA_DESCENG", "XA_AGRUP"  , "XA_TIPO"   , ;
             "XA_PROPRI" }


//
// Tabela SA2
//
aAdd( aSXA, { ;
	'SA2'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	'Cadastrais'															, ; //XA_DESCRIC
	'De registro'															, ; //XA_DESCSPA
	'Records'																, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SA2'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	'CONTATO'																, ; //XA_DESCRIC
	'CONTATO'																, ; //XA_DESCSPA
	'CONTACT'																, ; //XA_DESCENG
	'01'																	, ; //XA_AGRUP
	'2'																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SA2'																	, ; //XA_ALIAS
	'2'																		, ; //XA_ORDEM
	'Adm/Fin.'																, ; //XA_DESCRIC
	'Adm./Fin.'																, ; //XA_DESCSPA
	'Adm./Fin.'																, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SA2'																	, ; //XA_ALIAS
	'3'																		, ; //XA_ORDEM
	'Fiscais'																, ; //XA_DESCRIC
	'Fiscales'																, ; //XA_DESCSPA
	'Fiscal'																, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SA2'																	, ; //XA_ALIAS
	'4'																		, ; //XA_ORDEM
	'Compras'																, ; //XA_DESCRIC
	'Compras'																, ; //XA_DESCSPA
	'Purchases'																, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SA2'																	, ; //XA_ALIAS
	'5'																		, ; //XA_ORDEM
	'Direitos autorais'														, ; //XA_DESCRIC
	'Derechos de autor'														, ; //XA_DESCSPA
	'Copyright'																, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SA2'																	, ; //XA_ALIAS
	'6'																		, ; //XA_ORDEM
	'TMS'																	, ; //XA_DESCRIC
	'TMS'																	, ; //XA_DESCSPA
	'TMS'																	, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SA2'																	, ; //XA_ALIAS
	'7'																		, ; //XA_ORDEM
	'Residente Exterior'													, ; //XA_DESCRIC
	'Residente Exterior'													, ; //XA_DESCSPA
	'Lives Abroad'															, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SA2'																	, ; //XA_ALIAS
	'8'																		, ; //XA_ORDEM
	'Autonomos'																, ; //XA_DESCRIC
	''																		, ; //XA_DESCSPA
	''																		, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

nPosAgr := aScan( aEstrut, { |x| AllTrim( x ) == "XA_AGRUP" } )

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSXA ) )

dbSelectArea( "SXA" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXA )

	If SXA->( dbSeek( aSXA[nI][1] + aSXA[nI][2] ) )

		lAlterou := .F.

		While !SXA->( EOF() ).AND.  SXA->( XA_ALIAS + XA_ORDEM ) == aSXA[nI][1] + aSXA[nI][2]

			If SXA->XA_AGRUP == aSXA[nI][nPosAgr]
				RecLock( "SXA", .F. )
				For nJ := 1 To Len( aSXA[nI] )
					If FieldPos( aEstrut[nJ] ) > 0 .AND. Alltrim(AllToChar(SXA->( FieldGet( nJ ) ))) <> Alltrim(AllToChar(aSXA[nI][nJ]))
						FieldPut( FieldPos( aEstrut[nJ] ), aSXA[nI][nJ] )
						lAlterou := .T.
					EndIf
				Next nJ
				dbCommit()
				MsUnLock()
			EndIf

			SXA->( dbSkip() )

		End

		If lAlterou
			AutoGrLog( STR0057 + aSXA[nI][1] + "/" + aSXA[nI][2] + "  " + aSXA[nI][3] )
		EndIf

	Else

		RecLock( "SXA", .T. )
		For nJ := 1 To Len( aSXA[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSXA[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()

		AutoGrLog( STR0058 + aSXA[nI][1] + "/" + aSXA[nI][2] + "  " + aSXA[nI][3] )

	EndIf

oProcess:IncRegua2( STR0059 ) //"Atualizando Arquivos (SXA)..."

Next nI

AutoGrLog( CRLF + STR0056 + " SXA" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX1
Função de processamento da gravação do SX1 - Perguntas

@author William Matos
@since  23/06/2015

@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX1()
Local aEstrut   := {}
Local aSX1      := {}
Local aStruDic  := SX1->( dbStruct() )
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTam1     := Len( SX1->X1_GRUPO )
Local nTam2     := Len( SX1->X1_ORDEM )
Local nPosPerg	:= 0
Local nPosOrd 	:= 0
Local nPosTam 	:= 0
Local nPosSXG 	:= 0

AutoGrLog( STR0050 + cAlias + CRLF )

aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
             "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
             "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
             "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
             "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
             "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
             "X1_IDFIL"  }

//
// Perguntas FINA404
//

aAdd( aSX1, { ;
	'FINA404'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Data de?'																, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'20150618'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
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
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'FINA404'																, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Data até?'																, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'20160602'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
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
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'FINA404'																, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'Do Fornecedor?'														, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'PADRAO'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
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
	'SA2A'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'FINA404'																, ; //X1_GRUPO
	'05'																	, ; //X1_ORDEM
	'Loja de?'																, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR05'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'01'																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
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
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'FINA404'																, ; //X1_GRUPO
	'06'																	, ; //X1_ORDEM
	'Ate Fornecedor?'														, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR06'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'PADRAO'																, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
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
	'SA2A'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'FINA404'																, ; //X1_GRUPO
	'07'																	, ; //X1_ORDEM
	'Loja até?'																, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR07'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'01'																	, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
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
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL


//
// Atualizando dicionário
//

nPosPerg:= aScan( aEstrut, "X1_GRUPO"   )
nPosOrd := aScan( aEstrut, "X1_ORDEM"   )
nPosTam := aScan( aEstrut, "X1_TAMANHO" )
nPosSXG := aScan( aEstrut, "X1_GRPSXG"  )

oProcess:SetRegua2( Len( aSX1 ) )

dbSelectArea( "SX1" )
SX1->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX1 )

	//
	// Verifica se o campo faz parte de um grupo e ajusta tamanho
	//
	If !Empty( aSX1[nI][nPosSXG]  )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX1[nI][nPosSXG] ) )
			If aSX1[nI][nPosTam] <> SXG->XG_SIZE
				aSX1[nI][nPosTam] := SXG->XG_SIZE
				AutoGrLog( STR0060 + aSX1[nI][nPosPerg] + " / " + aSX1[nI][nPosOrd] + STR0052 + ;
				AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF + ;
				STR0053 + SXG->XG_GRUPO + "]" + CRLF )
			EndIf
		EndIf
	EndIf

	oProcess:IncRegua2( STR0061 )

	If !SX1->( dbSeek( PadR( aSX1[nI][nPosPerg], nTam1 ) + PadR( aSX1[nI][nPosOrd], nTam2 ) ) )
		AutoGrLog( STR0062 + aSX1[nI][nPosPerg] + "/" + aSX1[nI][nPosOrd] )
		RecLock( "SX1", .T. )
	Else
		AutoGrLog( STR0063 + aSX1[nI][nPosPerg] + "/" + aSX1[nI][nPosOrd] )
		RecLock( "SX1", .F. )
	EndIf

	For nJ := 1 To Len( aSX1[nI] )
		If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
			SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aSX1[nI][nJ] ) )
		EndIf
	Next nJ

	MsUnLock()

Next nI

AutoGrLog( CRLF + STR0056 + " SX1" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX9
Função de processamento da gravação do SX9 - Relacionamento

@author William Matos
@since  23/06/2015

@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX9()
Local aEstrut   := {}
Local aSX9      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX9->X9_DOM )

AutoGrLog( STR0050 + " SX9" + CRLF )

aEstrut := { "X9_DOM"    , "X9_IDENT"  , "X9_CDOM"   , "X9_EXPDOM" , "X9_EXPCDOM", "X9_PROPRI" , "X9_LIGDOM" , ;
             "X9_LIGCDOM", "X9_CONDSQL", "X9_USEFIL" , "X9_VINFIL" , "X9_CHVFOR" , "X9_ENABLE" }


//
// Domínio SA2
//
aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'AA3'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'AA3_FORNEC+AA3_LOJAFO'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'AA1'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'AA1_CODFOR+AA1_LOJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'003'																	, ; //X9_IDENT
	'ACI'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'ACI_CHAVE'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#ACI_ENTIDA='SA2'"														, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'004'																	, ; //X9_IDENT
	'ABC'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'ABC_CODFOR+ABC_LOJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'005'																	, ; //X9_IDENT
	'AFO'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'AFO_FORNEC+AFO_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'006'																	, ; //X9_IDENT
	'AD6'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'AD6_CODFOR+AD6_LOJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'007'																	, ; //X9_IDENT
	'AI5'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'AI5_CODFOR+AI5_LOJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'008'																	, ; //X9_IDENT
	'AIB'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'AIB_CODFOR+AIB_LOJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'009'																	, ; //X9_IDENT
	'AIA'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'AIA_CODFOR+AIA_LOJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'010'																	, ; //X9_IDENT
	'AIC'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'AIC_FORNEC+AIC_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'011'																	, ; //X9_IDENT
	'AH1'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'AH1_AGENLI+AH1_LOJAGE'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'012'																	, ; //X9_IDENT
	'AH1'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'AH1_FORNEC+AH1_LOJAFO'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'013'																	, ; //X9_IDENT
	'AH2'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'AH2_FORNEC+AH2_LOJAFO'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'014'																	, ; //X9_IDENT
	'AH4'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'AH4_FORNEC+AH4_LOJAFO'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'015'																	, ; //X9_IDENT
	'AH5'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'AH5_FORNEC+AH5_LOJAFO'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'016'																	, ; //X9_IDENT
	'CDA'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'CDA_CLIFOR+CDA_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#CDA_TPMOVI='E'"														, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'017'																	, ; //X9_IDENT
	'CDH'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'CDH_FORTIT'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'018'																	, ; //X9_IDENT
	'CD2'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'CD2_CODFOR+CD2_LOJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'019'																	, ; //X9_IDENT
	'CD5'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'CD5_CODEXP'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'020'																	, ; //X9_IDENT
	'CD5'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'CD5_CODFAB'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'021'																	, ; //X9_IDENT
	'CE1'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'CE1_FORISS+CE1_LOJISS'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'022'																	, ; //X9_IDENT
	'CC1'																	, ; //X9_CDOM
	'A2_VINCULO'															, ; //X9_EXPDOM
	'CC1_CODIGO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'023'																	, ; //X9_IDENT
	'CNT'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'CNT_FORNEC+CNT_LJFORN'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'024'																	, ; //X9_IDENT
	'CNX'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'CNX_FORNEC+CNX_LJFORN'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'025'																	, ; //X9_IDENT
	'CNM'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'CNM_FORNEC+CNM_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'026'																	, ; //X9_IDENT
	'CNG'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'CNG_FORNEC+CNG_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'027'																	, ; //X9_IDENT
	'COC'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'COC_CODIGO+COC_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'028'																	, ; //X9_IDENT
	'CNC'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'CNC_CODIGO+CNC_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'029'																	, ; //X9_IDENT
	'CNA'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'CNA_FORNEC+CNA_LJFORN'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'030'																	, ; //X9_IDENT
	'CND'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'CND_FORNEC+CND_LJFORN'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'031'																	, ; //X9_IDENT
	'CN8'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'CN8_FORNEC+CN8_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'032'																	, ; //X9_IDENT
	'COR'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'COR_CODFOR+COR_LOJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'033'																	, ; //X9_IDENT
	'DBB'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'DBB_FORNEC+DBB_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'034'																	, ; //X9_IDENT
	'DDQ'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'DDQ_CODFOR+DDQ_LOJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'035'																	, ; //X9_IDENT
	'DAU'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'DAU_CODFOR+DAU_LOJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'036'																	, ; //X9_IDENT
	'DA4'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'DA4_FORNEC+DA4_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'037'																	, ; //X9_IDENT
	'DAW'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'DAW_CODRAS+DAW_LOJRAS'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'038'																	, ; //X9_IDENT
	'DAP'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'DAP_FORNEC+DAP_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'039'																	, ; //X9_IDENT
	'D07'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'D07_FORNEC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'040'																	, ; //X9_IDENT
	'DA3'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'DA3_CODFAV+DA3_LOJFAV'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'041'																	, ; //X9_IDENT
	'DA3'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'DA3_CODFOR+DA3_LOJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'042'																	, ; //X9_IDENT
	'DX8'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'DX8_FORNEC+DX8_LJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'043'																	, ; //X9_IDENT
	'DV6'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'DV6_CODSEG+DV6_LOJSEG'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'044'																	, ; //X9_IDENT
	'DX1'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'DX1_LAB+DX1_UNI'														, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'045'																	, ; //X9_IDENT
	'DX7'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'DX7_LAB+DX7_UNI'														, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'046'																	, ; //X9_IDENT
	'EF1'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'EF1_EXPORT+EF1_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'047'																	, ; //X9_IDENT
	'EF1'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'EF1_FORN+EF1_LOJAFO'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'048'																	, ; //X9_IDENT
	'EF3'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'EF3_FORN+EF3_LOJAFO'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'049'																	, ; //X9_IDENT
	'EFA'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'EFA_FORN+EFA_LOJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'050'																	, ; //X9_IDENT
	'EJW'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'EJW_EXPORT+EJW_LOJEXP'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'N'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'N'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'051'																	, ; //X9_IDENT
	'EJY'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA+A2_NOME'												, ; //X9_EXPDOM
	'EJY_EXPORT+EJY_LOJEXP+EJY_DSCEXP'										, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'N'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'052'																	, ; //X9_IDENT
	'ELA'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'ELA_EXPORT+ELA_LOJEXP'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'053'																	, ; //X9_IDENT
	'ELB'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'ELB_EXPORT+ELB_LOJEXP'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'054'																	, ; //X9_IDENT
	'EW7'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'EW7_FORN'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'055'																	, ; //X9_IDENT
	'EEQ'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'EEQ_FORN+EEQ_FOLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'056'																	, ; //X9_IDENT
	'EEC'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'EEC_BENEF+EEC_BELOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'057'																	, ; //X9_IDENT
	'EEC'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'EEC_EXPORT+EEC_EXLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'058'																	, ; //X9_IDENT
	'EEC'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'EEC_FORN+EEC_FOLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'059'																	, ; //X9_IDENT
	'EE9'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'EE9_CODUE'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'060'																	, ; //X9_IDENT
	'EE9'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'EE9_FABR+EE9_FALOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'061'																	, ; //X9_IDENT
	'EE9'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'EE9_FORN+EE9_FOLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'062'																	, ; //X9_IDENT
	'EE7'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'EE7_BENEF+EE7_BELOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'063'																	, ; //X9_IDENT
	'EE7'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'EE7_EXPORT+EE7_EXLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'064'																	, ; //X9_IDENT
	'EE7'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'EE7_FORN+EE7_FOLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'065'																	, ; //X9_IDENT
	'EE8'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'EE8_FABR+EE8_FALOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'066'																	, ; //X9_IDENT
	'EE8'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'EE8_FORN+EE8_FOLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'067'																	, ; //X9_IDENT
	'EC2'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'EC2_FORN'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'068'																	, ; //X9_IDENT
	'DYX'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'DYX_FORNEC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'069'																	, ; //X9_IDENT
	'EC5'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'EC5_FORN'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'070'																	, ; //X9_IDENT
	'EC7'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'EC7_FORN'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'071'																	, ; //X9_IDENT
	'EC3'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'EC3_FORN'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'072'																	, ; //X9_IDENT
	'EC4'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'EC4_FORN'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'073'																	, ; //X9_IDENT
	'ECA'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'ECA_FORN'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'074'																	, ; //X9_IDENT
	'EC8'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'EC8_FORN'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'075'																	, ; //X9_IDENT
	'EC9'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'EC9_FORN'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'076'																	, ; //X9_IDENT
	'ECF'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'ECF_FORN'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'077'																	, ; //X9_IDENT
	'ECG'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'ECG_FORN'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'078'																	, ; //X9_IDENT
	'GI6'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'GI6_FORNEC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'079'																	, ; //X9_IDENT
	'FI2'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'FI2_CODFOR+FI2_LOJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#FI2_CARTEI='2'"														, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'080'																	, ; //X9_IDENT
	'FIL'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'FIL_FORNEC+FIL_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'081'																	, ; //X9_IDENT
	'FIM'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'FIM_CODFOR'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'082'																	, ; //X9_IDENT
	'FJA'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'FJA_FORNEC+FJA_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'083'																	, ; //X9_IDENT
	'FJR'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'FJR_FORNEC+FJR_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'084'																	, ; //X9_IDENT
	'FLQ'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'FLQ_FORNEC+FLQ_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'085'																	, ; //X9_IDENT
	'FLD'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'FLD_FORNEC+FLD_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'086'																	, ; //X9_IDENT
	'JM4'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'JM4_EDITOR+JM4_EDILOJ'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'087'																	, ; //X9_IDENT
	'JM3'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'JM3_EDITOR+JM3_EDILOJ'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'088'																	, ; //X9_IDENT
	'N55'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'N55_FORNEC+N55_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'N'																		, ; //X9_USEFIL
	'N'																		, ; //X9_VINFIL
	'N'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'089'																	, ; //X9_IDENT
	'MFR'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'MFR_FORNEC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'090'																	, ; //X9_IDENT
	'NSZ'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'NSZ_CCORRE+NSZ_LCORRE'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'091'																	, ; //X9_IDENT
	'NSU'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'NSU_CFORNE+NSU_LFORNE'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'092'																	, ; //X9_IDENT
	'NT2'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'NT2_CFORNT+NT2_LFORNT'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'093'																	, ; //X9_IDENT
	'NT3'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'NT3_CFORNT+NT3_LFORNT'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'094'																	, ; //X9_IDENT
	'NUQ'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'NUQ_CCORRE+NUQ_LCORRE'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'095'																	, ; //X9_IDENT
	'NU5'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'NU5_CFORNE + NU5_LFORNE'												, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'096'																	, ; //X9_IDENT
	'NT9'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'NT9_CFORNE+NT9_LFORNE'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'097'																	, ; //X9_IDENT
	'NU4'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'NU4_CFORNE+NU4_LFORNE'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'098'																	, ; //X9_IDENT
	'NU3'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'NU3_CCREDE+NU3_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'099'																	, ; //X9_IDENT
	'QF4'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'QF4_FORNEC+QF4_LOJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'100'																	, ; //X9_IDENT
	'QF3'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'QF3_FORNEC+QF3_LOJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'101'																	, ; //X9_IDENT
	'NVI'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'NVI_CCREDE+NVI_CLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'102'																	, ; //X9_IDENT
	'NVK'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'NVK_CCORR+NVK_CLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'103'																	, ; //X9_IDENT
	'QEK'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'QEK_FORNEC+QEK_LOJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'104'																	, ; //X9_IDENT
	'QEO'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'QEO_FORNEC+QEO_LOJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'105'																	, ; //X9_IDENT
	'QF2'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'QF2_FORNEC+QF2_LOJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'106'																	, ; //X9_IDENT
	'QEN'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'QEN_FORNEC+QEN_LOJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'107'																	, ; //X9_IDENT
	'QEI'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'QEI_FORNEC+QEI_LOJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'108'																	, ; //X9_IDENT
	'QEH'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'QEH_FORNEC+QEH_LOJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'109'																	, ; //X9_IDENT
	'QE0'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'QE0_FORNEC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'110'																	, ; //X9_IDENT
	'RE0'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'RE0_CODFOR+RE0_LOJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'111'																	, ; //X9_IDENT
	'RD0'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'RD0_FORNEC+RD0_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'112'																	, ; //X9_IDENT
	'QUB'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'QUB_CODFOR+QUB_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'113'																	, ; //X9_IDENT
	'QUA'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'QUA_CODFOR+QUA_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'114'																	, ; //X9_IDENT
	'RA0'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'RA0_FORNEC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'115'																	, ; //X9_IDENT
	'RA0'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'RA0_FORNEC+RA0_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'116'																	, ; //X9_IDENT
	'RC0'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'RC0_FORNEC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'117'																	, ; //X9_IDENT
	'RC1'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'RC1_FORNEC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'118'																	, ; //X9_IDENT
	'SD1'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'D1_FORNECE+D1_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#D1_TIPO   <>'D' AND #D1_TIPO   <>'B'"									, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'119'																	, ; //X9_IDENT
	'SCY'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'CY_FORNECE+CY_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'120'																	, ; //X9_IDENT
	'SC7'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'C7_FORNECE+C7_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'121'																	, ; //X9_IDENT
	'SCE'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'CE_FORNECE+CE_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'122'																	, ; //X9_IDENT
	'SC5'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'C5_FORNISS'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'123'																	, ; //X9_IDENT
	'SC5'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'C5_CLIENTE+C5_LOJACLI'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#C5_TIPO   ='B' OR #C5_TIPO   ='D'"									, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'124'																	, ; //X9_IDENT
	'SC3'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'C3_FORNECE+C3_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'125'																	, ; //X9_IDENT
	'SC8'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'C8_FORNECE+C8_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'126'																	, ; //X9_IDENT
	'SAD'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'AD_FORNECE+AD_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'127'																	, ; //X9_IDENT
	'SA5'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'A5_FABR'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'128'																	, ; //X9_IDENT
	'SA5'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'A5_FORNECE+A5_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'129'																	, ; //X9_IDENT
	'SAY'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA+A2_NOME'												, ; //X9_EXPDOM
	'AY_FORNECE+AY_LJFORNE'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'130'																	, ; //X9_IDENT
	'SB1'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'B1_PROC+B1_LOJPROC'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'131'																	, ; //X9_IDENT
	'SC1'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'C1_FORNECE+C1_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'132'																	, ; //X9_IDENT
	'SA3'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'A3_FORNECE+A3_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'133'																	, ; //X9_IDENT
	'SJ5'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'J5_FORN+J5_FORLOJ'														, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'134'																	, ; //X9_IDENT
	'SFE'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'FE_FORNECE+FE_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'135'																	, ; //X9_IDENT
	'SFM'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'FM_FORNECE'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'136'																	, ; //X9_IDENT
	'SFM'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'FM_FORNECE+FM_LOJAFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'137'																	, ; //X9_IDENT
	'SF1'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'F1_FORNECE+F1_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#F1_TIPO   <>'D' AND #F1_TIPO   <>'B'"									, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'138'																	, ; //X9_IDENT
	'SFB'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'FB_FORNECE+FB_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'139'																	, ; //X9_IDENT
	'SF9'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'F9_FORNECE+F9_LOJAFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'140'																	, ; //X9_IDENT
	'SFJ'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'FJ_FORNECE+FJ_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'141'																	, ; //X9_IDENT
	'SD2'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'D2_CLIENTE+D2_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#D2_TIPO   ='D' OR #D2_TIPO   ='B'"									, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'142'																	, ; //X9_IDENT
	'SDH'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'DH_FORNECE+DH_LOJAFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'143'																	, ; //X9_IDENT
	'SE1'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'E1_FORNISS'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'144'																	, ; //X9_IDENT
	'SDA'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'DA_CLIFOR+DA_LOJA'														, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#DA_ORIGEM ='SD1'"														, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'145'																	, ; //X9_IDENT
	'SD7'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'D7_FORNECE+D7_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'146'																	, ; //X9_IDENT
	'SE2'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'E2_FORNECE+E2_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'147'																	, ; //X9_IDENT
	'SE2'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'E2_FORNISS+E2_LOJAISS'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'148'																	, ; //X9_IDENT
	'SDU'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'DU_FORNECE+DU_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'149'																	, ; //X9_IDENT
	'SF2'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'F2_CLIENTE+F2_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#F2_TIPO   ='D' OR #F2_TIPO   ='B'"									, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'150'																	, ; //X9_IDENT
	'SEU'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'EU_FORNECE+EU_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'151'																	, ; //X9_IDENT
	'SN1'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'N1_FORNEC+N1_LOJA'														, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'152'																	, ; //X9_IDENT
	'SW6'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'W6_FORNECF'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'153'																	, ; //X9_IDENT
	'SW6'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'W6_FORNECS'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'154'																	, ; //X9_IDENT
	'SW2'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'W2_EXPORTA'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'155'																	, ; //X9_IDENT
	'SW2'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'W2_FORN'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'156'																	, ; //X9_IDENT
	'SW5'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'W5_FABR'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'157'																	, ; //X9_IDENT
	'SW5'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'W5_FORN'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'158'																	, ; //X9_IDENT
	'SUC'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'UC_CHAVE'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#UC_ENTIDAD='SA2'"														, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'159'																	, ; //X9_IDENT
	'SU6'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'U6_CODENT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#U6_ENTIDA ='SA2'"														, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'160'																	, ; //X9_IDENT
	'SS3'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'S3_CODFAV+S3_LOJFAV'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'161'																	, ; //X9_IDENT
	'SS8'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'S8_FORNECE+S8_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'162'																	, ; //X9_IDENT
	'ST9'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'T9_FORNECE+T9_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'163'																	, ; //X9_IDENT
	'STG'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'TG_CODIGO'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#TG_TIPOREG='T'"														, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'164'																	, ; //X9_IDENT
	'SS4'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'S4_PROC'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'165'																	, ; //X9_IDENT
	'STL'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'TL_CODIGO'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#TL_TIPOREG='T'"														, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'166'																	, ; //X9_IDENT
	'STT'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'TT_CODIGO'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#TT_TIPOREG='T'"														, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'167'																	, ; //X9_IDENT
	'TF0'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'TF0_FORREC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'168'																	, ; //X9_IDENT
	'TEK'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'TEK_FORNEC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'169'																	, ; //X9_IDENT
	'TE0'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'TE0_CODFOR+TE0_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'170'																	, ; //X9_IDENT
	'TE1'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'TE1_CODFOR+TE1_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'171'																	, ; //X9_IDENT
	'TE2'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'TE2_CODFOR+TE2_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'172'																	, ; //X9_IDENT
	'TCP'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'TCP_FORNEC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'173'																	, ; //X9_IDENT
	'TCE'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'TCE_CODLAB'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'174'																	, ; //X9_IDENT
	'TC4'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'TC4_FORNEC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'175'																	, ; //X9_IDENT
	'TBU'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'TBU_FORNEC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'176'																	, ; //X9_IDENT
	'TB5'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'TB5_FORNEC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'177'																	, ; //X9_IDENT
	'TBA'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'TBA_FORNEC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'178'																	, ; //X9_IDENT
	'TB2'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'TB2_FORNEC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'179'																	, ; //X9_IDENT
	'SYW'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'YW_FORN+YW_LOJA'														, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'180'																	, ; //X9_IDENT
	'SY4'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'Y4_COD+Y4_LOJA'														, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'181'																	, ; //X9_IDENT
	'SY5'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'Y5_FORNECE+Y5_LOJAF'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'N'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'182'																	, ; //X9_IDENT
	'SYG'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'YG_FABRICA+YG_FABLOJ'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'183'																	, ; //X9_IDENT
	'SWT'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'WT_FABR+WT_FABLOJ'														, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'184'																	, ; //X9_IDENT
	'SWT'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'WT_FORN+WT_FORLOJ'														, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'185'																	, ; //X9_IDENT
	'SW9'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'W9_FORN'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'186'																	, ; //X9_IDENT
	'SWG'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'WG_EXPORTA'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'187'																	, ; //X9_IDENT
	'SWG'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'WG_FORN'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'188'																	, ; //X9_IDENT
	'TP3'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'TP3_FORNEC+TP3_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'189'																	, ; //X9_IDENT
	'TP9'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'TP9_FORNEC+TP9_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'190'																	, ; //X9_IDENT
	'TN3'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'TN3_FORNEC+TN3_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'191'																	, ; //X9_IDENT
	'TNF'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'TNF_FORNEC+TNF_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'192'																	, ; //X9_IDENT
	'TJW'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'TJW_FORNEC+TJW_LOJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'193'																	, ; //X9_IDENT
	'TKS'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'TKS_FORNEC+TKS_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'194'																	, ; //X9_IDENT
	'TM5'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'TM5_FORNEC+TM5_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'195'																	, ; //X9_IDENT
	'TLW'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'TLW_FORNEC+TLW_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'196'																	, ; //X9_IDENT
	'TMD'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'TMD_FORNEC+TMD_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'197'																	, ; //X9_IDENT
	'VAI'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'VAI_CODFOR+VAI_LOJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'198'																	, ; //X9_IDENT
	'TPG'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'TPG_CODIGO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#TPG_TIPORE='T'"														, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'199'																	, ; //X9_IDENT
	'TPO'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'TPO_FORNEC+TPO_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'200'																	, ; //X9_IDENT
	'TQF'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'TQF_CODIGO+TQF_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'201'																	, ; //X9_IDENT
	'TS6'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'TS6_FORNEC+TS6_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'202'																	, ; //X9_IDENT
	'TR7'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'TR7_FORNEC+TR7_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'203'																	, ; //X9_IDENT
	'TRA'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'TRA_FORNEC+TRA_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'204'																	, ; //X9_IDENT
	'TR4'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'TR4_FORNEC+TR4_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'205'																	, ; //X9_IDENT
	'TS8'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'TS8_FORNEC+TS8_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'206'																	, ; //X9_IDENT
	'TSP'																	, ; //X9_CDOM
	'A2_COD'																, ; //X9_EXPDOM
	'TSP_FORNEC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'207'																	, ; //X9_IDENT
	'TST'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'TST_FORNEC+TST_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'208'																	, ; //X9_IDENT
	'TSV'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'TSV_FORNEC+TSV_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'209'																	, ; //X9_IDENT
	'TSX'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'TSX_FORNEC+TSX_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'210'																	, ; //X9_IDENT
	'VI0'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'VI0_CODFOR+VI0_LOJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#VI0_CODFOR<>'      ' OR #VI0_LOJFOR<>'  '"							, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'211'																	, ; //X9_IDENT
	'VRF'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'VRF_CODFOR+VRF_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'212'																	, ; //X9_IDENT
	'VO4'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'VO4_CODFOR+VO4_FOLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'213'																	, ; //X9_IDENT
	'VV1'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'VV1_PROANT+VV1_LJPANT'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#VV1_PROANT<>'      ' OR #VV1_LJPANT<>'  '"							, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'214'																	, ; //X9_IDENT
	'VVD'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'VVD_CODFOR+VVD_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#VVD_CODFOR<>'      ' OR #VVD_LOJA  <>'  '"							, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'215'																	, ; //X9_IDENT
	'VVF'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'VVF_CODFOR+VVF_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'216'																	, ; //X9_IDENT
	'VV6'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'VV6_CODFOR+VV6_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'217'																	, ; //X9_IDENT
	'CLI'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'CLI_FORNEC+CLI_LOJAF'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		, ; //X9_VINFIL
	''																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'218'																	, ; //X9_IDENT
	'CPW'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'CPW_CODIGO+CPW_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'219'																	, ; //X9_IDENT
	'CPX'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'CPX_CODFOR+CPX_LOJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'220'																	, ; //X9_IDENT
	'G3J'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'G3J_CODFOR +G3J_LJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'221'																	, ; //X9_IDENT
	'G3C'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'G3C_CODFOR+G3C_LJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'222'																	, ; //X9_IDENT
	'CPZ'																	, ; //X9_CDOM
	'A2_FILIAL+A2_COD'														, ; //X9_EXPDOM
	'CPZ_FILIAL+CPZ_CODIGO'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'223'																	, ; //X9_IDENT
	'CX0'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'CX0_CODFOR+CX0_LOJFOR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'224'																	, ; //X9_IDENT
	'NZC'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'NZC_CCORRE+NZC_LCORRE'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'225'																	, ; //X9_IDENT
	'NTA'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'NTA_CCORRE+NTA_LCORRE'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'226'																	, ; //X9_IDENT
	'GI6'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'GI6_FORNEC+GI6_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'227'																	, ; //X9_IDENT
	'NZD'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'NZD_CCORRE+NZD_LCORRE'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA2'																	, ; //X9_DOM
	'228'																	, ; //X9_IDENT
	'TEB'																	, ; //X9_CDOM
	'A2_COD+A2_LOJA'														, ; //X9_EXPDOM
	'TEB_EMPREC+TEB_LOJREC'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX9 ) )

dbSelectArea( "SX9" )
dbSetOrder( 2 )

For nI := 1 To Len( aSX9 )

	If !SX9->( dbSeek( PadR( aSX9[nI][3], nTamSeek ) + PadR( aSX9[nI][1], nTamSeek ) ) )

		If !( aSX9[nI][1]+aSX9[nI][3] $ cAlias )
			cAlias += aSX9[nI][1]+aSX9[nI][3] + "/"
		EndIf

		RecLock( "SX9", .T. )
		For nJ := 1 To Len( aSX9[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX9[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()

		AutoGrLog( STR0064 + aSX9[nI][1] + "/" + aSX9[nI][3] )

		oProcess:IncRegua2( STR0065 )

	EndIf

Next nI

AutoGrLog( CRLF + STR0056 + " SX9" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuHlp
Função de processamento da gravação dos Helps de Campos

@author William Matos
@since  23/06/2015

@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuHlp()
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

AutoGrLog( STR0050 + " " + STR0096 + CRLF )


oProcess:IncRegua2( STR0097 )

//
// Helps Tabela SA2
//
aHlpPor := {}
aAdd( aHlpPor, STR0067 )
aAdd( aHlpPor, STR0068 )
PutHelp( "PA2_DTNASC ", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0069 + "A2_DTNASC" )
//
aHlpPor := {}
aAdd( aHlpPor, 'Informe o código sefip' )
aAdd( aHlpPor, 'do fornecedor autonomo.' )
PutHelp( "PA2_CATEG ", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0069 + "A2_CATEG" )
//
aHlpPor := {}
aAdd( aHlpPor, 'Informe o código da ocorrência' )
aAdd( aHlpPor, 'do SEFIP.' )
PutHelp( "PA2_OCORREN ", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0069 + "A2_OCORREN" )
//
aHlpPor := {}
aAdd( aHlpPor, 'Informe o número de inscrição' )
aAdd( aHlpPor, 'do fornecedor autonomo.' )
PutHelp( "PA2_CODNIT ", aHlpPor, {}, {}, .T. )
AutoGrLog( STR0069 + "A2_CODNIT" )
//
AutoGrLog( CRLF + STR0056 + " " + STR0096 + CRLF + Replicate( "-", 128 ) + CRLF )

Return {}


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuHlpX1
Função de processamento da gravação dos Helps de Perguntas

@author William Matos
@since  23/06/2015

@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuHlpX1()
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

AutoGrLog( STR0050 + " " + STR0095 + CRLF )

oProcess:IncRegua2( STR0061 )

//
// Helps Perguntas FINA404
//
aHlpPor := {}
aAdd( aHlpPor, 'Informe a data inicial da emissão do' )
aAdd( aHlpPor, 'título a pagar.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.FINA40401.", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data final da emissão do' )
aAdd( aHlpPor, 'título a pagar.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.FINA40402.", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe o fornecedor inicial do título a' )
aAdd( aHlpPor, 'pagar.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.FINA40403.", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe a loja inicial do fornecedor' )
aAdd( aHlpPor, 'do título.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.FINA40405.", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe o fornecedor final do título a' )
aAdd( aHlpPor, 'pagar.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.FINA40406.", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd( aHlpPor, 'Informe a loja final do fornecedor do' )
aAdd( aHlpPor, 'título.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.FINA40407.", aHlpPor, aHlpEng, aHlpSpa, .T. )
//
AutoGrLog( CRLF + STR0056 + " " + STR0095 + CRLF + Replicate( "-", 128 ) + CRLF )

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

oDlg:cToolTip := STR0071

oDlg:cTitle   := STR0072

@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", STR0073 Size 178, 095 Of oDlg Pixel
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt STR0075 Message STR0074 + CRLF + STR0075 Size 40, 007 Pixel Of oDlg;
on Click MarcaTodos( lChk, @aVetor, oLbx )

// Marca/Desmarca por mascara
@ 113, 51 Say   oSay Prompt STR0073 Size  40, 08 Of oDlg Pixel
@ 112, 80 MSGet oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message STR0076  Of oDlg
oSay:cToolTip := oMascEmp:cToolTip

@ 128, 10 Button oButInv    Prompt STR0077 Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message STR0078 Of oDlg
oButInv:SetCss( CSSBOTAO )
@ 128, 50 Button oButMarc   Prompt STR0094    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message STR0079 + CRLF + STR0092    Of oDlg
oButMarc:SetCss( CSSBOTAO )
@ 128, 80 Button oButDMar   Prompt STR0093 Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message STR0091 + CRLF + STR0092 Of oDlg
oButDMar:SetCss( CSSBOTAO )
@ 112, 157  Button oButOk   Prompt STR0089  Size 32, 12 Pixel Action (  RetSelecao( @aRet, aVetor ), oDlg:End()  ) ;
Message STR0087 + CRLF + STR0088 Of oDlg
oButOk:SetCss( CSSBOTAO )
@ 128, 157  Button oButCanc Prompt STR0090   Size 32, 12 Pixel Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) ;
Message STR0080 + CRLF + STR0081 Of oDlg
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

@author William Matos
@since  23/06/2015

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
	MsgStop( STR0082 + ;
	IIf( lShared, STR0083, STR0084 ), STR0042 )
EndIf

Return lOpen


//--------------------------------------------------------------------
/*/{Protheus.doc} LeLog
Função de leitura do LOG gerado com limitacao de string

@author William Matos
@since  23/06/2015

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
		cRet += STR0085 + CRLF
		cRet += STR0086 + cFile + CRLF
		cRet += Replicate( "=" , 128 ) + CRLF
		Exit
	EndIf

	FT_FSKIP()
End

FT_FUSE()

Return cRet


/////////////////////////////////////////////////////////////////////////////

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição do interface

@author william.gundim

@since 29/07/2015
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ViewDef()
Local oView
Local oModel := ModelDef()

oView := FWFormView():New()

oView:SetModel(oModel)

Return oView