#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDJUR.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} UPDPFS17
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  29/05/2014
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function UPDPFS17( cEmpAmb, cFilAmb )

Local   aSay      := {}
Local   aButton   := {}
Local   aMarcadas := {}
Local   cTitulo   := STR0001 //"ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"
Local   cDesc1    := STR0002 //"Esta rotina tem como função fazer  a atualização  dos dicionários do Sistema ( SX?/SIX )"
Local   cDesc2    := STR0003 //"Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros"
Local   cDesc3    := STR0004 //"usuários  ou  jobs utilizando  o sistema.  É EXTREMAMENTE recomendavél  que  se  faça um"
Local   cDesc4    := STR0005 //"BACKUP  dos DICIONÁRIOS  e da  BASE DE DADOS antes desta atualização, para que caso "
Local   cDesc5    := STR0006 //"ocorram eventuais falhas, esse backup possa ser restaurado."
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
		If lAuto .OR. MsgNoYes( STR0007, cTitulo ) //"Confirma a atualização dos dicionários ?"
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, STR0008, STR0009, .F. ) //"Atualizando"###"Aguarde, atualizando ..."
			oProcess:Activate()

			If lAuto
				If lOk
					MsgStop( STR0011, "UPDPFS17" ) //"Atualização Realizada."
				Else
					MsgStop( STR0011, "UPDPFS17" ) //"Atualização não Realizada."
				EndIf
				dbCloseAll()
			Else
				If lOk
					Final( STR0010 ) //"Atualização Concluída."
				Else
					Final( STR0011 ) //"Atualização não Realizada."
				EndIf
			EndIf

		Else
			MsgStop( STR0011, "UPDPFS17" ) //"Atualização não Realizada."

		EndIf

	Else
		MsgStop( STR0011, "UPDPFS17" ) //"Atualização não Realizada."

	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  29/05/2014
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSTProc( lEnd, aMarcadas )
Local   aInfo     := {}
Local   aRecnoSM0 := {}
Local   cAux      := ""
Local   cFile     := ""
Local   cFileLog  := ""
Local   cMask     := STR0012 + "(*.TXT)|*.txt|" //"Arquivos Texto"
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
				MsgStop( STR0013 + aRecnoSM0[nI][2] + STR0014 ) //"Atualização da empresa "###" não efetuada."
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += STR0015 + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF //"Empresa : "

			oProcess:SetRegua1( 8 )

			//------------------------------------
			// Atualiza o dicionário SX3
			//------------------------------------
			FSAtuSX3( @cTexto )

			oProcess:IncRegua1( STR0018 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de dados"
			oProcess:IncRegua2( STR0019 ) //"Atualizando campos/índices"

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
					MsgStop( STR0020 + aArqUpd[nX] + STR0021, STR0022 ) //"Ocorreu um erro desconhecido durante a atualização da tabela : "###". Verifique a integridade do dicionário e da tabela."###"ATENÇÃO"
					cTexto += STR0023 + aArqUpd[nX] + CRLF //"Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : "
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX

			//------------------------------------
			// Atualiza os helps
			//------------------------------------
			oProcess:IncRegua1( STR0031 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Helps de Campo"
			FSAtuHlp( @cTexto )

			RpcClearEnv()

		Next nI

		If MyOpenSm0(.T.)

			cAux += Replicate( "-", 128 ) + CRLF
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += STR0032 + CRLF //"LOG DA ATUALIZAÇÃO DOS DICIONÁRIOS"
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF
			cAux += STR0033 + CRLF //" Dados Ambiente"
			cAux += " --------------------"  + CRLF
			cAux += STR0034 + cEmpAnt + "/" + cFilAnt  + CRLF //" Empresa / Filial...: "
			cAux += STR0035 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF //" Nome Empresa.......: "
			cAux += STR0036 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF //" Nome Filial........: "
			cAux += STR0037 + DtoC( dDataBase )  + CRLF //" DataBase...........: "
			cAux += STR0038 + DtoC( Date() )  + " / " + Time()  + CRLF //" Data / Hora Ínicio.: "
			cAux += STR0039 + GetEnvServer()  + CRLF //" Environment........: "
			cAux += STR0040 + GetSrvProfString( "StartPath", "" )  + CRLF //" StartPath..........: "
			cAux += STR0041 + GetSrvProfString( "RootPath" , "" )  + CRLF //" RootPath...........: "
			cAux += STR0042 + GetVersao(.T.)  + CRLF //" Versão.............: "
			cAux += STR0043 + __cUserId + " " +  cUserName + CRLF //" Usuário TOTVS .....: "
			cAux += STR0044 + GetComputerName() + CRLF //" Computer Name......: "

			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				cAux += " "  + CRLF
				cAux += STR0045 + CRLF //" Dados Thread"
				cAux += " --------------------"  + CRLF
				cAux += STR0046 + aInfo[nPos][1] + CRLF //" Usuário da Rede....: "
				cAux += STR0047 + aInfo[nPos][2] + CRLF //" Estação............: "
				cAux += STR0048 + aInfo[nPos][5] + CRLF //" Programa Inicial...: "
				cAux += STR0039 + aInfo[nPos][6] + CRLF //" Environment........: "
				cAux += STR0049 + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) )  + CRLF //" Conexão............: "
			EndIf
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF

			cTexto := cAux + cTexto + CRLF

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += STR0050 + DtoC( Date() ) + " / " + Time()  + CRLF //" Data / Hora Final.: "
			cTexto += Replicate( "-", 128 ) + CRLF

			cFileLog := MemoWrite( CriaTrab( , .F. ) + ".log", cTexto )

			Define Font oFont Name "Mono AS" Size 5, 12

			Define MsDialog oDlg Title STR0051 From 3, 0 to 340, 417 Pixel //"Atualização concluida."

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
@since  29/05/2014
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX3( cTexto )
Local aEstrut   := {}
Local aSX3      := {}
Local cAlias    := ""
Local cAliasAtu := ""
Local cMsg      := ""
Local cSeqAtu   := ""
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

cTexto  += STR0055 + " SX3" + CRLF + CRLF //"Ínicio da Atualização"

