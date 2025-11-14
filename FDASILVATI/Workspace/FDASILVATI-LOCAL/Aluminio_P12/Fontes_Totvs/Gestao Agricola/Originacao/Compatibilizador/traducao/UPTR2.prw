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
User Function UPTR2( cEmpAmb, cFilAmb )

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
// Campos Tabela DX0
//
aAdd( aSX3, { ;
	{ 'DX0'																	 , .F. }, ; //X3_ARQUIVO
	{ '10'																	 , .F. }, ; //X3_ORDEM
	{ 'DX0_CODUNB'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Un.Benef'															 , .F. }, ; //X3_TITULO
	{ 'Un.Mejora'															 , .T. }, ; //X3_TITSPA
	{ 'Proc. Unit'															  , .T. }, ; //X3_TITENG
	{ 'Unidade de Beneficiamento'											 , .F. }, ; //X3_DESCRIC
	{ 'Unidad de mejora'													  , .T. }, ; //X3_DESCSPA
	{ 'Processing Unit'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCpo("DX3")'										 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'DX3'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'S'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'S'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela DX2
//
aAdd( aSX3, { ;
	{ 'DX2'																	 , .F. }, ; //X3_ARQUIVO
	{ '09'																	 , .F. }, ; //X3_ORDEM
	{ 'DX2_FORM'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 10																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Formula'																 , .F. }, ; //X3_TITULO
	{ 'Fórmula'																 , .T. }, ; //X3_TITSPA
	{ 'Formula'																  , .T. }, ; //X3_TITENG
	{ 'Formula'																 , .F. }, ; //X3_DESCRIC
	{ 'Fórmula'																  , .T. }, ; //X3_DESCSPA
	{ 'Formula'																 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DX2'																	 , .F. }, ; //X3_ARQUIVO
	{ '10'																	 , .F. }, ; //X3_ORDEM
	{ 'DX2_OPE'																 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Operador'															 , .F. }, ; //X3_TITULO
	{ 'Operador'															 , .T. }, ; //X3_TITSPA
	{ 'Operator'															  , .T. }, ; //X3_TITENG
	{ 'Operador'															 , .F. }, ; //X3_DESCRIC
	{ 'Operador'															  , .T. }, ; //X3_DESCSPA
	{ 'Operator'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ 'PERTENCE("+-*/")'													 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DX2'																	 , .F. }, ; //X3_ARQUIVO
	{ '11'																	 , .F. }, ; //X3_ORDEM
	{ 'DX2_MIN'																 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 7																		 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Vlr Minimo'															 , .F. }, ; //X3_TITULO
	{ 'Vlr Mínimo'															 , .T. }, ; //X3_TITSPA
	{ 'Min Vl'																  , .T. }, ; //X3_TITENG
	{ 'Valor Minimo de dados'												 , .F. }, ; //X3_DESCRIC
	{ 'Valor mínimo de datos'												  , .T. }, ; //X3_DESCSPA
	{ 'Data Minimum Value'													 , .T. }, ; //X3_DESCENG
	{ '@E 9,999.99'															 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '2'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DX2'																	 , .F. }, ; //X3_ARQUIVO
	{ '12'																	 , .F. }, ; //X3_ORDEM
	{ 'DX2_MAX'																 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 7																		 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Vlr Maximo'															 , .F. }, ; //X3_TITULO
	{ 'Vlr Máximo'															 , .T. }, ; //X3_TITSPA
	{ 'Max Vl'																  , .T. }, ; //X3_TITENG
	{ 'Valor maximo de dados'												 , .F. }, ; //X3_DESCRIC
	{ 'Valor máximo de datos'												  , .T. }, ; //X3_DESCSPA
	{ 'Data Maximum Value'													 , .T. }, ; //X3_DESCENG
	{ '@E 9,999.99'															 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DX2'																	 , .F. }, ; //X3_ARQUIVO
	{ '13'																	 , .F. }, ; //X3_ORDEM
	{ 'DX2_NAX'																 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 7																		 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Valor Maximo'														 , .F. }, ; //X3_TITULO
	{ 'Valor Maximo'														 , .T. }, ; //X3_TITSPA
	{ 'Valor Maximo'														  , .T. }, ; //X3_TITENG
	{ 'Valor Maximo'														 , .F. }, ; //X3_DESCRIC
	{ 'Valor Maximo'														  , .T. }, ; //X3_DESCSPA
	{ 'Valor Maximo'														 , .T. }, ; //X3_DESCENG
	{ '@E 9,999.99'															 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 0																		 , .F. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ ''																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ ''																	 , .F. }, ; //X3_POSLGT
	{ ''																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ ''																	 , .F. }, ; //X3_MODAL
	{ ''																	, .F. }} ) //X3_PYME

//
// Campos Tabela DX5
//
aAdd( aSX3, { ;
	{ 'DX5'																	 , .F. }, ; //X3_ARQUIVO
	{ '07'																	 , .F. }, ; //X3_ORDEM
	{ 'DX5_TIPLEI'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Tipo Leitura'														 , .F. }, ; //X3_TITULO
	{ 'Tipo Lectura'														 , .T. }, ; //X3_TITSPA
	{ 'Reading Type'														  , .T. }, ; //X3_TITENG
	{ 'Tipo de Leitura'														 , .F. }, ; //X3_DESCRIC
	{ 'Tipo de lectura'														  , .T. }, ; //X3_DESCSPA
	{ 'Reading Type'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('S|T')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'S'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ 'S=SERIAL;T=TCP-IP'													 , .F. }, ; //X3_CBOX
	{ 'S=SERIAL;T=TCP-IP'													 , .T. }, ; //X3_CBOXSPA
	{ 'S=SERIAL;T=TCP-IP'													 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'N'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DX5'																	 , .F. }, ; //X3_ARQUIVO
	{ '08'																	 , .F. }, ; //X3_ORDEM
	{ 'DX5_TIPPOR'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 4																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Porta'																 , .F. }, ; //X3_TITULO
	{ 'Puerto'																 , .T. }, ; //X3_TITSPA
	{ 'Port'																  , .T. }, ; //X3_TITENG
	{ 'Porta Leitura'														 , .F. }, ; //X3_DESCRIC
	{ 'Puerto lectura'														  , .T. }, ; //X3_DESCSPA
	{ 'Reading Port'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('COM1COM2COM3COM4COM5COM6COM7COM8COM9')"					 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'COM1'"																 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ 'COM1=COM1;COM2=COM2;COM3=COM3;COM4=COM4;COM5=COM5;COM6=COM6;COM7=COM7;COM8=COM8;COM9=COM9' , .F. }, ; //X3_CBOX
	{ 'COM1=COM1;COM2=COM2;COM3=COM3;COM4=COM4;COM5=COM5;COM6=COM6;COM7=COM7;COM8=COM8;COM9=COM9' , .T. }, ; //X3_CBOXSPA
	{ 'COM1=COM1;COM2=COM2;COM3=COM3;COM4=COM4;COM5=COM5;COM6=COM6;COM7=COM7;COM8=COM8;COM9=COM9' , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ "M->DX5_TIPLEI == 'S'"												 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'N'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DX5'																	 , .F. }, ; //X3_ARQUIVO
	{ '09'																	 , .F. }, ; //X3_ORDEM
	{ 'DX5_TIPVEL'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Velocidade'															 , .F. }, ; //X3_TITULO
	{ 'Velocidad'															 , .T. }, ; //X3_TITSPA
	{ 'Speed'																  , .T. }, ; //X3_TITENG
	{ 'Velocidade'															 , .F. }, ; //X3_DESCRIC
	{ 'Velocidad'															  , .T. }, ; //X3_DESCSPA
	{ 'Speed'																 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'4800'"																 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ '1200=1200;2400=2400;4800=4800;9600=9600;14400=14400;38400=38400;56000=56000;57600=57600;115200=115200;128000=128000' , .F. }, ; //X3_CBOX
	{ '1200=1200;2400=2400;4800=4800;9600=9600;14400=14400;38400=38400;56000=56000;57600=57600;115200=115200;128000=128000' , .T. }, ; //X3_CBOXSPA
	{ '1200=1200;2400=2400;4800=4800;9600=9600;14400=14400;38400=38400;56000=56000;57600=57600;115200=115200;128000=128000' , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ "M->DX5_TIPLEI == 'S'"												 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'N'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DX5'																	 , .F. }, ; //X3_ARQUIVO
	{ '14'																	 , .F. }, ; //X3_ORDEM
	{ 'DX5_IPSERV'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 15																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'IP Balança'															 , .F. }, ; //X3_TITULO
	{ 'IP Balanza'															 , .T. }, ; //X3_TITSPA
	{ 'Bal IP'																  , .T. }, ; //X3_TITENG
	{ 'IP Balanca ou Servidor'												 , .F. }, ; //X3_DESCRIC
	{ 'IP Balanza o Servidor'												  , .T. }, ; //X3_DESCSPA
	{ 'Balance IP or Server'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ "M->DX5_TIPLEI == 'T'"												 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DX5'																	 , .F. }, ; //X3_ARQUIVO
	{ '15'																	 , .F. }, ; //X3_ORDEM
	{ 'DX5_PORSER'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 5																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Prta Balança'														 , .F. }, ; //X3_TITULO
	{ 'Prto Balanza'														 , .T. }, ; //X3_TITSPA
	{ 'Bal Port'															  , .T. }, ; //X3_TITENG
	{ 'Porta Balanca ou Servidor'											 , .F. }, ; //X3_DESCRIC
	{ 'Puerto Balanza o Servidor'											  , .T. }, ; //X3_DESCSPA
	{ 'Balance Port or Server'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ "M->DX5_TIPLEI == 'T'"												 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'N'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DX5'																	 , .F. }, ; //X3_ARQUIVO
	{ '16'																	 , .F. }, ; //X3_ORDEM
	{ 'DX5_TIMOUT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 5																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Timeout'																 , .F. }, ; //X3_TITULO
	{ 'Timeout'																 , .T. }, ; //X3_TITSPA
	{ 'Timeout'																  , .T. }, ; //X3_TITENG
	{ 'Timeout em Milissegundos'											 , .F. }, ; //X3_DESCRIC
	{ 'Timeout en milisegundos'												  , .T. }, ; //X3_DESCSPA
	{ 'Timeout in Miliseconds'												 , .T. }, ; //X3_DESCENG
	{ '@! 99999'															 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'N'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DX5'																	 , .F. }, ; //X3_ARQUIVO
	{ '17'																	 , .F. }, ; //X3_ORDEM
	{ 'DX5_SCRIPT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 128																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Script'																 , .F. }, ; //X3_TITULO
	{ 'Script'																 , .T. }, ; //X3_TITSPA
	{ 'Script'																  , .T. }, ; //X3_TITENG
	{ 'Script de Captura do Peso'											 , .F. }, ; //X3_DESCRIC
	{ 'Script de captura peso'												  , .T. }, ; //X3_DESCSPA
	{ 'Weight Capturing Script'												 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'N'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'DX5'																	 , .F. }, ; //X3_ARQUIVO
	{ '18'																	 , .F. }, ; //X3_ORDEM
	{ 'DX5_INTLEI'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 4																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Int. Leitura'														 , .F. }, ; //X3_TITULO
	{ 'Int. Lectura'														 , .T. }, ; //X3_TITSPA
	{ 'Reading Int.'														  , .T. }, ; //X3_TITENG
	{ 'Intervalo Letura em MS'												 , .F. }, ; //X3_DESCRIC
	{ 'Intervalo Lectura en MS'												  , .T. }, ; //X3_DESCSPA
	{ 'Reading Interval in MS'												 , .T. }, ; //X3_DESCENG
	{ '@E 9,999'															 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'N'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NJK
//
aAdd( aSX3, { ;
	{ 'NJK'																	 , .F. }, ; //X3_ARQUIVO
	{ '01'																	 , .F. }, ; //X3_ORDEM
	{ 'NJK_FILIAL'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Filial'																 , .F. }, ; //X3_TITULO
	{ 'Sucursal'															 , .T. }, ; //X3_TITSPA
	{ 'Branch'																  , .T. }, ; //X3_TITENG
	{ 'Filial'																 , .F. }, ; //X3_DESCRIC
	{ 'Sucursal'															  , .T. }, ; //X3_DESCSPA
	{ 'Branch'																 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '033'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJK'																	 , .F. }, ; //X3_ARQUIVO
	{ '02'																	 , .F. }, ; //X3_ORDEM
	{ 'NJK_CODROM'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 10																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Codigo'																 , .F. }, ; //X3_TITULO
	{ 'Codigo'																 , .T. }, ; //X3_TITSPA
	{ 'Code'																  , .T. }, ; //X3_TITENG
	{ 'Codigo do Romaneio'													 , .F. }, ; //X3_DESCRIC
	{ 'Codigo de Lista Embarque'											  , .T. }, ; //X3_DESCSPA
	{ 'Packing List Code'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NJJ')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NJJ'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJK'																	 , .F. }, ; //X3_ARQUIVO
	{ '03'																	 , .F. }, ; //X3_ORDEM
	{ 'NJK_ITEM'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Seq'																	 , .F. }, ; //X3_TITULO
	{ 'Sec'																	 , .T. }, ; //X3_TITSPA
	{ 'Seq'																	  , .T. }, ; //X3_TITENG
	{ 'Item Sequencial'														 , .F. }, ; //X3_DESCRIC
	{ 'Item Secuencial'														  , .T. }, ; //X3_DESCSPA
	{ 'Sequence Item'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJK'																	 , .F. }, ; //X3_ARQUIVO
	{ '04'																	 , .F. }, ; //X3_ORDEM
	{ 'NJK_CODDES'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cod.I.T.D.'															 , .F. }, ; //X3_TITULO
	{ 'Cod.I.T.D.'															 , .T. }, ; //X3_TITSPA
	{ 'Cod.I.T.D.'															  , .T. }, ; //X3_TITENG
	{ 'Codigo do Desconto'													 , .F. }, ; //X3_DESCRIC
	{ 'Codigo del Descuento'												  , .T. }, ; //X3_DESCSPA
	{ 'Discount Code'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NNH')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NNH'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJK'																	 , .F. }, ; //X3_ARQUIVO
	{ '05'																	 , .F. }, ; //X3_ORDEM
	{ 'NJK_DESDES'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 25																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Des.I.T.D.'															 , .F. }, ; //X3_TITULO
	{ 'Des.I.T.D.'															 , .T. }, ; //X3_TITSPA
	{ 'Des.I.T.D.'															  , .T. }, ; //X3_TITENG
	{ 'Descricao do Desconto'												 , .F. }, ; //X3_DESCRIC
	{ 'Descripcion del Descuento'											  , .T. }, ; //X3_DESCSPA
	{ 'Discount Description'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "IF(!INCLUI,POSICIONE('NNH',1,XFILIAL('NNH')+NJK->NJK_CODDES,'NNH_DESCRI'),' ')" , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "POSICIONE('NNH',1,XFILIAL('NNH')+NJK->NJK_CODDES,'NNH_DESCRI')"		 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJK'																	 , .F. }, ; //X3_ARQUIVO
	{ '06'																	 , .F. }, ; //X3_ORDEM
	{ 'NJK_BASDES'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 14																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Peso Base'															 , .F. }, ; //X3_TITULO
	{ 'Peso Base'															 , .T. }, ; //X3_TITSPA
	{ 'Base Weight'															  , .T. }, ; //X3_TITENG
	{ 'Peso Base para Classifica'											 , .F. }, ; //X3_DESCRIC
	{ 'Peso Base para Clasificac'											  , .T. }, ; //X3_DESCSPA
	{ 'Base Weight for Classific'											 , .T. }, ; //X3_DESCENG
	{ '@E 99,999,999,999.99'												 , .F. }, ; //X3_PICTURE
	{ 'Positivo()'															 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJK'																	 , .F. }, ; //X3_ARQUIVO
	{ '07'																	 , .F. }, ; //X3_ORDEM
	{ 'NJK_OBRGT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Obrigatório'															 , .F. }, ; //X3_TITULO
	{ 'Obligatorio'															 , .T. }, ; //X3_TITSPA
	{ 'Mandatory'															  , .T. }, ; //X3_TITENG
	{ 'Desconto Obrigatório'												 , .F. }, ; //X3_DESCRIC
	{ 'Descuento obligatorio'												  , .T. }, ; //X3_DESCSPA
	{ 'Mandatory Discount'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ '"2"'																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não'															 , .F. }, ; //X3_CBOX
	{ '1=Sí;2=No'															 , .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No'															 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'S'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'S'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJK'																	 , .F. }, ; //X3_ARQUIVO
	{ '08'																	 , .F. }, ; //X3_ORDEM
	{ 'NJK_PERDES'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 8																		 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Resultado'															 , .F. }, ; //X3_TITULO
	{ 'Resultado'															 , .T. }, ; //X3_TITSPA
	{ 'Result'																  , .T. }, ; //X3_TITENG
	{ 'Resultado de Classificaca'											 , .F. }, ; //X3_DESCRIC
	{ 'Resultado Clasificacion'												  , .T. }, ; //X3_DESCSPA
	{ 'Classification Result'												 , .T. }, ; //X3_DESCENG
	{ '@E 99,999.99'														 , .F. }, ; //X3_PICTURE
	{ 'OGA250DES().AND.OGA250ATUG()'										 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NNKC'																 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJK'																	 , .F. }, ; //X3_ARQUIVO
	{ '09'																	 , .F. }, ; //X3_ORDEM
	{ 'NJK_READES'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 5																		 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ '% Desc'																 , .F. }, ; //X3_TITULO
	{ '% Desc'																 , .T. }, ; //X3_TITSPA
	{ '% Desc'																  , .T. }, ; //X3_TITENG
	{ 'Percentual de Desconto'												 , .F. }, ; //X3_DESCRIC
	{ 'Porcentaje de Descuento'												  , .T. }, ; //X3_DESCSPA
	{ 'Discount Percentage'													 , .T. }, ; //X3_DESCENG
	{ '@E 99.99'															 , .F. }, ; //X3_PICTURE
	{ '(M->NJK_PERDES>=0.And.M->NJK_PERDES<=100)'							 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJK'																	 , .F. }, ; //X3_ARQUIVO
	{ '10'																	 , .F. }, ; //X3_ORDEM
	{ 'NJK_QTDDES'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qt Descontad'														 , .F. }, ; //X3_TITULO
	{ 'Ct Descontad'														 , .T. }, ; //X3_TITSPA
	{ 'Disc Qty'															  , .T. }, ; //X3_TITENG
	{ 'Quantidade Descontada'												 , .F. }, ; //X3_DESCRIC
	{ 'Cantidad Descontada'													  , .T. }, ; //X3_DESCSPA
	{ 'Discounted Quantity'													 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJK'																	 , .F. }, ; //X3_ARQUIVO
	{ '11'																	 , .F. }, ; //X3_ORDEM
	{ 'NJK_DESRES'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 40																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Des Resultad'														 , .F. }, ; //X3_TITULO
	{ 'Des Resultad'														 , .T. }, ; //X3_TITSPA
	{ 'Result Descr'														  , .T. }, ; //X3_TITENG
	{ 'Descricao Resultado'													 , .F. }, ; //X3_DESCRIC
	{ 'Descripcion Resultado'												  , .T. }, ; //X3_DESCSPA
	{ 'Result Description'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJK'																	 , .F. }, ; //X3_ARQUIVO
	{ '12'																	 , .F. }, ; //X3_ORDEM
	{ 'NJK_RESINF'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Res.Info.?'															 , .F. }, ; //X3_TITULO
	{ '¿Res.Info.?'															 , .T. }, ; //X3_TITSPA
	{ 'Inf Res?'															  , .T. }, ; //X3_TITENG
	{ 'Resultado Informado?'												 , .F. }, ; //X3_DESCRIC
	{ '¿Resultado informado?'												  , .T. }, ; //X3_DESCSPA
	{ 'Informed Result?'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ '"2"'																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ '1=Informado;2=Não Informado'											 , .F. }, ; //X3_CBOX
	{ '1=Informado;2=No informado'											 , .T. }, ; //X3_CBOXSPA
	{ '1=Informed;2=Not Informed'											 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'S'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'S'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NJM
//
aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '01'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_FILIAL'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Filial'																 , .F. }, ; //X3_TITULO
	{ 'Sucursal'															 , .T. }, ; //X3_TITSPA
	{ 'Branch'																  , .T. }, ; //X3_TITENG
	{ 'Filial'																 , .F. }, ; //X3_DESCRIC
	{ 'Sucursal'															  , .T. }, ; //X3_DESCSPA
	{ 'Branch'																 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '033'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '02'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_CODROM'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 10																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cod.Romaneio'														 , .F. }, ; //X3_TITULO
	{ 'Cod.Lista Em'														 , .T. }, ; //X3_TITSPA
	{ 'Pack List Cd'														  , .T. }, ; //X3_TITENG
	{ 'Codigo do Romaneio'													 , .F. }, ; //X3_DESCRIC
	{ 'Codigo de Lista Embarque'											  , .T. }, ; //X3_DESCSPA
	{ 'Packing List Code'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '03'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_ITEROM'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Item Rom.'															 , .F. }, ; //X3_TITULO
	{ 'Item Lista E'														 , .T. }, ; //X3_TITSPA
	{ 'Pack List It'														  , .T. }, ; //X3_TITENG
	{ 'Item do Romaneio'													 , .F. }, ; //X3_DESCRIC
	{ 'Item de Lista de Embarque'											  , .T. }, ; //X3_DESCSPA
	{ 'Packing List Item'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '04'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_CODENT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cod.Entidade'														 , .F. }, ; //X3_TITULO
	{ 'Cod.Entidad'															 , .T. }, ; //X3_TITSPA
	{ 'Entity Code'															  , .T. }, ; //X3_TITENG
	{ 'Codigo da Entidade'													 , .F. }, ; //X3_DESCRIC
	{ 'Codigo de la entidad'												  , .T. }, ; //X3_DESCSPA
	{ 'Entity Code'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NJ0'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '001'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '05'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_LOJENT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Loj.Entidade'														 , .F. }, ; //X3_TITULO
	{ 'Tda.Entidad'															 , .T. }, ; //X3_TITSPA
	{ 'Entity Store'														  , .T. }, ; //X3_TITENG
	{ 'Loja da Entidade'													 , .F. }, ; //X3_DESCRIC
	{ 'Tienda de entidad'													  , .T. }, ; //X3_DESCSPA
	{ 'Entity Store'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NJ0',FwFldGet('NJM_CODENT')+FwFldGet('NJM_LOJENT'))"		 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '002'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '06'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_NOMENT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 40																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Nom.Entidade'														 , .F. }, ; //X3_TITULO
	{ 'Nom.Entidad'															 , .T. }, ; //X3_TITSPA
	{ 'Entity Name'															  , .T. }, ; //X3_TITENG
	{ 'Nome da Entidade'													 , .F. }, ; //X3_DESCRIC
	{ 'Nombre de entidad'													  , .T. }, ; //X3_DESCSPA
	{ 'Entity Name'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "IF(!INCLUI,POSICIONE('NJ0',1,XFILIAL('NJ0')+NJM->NJM_CODENT+NJM->NJM_LOJENT,'NJ0_NOME'),' ')" , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "POSICIONE('NJ0',1,XFILIAL('NJ0')+NJM->NJM_CODENT+NJM->NJM_LOJENT,'NJ0_NOME')" , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '07'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_NLJENT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 20																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Nom.Loj.Ent.'														 , .F. }, ; //X3_TITULO
	{ 'Nom.Tda.Ent.'														 , .T. }, ; //X3_TITSPA
	{ 'Ent.St.Name'															  , .T. }, ; //X3_TITENG
	{ 'Nome da Loja da Entidade'											 , .F. }, ; //X3_DESCRIC
	{ 'Nombre Tienda Entidad'												  , .T. }, ; //X3_DESCSPA
	{ 'Entity Store Name'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "IF(!INCLUI,POSICIONE('NJ0',1,XFILIAL('NJ0')+NJM->NJM_CODENT+NJM->NJM_LOJENT,'NJ0_NOMLOJ'),' ')" , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "POSICIONE('NJ0',1,XFILIAL('NJ0')+NJM->NJM_CODENT+NJM->NJM_LOJENT,'NJ0_NOMLOJ')" , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '08'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_CODSAF'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 15																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cod. Safra'															 , .F. }, ; //X3_TITULO
	{ 'Cod. Cosecha'														 , .T. }, ; //X3_TITSPA
	{ 'Crop Code'															  , .T. }, ; //X3_TITENG
	{ 'Safra do Romaneio'													 , .F. }, ; //X3_DESCRIC
	{ 'Cosecha lista de embarque'											  , .T. }, ; //X3_DESCSPA
	{ 'Packing List Crop'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NJU', M->NJM_CODSAF).And.OGA250ACTR()"						 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NJU'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '09'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_TALHAO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 10																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Talhao'																 , .F. }, ; //X3_TITULO
	{ 'Terreno'																 , .T. }, ; //X3_TITSPA
	{ 'Cult Land'															  , .T. }, ; //X3_TITENG
	{ 'Codigo do talhao'													 , .F. }, ; //X3_DESCRIC
	{ 'Codigo del terreno'													  , .T. }, ; //X3_DESCSPA
	{ 'Cultivated Land Code'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '10'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_CODPRO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 15																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cod. Produto'														 , .F. }, ; //X3_TITULO
	{ 'Cod. Prod.'															 , .T. }, ; //X3_TITSPA
	{ 'Prod Code'															  , .T. }, ; //X3_TITENG
	{ 'Codigo do Produto'													 , .F. }, ; //X3_DESCRIC
	{ 'Codigo del producto'													  , .T. }, ; //X3_DESCSPA
	{ 'Product Code'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Vazio().Or.ExistCpo('SB1', M->NJM_CODPRO)"							 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'SB1'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '030'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '11'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_DESPRO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 30																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Des. Produto'														 , .F. }, ; //X3_TITULO
	{ 'Des. Prod.'															 , .T. }, ; //X3_TITSPA
	{ 'Prod Descr'															  , .T. }, ; //X3_TITENG
	{ 'Descricao do Produto'												 , .F. }, ; //X3_DESCRIC
	{ 'Descripcion del producto'											  , .T. }, ; //X3_DESCSPA
	{ 'Product Code'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "IF(!INCLUI,POSICIONE('SB1',1,XFILIAL('SB1')+NJM->NJM_CODPRO,'B1_DESC'),' ')" , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "POSICIONE('SB1',1,XFILIAL('SB1')+NJM->NJM_CODPRO,'B1_DESC')"			 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '12'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_UM1PRO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Unid.Med.'															 , .F. }, ; //X3_TITULO
	{ 'Unid.Med.'															 , .T. }, ; //X3_TITSPA
	{ 'Meas Unit'															  , .T. }, ; //X3_TITENG
	{ 'Unidade de Medida do Prod'											 , .F. }, ; //X3_DESCRIC
	{ 'Unidade medida de Prod.'												  , .T. }, ; //X3_DESCSPA
	{ 'Prod Measure Unit'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Vazio().Or.ExistCpo('SAH')"											 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'SAH'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '13'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_LOCAL'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Local'																 , .F. }, ; //X3_TITULO
	{ 'Lugar'																 , .T. }, ; //X3_TITSPA
	{ 'Location'															  , .T. }, ; //X3_TITENG
	{ 'Codigo do Local'														 , .F. }, ; //X3_DESCRIC
	{ 'Codigo del lugar'													  , .T. }, ; //X3_DESCSPA
	{ 'Location Code'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Vazio().Or.ExistCpo('NNR', M->NJM_LOCAL)"							 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NNR'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '14'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_CODCTR'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Contrato'															 , .F. }, ; //X3_TITULO
	{ 'Contrato'															 , .T. }, ; //X3_TITSPA
	{ 'Contract'															  , .T. }, ; //X3_TITENG
	{ 'Codigo do Contrato'													 , .F. }, ; //X3_DESCRIC
	{ 'Codigo del contrato'													  , .T. }, ; //X3_DESCSPA
	{ 'Contract Code'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "OGA330VLD(FwFldGet('NJM_CODCTR'),FwFldGet('NJJ_TIPO')).And.OGA250VCTR()"	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NJRNJJ'																 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '15'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_DESCTR'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 40																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Desc.Contr.'															 , .F. }, ; //X3_TITULO
	{ 'Desc.Contr.'															 , .T. }, ; //X3_TITSPA
	{ 'Contr Descr'															  , .T. }, ; //X3_TITENG
	{ 'Descricao do Contrato'												 , .F. }, ; //X3_DESCRIC
	{ 'Descripcion del contrato'											  , .T. }, ; //X3_DESCSPA
	{ 'Contract Description'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "If (Inclui,' ',Posicione('NJR',1,xFilial('NJR')+NJM->NJM_CODCTR,'NJR_DESCRI'))" , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "Posicione('NJR',1,xFilial('NJR')+NJM->NJM_CODCTR,'NJR_DESCRI')"		 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '16'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_OPEFIS'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Oper.Fis.'															 , .F. }, ; //X3_TITULO
	{ 'Oper.Fis.'															 , .T. }, ; //X3_TITSPA
	{ 'Fis Oper'															  , .T. }, ; //X3_TITENG
	{ 'Codigo Operacao Fiscal'												 , .F. }, ; //X3_DESCRIC
	{ 'Codigo operacion fiscal'												  , .T. }, ; //X3_DESCSPA
	{ 'Fiscal Operation Code'												 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ "Vazio().Or.ExistCpo('SX5','DJ'+M->NJM_OPEFIS)"						 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '17'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_TES'																 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'TES'																	 , .F. }, ; //X3_TITULO
	{ 'TES'																	 , .T. }, ; //X3_TITSPA
	{ 'TIO'																	  , .T. }, ; //X3_TITENG
	{ 'Cod. TES p/ Mov. Estoque'											 , .F. }, ; //X3_DESCRIC
	{ 'Cod. TES p/ Mov. Stock'												  , .T. }, ; //X3_DESCSPA
	{ 'TIO Code for Stock Move'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Vazio().Or.ExistCpo('SF4')"											 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'SF4'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '18'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_PERDIV'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 9																		 , .F. }, ; //X3_TAMANHO
	{ 5																		 , .F. }, ; //X3_DECIMAL
	{ 'Perc.Div.'															 , .F. }, ; //X3_TITULO
	{ 'Porc.Div.'															 , .T. }, ; //X3_TITSPA
	{ 'Div Perc'															  , .T. }, ; //X3_TITENG
	{ 'Percentual de Divisao'												 , .F. }, ; //X3_DESCRIC
	{ 'Porcentaje de division'												  , .T. }, ; //X3_DESCSPA
	{ 'Division Percentage'													 , .T. }, ; //X3_DESCENG
	{ '@E 999.99999'														 , .F. }, ; //X3_PICTURE
	{ "Positivo() .And. FwFldGet('NJM_PERDIV') <= 100"						 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '19'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_QTDFCO'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 11																	 , .F. }, ; //X3_TAMANHO
	{ 4																		 , .F. }, ; //X3_DECIMAL
	{ 'Qtd. Fisica'															 , .F. }, ; //X3_TITULO
	{ 'Cant. Física'														 , .T. }, ; //X3_TITSPA
	{ 'Phys Qty'															  , .T. }, ; //X3_TITENG
	{ 'Quantidade Fisica'													 , .F. }, ; //X3_DESCRIC
	{ 'Cantidad física'														  , .T. }, ; //X3_DESCSPA
	{ 'Physical Quantity'													 , .T. }, ; //X3_DESCENG
	{ '@E 999,999.9999'														 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '20'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_LOTCTL'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 10																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Lote'																 , .F. }, ; //X3_TITULO
	{ 'Lote'																 , .T. }, ; //X3_TITSPA
	{ 'Lot'																	  , .T. }, ; //X3_TITENG
	{ 'Lote'																 , .F. }, ; //X3_DESCRIC
	{ 'Lote'																  , .T. }, ; //X3_DESCSPA
	{ 'Lot'																	 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '068'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '21'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_TPFORM'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Form.Prop.'															 , .F. }, ; //X3_TITULO
	{ 'Form.Prop.'															 , .T. }, ; //X3_TITSPA
	{ 'Form Type'															  , .T. }, ; //X3_TITENG
	{ 'Tipo do Formulario'													 , .F. }, ; //X3_DESCRIC
	{ 'Tipo de formulario'													  , .T. }, ; //X3_DESCSPA
	{ 'Form Type'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('12')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'1'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ '1=SIM;2=NAO'															 , .F. }, ; //X3_CBOX
	{ '1=SI;2=NO'															 , .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No'															 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '22'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_DOCSER'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Serie NF'															 , .F. }, ; //X3_TITULO
	{ 'Serie Fact.'															 , .T. }, ; //X3_TITSPA
	{ 'Inv. Series'															  , .T. }, ; //X3_TITENG
	{ 'Serie do Documento Fiscal'											 , .F. }, ; //X3_DESCRIC
	{ 'Serie de Documento Fiscal'											  , .T. }, ; //X3_DESCSPA
	{ 'Invoice Series'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ "FwFldGet('NJM_TPFORM')='2'.Or.FwFldGet('NJJ_TIPENT')='2'"			 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '23'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_DOCNUM'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 9																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Numero NF'															 , .F. }, ; //X3_TITULO
	{ 'Numero Fact.'														 , .T. }, ; //X3_TITSPA
	{ 'Inv. Number'															  , .T. }, ; //X3_TITENG
	{ 'Numero do Documento Fisca'											 , .F. }, ; //X3_DESCRIC
	{ 'Num. de Documento Fiscal'											  , .T. }, ; //X3_DESCSPA
	{ 'Invoice Number'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ "FwFldGet('NJM_TPFORM')='2'.Or.FwFldGet('NJJ_TIPENT')='2'"			 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '018'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '24'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_DOCITE'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Item DocFis'															 , .F. }, ; //X3_TITULO
	{ 'Item Doc Fis'														 , .T. }, ; //X3_TITSPA
	{ 'Item DocPhy'															  , .T. }, ; //X3_TITENG
	{ 'Item do Documento Fiscal'											 , .F. }, ; //X3_DESCRIC
	{ 'Item documento fiscal'												  , .T. }, ; //X3_DESCSPA
	{ 'Invoice Item'														 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '25'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_DOCEMI'															 , .F. }, ; //X3_CAMPO
	{ 'D'																	 , .F. }, ; //X3_TIPO
	{ 8																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Emissao NF'															 , .F. }, ; //X3_TITULO
	{ 'Emis. Fact'															 , .T. }, ; //X3_TITSPA
	{ 'NF Issue'															  , .T. }, ; //X3_TITENG
	{ 'Emissao do Documento Fisc'											 , .F. }, ; //X3_DESCRIC
	{ 'Emision Docum. Fiscal'												  , .T. }, ; //X3_DESCSPA
	{ 'Fiscal Document Issue'												 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ "FwFldGet('NJM_TPFORM')='2'.Or.FwFldGet('NJJ_TIPENT')='2'"			 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '26'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_DOCESP'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 5																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Especie NF'															 , .F. }, ; //X3_TITULO
	{ 'Clase Fact.'															 , .T. }, ; //X3_TITSPA
	{ 'NF Type'																  , .T. }, ; //X3_TITENG
	{ 'Especie do Documento Fisc'											 , .F. }, ; //X3_DESCRIC
	{ 'Clase Documento Fisc'												  , .T. }, ; //X3_DESCSPA
	{ 'Fiscal Document Type'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Vazio().Or.ExistCpo('SX5','42'+FwFldGet('NJM_DOCESP'))"				 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ '42'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ "FwFldGet('NJM_TPFORM')='2'.Or.FwFldGet('NJJ_TIPENT')='2'"			 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '27'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_CHVNFE'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 44																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Chave NFe'															 , .F. }, ; //X3_TITULO
	{ 'Clave eFact'															 , .T. }, ; //X3_TITSPA
	{ 'Nfe Key'																  , .T. }, ; //X3_TITENG
	{ 'Chave da NFe SEFAZ'													 , .F. }, ; //X3_DESCRIC
	{ 'Clave de eFact Fiscal'												  , .T. }, ; //X3_DESCSPA
	{ 'NFe SEFAZ Key'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ "FwFldGet('NJM_DOCESP')='SPED'"										 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '28'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_MSGNFS'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 60																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Mens.p/ Nota'														 , .F. }, ; //X3_TITULO
	{ 'Mens.p/ Nota'														 , .T. }, ; //X3_TITSPA
	{ 'Mess. Inv.'															  , .T. }, ; //X3_TITENG
	{ 'Mensagem do Documento Fis'											 , .F. }, ; //X3_DESCRIC
	{ 'Mensaje documento Fisc'												  , .T. }, ; //X3_DESCSPA
	{ 'Invoice Message'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '29'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_QTDFIS'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 11																	 , .F. }, ; //X3_TAMANHO
	{ 4																		 , .F. }, ; //X3_DECIMAL
	{ 'Qtd. Fiscal'															 , .F. }, ; //X3_TITULO
	{ 'Cant. Fiscal'														 , .T. }, ; //X3_TITSPA
	{ 'Fisc Qty'															  , .T. }, ; //X3_TITENG
	{ 'Quantidade Fiscal'													 , .F. }, ; //X3_DESCRIC
	{ 'Cantidad fiscal'														  , .T. }, ; //X3_DESCSPA
	{ 'Fiscal Quantity'														 , .T. }, ; //X3_DESCENG
	{ '@E 999,999.9999'														 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ "FwFldGet('NJM_TPFORM')='2'.Or.FwFldGet('NJJ_TIPENT')='2'"			 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '30'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_VLRUNI'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 14																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Vlr. Unit.'															 , .F. }, ; //X3_TITULO
	{ 'Val. Unit.'															 , .T. }, ; //X3_TITSPA
	{ 'Unit Val'															  , .T. }, ; //X3_TITENG
	{ 'Valor Unitario'														 , .F. }, ; //X3_DESCRIC
	{ 'Valor unitario'														  , .T. }, ; //X3_DESCSPA
	{ 'Unitary Value'														 , .T. }, ; //X3_DESCENG
	{ '@E 99,999,999,999.99'												 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ "FwFldGet('NJM_TPFORM')='2'.Or.FwFldGet('NJJ_TIPENT')='2'"			 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '31'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_VLRTOT'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 14																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Valor Total'															 , .F. }, ; //X3_TITULO
	{ 'Valor total'															 , .T. }, ; //X3_TITSPA
	{ 'Total Value'															  , .T. }, ; //X3_TITENG
	{ 'Valor Total'															 , .F. }, ; //X3_DESCRIC
	{ 'Valor total'															  , .T. }, ; //X3_DESCSPA
	{ 'Total Value'															 , .T. }, ; //X3_DESCENG
	{ '@E 99,999,999,999.99'												 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ "FwFldGet('NJM_TPFORM')='2'.Or.FwFldGet('NJJ_TIPENT')='2'"			 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '32'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_FRETE'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 14																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Valor Frete'															 , .F. }, ; //X3_TITULO
	{ 'Valor flete'															 , .T. }, ; //X3_TITSPA
	{ 'Freight Val.'														  , .T. }, ; //X3_TITENG
	{ 'Valor Total Frete'													 , .F. }, ; //X3_DESCRIC
	{ 'Valor total flete'													  , .T. }, ; //X3_DESCSPA
	{ 'Freight Total Value'													 , .T. }, ; //X3_DESCENG
	{ '@E 99,999,999,999.99'												 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '33'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_SEGURO'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 14																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Valor Seguro'														 , .F. }, ; //X3_TITULO
	{ 'Valor seguro'														 , .T. }, ; //X3_TITSPA
	{ 'Insurance Vl'														  , .T. }, ; //X3_TITENG
	{ 'Valor Total Seguro'													 , .F. }, ; //X3_DESCRIC
	{ 'Valor total seguro'													  , .T. }, ; //X3_DESCSPA
	{ 'Insurance Total Value'												 , .T. }, ; //X3_DESCENG
	{ '@E 99,999,999,999.99'												 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '34'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_DESPES'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 14																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Valor Despes'														 , .F. }, ; //X3_TITULO
	{ 'Valor gastos'														 , .T. }, ; //X3_TITSPA
	{ 'Expense Val.'														  , .T. }, ; //X3_TITENG
	{ 'Valor Total Despesa'													 , .F. }, ; //X3_DESCRIC
	{ 'Valor total gastos'													  , .T. }, ; //X3_DESCSPA
	{ 'Expense Total Value'													 , .T. }, ; //X3_DESCENG
	{ '@E 99,999,999,999.99'												 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '35'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_NFPSER'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Ser. NFP'															 , .F. }, ; //X3_TITULO
	{ 'Ser. Fact Pr'														 , .T. }, ; //X3_TITSPA
	{ 'NFP Series'															  , .T. }, ; //X3_TITENG
	{ 'Serie da NF do Produtor'												 , .F. }, ; //X3_DESCRIC
	{ 'Serie Fact. Productor'												  , .T. }, ; //X3_DESCSPA
	{ 'Manufacturer Invoice Ser.'											 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '36'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_NFPNUM'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 9																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Num. NFP'															 , .F. }, ; //X3_TITULO
	{ 'Nº Fact Prod'														 , .T. }, ; //X3_TITSPA
	{ 'NFP Numb.'															  , .T. }, ; //X3_TITENG
	{ 'Numero da NF do Produtor'											 , .F. }, ; //X3_DESCRIC
	{ 'Numero Fact. Productor'												  , .T. }, ; //X3_DESCSPA
	{ 'Manufacturer Invoice No'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '018'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '37'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_TIPO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Tipo'																 , .F. }, ; //X3_TITULO
	{ 'Tipo'																 , .T. }, ; //X3_TITSPA
	{ 'Tipo'																  , .T. }, ; //X3_TITENG
	{ 'Tipo do Controle'													 , .F. }, ; //X3_DESCRIC
	{ 'Tipo de control'														  , .T. }, ; //X3_DESCSPA
	{ 'Control Type'														 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('SX5','K5'+M->NJM_TIPO)"									 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '38'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_TRANS'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Transacao'															 , .F. }, ; //X3_TITULO
	{ 'Transaccion'															 , .T. }, ; //X3_TITSPA
	{ 'Transaction'															  , .T. }, ; //X3_TITENG
	{ 'Transacao'															 , .F. }, ; //X3_DESCRIC
	{ 'Transaccion'															  , .T. }, ; //X3_DESCSPA
	{ 'Transaction'															 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('12')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'1'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ '1=Entrega;2=Devolucao'												 , .F. }, ; //X3_CBOX
	{ '1=Entrega;2=Devolución'												 , .T. }, ; //X3_CBOXSPA
	{ '1=Delivery;2=Return'													 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '39'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_TIPMOV'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'TIP MOV'																 , .F. }, ; //X3_TITULO
	{ 'TIP MOV'																 , .T. }, ; //X3_TITSPA
	{ 'MOV TP'																  , .T. }, ; //X3_TITENG
	{ 'TIPO DE MOVIMENTO'													 , .F. }, ; //X3_DESCRIC
	{ 'TIPO DE MOVIMIENTO'													  , .T. }, ; //X3_DESCSPA
	{ 'MOVEMENT TYPE'														 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('12')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'1'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ '1=Fisica;2=Financeira'												 , .F. }, ; //X3_CBOX
	{ '1=Física;2=Financiera'												 , .T. }, ; //X3_CBOXSPA
	{ '1=Physical;2=Financial'												 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '40'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_CONDPG'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cond. Pg.'															 , .F. }, ; //X3_TITULO
	{ 'Cond. Pag.'															 , .T. }, ; //X3_TITSPA
	{ 'Pay Term'															  , .T. }, ; //X3_TITENG
	{ 'Condicao de Pagamento'												 , .F. }, ; //X3_DESCRIC
	{ 'Condicion de pago'													  , .T. }, ; //X3_DESCSPA
	{ 'Payment Term'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('SE4')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'SE4'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '41'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_PEDIDO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Pedido'																 , .F. }, ; //X3_TITULO
	{ 'Pedido'																 , .T. }, ; //X3_TITSPA
	{ 'Order'																  , .T. }, ; //X3_TITENG
	{ 'Codigo do Pedido de Venda'											 , .F. }, ; //X3_DESCRIC
	{ 'Codigo pedido de venta'												  , .T. }, ; //X3_DESCSPA
	{ 'Sales Order Code'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '42'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_STAFIS'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Sts. Fiscal'															 , .F. }, ; //X3_TITULO
	{ 'Estat. Fisc.'														 , .T. }, ; //X3_TITSPA
	{ 'Fisc Status'															  , .T. }, ; //X3_TITENG
	{ 'Status Fiscal'														 , .F. }, ; //X3_DESCRIC
	{ 'Estatus fiscal'														  , .T. }, ; //X3_DESCSPA
	{ 'Fiscal Status'														 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('123')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'1'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ '1=Sem Fiscal;2=Com Fiscal;3=Gerencial'								 , .F. }, ; //X3_CBOX
	{ '1=Sin Fiscal;2=Con Fiscal;3=De Gestión'								 , .T. }, ; //X3_CBOXSPA
	{ '1=W/out Fiscal;2=With Fiscal;3=Managerial'							 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '43'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_DTRANS'															 , .F. }, ; //X3_CAMPO
	{ 'D'																	 , .F. }, ; //X3_TIPO
	{ 8																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Data Transac'														 , .F. }, ; //X3_TITULO
	{ 'Fch. Transac'														 , .T. }, ; //X3_TITSPA
	{ 'Trans. Date'															  , .T. }, ; //X3_TITENG
	{ 'Data da Transacao'													 , .F. }, ; //X3_DESCRIC
	{ 'Fecha de transaccion'												  , .T. }, ; //X3_DESCSPA
	{ 'Transaction Date'													 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '44'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_ITVDAP'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Incent.DAP?'															 , .F. }, ; //X3_TITULO
	{ '¿Incent.DAP?'														 , .T. }, ; //X3_TITSPA
	{ 'DAP Incent'															  , .T. }, ; //X3_TITENG
	{ 'Possui o Incentivo DAP'												 , .F. }, ; //X3_DESCRIC
	{ 'Tiene incentivo DAP'													  , .T. }, ; //X3_DESCSPA
	{ 'Has DAP Incentive'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('12')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ "'2'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Nao'															 , .F. }, ; //X3_CBOX
	{ '1=Si;2=No'															 , .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No'															 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '45'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_TRSERV'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Transf.Serv.'														 , .F. }, ; //X3_TITULO
	{ 'Transf.Serv.'														 , .T. }, ; //X3_TITSPA
	{ 'Transf Serv?'														  , .T. }, ; //X3_TITENG
	{ 'Transfere Servicos?'													 , .F. }, ; //X3_DESCRIC
	{ '¿Transfiere servicios?'												  , .T. }, ; //X3_DESCSPA
	{ 'Transfer Services?'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('012')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'0'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ '0=Nao;1=Tarifa Origem;2=Tarifa Destino'								 , .F. }, ; //X3_CBOX
	{ '0=No;1=Tarifa Origen;2=Tarifa Destino'								 , .T. }, ; //X3_CBOXSPA
	{ '0=No;1=Origin Fee;2=Destination Fee'									 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '46'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_CODAUT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Num.Aut.'															 , .F. }, ; //X3_TITULO
	{ 'Núm.Aut.'															 , .T. }, ; //X3_TITSPA
	{ 'Auth No.'															  , .T. }, ; //X3_TITENG
	{ 'Numero Autorizacao'													 , .F. }, ; //X3_DESCRIC
	{ 'Número de autorización'												  , .T. }, ; //X3_DESCSPA
	{ 'Authorization Number'												 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ "Vazio().Or.ExistCpo('NJP',FwFldGet('NJM_CODCTR')+FwFldGet('NJM_CODAUT'))" , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NJM001'																 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJM'																	 , .F. }, ; //X3_ARQUIVO
	{ '47'																	 , .F. }, ; //X3_ORDEM
	{ 'NJM_IDMOV'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 10																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'ID Moviment.'														 , .F. }, ; //X3_TITULO
	{ 'ID Movimient'														 , .T. }, ; //X3_TITSPA
	{ 'Trans ID'															  , .T. }, ; //X3_TITENG
	{ 'ID da Movimentação'													 , .F. }, ; //X3_DESCRIC
	{ 'ID del movimiento'													  , .T. }, ; //X3_DESCSPA
	{ 'Transaction ID'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NKM'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(190) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NJP
//
aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '01'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_FILIAL'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Filial'																 , .F. }, ; //X3_TITULO
	{ 'Sucursal'															 , .T. }, ; //X3_TITSPA
	{ 'Branch'																  , .T. }, ; //X3_TITENG
	{ 'Filial'																 , .F. }, ; //X3_DESCRIC
	{ 'Sucursal'															  , .T. }, ; //X3_DESCSPA
	{ 'Branch'																 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NJ0',M->NJP_CODTER+M->NJP_LOJTER)"							 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '033'																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '02'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_CODCTR'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Contrato'															 , .F. }, ; //X3_TITULO
	{ 'Contrato'															 , .T. }, ; //X3_TITSPA
	{ 'Contract'															  , .T. }, ; //X3_TITENG
	{ 'Codigo do Contrato'													 , .F. }, ; //X3_DESCRIC
	{ 'Codigo del contrato'													  , .T. }, ; //X3_DESCSPA
	{ 'Contract Code'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NJR')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NJR'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '03'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_ITEM'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Item'																 , .F. }, ; //X3_TITULO
	{ 'Item'																 , .T. }, ; //X3_TITSPA
	{ 'Item'																  , .T. }, ; //X3_TITENG
	{ 'Item da Autorizacao'													 , .F. }, ; //X3_DESCRIC
	{ 'Item de la autorizacion'												  , .T. }, ; //X3_DESCSPA
	{ 'Authorization Item'													 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '04'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_TIPO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Tipo'																 , .F. }, ; //X3_TITULO
	{ 'Tipo'																 , .T. }, ; //X3_TITSPA
	{ 'Type'																  , .T. }, ; //X3_TITENG
	{ 'Tipo da Autorizacao'													 , .F. }, ; //X3_DESCRIC
	{ 'Tipo de autorizacion'												  , .T. }, ; //X3_DESCSPA
	{ 'Authorization Type'													 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('ES')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ 'E=Entrada;S=Saida'													 , .F. }, ; //X3_CBOX
	{ 'E=Entrada;S=Salida'													 , .T. }, ; //X3_CBOXSPA
	{ 'E=Inflow;S=Outflow'													 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '05'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_DATINI'															 , .F. }, ; //X3_CAMPO
	{ 'D'																	 , .F. }, ; //X3_TIPO
	{ 8																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Data Ini.'															 , .F. }, ; //X3_TITULO
	{ 'Fecha Ini.'															 , .T. }, ; //X3_TITSPA
	{ 'St Dt'																  , .T. }, ; //X3_TITENG
	{ 'Data Inicial'														 , .F. }, ; //X3_DESCRIC
	{ 'Fecha inicial'														  , .T. }, ; //X3_DESCSPA
	{ 'Start Date'															 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ 'dDataBase'															 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '06'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_DATFIM'															 , .F. }, ; //X3_CAMPO
	{ 'D'																	 , .F. }, ; //X3_TIPO
	{ 8																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Data Fin.'															 , .F. }, ; //X3_TITULO
	{ 'Fecha Fin.'															 , .T. }, ; //X3_TITSPA
	{ 'End Dt'																  , .T. }, ; //X3_TITENG
	{ 'Data Final'															 , .F. }, ; //X3_DESCRIC
	{ 'Fecha final'															  , .T. }, ; //X3_DESCSPA
	{ 'End Date'															 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ 'dDataBase'															 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '07'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_CODTER'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cod.Terc.'															 , .F. }, ; //X3_TITULO
	{ 'Cod.Terc.'															 , .T. }, ; //X3_TITSPA
	{ 'Third Code'															  , .T. }, ; //X3_TITENG
	{ 'Codigo do Terceiro'													 , .F. }, ; //X3_DESCRIC
	{ 'Codigo del tercero'													  , .T. }, ; //X3_DESCSPA
	{ 'Third Party Code'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NJ0'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '001'																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '08'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_LOJTER'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Loj.Terc.'															 , .F. }, ; //X3_TITULO
	{ 'Tda.Terc.'															 , .T. }, ; //X3_TITSPA
	{ 'Third Store'															  , .T. }, ; //X3_TITENG
	{ 'Loja do Terceiro'													 , .F. }, ; //X3_DESCRIC
	{ 'Tienda del tercero'													  , .T. }, ; //X3_DESCSPA
	{ 'Third Party Store'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NJ0',M->NJP_CODTER+M->NJP_LOJTER)"							 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '002'																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '09'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_NOMTER'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 40																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Nome'																 , .F. }, ; //X3_TITULO
	{ 'Nombre'																 , .T. }, ; //X3_TITSPA
	{ 'Name'																  , .T. }, ; //X3_TITENG
	{ 'Nome do Terceiro'													 , .F. }, ; //X3_DESCRIC
	{ 'Nombre del tercero'													  , .T. }, ; //X3_DESCSPA
	{ 'Third Party Name'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "If(Inclui,' ',Posicione('NJ0',1,xFilial('NJ0')+NJP->(NJP_CODTER+NJP_LOJTER),'NJ0_NOME'))" , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "Posicione('NJ0',1,xFilial('NJ0')+NJP->(NJP_CODTER+NJP_LOJTER),'NJ0_NOME')" , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '10'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_NLJTER'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 20																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'N. Loja'																 , .F. }, ; //X3_TITULO
	{ 'Nº Tienda'															 , .T. }, ; //X3_TITSPA
	{ 'Store Name'															  , .T. }, ; //X3_TITENG
	{ 'Nome da Loja do Terceiro'											 , .F. }, ; //X3_DESCRIC
	{ 'Nombre tienda de tercero'											  , .T. }, ; //X3_DESCSPA
	{ 'Third Party Store Name'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "If(Inclui,' ',Posicione('NJ0',1,xFilial('NJ0')+NJP->(NJP_CODTER+NJP_LOJTER),'NJ0_NOMLOJ'))" , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "Posicione('NJ0',1,xFilial('NJ0')+NJP->(NJP_CODTER+NJP_LOJTER),'NJ0_NOMLOJ')" , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '11'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_CODTRA'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cod.Transp.'															 , .F. }, ; //X3_TITULO
	{ 'Cod.Transp.'															 , .T. }, ; //X3_TITSPA
	{ 'Carrier Code'														  , .T. }, ; //X3_TITENG
	{ 'Codigo da Transportadora'											 , .F. }, ; //X3_DESCRIC
	{ 'Codigo de transportador'												  , .T. }, ; //X3_DESCSPA
	{ 'Carrier Code'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('SA4')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'SA4'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '12'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_NOMTRA'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 40																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Nom.Trans.'															 , .F. }, ; //X3_TITULO
	{ 'Nob.Trans.'															 , .T. }, ; //X3_TITSPA
	{ 'Carrier Name'														  , .T. }, ; //X3_TITENG
	{ 'Nome da Transportadora'												 , .F. }, ; //X3_DESCRIC
	{ 'Nombre de transportadora'											  , .T. }, ; //X3_DESCSPA
	{ 'Carrier Name'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "If(Inclui,' ',Posicione('SA4',1,xFilial('SA4')+NJP->NJP_CODTRA,'A4_NOME'))" , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "Posicione('SA4',1,xFilial('SA4')+NJP->NJP_CODTRA,'A4_NOME')"			 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '13'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_QTDINI'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qtd. Ini.'															 , .F. }, ; //X3_TITULO
	{ 'Cant. Ini.'															 , .T. }, ; //X3_TITSPA
	{ 'Start Qty'															  , .T. }, ; //X3_TITENG
	{ 'Quantidade Inicial'													 , .F. }, ; //X3_DESCRIC
	{ 'Cantidad inicial'													  , .T. }, ; //X3_DESCSPA
	{ 'Start Quantity'														 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ 'Positivo()'															 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ 'INCLUI'																 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '14'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_QTDAUT'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qtd. Aut.'															 , .F. }, ; //X3_TITULO
	{ 'Cant. Aut.'															 , .T. }, ; //X3_TITSPA
	{ 'Auth Qty'															  , .T. }, ; //X3_TITENG
	{ 'Quantidade Autorizada'												 , .F. }, ; //X3_DESCRIC
	{ 'Cantidad autorizada'													  , .T. }, ; //X3_DESCSPA
	{ 'Authorized Quantity'													 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ 'Positivo()'															 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '15'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_QTDFCO'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qtd.Fisica'															 , .F. }, ; //X3_TITULO
	{ 'Cant.Fisica'															 , .T. }, ; //X3_TITSPA
	{ 'Phys Qty'															  , .T. }, ; //X3_TITENG
	{ 'Quantidade Fisica'													 , .F. }, ; //X3_DESCRIC
	{ 'Cantidad fisica'														  , .T. }, ; //X3_DESCSPA
	{ 'Physical Quantity'													 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '16'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_QTDFIS'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qtd.Fiscal'															 , .F. }, ; //X3_TITULO
	{ 'Cant.Fiscal'															 , .T. }, ; //X3_TITSPA
	{ 'Fiscal Qty'															  , .T. }, ; //X3_TITENG
	{ 'Quantidade Fiscal'													 , .F. }, ; //X3_DESCRIC
	{ 'Cantidad fiscal'														  , .T. }, ; //X3_DESCSPA
	{ 'Fiscal Quantity'														 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '17'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_VLRFIS'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 14																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Vlr.Fiscal'															 , .F. }, ; //X3_TITULO
	{ 'Val.Fiscal'															 , .T. }, ; //X3_TITSPA
	{ 'Fiscal Value'														  , .T. }, ; //X3_TITENG
	{ 'Valor Fiscal'														 , .F. }, ; //X3_DESCRIC
	{ 'Valor fiscal'														  , .T. }, ; //X3_DESCSPA
	{ 'Fiscal Value'														 , .T. }, ; //X3_DESCENG
	{ '@E 99,999,999,999.99'												 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '18'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_QTDLIB'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qtd. Lib.'															 , .F. }, ; //X3_TITULO
	{ 'Cant. Lib.'															 , .T. }, ; //X3_TITSPA
	{ 'Releas Qty'															  , .T. }, ; //X3_TITENG
	{ 'Quantidade Liberada'													 , .F. }, ; //X3_DESCRIC
	{ 'Cantidad liberada'													  , .T. }, ; //X3_DESCSPA
	{ 'Released Quantity'													 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '19'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_SLDLIB'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Saldo Lib.'															 , .F. }, ; //X3_TITULO
	{ 'Saldo Lib.'															 , .T. }, ; //X3_TITSPA
	{ 'Releas Bal'															  , .T. }, ; //X3_TITENG
	{ 'Saldo a Liberada'													 , .F. }, ; //X3_DESCRIC
	{ 'Saldo por liberar'													  , .T. }, ; //X3_DESCSPA
	{ 'Released Balance'													 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '20'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_TOTEFS'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qt.En.Fisico'														 , .F. }, ; //X3_TITULO
	{ 'Can.Ent.Fis'															 , .T. }, ; //X3_TITSPA
	{ 'Phys Inf Qty'														  , .T. }, ; //X3_TITENG
	{ 'Qt.Entrada Fisica Ctrato'											 , .F. }, ; //X3_DESCRIC
	{ 'Cant.Entr Fisica Contr'												  , .T. }, ; //X3_DESCSPA
	{ 'Contract Phys Inflow Qty'											 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ 'IIF(!INCLUI,NJR->NJR_QTEFCO,0)'										 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ 'NJR->NJR_QTEFCO'														 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '21'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_TOTEFI'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qt.En.Fiscal'														 , .F. }, ; //X3_TITULO
	{ 'Cant.Ent.Fis'														 , .T. }, ; //X3_TITSPA
	{ 'Fisc Inf Qty'														  , .T. }, ; //X3_TITENG
	{ 'Qt.Entrada Fiscal Ctrato'											 , .F. }, ; //X3_DESCRIC
	{ 'Cant.Entr Fiscal Cont'												  , .T. }, ; //X3_DESCSPA
	{ 'Contract Fisc Inflow Qty'											 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ 'IIF(!INCLUI,NJR->NJR_QTEFIS,0)'										 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ 'NJR->NJR_QTEFIS'														 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '22'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_TOTSFS'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qt.Sa.Fisica'														 , .F. }, ; //X3_TITULO
	{ 'Can.Sal.Fisi'														 , .T. }, ; //X3_TITSPA
	{ 'Phys Out Qty'														  , .T. }, ; //X3_TITENG
	{ 'Qt. Saida Fisica Contrato'											 , .F. }, ; //X3_DESCRIC
	{ 'Cant.Salida fisica Contra'											  , .T. }, ; //X3_DESCSPA
	{ 'Contract Phys Outflow Qty'											 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ 'IIF(!INCLUI,NJR->NJR_QTSFCO,0)'										 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ 'NJR->NJR_QTSFCO'														 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '23'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_TOTSFI'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qt.Sa.Fiscal'														 , .F. }, ; //X3_TITULO
	{ 'Can.Sal.Fisc'														 , .T. }, ; //X3_TITSPA
	{ 'Fisc Out Qty'														  , .T. }, ; //X3_TITENG
	{ 'Qt. Saida Fiscal Contrato'											 , .F. }, ; //X3_DESCRIC
	{ 'Cant. Sal Fiscal Contra'												  , .T. }, ; //X3_DESCSPA
	{ 'Contract Fisc Outflow Qty'											 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ 'IIF(!INCLUI,NJR->NJR_QTSFIS,0)'										 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ 'NJR->NJR_QTSFIS'														 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '24'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_SLEMBE'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Sldo.Emb.Ent'														 , .F. }, ; //X3_TITULO
	{ 'Sal.Emb.Ent'															 , .T. }, ; //X3_TITSPA
	{ 'Infl Ship Ba'														  , .T. }, ; //X3_TITENG
	{ 'Sldo. Embarcar de Entrada'											 , .F. }, ; //X3_DESCRIC
	{ 'Sald. Embarcar de entrada'											  , .T. }, ; //X3_DESCSPA
	{ 'Inflow Ship Balance'													 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "iIF(!INCLUI,Og340InEmb(M->NJP_CODCTR,'NJP_SLEMBE'),0)"				 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "Og340InEmb(NJP->NJP_CODCTR,'NJP_SLEMBE')"							 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '25'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_SLEMBS'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Sldo.Emb.Sai'														 , .F. }, ; //X3_TITULO
	{ 'Sal.Emb.Sal'															 , .T. }, ; //X3_TITSPA
	{ 'Out Ship Bal'														  , .T. }, ; //X3_TITENG
	{ 'Sldo. Embarcar de Saida'												 , .F. }, ; //X3_DESCRIC
	{ 'Saldo embarcar de salida'											  , .T. }, ; //X3_DESCSPA
	{ 'Outflow Ship Balance'												 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "iIF(!INCLUI,Og340InEmb(M->NJP_CODCTR,'NJP_SLEMBS'),0)"				 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "Og340InEmb(NJP->NJP_CODCTR,'NJP_SLEMBS')"							 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '26'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_STATUS'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Status'																 , .F. }, ; //X3_TITULO
	{ 'Estatus'																 , .T. }, ; //X3_TITSPA
	{ 'Status'																  , .T. }, ; //X3_TITENG
	{ 'Status da Autorizacao'												 , .F. }, ; //X3_DESCRIC
	{ 'Estatus de autorizacion'												  , .T. }, ; //X3_DESCSPA
	{ 'Authorization Status'												 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('AIE')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'A'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ 'A=Aberta;I=Iniciada;E=Encerrada'										 , .F. }, ; //X3_CBOX
	{ 'A=Abierta;I=Iniciada;F=Finalizada'									 , .T. }, ; //X3_CBOXSPA
	{ 'A=Open;I=Started;E=Closed'											 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '27'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_TALHAO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 10																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Talhao'																 , .F. }, ; //X3_TITULO
	{ 'Terreno'																 , .T. }, ; //X3_TITSPA
	{ 'Cult Land'															  , .T. }, ; //X3_TITENG
	{ 'Codigo do talhao'													 , .F. }, ; //X3_DESCRIC
	{ 'Código del terreno'													  , .T. }, ; //X3_DESCSPA
	{ 'Cultivated Land Code'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '28'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_QTDEXC'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qt.Aut.Exced'														 , .F. }, ; //X3_TITULO
	{ 'Cant.Aut.Exc'														 , .T. }, ; //X3_TITSPA
	{ 'Exc Auth Qty'														  , .T. }, ; //X3_TITENG
	{ 'Qt Autorizada Excedente'												 , .F. }, ; //X3_DESCRIC
	{ 'Cant. Autorizada Exced.'												  , .T. }, ; //X3_DESCSPA
	{ 'Exceding Authorized Qty'												 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ 'Positivo()'															 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJP'																	 , .F. }, ; //X3_ARQUIVO
	{ '29'																	 , .F. }, ; //X3_ORDEM
	{ 'NJP_SDOAUT'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qtd.Sdo Aut.'														 , .F. }, ; //X3_TITULO
	{ 'Cant.Sal Aut'														 , .T. }, ; //X3_TITSPA
	{ 'Auth Bal Qty'														  , .T. }, ; //X3_TITENG
	{ 'Qt Saldo Autorizacao'												 , .F. }, ; //X3_DESCRIC
	{ 'Cant.Saldo autorización'												  , .T. }, ; //X3_DESCSPA
	{ 'Auth Balance Qty'													 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ 'IIF(!INCLUI,NJP_QTDAUT - NJP_QTDFCO,0)'								 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ 'NJP_QTDAUT - NJP_QTDFCO'												 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NJR
//
aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '01'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_FILIAL'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Filial'																 , .F. }, ; //X3_TITULO
	{ 'Sucursal'															 , .T. }, ; //X3_TITSPA
	{ 'Branch'																  , .T. }, ; //X3_TITENG
	{ 'Filial'																 , .F. }, ; //X3_DESCRIC
	{ 'Sucursal'															  , .T. }, ; //X3_DESCSPA
	{ 'Branch'																 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '033'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '02'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_CODCTR'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Contrato'															 , .F. }, ; //X3_TITULO
	{ 'Contrato'															 , .T. }, ; //X3_TITSPA
	{ 'Contract'															  , .T. }, ; //X3_TITENG
	{ 'Codigo do Contrato'													 , .F. }, ; //X3_DESCRIC
	{ 'Código del contrato'													  , .T. }, ; //X3_DESCSPA
	{ 'Contract Code'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistChav('NJR',M->NJR_CODCTR)"										 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "GetSXENum('NJR','NJR_CODCTR')"										 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '03'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_ULTALT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Ult.Alt.'															 , .F. }, ; //X3_TITULO
	{ 'Ult.Mod.'															 , .T. }, ; //X3_TITSPA
	{ 'Last Change'															  , .T. }, ; //X3_TITENG
	{ 'Ultima Alteração do Contr'											 , .F. }, ; //X3_DESCRIC
	{ 'Ultima Modif. Contrato'												  , .T. }, ; //X3_DESCSPA
	{ 'Contract Last Change'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'000'"																 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '04'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_DESCRI'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 40																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Descricao'															 , .F. }, ; //X3_TITULO
	{ 'Descripcion'															 , .T. }, ; //X3_TITSPA
	{ 'Description'															  , .T. }, ; //X3_TITENG
	{ 'Descricao do Contrato'												 , .F. }, ; //X3_DESCRIC
	{ 'Descripcion del contrato'											  , .T. }, ; //X3_DESCSPA
	{ 'Contract Description'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '05'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_TIPO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Tipo Ctr.'															 , .F. }, ; //X3_TITULO
	{ 'Tipo Cont.'															 , .T. }, ; //X3_TITSPA
	{ 'Type Ctr.'															  , .T. }, ; //X3_TITENG
	{ 'Tipo do Contrato'													 , .F. }, ; //X3_DESCRIC
	{ 'Tipo de contrato'													  , .T. }, ; //X3_DESCSPA
	{ 'Contract Type'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('1234')"													 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ '1=Compra;2=Venda;3=Armazenagem De 3;4=Armazenagem Em 3'				 , .F. }, ; //X3_CBOX
	{ '1=Compra;2=Venta;3=Almacenamiento de 3;4=Almacenamiento en 3'		 , .T. }, ; //X3_CBOXSPA
	{ '1=Purchase;2=Sales;3=Storage From 3;4=Storage in 3'					 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '06'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_DATA'															 , .F. }, ; //X3_CAMPO
	{ 'D'																	 , .F. }, ; //X3_TIPO
	{ 8																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Data Ctr.'															 , .F. }, ; //X3_TITULO
	{ 'Fch. Contr.'															 , .T. }, ; //X3_TITSPA
	{ 'Contr Dt'															  , .T. }, ; //X3_TITENG
	{ 'Data do Contrato'													 , .F. }, ; //X3_DESCRIC
	{ 'Fecha del contrato'													  , .T. }, ; //X3_DESCSPA
	{ 'Contract Date'														 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ 'dDataBase'															 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(159) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ "M->NJR_STATUS='P'"													 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '07'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_CODENT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cod.Entidade'														 , .F. }, ; //X3_TITULO
	{ 'Cod.Entidad'															 , .T. }, ; //X3_TITSPA
	{ 'Entity Code'															  , .T. }, ; //X3_TITENG
	{ 'Codigo da Entidade'													 , .F. }, ; //X3_DESCRIC
	{ 'Codigo de la entidad'												  , .T. }, ; //X3_DESCSPA
	{ 'Entity Code'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NJ0'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(133) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '001'																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'S'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'S'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '08'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_LOJENT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Loj.Entidade'														 , .F. }, ; //X3_TITULO
	{ 'Tda.Entidad'															 , .T. }, ; //X3_TITSPA
	{ 'Entity Store'														  , .T. }, ; //X3_TITENG
	{ 'Loja da Entidade'													 , .F. }, ; //X3_DESCRIC
	{ 'Tienda de entidad'													  , .T. }, ; //X3_DESCSPA
	{ 'Entity Store'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NJ0',M->NJR_CODENT+M->NJR_LOJENT)"							 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '002'																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '09'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_NOMENT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 40																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Nom.Entidade'														 , .F. }, ; //X3_TITULO
	{ 'Nom.Entidad'															 , .T. }, ; //X3_TITSPA
	{ 'Entity Name'															  , .T. }, ; //X3_TITENG
	{ 'Nome da Entidade'													 , .F. }, ; //X3_DESCRIC
	{ 'Nomb de entidad'														  , .T. }, ; //X3_DESCSPA
	{ 'Entity Name'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "IF(!INCLUI,POSICIONE('NJ0',1,XFILIAL('NJ0')+NJR->NJR_CODENT+NJR->NJR_LOJENT,'NJ0_NOME'),' ')" , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "POSICIONE('NJ0',1,XFILIAL('NJ0')+NJR->NJR_CODENT+NJR->NJR_LOJENT,'NJ0_NOME')" , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '10'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_NLJENT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 20																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Nom.Loj.Ent'															 , .F. }, ; //X3_TITULO
	{ 'Nom.Tda.Ent'															 , .T. }, ; //X3_TITSPA
	{ 'Store Nm Ent'														  , .T. }, ; //X3_TITENG
	{ 'Nome da Loja da Entidade'											 , .F. }, ; //X3_DESCRIC
	{ 'Nomb. Tda. Entidad'													  , .T. }, ; //X3_DESCSPA
	{ 'Entity Store Name'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "IF(!INCLUI,POSICIONE('NJ0',1,XFILIAL('NJ0')+NJR->NJR_CODENT+NJR->NJR_LOJENT,'NJ0_NOMLOJ'),' ')" , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "POSICIONE('NJ0',1,XFILIAL('NJ0')+NJR->NJR_CODENT+NJR->NJR_LOJENT,'NJ0_NOMLOJ')" , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '11'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_CODTER'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cod.Ter.'															 , .F. }, ; //X3_TITULO
	{ 'Cod.Ter.'															 , .T. }, ; //X3_TITSPA
	{ 'Third Code'															  , .T. }, ; //X3_TITENG
	{ 'Codigo da Entidade Tercei'											 , .F. }, ; //X3_DESCRIC
	{ 'Codigo ente tercerizado'												  , .T. }, ; //X3_DESCSPA
	{ 'Third Party Entity Code'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NJ0'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '001'																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '12'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_LOJTER'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Loj.Ter.'															 , .F. }, ; //X3_TITULO
	{ 'Tda.Ter.'															 , .T. }, ; //X3_TITSPA
	{ 'Third Store'															  , .T. }, ; //X3_TITENG
	{ 'Loja da Entidade Terceiro'											 , .F. }, ; //X3_DESCRIC
	{ 'Tienda entidad tercero'												  , .T. }, ; //X3_DESCSPA
	{ 'Third Party Entity Store'											 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NJ0',M->NJR_CODTER+M->NJR_LOJTER)"							 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '002'																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '13'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_NOMTER'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 40																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Nom.Ter.'															 , .F. }, ; //X3_TITULO
	{ 'Nom.Ter.'															 , .T. }, ; //X3_TITSPA
	{ 'Third Name'															  , .T. }, ; //X3_TITENG
	{ 'Nome da Entidade Terceiro'											 , .F. }, ; //X3_DESCRIC
	{ 'Nomb Entidad tercero'												  , .T. }, ; //X3_DESCSPA
	{ 'Third Party Entity Name'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "IF(!INCLUI,POSICIONE('NJ0',1,XFILIAL('NJ0')+NJR->NJR_CODTER+NJR->NJR_LOJTER,'NJ0_NOME'),' ')" , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "POSICIONE('NJ0',1,XFILIAL('NJ0')+NJR->NJR_CODTER+NJR->NJR_LOJTER,'NJ0_NOME')" , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '14'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_NLJTER'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 20																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'N.Loj.Ter.'															 , .F. }, ; //X3_TITULO
	{ 'N.Tda.Ter.'															 , .T. }, ; //X3_TITSPA
	{ 'Store Name'															  , .T. }, ; //X3_TITENG
	{ 'Nome da Loja da Entidade'											 , .F. }, ; //X3_DESCRIC
	{ 'Nomb. Tda. Entidad'													  , .T. }, ; //X3_DESCSPA
	{ 'Entity Store Name'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "IF(!INCLUI,POSICIONE('NJ0',1,XFILIAL('NJ0')+NJR->NJR_CODTER+NJR->NJR_LOJTER,'NJ0_NOMLOJ'),' ')" , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "POSICIONE('NJ0',1,XFILIAL('NJ0')+NJR->NJR_CODTER+NJR->NJR_LOJTER,'NJ0_NOMLOJ')" , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '15'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_OPETRI'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Op.Triangula'														 , .F. }, ; //X3_TITULO
	{ 'Op.Triang.'															 , .T. }, ; //X3_TITSPA
	{ 'Triangle Ope'														  , .T. }, ; //X3_TITENG
	{ 'Operacao Triangular'													 , .F. }, ; //X3_DESCRIC
	{ 'Operac. Triangular'													  , .T. }, ; //X3_DESCSPA
	{ 'Triangle Operation'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('12')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'2'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Nao'															 , .F. }, ; //X3_CBOX
	{ '1=Si;2=No'															 , .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No'															 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '16'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_OPEFUT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Op.Futura'															 , .F. }, ; //X3_TITULO
	{ 'Op.Futura'															 , .T. }, ; //X3_TITSPA
	{ 'Future Oper'															  , .T. }, ; //X3_TITENG
	{ 'Operacao Venda Futura'												 , .F. }, ; //X3_DESCRIC
	{ 'Operac Vta Futura'													  , .T. }, ; //X3_DESCSPA
	{ 'Future Sales Operation'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('12')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'2'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Nao'															 , .F. }, ; //X3_CBOX
	{ '1=Si;2=No'															 , .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No'															 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '17'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_CODOPE'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Operação'															 , .F. }, ; //X3_TITULO
	{ 'Operacion'															 , .T. }, ; //X3_TITSPA
	{ 'Operation'															  , .T. }, ; //X3_TITENG
	{ 'Codigo da Operação'													 , .F. }, ; //X3_DESCRIC
	{ 'Codigo de operacion'													  , .T. }, ; //X3_DESCSPA
	{ 'Operation Code'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NNO')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NNO'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '18'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_CODSAF'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 15																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cod. Safra'															 , .F. }, ; //X3_TITULO
	{ 'Cod. Cosecha'														 , .T. }, ; //X3_TITSPA
	{ 'Crop Code'															  , .T. }, ; //X3_TITENG
	{ 'Codigo da Safra'														 , .F. }, ; //X3_DESCRIC
	{ 'Codigo de la cosecha'												  , .T. }, ; //X3_DESCSPA
	{ 'Crop Code'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NJU')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NJU'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '19'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_TALHAO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 10																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Talhao'																 , .F. }, ; //X3_TITULO
	{ 'Terreno'																 , .T. }, ; //X3_TITSPA
	{ 'Cult Land'															  , .T. }, ; //X3_TITENG
	{ 'Codigo do talhao'													 , .F. }, ; //X3_DESCRIC
	{ 'Codigo del terreno'													  , .T. }, ; //X3_DESCSPA
	{ 'Cultivated Land Code'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '20'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_CODPRO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 15																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cod. Produto'														 , .F. }, ; //X3_TITULO
	{ 'Cod. Prod.'															 , .T. }, ; //X3_TITSPA
	{ 'Prod Code'															  , .T. }, ; //X3_TITENG
	{ 'Codigo do Produto'													 , .F. }, ; //X3_DESCRIC
	{ 'Codigo del producto'													  , .T. }, ; //X3_DESCSPA
	{ 'Product Code'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'SB1'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '030'																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '21'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_DESPRO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 30																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Des. Produto'														 , .F. }, ; //X3_TITULO
	{ 'Des. Prod.'															 , .T. }, ; //X3_TITSPA
	{ 'Prod Desc'															  , .T. }, ; //X3_TITENG
	{ 'Descricao do Produto'												 , .F. }, ; //X3_DESCRIC
	{ 'Descripcion del producto'											  , .T. }, ; //X3_DESCSPA
	{ 'Product Description'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "If (Inclui,' ',Posicione('SB1',1,xFilial('SB1')+NJR->NJR_CODPRO,'B1_DESC'))" , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "Posicione('SB1',1,xFilial('SB1')+NJR->NJR_CODPRO,'B1_DESC')"			 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '22'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_UM1PRO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Unid.Med.'															 , .F. }, ; //X3_TITULO
	{ 'Unid.Med.'															 , .T. }, ; //X3_TITSPA
	{ 'Meas Unit'															  , .T. }, ; //X3_TITENG
	{ 'Unidade de Medida do Prod'											 , .F. }, ; //X3_DESCRIC
	{ 'Unidad de Medida Prod'												  , .T. }, ; //X3_DESCSPA
	{ 'Product Meadure Unit'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('SAH')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'SAH'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '23'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_TABELA'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Tabela'																 , .F. }, ; //X3_TITULO
	{ 'Tabla'																 , .T. }, ; //X3_TITSPA
	{ 'Table'																  , .T. }, ; //X3_TITENG
	{ 'Tabela de Descontos'													 , .F. }, ; //X3_DESCRIC
	{ 'Tabla de descuentos'													  , .T. }, ; //X3_DESCSPA
	{ 'Discount Table'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NNI'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '24'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_CODRPC'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cod. RPC.'															 , .F. }, ; //X3_TITULO
	{ 'Cod. RPC.'															 , .T. }, ; //X3_TITSPA
	{ 'RPC Code'															  , .T. }, ; //X3_TITENG
	{ 'Codigo Contrato RPC'													 , .F. }, ; //X3_DESCRIC
	{ 'Codigo contrato RPC'													  , .T. }, ; //X3_DESCSPA
	{ 'RPC Contract Code'													 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '25'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_OPEFIS'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Oper.Fis.'															 , .F. }, ; //X3_TITULO
	{ 'Oper.Fis.'															 , .T. }, ; //X3_TITSPA
	{ 'Fisc Oper'															  , .T. }, ; //X3_TITENG
	{ 'Codigo Operacao Fiscal'												 , .F. }, ; //X3_DESCRIC
	{ 'Cod Operac Fiscal'													  , .T. }, ; //X3_DESCSPA
	{ 'Fiscal Operation Code'												 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('SX5','DJ'+M->NJR_OPEFIS)"									 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '26'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_TESEST'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'TES'																	 , .F. }, ; //X3_TITULO
	{ 'TES'																	 , .T. }, ; //X3_TITSPA
	{ 'TIO'																	  , .T. }, ; //X3_TITENG
	{ 'Cod. TES p/ Mov. Estoque'											 , .F. }, ; //X3_DESCRIC
	{ 'Cod. TES p/ Mov. Stock'												  , .T. }, ; //X3_DESCSPA
	{ 'TIO Code for Stock Move'												 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ "Vazio().Or.ExistCpo('SF4')"											 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'SF4'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '27'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_TESFIN'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'TES Fin.'															 , .F. }, ; //X3_TITULO
	{ 'TES Fin.'															 , .T. }, ; //X3_TITSPA
	{ 'Fin TIO'																  , .T. }, ; //X3_TITENG
	{ 'Cod. TES p/ Mov. Financei'											 , .F. }, ; //X3_DESCRIC
	{ 'Cod. TES p/ Mov. Financ'												  , .T. }, ; //X3_DESCSPA
	{ 'TIO Code for Fin Move'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Vazio().Or.ExistCpo('SF4')"											 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'SF4'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '28'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_TESQTE'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'TES Qb. Tecn'														 , .F. }, ; //X3_TITULO
	{ 'TES Div. Tec'														 , .T. }, ; //X3_TITSPA
	{ 'Tech Br TIO'															  , .T. }, ; //X3_TITENG
	{ 'Cod. TES Quebra Tecnica'												 , .F. }, ; //X3_DESCRIC
	{ 'Cod. TES Div. Tecnica'												  , .T. }, ; //X3_DESCSPA
	{ 'TIO Code Tech Break'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Vazio().Or.ExistCpo('SF4')"											 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'SF4'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '29'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_TESRSI'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'TES Ret.Simb'														 , .F. }, ; //X3_TITULO
	{ 'TES Ret.Simb'														 , .T. }, ; //X3_TITSPA
	{ 'Symb Withh'															  , .T. }, ; //X3_TITENG
	{ 'Cod. TES Retorno Simbolic'											 , .F. }, ; //X3_DESCRIC
	{ 'Cod. TES Retorno Simbolic'											  , .T. }, ; //X3_DESCSPA
	{ 'TIO Code Symb Return'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Vazio().Or.ExistCpo('SF4')"											 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'SF4'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '30'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_TIPEMB'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 15																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Tipo Embal.'															 , .F. }, ; //X3_TITULO
	{ 'Tipo Embal.'															 , .T. }, ; //X3_TITSPA
	{ 'Pack Type'															  , .T. }, ; //X3_TITENG
	{ 'Tipo de Embalagem'													 , .F. }, ; //X3_DESCRIC
	{ 'Tipo de embalaje'													  , .T. }, ; //X3_DESCSPA
	{ 'Package Type'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ 'Texto()'																 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '31'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_MSGNFS'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 60																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Msg. p/ NFs'															 , .F. }, ; //X3_TITULO
	{ 'Msj. p/ Fact'														 , .T. }, ; //X3_TITSPA
	{ 'Msg. for NF'															  , .T. }, ; //X3_TITENG
	{ 'Mensagem do Documento Fis'											 , .F. }, ; //X3_DESCRIC
	{ 'Mensaje Documento Fis'												  , .T. }, ; //X3_DESCSPA
	{ 'Fiscal Document Msg'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '32'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_OBSADT'															 , .F. }, ; //X3_CAMPO
	{ 'M'																	 , .F. }, ; //X3_TIPO
	{ 10																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Obs. Adic.'															 , .F. }, ; //X3_TITULO
	{ 'Obs. Adic.'															 , .T. }, ; //X3_TITSPA
	{ 'Add Note'															  , .T. }, ; //X3_TITENG
	{ 'Observacao Adicional'												 , .F. }, ; //X3_DESCRIC
	{ 'Observac Adicional'													  , .T. }, ; //X3_DESCSPA
	{ 'Additional Notes'													 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '33'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_QTDINI'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qtd. Inicial'														 , .F. }, ; //X3_TITULO
	{ 'Cant.Inic'															 , .T. }, ; //X3_TITSPA
	{ 'St Qty'																  , .T. }, ; //X3_TITENG
	{ 'Quantidade Inicial'													 , .F. }, ; //X3_DESCRIC
	{ 'Cantidad inicial'													  , .T. }, ; //X3_DESCSPA
	{ 'Start Quantity'														 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ 'Positivo()'															 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ "M->NJR_STATUS='P'"													 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '34'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_QTDCTR'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qtd.Contrat.'														 , .F. }, ; //X3_TITULO
	{ 'Cant.Contrat'														 , .T. }, ; //X3_TITSPA
	{ 'Contr Qty'															  , .T. }, ; //X3_TITENG
	{ 'Quantidade Contratada'												 , .F. }, ; //X3_DESCRIC
	{ 'Cantidad contratada'													  , .T. }, ; //X3_DESCSPA
	{ 'Contracted Quantity'													 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '35'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_AUTENT'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qt.Autz.Ent.'														 , .F. }, ; //X3_TITULO
	{ 'Cant.Aut.Ent'														 , .T. }, ; //X3_TITSPA
	{ 'Qty Auth Inf'														  , .T. }, ; //X3_TITENG
	{ 'Qtde Autorizada Entrada'												 , .F. }, ; //X3_DESCRIC
	{ 'Cant Autorizada entrada'												  , .T. }, ; //X3_DESCSPA
	{ 'Inflow Authorized Qty'												 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '36'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_AUTSAI'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'NJR_AUTSAI'															 , .F. }, ; //X3_TITULO
	{ 'NJR_AUTSAI'															 , .T. }, ; //X3_TITSPA
	{ 'NJR_AUTSAI'															  , .T. }, ; //X3_TITENG
	{ 'Qtde Autorizada Saida'												 , .F. }, ; //X3_DESCRIC
	{ 'Cant. Autorizada salida'												  , .T. }, ; //X3_DESCSPA
	{ 'Outflow Authorized Qty'												 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '37'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_QTEEMB'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qtd.Ent.Emb.'														 , .F. }, ; //X3_TITULO
	{ 'Cant.Ent.Emb'														 , .T. }, ; //X3_TITSPA
	{ 'Pack Infl Qt'														  , .T. }, ; //X3_TITENG
	{ 'Qtde Entrada de Embalagem'											 , .F. }, ; //X3_DESCRIC
	{ 'Cant. Entrada de embalaje'											  , .T. }, ; //X3_DESCSPA
	{ 'Package Inflow Quantity'												 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '38'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_QTEFCO'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qtd.Ent.Fco.'														 , .F. }, ; //X3_TITULO
	{ 'Cant.Ent.Fis'														 , .T. }, ; //X3_TITSPA
	{ 'Phys Infl Qt'														  , .T. }, ; //X3_TITENG
	{ 'Qtde de Entrada Fisico'												 , .F. }, ; //X3_DESCRIC
	{ 'Cant Entrada Fisica'													  , .T. }, ; //X3_DESCSPA
	{ 'Physical Inflow Quantity'											 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '39'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_QTEFIS'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qtd.Ent.Fis.'														 , .F. }, ; //X3_TITULO
	{ 'Cant.Ent.Fis'														 , .T. }, ; //X3_TITSPA
	{ 'Fisc Infl Qt'														  , .T. }, ; //X3_TITENG
	{ 'Qtde de Entrada Fiscal'												 , .F. }, ; //X3_DESCRIC
	{ 'Cant. Entrada fiscal'												  , .T. }, ; //X3_DESCSPA
	{ 'Fiscal Inflow Quantity'												 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '40'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_VLEFIS'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 14																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Vlr.Ent.Fis.'														 , .F. }, ; //X3_TITULO
	{ 'Val.Ent.Fis.'														 , .T. }, ; //X3_TITSPA
	{ 'Fisc Infl Vl'														  , .T. }, ; //X3_TITENG
	{ 'Valor de Entrada Fiscal'												 , .F. }, ; //X3_DESCRIC
	{ 'Valor entrada fiscal'												  , .T. }, ; //X3_DESCSPA
	{ 'Fiscal Inflow Value'													 , .T. }, ; //X3_DESCENG
	{ '@E 99,999,999,999.99'												 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '41'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_QTSEMB'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qtd.Sai.Emb.'														 , .F. }, ; //X3_TITULO
	{ 'Cant.Sal.Emb'														 , .T. }, ; //X3_TITSPA
	{ 'Pack Out Qty'														  , .T. }, ; //X3_TITENG
	{ 'Qtde Saida de Embalagens'											 , .F. }, ; //X3_DESCRIC
	{ 'Cant.Salda de embalajes'												  , .T. }, ; //X3_DESCSPA
	{ 'Packages Outflow Quantity'											 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '42'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_QTSFCO'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qtd.Sai.Fco.'														 , .F. }, ; //X3_TITULO
	{ 'Cant.Sai.Fis'														 , .T. }, ; //X3_TITSPA
	{ 'Phys Out Qty'														  , .T. }, ; //X3_TITENG
	{ 'Qtde de Saida Fisico'												 , .F. }, ; //X3_DESCRIC
	{ 'Cant. Salida fisica'													  , .T. }, ; //X3_DESCSPA
	{ 'Physical Outflow Quantity'											 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '43'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_QTSFIS'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qtd.Sai.Fis.'														 , .F. }, ; //X3_TITULO
	{ 'Cant.Sal.Fis'														 , .T. }, ; //X3_TITSPA
	{ 'Fisc Out Qty'														  , .T. }, ; //X3_TITENG
	{ 'Qtde de Saida Fiscal'												 , .F. }, ; //X3_DESCRIC
	{ 'Cant. Salida fsical'													  , .T. }, ; //X3_DESCSPA
	{ 'Fiscal Outflow Quantity'												 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '44'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_VLSFIS'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 14																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Vlr.Sai.Fis.'														 , .F. }, ; //X3_TITULO
	{ 'Val.Sai.Fis.'														 , .T. }, ; //X3_TITSPA
	{ 'Fisc Out Val'														  , .T. }, ; //X3_TITENG
	{ 'Valor de Saida Fiscal'												 , .F. }, ; //X3_DESCRIC
	{ 'Valor salida fiscal'													  , .T. }, ; //X3_DESCSPA
	{ 'Fiscal Outflow Value'												 , .T. }, ; //X3_DESCENG
	{ '@E 99,999,999,999.99'												 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '45'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_QSLEMB'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qtd.Sld.Emb.'														 , .F. }, ; //X3_TITULO
	{ 'Can.Sal.Emb.'														 , .T. }, ; //X3_TITSPA
	{ 'Pack Bal Qty'														  , .T. }, ; //X3_TITENG
	{ 'Qtde Saldo Embalagem'												 , .F. }, ; //X3_DESCRIC
	{ 'Cant Saldo embalaje'													  , .T. }, ; //X3_DESCSPA
	{ 'Package Balance Qty'													 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '46'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_QSLFCO'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qtd.Sld.Fco.'														 , .F. }, ; //X3_TITULO
	{ 'Can.Sal.Fis.'														 , .T. }, ; //X3_TITSPA
	{ 'Ph Bal Qty'															  , .T. }, ; //X3_TITENG
	{ 'Qtde de Saldo Fisico'												 , .F. }, ; //X3_DESCRIC
	{ 'Cant. Saldo fisico'													  , .T. }, ; //X3_DESCSPA
	{ 'Phys Balance Qty'													 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '47'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_SLDFIS'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qtd.Sld.Fis.'														 , .F. }, ; //X3_TITULO
	{ 'Cant.Sal.Fis'														 , .T. }, ; //X3_TITSPA
	{ 'Fis Bal Qty'															  , .T. }, ; //X3_TITENG
	{ 'Qtde de Saldo Fiscal'												 , .F. }, ; //X3_DESCRIC
	{ 'Cant. Saldo fiscal'													  , .T. }, ; //X3_DESCSPA
	{ 'Fiscal Balance Quantity'												 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '48'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_SLDTOT'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 14																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Vlr.Sld.Fis.'														 , .F. }, ; //X3_TITULO
	{ 'Val.Sal..Fis'														 , .T. }, ; //X3_TITSPA
	{ 'Fisc Bal Vl'															  , .T. }, ; //X3_TITENG
	{ 'Valor do Saldo Fiscal'												 , .F. }, ; //X3_DESCRIC
	{ 'Valor saldo fiscal'													  , .T. }, ; //X3_DESCSPA
	{ 'Fiscal Balance Value'												 , .T. }, ; //X3_DESCENG
	{ '@E 99,999,999,999.99'												 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '49'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_QTDRES'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qt.Reservada'														 , .F. }, ; //X3_TITULO
	{ 'Cant.Reserv.'														 , .T. }, ; //X3_TITSPA
	{ 'Reserv Qty'															  , .T. }, ; //X3_TITENG
	{ 'Quantidade Reservada'												 , .F. }, ; //X3_DESCRIC
	{ 'Cantidad reservada'													  , .T. }, ; //X3_DESCSPA
	{ 'Reserved Quantity'													 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '51'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_TIPFIX'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Tipo Fix.'															 , .F. }, ; //X3_TITULO
	{ 'Tipo Fijac.'															 , .T. }, ; //X3_TITSPA
	{ 'Fix Tp'																  , .T. }, ; //X3_TITENG
	{ 'Tipo de Fixação'														 , .F. }, ; //X3_DESCRIC
	{ 'Tipo de fijacion'													  , .T. }, ; //X3_DESCSPA
	{ 'Fixation Type'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('12')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'1'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ '1=Fixo;2=A Fixar'													 , .F. }, ; //X3_CBOX
	{ '1=Fijo;2=Por fijar'													 , .T. }, ; //X3_CBOXSPA
	{ '1=Fixed;2=To Fix'													 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '4'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '52'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_VLRBAS'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 14																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Vlr.Base'															 , .F. }, ; //X3_TITULO
	{ 'Val.Base'															 , .T. }, ; //X3_TITSPA
	{ 'Base Value'															  , .T. }, ; //X3_TITENG
	{ 'Valor Unitario Base'													 , .F. }, ; //X3_DESCRIC
	{ 'Valor unitario base'													  , .T. }, ; //X3_DESCSPA
	{ 'Base Unitary Value'													 , .T. }, ; //X3_DESCENG
	{ '@E 99,999,999,999.99'												 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '4'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '53'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_MOEDA'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Moeda'																 , .F. }, ; //X3_TITULO
	{ 'Moneda'																 , .T. }, ; //X3_TITSPA
	{ 'Currency'															  , .T. }, ; //X3_TITENG
	{ 'Codigo da Moeda'														 , .F. }, ; //X3_DESCRIC
	{ 'Codigo de la moneda'													  , .T. }, ; //X3_DESCSPA
	{ 'Currency Code'														 , .T. }, ; //X3_DESCENG
	{ '@E 99'																 , .F. }, ; //X3_PICTURE
	{ 'OGX010Moed(M->NJR_MOEDA)'											 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ '1'																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '4'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '54'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_TXMOED'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 10																	 , .F. }, ; //X3_TAMANHO
	{ 6																		 , .F. }, ; //X3_DECIMAL
	{ 'tx. Moeda'															 , .F. }, ; //X3_TITULO
	{ 'Ts. Moneda'															 , .T. }, ; //X3_TITSPA
	{ 'Curr Rate'															  , .T. }, ; //X3_TITENG
	{ 'Taxa da Moeda'														 , .F. }, ; //X3_DESCRIC
	{ 'Tasa de la moneda'													  , .T. }, ; //X3_DESCSPA
	{ 'Currency Rate'														 , .T. }, ; //X3_DESCENG
	{ '@E 999.999999'														 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ 'M->NJR_MOEDA<>1'														 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '4'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '55'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_VLRUNI'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 14																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Vlr.Unit.'															 , .F. }, ; //X3_TITULO
	{ 'Val.Unit.'															 , .T. }, ; //X3_TITSPA
	{ 'Unit Value'															  , .T. }, ; //X3_TITENG
	{ 'Valor Unitario'														 , .F. }, ; //X3_DESCRIC
	{ 'Valor unitario'														  , .T. }, ; //X3_DESCSPA
	{ 'Unitary Value'														 , .T. }, ; //X3_DESCENG
	{ '@E 99,999,999,999.99'												 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '4'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '56'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_UMPRC'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'UM. Preço'															 , .F. }, ; //X3_TITULO
	{ 'UM. Precio'															 , .T. }, ; //X3_TITSPA
	{ 'Price Meas U'														  , .T. }, ; //X3_TITENG
	{ 'Unidade de Medido de Preç'											 , .F. }, ; //X3_DESCRIC
	{ 'Unidad de medida de Prec.'											  , .T. }, ; //X3_DESCSPA
	{ 'Price Measure Unit'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('SAH')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'SAH'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '4'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '57'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_VLRTOT'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 14																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Valor Total'															 , .F. }, ; //X3_TITULO
	{ 'Valor total'															 , .T. }, ; //X3_TITSPA
	{ 'Total Value'															  , .T. }, ; //X3_TITENG
	{ 'Valor Total Contrato'												 , .F. }, ; //X3_DESCRIC
	{ 'Valor total contrato'												  , .T. }, ; //X3_DESCSPA
	{ 'Contract Total Value'												 , .T. }, ; //X3_DESCENG
	{ '@E 99,999,999,999.99'												 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '4'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '58'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_PERCRD'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ '% Lim.Cred.'															 , .F. }, ; //X3_TITULO
	{ '% Lím.Créd.'															 , .T. }, ; //X3_TITSPA
	{ '% Cred. Lim'															  , .T. }, ; //X3_TITENG
	{ 'Percentual de Limite de'												 , .F. }, ; //X3_DESCRIC
	{ 'Porcentaje de límite de'												  , .T. }, ; //X3_DESCSPA
	{ 'Limit Percentage of'													 , .T. }, ; //X3_DESCENG
	{ '@E 999'																 , .F. }, ; //X3_PICTURE
	{ 'M->NJR_PERCRD>=0.And.M->NJR_PERCRD<=100'								 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '4'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '59'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_CODIDX'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Indice'																 , .F. }, ; //X3_TITULO
	{ 'Índice'																 , .T. }, ; //X3_TITSPA
	{ 'Index'																  , .T. }, ; //X3_TITENG
	{ 'Indice de Mercado'													 , .F. }, ; //X3_DESCRIC
	{ 'Índice de mercado'													  , .T. }, ; //X3_DESCSPA
	{ 'Market Index'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Vazio().Or.ExistCpo('NK0')"											 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NK0'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ 'INCLUI'																 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '4'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '60'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_ITVDAP'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Incent. DAP'															 , .F. }, ; //X3_TITULO
	{ 'Incent. DAP'															 , .T. }, ; //X3_TITSPA
	{ 'DAP Icent'															  , .T. }, ; //X3_TITENG
	{ 'Possui o Incentivo DAP'												 , .F. }, ; //X3_DESCRIC
	{ 'Tiene el incentivo DAP'												  , .T. }, ; //X3_DESCSPA
	{ 'With DAP Incentive'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('12')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'2'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Nao'															 , .F. }, ; //X3_CBOX
	{ '1=Sí;2=No'															 , .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No'															 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '61'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_TPFRET'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Tipo Frete'															 , .F. }, ; //X3_TITULO
	{ 'Tipo Flete'															 , .T. }, ; //X3_TITSPA
	{ 'Freight Tp'															  , .T. }, ; //X3_TITENG
	{ 'Tipo do Frete'														 , .F. }, ; //X3_DESCRIC
	{ 'Tipo del flete'														  , .T. }, ; //X3_DESCSPA
	{ 'Freight Type'														 , .T. }, ; //X3_DESCENG
	{ 'X'																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('CFTS')"													 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'C'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ 'C=CIF;F=FOB;T=Por conta terceiros;S=Sem frete'						 , .F. }, ; //X3_CBOX
	{ 'C=CIF;F=FOB;T=Por cuenta terceros;S=Sin flete'						 , .T. }, ; //X3_CBOXSPA
	{ 'C=CIF;F=FOB;T=By third party account;S=Without Freight'				 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '5'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '62'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_CTRLLG'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Ctrl.Logist'															 , .F. }, ; //X3_TITULO
	{ 'Ctrl.Logist'															 , .T. }, ; //X3_TITSPA
	{ 'Logist Ctr'															  , .T. }, ; //X3_TITENG
	{ 'Controle de Logistica'												 , .F. }, ; //X3_DESCRIC
	{ 'Controle de logística'												  , .T. }, ; //X3_DESCSPA
	{ 'Logistic Control'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('12')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'2'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Nao'															 , .F. }, ; //X3_CBOX
	{ '1=Sí;2=No'															 , .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No'															 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '5'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '63'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_CTRLCD'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Ctrl.Ent/Sa'															 , .F. }, ; //X3_TITULO
	{ 'Ctrl.Ent/Sa'															 , .T. }, ; //X3_TITSPA
	{ 'Ctrl.Ent/Ex'															  , .T. }, ; //X3_TITENG
	{ 'Controle Entrada/Saída'												 , .F. }, ; //X3_DESCRIC
	{ 'Control Entrada/Salida'												  , .T. }, ; //X3_DESCSPA
	{ 'Control Entry/Exit'													 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('0123')"													 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'0'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ '0=Nenhum;1=Saida;2=Entrada;3=Entrada/Saida'							 , .F. }, ; //X3_CBOX
	{ '0=Ninguno;1=Salida;2=Entrada;3=Entrada/Salida'						 , .T. }, ; //X3_CBOXSPA
	{ '0=None;1=Exit;2=Entry;3=Entry/Exit'									 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '5'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '64'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_TRANSF'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Transfer.?'															 , .F. }, ; //X3_TITULO
	{ 'Transfer.'															 , .T. }, ; //X3_TITSPA
	{ 'Transf?'																  , .T. }, ; //X3_TITENG
	{ 'Contrato de Transferencia'											 , .F. }, ; //X3_DESCRIC
	{ 'Contrato de transferencia'											  , .T. }, ; //X3_DESCSPA
	{ 'Transfer Contract'													 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('12')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'2'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Não'															 , .F. }, ; //X3_CBOX
	{ '1=Sí;2=No'															 , .T. }, ; //X3_CBOXSPA
	{ '1=Yes;2=No'															 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '65'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_MODELO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Modelo Ctr.'															 , .F. }, ; //X3_TITULO
	{ 'Modelo Ctr.'															 , .T. }, ; //X3_TITSPA
	{ 'Contr Model'															  , .T. }, ; //X3_TITENG
	{ 'Modelo do contrato'													 , .F. }, ; //X3_DESCRIC
	{ 'Modelo del contrato'													  , .T. }, ; //X3_DESCSPA
	{ 'Contract model'														 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('123')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'1'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ '1=Pre-Contrato;2=Contrato;3=Automatico'								 , .F. }, ; //X3_CBOX
	{ '1=Contrato previo;2=Contrato;3=Automático'							 , .T. }, ; //X3_CBOXSPA
	{ '1=Pre-Contract;2=Contract;3=Automatic'								 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '66'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_MODBAS'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Modelo Base'															 , .F. }, ; //X3_TITULO
	{ 'Modelo base'															 , .T. }, ; //X3_TITSPA
	{ 'Base Model'															  , .T. }, ; //X3_TITENG
	{ 'Modelo base p/ contrato'												 , .F. }, ; //X3_DESCRIC
	{ 'Modelo base p/ contrato'												  , .T. }, ; //X3_DESCSPA
	{ 'Base model for contract'												 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ "Vazio().Or.ExistCpo('NJX')"											 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '67'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_STSASS'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Sts. Assinat'														 , .F. }, ; //X3_TITULO
	{ 'Est. Firma'															 , .T. }, ; //X3_TITSPA
	{ 'Sign St'																  , .T. }, ; //X3_TITENG
	{ 'Status Assinatura do Cont'											 , .F. }, ; //X3_DESCRIC
	{ 'Estatus firma del Contrat'											  , .T. }, ; //X3_DESCSPA
	{ 'Contract Signature Status'											 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('AF')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'A'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ 'A=Aberto;F=Finalizado'												 , .F. }, ; //X3_CBOX
	{ 'A=Pendiente;F=Finalizado'											 , .T. }, ; //X3_CBOXSPA
	{ 'P=Pending;C=Closed'													 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '68'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_STSFIS'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Sts. Fiscal'															 , .F. }, ; //X3_TITULO
	{ 'Est. Fiscal'															 , .T. }, ; //X3_TITSPA
	{ 'Fiscal Stat'															  , .T. }, ; //X3_TITENG
	{ 'Status Fiscal do Contrato'											 , .F. }, ; //X3_DESCRIC
	{ 'Estatus fiscal del Contr.'											  , .T. }, ; //X3_DESCSPA
	{ 'Contract Fiscal Status'												 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('AF')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'A'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ 'A=Aberto;F=Finalizado'												 , .F. }, ; //X3_CBOX
	{ 'A=Abierto;F=Finalizado'												 , .T. }, ; //X3_CBOXSPA
	{ 'A=Open;F=Finalized'													 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '69'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_STSFIN'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Sts. Financ'															 , .F. }, ; //X3_TITULO
	{ 'Sts. Financ'															 , .T. }, ; //X3_TITSPA
	{ 'Fin Status'															  , .T. }, ; //X3_TITENG
	{ 'Status Financeiro do Cntr'											 , .F. }, ; //X3_DESCRIC
	{ 'Estatus financiero Cntr'												  , .T. }, ; //X3_DESCSPA
	{ 'Cntr Financial Status'												 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('AF')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'A'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ 'A=Aberto;F=Finalizado'												 , .F. }, ; //X3_CBOX
	{ 'A=Pendiente;F=Finalizado'											 , .T. }, ; //X3_CBOXSPA
	{ 'P=Pending;C=Closed'													 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '70'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_STSEST'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Sts. Estoq.'															 , .F. }, ; //X3_TITULO
	{ 'Est. Stock'															 , .T. }, ; //X3_TITSPA
	{ 'Stock St'															  , .T. }, ; //X3_TITENG
	{ 'Status Estoque do Contrat'											 , .F. }, ; //X3_DESCRIC
	{ 'Estatus Stock del Contrat'											  , .T. }, ; //X3_DESCSPA
	{ 'Contract Signature Status'											 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('AF')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'A'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ 'A=Aberto;F=Finalizado'												 , .F. }, ; //X3_CBOX
	{ 'A=Pendiente;F=Finalizado'											 , .T. }, ; //X3_CBOXSPA
	{ 'P=Pending;C=Closed'													 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '71'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_STATUS'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Status Ctr.'															 , .F. }, ; //X3_TITULO
	{ 'Estatus Ctr.'														 , .T. }, ; //X3_TITSPA
	{ 'Cont. Status'														  , .T. }, ; //X3_TITENG
	{ 'Status do Contrato'													 , .F. }, ; //X3_DESCRIC
	{ 'Estatus del contrato'												  , .T. }, ; //X3_DESCSPA
	{ 'Contract Status'														 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('PAIFE')"													 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'P'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ 'P=Previsto;A=Aberto;I=Iniciado;E=Cancelado;F=Finalizado'				 , .F. }, ; //X3_CBOX
	{ 'P=Previsto;A=Abierto;I=Iniciado;E=Anulado;F=Finalizado'				 , .T. }, ; //X3_CBOXSPA
	{ 'P=Estimated;A=Open;I=Started;E=Canceled;F=Finalized'					 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '72'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_CODTSE'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Tab.Servico'															 , .F. }, ; //X3_TITULO
	{ 'Tab.Servicio'														 , .T. }, ; //X3_TITSPA
	{ 'Ser Table'															  , .T. }, ; //X3_TITENG
	{ 'Codigo Tabela de Servico'											 , .F. }, ; //X3_DESCRIC
	{ 'Código tabla de servicio'											  , .T. }, ; //X3_DESCSPA
	{ 'Service Table Code'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Vazio().Or.ExistCpo('NKP',M->NJR_CODTSE)"							 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NKP'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '3'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '73'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_DESTSE'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 40																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Desc.Tab.Srv'														 , .F. }, ; //X3_TITULO
	{ 'Desc.Tab.Srv'														 , .T. }, ; //X3_TITSPA
	{ 'Serv Tab Des'														  , .T. }, ; //X3_TITENG
	{ 'Descr. Tabela de Serviços'											 , .F. }, ; //X3_DESCRIC
	{ 'Descr. Tabla de servicios'											  , .T. }, ; //X3_DESCSPA
	{ 'Services Table Descr'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "IF(!INCLUI,POSICIONE('NKP',1,XFILIAL('NKP')+NJR->NJR_CODTSE,'NKP_DESTSE'),' ')" , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "POSICIONE('NKP',1,XFILIAL('NKP')+NJR->NJR_CODTSE,'NKP_DESTSE')"		 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '3'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '74'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_MODAL'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Modalidade'															 , .F. }, ; //X3_TITULO
	{ 'Modalidad'															 , .T. }, ; //X3_TITSPA
	{ 'Modality'															  , .T. }, ; //X3_TITENG
	{ 'Modalidade do Contrato'												 , .F. }, ; //X3_DESCRIC
	{ 'Modalidad del contrato'												  , .T. }, ; //X3_DESCSPA
	{ 'Contract Modality'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NK5').Or.Vazio()"											 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NK5'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '3'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '75'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_DESMOD'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 25																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Descr. Modal'														 , .F. }, ; //X3_TITULO
	{ 'Descr. Modal'														 , .T. }, ; //X3_TITSPA
	{ 'Modal Descr'															  , .T. }, ; //X3_TITENG
	{ 'Descr. Modalidade Contra'											 , .F. }, ; //X3_DESCRIC
	{ 'Descr. Modalidad Contra'												  , .T. }, ; //X3_DESCSPA
	{ 'Contract Modality Descr'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "IF(!INCLUI,POSICIONE('NK5',1,XFILIAL('NK5')+NJR->NJR_MODAL,'NK5_DESMOD'),' ')" , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '3'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJR'																	 , .F. }, ; //X3_ARQUIVO
	{ '76'																	 , .F. }, ; //X3_ORDEM
	{ 'NJR_INSCPO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 40																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Insc.Campo'															 , .F. }, ; //X3_TITULO
	{ 'Insc.Campo'															 , .T. }, ; //X3_TITSPA
	{ 'Field Reg'															  , .T. }, ; //X3_TITENG
	{ 'Inscrição de Campo'													 , .F. }, ; //X3_DESCRIC
	{ 'Inscripción de campo'												  , .T. }, ; //X3_DESCSPA
	{ 'Field Registration'													 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '3'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NJY
//
aAdd( aSX3, { ;
	{ 'NJY'																	 , .F. }, ; //X3_ARQUIVO
	{ '01'																	 , .F. }, ; //X3_ORDEM
	{ 'NJY_FILIAL'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Filial'																 , .F. }, ; //X3_TITULO
	{ 'Sucursal'															 , .T. }, ; //X3_TITSPA
	{ 'Branch'																  , .T. }, ; //X3_TITENG
	{ 'Filial'																 , .F. }, ; //X3_DESCRIC
	{ 'Sucursal'															  , .T. }, ; //X3_DESCSPA
	{ 'Branch'																 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '033'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJY'																	 , .F. }, ; //X3_ARQUIVO
	{ '02'																	 , .F. }, ; //X3_ORDEM
	{ 'NJY_CODMOD'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Código'																 , .F. }, ; //X3_TITULO
	{ 'Codigo'																 , .T. }, ; //X3_TITSPA
	{ 'Code'																  , .T. }, ; //X3_TITENG
	{ 'Código do Modelo'													 , .F. }, ; //X3_DESCRIC
	{ 'Codigo del modelo'													  , .T. }, ; //X3_DESCSPA
	{ 'Model Code'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistChav('NJY',M->NJY_CODMOD)"										 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "GetSXENum('NJY','NJY_CODMOD')"										 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJY'																	 , .F. }, ; //X3_ARQUIVO
	{ '03'																	 , .F. }, ; //X3_ORDEM
	{ 'NJY_TIPO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Tipo'																 , .F. }, ; //X3_TITULO
	{ 'Tipo'																 , .T. }, ; //X3_TITSPA
	{ 'Type'																  , .T. }, ; //X3_TITENG
	{ 'Tipo do Contrato'													 , .F. }, ; //X3_DESCRIC
	{ 'Tipo de contrato'													  , .T. }, ; //X3_DESCSPA
	{ 'Contract Type'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJY'																	 , .F. }, ; //X3_ARQUIVO
	{ '04'																	 , .F. }, ; //X3_ORDEM
	{ 'NJY_CODENT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cód. Ent.'															 , .F. }, ; //X3_TITULO
	{ 'Cod. Ent.'															 , .T. }, ; //X3_TITSPA
	{ 'Ent. Code'															  , .T. }, ; //X3_TITENG
	{ 'Código Entidade'														 , .F. }, ; //X3_DESCRIC
	{ 'Codigo entidad'														  , .T. }, ; //X3_DESCSPA
	{ 'Entity Code'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJY'																	 , .F. }, ; //X3_ARQUIVO
	{ '05'																	 , .F. }, ; //X3_ORDEM
	{ 'NJY_LOJENT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Loja Ent.'															 , .F. }, ; //X3_TITULO
	{ 'Tda. Ent.'															 , .T. }, ; //X3_TITSPA
	{ 'Entity Store'														  , .T. }, ; //X3_TITENG
	{ 'Loja Entidade'														 , .F. }, ; //X3_DESCRIC
	{ 'Tda. Entidad'														  , .T. }, ; //X3_DESCSPA
	{ 'Entity Store'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJY'																	 , .F. }, ; //X3_ARQUIVO
	{ '06'																	 , .F. }, ; //X3_ORDEM
	{ 'NJY_CODSAF'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 15																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cód. Safra'															 , .F. }, ; //X3_TITULO
	{ 'Cod. Cosecha'														 , .T. }, ; //X3_TITSPA
	{ 'Crop Code'															  , .T. }, ; //X3_TITENG
	{ 'Código da Safra'														 , .F. }, ; //X3_DESCRIC
	{ 'Codigo de cosecha'													  , .T. }, ; //X3_DESCSPA
	{ 'Crop Code'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NJU')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NJU'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJY'																	 , .F. }, ; //X3_ARQUIVO
	{ '07'																	 , .F. }, ; //X3_ORDEM
	{ 'NJY_CODPRO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 15																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cód. Prod.'															 , .F. }, ; //X3_TITULO
	{ 'Cod. Prod.'															 , .T. }, ; //X3_TITSPA
	{ 'Prod. Code'															  , .T. }, ; //X3_TITENG
	{ 'Código do Produto'													 , .F. }, ; //X3_DESCRIC
	{ 'Codigo del producto'													  , .T. }, ; //X3_DESCSPA
	{ 'Product Code'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '030'																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NJZ
//
aAdd( aSX3, { ;
	{ 'NJZ'																	 , .F. }, ; //X3_ARQUIVO
	{ '01'																	 , .F. }, ; //X3_ORDEM
	{ 'NJZ_FILIAL'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Filial'																 , .F. }, ; //X3_TITULO
	{ 'Sucursal'															 , .T. }, ; //X3_TITSPA
	{ 'Branch'																  , .T. }, ; //X3_TITENG
	{ 'Filial'																 , .F. }, ; //X3_DESCRIC
	{ 'Sucursal'															  , .T. }, ; //X3_DESCSPA
	{ 'Branch'																 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '033'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJZ'																	 , .F. }, ; //X3_ARQUIVO
	{ '02'																	 , .F. }, ; //X3_ORDEM
	{ 'NJZ_CODTAB'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cód. Tabela'															 , .F. }, ; //X3_TITULO
	{ 'Cod. Tabla'															 , .T. }, ; //X3_TITSPA
	{ 'Table Code'															  , .T. }, ; //X3_TITENG
	{ 'Código da Tabela'													 , .F. }, ; //X3_DESCRIC
	{ 'Cod. Tabla'															  , .T. }, ; //X3_DESCSPA
	{ 'Table Code'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NNI')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NNI'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJZ'																	 , .F. }, ; //X3_ARQUIVO
	{ '03'																	 , .F. }, ; //X3_ORDEM
	{ 'NJZ_CODDEL'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cd.Ds.Ln.'															 , .F. }, ; //X3_TITULO
	{ 'Cod.Des.Lin.'														 , .T. }, ; //X3_TITSPA
	{ 'Line Disc.Cd'														  , .T. }, ; //X3_TITENG
	{ 'Código Desconto da Linha'											 , .F. }, ; //X3_DESCRIC
	{ 'Cod. Desc. Linea'													  , .T. }, ; //X3_DESCSPA
	{ 'Line Discount Code'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NNH')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NNH'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJZ'																	 , .F. }, ; //X3_ARQUIVO
	{ '04'																	 , .F. }, ; //X3_ORDEM
	{ 'NJZ_ITEML'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'It.Ds.Ln.'															 , .F. }, ; //X3_TITULO
	{ 'It.Des.Lin.'															 , .T. }, ; //X3_TITSPA
	{ 'LineDiscItem'														  , .T. }, ; //X3_TITENG
	{ 'Item do Desconto da Linha'											 , .F. }, ; //X3_DESCRIC
	{ 'Item Desc. Linea'													  , .T. }, ; //X3_DESCSPA
	{ 'Line Discount Item'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJZ'																	 , .F. }, ; //X3_ARQUIVO
	{ '05'																	 , .F. }, ; //X3_ORDEM
	{ 'NJZ_CODDEC'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cd.Ds.Cl.'															 , .F. }, ; //X3_TITULO
	{ 'Cod.Des.Col.'														 , .T. }, ; //X3_TITSPA
	{ 'Row Disc. Cd'														  , .T. }, ; //X3_TITENG
	{ 'Código Desconto da Coluna'											 , .F. }, ; //X3_DESCRIC
	{ 'Cod. Desc. Col.'														  , .T. }, ; //X3_DESCSPA
	{ 'Row Discount Code'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NNH')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NNH'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJZ'																	 , .F. }, ; //X3_ARQUIVO
	{ '06'																	 , .F. }, ; //X3_ORDEM
	{ 'NJZ_ITEMC'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'It.Ds.Cl.'															 , .F. }, ; //X3_TITULO
	{ 'It.Des.Col.'															 , .T. }, ; //X3_TITSPA
	{ 'RowDisc.Item'														  , .T. }, ; //X3_TITENG
	{ 'Item Desconto da Coluna'												 , .F. }, ; //X3_DESCRIC
	{ 'Item Desc Columna'													  , .T. }, ; //X3_DESCSPA
	{ 'Row Discount Item'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NJZ'																	 , .F. }, ; //X3_ARQUIVO
	{ '07'																	 , .F. }, ; //X3_ORDEM
	{ 'NJZ_VALOR'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Valor'																 , .F. }, ; //X3_TITULO
	{ 'Valor'																 , .T. }, ; //X3_TITSPA
	{ 'Value'																  , .T. }, ; //X3_TITENG
	{ 'Valor da Matriz'														 , .F. }, ; //X3_DESCRIC
	{ 'Valor matriz'														  , .T. }, ; //X3_DESCSPA
	{ 'Matrix Value'														 , .T. }, ; //X3_DESCENG
	{ '@E 999'																 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NK0
//
aAdd( aSX3, { ;
	{ 'NK0'																	 , .F. }, ; //X3_ARQUIVO
	{ '01'																	 , .F. }, ; //X3_ORDEM
	{ 'NK0_FILIAL'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Filial'																 , .F. }, ; //X3_TITULO
	{ 'Sucursal'															 , .T. }, ; //X3_TITSPA
	{ 'Branch'																  , .T. }, ; //X3_TITENG
	{ 'Filial'																 , .F. }, ; //X3_DESCRIC
	{ 'Sucursal'															  , .T. }, ; //X3_DESCSPA
	{ 'Branch'																 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '033'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK0'																	 , .F. }, ; //X3_ARQUIVO
	{ '02'																	 , .F. }, ; //X3_ORDEM
	{ 'NK0_INDICE'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Código'																 , .F. }, ; //X3_TITULO
	{ 'Codigo'																 , .T. }, ; //X3_TITSPA
	{ 'Code'																  , .T. }, ; //X3_TITENG
	{ 'Código do Índice'													 , .F. }, ; //X3_DESCRIC
	{ 'Codigo del indice'													  , .T. }, ; //X3_DESCSPA
	{ 'Index Code'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistChav('NK0',M->NK0_INDICE)"										 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "GetSXENum('NK0','NK0_INDICE')"										 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK0'																	 , .F. }, ; //X3_ARQUIVO
	{ '03'																	 , .F. }, ; //X3_ORDEM
	{ 'NK0_DESCRI'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 40																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Descrição'															 , .F. }, ; //X3_TITULO
	{ 'Descripcion'															 , .T. }, ; //X3_TITSPA
	{ 'Description'															  , .T. }, ; //X3_TITENG
	{ 'Descrição do Índice'													 , .F. }, ; //X3_DESCRIC
	{ 'Descripcion indice'													  , .T. }, ; //X3_DESCSPA
	{ 'Indice Description'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK0'																	 , .F. }, ; //X3_ARQUIVO
	{ '04'																	 , .F. }, ; //X3_ORDEM
	{ 'NK0_UM1PRO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Unid. Med.'															 , .F. }, ; //X3_TITULO
	{ 'Unid. Med.'															 , .T. }, ; //X3_TITSPA
	{ 'Meas. Unit'															  , .T. }, ; //X3_TITENG
	{ 'Unidade de Medida'													 , .F. }, ; //X3_DESCRIC
	{ 'Unidad de medida'													  , .T. }, ; //X3_DESCSPA
	{ 'Measurement Unit'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('SAH')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'SAH'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK0'																	 , .F. }, ; //X3_ARQUIVO
	{ '05'																	 , .F. }, ; //X3_ORDEM
	{ 'NK0_MOEDA'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Moeda'																 , .F. }, ; //X3_TITULO
	{ 'Moneda'																 , .T. }, ; //X3_TITSPA
	{ 'Currency'															  , .T. }, ; //X3_TITENG
	{ 'Código da Moeda'														 , .F. }, ; //X3_DESCRIC
	{ 'Codigo de la moneda'													  , .T. }, ; //X3_DESCSPA
	{ 'Currency Code'														 , .T. }, ; //X3_DESCENG
	{ '99'																	 , .F. }, ; //X3_PICTURE
	{ 'OGX010Moed(M->NK0_MOEDA)'											 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ '1'																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK0'																	 , .F. }, ; //X3_ARQUIVO
	{ '06'																	 , .F. }, ; //X3_ORDEM
	{ 'NK0_TPCOTA'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'TP. Índice'															 , .F. }, ; //X3_TITULO
	{ 'TP. Indice'															 , .T. }, ; //X3_TITSPA
	{ 'TP. Index'															  , .T. }, ; //X3_TITENG
	{ 'TP. Índice'															 , .F. }, ; //X3_DESCRIC
	{ 'TP. Indice'															  , .T. }, ; //X3_DESCSPA
	{ 'Index Tp'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('D/A')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ 'D=Diario;A=Mais Atual'												 , .F. }, ; //X3_CBOX
	{ 'D=Diario;A=Mas actual'												 , .T. }, ; //X3_CBOXSPA
	{ 'D=Daily;A=Current'													 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NK1
//
aAdd( aSX3, { ;
	{ 'NK1'																	 , .F. }, ; //X3_ARQUIVO
	{ '01'																	 , .F. }, ; //X3_ORDEM
	{ 'NK1_FILIAL'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Filial'																 , .F. }, ; //X3_TITULO
	{ 'Sucursal'															 , .T. }, ; //X3_TITSPA
	{ 'Branch'																  , .T. }, ; //X3_TITENG
	{ 'Filial'																 , .F. }, ; //X3_DESCRIC
	{ 'Sucursal'															  , .T. }, ; //X3_DESCSPA
	{ 'Branch'																 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '033'																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK1'																	 , .F. }, ; //X3_ARQUIVO
	{ '02'																	 , .F. }, ; //X3_ORDEM
	{ 'NK1_DATA'															 , .F. }, ; //X3_CAMPO
	{ 'D'																	 , .F. }, ; //X3_TIPO
	{ 8																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Data'																 , .F. }, ; //X3_TITULO
	{ 'Fecha'																 , .T. }, ; //X3_TITSPA
	{ 'Date'																  , .T. }, ; //X3_TITENG
	{ 'Data da Medição'														 , .F. }, ; //X3_DESCRIC
	{ 'Fecha de la medicion'												  , .T. }, ; //X3_DESCSPA
	{ 'Measurement Date'													 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ 'dDataBase'															 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK1'																	 , .F. }, ; //X3_ARQUIVO
	{ '03'																	 , .F. }, ; //X3_ORDEM
	{ 'NK1_INDICE'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Índice'																 , .F. }, ; //X3_TITULO
	{ 'Indice'																 , .T. }, ; //X3_TITSPA
	{ 'Index'																  , .T. }, ; //X3_TITENG
	{ 'Código do Índice'													 , .F. }, ; //X3_DESCRIC
	{ 'Codigo del indice'													  , .T. }, ; //X3_DESCSPA
	{ 'Index Code'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistChav('NK1',DTOS(M->NK1_DATA)+M->NK1_INDICE)"					 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NK0'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK1'																	 , .F. }, ; //X3_ARQUIVO
	{ '04'																	 , .F. }, ; //X3_ORDEM
	{ 'NK1_VALOR'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 14																	 , .F. }, ; //X3_TAMANHO
	{ 6																		 , .F. }, ; //X3_DECIMAL
	{ 'Valor'																 , .F. }, ; //X3_TITULO
	{ 'Valor'																 , .T. }, ; //X3_TITSPA
	{ 'Value'																  , .T. }, ; //X3_TITENG
	{ 'Valor do Mercado'													 , .F. }, ; //X3_DESCRIC
	{ 'Valor del mercado'													  , .T. }, ; //X3_DESCSPA
	{ 'Market Value'														 , .T. }, ; //X3_DESCENG
	{ '@E 9,999,999.999999'													 , .F. }, ; //X3_PICTURE
	{ 'Positivo()'															 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NK2
//
aAdd( aSX3, { ;
	{ 'NK2'																	 , .F. }, ; //X3_ARQUIVO
	{ '01'																	 , .F. }, ; //X3_ORDEM
	{ 'NK2_FILIAL'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Filial'																 , .F. }, ; //X3_TITULO
	{ 'Sucursal'															 , .T. }, ; //X3_TITSPA
	{ 'Branch'																  , .T. }, ; //X3_TITENG
	{ 'Filial do Sistema'													 , .F. }, ; //X3_DESCRIC
	{ 'Sucursal del sistema'												  , .T. }, ; //X3_DESCSPA
	{ 'System Branch'														 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '033'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK2'																	 , .F. }, ; //X3_ARQUIVO
	{ '02'																	 , .F. }, ; //X3_ORDEM
	{ 'NK2_CODIGO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Ordem Trans.'														 , .F. }, ; //X3_TITULO
	{ 'Orden Trans.'														 , .T. }, ; //X3_TITSPA
	{ 'Traf Order'															  , .T. }, ; //X3_TITENG
	{ 'Ordem de Transito'													 , .F. }, ; //X3_DESCRIC
	{ 'Orden de transito'													  , .T. }, ; //X3_DESCSPA
	{ 'Trafic Order'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "GETSXENUM('NK2','NK2_CODIGO')"										 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK2'																	 , .F. }, ; //X3_ARQUIVO
	{ '03'																	 , .F. }, ; //X3_ORDEM
	{ 'NK2_CODCTR'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Contrato'															 , .F. }, ; //X3_TITULO
	{ 'Contrato'															 , .T. }, ; //X3_TITSPA
	{ 'Contract'															  , .T. }, ; //X3_TITENG
	{ 'Contrato'															 , .F. }, ; //X3_DESCRIC
	{ 'Contrato'															  , .T. }, ; //X3_DESCSPA
	{ 'Contract'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NJR',M->NK2_CODCTR).Or.Vazio()"							 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NJR'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK2'																	 , .F. }, ; //X3_ARQUIVO
	{ '04'																	 , .F. }, ; //X3_ORDEM
	{ 'NK2_DATINC'															 , .F. }, ; //X3_CAMPO
	{ 'D'																	 , .F. }, ; //X3_TIPO
	{ 8																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Dat.Inclusao'														 , .F. }, ; //X3_TITULO
	{ 'Fch. Inclus.'														 , .T. }, ; //X3_TITSPA
	{ 'Add Date'															  , .T. }, ; //X3_TITENG
	{ 'Data de Inclusao'													 , .F. }, ; //X3_DESCRIC
	{ 'Fecha de inclusion'													  , .T. }, ; //X3_DESCSPA
	{ 'Addition Date'														 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ 'dDataBase'															 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(159) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK2'																	 , .F. }, ; //X3_ARQUIVO
	{ '05'																	 , .F. }, ; //X3_ORDEM
	{ 'NK2_STATUS'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Status'																 , .F. }, ; //X3_TITULO
	{ 'Estatus'																 , .T. }, ; //X3_TITSPA
	{ 'Status'																  , .T. }, ; //X3_TITENG
	{ 'Status'																 , .F. }, ; //X3_DESCRIC
	{ 'Estatus'																  , .T. }, ; //X3_DESCSPA
	{ 'Status'																 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'1'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ '1=Ordem de Transito; 2=NFT Emitida; 3=Romaneio Vinculado; 4= NFT Estornada; 5=Ordem Cancelada' , .F. }, ; //X3_CBOX
	{ '1=Orden de tránsito; 2=FactT Emitida; 3=Lista Embarque Vinculado; 4= FactT Revertida; 5=Orden Anulada' , .T. }, ; //X3_CBOXSPA
	{ '1=Transit Order; 2=NFT Issued; 3=Packing List Attached; 4= NFT Reversed; 5=Order Canceled' , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK2'																	 , .F. }, ; //X3_ARQUIVO
	{ '06'																	 , .F. }, ; //X3_ORDEM
	{ 'NK2_CODSAF'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 15																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cod. Safra'															 , .F. }, ; //X3_TITULO
	{ 'Cod. Cosecha'														 , .T. }, ; //X3_TITSPA
	{ 'Crop Code'															  , .T. }, ; //X3_TITENG
	{ 'Cod. Safra'															 , .F. }, ; //X3_DESCRIC
	{ 'Cod. Cosecha'														  , .T. }, ; //X3_DESCSPA
	{ 'Crop Code'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCPO('NJU',M->NK2_CODSAF)"										 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NJU'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(159) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK2'																	 , .F. }, ; //X3_ARQUIVO
	{ '07'																	 , .F. }, ; //X3_ORDEM
	{ 'NK2_CODENT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cod.Entidade'														 , .F. }, ; //X3_TITULO
	{ 'Cod.Entidad'															 , .T. }, ; //X3_TITSPA
	{ 'Entity Code'															  , .T. }, ; //X3_TITENG
	{ 'Codigo da Entidade'													 , .F. }, ; //X3_DESCRIC
	{ 'Codigo de la entidad'												  , .T. }, ; //X3_DESCSPA
	{ 'Entity Code'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NJ0',M->NK2_CODENT)"										 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NJ0'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(159) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK2'																	 , .F. }, ; //X3_ARQUIVO
	{ '08'																	 , .F. }, ; //X3_ORDEM
	{ 'NK2_LOJENT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Lj. Entidade'														 , .F. }, ; //X3_TITULO
	{ 'Tda. Entidad'														 , .T. }, ; //X3_TITSPA
	{ 'Entity Store'														  , .T. }, ; //X3_TITENG
	{ 'Loja da Entidade'													 , .F. }, ; //X3_DESCRIC
	{ 'Tienda de la entidad'												  , .T. }, ; //X3_DESCSPA
	{ 'Entity Store'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NJ0',M->NK2_CODENT+M->NK2_LOJENT)"							 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NJ0'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(159) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK2'																	 , .F. }, ; //X3_ARQUIVO
	{ '09'																	 , .F. }, ; //X3_ORDEM
	{ 'NK2_NOMENT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 40																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Nome Entidad'														 , .F. }, ; //X3_TITULO
	{ 'Nomb Entidad'														 , .T. }, ; //X3_TITSPA
	{ 'Entity Name'															  , .T. }, ; //X3_TITENG
	{ 'Nome da Entidade'													 , .F. }, ; //X3_DESCRIC
	{ 'Nombre de la entidad'												  , .T. }, ; //X3_DESCSPA
	{ 'Entity Name'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK2'																	 , .F. }, ; //X3_ARQUIVO
	{ '10'																	 , .F. }, ; //X3_ORDEM
	{ 'NK2_PLACA'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 8																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Placa'																 , .F. }, ; //X3_TITULO
	{ 'Matricula'															 , .T. }, ; //X3_TITSPA
	{ 'Plate'																  , .T. }, ; //X3_TITENG
	{ 'Placa do Veiculo'													 , .F. }, ; //X3_DESCRIC
	{ 'Matricula del vehiculo'												  , .T. }, ; //X3_DESCSPA
	{ 'Vehicle Plate'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('DA3',M->NK2_PLACA,3)"										 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'DA302'																 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(159) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK2'																	 , .F. }, ; //X3_ARQUIVO
	{ '11'																	 , .F. }, ; //X3_ORDEM
	{ 'NK2_CODMOT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cod. Motoris'														 , .F. }, ; //X3_TITULO
	{ 'Cod. Cond.'															 , .T. }, ; //X3_TITSPA
	{ 'Driver Code'															  , .T. }, ; //X3_TITENG
	{ 'Codigo do Motorista'													 , .F. }, ; //X3_DESCRIC
	{ 'Codigo del conductor'												  , .T. }, ; //X3_DESCSPA
	{ 'Driver Code'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Vazio().Or.ExistCpo('DA4',M->NK2_CODMOT)"							 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'DA4'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK2'																	 , .F. }, ; //X3_ARQUIVO
	{ '12'																	 , .F. }, ; //X3_ORDEM
	{ 'NK2_NOMMOT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 40																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Nome Motoris'														 , .F. }, ; //X3_TITULO
	{ 'Nomb Cond.'															 , .T. }, ; //X3_TITSPA
	{ 'Driver Name'															  , .T. }, ; //X3_TITENG
	{ 'Nome do Motorista'													 , .F. }, ; //X3_DESCRIC
	{ 'Nombre del conductor'												  , .T. }, ; //X3_DESCSPA
	{ 'Driver Name'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK2'																	 , .F. }, ; //X3_ARQUIVO
	{ '13'																	 , .F. }, ; //X3_ORDEM
	{ 'NK2_CODTRA'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cod. Transp.'														 , .F. }, ; //X3_TITULO
	{ 'Cod. Transp.'														 , .T. }, ; //X3_TITSPA
	{ 'Carrier Code'														  , .T. }, ; //X3_TITENG
	{ 'Codigo do Transportador'												 , .F. }, ; //X3_DESCRIC
	{ 'Codigo transportador'												  , .T. }, ; //X3_DESCSPA
	{ 'Carrier Code'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('SA4',M->NK2_CODTRA)"										 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'SA4'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK2'																	 , .F. }, ; //X3_ARQUIVO
	{ '14'																	 , .F. }, ; //X3_ORDEM
	{ 'NK2_NOMTRA'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 40																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Nome Transp.'														 , .F. }, ; //X3_TITULO
	{ 'Nomb Transp.'														 , .T. }, ; //X3_TITSPA
	{ 'Carrier Name'														  , .T. }, ; //X3_TITENG
	{ 'Nome Transportador'													 , .F. }, ; //X3_DESCRIC
	{ 'Nombre transportador'												  , .T. }, ; //X3_DESCSPA
	{ 'Carrier Name'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK2'																	 , .F. }, ; //X3_ARQUIVO
	{ '15'																	 , .F. }, ; //X3_ORDEM
	{ 'NK2_OBS'																 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 200																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Observacao'															 , .F. }, ; //X3_TITULO
	{ 'Observacion'															 , .T. }, ; //X3_TITSPA
	{ 'Note'																  , .T. }, ; //X3_TITENG
	{ 'Observacao'															 , .F. }, ; //X3_DESCRIC
	{ 'Observacion'															  , .T. }, ; //X3_DESCSPA
	{ 'Note'																 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK2'																	 , .F. }, ; //X3_ARQUIVO
	{ '16'																	 , .F. }, ; //X3_ORDEM
	{ 'NK2_NUMNFT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 9																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'NF Transito'															 , .F. }, ; //X3_TITULO
	{ 'Fact Transit'														 , .T. }, ; //X3_TITSPA
	{ 'Transit Inv.'														  , .T. }, ; //X3_TITENG
	{ 'NF de Transito'														 , .F. }, ; //X3_DESCRIC
	{ 'Fact de Transito'													  , .T. }, ; //X3_DESCSPA
	{ 'Transit Invoice'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK2'																	 , .F. }, ; //X3_ARQUIVO
	{ '17'																	 , .F. }, ; //X3_ORDEM
	{ 'NK2_SERNFT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Serie NFT'															 , .F. }, ; //X3_TITULO
	{ 'Serie FactT'															 , .T. }, ; //X3_TITSPA
	{ 'Series InvT'															  , .T. }, ; //X3_TITENG
	{ 'Serie da NF de Transito'												 , .F. }, ; //X3_DESCRIC
	{ 'Serie Fact de transito'												  , .T. }, ; //X3_DESCSPA
	{ 'Transit Invoice Series'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK2'																	 , .F. }, ; //X3_ARQUIVO
	{ '18'																	 , .F. }, ; //X3_ORDEM
	{ 'NK2_DATNFT'															 , .F. }, ; //X3_CAMPO
	{ 'D'																	 , .F. }, ; //X3_TIPO
	{ 8																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Data NFT'															 , .F. }, ; //X3_TITULO
	{ 'Fecha FT'															 , .T. }, ; //X3_TITSPA
	{ 'NFT Date'															  , .T. }, ; //X3_TITENG
	{ 'Data da NF de Transito'												 , .F. }, ; //X3_DESCRIC
	{ 'Fecha Fact Transito'													  , .T. }, ; //X3_DESCSPA
	{ 'Trafic NF Date'														 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK2'																	 , .F. }, ; //X3_ARQUIVO
	{ '19'																	 , .F. }, ; //X3_ORDEM
	{ 'NK2_ROMANE'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Romaneio Ent'														 , .F. }, ; //X3_TITULO
	{ 'Lis Emb Ent'															 , .T. }, ; //X3_TITSPA
	{ 'Inf. Manif.'															  , .T. }, ; //X3_TITENG
	{ 'Romaneio de Entrada'													 , .F. }, ; //X3_DESCRIC
	{ 'Lis. Emb. de Entrada'												  , .T. }, ; //X3_DESCSPA
	{ 'Inflow Manifest'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK2'																	 , .F. }, ; //X3_ARQUIVO
	{ '20'																	 , .F. }, ; //X3_ORDEM
	{ 'NK2_NUMNFE'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 9																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'NF Entrada'															 , .F. }, ; //X3_TITULO
	{ 'Fact Entrada'														 , .T. }, ; //X3_TITSPA
	{ 'Inflow Inv.'															  , .T. }, ; //X3_TITENG
	{ 'NF de Entrada'														 , .F. }, ; //X3_DESCRIC
	{ 'Fact de Entrada'														  , .T. }, ; //X3_DESCSPA
	{ 'Inflow Invoice'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '018'																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK2'																	 , .F. }, ; //X3_ARQUIVO
	{ '21'																	 , .F. }, ; //X3_ORDEM
	{ 'NK2_SERNFE'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Serie NF Ent'														 , .F. }, ; //X3_TITULO
	{ 'Serie Fac En'														 , .T. }, ; //X3_TITSPA
	{ 'Inf.Inv.Ser.'														  , .T. }, ; //X3_TITENG
	{ 'Serie da NF de Entrada'												 , .F. }, ; //X3_DESCRIC
	{ 'Serie da Fact de Entrada'											  , .T. }, ; //X3_DESCSPA
	{ 'Inflow Invoice Series'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK2'																	 , .F. }, ; //X3_ARQUIVO
	{ '22'																	 , .F. }, ; //X3_ORDEM
	{ 'NK2_NUENFT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 9																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'NF Estorno T'														 , .F. }, ; //X3_TITULO
	{ 'Fact Rev T'															 , .T. }, ; //X3_TITSPA
	{ 'T Reverse In'														  , .T. }, ; //X3_TITENG
	{ 'NF de Estorno de Transito'											 , .F. }, ; //X3_DESCRIC
	{ 'Fact  de Rev de Tránsito'											  , .T. }, ; //X3_DESCSPA
	{ 'Transit Reverse NF'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK2'																	 , .F. }, ; //X3_ARQUIVO
	{ '23'																	 , .F. }, ; //X3_ORDEM
	{ 'NK2_SEENFT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Ser. Est.NFT'														 , .F. }, ; //X3_TITULO
	{ 'Ser. Rev.FT'															 , .T. }, ; //X3_TITSPA
	{ 'Ser.Rev.TInv'														  , .T. }, ; //X3_TITENG
	{ 'Serie NF Estorno Transito'											 , .F. }, ; //X3_DESCRIC
	{ 'Serie Fact Rever Tránsito'											  , .T. }, ; //X3_DESCSPA
	{ 'Inv. Series Reverse Trans'											 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK2'																	 , .F. }, ; //X3_ARQUIVO
	{ '24'																	 , .F. }, ; //X3_ORDEM
	{ 'NK2_DTENFT'															 , .F. }, ; //X3_CAMPO
	{ 'D'																	 , .F. }, ; //X3_TIPO
	{ 8																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Dt. Est. NFT'														 , .F. }, ; //X3_TITULO
	{ 'Fch. Rev. FT'														 , .T. }, ; //X3_TITSPA
	{ 'NFT Rev Dt'															  , .T. }, ; //X3_TITENG
	{ 'Data NF Estorno Transito'											 , .F. }, ; //X3_DESCRIC
	{ 'Fecha Fact Rever Tránsito'											  , .T. }, ; //X3_DESCSPA
	{ 'Trafic Reversal NF Dt'												 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NK3
//
aAdd( aSX3, { ;
	{ 'NK3'																	 , .F. }, ; //X3_ARQUIVO
	{ '01'																	 , .F. }, ; //X3_ORDEM
	{ 'NK3_FILIAL'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Filial'																 , .F. }, ; //X3_TITULO
	{ 'Sucursal'															 , .T. }, ; //X3_TITSPA
	{ 'Branch'																  , .T. }, ; //X3_TITENG
	{ 'Filial'																 , .F. }, ; //X3_DESCRIC
	{ 'Sucursal'															  , .T. }, ; //X3_DESCSPA
	{ 'Branch'																 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '033'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK3'																	 , .F. }, ; //X3_ARQUIVO
	{ '02'																	 , .F. }, ; //X3_ORDEM
	{ 'NK3_CODIGO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Ordem trans.'														 , .F. }, ; //X3_TITULO
	{ 'Orden Tran'															 , .T. }, ; //X3_TITSPA
	{ 'Trans. Order'														  , .T. }, ; //X3_TITENG
	{ 'Ordem de trânsito'													 , .F. }, ; //X3_DESCRIC
	{ 'Orden de transito'													  , .T. }, ; //X3_DESCSPA
	{ 'Transit Order'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ 'M->NK2_CODIGO'														 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK3'																	 , .F. }, ; //X3_ARQUIVO
	{ '03'																	 , .F. }, ; //X3_ORDEM
	{ 'NK3_ITEM'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Item Ord.Tra'														 , .F. }, ; //X3_TITULO
	{ 'Item Ord.Tra'														 , .T. }, ; //X3_TITSPA
	{ 'Item Lab.Ord'														  , .T. }, ; //X3_TITENG
	{ 'Item Ordem de Trânsito'												 , .F. }, ; //X3_DESCRIC
	{ 'Item Orden Transito'													  , .T. }, ; //X3_DESCSPA
	{ 'Transit Order Item'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK3'																	 , .F. }, ; //X3_ARQUIVO
	{ '04'																	 , .F. }, ; //X3_ORDEM
	{ 'NK3_CODPRO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 15																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cod. Produto'														 , .F. }, ; //X3_TITULO
	{ 'Cod. Prod'															 , .T. }, ; //X3_TITSPA
	{ 'Product Code'														  , .T. }, ; //X3_TITENG
	{ 'Código do Produto'													 , .F. }, ; //X3_DESCRIC
	{ 'Codigo del producto'													  , .T. }, ; //X3_DESCSPA
	{ 'Product Code'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('SB1', M->NK3_CODPRO)"										 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'SB1'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(159) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '030'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK3'																	 , .F. }, ; //X3_ARQUIVO
	{ '05'																	 , .F. }, ; //X3_ORDEM
	{ 'NK3_DESPRO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 30																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Desc.Produt'															 , .F. }, ; //X3_TITULO
	{ 'Desc.Product'														 , .T. }, ; //X3_TITSPA
	{ 'Prod Desc'															  , .T. }, ; //X3_TITENG
	{ 'Descrição do Produto'												 , .F. }, ; //X3_DESCRIC
	{ 'Descripcion del producto'											  , .T. }, ; //X3_DESCSPA
	{ 'Product Description'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK3'																	 , .F. }, ; //X3_ARQUIVO
	{ '06'																	 , .F. }, ; //X3_ORDEM
	{ 'NK3_UM1PRO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Unid. Medida'														 , .F. }, ; //X3_TITULO
	{ 'Unid. Medida'														 , .T. }, ; //X3_TITSPA
	{ 'Meas. Unit'															  , .T. }, ; //X3_TITENG
	{ 'Unidade de Medida'													 , .F. }, ; //X3_DESCRIC
	{ 'Unidad de medida'													  , .T. }, ; //X3_DESCSPA
	{ 'Measurement Unit'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(159) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK3'																	 , .F. }, ; //X3_ARQUIVO
	{ '07'																	 , .F. }, ; //X3_ORDEM
	{ 'NK3_QUANT'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Quantidade'															 , .F. }, ; //X3_TITULO
	{ 'Cantidad'															 , .T. }, ; //X3_TITSPA
	{ 'Quantity'															  , .T. }, ; //X3_TITENG
	{ 'Quantidade'															 , .F. }, ; //X3_DESCRIC
	{ 'Cantidad'															  , .T. }, ; //X3_DESCSPA
	{ 'Quantity'															 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ 'Positivo()'															 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(159) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK3'																	 , .F. }, ; //X3_ARQUIVO
	{ '08'																	 , .F. }, ; //X3_ORDEM
	{ 'NK3_PRECO'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 16																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Preco Unitar'														 , .F. }, ; //X3_TITULO
	{ 'Precio Unit'															 , .T. }, ; //X3_TITSPA
	{ 'Unit Price'															  , .T. }, ; //X3_TITENG
	{ 'Preco Unitário'														 , .F. }, ; //X3_DESCRIC
	{ 'Precio Unit.'														  , .T. }, ; //X3_DESCSPA
	{ 'Unit Price'															 , .T. }, ; //X3_DESCENG
	{ '@E 9,999,999,999,999.99'												 , .F. }, ; //X3_PICTURE
	{ 'Positivo()'															 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(159) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK3'																	 , .F. }, ; //X3_ARQUIVO
	{ '09'																	 , .F. }, ; //X3_ORDEM
	{ 'NK3_TOTAL'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Val Total'															 , .F. }, ; //X3_TITULO
	{ 'Val Total'															 , .T. }, ; //X3_TITSPA
	{ 'Total Value'															  , .T. }, ; //X3_TITENG
	{ 'Valor Total'															 , .F. }, ; //X3_DESCRIC
	{ 'Valor total'															  , .T. }, ; //X3_DESCSPA
	{ 'Total Value'															 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ 'Positivo()'															 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(159) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NK4
//
aAdd( aSX3, { ;
	{ 'NK4'																	 , .F. }, ; //X3_ARQUIVO
	{ '01'																	 , .F. }, ; //X3_ORDEM
	{ 'NK4_FILIAL'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Filial'																 , .F. }, ; //X3_TITULO
	{ 'Sucursal'															 , .T. }, ; //X3_TITSPA
	{ 'Branch'																  , .T. }, ; //X3_TITENG
	{ 'Filial'																 , .F. }, ; //X3_DESCRIC
	{ 'Sucursal'															  , .T. }, ; //X3_DESCSPA
	{ 'Branch'																 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '033'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK4'																	 , .F. }, ; //X3_ARQUIVO
	{ '02'																	 , .F. }, ; //X3_ORDEM
	{ 'NK4_CODROM'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 10																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Código'																 , .F. }, ; //X3_TITULO
	{ 'Codigo'																 , .T. }, ; //X3_TITSPA
	{ 'Code'																  , .T. }, ; //X3_TITENG
	{ 'Código do Romaneio'													 , .F. }, ; //X3_DESCRIC
	{ 'Codigo lista embarque'												  , .T. }, ; //X3_DESCSPA
	{ 'Packing Slip Code'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NJJ')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NJJ'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK4'																	 , .F. }, ; //X3_ARQUIVO
	{ '03'																	 , .F. }, ; //X3_ORDEM
	{ 'NK4_SEQCLA'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Seq. Cla.'															 , .F. }, ; //X3_TITULO
	{ 'Sec. Cla.'															 , .T. }, ; //X3_TITSPA
	{ 'Classif Seq'															  , .T. }, ; //X3_TITENG
	{ 'Sequencia Classificacao'												 , .F. }, ; //X3_DESCRIC
	{ 'Secuencia Clasificacion'												  , .T. }, ; //X3_DESCSPA
	{ 'Classification Sequence'												 , .T. }, ; //X3_DESCENG
	{ '@E 999'																 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK4'																	 , .F. }, ; //X3_ARQUIVO
	{ '04'																	 , .F. }, ; //X3_ORDEM
	{ 'NK4_ITEM'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Item'																 , .F. }, ; //X3_TITULO
	{ 'Item'																 , .T. }, ; //X3_TITSPA
	{ 'Item'																  , .T. }, ; //X3_TITENG
	{ 'Item Sequencial'														 , .F. }, ; //X3_DESCRIC
	{ 'Item Secuencial'														  , .T. }, ; //X3_DESCSPA
	{ 'Sequence Item'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK4'																	 , .F. }, ; //X3_ARQUIVO
	{ '05'																	 , .F. }, ; //X3_ORDEM
	{ 'NK4_CODDES'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cod.I.T.D.'															 , .F. }, ; //X3_TITULO
	{ 'Cod.I.L.D.'															 , .T. }, ; //X3_TITSPA
	{ 'I.T.D. Code'															  , .T. }, ; //X3_TITENG
	{ 'Código do Desconto'													 , .F. }, ; //X3_DESCRIC
	{ 'Codigo del descuento'												  , .T. }, ; //X3_DESCSPA
	{ 'Discount Code'														 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NNH')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NNH'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK4'																	 , .F. }, ; //X3_ARQUIVO
	{ '06'																	 , .F. }, ; //X3_ORDEM
	{ 'NK4_DESDES'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 25																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Des.I.T.D.'															 , .F. }, ; //X3_TITULO
	{ 'Des.I.T.D.'															 , .T. }, ; //X3_TITSPA
	{ 'I.T.D. Descr'														  , .T. }, ; //X3_TITENG
	{ 'Descricao do Desconto'												 , .F. }, ; //X3_DESCRIC
	{ 'Descripcion descuento'												  , .T. }, ; //X3_DESCSPA
	{ 'Discount Description'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "IF(!INCLUI,POSICIONE('NNH',1,XFILIAL('NNH')+NK4->NK4_CODDES,'NNH_DESCRI'),' ')" , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "POSICIONE('NNH',1,XFILIAL('NNH')+NK4->NK4_CODDES,'NNH_DESCRI')"		 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK4'																	 , .F. }, ; //X3_ARQUIVO
	{ '07'																	 , .F. }, ; //X3_ORDEM
	{ 'NK4_BASDES'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 14																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Peso Base'															 , .F. }, ; //X3_TITULO
	{ 'Peso base'															 , .T. }, ; //X3_TITSPA
	{ 'Base Weight'															  , .T. }, ; //X3_TITENG
	{ 'Peso Base Classificação'												 , .F. }, ; //X3_DESCRIC
	{ 'Peso base clasificacion'												  , .T. }, ; //X3_DESCSPA
	{ 'Classification Base Weigh'											 , .T. }, ; //X3_DESCENG
	{ '@E 99,999,999,999.99'												 , .F. }, ; //X3_PICTURE
	{ 'Positivo()'															 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK4'																	 , .F. }, ; //X3_ARQUIVO
	{ '08'																	 , .F. }, ; //X3_ORDEM
	{ 'NK4_PERDES'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Resultado'															 , .F. }, ; //X3_TITULO
	{ 'Resultado'															 , .T. }, ; //X3_TITSPA
	{ 'Result'																  , .T. }, ; //X3_TITENG
	{ 'Resultado de Classificaca'											 , .F. }, ; //X3_DESCRIC
	{ 'Resultado Clasificacion'												  , .T. }, ; //X3_DESCSPA
	{ 'Classification Result'												 , .T. }, ; //X3_DESCENG
	{ '@E 999.99'															 , .F. }, ; //X3_PICTURE
	{ '(M->NK4_PERDES>=0.And.M->NK4_PERDES<=100).And.OGA250ATUG()'			 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK4'																	 , .F. }, ; //X3_ARQUIVO
	{ '09'																	 , .F. }, ; //X3_ORDEM
	{ 'NK4_READES'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ '% Desc'																 , .F. }, ; //X3_TITULO
	{ '% Desc.'																 , .T. }, ; //X3_TITSPA
	{ '% Disc'																  , .T. }, ; //X3_TITENG
	{ 'Percentual de Desconto'												 , .F. }, ; //X3_DESCRIC
	{ 'Porcentaje de Descuento'												  , .T. }, ; //X3_DESCSPA
	{ 'Discount Percentage'													 , .T. }, ; //X3_DESCENG
	{ '@E 999.99'															 , .F. }, ; //X3_PICTURE
	{ '(M->NK4_PERDES>=0.And.M->NK4_PERDES<=100)'							 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK4'																	 , .F. }, ; //X3_ARQUIVO
	{ '10'																	 , .F. }, ; //X3_ORDEM
	{ 'NK4_QTDDES'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qt Descontad'														 , .F. }, ; //X3_TITULO
	{ 'Ct Descontad'														 , .T. }, ; //X3_TITSPA
	{ 'Disc Qty'															  , .T. }, ; //X3_TITENG
	{ 'Quantidade Descontada'												 , .F. }, ; //X3_DESCRIC
	{ 'Cantidad  Descontada'												  , .T. }, ; //X3_DESCSPA
	{ 'Discount Quantity'													 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK4'																	 , .F. }, ; //X3_ARQUIVO
	{ '11'																	 , .F. }, ; //X3_ORDEM
	{ 'NK4_DESRES'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 40																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Des Resultad'														 , .F. }, ; //X3_TITULO
	{ 'Des Resultad'														 , .T. }, ; //X3_TITSPA
	{ 'Result Dt'															  , .T. }, ; //X3_TITENG
	{ 'Descricao Resultado'													 , .F. }, ; //X3_DESCRIC
	{ 'Descripcion Resultado'												  , .T. }, ; //X3_DESCSPA
	{ 'Result Description'													 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK4'																	 , .F. }, ; //X3_ARQUIVO
	{ '12'																	 , .F. }, ; //X3_ORDEM
	{ 'NK4_TABALT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Tabela Alt'															 , .F. }, ; //X3_TITULO
	{ 'Lista modif'															 , .T. }, ; //X3_TITSPA
	{ 'Chang Table'															  , .T. }, ; //X3_TITENG
	{ 'Tabela Alterada'														 , .F. }, ; //X3_DESCRIC
	{ 'Lista modificada'													  , .T. }, ; //X3_DESCSPA
	{ 'Changed Table'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Vazio().or.ExistCpo('NNI') .and. AGRA035GAT()"						 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NNI'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK4'																	 , .F. }, ; //X3_ARQUIVO
	{ '13'																	 , .F. }, ; //X3_ORDEM
	{ 'NK4_PROALT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 15																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Produto Alt'															 , .F. }, ; //X3_TITULO
	{ 'Producto Mod'														 , .T. }, ; //X3_TITSPA
	{ 'Chang Prod'															  , .T. }, ; //X3_TITENG
	{ 'Produto Alterado'													 , .F. }, ; //X3_DESCRIC
	{ 'Producto  Modificado'												  , .T. }, ; //X3_DESCSPA
	{ 'Changed Product'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "Posicione('NNI',1,xFilial('NNI')+NK4->NK4_TABALT,'NNI_CODPRO')"		 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '030'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NK5
//
aAdd( aSX3, { ;
	{ 'NK5'																	 , .F. }, ; //X3_ARQUIVO
	{ '01'																	 , .F. }, ; //X3_ORDEM
	{ 'NK5_FILIAL'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Filial'																 , .F. }, ; //X3_TITULO
	{ 'Sucursal'															 , .T. }, ; //X3_TITSPA
	{ 'Branch'																  , .T. }, ; //X3_TITENG
	{ 'Filial'																 , .F. }, ; //X3_DESCRIC
	{ 'Sucursal'															  , .T. }, ; //X3_DESCSPA
	{ 'Branch'																 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '033'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK5'																	 , .F. }, ; //X3_ARQUIVO
	{ '02'																	 , .F. }, ; //X3_ORDEM
	{ 'NK5_CODIGO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Código'																 , .F. }, ; //X3_TITULO
	{ 'Codigo'																 , .T. }, ; //X3_TITSPA
	{ 'Code'																  , .T. }, ; //X3_TITENG
	{ 'Código Modalidade'													 , .F. }, ; //X3_DESCRIC
	{ 'Codigo modalidad'													  , .T. }, ; //X3_DESCSPA
	{ 'Modality Code'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistChav('NK5',M->NK5_CODIGO)"										 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK5'																	 , .F. }, ; //X3_ARQUIVO
	{ '03'																	 , .F. }, ; //X3_ORDEM
	{ 'NK5_DESMOD'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 25																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Modalidade'															 , .F. }, ; //X3_TITULO
	{ 'Modalidad'															 , .T. }, ; //X3_TITSPA
	{ 'Modality'															  , .T. }, ; //X3_TITENG
	{ 'Modalidade'															 , .F. }, ; //X3_DESCRIC
	{ 'Modalidad'															  , .T. }, ; //X3_DESCSPA
	{ 'Modality'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NK7
//
aAdd( aSX3, { ;
	{ 'NK7'																	 , .F. }, ; //X3_ARQUIVO
	{ '01'																	 , .F. }, ; //X3_ORDEM
	{ 'NK7_FILIAL'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Filial'																 , .F. }, ; //X3_TITULO
	{ 'Sucursal'															 , .T. }, ; //X3_TITSPA
	{ 'Branch'																  , .T. }, ; //X3_TITENG
	{ 'Filial'																 , .F. }, ; //X3_DESCRIC
	{ 'Sucursal'															  , .T. }, ; //X3_DESCSPA
	{ 'Branch'																 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '033'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK7'																	 , .F. }, ; //X3_ARQUIVO
	{ '02'																	 , .F. }, ; //X3_ORDEM
	{ 'NK7_CODCOM'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Codigo'																 , .F. }, ; //X3_TITULO
	{ 'Codigo'																 , .T. }, ; //X3_TITSPA
	{ 'Code'																  , .T. }, ; //X3_TITENG
	{ 'Código do Componente'												 , .F. }, ; //X3_DESCRIC
	{ 'Codigo del Componente'												  , .T. }, ; //X3_DESCSPA
	{ 'Component Code'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistChav('NK7',M->NK7_CODCOM)"										 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "GetSXENum('NK7','NK7_CODCOM')"										 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK7'																	 , .F. }, ; //X3_ARQUIVO
	{ '03'																	 , .F. }, ; //X3_ORDEM
	{ 'NK7_DESCRI'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 30																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Descricao'															 , .F. }, ; //X3_TITULO
	{ 'Descripcion'															 , .T. }, ; //X3_TITSPA
	{ 'Description'															  , .T. }, ; //X3_TITENG
	{ 'Descricao do Componente'												 , .F. }, ; //X3_DESCRIC
	{ 'Descripcion de Componente'											  , .T. }, ; //X3_DESCSPA
	{ 'Component Description'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK7'																	 , .F. }, ; //X3_ARQUIVO
	{ '04'																	 , .F. }, ; //X3_ORDEM
	{ 'NK7_ATIVO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Ativo?'																 , .F. }, ; //X3_TITULO
	{ '¿Activo?'															 , .T. }, ; //X3_TITSPA
	{ 'Active?'																  , .T. }, ; //X3_TITENG
	{ 'Status do Componente'												 , .F. }, ; //X3_DESCRIC
	{ 'Estatus del Componente'												  , .T. }, ; //X3_DESCSPA
	{ 'Component Status'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('S/N')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ 'S=Sim;N=Nao'															 , .F. }, ; //X3_CBOX
	{ 'S=Si;N=No'															 , .T. }, ; //X3_CBOXSPA
	{ 'Y=Yes;N=No'															 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK7'																	 , .F. }, ; //X3_ARQUIVO
	{ '05'																	 , .F. }, ; //X3_ORDEM
	{ 'NK7_APLICA'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Aplicacao'															 , .F. }, ; //X3_TITULO
	{ 'Aplicacion'															 , .T. }, ; //X3_TITSPA
	{ 'Application'															  , .T. }, ; //X3_TITENG
	{ 'Aplicacao do Componente'												 , .F. }, ; //X3_DESCRIC
	{ 'Aplicacion del Componente'											  , .T. }, ; //X3_DESCSPA
	{ 'Component Application'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('C/V/A')"													 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ 'C=Compra;V=Venda;A=Ambos'											 , .F. }, ; //X3_CBOX
	{ 'C=Compra;V=Venta;A=Ambos'											 , .T. }, ; //X3_CBOXSPA
	{ 'P=Purchase;S=Sale;B=Both'											 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK7'																	 , .F. }, ; //X3_ARQUIVO
	{ '06'																	 , .F. }, ; //X3_ORDEM
	{ 'NK7_CALCUL'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Calculo'																 , .F. }, ; //X3_TITULO
	{ 'Cálculo'																 , .T. }, ; //X3_TITSPA
	{ 'Calculation'															  , .T. }, ; //X3_TITENG
	{ 'Tipo de Calculo'														 , .F. }, ; //X3_DESCRIC
	{ 'Tipo de Calculo'														  , .T. }, ; //X3_DESCSPA
	{ 'Calculation Type'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('P/C/I')"													 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ 'P=Preco;C=Custo;I=Informativo'										 , .F. }, ; //X3_CBOX
	{ 'P=Precio;C=Costo;I=Informativo'										 , .T. }, ; //X3_CBOXSPA
	{ 'P=Price;C=Cost;I=Informative'										 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK7'																	 , .F. }, ; //X3_ARQUIVO
	{ '07'																	 , .F. }, ; //X3_ORDEM
	{ 'NK7_UTILIZ'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Utilizacao'															 , .F. }, ; //X3_TITULO
	{ 'Utilizacion'															 , .T. }, ; //X3_TITSPA
	{ 'Usage'																  , .T. }, ; //X3_TITENG
	{ 'Utilização'															 , .F. }, ; //X3_DESCRIC
	{ 'Utilizacion'															  , .T. }, ; //X3_DESCSPA
	{ 'Usage'																 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('N/M')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ 'N=Normal;M=Margem'													 , .F. }, ; //X3_CBOX
	{ 'N=Normal;M=Margen'													 , .T. }, ; //X3_CBOXSPA
	{ 'N=Normal;M=Margin'													 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK7'																	 , .F. }, ; //X3_ARQUIVO
	{ '08'																	 , .F. }, ; //X3_ORDEM
	{ 'NK7_PRCMAR'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ '%Margem'																 , .F. }, ; //X3_TITULO
	{ '%Margen'																 , .T. }, ; //X3_TITSPA
	{ '%Margin'																  , .T. }, ; //X3_TITENG
	{ 'Margem'																 , .F. }, ; //X3_DESCRIC
	{ 'Margen'																  , .T. }, ; //X3_DESCSPA
	{ 'Margin'																 , .T. }, ; //X3_DESCENG
	{ '@E 999.99'															 , .F. }, ; //X3_PICTURE
	{ 'POSITIVO()'															 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK7'																	 , .F. }, ; //X3_ARQUIVO
	{ '09'																	 , .F. }, ; //X3_ORDEM
	{ 'NK7_GERFIN'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Gera Fina?'															 , .F. }, ; //X3_TITULO
	{ 'Gera Fina?'															 , .T. }, ; //X3_TITSPA
	{ 'Gera Fina?'															  , .T. }, ; //X3_TITENG
	{ 'Gera Financeiro?'													 , .F. }, ; //X3_DESCRIC
	{ 'Gera Financeiro?'													  , .T. }, ; //X3_DESCSPA
	{ 'Gera Financeiro?'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ 'Pertence("1/2/3/4")'													 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(146) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ 'S'																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ '1=Nao;2=Compra;3=Venda;4=Ambos'										 , .F. }, ; //X3_CBOX
	{ '1=Nao;2=Compra;3=Venda;4=Ambos'										 , .T. }, ; //X3_CBOXSPA
	{ '1=Nao;2=Compra;3=Venda;4=Ambos'										 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ '"1"'																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ ''																	 , .F. }, ; //X3_IDXSRV
	{ 'N'																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ ''																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ ''																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NK8
//
aAdd( aSX3, { ;
	{ 'NK8'																	 , .F. }, ; //X3_ARQUIVO
	{ '01'																	 , .F. }, ; //X3_ORDEM
	{ 'NK8_FILIAL'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Filial'																 , .F. }, ; //X3_TITULO
	{ 'Sucursal'															 , .T. }, ; //X3_TITSPA
	{ 'Branch'																  , .T. }, ; //X3_TITENG
	{ 'Filial'																 , .F. }, ; //X3_DESCRIC
	{ 'Sucursal'															  , .T. }, ; //X3_DESCSPA
	{ 'Branch'																 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '033'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK8'																	 , .F. }, ; //X3_ARQUIVO
	{ '02'																	 , .F. }, ; //X3_ORDEM
	{ 'NK8_CODCOM'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Componente'															 , .F. }, ; //X3_TITULO
	{ 'Componente'															 , .T. }, ; //X3_TITSPA
	{ 'Component'															  , .T. }, ; //X3_TITENG
	{ 'Cód. do Componente'													 , .F. }, ; //X3_DESCRIC
	{ 'Cod. del Componente'													  , .T. }, ; //X3_DESCSPA
	{ 'Compoenent Code'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistChav('NK7',M->NK8_CODCOM)"										 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK8'																	 , .F. }, ; //X3_ARQUIVO
	{ '03'																	 , .F. }, ; //X3_ORDEM
	{ 'NK8_ITEMCO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 4																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Item'																 , .F. }, ; //X3_TITULO
	{ 'Item'																 , .T. }, ; //X3_TITSPA
	{ 'Item'																  , .T. }, ; //X3_TITENG
	{ 'Item'																 , .F. }, ; //X3_DESCRIC
	{ 'Item'																  , .T. }, ; //X3_DESCSPA
	{ 'Item'																 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK8'																	 , .F. }, ; //X3_ARQUIVO
	{ '04'																	 , .F. }, ; //X3_ORDEM
	{ 'NK8_CODIDX'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Indice'																 , .F. }, ; //X3_TITULO
	{ 'Indice'																 , .T. }, ; //X3_TITSPA
	{ 'Index'																  , .T. }, ; //X3_TITENG
	{ 'Indice'																 , .F. }, ; //X3_DESCRIC
	{ 'Indice'																  , .T. }, ; //X3_DESCSPA
	{ 'Index'																 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NK0')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NK0'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK8'																	 , .F. }, ; //X3_ARQUIVO
	{ '05'																	 , .F. }, ; //X3_ORDEM
	{ 'NK8_DESCRI'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 30																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Descricao'															 , .F. }, ; //X3_TITULO
	{ 'Descripcion'															 , .T. }, ; //X3_TITSPA
	{ 'Description'															  , .T. }, ; //X3_TITENG
	{ 'Descricao do Componente'												 , .F. }, ; //X3_DESCRIC
	{ 'Descripcion de Componente'											  , .T. }, ; //X3_DESCSPA
	{ 'Component Description'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "POSICIONE('NK0',1,XFILIAL('NK0')+NK8->NK8_CODIDX,'NK0_DESCRI')"		 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "POSICIONE('NK0',1,XFILIAL('NK0')+NK8->NK8_CODIDX,'NK0_DESCRI')"		 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK8'																	 , .F. }, ; //X3_ARQUIVO
	{ '06'																	 , .F. }, ; //X3_ORDEM
	{ 'NK8_CODPRO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 15																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Produto'																 , .F. }, ; //X3_TITULO
	{ 'Producto'															 , .T. }, ; //X3_TITSPA
	{ 'Product'																  , .T. }, ; //X3_TITENG
	{ 'Produto'																 , .F. }, ; //X3_DESCRIC
	{ 'Producto'															  , .T. }, ; //X3_DESCSPA
	{ 'Product'																 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Vazio() .or. ExistCpo('SB1', M->NK8_CODPRO)"							 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'SB1'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK8'																	 , .F. }, ; //X3_ARQUIVO
	{ '07'																	 , .F. }, ; //X3_ORDEM
	{ 'NK8_UM1PRO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Unid.Med.'															 , .F. }, ; //X3_TITULO
	{ 'Unid.Med.'															 , .T. }, ; //X3_TITSPA
	{ 'Meas Unit'															  , .T. }, ; //X3_TITENG
	{ 'Unidade de Medida'													 , .F. }, ; //X3_DESCRIC
	{ 'Unidad de Medida'													  , .T. }, ; //X3_DESCSPA
	{ 'Measure Unit'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('SAH')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'SAH'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK8'																	 , .F. }, ; //X3_ARQUIVO
	{ '08'																	 , .F. }, ; //X3_ORDEM
	{ 'NK8_MOEDA'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Moeda'																 , .F. }, ; //X3_TITULO
	{ 'Moneda'																 , .T. }, ; //X3_TITSPA
	{ 'Currency'															  , .T. }, ; //X3_TITENG
	{ 'Codigo da Moeda'														 , .F. }, ; //X3_DESCRIC
	{ 'Codigo de la Moneda'													  , .T. }, ; //X3_DESCSPA
	{ 'Currency Code'														 , .T. }, ; //X3_DESCENG
	{ '99'																	 , .F. }, ; //X3_PICTURE
	{ 'OGX010Moed(M->NK8_MOEDA)'											 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ '1'																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK8'																	 , .F. }, ; //X3_ARQUIVO
	{ '09'																	 , .F. }, ; //X3_ORDEM
	{ 'NK8_GRPPRO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 4																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Grp.Produto'															 , .F. }, ; //X3_TITULO
	{ 'Grp.Producto'														 , .T. }, ; //X3_TITSPA
	{ 'Prod Grp'															  , .T. }, ; //X3_TITENG
	{ 'Grupo de Produto'													 , .F. }, ; //X3_DESCRIC
	{ 'Grupo de Producto'													  , .T. }, ; //X3_DESCSPA
	{ 'Product Group'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "VAZIO() .OR. ExistCpo('SBM', M->NK8_GRPPRO)"							 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'SBM'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK8'																	 , .F. }, ; //X3_ARQUIVO
	{ '10'																	 , .F. }, ; //X3_ORDEM
	{ 'NK8_DIAINI'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Dia Inicial'															 , .F. }, ; //X3_TITULO
	{ 'Dia Inicial'															 , .T. }, ; //X3_TITSPA
	{ 'St Day'																  , .T. }, ; //X3_TITENG
	{ 'Dia Inicial'															 , .F. }, ; //X3_DESCRIC
	{ 'Dia Inicial'															  , .T. }, ; //X3_DESCSPA
	{ 'Start Day'															 , .T. }, ; //X3_DESCENG
	{ '@99'																	 , .F. }, ; //X3_PICTURE
	{ 'Vazio() .or. (VaL(M->NK8_DIAINI) >= 1 .and.  Val(M->NK8_DIAINI) <= 31)'	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK8'																	 , .F. }, ; //X3_ARQUIVO
	{ '11'																	 , .F. }, ; //X3_ORDEM
	{ 'NK8_MESINI'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Mes Inicial'															 , .F. }, ; //X3_TITULO
	{ 'Mes Inicial'															 , .T. }, ; //X3_TITSPA
	{ 'St Mth'																  , .T. }, ; //X3_TITENG
	{ 'Mes Inicial'															 , .F. }, ; //X3_DESCRIC
	{ 'Mes Inicial'															  , .T. }, ; //X3_DESCSPA
	{ 'Start Month'															 , .T. }, ; //X3_DESCENG
	{ '@99'																	 , .F. }, ; //X3_PICTURE
	{ 'Vazio() .or. (VAL(M->NK8_MESINI) >= 1 .and. VAL(M->NK8_MESINI)<=12)'		 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK8'																	 , .F. }, ; //X3_ARQUIVO
	{ '12'																	 , .F. }, ; //X3_ORDEM
	{ 'NK8_DIAFIM'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Dia Final'															 , .F. }, ; //X3_TITULO
	{ 'Dia Final'															 , .T. }, ; //X3_TITSPA
	{ 'End Day'																  , .T. }, ; //X3_TITENG
	{ 'Dia Final'															 , .F. }, ; //X3_DESCRIC
	{ 'Dia Final'															  , .T. }, ; //X3_DESCSPA
	{ 'End Day'																 , .T. }, ; //X3_DESCENG
	{ '@99'																	 , .F. }, ; //X3_PICTURE
	{ 'Vazio() .or. (VAL(M->NK8_DIAFIM) >= 1 .and.  Val(M->NK8_DIAFIM) <= 31)'	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK8'																	 , .F. }, ; //X3_ARQUIVO
	{ '13'																	 , .F. }, ; //X3_ORDEM
	{ 'NK8_MESFIM'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Mês Final'															 , .F. }, ; //X3_TITULO
	{ 'Mes Final'															 , .T. }, ; //X3_TITSPA
	{ 'End Mth'																  , .T. }, ; //X3_TITENG
	{ 'Mês Final'															 , .F. }, ; //X3_DESCRIC
	{ 'Mes Final'															  , .T. }, ; //X3_DESCSPA
	{ 'End Month'															 , .T. }, ; //X3_DESCENG
	{ '@99'																	 , .F. }, ; //X3_PICTURE
	{ 'Vazio() .or. (VAL(M->NK8_MESFIM) >= 1 .and. VAL(M->NK8_MESFIM) <=12)'	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK8'																	 , .F. }, ; //X3_ARQUIVO
	{ '14'																	 , .F. }, ; //X3_ORDEM
	{ 'NK8_ATIVO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Ativo?'																 , .F. }, ; //X3_TITULO
	{ '¿Activo?'															 , .T. }, ; //X3_TITSPA
	{ 'Active?'																  , .T. }, ; //X3_TITENG
	{ 'Status'																 , .F. }, ; //X3_DESCRIC
	{ 'Estatus'																  , .T. }, ; //X3_DESCSPA
	{ 'Status'																 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('S/N')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'S'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ 'S=Sim;N=Nao'															 , .F. }, ; //X3_CBOX
	{ 'S=Si;N=No'															 , .T. }, ; //X3_CBOXSPA
	{ 'Y=Yes;N=No'															 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NK9
//
aAdd( aSX3, { ;
	{ 'NK9'																	 , .F. }, ; //X3_ARQUIVO
	{ '01'																	 , .F. }, ; //X3_ORDEM
	{ 'NK9_FILIAL'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Filial'																 , .F. }, ; //X3_TITULO
	{ 'Sucursal'															 , .T. }, ; //X3_TITSPA
	{ 'Branch'																  , .T. }, ; //X3_TITENG
	{ 'Filial'																 , .F. }, ; //X3_DESCRIC
	{ 'Sucursal'															  , .T. }, ; //X3_DESCSPA
	{ 'Branch'																 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '033'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK9'																	 , .F. }, ; //X3_ARQUIVO
	{ '02'																	 , .F. }, ; //X3_ORDEM
	{ 'NK9_LOTE'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 10																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Lote'																 , .F. }, ; //X3_TITULO
	{ 'Lote'																 , .T. }, ; //X3_TITSPA
	{ 'Batch'																  , .T. }, ; //X3_TITENG
	{ 'Lote'																 , .F. }, ; //X3_DESCRIC
	{ 'Lote'																  , .T. }, ; //X3_DESCSPA
	{ 'Batch'																 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK9'																	 , .F. }, ; //X3_ARQUIVO
	{ '03'																	 , .F. }, ; //X3_ORDEM
	{ 'NK9_DATA'															 , .F. }, ; //X3_CAMPO
	{ 'D'																	 , .F. }, ; //X3_TIPO
	{ 8																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Data'																 , .F. }, ; //X3_TITULO
	{ 'Fecha'																 , .T. }, ; //X3_TITSPA
	{ 'Date'																  , .T. }, ; //X3_TITENG
	{ 'Data'																 , .F. }, ; //X3_DESCRIC
	{ 'Fecha'																  , .T. }, ; //X3_DESCSPA
	{ 'Date'																 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK9'																	 , .F. }, ; //X3_ARQUIVO
	{ '04'																	 , .F. }, ; //X3_ORDEM
	{ 'NK9_HORA'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 8																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Hora'																 , .F. }, ; //X3_TITULO
	{ 'Hora'																 , .T. }, ; //X3_TITSPA
	{ 'Time'																  , .T. }, ; //X3_TITENG
	{ 'Hora'																 , .F. }, ; //X3_DESCRIC
	{ 'Hora'																  , .T. }, ; //X3_DESCSPA
	{ 'Time'																 , .T. }, ; //X3_DESCENG
	{ '99:99'																 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK9'																	 , .F. }, ; //X3_ARQUIVO
	{ '05'																	 , .F. }, ; //X3_ORDEM
	{ 'NK9_NOMUSU'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 40																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Nome Usuario'														 , .F. }, ; //X3_TITULO
	{ 'Nomb Usuario'														 , .T. }, ; //X3_TITSPA
	{ 'User Name'															  , .T. }, ; //X3_TITENG
	{ 'Nome Usuario'														 , .F. }, ; //X3_DESCRIC
	{ 'Nombre usuario'														  , .T. }, ; //X3_DESCSPA
	{ 'User Name'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK9'																	 , .F. }, ; //X3_ARQUIVO
	{ '06'																	 , .F. }, ; //X3_ORDEM
	{ 'NK9_MSGMEM'															 , .F. }, ; //X3_CAMPO
	{ 'M'																	 , .F. }, ; //X3_TIPO
	{ 10																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Ajuda'																 , .F. }, ; //X3_TITULO
	{ 'Ayuda'																 , .T. }, ; //X3_TITSPA
	{ 'Help'																  , .T. }, ; //X3_TITENG
	{ 'Ajuda'																 , .F. }, ; //X3_DESCRIC
	{ 'Ayuda'																  , .T. }, ; //X3_DESCSPA
	{ 'Help'																 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK9'																	 , .F. }, ; //X3_ARQUIVO
	{ '07'																	 , .F. }, ; //X3_ORDEM
	{ 'NK9_MSGMEV'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 200																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Descricao'															 , .F. }, ; //X3_TITULO
	{ 'Descripción'															 , .T. }, ; //X3_TITSPA
	{ 'Description'															  , .T. }, ; //X3_TITENG
	{ 'Descricao'															 , .F. }, ; //X3_DESCRIC
	{ 'Descripción'															  , .T. }, ; //X3_DESCSPA
	{ 'Description'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ 'SubStr(NK9->NK9_MSGMEM,1,200)'										 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ 'SubStr(NK9->NK9_MSGMEM,1,200)'										 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK9'																	 , .F. }, ; //X3_ARQUIVO
	{ '08'																	 , .F. }, ; //X3_ORDEM
	{ 'NK9_TIPOMS'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Tipo Msg'															 , .F. }, ; //X3_TITULO
	{ 'Tipo Mens'															 , .T. }, ; //X3_TITSPA
	{ 'Msg Type'															  , .T. }, ; //X3_TITENG
	{ 'Tipo Msg'															 , .F. }, ; //X3_DESCRIC
	{ 'Tipo de mensaje'														  , .T. }, ; //X3_DESCSPA
	{ 'Msg Type'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ 'ExistCpo("SX5","K7"+M->NK9_TIPOMS)'									 , .F. }, ; //X3_RELACAO
	{ 'K7'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK9'																	 , .F. }, ; //X3_ARQUIVO
	{ '09'																	 , .F. }, ; //X3_ORDEM
	{ 'NK9_TABLE'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Tabela'																 , .F. }, ; //X3_TITULO
	{ 'Tabla'																 , .T. }, ; //X3_TITSPA
	{ 'Table'																  , .T. }, ; //X3_TITENG
	{ 'Tabela'																 , .F. }, ; //X3_DESCRIC
	{ 'Tabla'																  , .T. }, ; //X3_DESCSPA
	{ 'Table'																 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK9'																	 , .F. }, ; //X3_ARQUIVO
	{ '10'																	 , .F. }, ; //X3_ORDEM
	{ 'NK9_CHAVE'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 140																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Chave'																 , .F. }, ; //X3_TITULO
	{ 'Clave'																 , .T. }, ; //X3_TITSPA
	{ 'Key'																	  , .T. }, ; //X3_TITENG
	{ 'Chave'																 , .F. }, ; //X3_DESCRIC
	{ 'Clave'																  , .T. }, ; //X3_DESCSPA
	{ 'Key'																	 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK9'																	 , .F. }, ; //X3_ARQUIVO
	{ '11'																	 , .F. }, ; //X3_ORDEM
	{ 'NK9_DSTPMS'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 25																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Tipo Msg'															 , .F. }, ; //X3_TITULO
	{ 'Tipo Mens'															 , .T. }, ; //X3_TITSPA
	{ 'Msg Tp'																  , .T. }, ; //X3_TITENG
	{ 'Tipo Msg'															 , .F. }, ; //X3_DESCRIC
	{ 'Tipo de mensaje'														  , .T. }, ; //X3_DESCSPA
	{ 'Msg Type'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ 'IF(!INCLUI,POSICIONE("SX5",1,XFILIAL("SX5")+"K7"+NK9->NK9_TIPOMS,"X5_DESCRI")," ")' , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ 'POSICIONE("SX5",1,XFILIAL("SX5")+"K7"+NK9_TIPOMS,"X5_DESCRI")'		 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NK9'																	 , .F. }, ; //X3_ARQUIVO
	{ '12'																	 , .F. }, ; //X3_ORDEM
	{ 'NK9_XXX'																 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 60																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Chave'																 , .F. }, ; //X3_TITULO
	{ ''																	 , .T. }, ; //X3_TITSPA
	{ ''																	  , .T. }, ; //X3_TITENG
	{ ''																	 , .F. }, ; //X3_DESCRIC
	{ ''																	  , .T. }, ; //X3_DESCSPA
	{ ''																	 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(131) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ 'S'																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ ''																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ ''																	 , .F. }, ; //X3_POSLGT
	{ ''																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ ''																	 , .F. }, ; //X3_MODAL
	{ ''																	, .F. }} ) //X3_PYME

//
// Campos Tabela NKA
//
aAdd( aSX3, { ;
	{ 'NKA'																	 , .F. }, ; //X3_ARQUIVO
	{ '01'																	 , .F. }, ; //X3_ORDEM
	{ 'NKA_FILIAL'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Filial'																 , .F. }, ; //X3_TITULO
	{ 'Sucursal'															 , .T. }, ; //X3_TITSPA
	{ 'Branch'																  , .T. }, ; //X3_TITENG
	{ 'Filial'																 , .F. }, ; //X3_DESCRIC
	{ 'Sucursal'															  , .T. }, ; //X3_DESCSPA
	{ 'Branch'																 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '033'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKA'																	 , .F. }, ; //X3_ARQUIVO
	{ '02'																	 , .F. }, ; //X3_ORDEM
	{ 'NKA_CODCTR'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Contrato'															 , .F. }, ; //X3_TITULO
	{ 'Contrato'															 , .T. }, ; //X3_TITSPA
	{ 'Contract'															  , .T. }, ; //X3_TITENG
	{ 'Cód. Contrato'														 , .F. }, ; //X3_DESCRIC
	{ 'Cod. Contrato'														  , .T. }, ; //X3_DESCSPA
	{ 'Contract Code'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKA'																	 , .F. }, ; //X3_ARQUIVO
	{ '03'																	 , .F. }, ; //X3_ORDEM
	{ 'NKA_ITEMFX'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Item Fixacao'														 , .F. }, ; //X3_TITULO
	{ 'Item Fijac.'															 , .T. }, ; //X3_TITSPA
	{ 'Fixed Pr Ite'														  , .T. }, ; //X3_TITENG
	{ 'Item Fixacao'														 , .F. }, ; //X3_DESCRIC
	{ 'Item Fijacion'														  , .T. }, ; //X3_DESCSPA
	{ 'Fixed Price Item'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKA'																	 , .F. }, ; //X3_ARQUIVO
	{ '04'																	 , .F. }, ; //X3_ORDEM
	{ 'NKA_CODCOM'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Componente'															 , .F. }, ; //X3_TITULO
	{ 'Componente'															 , .T. }, ; //X3_TITSPA
	{ 'Component'															  , .T. }, ; //X3_TITENG
	{ 'Componente'															 , .F. }, ; //X3_DESCRIC
	{ 'Componente'															  , .T. }, ; //X3_DESCSPA
	{ 'Component'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKA'																	 , .F. }, ; //X3_ARQUIVO
	{ '05'																	 , .F. }, ; //X3_ORDEM
	{ 'NKA_ITEMCO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 4																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Item Comp.'															 , .F. }, ; //X3_TITULO
	{ 'Item Comp.'															 , .T. }, ; //X3_TITSPA
	{ 'Comp Item'															  , .T. }, ; //X3_TITENG
	{ 'Item Componente'														 , .F. }, ; //X3_DESCRIC
	{ 'Item Componente'														  , .T. }, ; //X3_DESCSPA
	{ 'Component Item'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ 'S=Sim;N=Nao'															 , .F. }, ; //X3_CBOX
	{ 'S=Si;N=No'															 , .T. }, ; //X3_CBOXSPA
	{ 'Y=Yes;N=No'															 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKA'																	 , .F. }, ; //X3_ARQUIVO
	{ '06'																	 , .F. }, ; //X3_ORDEM
	{ 'NKA_CODIDX'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Indice'																 , .F. }, ; //X3_TITULO
	{ 'Indice'																 , .T. }, ; //X3_TITSPA
	{ 'Index'																  , .T. }, ; //X3_TITENG
	{ 'Indice'																 , .F. }, ; //X3_DESCRIC
	{ 'Indice'																  , .T. }, ; //X3_DESCSPA
	{ 'Index'																 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKA'																	 , .F. }, ; //X3_ARQUIVO
	{ '07'																	 , .F. }, ; //X3_ORDEM
	{ 'NKA_DESCRI'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 30																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Descricao'															 , .F. }, ; //X3_TITULO
	{ 'Descripcion'															 , .T. }, ; //X3_TITSPA
	{ 'Description'															  , .T. }, ; //X3_TITENG
	{ 'Descricao'															 , .F. }, ; //X3_DESCRIC
	{ 'Descripcion'															  , .T. }, ; //X3_DESCSPA
	{ 'Description'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKA'																	 , .F. }, ; //X3_ARQUIVO
	{ '08'																	 , .F. }, ; //X3_ORDEM
	{ 'NKA_TPVLR'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Tipo Valor'															 , .F. }, ; //X3_TITULO
	{ 'Tipo Valor'															 , .T. }, ; //X3_TITSPA
	{ 'Value Tp'															  , .T. }, ; //X3_TITENG
	{ 'Tipo Valor'															 , .F. }, ; //X3_DESCRIC
	{ 'Tipo Valor'															  , .T. }, ; //X3_DESCSPA
	{ 'Value Type'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('1/2/3')"													 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ '1=Componente;2=Margem;3=Total'										 , .F. }, ; //X3_CBOX
	{ '1=Componente;2=Margen;3=Total'										 , .T. }, ; //X3_CBOXSPA
	{ '1=Component;2=Margin;3=Total'										 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKA'																	 , .F. }, ; //X3_ARQUIVO
	{ '09'																	 , .F. }, ; //X3_ORDEM
	{ 'NKA_MOEDCO'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Moeda Comp.'															 , .F. }, ; //X3_TITULO
	{ 'Moneda Comp.'														 , .T. }, ; //X3_TITSPA
	{ 'Comp Curren'															  , .T. }, ; //X3_TITENG
	{ 'Moeda do Componente'													 , .F. }, ; //X3_DESCRIC
	{ 'Moneda de Componente'												  , .T. }, ; //X3_DESCSPA
	{ 'Componenet Currency'													 , .T. }, ; //X3_DESCENG
	{ '@E 99'																 , .F. }, ; //X3_PICTURE
	{ 'OGX010Moed(M->NKA_MOEDCO)'											 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ '1'																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKA'																	 , .F. }, ; //X3_ARQUIVO
	{ '10'																	 , .F. }, ; //X3_ORDEM
	{ 'NKA_UMCOM'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Un.Med.Comp.'														 , .F. }, ; //X3_TITULO
	{ 'Un.Med.Comp.'														 , .T. }, ; //X3_TITSPA
	{ 'Comp Meas Un'														  , .T. }, ; //X3_TITENG
	{ 'Unidade Medida Componente'											 , .F. }, ; //X3_DESCRIC
	{ 'Unidad Medida Componente'											  , .T. }, ; //X3_DESCSPA
	{ 'Component Measure Unit'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKA'																	 , .F. }, ; //X3_ARQUIVO
	{ '11'																	 , .F. }, ; //X3_ORDEM
	{ 'NKA_VLRIDX'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 14																	 , .F. }, ; //X3_TAMANHO
	{ 6																		 , .F. }, ; //X3_DECIMAL
	{ 'Vlr.Indice'															 , .F. }, ; //X3_TITULO
	{ 'Vlr.Indice'															 , .T. }, ; //X3_TITSPA
	{ 'Index Vl'															  , .T. }, ; //X3_TITENG
	{ 'Valor do Indice'														 , .F. }, ; //X3_DESCRIC
	{ 'Valor del Indice'													  , .T. }, ; //X3_DESCSPA
	{ 'Index Value'															 , .T. }, ; //X3_DESCENG
	{ '@E 9,999,999.999999'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKA'																	 , .F. }, ; //X3_ARQUIVO
	{ '12'																	 , .F. }, ; //X3_ORDEM
	{ 'NKA_VLRCOM'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 14																	 , .F. }, ; //X3_TAMANHO
	{ 6																		 , .F. }, ; //X3_DECIMAL
	{ 'Vlr.Compon'															 , .F. }, ; //X3_TITULO
	{ 'Vlr.Compon'															 , .T. }, ; //X3_TITSPA
	{ 'Comp Vl'																  , .T. }, ; //X3_TITENG
	{ 'Valor Componente'													 , .F. }, ; //X3_DESCRIC
	{ 'Valor Componente'													  , .T. }, ; //X3_DESCSPA
	{ 'Component Value'														 , .T. }, ; //X3_DESCENG
	{ '@E 9,999,999.999999'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKA'																	 , .F. }, ; //X3_ARQUIVO
	{ '13'																	 , .F. }, ; //X3_ORDEM
	{ 'NKA_MOEDCT'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Moeda Ctr.'															 , .F. }, ; //X3_TITULO
	{ 'Moneda Ctr.'															 , .T. }, ; //X3_TITSPA
	{ 'Contr Curren'														  , .T. }, ; //X3_TITENG
	{ 'Moeda do Contrato'													 , .F. }, ; //X3_DESCRIC
	{ 'Moneda de Contrato'													  , .T. }, ; //X3_DESCSPA
	{ 'Contract Currency'													 , .T. }, ; //X3_DESCENG
	{ '@E 99'																 , .F. }, ; //X3_PICTURE
	{ 'OGX010Moed(M->NKA_MOEDCT)'											 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ '1'																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKA'																	 , .F. }, ; //X3_ARQUIVO
	{ '14'																	 , .F. }, ; //X3_ORDEM
	{ 'NKA_UMPRC'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Un.Med.Preco'														 , .F. }, ; //X3_TITULO
	{ 'Un.Med.Prec.'														 , .T. }, ; //X3_TITSPA
	{ 'Price Ms Un'															  , .T. }, ; //X3_TITENG
	{ 'Unidade Medida de Preco'												 , .F. }, ; //X3_DESCRIC
	{ 'Unidad Medida de Precio'												  , .T. }, ; //X3_DESCSPA
	{ 'Price Measure Unit'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKA'																	 , .F. }, ; //X3_ARQUIVO
	{ '15'																	 , .F. }, ; //X3_ORDEM
	{ 'NKA_VLRUN1'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 14																	 , .F. }, ; //X3_TAMANHO
	{ 6																		 , .F. }, ; //X3_DECIMAL
	{ 'Vr.UM.Preco'															 , .F. }, ; //X3_TITULO
	{ 'Vr.UM.Precio'														 , .T. }, ; //X3_TITSPA
	{ 'Price UM Vr'															  , .T. }, ; //X3_TITENG
	{ 'Vr. Un. Med. Preco'													 , .F. }, ; //X3_DESCRIC
	{ 'Vr. Un. Med. Precio'													  , .T. }, ; //X3_DESCSPA
	{ 'Price Meas Unit Vr'													 , .T. }, ; //X3_DESCENG
	{ '@E 9,999,999.999999'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKA'																	 , .F. }, ; //X3_ARQUIVO
	{ '16'																	 , .F. }, ; //X3_ORDEM
	{ 'NKA_UMPROD'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Un.Med.Prod.'														 , .F. }, ; //X3_TITULO
	{ 'Un.Med.Prod.'														 , .T. }, ; //X3_TITSPA
	{ 'Prod Meas Un'														  , .T. }, ; //X3_TITENG
	{ 'Unidade Medida Produto'												 , .F. }, ; //X3_DESCRIC
	{ 'Unidad Medida Producto'												  , .T. }, ; //X3_DESCSPA
	{ 'Product Measure Unit'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKA'																	 , .F. }, ; //X3_ARQUIVO
	{ '17'																	 , .F. }, ; //X3_ORDEM
	{ 'NKA_VLRUN2'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 14																	 , .F. }, ; //X3_TAMANHO
	{ 6																		 , .F. }, ; //X3_DECIMAL
	{ 'Vr.UM.Prod.'															 , .F. }, ; //X3_TITULO
	{ 'Vr.UM.Prod.'															 , .T. }, ; //X3_TITSPA
	{ 'Prod UM Vr'															  , .T. }, ; //X3_TITENG
	{ 'Vr. Un. Med. Produto'												 , .F. }, ; //X3_DESCRIC
	{ 'Vr. Un. Med. Producto'												  , .T. }, ; //X3_DESCSPA
	{ 'Product Meas Unit Vr'												 , .T. }, ; //X3_DESCENG
	{ '@E 9,999,999.999999'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKA'																	 , .F. }, ; //X3_ARQUIVO
	{ '18'																	 , .F. }, ; //X3_ORDEM
	{ 'NKA_TXACOT'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 14																	 , .F. }, ; //X3_TAMANHO
	{ 6																		 , .F. }, ; //X3_DECIMAL
	{ 'Cotacao'																 , .F. }, ; //X3_TITULO
	{ 'Cotizacion'															 , .T. }, ; //X3_TITSPA
	{ 'Quotation'															  , .T. }, ; //X3_TITENG
	{ 'Txa. de Cotacao'														 , .F. }, ; //X3_DESCRIC
	{ 'Tasa de Cotizacion'													  , .T. }, ; //X3_DESCSPA
	{ 'Quotation Rate'														 , .T. }, ; //X3_DESCENG
	{ '@E 9,999,999.999999'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NKB
//
aAdd( aSX3, { ;
	{ 'NKB'																	 , .F. }, ; //X3_ARQUIVO
	{ '01'																	 , .F. }, ; //X3_ORDEM
	{ 'NKB_FILIAL'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Filial'																 , .F. }, ; //X3_TITULO
	{ 'Sucursal'															 , .T. }, ; //X3_TITSPA
	{ 'Branch'																  , .T. }, ; //X3_TITENG
	{ 'Filial'																 , .F. }, ; //X3_DESCRIC
	{ 'Sucursal'															  , .T. }, ; //X3_DESCSPA
	{ 'Branch'																 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '033'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ 'S'																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKB'																	 , .F. }, ; //X3_ARQUIVO
	{ '02'																	 , .F. }, ; //X3_ORDEM
	{ 'NKB_CTRCOM'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Codigo Ctr.C'														 , .F. }, ; //X3_TITULO
	{ 'Código Ctr.C'														 , .T. }, ; //X3_TITSPA
	{ 'Purch Cont C'														  , .T. }, ; //X3_TITENG
	{ 'Codigo do Contrato Compra'											 , .F. }, ; //X3_DESCRIC
	{ 'Código contrato compra'												  , .T. }, ; //X3_DESCSPA
	{ 'Purchase Contract Code'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKB'																	 , .F. }, ; //X3_ARQUIVO
	{ '03'																	 , .F. }, ; //X3_ORDEM
	{ 'NKB_SEQCDC'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Intervalo'															 , .F. }, ; //X3_TITULO
	{ 'Intervalo'															 , .T. }, ; //X3_TITSPA
	{ 'Interval'															  , .T. }, ; //X3_TITENG
	{ 'Intervalo de Cadência'												 , .F. }, ; //X3_DESCRIC
	{ 'Intervalo de cadancia'												  , .T. }, ; //X3_DESCSPA
	{ 'Cadence Interval'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKB'																	 , .F. }, ; //X3_ARQUIVO
	{ '04'																	 , .F. }, ; //X3_ORDEM
	{ 'NKB_DSCTRC'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 40																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Descricao'															 , .F. }, ; //X3_TITULO
	{ 'Descripción'															 , .T. }, ; //X3_TITSPA
	{ 'Description'															  , .T. }, ; //X3_TITENG
	{ 'Descricao do Contrato'												 , .F. }, ; //X3_DESCRIC
	{ 'Descripción del contrato'											  , .T. }, ; //X3_DESCSPA
	{ 'Contract Description'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ "POSICIONE('NJR', 1, XFILIAL('NJR')+M->NKB_CTRCOM, 'NJR_DESCRI')"		 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKB'																	 , .F. }, ; //X3_ARQUIVO
	{ '05'																	 , .F. }, ; //X3_ORDEM
	{ 'NKB_CTRVND'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Codigo Ctr.V'														 , .F. }, ; //X3_TITULO
	{ 'Código Ctr.V'														 , .T. }, ; //X3_TITSPA
	{ 'Sale Cont Cd'														  , .T. }, ; //X3_TITENG
	{ 'Codigo do Contrato Venda'											 , .F. }, ; //X3_DESCRIC
	{ 'Código contrato venta'												  , .T. }, ; //X3_DESCSPA
	{ 'Sale Contract Code'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKB'																	 , .F. }, ; //X3_ARQUIVO
	{ '06'																	 , .F. }, ; //X3_ORDEM
	{ 'NKB_SEQCDV'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Intervalo'															 , .F. }, ; //X3_TITULO
	{ 'Intervalo'															 , .T. }, ; //X3_TITSPA
	{ 'Interval'															  , .T. }, ; //X3_TITENG
	{ 'Intervalo de Cadência'												 , .F. }, ; //X3_DESCRIC
	{ 'Intervalo de cadencia'												  , .T. }, ; //X3_DESCSPA
	{ 'Cadence Interval'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKB'																	 , .F. }, ; //X3_ARQUIVO
	{ '07'																	 , .F. }, ; //X3_ORDEM
	{ 'NKB_DSCTRV'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 40																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Descricao'															 , .F. }, ; //X3_TITULO
	{ 'Descripción'															 , .T. }, ; //X3_TITSPA
	{ 'Description'															  , .T. }, ; //X3_TITENG
	{ 'Descricao do Contrato'												 , .F. }, ; //X3_DESCRIC
	{ 'Descripción del contrato'											  , .T. }, ; //X3_DESCSPA
	{ 'Contract Description'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ "POSICIONE('NJR', 1,xFILIAL('NJR')+M->NKB_CTRVND, 'NJR_DESCRI')"		 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKB'																	 , .F. }, ; //X3_ARQUIVO
	{ '08'																	 , .F. }, ; //X3_ORDEM
	{ 'NKB_QTDADE'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qtd.Cad.'															 , .F. }, ; //X3_TITULO
	{ 'Cant.Cad.'															 , .T. }, ; //X3_TITSPA
	{ 'Cad Qty'																  , .T. }, ; //X3_TITENG
	{ 'Quantidade Cadência'													 , .F. }, ; //X3_DESCRIC
	{ 'Cantidad cadencia'													  , .T. }, ; //X3_DESCSPA
	{ 'Cadence Quantity'													 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ 'Positivo()'															 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKB'																	 , .F. }, ; //X3_ARQUIVO
	{ '09'																	 , .F. }, ; //X3_ORDEM
	{ 'NKB_PRAZOC'															 , .F. }, ; //X3_CAMPO
	{ 'D'																	 , .F. }, ; //X3_TIPO
	{ 8																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Prazo C'																 , .F. }, ; //X3_TITULO
	{ 'Plazo C'																 , .T. }, ; //X3_TITSPA
	{ 'Purch Deadli'														  , .T. }, ; //X3_TITENG
	{ 'Prazo Compra'														 , .F. }, ; //X3_DESCRIC
	{ 'Plazo compra'														  , .T. }, ; //X3_DESCSPA
	{ 'Purchase Deadline'													 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ 'dDataBase'															 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKB'																	 , .F. }, ; //X3_ARQUIVO
	{ '10'																	 , .F. }, ; //X3_ORDEM
	{ 'NKB_PRAZOV'															 , .F. }, ; //X3_CAMPO
	{ 'D'																	 , .F. }, ; //X3_TIPO
	{ 8																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Prazo V'																 , .F. }, ; //X3_TITULO
	{ 'Plazo V'																 , .T. }, ; //X3_TITSPA
	{ 'Sale Deadlin'														  , .T. }, ; //X3_TITENG
	{ 'Prazo Venda'															 , .F. }, ; //X3_DESCRIC
	{ 'Plazo venta'															  , .T. }, ; //X3_DESCSPA
	{ 'Sale Deadline'														 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ 'dDataBase'															 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKB'																	 , .F. }, ; //X3_ARQUIVO
	{ '11'																	 , .F. }, ; //X3_ORDEM
	{ 'NKB_ENTLOC'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Ent.Local'															 , .F. }, ; //X3_TITULO
	{ 'Ent.Local'															 , .T. }, ; //X3_TITSPA
	{ 'Local Ent'															  , .T. }, ; //X3_TITENG
	{ 'Entidade Local'														 , .F. }, ; //X3_DESCRIC
	{ 'Entidad local'														  , .T. }, ; //X3_DESCSPA
	{ 'Local Entity'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NJ0'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '001'																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKB'																	 , .F. }, ; //X3_ARQUIVO
	{ '12'																	 , .F. }, ; //X3_ORDEM
	{ 'NKB_LOJLOC'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Loj.Local'															 , .F. }, ; //X3_TITULO
	{ 'Tda.Local'															 , .T. }, ; //X3_TITSPA
	{ 'Loc Store'															  , .T. }, ; //X3_TITENG
	{ 'Loja Local'															 , .F. }, ; //X3_DESCRIC
	{ 'Tienda local'														  , .T. }, ; //X3_DESCSPA
	{ 'Location Store'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NJ0',M->NKB_ENTDES+M->NKB_LOJDES)"							 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '002'																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKB'																	 , .F. }, ; //X3_ARQUIVO
	{ '13'																	 , .F. }, ; //X3_ORDEM
	{ 'NKB_CODSAF'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 15																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cod.Safra'															 , .F. }, ; //X3_TITULO
	{ 'Cód.Cosecha'															 , .T. }, ; //X3_TITSPA
	{ 'Crop Code'															  , .T. }, ; //X3_TITENG
	{ 'Codigo da Safra'														 , .F. }, ; //X3_DESCRIC
	{ 'Código de la cosecha'												  , .T. }, ; //X3_DESCSPA
	{ 'Crop Code'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NJU')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ "POSICIONE('NJR', 1,xFILIAL('NJR')+M->NKB_CTRVND, 'NJR_CODSAF')"		 , .F. }, ; //X3_RELACAO
	{ 'NJU'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKB'																	 , .F. }, ; //X3_ARQUIVO
	{ '14'																	 , .F. }, ; //X3_ORDEM
	{ 'NKB_CODPRO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 15																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cod.Produto'															 , .F. }, ; //X3_TITULO
	{ 'Cód.Producto'														 , .T. }, ; //X3_TITSPA
	{ 'Product Code'														  , .T. }, ; //X3_TITENG
	{ 'Codigo do Produto'													 , .F. }, ; //X3_DESCRIC
	{ 'Código del producto'													  , .T. }, ; //X3_DESCSPA
	{ 'Product Code'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ "POSICIONE('NJR', 1,xFILIAL('NJR')+M->NKB_CTRVND, 'NJR_CODPRO')"		 , .F. }, ; //X3_RELACAO
	{ 'SB1'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '030'																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NKC
//
aAdd( aSX3, { ;
	{ 'NKC'																	 , .F. }, ; //X3_ARQUIVO
	{ '01'																	 , .F. }, ; //X3_ORDEM
	{ 'NKC_FILIAL'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Filial'																 , .F. }, ; //X3_TITULO
	{ 'Sucursal'															 , .T. }, ; //X3_TITSPA
	{ 'Branch'																  , .T. }, ; //X3_TITENG
	{ 'Filial'																 , .F. }, ; //X3_DESCRIC
	{ 'Sucursal'															  , .T. }, ; //X3_DESCSPA
	{ 'Branch'																 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '033'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKC'																	 , .F. }, ; //X3_ARQUIVO
	{ '02'																	 , .F. }, ; //X3_ORDEM
	{ 'NKC_CODCTR'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Contrato'															 , .F. }, ; //X3_TITULO
	{ 'Contrato'															 , .T. }, ; //X3_TITSPA
	{ 'Contract'															  , .T. }, ; //X3_TITENG
	{ 'Código do Contrato'													 , .F. }, ; //X3_DESCRIC
	{ 'Codigo del Contrato'													  , .T. }, ; //X3_DESCSPA
	{ 'Contract Code'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NJR')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NJR'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKC'																	 , .F. }, ; //X3_ARQUIVO
	{ '03'																	 , .F. }, ; //X3_ORDEM
	{ 'NKC_ITEMFX'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Fixação'																 , .F. }, ; //X3_TITULO
	{ 'Fijacion'															 , .T. }, ; //X3_TITSPA
	{ 'Fixed Price'															  , .T. }, ; //X3_TITENG
	{ 'Fixação do Contrato'													 , .F. }, ; //X3_DESCRIC
	{ 'Fijacion del Contrato'												  , .T. }, ; //X3_DESCSPA
	{ 'Contract Fixed Price'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NN8',M->NKC_CODCTR+M->NKC_ITEMFX)"							 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NN8'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKC'																	 , .F. }, ; //X3_ARQUIVO
	{ '04'																	 , .F. }, ; //X3_ORDEM
	{ 'NKC_CODROM'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 10																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Romaneio'															 , .F. }, ; //X3_TITULO
	{ 'Lista de emb'														 , .T. }, ; //X3_TITSPA
	{ 'Pack Slip'															  , .T. }, ; //X3_TITENG
	{ 'Romaneio'															 , .F. }, ; //X3_DESCRIC
	{ 'Lista de Embarque'													  , .T. }, ; //X3_DESCSPA
	{ 'Packing Slip'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NJI')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKC'																	 , .F. }, ; //X3_ARQUIVO
	{ '05'																	 , .F. }, ; //X3_ORDEM
	{ 'NKC_ITEROM'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Item Roman.'															 , .F. }, ; //X3_TITULO
	{ 'Item Lst Emb'														 , .T. }, ; //X3_TITSPA
	{ 'Pck Slip Ite'														  , .T. }, ; //X3_TITENG
	{ 'Item do Romaneio'													 , .F. }, ; //X3_DESCRIC
	{ 'Item de Lista de Embarque'											  , .T. }, ; //X3_DESCSPA
	{ 'Packing Slip Item'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKC'																	 , .F. }, ; //X3_ARQUIVO
	{ '06'																	 , .F. }, ; //X3_ORDEM
	{ 'NKC_ITEM'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Item'																 , .F. }, ; //X3_TITULO
	{ 'Item'																 , .T. }, ; //X3_TITSPA
	{ 'Item'																  , .T. }, ; //X3_TITENG
	{ 'Item Sequencial'														 , .F. }, ; //X3_DESCRIC
	{ 'Item Secuencial'														  , .T. }, ; //X3_DESCSPA
	{ 'Sequence Item'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKC'																	 , .F. }, ; //X3_ARQUIVO
	{ '07'																	 , .F. }, ; //X3_ORDEM
	{ 'NKC_PEDIDO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Pedido'																 , .F. }, ; //X3_TITULO
	{ 'Pedido'																 , .T. }, ; //X3_TITSPA
	{ 'Order'																  , .T. }, ; //X3_TITENG
	{ 'Pedido de Venda ou Compra'											 , .F. }, ; //X3_DESCRIC
	{ 'Pedido de venta o compra'											  , .T. }, ; //X3_DESCSPA
	{ 'Purchase or Sales Order'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKC'																	 , .F. }, ; //X3_ARQUIVO
	{ '08'																	 , .F. }, ; //X3_ORDEM
	{ 'NKC_SERIE'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Série'																 , .F. }, ; //X3_TITULO
	{ 'Serie'																 , .T. }, ; //X3_TITSPA
	{ 'Series'																  , .T. }, ; //X3_TITENG
	{ 'Série do Documento'													 , .F. }, ; //X3_DESCRIC
	{ 'Serie del Documento'													  , .T. }, ; //X3_DESCSPA
	{ 'Document Series'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKC'																	 , .F. }, ; //X3_ARQUIVO
	{ '09'																	 , .F. }, ; //X3_ORDEM
	{ 'NKC_DOCTO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 9																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Nr. Docto'															 , .F. }, ; //X3_TITULO
	{ 'Nr. Docto'															 , .T. }, ; //X3_TITSPA
	{ 'Doc Numb'															  , .T. }, ; //X3_TITENG
	{ 'Numero Documento'													 , .F. }, ; //X3_DESCRIC
	{ 'Numero Documento'													  , .T. }, ; //X3_DESCSPA
	{ 'Document Number'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '018'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKC'																	 , .F. }, ; //X3_ARQUIVO
	{ '10'																	 , .F. }, ; //X3_ORDEM
	{ 'NKC_PREFIX'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Prefixo'																 , .F. }, ; //X3_TITULO
	{ 'Prefijo'																 , .T. }, ; //X3_TITSPA
	{ 'Prefix'																  , .T. }, ; //X3_TITENG
	{ 'Prefixo'																 , .F. }, ; //X3_DESCRIC
	{ 'Prefijo'																  , .T. }, ; //X3_DESCSPA
	{ 'Prefix'																 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKC'																	 , .F. }, ; //X3_ARQUIVO
	{ '11'																	 , .F. }, ; //X3_ORDEM
	{ 'NKC_FORMUL'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Form. Prop.'															 , .F. }, ; //X3_TITULO
	{ 'Form. Prop.'															 , .T. }, ; //X3_TITSPA
	{ 'Own Form'															  , .T. }, ; //X3_TITENG
	{ 'Formulário Próprio'													 , .F. }, ; //X3_DESCRIC
	{ 'Formulario Propio'													  , .T. }, ; //X3_DESCSPA
	{ 'Own Form'															 , .T. }, ; //X3_DESCENG
	{ '!'																	 , .F. }, ; //X3_PICTURE
	{ 'Vazio().Or.Pertence("SN ")'											 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKC'																	 , .F. }, ; //X3_ARQUIVO
	{ '12'																	 , .F. }, ; //X3_ORDEM
	{ 'NKC_QTD'																 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 11																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qtidade'																 , .F. }, ; //X3_TITULO
	{ 'Cantidad'															 , .T. }, ; //X3_TITSPA
	{ 'Qty'																	  , .T. }, ; //X3_TITENG
	{ 'Qt. Documento'														 , .F. }, ; //X3_DESCRIC
	{ 'Ct. Documento'														  , .T. }, ; //X3_DESCSPA
	{ 'Document Qty'														 , .T. }, ; //X3_DESCENG
	{ '@E 99,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKC'																	 , .F. }, ; //X3_ARQUIVO
	{ '13'																	 , .F. }, ; //X3_ORDEM
	{ 'NKC_VRUN'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 14																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Vr. Unitario'														 , .F. }, ; //X3_TITULO
	{ 'Vr. Unitario'														 , .T. }, ; //X3_TITSPA
	{ 'Unitary Vl'															  , .T. }, ; //X3_TITENG
	{ 'Valor Unitario'														 , .F. }, ; //X3_DESCRIC
	{ 'Valor Unitario'														  , .T. }, ; //X3_DESCSPA
	{ 'Unitary Value'														 , .T. }, ; //X3_DESCENG
	{ '@E 99,999,999,999.99'												 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKC'																	 , .F. }, ; //X3_ARQUIVO
	{ '14'																	 , .F. }, ; //X3_ORDEM
	{ 'NKC_VRTOT'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 14																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Vr.Total'															 , .F. }, ; //X3_TITULO
	{ 'Vr.Total'															 , .T. }, ; //X3_TITSPA
	{ 'Total Vl'															  , .T. }, ; //X3_TITENG
	{ 'Valor Total'															 , .F. }, ; //X3_DESCRIC
	{ 'Valor Total'															  , .T. }, ; //X3_DESCSPA
	{ 'Total Value'															 , .T. }, ; //X3_DESCENG
	{ '@E 99,999,999,999.99'												 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKC'																	 , .F. }, ; //X3_ARQUIVO
	{ '15'																	 , .F. }, ; //X3_ORDEM
	{ 'NKC_VRIMP'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 14																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Val. Imposto'														 , .F. }, ; //X3_TITULO
	{ 'Val. Impuest'														 , .T. }, ; //X3_TITSPA
	{ 'Tax Value'															  , .T. }, ; //X3_TITENG
	{ 'Valor Impostos'														 , .F. }, ; //X3_DESCRIC
	{ 'Valor impuestos'														  , .T. }, ; //X3_DESCSPA
	{ 'Tax Value'															 , .T. }, ; //X3_DESCENG
	{ '@E 99,999,999,999.99'												 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'S'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'S'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKC'																	 , .F. }, ; //X3_ARQUIVO
	{ '16'																	 , .F. }, ; //X3_ORDEM
	{ 'NKC_VRFIN'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 14																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Val. Baixado'														 , .F. }, ; //X3_TITULO
	{ 'Val. Bajado'															 , .T. }, ; //X3_TITSPA
	{ 'WttnOffVal'															  , .T. }, ; //X3_TITENG
	{ 'Val. do Tit. Em OP/OR'												 , .F. }, ; //X3_DESCRIC
	{ 'Val. Tít. en OP/OR'													  , .T. }, ; //X3_DESCSPA
	{ 'Bill Val. in OP/OR'													 , .T. }, ; //X3_DESCENG
	{ '@E 99,999,999,999.99'												 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(128) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'S'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'S'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKC'																	 , .F. }, ; //X3_ARQUIVO
	{ '17'																	 , .F. }, ; //X3_ORDEM
	{ 'NKC_DATA'															 , .F. }, ; //X3_CAMPO
	{ 'D'																	 , .F. }, ; //X3_TIPO
	{ 8																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Dt Docto'															 , .F. }, ; //X3_TITULO
	{ 'Fch Docto'															 , .T. }, ; //X3_TITSPA
	{ 'Doc Dt'																  , .T. }, ; //X3_TITENG
	{ 'Data do Documento'													 , .F. }, ; //X3_DESCRIC
	{ 'Fecha del Documento'													  , .T. }, ; //X3_DESCSPA
	{ 'Document Date'														 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKC'																	 , .F. }, ; //X3_ARQUIVO
	{ '18'																	 , .F. }, ; //X3_ORDEM
	{ 'NKC_TPDOC'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Tp Docto'															 , .F. }, ; //X3_TITULO
	{ 'Tp Docto'															 , .T. }, ; //X3_TITSPA
	{ 'Doc Tp'																  , .T. }, ; //X3_TITENG
	{ 'Tipo do Documento'													 , .F. }, ; //X3_DESCRIC
	{ 'Tipo del documento'													  , .T. }, ; //X3_DESCSPA
	{ 'Document Type'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ 'Vazio().Or.Pertence("1/2")'											 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ '1=Nf. Entrada Compl.Prc;2=Nf. Saida Compl.Prc;'						 , .F. }, ; //X3_CBOX
	{ '1=Fact. Entrada Compl.Prc;2=fact. Salida Compl.Prc;'					 , .T. }, ; //X3_CBOXSPA
	{ '1=Inf. Invoice Compl.Inst;2=Outflow Inv. Compl.Inst.;'				 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKC'																	 , .F. }, ; //X3_ARQUIVO
	{ '19'																	 , .F. }, ; //X3_ORDEM
	{ 'NKC_FORCLI'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Forn.Cliente'														 , .F. }, ; //X3_TITULO
	{ 'Prov.Cliente'														 , .T. }, ; //X3_TITSPA
	{ 'Cust Supp'															  , .T. }, ; //X3_TITENG
	{ 'Fornecedor/Cliente'													 , .F. }, ; //X3_DESCRIC
	{ 'Proveedor/Cliente'													  , .T. }, ; //X3_DESCSPA
	{ 'Supplier/Customer'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '001'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKC'																	 , .F. }, ; //X3_ARQUIVO
	{ '20'																	 , .F. }, ; //X3_ORDEM
	{ 'NKC_LOJA'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Loja For/Cli'														 , .F. }, ; //X3_TITULO
	{ 'Tien Pro/Cli'														 , .T. }, ; //X3_TITSPA
	{ 'Cust Sup/Cus'														  , .T. }, ; //X3_TITENG
	{ 'Loja Fornecedor/Cliente'												 , .F. }, ; //X3_DESCRIC
	{ 'Tienda Proveedor/Cliente'											  , .T. }, ; //X3_DESCSPA
	{ 'Store Supplier/Customer'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '002'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NKD
//
aAdd( aSX3, { ;
	{ 'NKD'																	 , .F. }, ; //X3_ARQUIVO
	{ '02'																	 , .F. }, ; //X3_ORDEM
	{ 'NKD_TRATAM'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Tratamento'															 , .F. }, ; //X3_TITULO
	{ 'Tratamiento'															 , .T. }, ; //X3_TITSPA
	{ 'Treatment'															  , .T. }, ; //X3_TITENG
	{ 'Código do Tratamento'												 , .F. }, ; //X3_DESCRIC
	{ 'Código del tratamiento'												  , .T. }, ; //X3_DESCSPA
	{ 'Treatement Code'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ 'ExistChav("NKD")'													 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'S'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'S'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKD'																	 , .F. }, ; //X3_ARQUIVO
	{ '03'																	 , .F. }, ; //X3_ORDEM
	{ 'NKD_DESCRI'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 40																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Descriçao'															 , .F. }, ; //X3_TITULO
	{ 'Descripción'															 , .T. }, ; //X3_TITSPA
	{ 'Description'															  , .T. }, ; //X3_TITENG
	{ 'Descriçao do Tratamento'												 , .F. }, ; //X3_DESCRIC
	{ 'Descripción Tratamiento'												  , .T. }, ; //X3_DESCSPA
	{ 'Treatment Description'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ 'Naovazio()'															 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'S'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'S'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NKE
//
aAdd( aSX3, { ;
	{ 'NKE'																	 , .F. }, ; //X3_ARQUIVO
	{ '02'																	 , .F. }, ; //X3_ORDEM
	{ 'NKE_TABLE'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Tabela'																 , .F. }, ; //X3_TITULO
	{ 'Tabla'																 , .T. }, ; //X3_TITSPA
	{ 'Table'																  , .T. }, ; //X3_TITENG
	{ 'Tabela'																 , .F. }, ; //X3_DESCRIC
	{ 'Tabla'																  , .T. }, ; //X3_DESCSPA
	{ 'Table'																 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKE'																	 , .F. }, ; //X3_ARQUIVO
	{ '04'																	 , .F. }, ; //X3_ORDEM
	{ 'NKE_CODUNB'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Un.Benef.'															 , .F. }, ; //X3_TITULO
	{ 'Un.Benef.'															 , .T. }, ; //X3_TITSPA
	{ 'Un.Benef.'															  , .T. }, ; //X3_TITENG
	{ 'Unidade de Beneficiamento'											 , .F. }, ; //X3_DESCRIC
	{ 'Unidade de Beneficiamento'											  , .T. }, ; //X3_DESCSPA
	{ 'Unidade de Beneficiamento'											 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ 'Naovazio() .And. ExistCpo("DX3")'									 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'DX3'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(131) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ 'S'																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ ''																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ ''																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ ''																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NKF
//
aAdd( aSX3, { ;
	{ 'NKF'																	 , .F. }, ; //X3_ARQUIVO
	{ '02'																	 , .F. }, ; //X3_ORDEM
	{ 'NKF_CODUSU'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Usuário'																 , .F. }, ; //X3_TITULO
	{ 'Usuario'																 , .T. }, ; //X3_TITSPA
	{ 'User'																  , .T. }, ; //X3_TITENG
	{ 'Código Usuário'														 , .F. }, ; //X3_DESCRIC
	{ 'Código del usuario'													  , .T. }, ; //X3_DESCSPA
	{ 'User Code'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ 'Naovazio() .AND. UsrExist(M->NKF_CODUSU,.T.)'						 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'USR'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'S'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'S'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKF'																	 , .F. }, ; //X3_ARQUIVO
	{ '03'																	 , .F. }, ; //X3_ORDEM
	{ 'NKF_NOMUSU'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 40																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'N.Usuario'															 , .F. }, ; //X3_TITULO
	{ 'N.Usuario'															 , .T. }, ; //X3_TITSPA
	{ 'User Name'															  , .T. }, ; //X3_TITENG
	{ 'Nome Usuário'														 , .F. }, ; //X3_DESCRIC
	{ 'Nombre del usuario'													  , .T. }, ; //X3_DESCSPA
	{ 'User Name'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ 'Naovazio()'															 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ 'IIF(!INCLUI,UsrRetName(M->NKF_CODUSU),"")'							 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ 'UsrRetName(NKF->NKF_CODUSU)'											 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'S'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'S'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKF'																	 , .F. }, ; //X3_ARQUIVO
	{ '04'																	 , .F. }, ; //X3_ORDEM
	{ 'NKF_CODUNB'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Un.Benef.'															 , .F. }, ; //X3_TITULO
	{ 'Un.Benef.'															 , .T. }, ; //X3_TITSPA
	{ 'Proc. Unit'															  , .T. }, ; //X3_TITENG
	{ 'Unidade de Beneficiamento'											 , .F. }, ; //X3_DESCRIC
	{ 'Unidad de mejora'													  , .T. }, ; //X3_DESCSPA
	{ 'Processing Unit'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ 'Naovazio() .AND. ExistChav("NKF",M->NKF_CODUSU+M->NKF_CODUNB) .AND. ExistCpo("DX3")' , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'DX3'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ 'S'																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ 'R'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'S'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'S'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKF'																	 , .F. }, ; //X3_ARQUIVO
	{ '05'																	 , .F. }, ; //X3_ORDEM
	{ 'NKF_NOMUNB'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 30																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'N.Un.Benef.'															 , .F. }, ; //X3_TITULO
	{ 'N.Un.Mejora'															 , .T. }, ; //X3_TITSPA
	{ 'Proc. Unit'															  , .T. }, ; //X3_TITENG
	{ 'N Unid de Beneficiamento'											 , .F. }, ; //X3_DESCRIC
	{ 'N Unid de mejora'													  , .T. }, ; //X3_DESCSPA
	{ 'Processing Unit'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ 'Naovazio()'															 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ 'IIF(!INCLUI,Posicione("DX3",1,xFilial("NKF")+M->NKF_CODUNB,"DX3_NOME")," ")' , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(142) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ 'Posicione("DX3",1,xFilial("NKF")+NKF->NKF_CODUNB,"DX3_NOME")'		 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'S'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'S'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

//
// Campos Tabela NKG
//
aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '01'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_FILIAL'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Filial'																 , .F. }, ; //X3_TITULO
	{ 'Sucursal'															 , .T. }, ; //X3_TITSPA
	{ 'Branch'																  , .T. }, ; //X3_TITENG
	{ 'Filial'																 , .F. }, ; //X3_DESCRIC
	{ 'Sucursal'															  , .T. }, ; //X3_DESCSPA
	{ 'Branch'																 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('SB1', M->NKG_CODPRO)"										 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(132) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ ''																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '033'																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '02'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_CODCTR'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Contrato'															 , .F. }, ; //X3_TITULO
	{ 'Contrato'															 , .T. }, ; //X3_TITSPA
	{ 'Contract'															  , .T. }, ; //X3_TITENG
	{ 'Codigo do Contrato'													 , .F. }, ; //X3_DESCRIC
	{ 'Código del contrato'													  , .T. }, ; //X3_DESCSPA
	{ 'Contract Code'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NJ0')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NJR'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '03'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_DESCTR'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 40																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Desc.Contr.'															 , .F. }, ; //X3_TITULO
	{ 'Desc.Contr.'															 , .T. }, ; //X3_TITSPA
	{ 'Contr Desc'															  , .T. }, ; //X3_TITENG
	{ 'Descricao do Contrato'												 , .F. }, ; //X3_DESCRIC
	{ 'Descripción de contrato'												  , .T. }, ; //X3_DESCSPA
	{ 'Contract Description'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "If (Inclui,' ',Posicione('NJR',1,xFilial('NJR')+NKG->NKG_CODCTR,'NJR_DESCRI'))" , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "Posicione('NJR',1,xFilial('NJR')+NKG->NKG_CODCTR,'NJR_DESCRI')"		 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '04'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_ITEMOV'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 8																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Seq.Mov.'															 , .F. }, ; //X3_TITULO
	{ 'Sec.Mov.'															 , .T. }, ; //X3_TITSPA
	{ 'Seq Item'															  , .T. }, ; //X3_TITENG
	{ 'Item de Sequencia'													 , .F. }, ; //X3_DESCRIC
	{ 'Ítem de secuencia'													  , .T. }, ; //X3_DESCSPA
	{ 'Sequence Item'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '05'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_CODROM'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 10																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Romaneio'															 , .F. }, ; //X3_TITULO
	{ 'List.Embarq'															 , .T. }, ; //X3_TITSPA
	{ 'Packing List'														  , .T. }, ; //X3_TITENG
	{ 'Codigo do Romaneio'													 , .F. }, ; //X3_DESCRIC
	{ 'Código lista de embarque'											  , .T. }, ; //X3_DESCSPA
	{ 'Packing List'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NJJ')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NJJ'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '06'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_ITEROM'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Seq.Rom.'															 , .F. }, ; //X3_TITULO
	{ 'Sec.List.'															 , .T. }, ; //X3_TITSPA
	{ 'Seq Item'															  , .T. }, ; //X3_TITENG
	{ 'Item de Sequencia'													 , .F. }, ; //X3_DESCRIC
	{ 'Ítem de secuencia'													  , .T. }, ; //X3_DESCSPA
	{ 'Sequence Item'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '07'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_CODDEV'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cod.Dev.'															 , .F. }, ; //X3_TITULO
	{ 'Cód.Deud.'															 , .T. }, ; //X3_TITSPA
	{ 'Debit Code'															  , .T. }, ; //X3_TITENG
	{ 'Codigo da Entidade Devedo'											 , .F. }, ; //X3_DESCRIC
	{ 'Código entidad deudora'												  , .T. }, ; //X3_DESCSPA
	{ 'Debit Entity Code'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NJ0'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '001'																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '08'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_LOJDEV'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Loj.Dev.'															 , .F. }, ; //X3_TITULO
	{ 'Tda.Deud.'															 , .T. }, ; //X3_TITSPA
	{ 'Debt Store'															  , .T. }, ; //X3_TITENG
	{ 'Loja da Entidade Devedora'											 , .F. }, ; //X3_DESCRIC
	{ 'Tda. Entidad deudora'												  , .T. }, ; //X3_DESCSPA
	{ 'Debt Entity Store'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NJ0',FwFldGet('NKG_CODDEV')+FwFldGet('NKG_LOJDEV'))"		 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '002'																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '09'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_NOMDEV'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 40																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Nome Dev.'															 , .F. }, ; //X3_TITULO
	{ 'Nomb Deud.'															 , .T. }, ; //X3_TITSPA
	{ 'Entity Name'															  , .T. }, ; //X3_TITENG
	{ 'Nome da Entidade'													 , .F. }, ; //X3_DESCRIC
	{ 'Nombre de la entidad'												  , .T. }, ; //X3_DESCSPA
	{ 'Entity Name'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "If (Inclui,' ',Posicione('NJ0',1,xFilial('NJ0')+NKG->NKG_CODDEV+NKG->NKG_LOJDEV,'NJ0_NOME'))" , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "Posicione('NJ0',1,xFilial('NJ0')+NKG->NKG_CODDEV+NKG->NKG_LOJDEV,'NJ0_NOME')" , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '10'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_NLJDEV'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 20																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'N. Loja'																 , .F. }, ; //X3_TITULO
	{ 'N. Tda.'																 , .T. }, ; //X3_TITSPA
	{ 'Store Numb'															  , .T. }, ; //X3_TITENG
	{ 'Nome da Loja da Entidade'											 , .F. }, ; //X3_DESCRIC
	{ 'Nombre tienda entidad'												  , .T. }, ; //X3_DESCSPA
	{ 'Entity Store Name'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "If (Inclui,' ',Posicione('NJ0',1,xFilial('NJ0')+NKG->NKG_CODDEV+NKG->NKG_LOJDEV,'NJ0_NOMLOJ'))" , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "Posicione('NJ0',1,xFilial('NJ0')+NKG->NKG_CODDEV+NKG->NKG_LOJDEV,'NJ0_NOMLOJ')" , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '11'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_CODENT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cod.Ent.'															 , .F. }, ; //X3_TITULO
	{ 'Cód.Ent.'															 , .T. }, ; //X3_TITSPA
	{ 'Ent Code'															  , .T. }, ; //X3_TITENG
	{ 'Codigo da Entidade'													 , .F. }, ; //X3_DESCRIC
	{ 'Código de la entidad'												  , .T. }, ; //X3_DESCSPA
	{ 'Entity Code'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NJ0'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '001'																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '12'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_LOJENT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Loj.Ent.'															 , .F. }, ; //X3_TITULO
	{ 'Tda.Ent.'															 , .T. }, ; //X3_TITSPA
	{ 'Entity Store'														  , .T. }, ; //X3_TITENG
	{ 'Loja da Entidade'													 , .F. }, ; //X3_DESCRIC
	{ 'Tienda de entidad'													  , .T. }, ; //X3_DESCSPA
	{ 'Entity Store'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NJ0',FwFldGet('NKG_CODENT')+FwFldGet('NKG_LOJENT'))"		 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '002'																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '13'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_NOMENT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 40																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Nome Ent.'															 , .F. }, ; //X3_TITULO
	{ 'Nomb Ent.'															 , .T. }, ; //X3_TITSPA
	{ 'Entity Name'															  , .T. }, ; //X3_TITENG
	{ 'Nome da Entidade'													 , .F. }, ; //X3_DESCRIC
	{ 'Nombre de entidad'													  , .T. }, ; //X3_DESCSPA
	{ 'Entity Name'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "If (Inclui,' ',Posicione('NJ0',1,xFilial('NJ0')+NKG->NKG_CODENT+NKG->NKG_LOJENT,'NJ0_NOME'))" , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "Posicione('NJ0',1,xFilial('NJ0')+NKG->NKG_CODENT+NKG->NKG_LOJENT,'NJ0_NOME')" , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ ''																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '14'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_NLJENT'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 20																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'N. Loja'																 , .F. }, ; //X3_TITULO
	{ 'Nº Tda.'																 , .T. }, ; //X3_TITSPA
	{ 'Store Numb'															  , .T. }, ; //X3_TITENG
	{ 'Nome da Loja da Entidade'											 , .F. }, ; //X3_DESCRIC
	{ 'Nombre tienda de entidad'											  , .T. }, ; //X3_DESCSPA
	{ 'Entity Store Name'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "If (Inclui,' ',Posicione('NJ0',1,xFilial('NJ0')+NKG->NKG_CODENT+NKG->NKG_LOJENT,'NJ0_NOMLOJ'))" , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "Posicione('NJ0',1,xFilial('NJ0')+NKG->NKG_CODENT+NKG->NKG_LOJENT,'NJ0_NOMLOJ')" , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '15'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_CODSAF'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 15																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cod.Safra'															 , .F. }, ; //X3_TITULO
	{ 'Cód.Cosecha'															 , .T. }, ; //X3_TITSPA
	{ 'Crop Code'															  , .T. }, ; //X3_TITENG
	{ 'Safra'																 , .F. }, ; //X3_DESCRIC
	{ 'Cosecha'																  , .T. }, ; //X3_DESCSPA
	{ 'Crop'																 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NJU', M->NKG_CODSAF)"										 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NJU'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '16'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_CODPRO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 15																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Cod.Prod.'															 , .F. }, ; //X3_TITULO
	{ 'Cód.Prod.'															 , .T. }, ; //X3_TITSPA
	{ 'Prod Code'															  , .T. }, ; //X3_TITENG
	{ 'Codigo do Produto'													 , .F. }, ; //X3_DESCRIC
	{ 'Código del producto'													  , .T. }, ; //X3_DESCSPA
	{ 'Product Code'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('SB1', M->NKG_CODPRO)"										 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'SB1'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ '030'																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '17'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_DESPRO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 30																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Des.Prod.'															 , .F. }, ; //X3_TITULO
	{ 'Des.Prod.'															 , .T. }, ; //X3_TITSPA
	{ 'Prod Descr'															  , .T. }, ; //X3_TITENG
	{ 'Descricao do Produto'												 , .F. }, ; //X3_DESCRIC
	{ 'Descrip. del producto'												  , .T. }, ; //X3_DESCSPA
	{ 'Product Description'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "If (Inclui,' ',Posicione('SB1',1,xFilial('SB1')+NKG->NKG_CODPRO,'B1_DESC'))" , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "Posicione('SB1',1,xFilial('SB1')+NKG->NKG_CODPRO,'B1_DESC')"			 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '18'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_UM1PRO'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Unid.Med.'															 , .F. }, ; //X3_TITULO
	{ 'Unid.Med.'															 , .T. }, ; //X3_TITSPA
	{ 'Meas Unit'															  , .T. }, ; //X3_TITENG
	{ 'Unidade de Medida do Prod'											 , .F. }, ; //X3_DESCRIC
	{ 'Unidad medida Prod'													  , .T. }, ; //X3_DESCSPA
	{ 'Prod Measure Unit'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('SAH')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "If (Inclui,' ',Posicione('SB1',1,xFilial('SB1')+NKG->NKG_CODPRO,'B1_UM'))" , .F. }, ; //X3_RELACAO
	{ 'SAH'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "Posicione('SB1',1,xFilial('SB1')+NKG->NKG_CODPRO,'B1_UM')"			 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '19'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_DOCSER'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Serie'																 , .F. }, ; //X3_TITULO
	{ 'Serie'																 , .T. }, ; //X3_TITSPA
	{ 'Series'																  , .T. }, ; //X3_TITENG
	{ 'Serie do Documento Fiscal'											 , .F. }, ; //X3_DESCRIC
	{ 'Serie documento fiscal'												  , .T. }, ; //X3_DESCSPA
	{ 'Fiscal Document Series'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '20'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_DOCNUM'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 9																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Documento'															 , .F. }, ; //X3_TITULO
	{ 'Documento'															 , .T. }, ; //X3_TITSPA
	{ 'Document'															  , .T. }, ; //X3_TITENG
	{ 'Numero do Documento Fisca'											 , .F. }, ; //X3_DESCRIC
	{ 'Número documento fiscal'												  , .T. }, ; //X3_DESCSPA
	{ 'Fiscal Document Number'												 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '21'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_DOCEMI'															 , .F. }, ; //X3_CAMPO
	{ 'D'																	 , .F. }, ; //X3_TIPO
	{ 8																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Transacao'															 , .F. }, ; //X3_TITULO
	{ 'Transacción'															 , .T. }, ; //X3_TITSPA
	{ 'Transaction'															  , .T. }, ; //X3_TITENG
	{ 'Data de Transacao'													 , .F. }, ; //X3_DESCRIC
	{ 'Fecha de transacción'												  , .T. }, ; //X3_DESCSPA
	{ 'Transaction Date'													 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '22'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_SERORI'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Ser.Orig.'															 , .F. }, ; //X3_TITULO
	{ 'Ser.Orig.'															 , .T. }, ; //X3_TITSPA
	{ 'Sourc Series'														  , .T. }, ; //X3_TITENG
	{ 'Serie do Documento Fiscal'											 , .F. }, ; //X3_DESCRIC
	{ 'Serie documento fiscal'												  , .T. }, ; //X3_DESCSPA
	{ 'Fiscal Document Series'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '23'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_NFORI'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 9																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Doc.Orig.'															 , .F. }, ; //X3_TITULO
	{ 'Doc.Orig.'															 , .T. }, ; //X3_TITSPA
	{ 'Sour Doc'															  , .T. }, ; //X3_TITENG
	{ 'Numero do Documento Fisca'											 , .F. }, ; //X3_DESCRIC
	{ 'Número documento fiscal'												  , .T. }, ; //X3_DESCSPA
	{ 'Fiscal Document Number'												 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '24'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_DATCAL'															 , .F. }, ; //X3_CAMPO
	{ 'D'																	 , .F. }, ; //X3_TIPO
	{ 8																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Dt.Calculo'															 , .F. }, ; //X3_TITULO
	{ 'Fch. Cálculo'														 , .T. }, ; //X3_TITSPA
	{ 'Calc Date'															  , .T. }, ; //X3_TITENG
	{ 'Data Calculo Servico'												 , .F. }, ; //X3_DESCRIC
	{ 'Fecha cálculo servicio'												  , .T. }, ; //X3_DESCSPA
	{ 'Service Calculation Date'											 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '25'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_CODTSE'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 6																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Tab.Servico'															 , .F. }, ; //X3_TITULO
	{ 'Tab.Servicio'														 , .T. }, ; //X3_TITSPA
	{ 'Serv Table'															  , .T. }, ; //X3_TITENG
	{ 'Codigo da Tabela de Servi'											 , .F. }, ; //X3_DESCRIC
	{ 'Cód. Tabla Servicio'													  , .T. }, ; //X3_DESCSPA
	{ 'Service Table Code'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NKP',M->NKP_CODTSE).or.Vazio()"							 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NKP'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '26'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_ITETSE'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Seq.Serv.'															 , .F. }, ; //X3_TITULO
	{ 'Sec.Serv.'															 , .T. }, ; //X3_TITSPA
	{ 'Serv Seq'															  , .T. }, ; //X3_TITENG
	{ 'Sequencia Tabela de Servi'											 , .F. }, ; //X3_DESCRIC
	{ 'Secuencia Tabla Serv'												  , .T. }, ; //X3_DESCSPA
	{ 'Serv Table Sequence'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '27'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_CODDES'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Despesa'																 , .F. }, ; //X3_TITULO
	{ 'Gastos'																 , .T. }, ; //X3_TITSPA
	{ 'Expense'																  , .T. }, ; //X3_TITENG
	{ 'Codigo do Tipo da Despesa'											 , .F. }, ; //X3_DESCRIC
	{ 'Cód. Tipo de gastos'													  , .T. }, ; //X3_DESCSPA
	{ 'Expense Type Code'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NJT')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'NJT'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '28'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_DESDES'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 40																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Descricao'															 , .F. }, ; //X3_TITULO
	{ 'Descripción'															 , .T. }, ; //X3_TITSPA
	{ 'Description'															  , .T. }, ; //X3_TITENG
	{ 'Descricao do Tipo da Desp'											 , .F. }, ; //X3_DESCRIC
	{ 'Descrip. Tipo gastos'												  , .T. }, ; //X3_DESCSPA
	{ 'Expense Type Description'											 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '29'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_FATGER'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Fato Gerador'														 , .F. }, ; //X3_TITULO
	{ 'Hecho Gener'															 , .T. }, ; //X3_TITSPA
	{ 'Gener Fact'															  , .T. }, ; //X3_TITENG
	{ 'Fato Gerador'														 , .F. }, ; //X3_DESCRIC
	{ 'Hecho generador'														  , .T. }, ; //X3_DESCSPA
	{ 'Generator Fact'														 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('012')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'1'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ '0=Entrada;1=Saida;2=Saldo'											 , .F. }, ; //X3_CBOX
	{ '0=Entrada;1=Salida;2=Saldo'											 , .T. }, ; //X3_CBOXSPA
	{ '0=Inflow;1=Outflow;2=Balance'										 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '30'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_PERCOB'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Per.Cobranca'														 , .F. }, ; //X3_TITULO
	{ 'Per.Cobranza'														 , .T. }, ; //X3_TITSPA
	{ 'Collect Peri'														  , .T. }, ; //X3_TITENG
	{ 'Periodicidade Cobranca'												 , .F. }, ; //X3_DESCRIC
	{ 'Periodicidad cobranza'												  , .T. }, ; //X3_DESCSPA
	{ 'Collection Periodicity'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('012')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'0'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ '0=Diario;1=Quinzenal;2=Mensal'										 , .F. }, ; //X3_CBOX
	{ '0=Diario;1=Quincenal;2=Mensual'										 , .T. }, ; //X3_CBOXSPA
	{ '0=Daily;1=Fortnightly;2=Monthly'										 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '31'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_DATINI'															 , .F. }, ; //X3_CAMPO
	{ 'D'																	 , .F. }, ; //X3_TIPO
	{ 8																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Dt.Ini.'																 , .F. }, ; //X3_TITULO
	{ 'Fch.Ini.'															 , .T. }, ; //X3_TITSPA
	{ 'Start Date'															  , .T. }, ; //X3_TITENG
	{ 'Data Inicio'															 , .F. }, ; //X3_DESCRIC
	{ 'Fecha inicial'														  , .T. }, ; //X3_DESCSPA
	{ 'Start Date'															 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '32'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_DATFIM'															 , .F. }, ; //X3_CAMPO
	{ 'D'																	 , .F. }, ; //X3_TIPO
	{ 8																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Dt.Fin.'																 , .F. }, ; //X3_TITULO
	{ 'Fch.Fin.'															 , .T. }, ; //X3_TITSPA
	{ 'End Date'															  , .T. }, ; //X3_TITENG
	{ 'Data Final'															 , .F. }, ; //X3_DESCRIC
	{ 'Fecha final'															  , .T. }, ; //X3_DESCSPA
	{ 'End Date'															 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '33'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_QTDPER'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 9																		 , .F. }, ; //X3_TAMANHO
	{ 5																		 , .F. }, ; //X3_DECIMAL
	{ 'Qtd.Per.'															 , .F. }, ; //X3_TITULO
	{ 'Cant.Per.'															 , .T. }, ; //X3_TITSPA
	{ 'Per Qty'																  , .T. }, ; //X3_TITENG
	{ 'Quantidade Periodos'													 , .F. }, ; //X3_DESCRIC
	{ 'Cantidad períodos'													  , .T. }, ; //X3_DESCSPA
	{ 'Number of Periods'													 , .T. }, ; //X3_DESCENG
	{ '@E 999.99999'														 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '34'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_PERRET'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 9																		 , .F. }, ; //X3_TAMANHO
	{ 5																		 , .F. }, ; //X3_DECIMAL
	{ '% Ret'																 , .F. }, ; //X3_TITULO
	{ '% Ret'																 , .T. }, ; //X3_TITSPA
	{ '% Withh'																  , .T. }, ; //X3_TITENG
	{ 'Percentual de Retencao'												 , .F. }, ; //X3_DESCRIC
	{ 'Porcentaje de retención'												  , .T. }, ; //X3_DESCSPA
	{ 'Withholding Percentage'												 , .T. }, ; //X3_DESCENG
	{ '@E 999.99999'														 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '35'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_TIPRET'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Tip.Ret.'															 , .F. }, ; //X3_TITULO
	{ 'Tip.Ret.'															 , .T. }, ; //X3_TITSPA
	{ 'Withh Tp'															  , .T. }, ; //X3_TITENG
	{ 'Tipo Retencao'														 , .F. }, ; //X3_DESCRIC
	{ 'Tipo retención'														  , .T. }, ; //X3_DESCSPA
	{ 'Withholding Type'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('01')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'0'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ '0=Quebra Tecnica;1=Cobranca'											 , .F. }, ; //X3_CBOX
	{ '0=Salto Técnica;1=Cobro'												 , .T. }, ; //X3_CBOXSPA
	{ '0=Technical Break;1=Billing'											 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '36'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_VALTAR'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 15																	 , .F. }, ; //X3_TAMANHO
	{ 5																		 , .F. }, ; //X3_DECIMAL
	{ 'Val.Tarifa'															 , .F. }, ; //X3_TITULO
	{ 'Val.Tarifa'															 , .T. }, ; //X3_TITSPA
	{ 'Task Value'															  , .T. }, ; //X3_TITENG
	{ 'Valor Tarifa'														 , .F. }, ; //X3_DESCRIC
	{ 'Valor tarifa'														  , .T. }, ; //X3_DESCSPA
	{ 'Task Value'															 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99999'												 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '37'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_UMTAR'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 2																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'UM Tar.'																 , .F. }, ; //X3_TITULO
	{ 'UM Tar.'																 , .T. }, ; //X3_TITSPA
	{ 'Task MU'																  , .T. }, ; //X3_TITENG
	{ 'Unidade de Medida Tarifa'											 , .F. }, ; //X3_DESCRIC
	{ 'Unidad de medida tarifa'												  , .T. }, ; //X3_DESCSPA
	{ 'Task Measure Unit'													 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('SAH')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ 'SAH'																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '38'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_QTDBAS'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qtd. Base'															 , .F. }, ; //X3_TITULO
	{ 'Cant. Base'															 , .T. }, ; //X3_TITSPA
	{ 'Base Qty'															  , .T. }, ; //X3_TITENG
	{ 'Quantidade Base Calculo'												 , .F. }, ; //X3_DESCRIC
	{ 'Cantidad base cálculo'												  , .T. }, ; //X3_DESCSPA
	{ 'Calculation Base Quantity'											 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '39'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_VLTARC'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Val.Ser.Calc'														 , .F. }, ; //X3_TITULO
	{ 'Val.Ser.Cálc'														 , .T. }, ; //X3_TITSPA
	{ 'Calc.Serv.Vl'														  , .T. }, ; //X3_TITENG
	{ 'Valor Calculado Servico'												 , .F. }, ; //X3_DESCRIC
	{ 'Valor calculado servicio'											  , .T. }, ; //X3_DESCSPA
	{ 'Service Calculated Value'											 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '40'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_VALSER'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Val.Servico'															 , .F. }, ; //X3_TITULO
	{ 'Val.Servicio'														 , .T. }, ; //X3_TITSPA
	{ 'Service Val'															  , .T. }, ; //X3_TITENG
	{ 'Valor Servico'														 , .F. }, ; //X3_DESCRIC
	{ 'Valor servicio'														  , .T. }, ; //X3_DESCSPA
	{ 'Service Value'														 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '41'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_QTRETC'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qtd.Ret.Calc'														 , .F. }, ; //X3_TITULO
	{ 'Cant.Ret.Cal'														 , .T. }, ; //X3_TITSPA
	{ 'Calc.Withh.Q'														  , .T. }, ; //X3_TITENG
	{ 'Quantidade Calculada Rete'											 , .F. }, ; //X3_DESCRIC
	{ 'Cantidad calculada Reten'											  , .T. }, ; //X3_DESCSPA
	{ 'Quantity Calc Withholding'											 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '42'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_QTDRET'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Qtd.Reten.'															 , .F. }, ; //X3_TITULO
	{ 'Cant.Reten.'															 , .T. }, ; //X3_TITSPA
	{ 'Withh.Qty'															  , .T. }, ; //X3_TITENG
	{ 'Quantidade Retencao'													 , .F. }, ; //X3_DESCRIC
	{ 'Cantidad retención'													  , .T. }, ; //X3_DESCSPA
	{ 'Withholding Quantity'												 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '3'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '43'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_QTDAJU'															 , .F. }, ; //X3_CAMPO
	{ 'N'																	 , .F. }, ; //X3_TIPO
	{ 12																	 , .F. }, ; //X3_TAMANHO
	{ 2																		 , .F. }, ; //X3_DECIMAL
	{ 'Valor Ajuste'														 , .F. }, ; //X3_TITULO
	{ 'Valor ajuste'														 , .T. }, ; //X3_TITSPA
	{ 'Adjust Vl'															  , .T. }, ; //X3_TITENG
	{ 'Valor/Quantidade Ajuste'												 , .F. }, ; //X3_DESCRIC
	{ 'Valor/Cantidad ajuste'												  , .T. }, ; //X3_DESCSPA
	{ 'Value/Quantity Adjust'												 , .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ 'A'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '44'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_OBSAJU'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 128																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Obs.Ajuste'															 , .F. }, ; //X3_TITULO
	{ 'Obs.Ajuste'															 , .T. }, ; //X3_TITSPA
	{ 'Adjust Note'															  , .T. }, ; //X3_TITENG
	{ 'Observacao Ajuste'													 , .F. }, ; //X3_DESCRIC
	{ 'Observac. Ajuste'													  , .T. }, ; //X3_DESCSPA
	{ 'Adjust Note'															 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'N'																	 , .F. }, ; //X3_BROWSE
	{ ''																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '2'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '45'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_APROV'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Avaliacao'															 , .F. }, ; //X3_TITULO
	{ 'Evaluación'															 , .T. }, ; //X3_TITSPA
	{ 'Evaluation'															  , .T. }, ; //X3_TITENG
	{ 'Avaliacao'															 , .F. }, ; //X3_DESCRIC
	{ 'Evaluación'															  , .T. }, ; //X3_DESCSPA
	{ 'Evaluation'															 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('01')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'0'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ '0=Pendente;1=Aprovado'												 , .F. }, ; //X3_CBOX
	{ '0=Pendiente;1=Aprobado'												 , .T. }, ; //X3_CBOXSPA
	{ '0=Pending;1=Approved'												 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '46'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_STATUS'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 1																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Status'																 , .F. }, ; //X3_TITULO
	{ 'Estatus'																 , .T. }, ; //X3_TITSPA
	{ 'Status'																  , .T. }, ; //X3_TITENG
	{ 'Status da Tarifa'													 , .F. }, ; //X3_DESCRIC
	{ 'Estatus de la tarifa'												  , .T. }, ; //X3_DESCSPA
	{ 'Rate Status'															 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ "Pertence('012349')"													 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "'0'"																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ '0=Pendente;1=Atualizado;2=Confirmado;3=Bonificado;4=Negoc.Pend.;9=Simulado' , .F. }, ; //X3_CBOX
	{ '0=Pendiente;1=Actualizado;2=Confirmado;3=Bonificado;4=Negoc.Pend.;9=Simulado' , .T. }, ; //X3_CBOXSPA
	{ '0=Pending;1=Updated;2=Confirmed;3=Bonus granted;4=Pend.Business;9=Simulated' , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '1'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '47'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_FECSER'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 8																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Fech.Ser.'															 , .F. }, ; //X3_TITULO
	{ 'Fech.Ser.'															 , .T. }, ; //X3_TITSPA
	{ 'Ser Clos'															  , .T. }, ; //X3_TITENG
	{ 'Numero Fechamento Servico'											 , .F. }, ; //X3_DESCRIC
	{ 'Número cierre de servicio'											  , .T. }, ; //X3_DESCSPA
	{ 'Service Closing Number'												 , .T. }, ; //X3_DESCENG
	{ '@!'																	 , .F. }, ; //X3_PICTURE
	{ "ExistCpo('NKS')"														 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ ''																	 , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(128)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ ''																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ ''																	 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '3'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '48'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_NFSER'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 9																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Doc.Serv.'															 , .F. }, ; //X3_TITULO
	{ 'Doc.Serv.'															 , .T. }, ; //X3_TITSPA
	{ 'Serv Doc'															  , .T. }, ; //X3_TITENG
	{ 'Numero do Documento Fisca'											 , .F. }, ; //X3_DESCRIC
	{ 'Número documento fiscal'												  , .T. }, ; //X3_DESCSPA
	{ 'Tax Document Number'													 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "If (Inclui,' ',Posicione('NKS',1,xFilial('NKS')+NKG->NKG_FECSER,'NKS_DOCNUM'))" , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "Posicione('NKS',1,xFilial('NKS')+NKG->NKG_FECSER,'NKS_DOCNUM')"		 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '3'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '49'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_SNFSER'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 3																		 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Ser.Doc.Serv'														 , .F. }, ; //X3_TITULO
	{ 'Ser.Doc.Serv'														 , .T. }, ; //X3_TITSPA
	{ 'Serv.Doc.Ser'														  , .T. }, ; //X3_TITENG
	{ 'Serie do Documento Fiscal'											 , .F. }, ; //X3_DESCRIC
	{ 'Serie documento fiscal'												  , .T. }, ; //X3_DESCSPA
	{ 'Fiscal Document Series'												 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "If (Inclui,' ',Posicione('NKS',1,xFilial('NKS')+NKG->NKG_FECSER,'NKS_DOCSER'))" , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "Posicione('NKS',1,xFilial('NKS')+NKG->NKG_FECSER,'NKS_DOCSER')"		 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '3'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
	{ 'S'																	, .F. }} ) //X3_PYME

aAdd( aSX3, { ;
	{ 'NKG'																	 , .F. }, ; //X3_ARQUIVO
	{ '50'																	 , .F. }, ; //X3_ORDEM
	{ 'NKG_ROMRET'															 , .F. }, ; //X3_CAMPO
	{ 'C'																	 , .F. }, ; //X3_TIPO
	{ 10																	 , .F. }, ; //X3_TAMANHO
	{ 0																		 , .F. }, ; //X3_DECIMAL
	{ 'Rom. Ret'															 , .F. }, ; //X3_TITULO
	{ 'Lis.Emb.Ret.'														 , .T. }, ; //X3_TITSPA
	{ 'Ret Pack Lis'														  , .T. }, ; //X3_TITENG
	{ 'Codigo do Romaneio Retorn'											 , .F. }, ; //X3_DESCRIC
	{ 'Código Lista Embarq. Ret.'											  , .T. }, ; //X3_DESCSPA
	{ 'Return Packing List Code'											 , .T. }, ; //X3_DESCENG
	{ ''																	 , .F. }, ; //X3_PICTURE
	{ ''																	 , .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					 , .F. }, ; //X3_USADO
	{ "If (Inclui,' ',Posicione('NKS',1,xFilial('NKS')+NKG->NKG_FECSER,'NKS_CODROM'))" , .F. }, ; //X3_RELACAO
	{ ''																	 , .F. }, ; //X3_F3
	{ 1																		 , .F. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													 , .F. }, ; //X3_RESERV
	{ ''																	 , .F. }, ; //X3_CHECK
	{ ''																	 , .F. }, ; //X3_TRIGGER
	{ ''																	 , .F. }, ; //X3_PROPRI
	{ 'S'																	 , .F. }, ; //X3_BROWSE
	{ 'V'																	 , .F. }, ; //X3_VISUAL
	{ 'V'																	 , .F. }, ; //X3_CONTEXT
	{ ''																	 , .F. }, ; //X3_OBRIGAT
	{ ''																	 , .F. }, ; //X3_VLDUSER
	{ ''																	 , .F. }, ; //X3_CBOX
	{ ''																	 , .T. }, ; //X3_CBOXSPA
	{ ''																	 , .T. }, ;  //X3_CBOXENG
	{ ''																	 , .F. }, ; //X3_PICTVAR
	{ ''																	 , .F. }, ; //X3_WHEN
	{ "Posicione('NKS',1,xFilial('NKS')+NKG->NKG_FECSER,'NKS_CODROM')"		 , .F. }, ; //X3_INIBRW
	{ ''																	 , .F. }, ; //X3_GRPSXG
	{ '3'																	 , .F. }, ; //X3_FOLDER
	{ ''																	 , .F. }, ; //X3_CONDSQL
	{ ''																	 , .F. }, ; //X3_CHKSQL
	{ 'N'																	 , .F. }, ; //X3_IDXSRV
	{ ''																	 , .F. }, ; //X3_ORTOGRA
	{ ''																	 , .F. }, ; //X3_TELA
	{ '1'																	 , .F. }, ; //X3_POSLGT
	{ 'N'																	 , .F. }, ; //X3_IDXFLD
	{ ''																	 , .F. }, ; //X3_AGRUP
	{ 'N'																	 , .F. }, ; //X3_MODAL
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
