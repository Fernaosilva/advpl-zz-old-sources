#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} GFE11897
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  23/12/2014
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function GFE11897( cEmpAmb, cFilAmb )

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
Private lMan      := lAuto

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando GFE11897", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

			If lAuto
				If lOk
					dbCloseAll()
				Else
					Final( "Atualização não Realizada.")
				EndIf
			Else
				If lOk
					Final( "Atualização Concluída." )
				Else
					Final( "Atualização não Realizada." )
				EndIf
			EndIf
		EndIf

	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  23/12/2014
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

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += "Empresa : " + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF

			oProcess:SetRegua1( 8 )
			//------------------------------------
			// Cria Grupo de Campo 090
			//------------------------------------

			GFEAtuSXG()
			
			//------------------------------------
			// Atualiza o dicionário SX3
			//------------------------------------
			FSAtuSX3( @cTexto )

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
					cTexto += "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : " + aArqUpd[nX] + CRLF
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX

			//------------------------------------
			// Atualiza o dicionário SX1
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de perguntas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX1( @cTexto )

			//------------------------------------
			// Atualiza os helps
			//------------------------------------
			oProcess:IncRegua1( "Helps de Campo" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuHlp( @cTexto )
			FSAtuHlpX1( @cTexto )

			GFEUMANATU("U_GFE11897") 
			RpcClearEnv()

		Next nI

	EndIf

Else

	lRet := .F.

EndIf

Return lRet


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  23/12/2014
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
Local nTamSXG := Posicione('SXG',1,'090','XG_SIZE') //Tamanho dos campos pertencentes ao grupo Endereço de Emitente

cTexto  += "Ínicio da Atualização" + " SX3" + CRLF + CRLF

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
// Campos Tabela GWF
//


aAdd( aSX3, { ;
	{ 'GWF'																	, .F. }, ; //X3_ARQUIVO
	{ '45'																	, .F. }, ; //X3_ORDEM
	{ 'GWF_NRPREF'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ nTamSXG																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Nr Pre-fat.'															, .F. }, ; //X3_TITULO
	{ 'Nr Pre-fact.'														, .F. }, ; //X3_TITSPA
	{ 'Pre Inv Nmb'															, .F. }, ; //X3_TITENG
	{ 'Numero Pre Fatura'													, .F. }, ; //X3_DESCRIC
	{ 'Numero Factura Previa'												, .F. }, ; //X3_DESCSPA
	{ 'Pro Forma Number'													, .F. }, ; //X3_DESCENG
	{ '999999999'															, .F. }, ; //X3_PICTURE
	{ 'Vazio .OR. ExistCpo("GWJ",M->GWF_FILIAL+M->GWF_NRPREF)'				, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(150) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'N'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ '090'																	, .T. }, ; //X3_GRPSXG
	{ '3'																	, .F. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

//
// Campos Tabela GWK
//
aAdd( aSX3, { ;
	{ 'GWK'																	, .F. }, ; //X3_ARQUIVO
	{ '02'																	, .F. }, ; //X3_ORDEM
	{ 'GWK_NRPF'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ nTamSXG																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Pré-fatura'															, .F. }, ; //X3_TITULO
	{ 'Factur.Previ'														, .F. }, ; //X3_TITSPA
	{ 'Pre Invoice'															, .F. }, ; //X3_TITENG
	{ 'Número da pré-fatura'												, .F. }, ; //X3_DESCRIC
	{ 'Número de factura previa'											, .F. }, ; //X3_DESCSPA
	{ 'Pre Invoice Number'													, .F. }, ; //X3_DESCENG
	{ '999999999'															, .F. }, ; //X3_PICTURE
	{ 'ExistChav("GWJ")'													, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(135) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ ''																	, .F. }, ; //X3_BROWSE
	{ ''																	, .F. }, ; //X3_VISUAL
	{ ''																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ '090'																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP

//GWJ

aAdd( aSX3, { ;
	{ 'GWJ'																	, .F. }, ; //X3_ARQUIVO
	{ '02'																	, .F. }, ; //X3_ORDEM
	{ 'GWJ_NRPF'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ nTamSXG																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Pre-fatura'															, .F. }, ; //X3_TITULO
	{ 'Pre-factura'															, .F. }, ; //X3_TITSPA
	{ 'Pre-Invoice'															, .F. }, ; //X3_TITENG
	{ 'Numero da Pre-fatura'												, .F. }, ; //X3_DESCRIC
	{ 'Numero de Factura Previa'											, .F. }, ; //X3_DESCSPA
	{ 'Pre-Invoice Number'													, .F. }, ; //X3_DESCENG
	{ '999999999'															, .F. }, ; //X3_PICTURE
	{ 'ExistChav("GWJ")'													, .F. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ Chr(151) + Chr(192)													, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ ''																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ ''																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ 'Inclui'																, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ '090'																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .F. }, ; //X3_FOLDER
	{ 'S'																	, .F. }, ; //X3_PYME
	{ ''																	, .F. }} ) //X3_AGRUP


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
				cTexto += "O tamanho do campo " + aSX3[nI][nPosCpo][1] + " NÃO atualizado e foi mantido em ["
				cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF
				cTexto += "   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]" + CRLF + CRLF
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

		cTexto += "Criado o campo " + aSX3[nI][nPosCpo][1] + CRLF

	Else

		//
		// Verifica se o campo faz parte de um grupo e ajsuta tamanho
		//
		If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG][1]
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( SX3->X3_GRPSXG ) )
				If aSX3[nI][nPosTam][1] <> SXG->XG_SIZE
					aSX3[nI][nPosTam][1] := SXG->XG_SIZE
					cTexto +=  "O tamanho do campo " + aSX3[nI][nPosCpo][1] + " NÃO atualizado e foi mantido em ["
					cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]"+ CRLF
					cTexto +=  "   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]" + CRLF + CRLF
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
						cTexto += "Alterado o campo " + aSX3[nI][nPosCpo][1] + CRLF
						cTexto += "   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + " de [" + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF
						cTexto += "            para [" + AllToChar( aSX3[nI][nJ][1] )          + "]" + CRLF + CRLF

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

cTexto += CRLF + "Final da Atualização" + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX1
Função de processamento da gravação do SX1 - Perguntas

@author TOTVS Protheus
@since  23/12/2014
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX1( cTexto )
Local aEstrut   := {}
Local aSX1      := {}
Local aStruDic  := SX1->( dbStruct() )
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTam1     := Len( SX1->X1_GRUPO )
Local nTam2     := Len( SX1->X1_ORDEM )
Local nTam3 := Posicione('SXG',1,'090','XG_SIZE') //Tamanho dos campos pertencentes ao grupo Endereço de Emitente


cTexto  += "Ínicio da Atualização " + cAlias + CRLF + CRLF

aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
             "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
             "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
             "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
             "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
             "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
             "X1_IDFIL"   }

//
// Perguntas GFEA056
//


aAdd( aSX1, { ;
	'GFEA056'																, ; //X1_GRUPO
	'07'																	, ; //X1_ORDEM
	'Nr Pre-fatura de ?'													, ; //X1_PERGUNT
	'¿De Nº Factura Previa ?'												, ; //X1_PERSPA
	'Pre-Inv nmb from ?'													, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	nTam3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR07'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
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
	'S'																		, ; //X1_DEF05
	'090'																	, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'GWJ'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	'090'																	, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GFEA056'																, ; //X1_GRUPO
	'08'																	, ; //X1_ORDEM
	'Nr Pre-fatura ate ?'													, ; //X1_PERGUNT
	'¿A Nº Factura Previa ?'												, ; //X1_PERSPA
	'Pre-inv nmb to ?'														, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	nTam3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR08'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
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
	'S'																		, ; //X1_DEF05
	'090'																	, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'GWJ'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	'090'																	, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL


//
// Perguntas GFEA057
//

aAdd( aSX1, { ;
	'GFEA057'																, ; //X1_GRUPO
	'05'																	, ; //X1_ORDEM
	'Nr Pre-fatura de ?'													, ; //X1_PERGUNT
	'¿De Nº Factura Previa ?'												, ; //X1_PERSPA
	'Pre-inv nmb from ?'													, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	nTam3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR05'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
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
	'S'																		, ; //X1_DEF05
	'090'																	, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'GWJ'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	'090'																	, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GFEA057'																, ; //X1_GRUPO
	'06'																	, ; //X1_ORDEM
	'Nr Pre-fatura ate ?'													, ; //X1_PERGUNT
	'¿A Nº Factura Previa ?'												, ; //X1_PERSPA
	'Pre-inv nmb to ?'														, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	nTam3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR06'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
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
	'S'																		, ; //X1_DEF05
	'090'																	, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'GWJ'																	, ; //X1_F3
	'S'																		, ; //X1_PYME
	'090'																	, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL


//
// Perguntas GFEA070B
//
aAdd( aSX1, { ;
	'GFEA070B'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Da Pre-fatura ?'														, ; //X1_PERGUNT
	'¿Da Factura Previa ?'													, ; //X1_PERSPA
	'From Pre-Invoice ?'													, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	nTam3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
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
	'S'																		, ; //X1_PYME
	'090'																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GFEA070B'																, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Ate Pre-fatura ?'														, ; //X1_PERGUNT
	'¿A Factura Previa ?'													, ; //X1_PERSPA
	'To Pre-Invoice ?'														, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	nTam3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	' '																, ; //X1_CNT01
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
	'S'																		, ; //X1_PYME
	'090'																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

//
// Perguntas GFEA111
//


aAdd( aSX1, { ;
	'GFEA111'																, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'Nr. Pre-Fatura de ?'													, ; //X1_PERGUNT
	'¿De Nº Factura Previa ?'												, ; //X1_PERSPA
	'Pre-inv number from ?'													, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	nTam3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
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
	'S'																		, ; //X1_PYME
	'090'																	, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GFEA111'																, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'Nr. Pre-Fatura ate ?'													, ; //X1_PERGUNT
	'¿A Nº Factura Previa ?'												, ; //X1_PERSPA
	'Pre-inv nmb to ?'														, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	nTam3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR04'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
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
	'S'																		, ; //X1_PYME
	'090'																	, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

//
// Perguntas GFER055
//
aAdd( aSX1, { ;
	'GFER055'																, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'Nr Pre-fatura de ?'													, ; //X1_PERGUNT
	'¿De Nº Factura Previa ?'												, ; //X1_PERSPA
	'Pre inv nmb from ?'													, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	nTam3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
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
	'S'																		, ; //X1_PYME
	'090'																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GFER055'																, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'Nr Pre-fatura ate ?'													, ; //X1_PERGUNT
	'¿A Nº Factura Previa ?'												, ; //X1_PERSPA
	'Pre-inv nmb to ?'														, ; //X1_PERENG
	'MV_CH0'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	nTam3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR04'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																, ; //X1_CNT01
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
	'S'																		, ; //X1_PYME
	'090'																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL



//
// Perguntas GFER093
//

aAdd( aSX1, { ;
	'GFER093'																, ; //X1_GRUPO
	'10'																	, ; //X1_ORDEM
	'Pré-fatura Inicial'													, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	nTam3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR10'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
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
	'S'																		, ; //X1_PYME
	'090'																	, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'GFER093'																, ; //X1_GRUPO
	'11'																	, ; //X1_ORDEM
	'Pré-fatura Final'														, ; //X1_PERGUNT
	''																		, ; //X1_PERSPA
	''																		, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	nTam3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR11'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'ZZZZZZZZ'																, ; //X1_CNT01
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
	'S'																		, ; //X1_PYME
	'090'																	, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL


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

cTexto += CRLF + "Final da Atualização" + " SX1" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuHlp
Função de processamento da gravação dos Helps de Campos

@author TOTVS Protheus
@since  23/12/2014
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuHlp( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto  += "Ínicio da Atualização" + " " + "Helps de Campos" + CRLF + CRLF


oProcess:IncRegua2( "Atualizando Helps de Campos ..." )

//
// Helps Tabela GWF
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Código que identifica a filial da' )
aAdd( aHlpEng, 'empresa usuária do sistema.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGWF_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número que identifica o cálculo de' )
aAdd( aHlpPor, 'freteno sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number identifying freight calculation' )
aAdd( aHlpEng, 'in system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero que identifica el calculo de' )
aAdd( aHlpSpa, 'flete en el sistema.' )

PutHelp( "PGWF_NRCALC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_NRCALC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente cliente que está' )
aAdd( aHlpPor, 'enviando a mercadoria.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer, customer, being sent to' )
aAdd( aHlpEng, 'good.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor cliente que esta' )
aAdd( aHlpSpa, 'enviando la mercaderia.' )

PutHelp( "PGWF_EMIREM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_EMIREM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Remetente.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of Sender' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del Remitente.' )

PutHelp( "PGWF_NMREM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_NMREM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente cliente que receberá' )
aAdd( aHlpPor, 'a mercadoria.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer, customer, receiving' )
aAdd( aHlpEng, 'good.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor cliente que recibira' )
aAdd( aHlpSpa, 'la mercaderia.' )

PutHelp( "PGWF_EMIDES", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_EMIDES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Destinatario.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of Recipient.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del Destinatario.' )

PutHelp( "PGWF_NMDEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_NMDEST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente de Redespacho.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of redispatch issuer.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor de Redespacho.' )

PutHelp( "PGWF_EMIRED", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_EMIRED" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Redespachante do Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of Freight Redispatcher' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del Redespachante del Flete.' )

PutHelp( "PGWF_NMRED ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_NMRED" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente que será o' )
aAdd( aHlpPor, 'responsável pelo pagamento do frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer in charge of freight' )
aAdd( aHlpEng, 'payment.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor que sera el' )
aAdd( aHlpSpa, 'responsable por el pago del flete.' )

PutHelp( "PGWF_EMIPAG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_EMIPAG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Pagador do Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of Freight Payer' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del Pagador del Flete.' )

PutHelp( "PGWF_NMPAG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_NMPAG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente transportador ou' )
aAdd( aHlpPor, 'autônomo responsável por este frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer, carrier or autonomous' )
aAdd( aHlpEng, 'incharge of this freight.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo del emisor transportador o' )
aAdd( aHlpSpa, 'autonomo responsablel por este flete.' )

PutHelp( "PGWF_TRANSP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_TRANSP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do transportador' )
aHlpEng := {}
aAdd( aHlpEng, 'Carrier name.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del transportador.' )

PutHelp( "PGWF_NMTRP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_NMTRP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica a origem dos valores do cálculo' )
aAdd( aHlpPor, 'de frete' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates origin of freight' )
aAdd( aHlpEng, 'calculation values' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica el origen de los valores de' )
aAdd( aHlpSpa, 'calculo de flete.' )

PutHelp( "PGWF_ORIGEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_ORIGEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica o tipo de cálculo do frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates freight calculation type' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica el tipo de calculo del flete.' )

PutHelp( "PGWF_TPCALC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_TPCALC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica o tipo de frete ao qual o' )
aAdd( aHlpPor, 'cálculocorresponde.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates type of freight to which' )
aAdd( aHlpEng, 'calculation corresponds.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica el tipo de flete al cual' )
aAdd( aHlpSpa, 'corresponde el calculo.' )

PutHelp( "PGWF_TPFRET", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_TPFRET" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica a que documento de frete o' )
aAdd( aHlpPor, 'cálculo se relacionará.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates to which calculation' )
aAdd( aHlpEng, 'freight document relates.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica a que documento de flete se' )
aAdd( aHlpSpa, 'vinculara el calculo.' )

PutHelp( "PGWF_FINCAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_FINCAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número da cidade de origem, a partir da' )
aAdd( aHlpPor, 'qual é calculado o frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of origin city, as from which' )
aAdd( aHlpEng, 'freight is calculated.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la ciudad de origen, a partir' )
aAdd( aHlpSpa, 'de la cual se calcula el flete.' )

PutHelp( "PGWF_CIDORI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_CIDORI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome da Cidade de Origem do Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of Freight Origin City' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre de la Ciudad de Origen del Flete.' )

PutHelp( "PGWF_NMCIOR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_NMCIOR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número da cidade de destino, até onde é' )
aAdd( aHlpPor, 'calculado o frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of destination city until where' )
aAdd( aHlpEng, 'freight is calculated.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la ciudad de destino hasta' )
aAdd( aHlpSpa, 'donde se calcula el el flete.' )

PutHelp( "PGWF_CIDDES", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_CIDDES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome da Cidade de Destino do Frete' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of Freight Destination City' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre de la Ciudad de Destino del' )
aAdd( aHlpSpa, 'Flete.' )

PutHelp( "PGWF_NMCIDE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_NMCIDE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Endereço de entrega da mercadoria.' )
aHlpEng := {}
aAdd( aHlpEng, 'Delivery address of good.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Direccion de entrega de la mercaderia.' )

PutHelp( "PGWF_ENDENT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_ENDENT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do bairro de entrega da mercadoria.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of district of delivery of good.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del barrio de entrega de la' )
aAdd( aHlpSpa, 'mercaderia.' )

PutHelp( "PGWF_BAIENT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_BAIENT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número da cidade de entrega da' )
aAdd( aHlpPor, 'mercadoria.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of city of delivery of good.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la ciudad de entrega de la' )
aAdd( aHlpSpa, 'mercaderia.' )

PutHelp( "PGWF_CIDENT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_CIDENT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que o cálculo foi criado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when calculation was created.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en la cual se creo el calculo.' )

PutHelp( "PGWF_DTCRIA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_DTCRIA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora em que o cálculo foi criado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Time when calculation was created.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora en la cual se creo el calculo.' )

PutHelp( "PGWF_HRCRIA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_HRCRIA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do usuário que criou o cálculo de' )
aAdd( aHlpPor, 'frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of user who created freight' )
aAdd( aHlpEng, 'calculation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del usuario que creo el calculo' )
aAdd( aHlpSpa, 'de flete.' )

PutHelp( "PGWF_USUCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_USUCRI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data prevista de entrega da mercadoria,' )
aAdd( aHlpPor, 'calculada com base no prazo informado' )
aAdd( aHlpPor, 'natabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Estimate delivery date of good,' )
aAdd( aHlpEng, 'calculated based on dead line informed' )
aAdd( aHlpEng, 'in freight table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha prevista de entrega de la' )
aAdd( aHlpSpa, 'mercaderia, calculada con base en el' )
aAdd( aHlpSpa, 'plazo informado en la tabla de flete.' )

PutHelp( "PGWF_DTPREN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_DTPREN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora prevista de entrega da mercadoria,' )
aAdd( aHlpPor, 'calculada com base no prazo informado' )
aAdd( aHlpPor, 'natabela de frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Estimate time date of good, calculated' )
aAdd( aHlpEng, 'based on dead line informed in freight' )
aAdd( aHlpEng, 'table.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora prevista de entrega de la' )
aAdd( aHlpSpa, 'mercaderia, calculada con base en el' )
aAdd( aHlpSpa, 'plazo informado en la tabla de flete.' )

PutHelp( "PGWF_HRPREN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_HRPREN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Identificador de carregamento. Pode ser' )
aAdd( aHlpPor, 'o número do romaneio de carga ou um' )
aAdd( aHlpPor, 'código de rastreamento.' )
aHlpEng := {}
aAdd( aHlpEng, 'Loading identifier. It can be load' )
aAdd( aHlpEng, 'shipping list number or a tracking code.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Identificador de carga. Puede ser el' )
aAdd( aHlpSpa, 'numero de la lista de embarque de carga' )
aAdd( aHlpSpa, 'o un codigo de rastreo.' )

PutHelp( "PGWF_CARREG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_CARREG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número do romaneio de carga ao qual o' )
aAdd( aHlpPor, 'cálculo de frete está vinculado.' )
aHlpEng := {}
aAdd( aHlpEng, 'No. of load shipping list to which' )
aAdd( aHlpEng, 'freight calculation is linked' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la lista de embarque de carga' )
aAdd( aHlpSpa, 'a la cual esta vinculado el calculo de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGWF_NRROM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_NRROM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de ajuste do cálculo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Adjustment calculation value.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de ajuste del calculo.' )

PutHelp( "PGWF_VLAJUS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_VLAJUS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica o tipo de tributação do frete' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates type of freight taxation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica el tipo de tributacion del flete.' )

PutHelp( "PGWF_TPTRIB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_TPTRIB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor utilizado como base de calculo do' )
aAdd( aHlpPor, 'ISS' )
aHlpEng := {}
aAdd( aHlpEng, 'Value used as ISS calculation base' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor utilizado como base de calculo' )
aAdd( aHlpSpa, 'delISS.' )

PutHelp( "PGWF_BASISS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_BASISS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor correspondente a aliquota de ISS' )
aHlpEng := {}
aAdd( aHlpEng, 'Value corresponding to ISS rate' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor correspondiente a la alicuota de' )
aAdd( aHlpSpa, 'ISS.' )

PutHelp( "PGWF_PCISS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_PCISS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de ISS correspondente ao frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'ISS value corresponding to freight.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de ISS correspondiente al flete.' )

PutHelp( "PGWF_VLISS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_VLISS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor utilizado com base de cálculo' )
aAdd( aHlpPor, 'parao ICMS.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value used based on the calculation' )
aAdd( aHlpEng, 'basefor ICMS.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor utilizado con base de calculo' )
aAdd( aHlpSpa, 'parael ICMS.' )

PutHelp( "PGWF_BASICM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_BASICM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Percentual de ICMS efetivamente' )
aAdd( aHlpPor, 'aplicadosobre a mercadoria.' )
aHlpEng := {}
aAdd( aHlpEng, 'ICMS percentage applied on good.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Porcentaje de ICMS efectivamente' )
aAdd( aHlpSpa, 'aplicado sobre la mercaderia.' )

PutHelp( "PGWF_PCICMS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_PCICMS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Percentual de redução da aliquota de' )
aAdd( aHlpPor, 'ICMS.' )
aHlpEng := {}
aAdd( aHlpEng, 'Percentage of reduction of ICMS rate.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Porcentaje de reduccion de la alicuota' )
aAdd( aHlpSpa, 'de ICMS.' )

PutHelp( "PGWF_PCREIC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_PCREIC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de ICMS correspondente ao frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'ICMS values corresponding to freight.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de ICMS correspondiente al flete.' )

PutHelp( "PGWF_VLICMS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_VLICMS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de ICMS a ser retido pelo' )
aAdd( aHlpPor, 'embarcador.' )
aHlpEng := {}
aAdd( aHlpEng, 'ICMS value to be withheld by shipper.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de ICMS que el embarcador debe' )
aAdd( aHlpSpa, 'retener.' )

PutHelp( "PGWF_ICMRET", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_ICMRET" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor utilizado com base de cálculo' )
aAdd( aHlpPor, 'parao PIS/COFINS.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value used with base of calculation for' )
aAdd( aHlpEng, 'PIS/COFINS.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor utilizado con base de calculo' )
aAdd( aHlpSpa, 'parael PIS/COFINS.' )

PutHelp( "PGWF_BAPICO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_BAPICO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de PIS correspondente ao frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'PIS values corresponding to freight.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de PIS correspondiente al flete.' )

PutHelp( "PGWF_VLPIS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_VLPIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor de COFINS correspondente ao frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'COFINS values corresponding to freight.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de COFINS correspondiente al' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGWF_VLCOFI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_VLCOFI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Filial emissora da pre-fatura ao qual o' )
aAdd( aHlpPor, 'calculo está vinculado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Issuing branch to which calculation is' )
aAdd( aHlpEng, 'linked to.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal emisora de la factura previa a' )
aAdd( aHlpSpa, 'la cual  esta vinculada el calculo.' )

PutHelp( "PGWF_FILPRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_FILPRE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número da pré-fatura ao qual o cálculo' )
aAdd( aHlpPor, 'está vinculado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Pre-invoice number to which calculation' )
aAdd( aHlpEng, 'is linked.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la factura al cual esta' )
aAdd( aHlpSpa, 'vinculado el calculo.' )

PutHelp( "PGWF_NRPREF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_NRPREF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Numero do contrato com autonomo ao qual' )
aAdd( aHlpPor, 'o calculo de frete está vinculado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of contract with autonomous to' )
aAdd( aHlpEng, 'which calculation is linked.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del contrato con autonomo al' )
aAdd( aHlpSpa, 'cualesta vinculado el calculo de flete.' )

PutHelp( "PGWF_NRCONT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_NRCONT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o cálculo é correspondente a' )
aAdd( aHlpPor, 'um frete único que acoberta várias' )
aAdd( aHlpPor, 'entregas.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if calculation corresponds' )
aAdd( aHlpEng, 'to a single freight covering several' )
aAdd( aHlpEng, 'deliveries.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el calculo corresponde a un' )
aAdd( aHlpSpa, 'flete unico que cubre varias entregas.' )

PutHelp( "PGWF_IDFRVI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_IDFRVI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o cálculo é proveniente de um' )
aAdd( aHlpPor, 'agrupamento de outros calculos.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if calculation comes from' )
aAdd( aHlpEng, 'agroup of other calculation.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica si el calculo proviene de una' )
aAdd( aHlpSpa, 'agrupacion de otros calculos.' )

PutHelp( "PGWF_AGRUP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_AGRUP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sequencia do trecho no itinerario do' )
aAdd( aHlpPor, 'documento de carga com o qual o calculo' )
aAdd( aHlpPor, 'esta relacionado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Sequence of spaces in itinerary of load' )
aAdd( aHlpEng, 'document to which calculation is' )
aAdd( aHlpEng, 'related.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Secuencia del tramo en el trayecto del' )
aAdd( aHlpSpa, 'documento de carga con el cual esta' )
aAdd( aHlpSpa, 'vinculado el calculo.' )

PutHelp( "PGWF_SEQTRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_SEQTRE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Observação sobre o frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Note on freight.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Observacion sobre el flete.' )

PutHelp( "PGWF_OBS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_OBS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Imposto ICMS/ISS.' )
aHlpEng := {}
aAdd( aHlpEng, 'ICMS/ISS Tax' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Impuesto ICMS/ISS.' )

PutHelp( "PGWF_IMPOST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_IMPOST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe se o ICMS previsto no Cálculo' )
aAdd( aHlpPor, 'deFrete irá gerar crédito pelo Documento' )
aAdd( aHlpPor, 'de Frete.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe si el ICMS previsto en el' )
aAdd( aHlpSpa, 'Cálculo de Flete generara credito por' )
aAdd( aHlpSpa, 'eldocumento de flete.' )

PutHelp( "PGWF_CRDICM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_CRDICM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe se o PIS e o COFINS previstos' )
aAdd( aHlpPor, 'noCálculo de Frete irão gerar crédito' )
aAdd( aHlpPor, 'peloDocumento de Frete.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe si el PIS  y  el COFINS' )
aAdd( aHlpSpa, 'previstos en el Cálculo de Flete' )
aAdd( aHlpSpa, 'generara credito por el documento de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGWF_CRDPC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_CRDPC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o valor de ICMS ou ISS deverá' )
aAdd( aHlpPor, 'ser adicionado no valor do Frete.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWF_ADICIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_ADICIS" + CRLF

//
// Helps Tabela GWJ
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuária do sistema.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o número de identificação' )
aAdd( aHlpPor, 'únicada pré-fatura na filial' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_NRPF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_NRPF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o código da transportador da' )
aAdd( aHlpPor, 'pré-fatura' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_CDTRP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_CDTRP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do transportadora da pré-fatura' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_NMTRP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_NMTRP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situaçao da pré-fatura no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_SIT   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_SIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de vencimento previsto para a' )
aAdd( aHlpPor, 'pré-fatura.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_DTVCTO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_DTVCTO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que a pré-fatura foi gerada no' )
aAdd( aHlpPor, 'sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_DTIMPL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_DTIMPL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horário em que foi gerada a pré-fatura' )
aAdd( aHlpPor, 'no sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_HRIMPL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_HRIMPL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuário que gerou a pré-fatura no' )
aAdd( aHlpPor, 'sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_USUIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_USUIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Espécie de Previsão, usado na' )
aAdd( aHlpPor, 'integração.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_DSEPRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_DSEPRE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de Aprovação.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_DTAPR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_DTAPR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Espécie de Provisão, usado na' )
aAdd( aHlpPor, 'integração.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_DSEPRO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_DSEPRO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora de Aprovação.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_HRAPR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_HRAPR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuário Aprovador.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_USUAPR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_USUAPR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de Envio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_DTENV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_DTENV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horário em que a pré-fatura foi enviada' )
aAdd( aHlpPor, 'para o transportador' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_HRENV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_HRENV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuário que enviou a pré-fatura ao' )
aAdd( aHlpPor, 'transportador' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_USUENV", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_USUENV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de cancelamento da pré-fatura' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_DTCANC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_DTCANC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horário em que a pré-fatura foi' )
aAdd( aHlpPor, 'cancelada' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_HRCAN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_HRCAN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Usuário que cancelou a pré-fatura no' )
aAdd( aHlpPor, 'sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_USUCAN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_USUCAN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Motivo pelo qual a pre-fatura foi' )
aAdd( aHlpPor, 'cancelada.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_MOTCAN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_MOTCAN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do emitente emissor da fatura de' )
aAdd( aHlpPor, 'frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_EMIFAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_EMIFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Serie da fatura de frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_SERFAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_SERFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Numero da fatura de frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_NRFAT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_NRFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de Emissao da Fatura de Frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_DTEMFA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_DTEMFA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código da filial que emitiu a fatura.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_FILFAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_FILFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Motivo rejeição ERP' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_MOTFIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_MOTFIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Integração - Data Envio Financeiro' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWJ_DTFIN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWJ_DTFIN" + CRLF

cTexto += CRLF + "Final da Atualização" + " " + "Helps de Campos" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return {}


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuHlpX1
Função de processamento da gravação dos Helps de Perguntas

@author TOTVS Protheus
@since  23/12/2014
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuHlpX1( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto  += "Ínicio da Atualização" + " " + "Helps de Perguntas" + CRLF + CRLF


oProcess:IncRegua2( "Atualizando Helps de Perguntas ..." )

//
// Helps Perguntas GFEA056
//
//
// Helps Perguntas GFEA057
//
//
// Helps Perguntas GFEA070B
//
//
// Helps Perguntas GFEA111
//
//
// Helps Perguntas GFER055
//
//
// Helps Perguntas GFER093
//
aHlpPor := {}
aAdd( aHlpPor, 'Define o tipo de contabilização que' )
aAdd( aHlpPor, 'seráapresentado: Provisão, Realização ou' )
aAdd( aHlpPor, 'Ambos.' )
aAdd( aHlpPor, 'PROVISÃO: Apresenta o comparativo do' )
aAdd( aHlpPor, 'valor das prés-fatura com o valor da' )
aAdd( aHlpPor, 'contabilização do cálculo de frete.' )
aAdd( aHlpPor, 'REALIZAÇÃO: Apresenta o comparativo do' )
aAdd( aHlpPor, 'valor das faturas com o valor da' )
aAdd( aHlpPor, 'contabilização dos documentos de frete.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER09301.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER09301" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Faixa inicial da filial dos documentos' )
aAdd( aHlpPor, 'de' )
aAdd( aHlpPor, 'origem.' )
aAdd( aHlpPor, 'Provisão: Filial da pré-fatura.' )
aAdd( aHlpPor, 'Realização: Filial do documento de' )
aAdd( aHlpPor, 'frete.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER09302.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER09302" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Faixa final da filial dos documentos de' )
aAdd( aHlpPor, 'origem.' )
aAdd( aHlpPor, 'Provisão: Filial da pré-fatura.' )
aAdd( aHlpPor, 'Realização: Filial do documento de' )
aAdd( aHlpPor, 'frete.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER09303.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER09303" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data inicial de referência ao documento' )
aAdd( aHlpPor, 'de origem.' )
aAdd( aHlpPor, 'Provisão: Data de implantação da' )
aAdd( aHlpPor, 'pré-fatura.' )
aAdd( aHlpPor, 'Realização: Data de emissão da fatura.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER09304.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER09304" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data final de referência ao documento' )
aAdd( aHlpPor, 'deorigem.' )
aAdd( aHlpPor, 'Provisão: Data de implantação da' )
aAdd( aHlpPor, 'pré-fatura.' )
aAdd( aHlpPor, 'Realização: Data de emissão da fatura.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER09305.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER09305" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Define o nível de informações que serão' )
aAdd( aHlpPor, 'apresentadas.' )
aAdd( aHlpPor, 'RESUMIDO: Apresenta valor total do' )
aAdd( aHlpPor, 'documento e o valor total' )
aAdd( aHlpPor, 'contabilizado.DETALHADO: Além de mostrar' )
aAdd( aHlpPor, 'os valores   totais, mostra o' )
aAdd( aHlpPor, 'detalhamento. No caso  de Provisão' )
aAdd( aHlpPor, 'mostra todos os cálculos    vinculados a' )
aAdd( aHlpPor, 'pré-fatura, com o valor de cada cálculo' )
aAdd( aHlpPor, 'e o valor contabilizado.   No caso de' )
aAdd( aHlpPor, 'Realização, mostra todos os  documentos' )
aAdd( aHlpPor, 'de frete da fatura, com o    valor e o' )
aAdd( aHlpPor, 'valor contabilizado de cada   um.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER09306.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER09306" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Mostra o detalhamento dos valores' )
aAdd( aHlpPor, 'contábeis, incluindo a conta e o centro' )
aAdd( aHlpPor, 'de custo.' )
aAdd( aHlpPor, 'Caso o Tipo do Relatório seja' )
aAdd( aHlpPor, 'Detalhado,mostra os movimentos contábeis' )
aAdd( aHlpPor, 'do       cálculo, no caso de Provisão e' )
aAdd( aHlpPor, 'do       documento de frete, no caso de' )
aAdd( aHlpPor, 'Realização.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER09307.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER09307" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'TODOS: Todos os documentos da faixa' )
aAdd( aHlpPor, 'encontrados, independente de seus' )
aAdd( aHlpPor, 'valores.' )
aAdd( aHlpPor, 'COM DIFERENÇAS: Apenas os documentos' )
aAdd( aHlpPor, 'quepossuem diferenças entre o valor e o' )
aAdd( aHlpPor, 'valor contabilizado, mas desconsidera' )
aAdd( aHlpPor, 'valores contábeis zerados.' )
aAdd( aHlpPor, 'SEM VALOR: Mostra apenas os documentos' )
aAdd( aHlpPor, 'que não possuem valor contábil, ou que' )
aAdd( aHlpPor, 'ovalor esteja zerado.' )
aAdd( aHlpPor, 'INCONSISTÊNCIAS: Mostra apenas as' )
aAdd( aHlpPor, 'inconsistência encontrada,' )
aAdd( aHlpPor, 'desprezando movimentos corretos.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER09308.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER09308" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'SIM: Lista os Documentos de Carga' )
aAdd( aHlpPor, 'relacionados a Pré-fatura/Fatura de' )
aAdd( aHlpPor, 'frete.' )
aAdd( aHlpPor, 'NÃO: Não lista os Documentos de Carga' )
aAdd( aHlpPor, 'OBS: Pode ser utilizado tanto no' )
aAdd( aHlpPor, 'relatório resumido, quanto detalhado.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER09309.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER09309" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Faixa inicial da Pré-Fatura.' )
aAdd( aHlpPor, 'OBS: Apenas para Provisão' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER09310.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER09310" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Faixa final da Pré-Fatura.' )
aAdd( aHlpPor, 'OBS: Apenas para Provisão' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER09311.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER09311" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Faixa inicial da Fatura.' )
aAdd( aHlpPor, 'OBS: Apenas para Realização' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER09312.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER09312" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Faixa final da Fatura.' )
aAdd( aHlpPor, 'OBS: Apenas para Realização' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER09313.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER09313" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Mostra apenas documentos pendentes.' )
aAdd( aHlpPor, 'Documentos pendentes são aqueles que' )
aAdd( aHlpPor, 'não foram atualizados no ERP, ou seja,' )
aAdd( aHlpPor, 'estão com o status de "Não Enviados"' )
aAdd( aHlpPor, 'ou "Rejeitados".' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "P.GFER09314.", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help de Perguntas " + "GFER09314" + CRLF

cTexto += CRLF + "Final da Atualização" + " " + "Helps de Perguntas" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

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

@ 112, 10 CheckBox oChkMar Var  lChk Prompt "Todos"   Message  Size 40, 007 Pixel Of oDlg;
on Click MarcaTodos( lChk, @aVetor, oLbx )

@ 123, 10 Button oButInv Prompt "&Inverter"  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Inverter Seleção" Of oDlg

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt "Empresa" Size  40, 08 Of oDlg Pixel
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), cMascFil := StrTran( cMascFil, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message "Máscara Empresa ( ?? )"  Of oDlg
@ 123, 50 Button oButMarc Prompt "&Marcar"    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Marcar usando máscara ( ?? )"    Of oDlg
@ 123, 80 Button oButDMar Prompt "&Desmarcar" Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Desmarcar usando máscara ( ?? )" Of oDlg

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop "Confirma a Seleção"  Enable Of oDlg
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop "Abandona a Seleção" Enable Of oDlg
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
@since  23/12/2014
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
	MsgStop( "Não foi possível a abertura da tabela " + ;
	IIf( lShared, "de empresas (SM0).", "de empresas (SM0) de forma exclusiva." ), "ATENÇÃO" )
EndIf

Return lOpen




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³GFEAtuSXG ³ Autor   ³ Hercilio Henning Neto³ Data ³ 20/10/14  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Funcao de processamento da gravacao do SXG                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAGFE                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GFEAtuSXG()
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME
Local cTexto := ''
Local lSXG   := .F.
Local lNew   := .F.
Local aSXG   := {}
Local aSX3	 := {}
Local aEstrut:= {}
Local i,j,nX := 0
Local cAlias := ''

aEstrut := {"XG_GRUPO","XG_DESCRI","XG_DESSPA","XG_DESENG","XG_SIZEMAX","XG_SIZEMIN","XG_SIZE","XG_PICTURE"}

// Grupo de Campos
Aadd(aSXG,{"090","Tamanho da Pre Fatura","Tamanho da Pre Fatura","Tamanho da Pre Fatura",9,8,8,"@!"})

//Exemplo aSX3:
//Aadd(aSX3,{"",""}) // CAMPO,GRUPOSXG
Aadd(aSX3,{"GU3_ENDER","091"}) 
Aadd(aSX3,{"GU3_BAIRRO","092"})
Aadd(aSX3,{"GU3_EMAIL","093"})  

ProcRegua(Len(aSXG))
dbSelectArea("SXG")
dbSetOrder(1)

For i:= 1 To Len(aSXG)
	If !Empty(aSXG[i,1])
		If !dbSeek(aSXG[i,1])
			lNew:= .T.
		Else
			lNew:= .F.
		EndIf
		If lNew
			lSXG := .T.
			RecLock("SXG",lNew)
			For j:=1 To Len(aSXG[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSXG[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
		EndIf
		IncProc("Atualizando grupos de campos...")  //"Atualizando grupos de campos..."
	EndIf
Next i

dbSelectArea("SX3")
dbSetOrder(2)
For nx := 1 to Len(aSX3)
	If dbSeek(aSX3[nx][1])
		RecLock("SX3",.F.)
		SX3->X3_GRPSXG := aSX3[nx][2]
		MsUnlock()
	EndIf
Next

If lSXG
	cTexto += "Grupos de Campos Atualizados: "+cAlias+CRLF  // 
EndIf

Return cTexto

/////////////////////////////////////////////////////////////////////////////