aEstrut := { { "X3_ARQUIVO", 0 }, { "X3_ORDEM"  , 0 }, { "X3_CAMPO"  , 0 }, { "X3_TIPO"   , 0 }, { "X3_TAMANHO", 0 }, { "X3_DECIMAL", 0 }, ;
             { "X3_TITULO" , 0 }, { "X3_TITSPA" , 0 }, { "X3_TITENG" , 0 }, { "X3_DESCRIC", 0 }, { "X3_DESCSPA", 0 }, { "X3_DESCENG", 0 }, ;
             { "X3_PICTURE", 0 }, { "X3_VALID"  , 0 }, { "X3_USADO"  , 0 }, { "X3_RELACAO", 0 }, { "X3_F3"     , 0 }, { "X3_NIVEL"  , 0 }, ;
             { "X3_RESERV" , 0 }, { "X3_CHECK"  , 0 }, { "X3_TRIGGER", 0 }, { "X3_PROPRI" , 0 }, { "X3_BROWSE" , 0 }, { "X3_VISUAL" , 0 }, ;
             { "X3_CONTEXT", 0 }, { "X3_OBRIGAT", 0 }, { "X3_VLDUSER", 0 }, { "X3_CBOX"   , 0 }, { "X3_CBOXSPA", 0 }, { "X3_CBOXENG", 0 }, ;
             { "X3_PICTVAR", 0 }, { "X3_WHEN"   , 0 }, { "X3_INIBRW" , 0 }, { "X3_GRPSXG" , 0 }, { "X3_FOLDER" , 0 }, { "X3_PYME"   , 0 }, ;
             { "X3_AGRUP"  , 0 } }

aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )

//
// --- ATENÇÃO ---
// Coloque .F. na 2a. posição de cada elemento do array, para os dados do SX3
// que não serão atualizados quando o campo já existir.
//

