#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} GFE11I19
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  19/09/2013
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function GFE11I19( cEmpAmb, cFilAmb )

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

		If lAuto
			If lOk
				MsgStop( "Atualização Realizada.", "GFE11I19" )
				dbCloseAll()
			Else
				MsgStop( "Atualização não Realizada.", "GFE11I19" )
				dbCloseAll()
			EndIf
		Else
			If lOk
				Final( "Atualização Concluída." )
			Else
				Final( "Atualização não Realizada." )
			EndIf
		EndIf

		Else
			MsgStop( "Atualização não Realizada.", "GFE11I19" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "GFE11I19" )

	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  19/09/2013
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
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


			FSAtuSX3( @cTexto )


			oProcess:IncRegua1( "Dicionário de índices" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSIX( @cTexto )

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


			oProcess:IncRegua1( "Dicionário de parâmetros" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX6( @cTexto )


			oProcess:IncRegua1( "Dicionário de consultas padrão" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXB( @cTexto )
			
			GFEUMANATU("U_GFE11I19")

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
@since  19/09/2013
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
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

cTexto  += "Ínicio da Atualização" + " SX3" + CRLF + CRLF

aEstrut := { "X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", ;
             "X3_TITULO" , "X3_TITSPA" , "X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", ;
             "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  , ;
             "X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" , ;
             "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", ;
             "X3_PICTVAR", "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"   }


aAdd( aSX3, {{'GU3',.T.},{'91',.T.},{'GU3_CDERP',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Código ERP',.T.},{'Código ERP',.T.},{'Código ERP',.T.},{'Código do Emitente no ERP',.T.},{'Código do Emitente no ERP',.T.},{'Código do Emitente no ERP',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.F.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'001',.T.},{'1',.T.},{'S',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'92',.T.},{'GU3_CDCERP',.T.},{'C',.T.},{2,.T.},{0,.T.},{'Cod Comp ERP',.T.},{'',.T.},{'',.T.},{'Código da Loja do Cliente',.T.},{'',.T.},{'',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.F.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'002',.T.},{'1',.T.},{'S',.T.}} )
aAdd( aSX3, {{'GU3',.T.},{'93',.T.},{'GU3_CDTERP',.T.},{'C',.T.},{6,.T.},{0,.T.},{'Cod Tran ERP',.T.},{'',.T.},{'',.T.},{'Código do Transp. no ERP',.T.},{'',.T.},{'',.T.},{'@!',.T.},{'',.T.},{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),.T.},{'',.T.},{'',.T.},{1,.T.},{Chr(132) + Chr(128),.T.},{'',.T.},{'',.T.},{'',.T.},{'S',.T.},{'V',.T.},{'R',.T.},{'',.F.},{'',.F.},{'',.T.},{'',.T.},{'',.T.},{'',.T.},{'',.F.},{'',.T.},{'',.T.},{'5',.T.},{'S',.T.}} )
//
// Atualizando dicionário
//

nPosArq := aScan( aEstrut, { |x| AllTrim( x ) == "X3_ARQUIVO" } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x ) == "X3_ORDEM"   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x ) == "X3_CAMPO"   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x ) == "X3_TAMANHO" } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x ) == "X3_GRPSXG"  } )
nPosVld := aScan( aEstrut, { |x| AllTrim( x ) == "X3_VALID"   } )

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
				FieldPut( FieldPos( aEstrut[nJ] ), cSeqAtu )

			ElseIf FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ][1] )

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

			If aSX3[nI][nJ][2]
				If nJ <> nPosOrd  // Ordem
					cTexto += "Alterado o campo " + aSX3[nI][nPosCpo][1] + CRLF
					cTexto += "   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + " de [" + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF
					cTexto += "            para [" + AllToChar( aSX3[nI][nJ][1] )          + "]" + CRLF + CRLF

					RecLock( "SX3", .F. )
					FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ][1] )
					dbCommit()
					MsUnLock()
				EndIf
			EndIf
		Next

	EndIf

	oProcess:IncRegua2( "Atualizando Campos de Tabelas (SX3)..." )

Next nI

cTexto += CRLF + "Final da Atualização" + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSIX
Função de processamento da gravação do SIX - Indices

@author TOTVS Protheus
@since  19/09/2013
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSIX( cTexto )
Local aEstrut   := {}
Local aSIX      := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0

cTexto  += "Ínicio da Atualização" + " SIX" + CRLF + CRLF

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }

aAdd( aSIX, {'GU3','C','GU3_FILIAL+GU3_CDERP+GU3_CDCERP','Código ERP + Cod Comp ERP','+','+','S','','CODERP','S'} )
aAdd( aSIX, {'GU3','D','GU3_FILIAL+GU3_CDTERP','Cod Tran ERP','','','S','','CODTRPERP','S'} )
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
		cTexto += "Índice criado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF
	Else
		lAlt := .T.
		aAdd( aArqUpd, aSIX[nI][1] )
		If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "") == ;
		    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
			cTexto += "Chave do índice alterado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF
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

cTexto += CRLF + "Final da Atualização" + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX6
Função de processamento da gravação do SX6 - Parâmetros

@author TOTVS Protheus
@since  19/09/2013
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX6( cTexto )
Local aEstrut   := {}
Local aSX6      := {}
Local cAlias    := ""
Local cMsg      := ""
Local lContinua := .T.
Local lReclock  := .T.
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0
Local nTamFil   := Len( SX6->X6_FIL )
Local nTamVar   := Len( SX6->X6_VAR )

cTexto  += "Ínicio da Atualização" + " SX6" + CRLF + CRLF

aEstrut := { "X6_FIL"    , "X6_VAR"  , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , "X6_DSCSPA1",;
             "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI" , "X6_PYME" }

aAdd( aSX6, {'  ','MV_EMITMP','C','Modo de codificacao do emitente de transporte 0=CN','','','PJ/CPF;1=Numeracao propria','','','','','','0','0','0','S','S'} )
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
		cTexto += "Foi incluído o parâmetro " + aSX6[nI][1] + aSX6[nI][2] + " Conteúdo [" + AllTrim( aSX6[nI][13] ) + "]"+ CRLF
	Else
		lContinua := .T.
		lReclock  := .F.
		cTexto += "Foi alterado o parâmetro " + aSX6[nI][1] + aSX6[nI][2] + " de [" + ;
		AllTrim( SX6->X6_CONTEUD ) + "]" + " para [" + AllTrim( aSX6[nI][13] ) + "]" + CRLF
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

