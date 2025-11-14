#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ GFE11556 บ Autor ณ TOTVS Protheus     บ Data ณ  21/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ GFE11556   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function GFE11557( cEmpAmb, cFilAmb )

Local   aSay      := {}
Local   aButton   := {}
Local   aMarcadas := {}
Local   cTitulo   := "ATUALIZAวรO DE DICIONมRIOS E TABELAS"
Local   cDesc1    := "Esta rotina tem como fun็ใo fazer  a atualiza็ใo  dos dicionแrios do Sistema ( SX?/SIX )"
Local   cDesc2    := "Este processo deve ser executado em modo EXCLUSIVO, ou seja nใo podem haver outros"
Local   cDesc3    := "usuแrios  ou  jobs utilizando  o sistema.  ษ extremamente recomendav้l  que  se  fa็a um"
Local   cDesc4    := "BACKUP  dos DICIONมRIOS  e da  BASE DE DADOS antes desta atualiza็ใo, para que caso "
Local   cDesc5    := "ocorra eventuais falhas, esse backup seja ser restaurado."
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
		If lAuto .OR. MsgNoYes( "Confirma a atualiza็ใo dos dicionแrios ?", cTitulo )
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando GFE11557", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

		If lAuto
			If lOk
				dbCloseAll()
			Else
				Final( "Atualiza็ใo nใo Realizada." )
			EndIf
		Else
			If lOk
				Final( "Atualiza็ใo Concluํda." )
			Else
				Final( "Atualiza็ใo nใo Realizada." )
			EndIf
		EndIf

		Else
			MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11557" )

		EndIf

	Else
		MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11557" )

	EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ TOTVS Protheus     บ Data ณ  21/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da grava็ใo dos arquivos           ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSTProc    - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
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
		// So adiciona no aRecnoSM0 se a empresa for diferente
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
				MsgStop( "Atualiza็ใo da empresa " + aRecnoSM0[nI][2] + " nใo efetuada." )
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.
			
			//Por enquanto nใo terแ valida็ใo, para permitir executar por fora.
			/*If !lMan .And. !GFEUMANCAD("U_GFE11557", @cTexto)
				RpcClearEnv()
				Final(cTexto)
			EndIf*/
			
			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += "Empresa : " + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF

			oProcess:SetRegua1( 8 )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX3         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			FSAtuSX3( @cTexto )

			oProcess:IncRegua1( "Dicionแrio de dados" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			oProcess:IncRegua2( "Atualizando campos/ํndices" )

			// Alteracao fisica dos arquivos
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
					MsgStop( "Ocorreu um erro desconhecido durante a atualiza็ใo da tabela : " + aArqUpd[nX] + ". Verifique a integridade do dicionแrio e da tabela.", "ATENวรO" )
					cTexto += "Ocorreu um erro desconhecido durante a atualiza็ใo da estrutura da tabela : " + aArqUpd[nX] + CRLF
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SXB         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Dicionแrio de consultas padrใo" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXB( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza os helps                 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Helps de Campo" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuHlp( @cTexto )
			
			GFEUMANATU("U_GFE11557")
			
			RpcClearEnv()

		Next nI

	EndIf

Else

	lRet := .F.

EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX3 บ Autor ณ TOTVS Protheus     บ Data ณ  21/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX3 - Campos        ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX3   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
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
Local nSeqAtu   := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )

cTexto  += "Inicio da Atualizacao" + " SX3" + CRLF + CRLF

aEstrut := { "X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", ;
             "X3_TITULO" , "X3_TITSPA" , "X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", ;
             "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  , ;
             "X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" , ;
             "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", ;
             "X3_PICTVAR", "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"   }