//
// Campos Tabela SA1
//
aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '14'																	, .T. }, ; //X3_ORDEM
	{ 'A1_NATUREZ'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 10																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Natureza'															, .T. }, ; //X3_TITULO
	{ 'Modalidad'															, .T. }, ; //X3_TITSPA
	{ 'Class'																, .T. }, ; //X3_TITENG
	{ 'Codigo da Nat Financeira'											, .T. }, ; //X3_DESCRIC
	{ 'Cod de la Mod Financiera'											, .T. }, ; //X3_DESCSPA
	{ 'Financ.Class Code'													, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(236) + Chr(129) + Chr(128) + ;
	Chr(139) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(131) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'SED'																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(130) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ 'FinVldNat( .F. )'													, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '2'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '22'																	, .T. }, ; //X3_ORDEM
	{ 'A1_ENDCOB'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 40																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'End.Cobranca'														, .T. }, ; //X3_TITULO
	{ 'Dir.Cobranza'														, .T. }, ; //X3_TITSPA
	{ 'Collec.Addr.'														, .T. }, ; //X3_TITENG
	{ 'End.de cobr. do cliente'												, .T. }, ; //X3_DESCRIC
	{ 'Dir. de cobr. del cliente'											, .T. }, ; //X3_DESCSPA
	{ 'Custm.Collec.Address'												, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(236) + Chr(128) + Chr(128) + ;
	Chr(139) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(147) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ 'Vazio().Or.texto()'													, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '2'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '25'																	, .T. }, ; //X3_ORDEM
	{ 'A1_ENDREC'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 40																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'End.Recebto'															, .T. }, ; //X3_TITULO
	{ 'Dir.Cobro'															, .T. }, ; //X3_TITSPA
	{ 'Receiv.Addr.'														, .T. }, ; //X3_TITENG
	{ 'End.de Receb. do cliente'											, .T. }, ; //X3_DESCRIC
	{ 'Dir. de cobr. del cliente'											, .T. }, ; //X3_DESCSPA
	{ 'Custm.Receiv.Address'												, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(236) + Chr(128) + Chr(128) + ;
	Chr(139) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(147) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ 'Vazio().Or.texto()'													, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '2'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '26'																	, .T. }, ; //X3_ORDEM
	{ 'A1_ENDENT'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 40																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'End.Entrega'															, .T. }, ; //X3_TITULO
	{ 'Direcc.Entre'														, .T. }, ; //X3_TITSPA
	{ 'Dil.Address'															, .T. }, ; //X3_TITENG
	{ 'End.de entr. do cliente'												, .T. }, ; //X3_DESCRIC
	{ 'Dir.de entr. del cliente'											, .T. }, ; //X3_DESCSPA
	{ 'Customer del.address'												, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(236) + Chr(128) + Chr(128) + ;
	Chr(139) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(131) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(146) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ 'texto()'																, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '3'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '33'																	, .T. }, ; //X3_ORDEM
	{ 'A1_VEND'																, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Vendedor'															, .T. }, ; //X3_TITULO
	{ 'Vendedor'															, .T. }, ; //X3_TITSPA
	{ 'Seller'																, .T. }, ; //X3_TITENG
	{ 'Codigo do Vendedor'													, .T. }, ; //X3_DESCRIC
	{ 'Codigo del Vendedor'													, .T. }, ; //X3_DESCSPA
	{ 'Seller Code'															, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'vazio().or.existcpo("SA3")'											, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(147) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'SA3'																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '2'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '35'																	, .T. }, ; //X3_ORDEM
	{ 'A1_REGIAO'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Regiao'																, .T. }, ; //X3_TITULO
	{ 'Region'																, .T. }, ; //X3_TITSPA
	{ 'Area'																, .T. }, ; //X3_TITENG
	{ 'Regiao do Cliente'													, .T. }, ; //X3_DESCRIC
	{ 'Region del Cliente'													, .T. }, ; //X3_DESCSPA
	{ 'Customer Region'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(131) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(146) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '4'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '43'																	, .T. }, ; //X3_ORDEM
	{ 'A1_TPFRET'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Tipo Frete'															, .T. }, ; //X3_TITULO
	{ 'Tipo Flete'															, .T. }, ; //X3_TITSPA
	{ 'Freight Type'														, .T. }, ; //X3_TITENG
	{ 'Tipo de Frete do cliente'											, .T. }, ; //X3_DESCRIC
	{ 'Tipo de Flete del cliente'											, .T. }, ; //X3_DESCSPA
	{ 'Freight Type'														, .T. }, ; //X3_DESCENG
	{ '!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(128) + ;
	Chr(139) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(147) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ 'pertence("CF")'														, .F. }, ; //X3_VLDUSER
	{ 'C=CIF;F=FOB'															, .T. }, ; //X3_CBOX
	{ 'C=CIF;F=FOB'															, .T. }, ; //X3_CBOXSPA
	{ 'C=CIF;F=FOB'															, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '2'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '45'																	, .T. }, ; //X3_ORDEM
	{ 'A1_DESC'																, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 2																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Desconto'															, .T. }, ; //X3_TITULO
	{ 'Descuento'															, .T. }, ; //X3_TITSPA
	{ 'Discount'															, .T. }, ; //X3_TITENG
	{ 'Desconto ao cliente'													, .T. }, ; //X3_DESCRIC
	{ 'Descuento al Cliente'												, .T. }, ; //X3_DESCSPA
	{ 'Discount to Customer'												, .T. }, ; //X3_DESCENG
	{ '99'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(131) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(154) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ 'Positivo()'															, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '4'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '46'																	, .T. }, ; //X3_ORDEM
	{ 'A1_PRIOR'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Prioridade'															, .T. }, ; //X3_TITULO
	{ 'Prioridad'															, .T. }, ; //X3_TITSPA
	{ 'Priority'															, .T. }, ; //X3_TITENG
	{ 'Prioridade do cliente'												, .T. }, ; //X3_DESCRIC
	{ 'Prioridad del Cliente'												, .T. }, ; //X3_DESCSPA
	{ 'Customer Priority'													, .T. }, ; //X3_DESCENG
	{ '9'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(128) + ;
	Chr(139) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(131) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(130) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ 'entre("1","5")'														, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '4'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '49'																	, .T. }, ; //X3_ORDEM
	{ 'A1_VENCLC'															, .T. }, ; //X3_CAMPO
	{ 'D'																	, .T. }, ; //X3_TIPO
	{ 8																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Venc.Lim.Cre'														, .T. }, ; //X3_TITULO
	{ 'Venc.Lim.Cre'														, .T. }, ; //X3_TITSPA
	{ 'Mat. Date'															, .T. }, ; //X3_TITENG
	{ 'Vencimento do Lim. Credit'											, .T. }, ; //X3_DESCRIC
	{ 'Vencimiento del Lim.Cred.'											, .T. }, ; //X3_DESCSPA
	{ 'Maturity of Credit Limit'											, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(130) + Chr(128) + Chr(128) + ;
	Chr(131) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '4'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '53'																	, .T. }, ; //X3_ORDEM
	{ 'A1_MSALDO'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 16																	, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ 'Maior Saldo'															, .T. }, ; //X3_TITULO
	{ 'Mayor Saldo'															, .T. }, ; //X3_TITSPA
	{ 'HighestBalnc'														, .T. }, ; //X3_TITENG
	{ 'Maior Saldo do cliente'												, .T. }, ; //X3_DESCRIC
	{ 'Mayor Saldo del Cliente'												, .T. }, ; //X3_DESCSPA
	{ 'Highest Balance of Client'											, .T. }, ; //X3_DESCENG
	{ '@E 9,999,999,999,999.99'												, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(147) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '2'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '54'																	, .T. }, ; //X3_ORDEM
	{ 'A1_MCOMPRA'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 16																	, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ 'Maior Compra'														, .T. }, ; //X3_TITULO
	{ 'Mayor Compra'														, .T. }, ; //X3_TITSPA
	{ 'HghstPurchas'														, .T. }, ; //X3_TITENG
	{ 'Maior Compra do cliente'												, .T. }, ; //X3_DESCRIC
	{ 'Mayor Compra del Cliente'											, .T. }, ; //X3_DESCSPA
	{ 'Highest Client Purchase'												, .T. }, ; //X3_DESCENG
	{ '@E 9,999,999,999,999.99'												, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(147) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '2'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '55'																	, .T. }, ; //X3_ORDEM
	{ 'A1_METR'																, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 7																		, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ 'Media Atraso'														, .T. }, ; //X3_TITULO
	{ 'Promed Mora'															, .T. }, ; //X3_TITSPA
	{ 'Aver.Arrears'														, .T. }, ; //X3_TITENG
	{ 'Méd.de atrasos do cliente'											, .T. }, ; //X3_DESCRIC
	{ 'Promedio Mora del Cliente'											, .T. }, ; //X3_DESCSPA
	{ 'Customer Average Arrears'											, .T. }, ; //X3_DESCENG
	{ '@E 9999.99'															, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(147) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '2'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '56'																	, .T. }, ; //X3_ORDEM
	{ 'A1_PRICOM'															, .T. }, ; //X3_CAMPO
	{ 'D'																	, .T. }, ; //X3_TIPO
	{ 8																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ '1a Compra'															, .T. }, ; //X3_TITULO
	{ '1a. Compra'															, .T. }, ; //X3_TITSPA
	{ '1st Purchase'														, .T. }, ; //X3_TITENG
	{ 'Data 1a Compra do cliente'											, .T. }, ; //X3_DESCRIC
	{ 'Fecha 1a.Compra de client'											, .T. }, ; //X3_DESCSPA
	{ '1st Customer Purchase Dt.'											, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(131) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(130) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '4'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '57'																	, .T. }, ; //X3_ORDEM
	{ 'A1_ULTCOM'															, .T. }, ; //X3_CAMPO
	{ 'D'																	, .T. }, ; //X3_TIPO
	{ 8																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Ult. Compra'															, .T. }, ; //X3_TITULO
	{ 'Ult. Compra'															, .T. }, ; //X3_TITSPA
	{ 'Last Purch.'															, .T. }, ; //X3_TITENG
	{ 'Data da ultima Compra'												, .T. }, ; //X3_DESCRIC
	{ 'Fecha de Ultima Compra'												, .T. }, ; //X3_DESCSPA
	{ 'Last Purchase Date'													, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(131) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(130) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '4'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '58'																	, .T. }, ; //X3_ORDEM
	{ 'A1_NROCOM'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 5																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Nro Compras'															, .T. }, ; //X3_TITULO
	{ 'Nro.Compras'															, .T. }, ; //X3_TITSPA
	{ 'Nr.Purch.'															, .T. }, ; //X3_TITENG
	{ 'Nro de compras do cliente'											, .T. }, ; //X3_DESCRIC
	{ 'Nro.de Compras del Client'											, .T. }, ; //X3_DESCSPA
	{ "Customer's Nbr. Purchases"											, .T. }, ; //X3_DESCENG
	{ '99999'																, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(147) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '2'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '59'																	, .T. }, ; //X3_ORDEM
	{ 'A1_FORMVIS'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Form. Visita'														, .T. }, ; //X3_TITULO
	{ 'Form.Visita'															, .T. }, ; //X3_TITSPA
	{ 'Visit Form.'															, .T. }, ; //X3_TITENG
	{ 'Formula da Visita'													, .T. }, ; //X3_DESCRIC
	{ 'Formula de la Visita'												, .T. }, ; //X3_DESCSPA
	{ 'Visit Formula'														, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ 'ExistCpo("SM4").Or.Vazio()'											, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(131) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'SM4'																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(130) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '4'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '60'																	, .T. }, ; //X3_ORDEM
	{ 'A1_TEMVIS'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Freq.Visitas'														, .T. }, ; //X3_TITULO
	{ 'Frec.Visitas'														, .T. }, ; //X3_TITSPA
	{ 'Visit Freq.'															, .T. }, ; //X3_TITENG
	{ 'Frequencia de Visitas'												, .T. }, ; //X3_DESCRIC
	{ 'Frecuencia de Visitas'												, .T. }, ; //X3_DESCSPA
	{ 'Rate of Visits'														, .T. }, ; //X3_DESCENG
	{ '999'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(131) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(146) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '4'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '61'																	, .T. }, ; //X3_ORDEM
	{ 'A1_ULTVIS'															, .T. }, ; //X3_CAMPO
	{ 'D'																	, .T. }, ; //X3_TIPO
	{ 8																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Ult. Visita'															, .T. }, ; //X3_TITULO
	{ 'Ult. Visita'															, .T. }, ; //X3_TITSPA
	{ 'Last Call'															, .T. }, ; //X3_TITENG
	{ 'Data da ultima Visita'												, .T. }, ; //X3_DESCRIC
	{ 'Fecha de Ultima Visita'												, .T. }, ; //X3_DESCSPA
	{ 'Date of Last Call'													, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(131) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(130) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '4'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '63'																	, .T. }, ; //X3_ORDEM
	{ 'A1_CLASVEN'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Classif.Vend'														, .T. }, ; //X3_TITULO
	{ 'Clasif.Venta'														, .T. }, ; //X3_TITSPA
	{ 'Sales Class'															, .T. }, ; //X3_TITENG
	{ 'Classificacao de Vendas'												, .T. }, ; //X3_DESCRIC
	{ 'Clasificacion de Ventas'												, .T. }, ; //X3_DESCSPA
	{ 'Sales Classification'												, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'Pertence("ABC")'														, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(131) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(130) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ 'A=Classe A;B=Classe B;C=Classe C'									, .T. }, ; //X3_CBOX
	{ 'A=Clase A;B=Clase B;C=Clase C'										, .T. }, ; //X3_CBOXSPA
	{ 'A=Class A;B=Class B;C=Class C'										, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '4'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '65'																	, .T. }, ; //X3_ORDEM
	{ 'A1_MENSAGE'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Mensagem'															, .T. }, ; //X3_TITULO
	{ 'Mensaje'																, .T. }, ; //X3_TITSPA
	{ 'Message'																, .T. }, ; //X3_TITENG
	{ 'Mensagem do cliente'													, .T. }, ; //X3_DESCRIC
	{ 'Mensaje del Cliente'													, .T. }, ; //X3_DESCSPA
	{ 'Customer Message'													, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(131) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'SM4'																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(130) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '4'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '66'																	, .T. }, ; //X3_ORDEM
	{ 'A1_SALDUP'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 16																	, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ 'Saldo Titulo'														, .T. }, ; //X3_TITULO
	{ 'Saldo Titulo'														, .T. }, ; //X3_TITSPA
	{ 'Bond Balance'														, .T. }, ; //X3_TITENG
	{ 'Saldo Duplic. do cliente'											, .T. }, ; //X3_DESCRIC
	{ 'Saldo Título del Cliente'											, .T. }, ; //X3_DESCSPA
	{ 'Balance of Client Bond'												, .T. }, ; //X3_DESCENG
	{ '@E 9,999,999,999,999.99'												, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(147) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '2'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '68'																	, .T. }, ; //X3_ORDEM
	{ 'A1_NROPAG'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 4																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Nro Pagtos'															, .T. }, ; //X3_TITULO
	{ 'Nro. Pagos'															, .T. }, ; //X3_TITSPA
	{ 'Nr. Payments'														, .T. }, ; //X3_TITENG
	{ 'Nro de Pagtos do cliente'											, .T. }, ; //X3_DESCRIC
	{ 'Nro. de Pagos del Cliente'											, .T. }, ; //X3_DESCSPA
	{ 'Customer Numb.of Payments'											, .T. }, ; //X3_DESCENG
	{ '999999'																, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(147) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '2'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '72'																	, .T. }, ; //X3_ORDEM
	{ 'A1_ATR'																, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 16																	, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ 'Atrasados'															, .T. }, ; //X3_TITULO
	{ 'Retrasos'															, .T. }, ; //X3_TITSPA
	{ 'Delayed'																, .T. }, ; //X3_TITENG
	{ 'Valor dos Atrasos'													, .T. }, ; //X3_DESCRIC
	{ 'Valor de los Retrasos'												, .T. }, ; //X3_DESCSPA
	{ 'Value of Delays'														, .T. }, ; //X3_DESCENG
	{ '@E 9,999,999,999,999.99'												, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(128) + ;
	Chr(139) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(147) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ 'positivo()'															, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '2'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '75'																	, .T. }, ; //X3_ORDEM
	{ 'A1_TITPROT'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Tit.Protest.'														, .T. }, ; //X3_TITULO
	{ 'Tit.Protest.'														, .T. }, ; //X3_TITSPA
	{ 'Bill Protest'														, .T. }, ; //X3_TITENG
	{ 'Titulos Protestados'													, .T. }, ; //X3_DESCRIC
	{ 'Titulos Protestados'													, .T. }, ; //X3_DESCSPA
	{ 'Bills Protested'														, .T. }, ; //X3_DESCENG
	{ '999'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(147) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ 'Positivo()'															, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '2'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '76'																	, .T. }, ; //X3_ORDEM
	{ 'A1_CHQDEVO'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Cheques Dev.'														, .T. }, ; //X3_TITULO
	{ 'Cheques Dev.'														, .T. }, ; //X3_TITSPA
	{ 'Boun.Chec.'															, .T. }, ; //X3_TITENG
	{ 'Numero de Cheques Devolv.'											, .T. }, ; //X3_DESCRIC
	{ 'Nro. de Cheques Devueltos'											, .T. }, ; //X3_DESCSPA
	{ 'Number of Bouced Checks'												, .T. }, ; //X3_DESCENG
	{ '999'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(147) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ 'Positivo()'															, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '2'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '77'																	, .T. }, ; //X3_ORDEM
	{ 'A1_DTULTIT'															, .T. }, ; //X3_CAMPO
	{ 'D'																	, .T. }, ; //X3_TIPO
	{ 8																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Ult.Protesto'														, .T. }, ; //X3_TITULO
	{ 'Ult.Protesto'														, .T. }, ; //X3_TITSPA
	{ 'Last Protest'														, .T. }, ; //X3_TITENG
	{ 'Data do Ult. Titulos Dev.'											, .T. }, ; //X3_DESCRIC
	{ 'Fecha Ult.Titulos Devuel.'											, .T. }, ; //X3_DESCSPA
	{ 'Date of Last Protest.Bill'											, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(147) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '2'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '78'																	, .T. }, ; //X3_ORDEM
	{ 'A1_DTULCHQ'															, .T. }, ; //X3_CAMPO
	{ 'D'																	, .T. }, ; //X3_TIPO
	{ 8																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'DT.Dev.Cheq.'														, .T. }, ; //X3_TITULO
	{ 'Fch.Dev.Cheq'														, .T. }, ; //X3_TITSPA
	{ 'Dt.Ch.Ret.'															, .T. }, ; //X3_TITENG
	{ 'Dt.de Devol. Ult. Cheque'											, .T. }, ; //X3_DESCRIC
	{ 'Fecha de Devol.Ult.Cheque'											, .T. }, ; //X3_DESCSPA
	{ 'Date Last Checks Returned'											, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(147) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '2'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '79'																	, .T. }, ; //X3_ORDEM
	{ 'A1_MATR'																, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 4																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Maior Atraso'														, .T. }, ; //X3_TITULO
	{ 'Mayor Atraso'														, .T. }, ; //X3_TITSPA
	{ 'MajorArrears'														, .T. }, ; //X3_TITENG
	{ 'Maior atraso do cliente'												, .T. }, ; //X3_DESCRIC
	{ 'Mayor Mora del Cliente'												, .T. }, ; //X3_DESCSPA
	{ "Customer's Major Arrears"											, .T. }, ; //X3_DESCENG
	{ '9999'																, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(239) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(147) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '2'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '81'																	, .T. }, ; //X3_ORDEM
	{ 'A1_TABELA'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Tabela Preco'														, .T. }, ; //X3_TITULO
	{ 'Lista Precio'														, .T. }, ; //X3_TITSPA
	{ 'Price List'															, .T. }, ; //X3_TITENG
	{ 'Tabela de preco padrao'												, .T. }, ; //X3_DESCRIC
	{ 'Lista Estandar de Precio'											, .T. }, ; //X3_DESCSPA
	{ 'Standard Price List'													, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ 'Vazio().Or.ExistCpo("DA0")'											, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(128) + ;
	Chr(139) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(131) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'DA0'																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '4'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '82'																	, .T. }, ; //X3_ORDEM
	{ 'A1_INCISS'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'ISS no Preco'														, .T. }, ; //X3_TITULO
	{ 'Imp.Servicio'														, .T. }, ; //X3_TITSPA
	{ 'ISS Included'														, .T. }, ; //X3_TITENG
	{ 'ISS incluso no preço'												, .T. }, ; //X3_DESCRIC
	{ 'Imp.Servicio en el Precio'											, .T. }, ; //X3_DESCSPA
	{ 'Price including ISS'													, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(128) + ;
	Chr(139) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(131) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(130) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ 'pertence("SN")'														, .F. }, ; //X3_VLDUSER
	{ 'S=Sim;N=Nao'															, .T. }, ; //X3_CBOX
	{ 'S=Si;N=No'															, .T. }, ; //X3_CBOXSPA
	{ 'S=Yes;N=No'															, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '3'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '83'																	, .T. }, ; //X3_ORDEM
	{ 'A1_SALDUPM'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 16																	, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ 'Sld.Moed.For'														, .T. }, ; //X3_TITULO
	{ 'Sld.Mone.Fue'														, .T. }, ; //X3_TITSPA
	{ 'StrngCurrBal'														, .T. }, ; //X3_TITENG
	{ 'Saldo em Moeda Forte'												, .T. }, ; //X3_DESCRIC
	{ 'Saldo en Moneda Fuerte'												, .T. }, ; //X3_DESCSPA
	{ 'Balance in StrongCurrency'											, .T. }, ; //X3_DESCENG
	{ '@E 9,999,999,999,999.99'												, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(147) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(158) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '2'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '86'																	, .T. }, ; //X3_ORDEM
	{ 'A1_ATIVIDA'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 7																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'C. Atividade'														, .T. }, ; //X3_TITULO
	{ 'C. Actividad'														, .T. }, ; //X3_TITSPA
	{ 'Activ. Code'															, .T. }, ; //X3_TITENG
	{ 'Codigo da Atividade'													, .T. }, ; //X3_DESCRIC
	{ 'Codigo de la Actividad'												, .T. }, ; //X3_DESCSPA
	{ 'Activity Code'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(129) + ;
	Chr(139) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(147) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(150) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '2'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '95'																	, .T. }, ; //X3_ORDEM
	{ 'A1_CALCSUF'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Desc.p/Sufr.'														, .T. }, ; //X3_TITULO
	{ 'Desc.p/Sufr.'														, .T. }, ; //X3_TITSPA
	{ 'Disc Sufr.'															, .T. }, ; //X3_TITENG
	{ 'Calcula Desc. p/ Suframa'											, .T. }, ; //X3_DESCRIC
	{ 'Calcula Desc. p/ Suframa'											, .T. }, ; //X3_DESCSPA
	{ 'Calculate Disc. Suframa'												, .T. }, ; //X3_DESCENG
	{ '!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(131) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(130) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ 'pertence("SNI")'														, .F. }, ; //X3_VLDUSER
	{ 'S=Sim;N=Nao;I=ICMS'													, .T. }, ; //X3_CBOX
	{ 'S=Si;N=No;I=ICMS'													, .T. }, ; //X3_CBOXSPA
	{ 'S=Yes;N=No;I=ICMS'													, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '3'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ '99'																	, .T. }, ; //X3_ORDEM
	{ 'A1_GRPTRIB'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Grp.Clientes'														, .T. }, ; //X3_TITULO
	{ 'Grp.Clientes'														, .T. }, ; //X3_TITSPA
	{ 'Customer.Grp'														, .T. }, ; //X3_TITENG
	{ 'Grupo de Clientes'													, .T. }, ; //X3_DESCRIC
	{ 'Grupo de Clientes'													, .T. }, ; //X3_DESCSPA
	{ 'Customer Group'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(131) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(130) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '3'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ 'D6'																	, .T. }, ; //X3_ORDEM
	{ 'A1_CODMUN'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 5																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Cod. Mun. ZF'														, .T. }, ; //X3_TITULO
	{ 'Zona Libre'															, .T. }, ; //X3_TITSPA
	{ 'ZF Manaus'															, .T. }, ; //X3_TITENG
	{ 'Cod. Mun. ZF Manaus e ALC'											, .T. }, ; //X3_DESCRIC
	{ 'Codigo ZFranca y ALC'												, .T. }, ; //X3_DESCSPA
	{ 'Tax Free Zone - Manaus'												, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ 'Vazio() .Or. ExistCpo("SX5","S1"+M->A1_CODMUN)'						, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(131) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'S1'																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(144) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '3'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ 'E6'																	, .T. }, ; //X3_ORDEM
	{ 'A1_AGREG'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 4																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Agre. liber.'														, .T. }, ; //X3_TITULO
	{ 'Aprueba Agre'														, .T. }, ; //X3_TITSPA
	{ 'Releas. Ass.'														, .T. }, ; //X3_TITENG
	{ 'Agregador de liberacao'												, .T. }, ; //X3_DESCRIC
	{ 'Cod. Aprobacion Agregada'											, .T. }, ; //X3_DESCSPA
	{ 'Approval Grouper'													, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(131) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(154) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '4'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ 'E8'																	, .T. }, ; //X3_ORDEM
	{ 'A1_RECINSS'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Rec. INSS'															, .T. }, ; //X3_TITULO
	{ 'Calc.INSS'															, .T. }, ; //X3_TITSPA
	{ 'Calc. INSS'															, .T. }, ; //X3_TITENG
	{ 'Recolhe INSS <S/N> ?'												, .T. }, ; //X3_DESCRIC
	{ 'Calcula INSS (S/N)'													, .T. }, ; //X3_DESCSPA
	{ 'Calculate INSS (S/N)'												, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'pertence("SN")'														, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(131) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(130) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ 'S=Sim;N=Nao'															, .T. }, ; //X3_CBOX
	{ 'S=Si;N=No'															, .T. }, ; //X3_CBOXSPA
	{ 'S=Yes;N=No'															, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '3'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ 'E9'																	, .T. }, ; //X3_ORDEM
	{ 'A1_RECCOFI'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Rec.COFINS'															, .T. }, ; //X3_TITULO
	{ 'Calc COFINS'															, .T. }, ; //X3_TITSPA
	{ 'Coll. COFINS'														, .T. }, ; //X3_TITENG
	{ 'Recolhe COFINS  ?'													, .T. }, ; //X3_DESCRIC
	{ 'Calcula COFINS <S/N>'												, .T. }, ; //X3_DESCSPA
	{ 'Collect COFINS'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'pertence("SNP")'														, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(131) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ '"N"'																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(130) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ 'S=Sim;N=Nao;P=Empresa Pública'										, .T. }, ; //X3_CBOX
	{ 'S=Si;N=No'															, .T. }, ; //X3_CBOXSPA
	{ 'S=Yes;N=No;P=Government company'										, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '3'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ 'F0'																	, .T. }, ; //X3_ORDEM
	{ 'A1_RECCSLL'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Rec. CSLL'															, .T. }, ; //X3_TITULO
	{ 'Calc. CSLL'															, .T. }, ; //X3_TITSPA
	{ 'Coll. CSLL'															, .T. }, ; //X3_TITENG
	{ 'Recolhe CSLL ?'														, .T. }, ; //X3_DESCRIC
	{ 'Calcula CSLL <S/N>'													, .T. }, ; //X3_DESCSPA
	{ 'Collect CSLL'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'pertence("SNP")'														, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(131) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ '"N"'																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(130) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ 'S=Sim;N=Nao;P=Empresa Pública'										, .T. }, ; //X3_CBOX
	{ 'S=Si;N=No'															, .T. }, ; //X3_CBOXSPA
	{ 'S=Yes;N=No;P=Government company'										, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '3'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ 'F1'																	, .T. }, ; //X3_ORDEM
	{ 'A1_RECPIS'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Rec. PIS'															, .T. }, ; //X3_TITULO
	{ 'Calc. PIS'															, .T. }, ; //X3_TITSPA
	{ 'Coll. PIS'															, .T. }, ; //X3_TITENG
	{ 'Recolhe PIS ?'														, .T. }, ; //X3_DESCRIC
	{ 'Calcula PIS  <S/N>'													, .T. }, ; //X3_DESCSPA
	{ 'Collect PIS'															, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'pertence("SNP")'														, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(131) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, .T. }, ; //X3_USADO
	{ '"N"'																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(130) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ 'S=Sim;N=Nao;P=Empresa Pública'										, .T. }, ; //X3_CBOX
	{ 'S=Si;N=No'															, .T. }, ; //X3_CBOXSPA
	{ 'S=Yes;N=No;P=Government company'										, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '3'																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'SA1'																	, .T. }, ; //X3_ARQUIVO
	{ 'J8'																	, .T. }, ; //X3_ORDEM
	{ 'A1_INDRET'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 2																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Ind. Ret.'															, .T. }, ; //X3_TITULO
	{ 'Ind. Ret.'															, .T. }, ; //X3_TITSPA
	{ 'Withh. Ind.'															, .T. }, ; //X3_TITENG
	{ 'Indicador de Retencao'												, .T. }, ; //X3_DESCRIC
	{ 'Indicador de retencion'												, .T. }, ; //X3_DESCSPA
	{ 'Withholding Indicator'												, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ "Vazio() .Or. ExistCpo('FR0','001'+M->A1_INDRET)"						, .T. }, ; //X3_VALID
	{ Chr(255) + Chr(255) + Chr(239) + Chr(253) + Chr(143) + ;
	Chr(255) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(131) + Chr(128) + Chr(128) + Chr(131) + Chr(128)				, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'FR0001'																, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(134) + Chr(128)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ ''																	, .T. }, ; //X3_PROPRI
	{ ''																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ 'S'																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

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
				cTexto += STR0061 + aSX3[nI][nPosCpo][1] + STR0062 //"O tamanho do campo "###" NÃO atualizado e foi mantido em ["
				cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF
				cTexto += STR0063 + SX3->X3_GRPSXG + "]" + CRLF + CRLF //"   por pertencer ao grupo de campos ["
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

		cTexto += STR0064 + aSX3[nI][nPosCpo][1] + CRLF //"Criado o campo "

	Else

		//
		// Verifica se o campo faz parte de um grupo e ajsuta tamanho
		//
		If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG][1]
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( SX3->X3_GRPSXG ) )
				If aSX3[nI][nPosTam][1] <> SXG->XG_SIZE
					aSX3[nI][nPosTam][1] := SXG->XG_SIZE
					cTexto +=  STR0061 + aSX3[nI][nPosCpo][1] + STR0062 //"O tamanho do campo "###" NÃO atualizado e foi mantido em ["
					cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]"+ CRLF
					cTexto +=  STR0063 + SX3->X3_GRPSXG + "]" + CRLF + CRLF //"   por pertencer ao grupo de campos ["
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

					cMsg := STR0065 + aSX3[nI][nPosCpo][1] + STR0066 + SX3->( FieldName( aEstrut[nJ][2] ) ) + ; //"O campo "###" está com o "
					STR0067 + CRLF + ; //" com o conteúdo"
					"[" + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) )   + "]" + CRLF + ;
					STR0068 + CRLF + ; //"que será substituído pelo NOVO conteúdo"
					"[" + RTrim( AllToChar( aSX3[nI][nJ][1] ) )           + "]" + CRLF + ;
					STR0069 //"Deseja substituir ? "

					If      lTodosSim
						nOpcA := 1
					ElseIf  lTodosNao
						nOpcA := 2
					Else
						nOpcA := Aviso( STR0001, cMsg, { STR0070, STR0071, STR0072, STR0073 }, 3, STR0074 ) //"ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"###"Sim"###"Não"###"Sim p/Todos"###"Não p/Todos"###"Diferença de conteúdo - SX3"
						lTodosSim := ( nOpcA == 3 )
						lTodosNao := ( nOpcA == 4 )

						If lTodosSim
							nOpcA := 1
							lTodosSim := MsgNoYes( STR0075 + CRLF + STR0076 ) //"Foi selecionada a opção de REALIZAR TODAS alterações no SX3 e NÃO MOSTRAR mais a tela de aviso."###"Confirma a ação [Sim p/Todos] ?"
						EndIf

						If lTodosNao
							nOpcA := 2
							lTodosNao := MsgNoYes( STR0077 + CRLF + STR0078 ) //"Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SX3 que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso."###"Confirma esta ação [Não p/Todos]?"
						EndIf

					EndIf

					If nOpcA == 1
						cTexto += STR0079 + aSX3[nI][nPosCpo][1] + CRLF //"Alterado o campo "
						cTexto += "   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + STR0080 + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF //" de ["
						cTexto += STR0081 + AllToChar( aSX3[nI][nJ][1] )          + "]" + CRLF + CRLF //"            para ["

						RecLock( "SX3", .F. )
						FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ][1] )
						dbCommit()
						MsUnLock()
					EndIf

				EndIf

			EndIf

		Next

	EndIf

	oProcess:IncRegua2( STR0082 ) //"Atualizando Campos de Tabelas (SX3)..."

Next nI

cTexto += CRLF + STR0060 + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualização"

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuHlp
Função de processamento da gravação dos Helps de Campos

@author TOTVS Protheus
@since  29/05/2014
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuHlp( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto  += STR0055 + " " + STR0137 + CRLF + CRLF //"Ínicio da Atualização"###"Helps de Campos"


oProcess:IncRegua2( STR0115 ) //"Atualizando Helps de Campos ..."

//
// Helps Tabela SA1
//
aHlpPor := {}
aAdd( aHlpPor, 'Campo utilizado para informar a natureza' )
aAdd( aHlpPor, 'do título, quando gerado, para o módulo' )
aAdd( aHlpPor, 'financeiro.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_NATUREZ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_NATUREZ" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Endereço de cobrança do cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_ENDCOB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_ENDCOB" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Endereço da central de compras do' )
aAdd( aHlpPor, 'cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_ENDREC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_ENDREC" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Endereço de entrega do cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_ENDENT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_ENDENT" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Código  do  vendedor  responsável   pelo' )
aAdd( aHlpPor, 'cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_VEND   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_VEND" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Região de vendas que o cliente pertence.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_REGIAO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_REGIAO" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de frete do cliente.' )
aAdd( aHlpPor, 'C = CIF   F = FOB' )
aAdd( aHlpPor, 'Campo Informativo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_TPFRET ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_TPFRET" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Percentual de desconto padrão  concedido' )
aAdd( aHlpPor, 'ao cliente como sugestão a cada' )
aAdd( aHlpPor, 'faturamento.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_DESC   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_DESC" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Prioridade de atendimento do cliente' )
aAdd( aHlpPor, 'face sua contribuição com a empresa.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_PRIOR  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_PRIOR" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Data de vencimento do limite de crédito.' )
aAdd( aHlpPor, 'O sistema bloqueia os pedidos  quando a' )
aAdd( aHlpPor, 'data do limite de crédito estiver' )
aAdd( aHlpPor, 'expirada.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_VENCLC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_VENCLC" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Valor do maior saldo devedor do' )
aAdd( aHlpPor, 'cliente.Altera automaticamente com base' )
aAdd( aHlpPor, 'no saldoda  carteira de títulos. Valor' )
aAdd( aHlpPor, 'armazena-do na moeda forte definida no' )
aAdd( aHlpPor, 'campo     A1_MOEDALC.Default moeda 2.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_MSALDO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_MSALDO" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Valor da maior compra do cliente na' )
aAdd( aHlpPor, 'em-presa. Este  campo  é calculado com' )
aAdd( aHlpPor, 'basenas notas fiscais ou títulos' )
aAdd( aHlpPor, 'implantadosValor armazenado na moeda' )
aAdd( aHlpPor, 'forte definidano parâmetro MV_MCUSTO.' )
aAdd( aHlpPor, 'Default moeda 2.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_MCOMPRA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_MCOMPRA" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Média de atrasos (em dias)  dos' )
aAdd( aHlpPor, 'títulosquitados pelo cliente. O sistema' )
aAdd( aHlpPor, 'recal-cula este campo a cada baixa com' )
aAdd( aHlpPor, 'base noatraso do título e no  campo' )
aAdd( aHlpPor, 'número  depagamentos (A1_NROPAG).' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_METR   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_METR" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Data da primeira  compra  do  cliente.' )
aAdd( aHlpPor, 'Osistema atualiza este campo por' )
aAdd( aHlpPor, 'ocasiãoda  emissão  da primeira  nota' )
aAdd( aHlpPor, 'fiscal ouinclusão  do título. Para' )
aAdd( aHlpPor, 'clientes anti-gos deve ser informado na' )
aAdd( aHlpPor, 'implantação.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_PRICOM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_PRICOM" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Data da última compra do cliente na' )
aAdd( aHlpPor, 'empresa.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_ULTCOM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_ULTCOM" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Número de compras efetuadas pelo' )
aAdd( aHlpPor, 'clientena empresa. O  sistema  soma' )
aAdd( aHlpPor, 'automática-mente um a cada pedido de' )
aAdd( aHlpPor, 'venda.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_NROCOM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_NROCOM" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Formula para cálculo da proxima Visita' )
aAdd( aHlpPor, 'ao cliente. A Formula deve retornar uma' )
aAdd( aHlpPor, 'data valida.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_FORMVIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_FORMVIS" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Intervalo de dias que o cliente deve' )
aAdd( aHlpPor, 'servisitado pelo vendedor responsável.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_TEMVIS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_TEMVIS" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Data da última  visita  do  vendedor' )
aAdd( aHlpPor, 'aocliente. Campo informativo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_ULTVIS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_ULTVIS" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Classificação de Vendas para o Cliente,' )
aAdd( aHlpPor, 'segundo criterios da curva ABC.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CLASVEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_CLASVEN" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Código da mensagem padrão a ser' )
aAdd( aHlpPor, 'listadapara o cliente na nota fiscal.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_MENSAGE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_MENSAGE" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Saldo em valor dos títulos em aberto' )
aAdd( aHlpPor, 'docliente no contas a receber.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_SALDUP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_SALDUP" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Número de pagamentos do cliente. O' )
aAdd( aHlpPor, 'sis-tema utiliza este campo para' )
aAdd( aHlpPor, 'calcular  amédia de atraso do cliente. A' )
aAdd( aHlpPor, 'cada paga-mento efetuado soma-se um.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_NROPAG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_NROPAG" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Somatória dos valores em atraso  levando' )
aAdd( aHlpPor, 'em consideração o número de dias' )
aAdd( aHlpPor, 'definidos no risco do cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_ATR    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_ATR" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Número de títulos protestados  do' )
aAdd( aHlpPor, 'cliente. Campo informativo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_TITPROT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_TITPROT" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Número de cheques devolvidos do cliente.' )
aAdd( aHlpPor, 'Deve ser informado pelo usuário. É' )
aAdd( aHlpPor, 'apresentado por ocasião da liberação de' )
aAdd( aHlpPor, 'crédito. Campo informativo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CHQDEVO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_CHQDEVO" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Data do último título protestado do' )
aAdd( aHlpPor, 'cliente. Campo informativo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_DTULTIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_DTULTIT" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Data do último cheque devolvido   do' )
aAdd( aHlpPor, 'cliente. Campo informativo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_DTULCHQ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_DTULCHQ" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Maior atraso do cliente para o' )
aAdd( aHlpPor, 'pagamentode um  título. O sistema' )
aAdd( aHlpPor, 'atualiza  estecampo automaticamente com' )
aAdd( aHlpPor, 'base nas  bai-xas de títulos. Campo' )
aAdd( aHlpPor, 'expresso em númerode dias.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_MATR   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_MATR" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Tabela padrão  do  preço de venda do' )
aAdd( aHlpPor, 'ca-dastro de produtos para o cliente.' )
aAdd( aHlpPor, 'Suge-rido pelo sistema na digitação  do' )
aAdd( aHlpPor, 'pedi-do.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_TABELA ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_TABELA" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Se o ISS estiver embutido no preço,' )
aAdd( aHlpPor, 'informar "S", se desejar incluir o ISS' )
aAdd( aHlpPor, 'no total da NF, informar "N".' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_INCISS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_INCISS" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Saldo das duplicatas do cliente na' )
aAdd( aHlpPor, 'moedacadastrada no campo A1_MOEDALC.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_SALDUPM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_SALDUPM" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Código da atividade que o cliente' )
aAdd( aHlpPor, 'pertence. Possibilita a emissão de' )
aAdd( aHlpPor, 'relatórios e consultas por este campo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_ATIVIDA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_ATIVIDA" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Informar  se  deve  calcular  ou  não o' )
aAdd( aHlpPor, 'desconto de 7% para clientes com código' )
aAdd( aHlpPor, 'SUFRAMA.' )
aAdd( aHlpPor, 'VALIDAÇÄO:' )
aAdd( aHlpPor, '(N) - Não efetua o cálculo do desconto' )
aAdd( aHlpPor, 'SUFRAMA' )
aAdd( aHlpPor, '(Branco),(S) - Calcula o Desconto de' )
aAdd( aHlpPor, 'Pis, Cofins e ICMS, dependendo da' )
aAdd( aHlpPor, 'configuração no cadastro do produto' )
aAdd( aHlpPor, '(I) - Calcula o desconto apenas' )
aAdd( aHlpPor, 'referente ao ICMS, não calculando o' )
aAdd( aHlpPor, 'desconto para Pis e Cofins,  também' )
aAdd( aHlpPor, 'dependendo da configuração no cadastro' )
aAdd( aHlpPor, 'do produto para permitir o cálculo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CALCSUF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_CALCSUF" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Grupo de tributação para tratamento em' )
aAdd( aHlpPor, 'exceção fiscal.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_GRPTRIB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_GRPTRIB" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Código do município utilizado para a' )
aAdd( aHlpPor, 'Zona Franca de Manaus e área de Livre' )
aAdd( aHlpPor, 'Comércio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CODMUN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_CODMUN" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Agregador para geração da Nota Fiscal.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_AGREG  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_AGREG" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Campo para tratamento de efetivação de' )
aAdd( aHlpPor, 'cálculo ou não de INSS nos títulos deste' )
aAdd( aHlpPor, 'cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_RECINSS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_RECINSS" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Campo para tratamento de efetivação de' )
aAdd( aHlpPor, 'cálculo ou não de COFINS nos títulos' )
aAdd( aHlpPor, 'deste cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_RECCOFI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_RECCOFI" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Campo para tratamento de efetivação de' )
aAdd( aHlpPor, 'cálculo ou não de CSLL nos títulos deste' )
aAdd( aHlpPor, 'cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_RECCSLL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_RECCSLL" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, 'Campo para tratamento de efetivação de' )
aAdd( aHlpPor, 'cálculo ou não de PIS nos títulos deste' )
aAdd( aHlpPor, 'cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_RECPIS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "A1_RECPIS" + CRLF //"Atualizado o Help do campo "

cTexto += CRLF + STR0060 + " " + STR0137 + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualização"###"Helps de Campos"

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
Local   aSalvAmb := GetArea()
Local   aSalvSM0 := {}
Local   aRet     := {}
Local   aVetor   := {}
Local   oDlg     := NIL
Local   oChkMar  := NIL
Local   oLbx     := NIL
Local   oMascEmp := NIL
Local   oMascFil := NIL
Local   oButMarc := NIL
Local   oButDMar := NIL
Local   oButInv  := NIL
Local   oSay     := NIL
Local   oOk      := LoadBitmap( GetResources(), "LBOK" )
Local   oNo      := LoadBitmap( GetResources(), "LBNO" )
Local   lChk     := .F.
Local   lOk      := .F.
Local   lTeveMarc:= .F.
Local   cVar     := ""
Local   cNomEmp  := ""
Local   cMascEmp := "??"
Local   cMascFil := "??"

Local   aMarcadas  := {}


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

Define MSDialog  oDlg Title "" From 0, 0 To 270, 396 Pixel

oDlg:cToolTip := STR0117 //"Tela para Múltiplas Seleções de Empresas/Filiais"

oDlg:cTitle   := STR0118 //"Selecione a(s) Empresa(s) para Atualização"

@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", STR0119 Size 178, 095 Of oDlg Pixel //"Empresa"
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt STR0120   Message  Size 40, 007 Pixel Of oDlg; //"Todos"###"Marca / Desmarca Todos"
on Click MarcaTodos( lChk, @aVetor, oLbx )

@ 123, 10 Button oButInv Prompt STR0122  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Inverter"
Message STR0123 Of oDlg //"Inverter Seleção"

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt STR0119 Size  40, 08 Of oDlg Pixel //"Empresa"
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), cMascFil := StrTran( cMascFil, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message STR0124  Of oDlg //"Máscara Empresa ( ?? )"
@ 123, 50 Button oButMarc Prompt STR0125    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Marcar"
Message STR0126    Of oDlg //"Marcar usando máscara ( ?? )"
@ 123, 80 Button oButDMar Prompt STR0127 Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Desmarcar"
Message STR0128 Of oDlg //"Desmarcar usando máscara ( ?? )"

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop STR0129  Enable Of oDlg //"Confirma a Seleção"
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop STR0130 Enable Of oDlg //"Abandona a Seleção"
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
@since  29/05/2014
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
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
	MsgStop( STR0052 + ; //"Não foi possível a abertura da tabela "
	IIf( lShared, STR0053, STR0054 ), STR0022 ) //"de empresas (SM0)."###"de empresas (SM0) de forma exclusiva."###"ATENÇÃO"
EndIf

Return lOpen


/////////////////////////////////////////////////////////////////////////////