cTexto += CRLF + "Final da Atualização" + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXB
Função de processamento da gravação do SXB - Consultas Padrao

@author TOTVS Protheus
@since  19/09/2013
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXB( cTexto )
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ""
Local cMsg      := ""
Local nI        := 0
Local nJ        := 0

cTexto  += "Ínicio da Atualização" + " SXB" + CRLF + CRLF

aEstrut := { "XB_ALIAS",  "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , ;
             "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }

aAdd( aSXB, {'GU3','1','01','DB','Emitentes Transporte','Emitentes Transporte','Emitentes Transporte','GU3'} )
aAdd( aSXB, {'GU3','2','01','01','Codigo do Emitente','Codigo del Emitente','',''} )
aAdd( aSXB, {'GU3','2','02','02','Nome do Emitente','Nombre del Emitente','',''} )
aAdd( aSXB, {'GU3','2','03','03','Codigo ERP','Codigo ERP','ERP Code',''} )
aAdd( aSXB, {'GU3','2','03','12','Código Erp + Cod Com','+','+','CODERP'} )
aAdd( aSXB, {'GU3','2','04','04','Codigo Transp. ERP','Codigo Transp. ERP','ERP Transp. Code',''} )
aAdd( aSXB, {'GU3','2','04','13','Cod Tran Erp','Cod Tran Erp','Cod Tran Erp','CODTRPERP'} )
aAdd( aSXB, {'GU3','4','01','01','Cod Emitente','Cod Emitente','','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3','4','01','02','Nome','Nombre','','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3','4','01','03','Nome Abrev','Nombre Abrev','','GU3_NMABRV'} )
aAdd( aSXB, {'GU3','4','01','04','Nome Fant','Nombre Fant','','GU3_NMFAN'} )
aAdd( aSXB, {'GU3','4','01','05','Filial?','Sucursal','','GU3_EMFIL'} )
aAdd( aSXB, {'GU3','4','01','06','Transp?','Transp','','GU3_TRANSP'} )
aAdd( aSXB, {'GU3','4','01','07','Cliente?','Cliente','','GU3_CLIEN'} )
aAdd( aSXB, {'GU3','4','01','08','Fornecedor?','Proveedor','','GU3_FORN'} )
aAdd( aSXB, {'GU3','4','01','09','Autonomo?','Autonomo','','GU3_AUTON'} )
aAdd( aSXB, {'GU3','4','01','10','Cod ERP','Cod ERP','','GU3_CDERP'} )
aAdd( aSXB, {'GU3','4','01','11','Cod Compl ERP','Cod Compl ERP','','GU3_CDCERP'} )
aAdd( aSXB, {'GU3','4','01','12','Cod Transp ERP','Cod Transp ERP','','GU3_CDTERP'} )
aAdd( aSXB, {'GU3','4','02','01','Nome','Nombre','','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3','4','02','02','Cod Emitente','Cod Emitente','','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3','4','02','03','Nome Abrev','Nombre Abrev','','GU3_NMABRV'} )
aAdd( aSXB, {'GU3','4','02','04','Nome Fant','Nombre Fant','','GU3_NMFAN'} )
aAdd( aSXB, {'GU3','4','02','05','Filial?','Sucursal','','GU3_EMFIL'} )
aAdd( aSXB, {'GU3','4','02','06','Transp?','Transp','','GU3_TRANSP'} )
aAdd( aSXB, {'GU3','4','02','07','Cliente?','Cliente','','GU3_CLIEN'} )
aAdd( aSXB, {'GU3','4','02','08','Fornecedor?','Proveedor','','GU3_FORN'} )
aAdd( aSXB, {'GU3','4','02','09','Autonomo?','Autonomo','','GU3_AUTON'} )
aAdd( aSXB, {'GU3','4','02','10','Nome','Nombre','','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3','4','02','11','Cod Emitente','Cod Emitente','','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3','4','02','12','Nome Abrev','Nombre Abrev','','GU3_NMABRV'} )
aAdd( aSXB, {'GU3','4','02','13','Cod ERP','Cod ERP','','GU3_CDERP'} )
aAdd( aSXB, {'GU3','4','02','14','Cod Compl ERP','Cod Compl ERP','','GU3_CDCERP'} )
aAdd( aSXB, {'GU3','4','02','15','Cod Transp ERP','Cod Transp ERP','','GU3_CDTERP'} )
aAdd( aSXB, {'GU3','4','02','16','Nome Fant','Nombre Fant','Trade Name','GU3_NMFAN'} )
aAdd( aSXB, {'GU3','4','02','17','Filial?','Sucursal','Branch?','GU3_EMFIL'} )
aAdd( aSXB, {'GU3','4','02','18','Transp?','Transp','Carrier?','GU3_TRANSP'} )
aAdd( aSXB, {'GU3','4','02','19','Cliente?','Cliente','Customer?','GU3_CLIEN'} )
aAdd( aSXB, {'GU3','4','02','20','Fornecedor?','Proveedor','Supplier?','GU3_FORN'} )
aAdd( aSXB, {'GU3','4','02','21','Autonomo?','Autonomo','Freelancer?','GU3_AUTON'} )
aAdd( aSXB, {'GU3','4','02','22','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3','4','02','23','Cod Emitente','Cod Emitente','Issuer Code','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3','4','02','24','Nome Abrev','Nombre Abrev','Short Name','GU3_NMABRV'} )
aAdd( aSXB, {'GU3','4','02','25','Cod ERP','Cod ERP','ERP Code','GU3_CDERP'} )
aAdd( aSXB, {'GU3','4','02','26','Cod Compl ERP','Cod Compl ERP','ERP Compl. Code','GU3_CDCERP'} )
aAdd( aSXB, {'GU3','4','02','27','Cod Transp ERP','Cod Transp ERP','ERP Transp. Code','GU3_CDTERP'} )
aAdd( aSXB, {'GU3','4','03','01','Cod ERP','Cod ERP','','GU3_CDERP'} )
aAdd( aSXB, {'GU3','4','03','02','Cod Compl ERP','Cod Compl ERP','','GU3_CDCERP'} )
aAdd( aSXB, {'GU3','4','03','03','Cod Emitente','Cod Emitente','','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3','4','03','04','Nome','Nombre','','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3','4','03','05','Nome Abrev','Nombre Abrev','','GU3_NMABRV'} )
aAdd( aSXB, {'GU3','4','03','06','Nome Fant','Nombre Fant','','GU3_NMFAN'} )
aAdd( aSXB, {'GU3','4','03','07','Filial?','Sucursal','','GU3_EMFIL'} )
aAdd( aSXB, {'GU3','4','03','08','Transp?','Transp','','GU3_TRANSP'} )
aAdd( aSXB, {'GU3','4','03','09','Cliente?','Cliente','','GU3_CLIEN'} )
aAdd( aSXB, {'GU3','4','03','10','Fornecedor?','Proveedor','','GU3_FORN'} )
aAdd( aSXB, {'GU3','4','03','11','Autonomo?','Autonomo','','GU3_AUTON'} )
aAdd( aSXB, {'GU3','4','03','12','Cod ERP','Cod ERP','','GU3_CDERP'} )
aAdd( aSXB, {'GU3','4','03','13','Cod Compl ERP','Cod Compl ERP','','GU3_CDCERP'} )
aAdd( aSXB, {'GU3','4','03','14','Cod Transp ERP','Cod Transp ERP','','GU3_CDTERP'} )
aAdd( aSXB, {'GU3','4','03','28','Cod ERP','Cod ERP','ERP Code','GU3_CDERP'} )
aAdd( aSXB, {'GU3','4','03','29','Cod Compl ERP','Cod Compl ERP','ERP Compl. Code','GU3_CDCERP'} )
aAdd( aSXB, {'GU3','4','03','30','Cod Emitente','Cod Emitente','Issuer Code','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3','4','03','31','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3','4','03','32','Nome Abrev','Nombre Abrev','Short Name','GU3_NMABRV'} )
aAdd( aSXB, {'GU3','4','03','33','Nome Fant','Nombre Fant','Trade Name','GU3_NMFAN'} )
aAdd( aSXB, {'GU3','4','03','34','Filial?','Sucursal','Branch?','GU3_EMFIL'} )
aAdd( aSXB, {'GU3','4','03','35','Transp?','Transp','Carrier?','GU3_TRANSP'} )
aAdd( aSXB, {'GU3','4','03','36','Cliente?','Cliente','Customer?','GU3_CLIEN'} )
aAdd( aSXB, {'GU3','4','03','37','Fornecedor?','Proveedor','Supplier?','GU3_FORN'} )
aAdd( aSXB, {'GU3','4','03','38','Autonomo?','Autonomo','Freelancer?','GU3_AUTON'} )
aAdd( aSXB, {'GU3','4','03','39','Cod ERP','Cod ERP','ERP Code','GU3_CDERP'} )
aAdd( aSXB, {'GU3','4','03','40','Cod Compl ERP','Cod Compl ERP','ERP Compl. Code','GU3_CDCERP'} )
aAdd( aSXB, {'GU3','4','03','41','Cod Transp ERP','Cod Transp ERP','ERP Transp. Code','GU3_CDTERP'} )
aAdd( aSXB, {'GU3','4','04','01','Cod Transp ERP','Cod Transp ERP','','GU3_CDTERP'} )
aAdd( aSXB, {'GU3','4','04','02','Cod Emitente','Cod Emitente','','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3','4','04','03','Nome','Nombre','','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3','4','04','04','Nome Abrev','Nombre Abrev','','GU3_NMABRV'} )
aAdd( aSXB, {'GU3','4','04','05','Nome Fant','Nombre Fant','','GU3_NMFAN'} )
aAdd( aSXB, {'GU3','4','04','06','Filial?','Sucursal','','GU3_EMFIL'} )
aAdd( aSXB, {'GU3','4','04','07','Transp?','Transp','','GU3_TRANSP'} )
aAdd( aSXB, {'GU3','4','04','08','Cliente?','Cliente','','GU3_CLIEN'} )
aAdd( aSXB, {'GU3','4','04','09','Fornecedor?','Proveedor','','GU3_FORN'} )
aAdd( aSXB, {'GU3','4','04','10','Autonomo?','Autonomo','','GU3_AUTON'} )
aAdd( aSXB, {'GU3','4','04','11','Cod ERP','Cod ERP','','GU3_CDERP'} )
aAdd( aSXB, {'GU3','4','04','12','Cod Compl ERP','Cod Compl ERP','','GU3_CDCERP'} )
aAdd( aSXB, {'GU3','4','04','13','Cod Transp ERP','Cod Transp ERP','','GU3_CDTERP'} )
aAdd( aSXB, {'GU3','4','04','42','Cod Transp ERP','Cod Transp ERP','ERP Transp. Code','GU3_CDTERP'} )
aAdd( aSXB, {'GU3','4','04','43','Cod Emitente','Cod Emitente','Issuer Code','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3','4','04','44','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3','4','04','45','Nome Abrev','Nombre Abrev','Short Name','GU3_NMABRV'} )
aAdd( aSXB, {'GU3','4','04','46','Nome Fant','Nombre Fant','Trade Name','GU3_NMFAN'} )
aAdd( aSXB, {'GU3','4','04','47','Filial?','Sucursal','Branch?','GU3_EMFIL'} )
aAdd( aSXB, {'GU3','4','04','48','Transp?','Transp','Carrier?','GU3_TRANSP'} )
aAdd( aSXB, {'GU3','4','04','49','Cliente?','Cliente','Customer?','GU3_CLIEN'} )
aAdd( aSXB, {'GU3','4','04','50','Fornecedor?','Proveedor','Supplier?','GU3_FORN'} )
aAdd( aSXB, {'GU3','4','04','51','Autonomo?','Autonomo','Freelancer?','GU3_AUTON'} )
aAdd( aSXB, {'GU3','4','04','52','Cod ERP','Cod ERP','ERP Code','GU3_CDERP'} )
aAdd( aSXB, {'GU3','4','04','53','Cod Compl ERP','Cod Compl ERP','ERP Compl. Code','GU3_CDCERP'} )
aAdd( aSXB, {'GU3','4','04','54','Cod Transp ERP','Cod Transp ERP','ERP Transp. Code','GU3_CDTERP'} )
aAdd( aSXB, {'GU3','5','01','','','','','GU3->GU3_CDEMIT'} )
aAdd( aSXB, {'GU3','6','01','','','','','GU3->GU3_SIT=="1"'} )
aAdd( aSXB, {'GU3AUT','1','01','DB','Emitentes Autonomos','Emitentes Autonomos','Emitentes Autonomos','GU3'} )
aAdd( aSXB, {'GU3AUT','2','01','06','Autonomo?','Autonomo','',''} )
aAdd( aSXB, {'GU3AUT','2','02','02','Nome do Emitente','Nombre del Emitente','',''} )
aAdd( aSXB, {'GU3AUT','2','03','03','Codigo ERP','Codigo ERP','ERP Code',''} )
aAdd( aSXB, {'GU3AUT','2','03','12','Código Erp + Cod Com','+','+','CODERP'} )
aAdd( aSXB, {'GU3AUT','2','04','04','Codigo Transp. ERP','Codigo Transp. ERP','ERP Transp. Code',''} )
aAdd( aSXB, {'GU3AUT','2','04','13','Cod Tran Erp','Cod Tran Erp','Cod Tran Erp','CODTRPERP'} )
aAdd( aSXB, {'GU3AUT','4','01','01','Cod Emitente','Cod Emitente','','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3AUT','4','01','02','Nome','Nombre','','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3AUT','4','01','03','Natureza','Modalidad','','GU3_NATUR'} )
aAdd( aSXB, {'GU3AUT','4','01','04','Insc INSS','Insc INSS','','GU3_INSS'} )
aAdd( aSXB, {'GU3AUT','4','01','05','Dependentes','Dependientes','','GU3_NRDEP'} )
aAdd( aSXB, {'GU3AUT','4','01','06','Insc ANTT','Insc ANTT','','GU3_ANTT'} )
aAdd( aSXB, {'GU3AUT','4','01','07','Cod ERP','Cod ERP','','GU3_CDERP'} )
aAdd( aSXB, {'GU3AUT','4','01','08','Cod Compl ERP','Cod Compl ERP','','GU3_CDCERP'} )
aAdd( aSXB, {'GU3AUT','4','01','09','Cod Transp ERP','Cod Transp ERP','','GU3_CDTERP'} )
aAdd( aSXB, {'GU3AUT','4','02','01','Nome','Nombre','','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3AUT','4','02','02','Cod Emitente','Cod Emitente','','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3AUT','4','02','03','Natureza','Modalidad','','GU3_NATUR'} )
aAdd( aSXB, {'GU3AUT','4','02','04','Insc INSS','Insc INSS','','GU3_INSS'} )
aAdd( aSXB, {'GU3AUT','4','02','05','Dependentes','Dependientes','','GU3_NRDEP'} )
aAdd( aSXB, {'GU3AUT','4','02','06','Insc ANTT','Insc ANTT','','GU3_ANTT'} )
aAdd( aSXB, {'GU3AUT','4','02','07','Cod ERP','Cod ERP','','GU3_CDERP'} )
aAdd( aSXB, {'GU3AUT','4','02','08','Cod Compl ERP','Cod Compl ERP','','GU3_CDCERP'} )
aAdd( aSXB, {'GU3AUT','4','02','09','Cod Transp ERP','Cod Transp ERP','','GU3_CDTERP'} )
aAdd( aSXB, {'GU3AUT','4','02','10','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3AUT','4','02','11','Cod Emitente','Cod Emitente','Issuer Code','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3AUT','4','02','12','Natureza','Modalidad','Class','GU3_NATUR'} )
aAdd( aSXB, {'GU3AUT','4','02','13','Insc INSS','Insc INSS','INSS Reg.','GU3_INSS'} )
aAdd( aSXB, {'GU3AUT','4','02','14','Dependentes','Dependientes','Dependents','GU3_NRDEP'} )
aAdd( aSXB, {'GU3AUT','4','02','15','Insc ANTT','Insc ANTT','ANTT Reg.','GU3_ANTT'} )
aAdd( aSXB, {'GU3AUT','4','02','16','Cod ERP','Cod ERP','ERP Code','GU3_CDERP'} )
aAdd( aSXB, {'GU3AUT','4','02','17','Cod Compl ERP','Cod Compl ERP','ERP Compl. Code','GU3_CDCERP'} )
aAdd( aSXB, {'GU3AUT','4','02','18','Cod Transp ERP','Cod Transp ERP','ERP Transp. Code','GU3_CDTERP'} )
aAdd( aSXB, {'GU3AUT','4','03','01','Cod ERP','Cod ERP','','GU3_CDERP'} )
aAdd( aSXB, {'GU3AUT','4','03','02','Cod Compl ERP','Cod Compl ERP','','GU3_CDCERP'} )
aAdd( aSXB, {'GU3AUT','4','03','03','Cod Emitente','Cod Emitente','','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3AUT','4','03','04','Nome','Nombre','','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3AUT','4','03','05','Natureza','Modalidad','','GU3_NATUR'} )
aAdd( aSXB, {'GU3AUT','4','03','06','Insc INSS','Insc INSS','','GU3_INSS'} )
aAdd( aSXB, {'GU3AUT','4','03','07','Dependentes','Dependientes','','GU3_NRDEP'} )
aAdd( aSXB, {'GU3AUT','4','03','08','Insc ANTT','Insc ANTT','','GU3_ANTT'} )
aAdd( aSXB, {'GU3AUT','4','03','09','Cod Transp ERP','Cod Transp ERP','','GU3_CDTERP'} )
aAdd( aSXB, {'GU3AUT','4','03','19','Cod ERP','Cod ERP','ERP Code','GU3_CDERP'} )
aAdd( aSXB, {'GU3AUT','4','03','20','Cod Compl ERP','Cod Compl ERP','ERP Compl. Code','GU3_CDCERP'} )
aAdd( aSXB, {'GU3AUT','4','03','21','Cod Emitente','Cod Emitente','Issuer Code','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3AUT','4','03','22','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3AUT','4','03','23','Natureza','Modalidad','Class','GU3_NATUR'} )
aAdd( aSXB, {'GU3AUT','4','03','24','Insc INSS','Insc INSS','INSS Reg.','GU3_INSS'} )
aAdd( aSXB, {'GU3AUT','4','03','25','Dependentes','Dependientes','Dependents','GU3_NRDEP'} )
aAdd( aSXB, {'GU3AUT','4','03','26','Insc ANTT','Insc ANTT','ANTT Reg.','GU3_ANTT'} )
aAdd( aSXB, {'GU3AUT','4','03','27','Cod Transp ERP','Cod Transp ERP','ERP Transp. Code','GU3_CDTERP'} )
aAdd( aSXB, {'GU3AUT','4','04','01','Cod Transp ERP','Cod Transp ERP','','GU3_CDTERP'} )
aAdd( aSXB, {'GU3AUT','4','04','02','Cod Emitente','Cod Emitente','','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3AUT','4','04','03','Nome','Nombre','','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3AUT','4','04','04','Natureza','Modalidad','','GU3_NATUR'} )
aAdd( aSXB, {'GU3AUT','4','04','05','Insc INSS','Insc INSS','','GU3_INSS'} )
aAdd( aSXB, {'GU3AUT','4','04','06','Dependentes','Dependientes','','GU3_NRDEP'} )
aAdd( aSXB, {'GU3AUT','4','04','07','Insc ANTT','Insc ANTT','','GU3_ANTT'} )
aAdd( aSXB, {'GU3AUT','4','04','08','Cod ERP','Cod ERP','','GU3_CDERP'} )
aAdd( aSXB, {'GU3AUT','4','04','09','Cod Compl ERP','Cod Compl ERP','','GU3_CDCERP'} )
aAdd( aSXB, {'GU3AUT','4','04','28','Cod Transp ERP','Cod Transp ERP','ERP Transp. Code','GU3_CDTERP'} )
aAdd( aSXB, {'GU3AUT','4','04','29','Cod Emitente','Cod Emitente','Issuer Code','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3AUT','4','04','30','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3AUT','4','04','31','Natureza','Modalidad','Class','GU3_NATUR'} )
aAdd( aSXB, {'GU3AUT','4','04','32','Insc INSS','Insc INSS','INSS Reg.','GU3_INSS'} )
aAdd( aSXB, {'GU3AUT','4','04','33','Dependentes','Dependientes','Dependents','GU3_NRDEP'} )
aAdd( aSXB, {'GU3AUT','4','04','34','Insc ANTT','Insc ANTT','ANTT Reg.','GU3_ANTT'} )
aAdd( aSXB, {'GU3AUT','4','04','35','Cod ERP','Cod ERP','ERP Code','GU3_CDERP'} )
aAdd( aSXB, {'GU3AUT','4','04','36','Cod Compl ERP','Cod Compl ERP','ERP Compl. Code','GU3_CDCERP'} )
aAdd( aSXB, {'GU3AUT','5','01','','','','','GU3->GU3_CDEMIT'} )
aAdd( aSXB, {'GU3AUT','6','01','','','','','GU3->GU3_AUTON=="1" .AND. GU3->GU3_SIT=="1"'} )
aAdd( aSXB, {'GU3FOR','1','01','DB','Fornecedores','Fornecedores','Fornecedores','GU3'} )
aAdd( aSXB, {'GU3FOR','2','01','01','Cod Emitente','Cod Emisor','Cod Issuer','CODIGO'} )
aAdd( aSXB, {'GU3FOR','2','02','02','Nome','Nombre','Name','NOME'} )
aAdd( aSXB, {'GU3FOR','2','03','03','Nome Abrev','Nombre Abrev','Name Abrev','NOME ABREV'} )
aAdd( aSXB, {'GU3FOR','2','04','04','Nome Fant','Nombre Fant','Trade Name','NOME FANT'} )
aAdd( aSXB, {'GU3FOR','4','01','01','Cod Emitente','Cod Emisor','Cod Issuer','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3FOR','4','01','02','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3FOR','4','01','03','Nome Abrev','Nombre Abrev','Name Abrev','GU3_NMABRV'} )
aAdd( aSXB, {'GU3FOR','4','01','04','Nome Fant','Nombre Fant','Trade Name','GU3_NMFAN'} )
aAdd( aSXB, {'GU3FOR','5','01','','','','','GU3->GU3_CDEMIT'} )
aAdd( aSXB, {'GU3FOR','6','01','','','','','GU3->GU3_SIT == "1" .And. GU3->GU3_FORN == "1"'} )
aAdd( aSXB, {'GU3GUC','1','01','DB','Emitente Cliente','Emitente cliente','Drawer Client','GU3'} )
aAdd( aSXB, {'GU3GUC','2','01','01','Codigo do Emitente','Codigo del emitente','Drawer Code',''} )
aAdd( aSXB, {'GU3GUC','2','02','02','Nome do Emitente','Nombree del emitente','Drawer Name',''} )
aAdd( aSXB, {'GU3GUC','2','03','12','Código Erp + Cod Com','+','+','CODERP'} )
aAdd( aSXB, {'GU3GUC','2','04','13','Cod Tran Erp','Cod Tran Erp','','CODTRPERP'} )
aAdd( aSXB, {'GU3GUC','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'GU3GUC','4','01','01','Cod Emitente','Cod. emitente','Drawer Code','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3GUC','4','01','02','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3GUC','4','01','03','Nome Abrev','Nombre abrev.','Name Abrev.','GU3_NMABRV'} )
aAdd( aSXB, {'GU3GUC','4','01','04','Nome Fant','Nombre Fant.','Trade Name','GU3_NMFAN'} )
aAdd( aSXB, {'GU3GUC','4','01','05','Código ERP','Código ERP','Código ERP','GU3_CDERP'} )
aAdd( aSXB, {'GU3GUC','4','01','06','Cod Comp ERP','Cod Comp ERP','Cod Comp ERP','GU3_CDCERP'} )
aAdd( aSXB, {'GU3GUC','4','01','07','Cod Tran ERP','Cod Tran ERP','Cod Tran ERP','GU3_CDTERP'} )
aAdd( aSXB, {'GU3GUC','4','02','01','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3GUC','4','02','02','Cod Emitente','Cod. emitente','Drawer Code','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3GUC','4','02','03','Nome Abrev','Nombre abrev.','Name Abrev.','GU3_NMABRV'} )
aAdd( aSXB, {'GU3GUC','4','02','04','Nome Fant','Nombre Fant.','Trade Name','GU3_NMFAN'} )
aAdd( aSXB, {'GU3GUC','4','02','05','Código ERP','Código ERP','Código ERP','GU3_CDERP'} )
aAdd( aSXB, {'GU3GUC','4','02','06','Cod Comp ERP','','Cod Comp ERP','GU3_CDCERP'} )
aAdd( aSXB, {'GU3GUC','4','02','07','Cod Tran ERP','','Cod Tran ERP','GU3_CDTERP'} )
aAdd( aSXB, {'GU3GUC','4','02','08','Nome Fant','Nombre Fant.','Trade Name','GU3_NMFAN'} )
aAdd( aSXB, {'GU3GUC','4','03','01','Código ERP','Código ERP','Código ERP','GU3_CDERP'} )
aAdd( aSXB, {'GU3GUC','4','03','02','Cod Comp ERP','Cod Comp ERP','Cod Comp ERP','GU3_CDCERP'} )
aAdd( aSXB, {'GU3GUC','4','03','03','Cod Emitente','Cod Emisor','Cod Issuer','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3GUC','4','03','04','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3GUC','4','03','05','Nome Abrev','Nombre Abrev','Name Abrev','GU3_NMABRV'} )
aAdd( aSXB, {'GU3GUC','4','03','06','Nome Fant','Nombre Fant','Trade Name','GU3_NMFAN'} )
aAdd( aSXB, {'GU3GUC','4','03','07','Cod Tran ERP','Cod Tran ERP','Cod Tran ERP','GU3_CDTERP'} )
aAdd( aSXB, {'GU3GUC','4','04','01','Cod Tran ERP','Cod Tran ERP','Cod Tran ERP','GU3_CDTERP'} )
aAdd( aSXB, {'GU3GUC','4','04','02','Cod Emitente','Cod Emisor','Cod Issuer','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3GUC','4','04','03','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3GUC','4','04','04','Nome Abrev','Nombre Abrev','Name Abrev','GU3_NMABRV'} )
aAdd( aSXB, {'GU3GUC','4','04','05','Nome Fant','Nombre Fant','Trade Name','GU3_NMFAN'} )
aAdd( aSXB, {'GU3GUC','4','04','06','Código ERP','Código ERP','Código ERP','GU3_CDERP'} )
aAdd( aSXB, {'GU3GUC','4','04','07','Cod Comp ERP','Cod Comp ERP','Cod Comp ERP','GU3_CDCERP'} )
aAdd( aSXB, {'GU3GUC','5','01','','','','','GU3->GU3_CDEMIT'} )
aAdd( aSXB, {'GU3GUC','6','01','','','','','GU3->GU3_CLIEN == "1" .AND. GU3->GU3_SIT == "1"'} )
aAdd( aSXB, {'GU3GVA','1','01','DB','Emitente Transporte','Emitente transporte','Transport Drawer','GU3'} )
aAdd( aSXB, {'GU3GVA','2','01','01','Codigo do Emitente','Codigo del emitente','Drawer Code',''} )
aAdd( aSXB, {'GU3GVA','2','02','02','Nome do Emitente','Nombre del emitente','Drawer Name',''} )
aAdd( aSXB, {'GU3GVA','2','03','12','Código Erp + Cod Com','+','+','CODERP'} )
aAdd( aSXB, {'GU3GVA','2','04','13','Cod Tran Erp','Cod Tran Erp','','CODTRPERP'} )
aAdd( aSXB, {'GU3GVA','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'GU3GVA','4','01','01','Cod Emitente','Cod. emitente','Drawer Code','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3GVA','4','01','02','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3GVA','4','01','03','Código ERP','Código ERP','Código ERP','GU3_CDERP'} )
aAdd( aSXB, {'GU3GVA','4','01','04','Cod Comp ERP','','Cod Comp ERP','GU3_CDCERP'} )
aAdd( aSXB, {'GU3GVA','4','01','05','Cod Tran ERP','Cod Tran ERP','Cod Tran ERP','GU3_CDTERP'} )
aAdd( aSXB, {'GU3GVA','4','02','01','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3GVA','4','02','02','Cod Emitente','Cod. emitente','Drawer Code','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3GVA','4','02','03','Código ERP','Código ERP','Código ERP','GU3_CDERP'} )
aAdd( aSXB, {'GU3GVA','4','02','04','Cod Comp ERP','Cod Comp ERP','','GU3_CDCERP'} )
aAdd( aSXB, {'GU3GVA','4','02','05','Cod Tran ERP','Cod Tran ERP','Cod Tran ERP','GU3_CDTERP'} )
aAdd( aSXB, {'GU3GVA','4','03','01','Código ERP','Código ERP','Código ERP','GU3_CDERP'} )
aAdd( aSXB, {'GU3GVA','4','03','02','Cod Comp ERP','Cod Comp ERP','Cod Comp ERP','GU3_CDCERP'} )
aAdd( aSXB, {'GU3GVA','4','03','03','Cod Emitente','Cod Emisor','Cod Issuer','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3GVA','4','03','04','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3GVA','4','03','05','Cod Tran ERP','Cod Tran ERP','Cod Tran ERP','GU3_CDTERP'} )
aAdd( aSXB, {'GU3GVA','4','04','01','Cod Tran ERP','Cod Tran ERP','Cod Tran ERP','GU3_CDTERP'} )
aAdd( aSXB, {'GU3GVA','4','04','02','Cod Emitente','Cod Emisor','Cod Issuer','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3GVA','4','04','03','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3GVA','4','04','04','Código ERP','Código ERP','Código ERP','GU3_CDERP'} )
aAdd( aSXB, {'GU3GVA','4','04','05','Cod Comp ERP','Cod Comp ERP','Cod Comp ERP','GU3_CDCERP'} )
aAdd( aSXB, {'GU3GVA','5','01','','','','','GU3->GU3_CDEMIT'} )
aAdd( aSXB, {'GU3GVA','6','01','','','','','(GU3->GU3_TRANSP == "1" .OR. GU3->GU3_AUTON == "1") .AND. GU3->GU3_SIT == "1"'} )
aAdd( aSXB, {'GU3TR2','1','01','DB','Transportadores','Transportadores','Carriers','GU3'} )
aAdd( aSXB, {'GU3TR2','2','01','05','Transportador?','¿Transportador?','Carrier ?',''} )
aAdd( aSXB, {'GU3TR2','2','02','02','Nome do Emitente','Nombre del emitente','Drawer Name',''} )
aAdd( aSXB, {'GU3TR2','2','03','12','Código Erp + Cod Com','+','+','CODERP'} )
aAdd( aSXB, {'GU3TR2','2','04','13','Cod Tran Erp','Cod Tran Erp','','CODTRPERP'} )
aAdd( aSXB, {'GU3TR2','4','01','01','Cod Emitente','Cod. emitente','Drawer Code','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3TR2','4','01','02','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3TR2','4','01','03','Natureza','Natureza','Class','GU3_NATUR'} )
aAdd( aSXB, {'GU3TR2','4','01','04','Transp?','¿Transp?','Transp?','GU3_TRANSP'} )
aAdd( aSXB, {'GU3TR2','4','01','05','Autonomo?','¿Autonomo?','Freelancer?','GU3_AUTON'} )
aAdd( aSXB, {'GU3TR2','4','02','01','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3TR2','4','02','02','Cod Emitente','Cod. emitente','Drawer Code','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3TR2','4','02','03','Natureza','Naturaleza','Class','GU3_NATUR'} )
aAdd( aSXB, {'GU3TR2','4','02','04','Transp?','¿Transp?','Transp?','GU3_TRANSP'} )
aAdd( aSXB, {'GU3TR2','4','02','05','Autonomo?','¿Autonomo?','Freelancer?','GU3_AUTON'} )
aAdd( aSXB, {'GU3TR2','4','02','06','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3TR2','4','02','07','Cod Emitente','Cod. emitente','Drawer Code','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3TR2','4','02','08','Natureza','Naturaleza','Class','GU3_NATUR'} )
aAdd( aSXB, {'GU3TR2','4','02','09','Transp?','¿Transp?','Transp?','GU3_TRANSP'} )
aAdd( aSXB, {'GU3TR2','4','02','10','Autonomo?','¿Autonomo?','Freelancer?','GU3_AUTON'} )
aAdd( aSXB, {'GU3TR2','4','03','01','Código ERP','Código ERP','Código ERP','GU3_CDERP'} )
aAdd( aSXB, {'GU3TR2','4','03','02','Cod Comp ERP','Cod Comp ERP','Cod Comp ERP','GU3_CDCERP'} )
aAdd( aSXB, {'GU3TR2','4','03','03','Cod Emitente','Cod Emisor','Cod Issuer','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3TR2','4','03','04','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3TR2','4','03','05','Natureza','Naturaleza','Class','GU3_NATUR'} )
aAdd( aSXB, {'GU3TR2','4','03','06','Transp?','¿Transp?','Carrier','GU3_TRANSP'} )
aAdd( aSXB, {'GU3TR2','4','03','07','Autonomo?','¿Autonomo?','Autonomous','GU3_AUTON'} )
aAdd( aSXB, {'GU3TR2','4','03','08','Cod Tran ERP','Cod Tran ERP','Cod Tran ERP','GU3_CDTERP'} )
aAdd( aSXB, {'GU3TR2','4','04','01','Cod Tran ERP','Cod Tran ERP','Cod Tran ERP','GU3_CDTERP'} )
aAdd( aSXB, {'GU3TR2','4','04','02','Cod Emitente','Cod Emisor','Cod Issuer','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3TR2','4','04','03','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3TR2','4','04','04','Natureza','Naturaleza','Class','GU3_NATUR'} )
aAdd( aSXB, {'GU3TR2','4','04','05','Transp?','¿Transp?','Carrier','GU3_TRANSP'} )
aAdd( aSXB, {'GU3TR2','4','04','06','Autonomo?','¿Autonomo?','Autonomous','GU3_AUTON'} )
aAdd( aSXB, {'GU3TR2','4','04','07','Código ERP','Código ERP','Código ERP','GU3_CDERP'} )
aAdd( aSXB, {'GU3TR2','4','04','08','Cod Comp ERP','Cod Comp ERP','Cod Comp ERP','GU3_CDCERP'} )
aAdd( aSXB, {'GU3TR2','5','01','','','','','GU3TRP->GU3_CDEMIT'} )
aAdd( aSXB, {'GU3TR2','6','01','','','','','GU3TRP->GU3_SIT=="1" .AND. (GU3TRP->GU3_TRANSP=="1" .OR. GU3TRP->GU3_AUTON=="1")'} )
aAdd( aSXB, {'GU3TRP','1','01','DB','Transportadores','Transportadores','Carriers','GU3'} )
aAdd( aSXB, {'GU3TRP','2','01','01','Cod Emitente','Cod. emitente','Issuer Code',''} )
aAdd( aSXB, {'GU3TRP','2','02','02','Nome do Emitente','Nombre del emitente','Issuer Name',''} )
aAdd( aSXB, {'GU3TRP','2','03','03','Nome Abrev','Nombre abrevia.','Short Name',''} )
aAdd( aSXB, {'GU3TRP','2','04','11','Cnpj/Cpf','Rfc/Cpf','Cnpj/Cpf','IDFEDERAL'} )
aAdd( aSXB, {'GU3TRP','2','05','12','Código Erp + Cod Com','+','+','CODERP'} )
aAdd( aSXB, {'GU3TRP','2','06','13','Cod Tran Erp','Cod Tran Erp','Cod Tran Erp','CODTRPERP'} )
aAdd( aSXB, {'GU3TRP','4','01','01','Código','Codigo','Code','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3TRP','4','01','02','Nome Abrev','Nombre/Abrev','Short Name','GU3_NMABRV'} )
aAdd( aSXB, {'GU3TRP','4','01','03','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3TRP','4','01','04','Cidade','Ciudad','City','POSICIONE("GU7",1,xFilial("GU7")+GU3->GU3_NRCID,"GU7_NMCID")'} )
aAdd( aSXB, {'GU3TRP','4','01','05','CNPJ/CPF','RNPJ/RPF','CNPJ/CPF','GU3_IDFED'} )
aAdd( aSXB, {'GU3TRP','4','01','06','Código ERP','Código ERP','Código ERP','GU3_CDERP'} )
aAdd( aSXB, {'GU3TRP','4','01','07','Cod Comp ERP','','Cod Comp ERP','GU3_CDCERP'} )
aAdd( aSXB, {'GU3TRP','4','01','08','Cod Tran ERP','','Cod Tran ERP','GU3_CDTERP'} )
aAdd( aSXB, {'GU3TRP','4','02','01','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3TRP','4','02','02','Código','Codigo','Code','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3TRP','4','02','03','Nome Abrev','Nombre/Abrev','Short Name','GU3_NMABRV'} )
aAdd( aSXB, {'GU3TRP','4','02','04','Cidade','Ciudad','City','POSICIONE("GU7",1,xFilial("GU7")+GU3->GU3_NRCID,"GU7_NMCID")'} )
aAdd( aSXB, {'GU3TRP','4','02','05','CNPJ/CPF','RNPJ/RPF','CNPJ/CPF','GU3_IDFED'} )
aAdd( aSXB, {'GU3TRP','4','02','06','Código ERP','Código ERP','Código ERP','GU3_CDERP'} )
aAdd( aSXB, {'GU3TRP','4','02','07','Cod Comp ERP','','Cod Comp ERP','GU3_CDCERP'} )
aAdd( aSXB, {'GU3TRP','4','02','08','Cod Tran ERP','','Cod Tran ERP','GU3_CDTERP'} )
aAdd( aSXB, {'GU3TRP','4','03','01','Nome Abrev','Nombre/Abrev','Short Name','GU3_NMABRV'} )
aAdd( aSXB, {'GU3TRP','4','03','02','Código','Codigo','Code','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3TRP','4','03','03','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3TRP','4','03','04','Cidade','Ciudad','City','POSICIONE("GU7",1,xFilial("GU7")+GU3->GU3_NRCID,"GU7_NMCID")'} )
aAdd( aSXB, {'GU3TRP','4','03','05','CNPJ/CPF','RNPJ/RPF','CNPJ/CPF','GU3_IDFED'} )
aAdd( aSXB, {'GU3TRP','4','03','06','Código ERP','Código ERP','Código ERP','GU3_CDERP'} )
aAdd( aSXB, {'GU3TRP','4','03','07','Cod Comp ERP','','Cod Comp ERP','GU3_CDCERP'} )
aAdd( aSXB, {'GU3TRP','4','03','08','Cod Tran ERP','','Cod Tran ERP','GU3_CDTERP'} )
aAdd( aSXB, {'GU3TRP','4','04','01','CNPJ/CPF','RNPJ/RPF','CNPJ/CPF','GU3_IDFED'} )
aAdd( aSXB, {'GU3TRP','4','04','02','Código','Codigo','Code','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3TRP','4','04','03','Nome Abrev','Nombre/Abrev','Short Name','GU3_NMABRV'} )
aAdd( aSXB, {'GU3TRP','4','04','04','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3TRP','4','04','05','Cidade','Ciudad','City','POSICIONE("GU7",1,xFilial("GU7")+GU3->GU3_NRCID,"GU7_NMCID")'} )
aAdd( aSXB, {'GU3TRP','4','04','06','Código ERP','Código ERP','Código ERP','GU3_CDERP'} )
aAdd( aSXB, {'GU3TRP','4','04','07','Cod Comp ERP','','Cod Comp ERP','GU3_CDCERP'} )
aAdd( aSXB, {'GU3TRP','4','04','08','Cod Tran ERP','','Cod Tran ERP','GU3_CDTERP'} )
aAdd( aSXB, {'GU3TRP','4','05','01','Código ERP','Código ERP','Código ERP','GU3_CDERP'} )
aAdd( aSXB, {'GU3TRP','4','05','02','Cod Comp ERP','','Cod Comp ERP','GU3_CDCERP'} )
aAdd( aSXB, {'GU3TRP','4','05','03','Código','Codigo','Code','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3TRP','4','05','04','Nome Abrev','Nombre/Abrev','Short Name','GU3_NMABRV'} )
aAdd( aSXB, {'GU3TRP','4','05','05','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3TRP','4','05','06','Cidade','Ciudad','City','POSICIONE("GU7",1,xFilial("GU7")+GU3->GU3_NRCID,"GU7_NMCID")'} )
aAdd( aSXB, {'GU3TRP','4','05','07','CNPJ/CPF','RNPJ/RPF','CNPJ/CPF','GU3_IDFED'} )
aAdd( aSXB, {'GU3TRP','4','05','08','Cod Tran ERP','','Cod Tran ERP','GU3_CDTERP'} )
aAdd( aSXB, {'GU3TRP','4','06','01','Cod Tran ERP','','Cod Tran ERP','GU3_CDTERP'} )
aAdd( aSXB, {'GU3TRP','4','06','02','Código','Codigo','Code','GU3_CDEMIT'} )
aAdd( aSXB, {'GU3TRP','4','06','03','Nome Abrev','Nombre/Abrev','Short Name','GU3_NMABRV'} )
aAdd( aSXB, {'GU3TRP','4','06','04','Nome','Nombre','Name','GU3_NMEMIT'} )
aAdd( aSXB, {'GU3TRP','4','06','05','Cidade','Ciudad','City','POSICIONE("GU7",1,xFilial("GU7")+GU3->GU3_NRCID,"GU7_NMCID")'} )
aAdd( aSXB, {'GU3TRP','4','06','06','CNPJ/CPF','RNPJ/RPF','CNPJ/CPF','GU3_IDFED'} )
aAdd( aSXB, {'GU3TRP','4','06','07','Código ERP','Código ERP','Código ERP','GU3_CDERP'} )
aAdd( aSXB, {'GU3TRP','4','06','08','Cod Comp ERP','','Cod Comp ERP','GU3_CDCERP'} )
aAdd( aSXB, {'GU3TRP','5','01','','','','','GU3->GU3_CDEMIT'} )
aAdd( aSXB, {'GU3TRP','6','01','','','','','GU3->GU3_SIT=="1".AND.(GU3->GU3_TRANSP=="1".OR. GU3->GU3_AUTON=="1")'} )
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
				cTexto += "Foi incluída a consulta padrão " + aSXB[nI][1] + CRLF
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

				RecLock( "SXB", .F. )
				FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
				dbCommit()
				MsUnLock()

				If !( aSXB[nI][1] $ cAlias )
					cAlias += aSXB[nI][1] + "/"
					cTexto += "Foi alterada a consulta padrão " + aSXB[nI][1] + CRLF
				EndIf

			Next

		EndIf

	EndIf

	oProcess:IncRegua2( "Atualizando Consultas Padrões (SXB)..." )

Next nI

cTexto += CRLF + "Final da Atualização" + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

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
@since  19/09/2013
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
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


/////////////////////////////////////////////////////////////////////////////