//
// Tabela GWF
//
aAdd( aSX3, {'GWF','55','GWF_ADICIS','C',1,0,'Ad. ICMS/ISS','Ad. ICMS/ISS','Ad. ICMS/ISS','Adiciona ICMS/ISS Frete','Adiciona ICMS/ISS Frete','Adiciona ICMS/ISS Frete','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',0,	Chr(254) + Chr(192),'','','','N','A','R','','','1=Sim;2=Nao','1=Sim;2=Nao','1=Sim;2=Nao','','','','','2','S'} )
//
// Tabela GWH
//
aAdd( aSX3, {'GWH','02','GWH_NRDC','C',16,0,'Numero DC','Numero DC','DC Nmb','Numero Docto Carga','Numero Docto Carga','Cargo Document No.','@!','ExistCpo("GW1",,8)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GWUFC',1,	Chr(151) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
//
// Atualizando dicionแrio
//

nPosArq := aScan( aEstrut, { |x| AllTrim( x ) == "X3_ARQUIVO" } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x ) == "X3_ORDEM"   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x ) == "X3_CAMPO"   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x ) == "X3_TAMANHO" } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x ) == "X3_GRPSXG"  } )

aSort( aSX3,,, { |x,y| x[nPosArq]+x[nPosOrd]+x[nPosCpo] < y[nPosArq]+y[nPosOrd]+y[nPosCpo] } )

oProcess:SetRegua2( Len( aSX3 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 )
cAliasAtu := ""

For nI := 1 To Len( aSX3 )

	//
	// Verifica se o campo faz parte de um grupo e ajsuta tamanho
	//
	If !Empty( aSX3[nI][nPosSXG] )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX3[nI][nPosSXG] ) )
			If aSX3[nI][nPosTam] <> SXG->XG_SIZE
				aSX3[nI][nPosTam] := SXG->XG_SIZE
				cTexto += "O tamanho do campo " + aSX3[nI][nPosCpo] + " nao atualizado e foi mantido em ["
				cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF
				cTexto += "   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]" + CRLF + CRLF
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
				FieldPut( FieldPos( aEstrut[nJ] ), cSeqAtu )

			ElseIf FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )

			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

		cTexto += "Criado o campo " + aSX3[nI][nPosCpo] + CRLF

	Else

		//
		// Verifica se o campo faz parte de um grupo e ajsuta tamanho
		//
		If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG]
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( SX3->X3_GRPSXG ) )
				If aSX3[nI][nPosTam] <> SXG->XG_SIZE
					aSX3[nI][nPosTam] := SXG->XG_SIZE
					cTexto +=  "O tamanho do campo " + aSX3[nI][nPosCpo] + " nao atualizado e foi mantido em ["
					cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]"+ CRLF
					cTexto +=  "   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]" + CRLF + CRLF
				EndIf
			EndIf
		EndIf

		//
		// Verifica todos os campos
		//
		For nJ := 1 To Len( aSX3[nI] )

			If nJ <> nPosOrd  // Ordem
				cTexto += "Alterado o campo " + aSX3[nI][nPosCpo] + CRLF
				cTexto += "   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + " de [" + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF
				cTexto += "            para [" + AllToChar( aSX3[nI][nJ] )          + "]" + CRLF + CRLF

				RecLock( "SX3", .F. )
				FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
				dbCommit()
				MsUnLock()
			EndIf
		Next

	EndIf

	oProcess:IncRegua2( "Atualizando Campos de Tabelas (SX3)..." )

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSXB บ Autor ณ TOTVS Protheus     บ Data ณ  21/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SXB - Consultas Pad ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSXB   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSXB( cTexto )
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ""
Local cMsg      := ""
Local nI        := 0
Local nJ        := 0

cTexto  += "Inicio da Atualizacao" + " SXB" + CRLF + CRLF

aEstrut := { "XB_ALIAS",  "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , ;
             "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }

//
// Consulta GWUFC
//
aAdd( aSXB, {'GWUFC','1','01','DB','DC+Trecho Frete Comb','DC+Trecho Frete Comb','DC+Trecho Frete Comb','GWU'} )
aAdd( aSXB, {'GWUFC','2','01','01','Tipo docto + Emissor','Tipo docto + Emisor','Doc. Type + Issuer +','PK'} )
aAdd( aSXB, {'GWUFC','2','02','04','Numero docto','Numero docto','Doc Nmb','NRDOCTO'} )
aAdd( aSXB, {'GWUFC','4','01','01','Tipo Docto','Tipo Docto','Doc. Type','GWU_CDTPDC'} )
aAdd( aSXB, {'GWUFC','4','01','02','Emissor','Emisor','Issuer','GWU_EMISDC'} )
aAdd( aSXB, {'GWUFC','4','01','03','Serie','Serie','Series','GWU_SERDC'} )
aAdd( aSXB, {'GWUFC','4','01','04','Numero Docto','Numero Docto','Doc Nmb','GWU_NRDC'} )
aAdd( aSXB, {'GWUFC','4','01','05','Sequencia','Secuencia','Sequence','GWU_SEQ'} )
aAdd( aSXB, {'GWUFC','4','02','01','Tipo Docto','Tipo Docto','Doc. Type','GWU_CDTPDC'} )
aAdd( aSXB, {'GWUFC','4','02','02','Emissor','Emisor','Issuer','GWU_EMISDC'} )
aAdd( aSXB, {'GWUFC','4','02','03','Serie','Serie','Series','GWU_SERDC'} )
aAdd( aSXB, {'GWUFC','4','02','04','Numero Docto','Numero Docto','Doc Nmb','GWU_NRDC'} )
aAdd( aSXB, {'GWUFC','4','02','05','Sequencia','Secuencia','Sequence','GWU_SEQ'} )
aAdd( aSXB, {'GWUFC','5','01','','','','','GWU->GWU_NRDC'} )
aAdd( aSXB, {'GWUFC','5','02','','','','','GWU->GWU_CDTPDC'} )
aAdd( aSXB, {'GWUFC','5','03','','','','','GWU->GWU_EMISDC'} )
aAdd( aSXB, {'GWUFC','5','04','','','','','GWU->GWU_SERDC'} )
aAdd( aSXB, {'GWUFC','5','05','','','','','GWU->GWU_SEQ'} )
aAdd( aSXB, {'GWUFC','6','01','','','','','!Empty(Posicione(' + DUPLAS  + 'GW1' + DUPLAS  + ', 1, xFilial(' + DUPLAS  + 'GW1' + DUPLAS  + ') + GWU->GWU_CDTPDC + GWU->GWU_EMISDC + GWU->GWU_SERDC + GWU->GWU_NRDC, ' + DUPLAS  + 'GW1_NRROM' + DUPLAS  + ')) .And. Posicione(' + DUPLAS  + 'GWN' + DUPLAS  + ', 1, xFilial(' + DUPLAS  + 'GWN' + DUPLAS  + ') + GW1->GW1_NRROM, ' + DUPLAS  + 'GWN_SIT' + DUPLAS  + ') $ ' + SIMPLES + '1;2' + SIMPLES + ''} )
//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSXB ) )

dbSelectArea( "SXB" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXB )

	If !Empty( aSXB[nI][1] )

		If !SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )

			If !( aSXB[nI][1] $ cAlias )
				cAlias += aSXB[nI][1] + "/"
				cTexto += "Foi incluํda a consulta padrใo " + aSXB[nI][1] + CRLF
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
					cTexto += "Foi Alterada a consulta padrao " + aSXB[nI][1] + CRLF
				EndIf

			Next

		EndIf

	EndIf

	oProcess:IncRegua2( "Atualizando Consultas Padroes (SXB)..." )

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuHlp บ Autor ณ TOTVS Protheus     บ Data ณ  21/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao dos Helps de Campos    ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuHlp   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuHlp( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto  += "Inicio da Atualizacao" + " " + "Helps de Campos" + CRLF + CRLF


oProcess:IncRegua2( "Atualizando Helps de Campos ..." )

//
// Helps Tabela GWF
//
aHlpPor := {}
aAdd( aHlpPor, 'C๓digo que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuแria do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'C๓digo que identifica a filial da' )
aAdd( aHlpEng, 'empresa usuแria do sistema.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGWF_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero que identifica o cแlculo de frete' )
aAdd( aHlpPor, 'no sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number identifying freight calculation' )
aAdd( aHlpEng, 'in system.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero que identifica el calculo de' )
aAdd( aHlpSpa, 'flete en el sistema.' )

PutHelp( "PGWF_NRCALC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_NRCALC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do emitente cliente que estแ' )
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
aAdd( aHlpPor, 'C๓digo do emitente cliente que receberแ' )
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
aAdd( aHlpPor, 'C๓digo do emitente de Redespacho.' )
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
aAdd( aHlpPor, 'C๓digo do emitente que serแ o' )
aAdd( aHlpPor, 'responsแvel pelo pagamento do frete.' )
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
aAdd( aHlpPor, 'C๓digo do emitente transportador ou' )
aAdd( aHlpPor, 'aut๔nomo responsแvel por este frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'Code of issuer, carrier or autonomous in' )
aAdd( aHlpEng, 'charge of this freight.' )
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
aAdd( aHlpPor, 'Indica a origem dos valores do cแlculo' )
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
aAdd( aHlpPor, 'Indica o tipo de cแlculo do frete.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates freight calculation type' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica el tipo de calculo del flete.' )

PutHelp( "PGWF_TPCALC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_TPCALC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica o tipo de frete ao qual o cแlculo' )
aAdd( aHlpPor, 'corresponde.' )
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
aAdd( aHlpPor, 'cแlculo se relacionarแ.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates to which calculation' )
aAdd( aHlpEng, 'freight document relates.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica a que documento de flete se' )
aAdd( aHlpSpa, 'vinculara el calculo.' )

PutHelp( "PGWF_FINCAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_FINCAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero da cidade de origem, a partir da' )
aAdd( aHlpPor, 'qual ้ calculado o frete.' )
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
aAdd( aHlpPor, 'N๚mero da cidade de destino, at้ onde ้' )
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
aAdd( aHlpPor, 'Endere็o de entrega da mercadoria.' )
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
aAdd( aHlpPor, 'N๚mero da cidade de entrega da' )
aAdd( aHlpPor, 'mercadoria.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of city of delivery of good.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la ciudad de entrega de la' )
aAdd( aHlpSpa, 'mercaderia.' )

PutHelp( "PGWF_CIDENT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_CIDENT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data em que o cแlculo foi criado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Date when calculation was created.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha en la cual se creo el calculo.' )

PutHelp( "PGWF_DTCRIA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_DTCRIA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora em que o cแlculo foi criado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Time when calculation was created.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Hora en la cual se creo el calculo.' )

PutHelp( "PGWF_HRCRIA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_HRCRIA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do usuแrio que criou o cแlculo de' )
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
aAdd( aHlpPor, 'calculada com base no prazo informado na' )
aAdd( aHlpPor, 'tabela de frete.' )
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
aAdd( aHlpPor, 'calculada com base no prazo informado na' )
aAdd( aHlpPor, 'tabela de frete.' )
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
aAdd( aHlpPor, 'o n๚mero do romaneio de carga ou um' )
aAdd( aHlpPor, 'c๓digo de rastreamento.' )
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
aAdd( aHlpPor, 'N๚mero do romaneio de carga ao qual o' )
aAdd( aHlpPor, 'cแlculo de frete estแ vinculado.' )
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
aAdd( aHlpPor, 'Valor de ajuste do cแlculo.' )
aHlpEng := {}
aAdd( aHlpEng, 'Adjustment calculation value.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor de ajuste del calculo.' )

PutHelp( "PGWF_VLAJUS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_VLAJUS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica o tipo de tributa็ใo do frete' )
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
aAdd( aHlpSpa, 'Valor utilizado como base de calculo del' )
aAdd( aHlpSpa, 'ISS.' )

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
aAdd( aHlpPor, 'Valor utilizado com base de cแlculo para' )
aAdd( aHlpPor, 'o ICMS.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value used based on the calculation base' )
aAdd( aHlpEng, 'for ICMS.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor utilizado con base de calculo para' )
aAdd( aHlpSpa, 'el ICMS.' )

PutHelp( "PGWF_BASICM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_BASICM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Percentual de ICMS efetivamente aplicado' )
aAdd( aHlpPor, 'sobre a mercadoria.' )
aHlpEng := {}
aAdd( aHlpEng, 'ICMS percentage applied on good.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Porcentaje de ICMS efectivamente' )
aAdd( aHlpSpa, 'aplicado sobre la mercaderia.' )

PutHelp( "PGWF_PCICMS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_PCICMS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Percentual de redu็ใo da aliquota de' )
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
aAdd( aHlpPor, 'Valor utilizado com base de cแlculo para' )
aAdd( aHlpPor, 'o PIS/COFINS.' )
aHlpEng := {}
aAdd( aHlpEng, 'Value used with base of calculation for' )
aAdd( aHlpEng, 'PIS/COFINS.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Valor utilizado con base de calculo para' )
aAdd( aHlpSpa, 'el PIS/COFINS.' )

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
aAdd( aHlpPor, 'calculo estแ vinculado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Issuing branch to which calculation is' )
aAdd( aHlpEng, 'linked to.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Sucursal emisora de la factura previa a' )
aAdd( aHlpSpa, 'la cual  esta vinculada el calculo.' )

PutHelp( "PGWF_FILPRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_FILPRE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero da pr้-fatura ao qual o cแlculo' )
aAdd( aHlpPor, 'estแ vinculado.' )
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
aAdd( aHlpPor, 'o calculo de frete estแ vinculado.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of contract with autonomous to' )
aAdd( aHlpEng, 'which calculation is linked.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero del contrato con autonomo al cual' )
aAdd( aHlpSpa, 'esta vinculado el calculo de flete.' )

PutHelp( "PGWF_NRCONT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_NRCONT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o cแlculo ้ correspondente a' )
aAdd( aHlpPor, 'um frete ๚nico que acoberta vแrias' )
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
aAdd( aHlpPor, 'Indica se o cแlculo ้ proveniente de um' )
aAdd( aHlpPor, 'agrupamento de outros calculos.' )
aHlpEng := {}
aAdd( aHlpEng, 'It indicates if calculation comes from a' )
aAdd( aHlpEng, 'group of other calculation.' )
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
aAdd( aHlpPor, 'Observa็ใo sobre o frete.' )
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
aAdd( aHlpPor, 'Informe se o ICMS previsto no Cแlculo de' )
aAdd( aHlpPor, 'Frete irแ gerar cr้dito pelo Documento' )
aAdd( aHlpPor, 'de Frete.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe si el ICMS previsto en el' )
aAdd( aHlpSpa, 'Cแlculo de Flete generara credito por el' )
aAdd( aHlpSpa, 'documento de flete.' )

PutHelp( "PGWF_CRDICM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_CRDICM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe se o PIS e o COFINS previstos no' )
aAdd( aHlpPor, 'Cแlculo de Frete irใo gerar cr้dito pelo' )
aAdd( aHlpPor, 'Documento de Frete.' )
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpSpa, 'Informe si el PIS  y  el COFINS' )
aAdd( aHlpSpa, 'previstos en el Cแlculo de Flete' )
aAdd( aHlpSpa, 'generara credito por el documento de' )
aAdd( aHlpSpa, 'flete.' )

PutHelp( "PGWF_CRDPC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_CRDPC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o valor de ICMS ou ISS deverแ' )
aAdd( aHlpPor, 'ser adicionado no valor do Frete.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWF_ADICIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWF_ADICIS" + CRLF

//
// Helps Tabela GWU
//
aHlpPor := {}
aAdd( aHlpPor, 'C๓digo que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuแria do sistema.' )
aHlpEng := {}
aAdd( aHlpEng, 'C๓digo que identifica a filial da' )
aAdd( aHlpEng, 'empresa usuแria do sistema.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo que identifica la sucursal de la' )
aAdd( aHlpSpa, 'empresa usuaria del sistema.' )

PutHelp( "PGWU_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o tipo de documento de carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter type of load document' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el tipo de documento de carga.' )

PutHelp( "PGWU_CDTPDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_CDTPDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o c๓digo do emitente emissor do' )
aAdd( aHlpPor, 'documento de cargas' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of load document issuer' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del emisor del' )
aAdd( aHlpSpa, 'documento de cargas.' )

PutHelp( "PGWU_EMISDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_EMISDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a sequ๊ncia do trecho em' )
aAdd( aHlpPor, 'rela็ao เ origem' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter sequence of area regarding origin' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la secuencia del trecho con' )
aAdd( aHlpSpa, 'relacion al origen.' )

PutHelp( "PGWU_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_SEQ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a s้rie do documento de cargas' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter series of load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la serie del documento de' )
aAdd( aHlpSpa, 'cargas.' )

PutHelp( "PGWU_SERDC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_SERDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o n๚mero do Documento de Cargas' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter number of load document.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el numero del Documento de' )
aAdd( aHlpSpa, 'Cargas.' )

PutHelp( "PGWU_NRDC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_NRDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o c๓digo do transportador do' )
aAdd( aHlpPor, 'trecho (transportadora ou aut๔nomo)' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter code of carrier or area (carrier' )
aAdd( aHlpEng, 'or autonomous)' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el codigo del transportador del' )
aAdd( aHlpSpa, 'trecho (transportadora o autonomo).' )

PutHelp( "PGWU_CDTRP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_CDTRP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do transportador do trecho' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of carrier of area' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre del transportador del trecho.' )

PutHelp( "PGWU_NMTRP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_NMTRP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero da cidade de destino.' )
aHlpEng := {}
aAdd( aHlpEng, 'Number of destination city.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero de la ciudad de destino.' )

PutHelp( "PGWU_NRCIDD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_NRCIDD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome da Cidade de Destino.' )
aHlpEng := {}
aAdd( aHlpEng, 'Name of destination city.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Nombre de la Ciudad de Destino.' )

PutHelp( "PGWU_NMCIDD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_NMCIDD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sigla da UF de Destino.' )
aHlpEng := {}
aAdd( aHlpEng, 'Acronym of destination state.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Sigla del Estado/Provincia/Region de' )
aAdd( aHlpSpa, 'Destino.' )

PutHelp( "PGWU_UFD   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_UFD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o tipo do veํculo utilizado no' )
aAdd( aHlpPor, 'trecho, se houver' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter type of vehicle used in this area,' )
aAdd( aHlpEng, 'if any' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el tipo del vehiculo utilizado' )
aAdd( aHlpSpa, 'en el trecho, si existiera.' )

PutHelp( "PGWU_CDTPVC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_CDTPVC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o trecho ้ pago pela empresa' )
aHlpEng := {}
aAdd( aHlpEng, 'Inform if this area is paid by the' )
aAdd( aHlpEng, 'company' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar si el trecho lo paga la' )
aAdd( aHlpSpa, 'empresa.' )

PutHelp( "PGWU_PAGAR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_PAGAR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a data prevista para entrega da' )
aAdd( aHlpPor, 'carga' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter estimate date for load delivery' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar la fecha prevista para entrega' )
aAdd( aHlpSpa, 'de la carga.' )

PutHelp( "PGWU_DTPENT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_DTPENT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o horแrio previsto da entrega' )
aHlpEng := {}
aAdd( aHlpEng, 'Enter estimated time of delivery' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar el horario previsto de la' )
aAdd( aHlpSpa, 'entrega.' )

PutHelp( "PGWU_HRPENT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_HRPENT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data da realiza็ใo da entrega no fim do' )
aAdd( aHlpPor, 'trecho' )
aHlpEng := {}
aAdd( aHlpEng, 'Date of delivery at the end of the area' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Fecha de la realizacion de la entrega al' )
aAdd( aHlpSpa, 'final del trecho.' )

PutHelp( "PGWU_DTENT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_DTENT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Horแrio da realiza็ใo da entrega no fim' )
aAdd( aHlpPor, 'do trecho' )
aHlpEng := {}
aAdd( aHlpEng, 'Time of delivery at the end of the area' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Horario de la realizacion de la entrega' )
aAdd( aHlpSpa, 'al final del trecho.' )

PutHelp( "PGWU_HRENT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWU_HRENT" + CRLF

cTexto += CRLF + "Final da Atualizacao" + " " + "Helps de Campos" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return {}


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณESCEMPRESAบAutor  ณ Ernani Forastieri  บ Data ณ  27/09/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao Generica para escolha de Empresa, montado pelo SM0_ บฑฑ
ฑฑบ          ณ Retorna vetor contendo as selecoes feitas.                 บฑฑ
ฑฑบ          ณ Se nao For marcada nenhuma o vetor volta vazio.            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function EscEmpresa()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Parametro  nTipo                           ณ
//ณ 1  - Monta com Todas Empresas/Filiais      ณ
//ณ 2  - Monta so com Empresas                 ณ
//ณ 3  - Monta so com Filiais de uma Empresa   ณ
//ณ                                            ณ
//ณ Parametro  aMarcadas                       ณ
//ณ Vetor com Empresas/Filiais pre marcadas    ณ
//ณ                                            ณ
//ณ Parametro  cEmpSel                         ณ
//ณ Empresa que sera usada para montar selecao ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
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

oDlg:cToolTip := "Tela para M๚ltiplas Sele็๕es de Empresas/Filiais"

oDlg:cTitle   := "Selecione a(s) Empresa(s) para Atualiza็ใo"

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
Message "Inverter Sele็ใo" Of oDlg

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt "Empresa" Size  40, 08 Of oDlg Pixel
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), cMascFil := StrTran( cMascFil, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message "Mแscara Empresa ( ?? )"  Of oDlg
@ 123, 50 Button oButMarc Prompt "&Marcar"    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Marcar usando mแscara ( ?? )"    Of oDlg
@ 123, 80 Button oButDMar Prompt "&Desmarcar" Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Desmarcar usando mแscara ( ?? )" Of oDlg

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop "Confirma a Sele็ใo"  Enable Of oDlg
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop "Abandona a Sele็ใo" Enable Of oDlg
Activate MSDialog  oDlg Center

RestArea( aSalvAmb )
dbSelectArea( "SM0" )
dbCloseArea()

Return  aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณMARCATODOSบAutor  ณ Ernani Forastieri  บ Data ณ  27/09/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao Auxiliar para marcar/desmarcar todos os itens do    บฑฑ
ฑฑบ          ณ ListBox ativo                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MarcaTodos( lMarca, aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := lMarca
Next nI

oLbx:Refresh()

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณINVSELECAOบAutor  ณ Ernani Forastieri  บ Data ณ  27/09/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao Auxiliar para inverter selecao do ListBox Ativo     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function InvSelecao( aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := !aVetor[nI][1]
Next nI

oLbx:Refresh()

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณRETSELECAOบAutor  ณ Ernani Forastieri  บ Data ณ  27/09/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao Auxiliar que monta o retorno com as selecoes        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RetSelecao( aRet, aVetor )
Local  nI    := 0

aRet := {}
For nI := 1 To Len( aVetor )
	If aVetor[nI][1]
		aAdd( aRet, { aVetor[nI][2] , aVetor[nI][3], aVetor[nI][2] +  aVetor[nI][3] } )
	EndIf
Next nI

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณ MARCAMAS บAutor  ณ Ernani Forastieri  บ Data ณ  20/11/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao para marcar/desmarcar usando mascaras               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MarcaMas( oLbx, aVetor, cMascEmp, lMarDes )
Local cPos1 := SubStr( cMascEmp, 1, 1 )
Local cPos2 := SubStr( cMascEmp, 2, 1 )
Local nPos  := oLbx:nAt
Local nZ    := 0

For nZ := 1 To Len( aVetor )
	If cPos1 == "?" .or. SubStr( aVetor[nZ][2], 1, 1 ) == cPos1
		If cPos2 == "?" .or. SubStr( aVetor[nZ][2], 2, 1 ) == cPos2
			aVetor[nZ][1] :=  lMarDes
		EndIf
	EndIf
Next

oLbx:nAt := nPos
oLbx:Refresh()

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณ VERTODOS บAutor  ณ Ernani Forastieri  บ Data ณ  20/11/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao auxiliar para verificar se estao todos marcardos    บฑฑ
ฑฑบ          ณ ou nao                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VerTodos( aVetor, lChk, oChkMar )
Local lTTrue := .T.
Local nI     := 0

For nI := 1 To Len( aVetor )
	lTTrue := IIf( !aVetor[nI][1], .F., lTTrue )
Next nI

lChk := IIf( lTTrue, .T., .F. )
oChkMar:Refresh()

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ MyOpenSM0บ Autor ณ TOTVS Protheus     บ Data ณ  21/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento abertura do SM0 modo exclusivo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ MyOpenSM0  - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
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
	MsgStop( "Nใo foi possํvel a abertura da tabela " + ;
	IIf( lShared, "de empresas (SM0).", "de empresas (SM0) de forma exclusiva." ), "ATENวรO" )
EndIf

Return lOpen


/////////////////////////////////////////////////////////////////////////////
