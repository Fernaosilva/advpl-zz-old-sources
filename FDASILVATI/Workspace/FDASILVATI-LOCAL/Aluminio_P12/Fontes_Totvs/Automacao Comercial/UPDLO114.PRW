#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDLO114.CH"

#DEFINE X3_USADO_EMUSO 		"€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO 	"€€€€€€€€€€€€€€€"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ UPDLO114 º Autor ³ TOTVS Protheus     º Data ³  07/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcaode update dos dicionários para compatibilização     ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDLO114   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDLO114()

Local   aSay      := {} 
Local   aButton   := {} 
Local   aMarcadas := {}
Local   cTitulo   := STR0001 //"ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"
Local   cDesc1    := STR0002 //"Esta rotina tem como função fazer  a atualização  dos dicionários do Sistema ( SX?/SIX )"
Local   cDesc2    := STR0003 // "para a nova funcionalidade do SIGALOJA/SIGAFRT: Garantia Estendida."
Local   cDesc3    := STR0004 //"Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros"
Local   cDesc4    := STR0005 //"usuários  ou  jobs utilizando  o sistema.  É extremamente recomendavél  que  se  faça um"
Local   cDesc5    := STR0006 //"BACKUP  dos DICIONÁRIOS  e da  BASE DE DADOS antes desta atualização. "
Local   lOk       := .F.

//ordem anterior
//ordem atual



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

FormBatch(  cTitulo,  aSay,  aButton )

If lOk
	aMarcadas := EscEmpresa()

	If !Empty( aMarcadas )
		If  MsgNoYes( STR0007, cTitulo ) //"Confirma a atualização dos dicionários ?"
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, STR0008, STR0009, .F. ) //"Atualizando"###"Aguarde, atualizando ..."
			oProcess:Activate()

			If lOk
				Final( STR0010 ) //"Atualização Concluída."
			Else
				Final( STR0011 ) //"Atualização não Realizada."
			EndIf

		Else
			MsgStop( STR0011, "UPDLO114" ) //"Atualização não Realizada."

		EndIf

	Else
		MsgStop( STR0011, "UPDLO114" ) //"Atualização não Realizada."

	EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSTProc  º Autor ³ TOTVS Protheus     º Data ³  07/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravação dos arquivos           ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSTProc    - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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
Local	aSXA		:= {} 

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

			
			aSXA := {}

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SXA         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( STR0044 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de pastas - "       
			LJ114SXAAtu( @cTexto, @aSXA )


			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX2         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( STR0016 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de arquivos - "
			LJ114SX2Atu( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX3         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			LJ114SX3Atu( @cTexto, ,aSXA )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SIX         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( STR0017 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de índices - "
			LJ114SIXAtu( @cTexto )
			
			oProcess:IncRegua1( STR0018 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de dados - "
			oProcess:IncRegua2( STR0019 ) //"Atualizando campos/índices"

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
					MsgStop( STR0020 + aArqUpd[nX] + STR0021, STR0022 ) //"Ocorreu um erro desconhecido durante a atualização da tabela : "###". Verifique a integridade do dicionário e da tabela."###"ATENÇÃO"
					cTexto += STR0023 + aArqUpd[nX] + CRLF //"Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : "
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX


			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX6         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( STR0024 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de parâmetros - "
			LJ114SX6Atu( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX7         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( STR0025 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de gatilhos - "
			LJ114SX7Atu( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX9         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( STR0026 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Relacionamento de tabelas - "
			LJ114SX9Atu( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SXB         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( STR0027 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de consultas padrão - "
			LJ114SXBAtu( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX5         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( STR0028 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de tabelas sistema - "
			LJ114SX5Atu( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os helps                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( STR0029 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Helps de Campo - "
			LJ114HLPAtu( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza a tabela MDY             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( STR0045 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )  //"Tabela de Configuração de Importação e-Commerce - "
			If  ChkFile("MDY")
				U_FSAtuMDY( @cTexto )
			EndIf	 

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário MEL         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( STR0051 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de Campos De/Para da Configuração de Importação e-Commerce - "
			If  ChkFile("MEL")
				U_FSAtuMEL( @cTexto )
			EndIf	

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário MF1         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( STR0052 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )     //"Dicionário de Configuração de Exportação e-Commerce - "
			If  ChkFile("MF1")
				U_FSAtuMF1( @cTexto )
			EndIf	

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário MF2         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( STR0053 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de Campos De/Para da Configuração de Exportação e-Commerce - "
			If  ChkFile("MF2")
				U_FSAtuMF2( @cTexto )
			EndIf	               

			RpcClearEnv()

		Next nI

		If MyOpenSm0(.T.)

			cAux += Replicate( "-", 128 ) + CRLF
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += STR0030 + CRLF //"LOG DA ATUALIZACAO DOS DICIONÁRIOS"
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF
			cAux += STR0031 + CRLF //" Dados Ambiente"
			cAux += " --------------------"  + CRLF
			cAux += STR0035 + DtoC( Date() )  + " / " + Time()  + CRLF //" Data / Hora Inicio.: "
			cAux += STR0036 + GetEnvServer()  + CRLF //" Environment........: "
			cAux += STR0037 + GetSrvProfString( "StartPath", "" )  + CRLF //" StartPath..........: "
			cAux += STR0038 + GetSrvProfString( "RootPath" , "" )  + CRLF //" RootPath...........: "

			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF

			cTexto := cAux + cTexto + CRLF

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += STR0041 + DtoC( Date() ) + " / " + Time()  + CRLF //" Data / Hora Final.: "
			cTexto += Replicate( "-", 128 ) + CRLF

			cFileLog := MemoWrite( CriaTrab( , .F. ) + ".log", cTexto )

			Define Font oFont Name "Mono AS" Size 5, 12

			Define MsDialog oDlg Title STR0042 From 3, 0 to 340, 417 Pixel //"Atualizacao concluida."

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


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ LJ114SX2Atu º Autor ³ TOTVS Protheus  º Data ³  07/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ LJ114SX2Atu   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS     ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ114SX2Atu( cTexto , aSX2)
Local aEstrut   := {}
Local cAlias    := ""
Local cEmpr     := ""
Local cPath     := ""
Local nI        := 0
Local nJ        := 0

Default cTexto    := ""
Default aSX2      := {}

cTexto  += STR0043 + " SX2" + chr(13)+chr(10) + CRLF //"Inicio da Atualizacao"

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"    , "X2_NOMESPA", "X2_NOMEENG", ;
             "X2_DELET"  , "X2_MODO"   , "X2_MODOUN" , "X2_MODOEMP" , "X2_TTS"     , "X2_ROTINA",;
             "X2_PYME"   , "X2_UNICO"  , "X2_MODULO" }

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela MDY
//
aAdd( aSX2, { ;
	'MDY'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MDY'+cEmpr																, ; //X2_ARQUIVO
	STR0056																	, ; //X2_NOME      //'Importação - Configuração WS'
	STR0056																	, ; //X2_NOMESPA   //'Importação - Configuração WS'
	STR0056																	, ; //X2_NOMEENG   //'Importação - Configuração WS'
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	'C'																		, ; //X2_MODOUN
	'C'																		, ; //X2_MODOEMP
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'MDY_FILIAL+MDY_ECFLAG+MDY_ECTARF+MDY_ECSEQ'                            , ; //X2_UNICO
	0																		} ) //X2_MODULO

//
// Tabela MEL
//
aAdd( aSX2, { ;
	'MEL'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MEL'+cEmpr																, ; //X2_ARQUIVO
	STR0057																	, ; //X2_NOME      //'Importação- Configuração Campo'
	STR0057																	, ; //X2_NOMESPA   //'Importação- Configuração Campo'
	STR0057																	, ; //X2_NOMEENG   //'Importação- Configuração Campo'
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	'C'																		, ; //X2_MODOUN
	'C'																		, ; //X2_MODOEMP
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'MEL_FILIAL+MEL_ECWS+MEL_ECMETO+MEL_ECFLAG+MEL_ECSEQ'					, ; //X2_UNICO
	0																		} ) //X2_MODULO

//
// Tabela MEY
//
aAdd( aSX2, { ;
	'MEY'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MEY'+cEmpr															    , ; //X2_ARQUIVO
	STR0058																	, ; //X2_NOME      //'Importacao - Tab Intermediaria'
	STR0058																	, ; //X2_NOMESPA   //'Importacao - Tab Intermediaria'
	STR0058																	, ; //X2_NOMEENG   //'Importacao - Tab Intermediaria'
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	'C'																		, ; //X2_MODOUN
	'C'																		, ; //X2_MODOEMP
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'MEY_FILIAL+MEY_ECSEQ'									                , ; //X2_UNICO
	0																		} ) //X2_MODULO

//
// Tabela MEZ
//
aAdd( aSX2, { ;
	'MEZ'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MEZ'+cEmpr															    , ; //X2_ARQUIVO
	STR0059																	, ; //X2_NOME      //'Importacao - Log de Erro      '
	STR0059																	, ; //X2_NOMESPA   //'Importacao - Log de Erro      '
	STR0059																	, ; //X2_NOMEENG   //'Importacao - Log de Erro      '
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	'C'																		, ; //X2_MODOUN
	'C'																		, ; //X2_MODOEMP
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'MEZ_FILIAL+MEZ_ECFLAG+MEZ_ECSEQ'									   , ; //X2_UNICO
	0																		} ) //X2_MODULO

//
// Tabela MF1
//
aAdd( aSX2, { ;
	'MF1'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MF1'+cEmpr																, ; //X2_ARQUIVO
	STR0060																	, ; //X2_NOME      //'Exportacao - Configuracao WS  '
	STR0060																	, ; //X2_NOMESPA   //'Exportacao - Configuracao WS  '
	STR0060																	, ; //X2_NOMEENG   //'Exportacao - Configuracao WS  '
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	'C'																		, ; //X2_MODOUN
	'C'																		, ; //X2_MODOEMP
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'MF1_FILIAL+MF1_ECFLAG+MF1_ECTARF+MF1_ECSEQ'  						    , ; //X2_UNICO
	0																		} ) //X2_MODULO

//
// Tabela MF2
//
aAdd( aSX2, { ;
	'MF2'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MF2'+cEmpr																, ; //X2_ARQUIVO
	STR0061																	, ; //X2_NOME      //'Exportacao- Configuracao Campo'
	STR0061																	, ; //X2_NOMESPA   //'Exportacao- Configuracao Campo'
	STR0061																	, ; //X2_NOMEENG   //'Exportacao- Configuracao Campo'
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	'C'																		, ; //X2_MODOUN
	'C'																		, ; //X2_MODOEMP
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'MF2_FILIAL+MF2_ECWS+MF2_ECMETO+MF2_ECFLAG+MF2_ECSEQ'					, ; //X2_UNICO
	0																		} ) //X2_MODULO

//
// Tabela MF3
//
aAdd( aSX2, { ;
	'MF3'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MF3'+cEmpr																, ; //X2_ARQUIVO
	STR0062																	, ; //X2_NOME      //'Exportacao - Tab Intermediaria'
	STR0062																	, ; //X2_NOMESPA   //'Exportacao - Tab Intermediaria'
	STR0062																	, ; //X2_NOMEENG   //'Exportacao - Tab Intermediaria'
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	'C'																		, ; //X2_MODOUN
	'C'																		, ; //X2_MODOEMP
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'MF3_FILIAL+MF3_ECSEQ'									                , ; //X2_UNICO
	0																		} ) //X2_MODULO

//
// Tabela MF4
//
aAdd( aSX2, { ;
	'MF4'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MF4'+cEmpr																, ; //X2_ARQUIVO
	STR0063																	, ; //X2_NOME      //'Exportacao - Log de erro      '
	STR0063																	, ; //X2_NOMESPA   //'Exportacao - Log de erro      '
	STR0063																	, ; //X2_NOMEENG   //'Exportacao - Log de erro      '
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	'C'																		, ; //X2_MODOUN
	'C'																		, ; //X2_MODOEMP
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'MF4_FILIAL+MF4_ECFLAG+MF4_ECSEQ'								        , ; //X2_UNICO
	0																		} ) //X2_MODULO

//
// Tabela MF5
//
aAdd( aSX2, { ;
	'MF5'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MF5'+cEmpr																, ; //X2_ARQUIVO
	STR0064																	, ; //X2_NOME      //'Importacao - XML e-Commerce   '
	STR0064																	, ; //X2_NOMESPA   //'Importacao - XML e-Commerce   '
	STR0064																	, ; //X2_NOMEENG   //'Importacao - XML e-Commerce   '
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	'C'																		, ; //X2_MODOUN
	'C'																		, ; //X2_MODOEMP
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'MF5_FILIAL+MF5_ECALIA+MF5_ECVCHV'								     	, ; //X2_UNICO
	0																		} ) //X2_MODULO

//
// Tabela MF6
//
aAdd( aSX2, { ;
	'MF6'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MF6'+cEmpr								 								, ; //X2_ARQUIVO
	STR0065																	, ; //X2_NOME      //'Range de CEP e-Commerce       '
	STR0065																	, ; //X2_NOMESPA   //'Range de CEP e-Commerce       '
	STR0065																	, ; //X2_NOMEENG   //'Range de CEP e-Commerce       '
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	'C'																		, ; //X2_MODOUN
	'C'																		, ; //X2_MODOEMP
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'MF6_FILIAL+MF6_CEPDE+MF6_CEPATE'								     	, ; //X2_UNICO
	0																		} ) //X2_MODULO

//
// Tabela MF9
//
aAdd( aSX2, { ;
	'MF9'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MF9'+cEmpr																, ; //X2_ARQUIVO
	STR0066																	, ; //X2_NOME      	//'TIPOS DE FILTRO E-COMMERCE'
	STR0066																	, ; //X2_NOMESPA 	//'TIPOS DE FILTRO E-COMMERCE'	
	STR0066																	, ; //X2_NOMEENG	//'TIPOS DE FILTRO E-COMMERCE'
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'MF9_FILIAL+MF9_ECCODI'													, ; //X2_UNICO
	0																		} ) //X2_MODULO

//
// Tabela MFA
//
aAdd( aSX2, { ;
	'MFA'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MFA'+cEmpr																, ; //X2_ARQUIVO
	STR0067																	, ; //X2_NOME		//'CONTEUDOS DO FILTRO'
	STR0067																	, ; //X2_NOMESPA	//'CONTEUDOS DO FILTRO'
	STR0067																	, ; //X2_NOMEENG  	//'CONTEUDOS DO FILTRO'
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'MFA_FILIAL+MFA_ECFILT+MFA_ECITEM'										, ; //X2_UNICO
	0																		} ) //X2_MODULO

//
// Tabela MFB
//
aAdd( aSX2, { ;
	'MFB'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MFB'+cEmpr																, ; //X2_ARQUIVO
	STR0068																	, ; //X2_NOME		//'AMARRACAO CATEGORIA X FILTRO'
	STR0068																	, ; //X2_NOMESPA	//'AMARRACAO CATEGORIA X FILTRO'
	STR0068																	, ; //X2_NOMEENG	//'AMARRACAO CATEGORIA X FILTRO'
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'MFB_FILIAL+MFB_ECCATE+MFB_ECFILT'										, ; //X2_UNICO
	0																		} ) //X2_MODULO

//
// Tabela MFC
//
aAdd( aSX2, { ;
	'MFC'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MFC'+cEmpr																, ; //X2_ARQUIVO
	STR0069																	, ; //X2_NOME		//'AMARRACAO CATXPRODXFILTXCONT'
	STR0069																	, ; //X2_NOMESPA	//'AMARRACAO CATXPRODXFILTXCONT'
	STR0069																	, ; //X2_NOMEENG	//'AMARRACAO CATXPRODXFILTXCONT'
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'MFC_FILIAL+MFC_ECCATE+MFC_ECPROD+MFC_ECFILT+MFC_ECCONT'				, ; //X2_UNICO
	0																		} ) //X2_MODULO

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( "SX2" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	oProcess:IncRegua2( STR0046 ) //"Atualizando Arquivos (SX2)..."

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + "/"
			cTexto += STR0047 + aSX2[nI][1] + CRLF //"Foi incluída a tabela "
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
		dbCommit()
		MsUnLock()

	Else

		#IFDEF TOP  		
			If  !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), " ", "" ) == StrTran( Upper( AllTrim( aSX2[nI][12]  ) ), " ", "" ) )
				If MSFILE( RetSqlName( aSX2[nI][1] ),RetSqlName( aSX2[nI][1] ) + "_UNQ"  )
					TcInternal( 60, RetSqlName( aSX2[nI][1] ) + "|" + RetSqlName( aSX2[nI][1] ) + "_UNQ" )
					cTexto += STR0048 + aSX2[nI][1] + CRLF //"Foi alterada chave unica da tabela "
				Else
					cTexto += STR0049 + aSX2[nI][1] + CRLF //"Foi criada   chave unica da tabela "
				EndIf
			EndIf  
		#ENDIF

	EndIf

Next nI

cTexto += CRLF + STR0050 + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSX2 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ LJ114SX3Atu º Autor ³ TOTVS Protheus  º Data ³  07/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ LJ114SX3Atu - Gerado por EXPORDIC / Upd. V.4.7.3 EFS       ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ114SX3Atu( cTexto, aSX3 , aSXA )
Local aEstrut   := {}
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
Local nPosVld	 := 0 
Local nPosSXA	  := 0 
Local nPosFolder	:= 0
Local cValiddes		:= ""    // Armazena x3_valid do campo LR_DESC
Local cValidVal		:= ""	// Armazena x3_valid do campo LR_VALDESC

Default cTexto    := ""
Default aSX3      := {}
Default aSXA      := {}
                           
DbSelectArea("SX3")            
DbSetOrder(1)

cTexto  += STR0043 + " SX3" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", ;
             "X3_TITULO" , "X3_TITSPA" , "X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", ;
             "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  , ;
             "X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" , ;
             "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", ;
             "X3_PICTVAR", "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"  }






//
// Tabela ACU
//
aAdd( aSX3, { ;
	'ACU'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'ACU_DESC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0070																	, ; //X3_TITULO		//'Descricao'
	STR0070																	, ; //X3_TITSPA		//'Descricao'
	STR0070																	, ; //X3_TITENG		//'Descricao'
	STR0071																	, ; //X3_DESCRIC	//'Descricao da Categoria'
	STR0071																	, ; //X3_DESCSPA	//'Descricao da Categoria'
	STR0071																	, ; //X3_DESCENG	//'Descricao da Categoria'
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(155) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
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
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'ACU'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'ACU_CODPAI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0072																	, ; //X3_TITULO		//'Cat.Superior'
	STR0072																	, ; //X3_TITSPA		//'Cat.Superior'
	STR0072																	, ; //X3_TITENG		//'Cat.Superior'
	STR0073																	, ; //X3_DESCRIC	//'Categoria superior'
	STR0073																	, ; //X3_DESCSPA	//'Categoria superior'
	STR0073																	, ; //X3_DESCENG    //'Categoria superior'
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("ACU")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'ACU'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'FT140When("ACU_CODPAI")'												, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'ACU'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'ACU_ECFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0074																	, ; //X3_TITULO		//'E-Commerce'
	STR0074     															, ; //X3_TITSPA     //'E-Commerce'
	STR0074      															, ; //X3_TITENG		//'E-Commerce'
	STR0075																	, ; //X3_DESCRIC	//'E-Commerce  Status'
	STR0075																	, ; //X3_DESCSPA	//'E-Commerce  Status'
	STR0075																	, ; //X3_DESCENG    //'E-Commerce  Status'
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0084																	, ; //X3_CBOX		//'1=Ativo;2=Inativo'
	STR0084																	, ; //X3_CBOXSPA 	//'1=Ativo;2=Inativo'
	STR0084																	, ; //X3_CBOXENG	//'1=Ativo;2=Inativo'
	''																		, ; //X3_PICTVAR
	'SuperGetMV("MV_LJECOMM",,.F.)'											, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'ACU'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'ACU_ECDTEX'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0085																	, ; //X3_TITULO		//'Dt Exp'
	STR0085																	, ; //X3_TITSPA     //'Dt Exp'
	STR0085																	, ; //X3_TITENG		//'Dt Exp'
	STR0086																	, ; //X3_DESCRIC	//'Data da Exportacao'
	STR0086																	, ; //X3_DESCSPA	//'Data da Exportacao'
	STR0086																	, ; //X3_DESCENG	//'Data da Exportacao'
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'ACU'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'ACU_ECSEQ'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0087																	, ; //X3_TITULO		//'Seq.Exp'
	STR0087																	, ; //X3_TITSPA		//'Seq.Exp'
	STR0087																	, ; //X3_TITENG		//'Seq.Exp'
	STR0088																	, ; //X3_DESCRIC	//'Seq.Exportac Intermed'
	STR0088																	, ; //X3_DESCSPA	//'Seq.Exportac Intermed'
	STR0088																	, ; //X3_DESCENG	//'Seq.Exportac Intermed'
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		} ) //X3_PYME

//
// Tabela ACV
//
aAdd( aSX3, { ;
	'ACV'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'ACV_CODPRO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0089																	, ; //X3_TITULO		//'Produto'
	STR0089																	, ; //X3_TITSPA		//'Produto'
	STR0089																	, ; //X3_TITENG		//'Produto'
	STR0090																	, ; //X3_DESCRIC	//'Código do produto'
	STR0090																	, ; //X3_DESCSPA	//'Código do produto'
	STR0090																	, ; //X3_DESCENG	//'Código do produto'
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("SB1").And.Ft150VPro()'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SB1PAI'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'030'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'ACV'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'ACV_ECDTEX'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0085																	, ; //X3_TITULO		//'Dt Exp'
	STR0085																	, ; //X3_TITSPA		//'Dt Exp'
	STR0085																	, ; //X3_TITENG		//'Dt Exp'
	STR0086																	, ; //X3_DESCRIC  	//'Data da Exportacao'
	STR0086																	, ; //X3_DESCSPA	//'Data da Exportacao'
	STR0086																	, ; //X3_DESCENG	//'Data da Exportacao'
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'ACV'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'ACV_ECSEQ'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0087																	, ; //X3_TITULO		//'Seq.Exp'
	STR0087																	, ; //X3_TITSPA		//'Seq.Exp'
	STR0087																	, ; //X3_TITENG		//'Seq.Exp'
	STR0088																	, ; //X3_DESCRIC	//'Seq.Exportac Intermed.'
	STR0088																	, ; //X3_DESCSPA	//'Seq.Exportac Intermed.'
	STR0088																	, ; //X3_DESCENG	//'Seq.Exportac Intermed.'
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		} ) //X3_PYME

//
// Tabela MDY
//
aAdd( aSX3, { ;
	'MDY'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MDY_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0131																	, ; //X3_TITULO		//'Filial'
	STR0131																	, ; //X3_TITSPA     //'Filial'
	STR0131																	, ; //X3_TITENG     //'Filial'
	STR0132																	, ; //X3_DESCRIC	//'Filial do Sistema'
	STR0132																	, ; //X3_DESCSPA	//'Filial do Sistema'
	STR0132																	, ; //X3_DESCENG	//'Filial do Sistema'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MDY'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MDY_ECFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0133																	, ; //X3_TITULO		//'Status'
	STR0133																	, ; //X3_TITSPA		//'Status'
	STR0133																	, ; //X3_TITENG		//'Status'
	STR0134																	, ; //X3_DESCRIC	//'Status WebService'
	STR0134																	, ; //X3_DESCSPA	//'Status WebService'
	STR0134																	, ; //X3_DESCENG	//'Status WebService'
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MDY'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MDY_ECTARF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0135																	, ; //X3_TITULO		//'Tarefa'
	STR0135																	, ; //X3_TITSPA     //'Tarefa'
	STR0135																	, ; //X3_TITENG     //'Tarefa'
	STR0136																	, ; //X3_DESCRIC    //'Tarefa WS'
	STR0136																	, ; //X3_DESCSPA    //'Tarefa WS'
	STR0136																	, ; //X3_DESCENG    //'Tarefa WS'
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MDY'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MDY_ECSEQ'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0137 																, ; //X3_TITULO		//'Cod.Seq'
	STR0137																	, ; //X3_TITSPA     //'Cod.Seq'
	STR0137																	, ; //X3_TITENG		//'Cod.Seq'
	STR0138																	, ; //X3_DESCRIC	//'Codigo Sequencial'
	STR0138																	, ; //X3_DESCSPA    //'Codigo Sequencial'
	STR0138																	, ; //X3_DESCENG	//'Codigo Sequencial'
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	'GetSXENum("MDY","MDY_ECSEQ")'											, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MDY'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MDY_ECNVL'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0177																	, ; //X3_TITULO		//'Nivel'
	STR0177																	, ; //X3_TITSPA
	STR0177																	, ; //X3_TITENG
	STR0178																	, ; //X3_DESCRIC 	//'Nivel'
	STR0178																	, ; //X3_DESCSPA
	STR0178																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MDY'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MDY_ECWS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0170																	, ; //X3_TITULO			//'Nome'
	STR0170																	, ; //X3_TITSPA
	STR0170																	, ; //X3_TITENG
	STR0179																	, ; //X3_DESCRIC		//'Nome do WebService'
	STR0179																	, ; //X3_DESCSPA
	STR0179																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MDY'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MDY_ECMETO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0181																	, ; //X3_TITULO			//'Metodo'
	STR0181																	, ; //X3_TITSPA
	STR0181																	, ; //X3_TITENG
	STR0182																	, ; //X3_DESCRIC		//'Metodo do WebService'
	STR0182																	, ; //X3_DESCSPA
	STR0182																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MDY'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'MDY_ECPARO'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0183																	, ; //X3_TITULO		//'Parametros'
	STR0183																	, ; //X3_TITSPA
	STR0183																	, ; //X3_TITENG
	STR0184																	, ; //X3_DESCRIC    //'Parametros'
	STR0184																	, ; //X3_DESCSPA
	STR0184																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MDY'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'MDY_ECCNDM'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0188																	, ; //X3_TITULO		//'Cond Metodo'
	STR0188																	, ; //X3_TITSPA
	STR0188																	, ; //X3_TITENG
	STR0189																	, ; //X3_DESCRIC	//'Condicao do Metodo'
	STR0189																	, ; //X3_DESCSPA
	STR0189																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MDY'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'MDY_ECMETV'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0199   																, ; //X3_TITULO         //'Met Validar'
	STR0199																	, ; //X3_TITSPA
	STR0199																	, ; //X3_TITENG
	STR0200																	, ; //X3_DESCRIC		//'Metodo Validar'
	STR0200																	, ; //X3_DESCSPA
	STR0200																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MDY'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'MDY_ECPARV'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0186																	, ; //X3_TITULO				//'Param Valid'
	STR0186																	, ; //X3_TITSPA
	STR0186																	, ; //X3_TITENG
	STR0187																	, ; //X3_DESCRIC			//'Parametros da Validacao'
	STR0187																	, ; //X3_DESCSPA
	STR0187																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MDY'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'MDY_ECCOND'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0201																	, ; //X3_TITULO				//'Condicao'
	STR0201																	, ; //X3_TITSPA
	STR0201																	, ; //X3_TITENG
	STR0203																	, ; //X3_DESCRIC			//'Condicao de Validacao'
	STR0203																	, ; //X3_DESCSPA
	STR0203																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MDY'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'MDY_ECALIA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0205																	, ; //X3_TITULO         //'Nome Alias'
	STR0205																	, ; //X3_TITSPA
	STR0205																	, ; //X3_TITENG
	STR0206																	, ; //X3_DESCRIC		//'Nome do Alias usado'
	STR0206																	, ; //X3_DESCSPA
	STR0206																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MDY'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'MDY_ECIND'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0209																	, ; //X3_TITULO             //'Numero Ind'
	STR0209																	, ; //X3_TITSPA
	STR0209																	, ; //X3_TITENG
	STR0210																	, ; //X3_DESCRIC			//'Numero do indice usado.'
	STR0210																	, ; //X3_DESCSPA
	STR0210																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MDY'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'MDY_ECLOJA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0213																	, ; //X3_TITULO		//'Loja'
	STR0213																	, ; //X3_TITSPA
	STR0213																	, ; //X3_TITENG
	STR0214																	, ; //X3_DESCRIC    //'Loja'
	STR0214																	, ; //X3_DESCSPA
	STR0214																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MDY'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'MDY_ECEXEC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0215																	, ; //X3_TITULO			//'Execauto'
	STR0215																	, ; //X3_TITSPA
	STR0215																	, ; //X3_TITENG
	STR0216																	, ; //X3_DESCRIC		//'Execauto'
	STR0216																	, ; //X3_DESCSPA
	STR0216																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MDY'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'MDY_ECTAGB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0217																	, ; //X3_TITULO			//'Tag Bloco'
	STR0217																	, ; //X3_TITSPA
	STR0217																	, ; //X3_TITENG
	STR0218																	, ; //X3_DESCRIC        //'Tag Bloco'
	STR0218																	, ; //X3_DESCSPA
	STR0218																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MDY'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'MDY_ECTAGU'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0219																	, ; //X3_TITULO			//'Tag Unitaria'
	STR0219																	, ; //X3_TITSPA
	STR0219																	, ; //X3_TITENG
	STR0220																	, ; //X3_DESCRIC		//'Tag Unitaria'
	STR0220																	, ; //X3_DESCSPA
	STR0220																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MDY'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'MDY_ECESTR'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0221																	, ; //X3_TITULO			//'Estruturas'
	STR0221																	, ; //X3_TITSPA
	STR0221																	, ; //X3_TITENG
	STR0222																	, ; //X3_DESCRIC		//'Definicao das Estruturas'
	STR0222																	, ; //X3_DESCSPA
	STR0222																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MDY'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'MDY_ECDTIM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0223																	, ; //X3_TITULO				//'Campo Import'
	STR0223																	, ; //X3_TITSPA
	STR0223																	, ; //X3_TITENG
	STR0224																	, ; //X3_DESCRIC			//'Campo Importacao'
	STR0224																	, ; //X3_DESCSPA
	STR0224																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MDY'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'MDY_ECCHAV'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0225																	, ; //X3_TITULO			//'Chave'
	STR0225																	, ; //X3_TITSPA
	STR0225																	, ; //X3_TITENG
	STR0226																	, ; //X3_DESCRIC        //'Chave'
	STR0226																	, ; //X3_DESCSPA
	STR0226																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MDY'																	, ; //X3_ARQUIVO
	'22'																	, ; //X3_ORDEM
	'MDY_ECCNDP'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0232																	, ; //X3_TITULO				//'Cnd processo'
	STR0232																	, ; //X3_TITSPA
	STR0232																	, ; //X3_TITENG
	STR0233																	, ; //X3_DESCRIC			//'Condicao para processamto'
	STR0233																	, ; //X3_DESCSPA
	STR0233																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela MEL
//
aAdd( aSX3, { ;
	'MEL'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MEL_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0131																	, ; //X3_TITULO		//'Filial'
	STR0131																	, ; //X3_TITSPA     //'Filial'
	STR0131																	, ; //X3_TITENG		//'Filial'
	STR0132																	, ; //X3_DESCRIC	//'Filial do Sistema'
	STR0132																	, ; //X3_DESCSPA	//'Filial do Sistema'
	STR0132																	, ; //X3_DESCENG	//'Filial do Sistema'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEL'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MEL_ECWS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0170																	, ; //X3_TITULO			//'Nome'
	STR0170																	, ; //X3_TITSPA
	STR0170																	, ; //X3_TITENG
	STR0179																	, ; //X3_DESCRIC		//'Nome do WebService'
	STR0179																	, ; //X3_DESCSPA
	STR0179																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEL'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MEL_ECMETO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0181																	, ; //X3_TITULO         //'Metodo'
	STR0181																	, ; //X3_TITSPA
	STR0181																	, ; //X3_TITENG
	STR0182																	, ; //X3_DESCRIC		//'Metodo do WebService'
	STR0182																	, ; //X3_DESCSPA
	STR0182																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEL'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MEL_ECALIA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0205																	, ; //X3_TITULO			//'Nome Alias'
	STR0205																	, ; //X3_TITSPA
	STR0205																	, ; //X3_TITENG
	STR0206																	, ; //X3_DESCRIC		//'Nome do Alias usado'
	STR0206																	, ; //X3_DESCSPA
	STR0206																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEL'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MEL_ECFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0141																	, ; //X3_TITULO			//'Status'
	STR0141																	, ; //X3_TITSPA
	STR0141																	, ; //X3_TITENG
	STR0143																	, ; //X3_DESCRIC		//'Status do Metodo'
	STR0143																	, ; //X3_DESCSPA
	STR0143																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEL'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MEL_ECSEQ'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0153																	, ; //X3_TITULO      		//Numero Seq'
	STR0153																	, ; //X3_TITSPA
	STR0153																	, ; //X3_TITENG
	STR0234																	, ; //X3_DESCRIC			//'Numero Sequencial'
	STR0234																	, ; //X3_DESCSPA
	STR0234																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEL'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MEL_ECTIPO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0235																	, ; //X3_TITULO			//'Tipo'
	STR0235																	, ; //X3_TITSPA
	STR0235																	, ; //X3_TITENG
	STR0236																	, ; //X3_DESCRIC        //'Tipo'
	STR0236																	, ; //X3_DESCSPA
	STR0236																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEL'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'MEL_ECESTR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0237																	, ; //X3_TITULO             //'Estrutura'
	STR0237																	, ; //X3_TITSPA
	STR0237																	, ; //X3_TITENG
	STR0238																	, ; //X3_DESCRIC			//'Estrutura de Matrizes'
	STR0238																	, ; //X3_DESCSPA
	STR0238																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEL'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'MEL_ECOBRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0239																	, ; //X3_TITULO				//'Obrigatorio'
	STR0239																	, ; //X3_TITSPA
	STR0239																	, ; //X3_TITENG
	STR0240																	, ; //X3_DESCRIC			//'Obrigatorio'
	STR0240																	, ; //X3_DESCSPA
	STR0240																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0180																	, ; //X3_CBOX			//	'1=Sim;2=Nao'
	STR0180																	, ; //X3_CBOXSPA
	STR0180																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEL'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'MEL_ECCAMP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0241																	, ; //X3_TITULO			//'Campo'
	STR0241																	, ; //X3_TITSPA
	STR0241																	, ; //X3_TITENG
	STR0242																	, ; //X3_DESCRIC        //'Campo'
	STR0242																	, ; //X3_DESCSPA
	STR0242																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEL'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'MEL_ECTAG'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	250																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0243																	, ; //X3_TITULO			//'Tag'
	STR0243																	, ; //X3_TITSPA
	STR0243																	, ; //X3_TITENG
	STR0244																	, ; //X3_DESCRIC        //'Tag'
	STR0244																	, ; //X3_DESCSPA
	STR0244																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEL'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'MEL_ECCOND'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0201																	, ; //X3_TITULO			//'Condicao'
	STR0201																	, ; //X3_TITSPA
	STR0201																	, ; //X3_TITENG
	STR0202																	, ; //X3_DESCRIC        //'Condicao'
	STR0202																	, ; //X3_DESCSPA
	STR0202																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela MEY
//
aAdd( aSX3, { ;
	'MEY'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MEY_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0131																	, ; //X3_TITULO			//'Filial'
	STR0131																	, ; //X3_TITSPA
	STR0131																	, ; //X3_TITENG
	STR0132																	, ; //X3_DESCRIC		//'Filial do Sistema'
	STR0132																	, ; //X3_DESCSPA
	STR0132																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEY'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MEY_ECFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0133																	, ; //X3_TITULO 	//'Status'
	STR0133																	, ; //X3_TITSPA
	STR0133																	, ; //X3_TITENG
	STR0134																	, ; //X3_DESCRIC  	//'Status WebService'
	STR0134																	, ; //X3_DESCSPA
	STR0134																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEY'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MEY_ECNVL'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0245																	, ; //X3_TITULO			//'Nivel'
	STR0245																	, ; //X3_TITSPA
	STR0245																	, ; //X3_TITENG
	STR0246																	, ; //X3_DESCRIC		//'Nivel'
	STR0246																	, ; //X3_DESCSPA
	STR0246																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEY'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MEY_ECSEQ'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0247																	, ; //X3_TITULO			//'Cod.Seq'
	STR0247																	, ; //X3_TITSPA
	STR0247																	, ; //X3_TITENG
	STR0248																	, ; //X3_DESCRIC		//'Codigo Sequencial'
	STR0248																	, ; //X3_DESCSPA
	STR0248																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEY'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MEY_ECWS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0170																	, ; //X3_TITULO         //'Nome'
	STR0170																	, ; //X3_TITSPA
	STR0170																	, ; //X3_TITENG
	STR0179																	, ; //X3_DESCRIC		//'Nome do WebService'
	STR0179																	, ; //X3_DESCSPA
	STR0179																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEY'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MEY_ECMETO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0181																	, ; //X3_TITULO         //'Metodo'
	STR0181																	, ; //X3_TITSPA
	STR0181																	, ; //X3_TITENG
	STR0182																	, ; //X3_DESCRIC		//'Metodo do WebService'
	STR0182																	, ; //X3_DESCSPA
	STR0182																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEY'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MEY_ECALIA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0205																	, ; //X3_TITULO			//'Nome Alias'
	STR0205																	, ; //X3_TITSPA
	STR0205																	, ; //X3_TITENG
	STR0206																	, ; //X3_DESCRIC		//'Nome do Alias usado'
	STR0206																	, ; //X3_DESCSPA
	STR0206																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEY'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'MEY_ECIND'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0209																	, ; //X3_TITULO			//'Numero Ind'
	STR0209																	, ; //X3_TITSPA
	STR0209																	, ; //X3_TITENG
	STR0210																	, ; //X3_DESCRIC		//'Numero do indice usado.'
	STR0210																	, ; //X3_DESCSPA
	STR0210																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEY'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'MEY_ECCCHV'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	150																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0225																	, ; //X3_TITULO			//'Chave'
	STR0225																	, ; //X3_TITSPA
	STR0225																	, ; //X3_TITENG
	STR0227																	, ; //X3_DESCRIC		//'Chave referente ao indice'
	STR0227									  								, ; //X3_DESCSPA
	STR0227		 															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEY'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'MEY_ECVCHV'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	150																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0229																	, ; //X3_TITULO		//'Cod Chave'
	STR0229																	, ; //X3_TITSPA
	STR0229																	, ; //X3_TITENG
	STR0230																	, ; //X3_DESCRIC	//'Codigo da Chave'
	STR0230																	, ; //X3_DESCSPA
	STR0230																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEY'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'MEY_ECXML'																, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0249																	, ; //X3_TITULO				//'XML'
	STR0249																	, ; //X3_TITSPA
	STR0249																	, ; //X3_TITENG
	STR0250																	, ; //X3_DESCRIC            //'XML'
	STR0250																	, ; //X3_DESCSPA
	STR0250																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEY'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'MEY_ECDATA'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0251																	, ; //X3_TITULO		//'Data'
	STR0251																	, ; //X3_TITSPA
	STR0251																	, ; //X3_TITENG
	STR0252																	, ; //X3_DESCRIC    //'Data'
	STR0252																	, ; //X3_DESCSPA
	STR0252																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEY'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'MEY_ECHORA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0253																	, ; //X3_TITULO			//'Hora'
	STR0253																	, ; //X3_TITSPA
	STR0253																	, ; //X3_TITENG
	STR0254																	, ; //X3_DESCRIC        //'Hora'
	STR0254																	, ; //X3_DESCSPA
	STR0254																	, ; //X3_DESCENG
	'@R 00:00:00'															, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEY'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'MEY_ECDTE'																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0255																	, ; //X3_TITULO			//'Data Exporta'
	STR0255																	, ; //X3_TITSPA
	STR0255																	, ; //X3_TITENG
	STR0256																	, ; //X3_DESCRIC		//'Data Exportacao'
	STR0256																	, ; //X3_DESCSPA
	STR0256																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEY'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'MEY_ECHRE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0257																	, ; //X3_TITULO			//'Hora Exporta'
	STR0257																	, ; //X3_TITSPA
	STR0257																	, ; //X3_TITENG
	STR0258																	, ; //X3_DESCRIC		//'Hora da Exportacao'
	STR0258																	, ; //X3_DESCSPA
	STR0258																	, ; //X3_DESCENG
	'@R 00:00:00'															, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEY'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'MEY_ECJOB'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0259																	, ; //X3_TITULO			//'Desc Job'
	STR0259																	, ; //X3_TITSPA
	STR0259																	, ; //X3_TITENG
	STR0260																	, ; //X3_DESCRIC		//'Descricao do Job a ser ex'
	STR0260																	, ; //X3_DESCSPA
	STR0260																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEY'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'MEY_ECRET'																, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0261																	, ; //X3_TITULO			//'Retorno'
	STR0261																	, ; //X3_TITSPA
	STR0261																	, ; //X3_TITENG
	STR0262																	, ; //X3_DESCRIC        //'Retorno'
	STR0262																	, ; //X3_DESCSPA
	STR0262																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEY'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'MEY_ECERRO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0264																	, ; //X3_TITULO			//'Erro'
	STR0264																	, ; //X3_TITSPA
	STR0264																	, ; //X3_TITENG
	STR0265																	, ; //X3_DESCRIC        //'Erro'
	STR0265																	, ; //X3_DESCSPA
	STR0265																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEY'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'MEY_NPROCE'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0266																	, ; //X3_TITULO         //'Vezes proces'
	STR0266																	, ; //X3_TITSPA
	STR0266																	, ; //X3_TITENG
	STR0267																	, ; //X3_DESCRIC		//'Vezes processado'
	STR0267																	, ; //X3_DESCSPA
	STR0267																	, ; //X3_DESCENG
	'99'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		} ) //X3_PYME

//
// Tabela MEZ
//
aAdd( aSX3, { ;
	'MEZ'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MEZ_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0131																	, ; //X3_TITULO			//'Filial'
	STR0131																	, ; //X3_TITSPA
	STR0131																	, ; //X3_TITENG
	STR0132																	, ; //X3_DESCRIC		//'Filial do Sistema'
	STR0132																	, ; //X3_DESCSPA
	STR0132																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEZ'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MEZ_ECFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0133																	, ; //X3_TITULO         //Status
	STR0133																	, ; //X3_TITSPA
	STR0133																	, ; //X3_TITENG
	STR0134																	, ; //X3_DESCRIC		//Status WebService
	STR0134																	, ; //X3_DESCSPA
	STR0134																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEZ'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MEZ_ECNVL'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0245																	, ; //X3_TITULO			//'Nivel'
	STR0245																	, ; //X3_TITSPA
	STR0245																	, ; //X3_TITENG
	STR0246																	, ; //X3_DESCRIC        //'Nivel'
	STR0246																	, ; //X3_DESCSPA
	STR0246																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEZ'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MEZ_ECSEQ'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0153																	, ; //X3_TITULO				//'Numero Seq'
	STR0153																	, ; //X3_TITSPA
	STR0153																	, ; //X3_TITENG
	STR0234																	, ; //X3_DESCRIC			//'Numero Sequencial'
	STR0234																	, ; //X3_DESCSPA
	STR0234																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEZ'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MEZ_ECREFE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0268																	, ; //X3_TITULO				//'Referencia'
	STR0268																	, ; //X3_TITSPA
	STR0268																	, ; //X3_TITENG
	STR0269																	, ; //X3_DESCRIC            //'Referencia'
	STR0269																	, ; //X3_DESCSPA
	STR0269																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEZ'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MEZ_ECWS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0170																	, ; //X3_TITULO				//'Nome'
	STR0170																	, ; //X3_TITSPA
	STR0170																	, ; //X3_TITENG
	STR0179																	, ; //X3_DESCRIC			//'Nome do WebService'
	STR0179																	, ; //X3_DESCSPA
	STR0179																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEZ'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MEZ_ECMETO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0181																	, ; //X3_TITULO         //'Metodo'
	STR0181																	, ; //X3_TITSPA
	STR0181																	, ; //X3_TITENG
	STR0182																	, ; //X3_DESCRIC		//'Metodo do WebService'
	STR0182																	, ; //X3_DESCSPA
	STR0182																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEZ'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'MEZ_ECDATA'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0251																	, ; //X3_TITULO			//'Data'
	STR0251																	, ; //X3_TITSPA
	STR0251																	, ; //X3_TITENG
	STR0252																	, ; //X3_DESCRIC        //'Data'
	STR0252																	, ; //X3_DESCSPA
	STR0252																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEZ'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'MEZ_ECHORA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0253																	, ; //X3_TITULO			//'Hora'
	STR0253																	, ; //X3_TITSPA
	STR0253																	, ; //X3_TITENG
	STR0254																	, ; //X3_DESCRIC        //'Hora'
	STR0254																	, ; //X3_DESCSPA
	STR0254																	, ; //X3_DESCENG
	'@R 00:00:00'															, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEZ'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'MEZ_ECMENS'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0270																	, ; //X3_TITULO			//'Mensagem'
	STR0270																	, ; //X3_TITSPA
	STR0270																	, ; //X3_TITENG
	STR0271																	, ; //X3_DESCRIC        //'Mensagem'
	STR0271																	, ; //X3_DESCSPA
	STR0271																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEZ'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'MEZ_ECJOB'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0259																	, ; //X3_TITULO			//'Desc Job'
	STR0259																	, ; //X3_TITSPA
	STR0259																	, ; //X3_TITENG
	STR0260																	, ; //X3_DESCRIC		//'Descricao do Job'
	STR0260																	, ; //X3_DESCSPA
	STR0260																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEZ'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'MEZ_ECDTS'																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0272																	, ; //X3_TITULO			//'Data Soluc'
	STR0272																	, ; //X3_TITSPA
	STR0272																	, ; //X3_TITENG
	STR0273																	, ; //X3_DESCRIC		//'Data da Solucao'
	STR0273																	, ; //X3_DESCSPA
	STR0273																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEZ'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'MEZ_ECHRS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0275																	, ; //X3_TITULO		//'Hora Solucao'
	STR0275																	, ; //X3_TITSPA
	STR0275																	, ; //X3_TITENG
	STR0276																	, ; //X3_DESCRIC	//'Hora da solucao'
	STR0276																	, ; //X3_DESCSPA
	STR0276																	, ; //X3_DESCENG
	'@R 00:00:00'															, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEZ'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'MEZ_ECUSER'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0277																	, ; //X3_TITULO		//'Usuario'
	STR0277																	, ; //X3_TITSPA
	STR0277																	, ; //X3_TITENG
	STR0278																	, ; //X3_DESCRIC    //'Usuario'
	STR0278																	, ; //X3_DESCSPA
	STR0278																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela MF1
//
aAdd( aSX3, { ;
	'MF1'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MF1_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0131																	, ; //X3_TITULO         //'Filial'
	STR0131																	, ; //X3_TITSPA
	STR0131																	, ; //X3_TITENG
	STR0132																	, ; //X3_DESCRIC		//'Filial do Sistema'
	STR0132																	, ; //X3_DESCSPA
	STR0132																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF1'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MF1_ECFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0133																	, ; //X3_TITULO         //'Status'
	STR0133																	, ; //X3_TITSPA
	STR0133																	, ; //X3_TITENG
	STR0134																	, ; //X3_DESCRIC		//'Status WebService'
	STR0134																	, ; //X3_DESCSPA		//'Status WebService'
	STR0134																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"A"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF1'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MF1_ECTARF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0135																	, ; //X3_TITULO			//'Tarefa'
	STR0135											  						, ; //X3_TITSPA
	STR0135																	, ; //X3_TITENG
	STR0136																	, ; //X3_DESCRIC		//'Tarefa WS'
	STR0136																	, ; //X3_DESCSPA
	STR0136																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF1'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MF1_ECSEQ'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0279																	, ; //X3_TITULO			//'Sequencia'
	STR0279																	, ; //X3_TITSPA
	STR0279																	, ; //X3_TITENG
	STR0280																	, ; //X3_DESCRIC        //'Sequencia'
	STR0280																	, ; //X3_DESCSPA
	STR0280																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	'GetSXENum("MF1","MF1_ECSEQ")'											, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF1'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MF1_ECWS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0170																	, ; //X3_TITULO         //'Nome'
	STR0170																	, ; //X3_TITSPA
	STR0170																	, ; //X3_TITENG
	STR0179																	, ; //X3_DESCRIC		//'Nome do WebService'
	STR0179																	, ; //X3_DESCSPA
	STR0179																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF1'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MF1_ECORD'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0281																	, ; //X3_TITULO			//'Ordem'
	STR0281																	, ; //X3_TITSPA
	STR0281																	, ; //X3_TITENG
	STR0282																	, ; //X3_DESCRIC		//'Ordem'
	STR0282																	, ; //X3_DESCSPA
	STR0282																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF1'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MF1_ECFVAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0283																	, ; //X3_TITULO		//'Func Validar'
	STR0283																	, ; //X3_TITSPA
	STR0283																	, ; //X3_TITENG
	STR0284																	, ; //X3_DESCRIC	//'Funcao de validacao'	
	STR0284																	, ; //X3_DESCSPA
	STR0284																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF1'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'MF1_ECMET1'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0192																	, ; //X3_TITULO		//'Metodo 1'
	STR0192																	, ; //X3_TITSPA
	STR0192																	, ; //X3_TITENG
	STR0193																	, ; //X3_DESCRIC    //'Metodo 1'
	STR0193																	, ; //X3_DESCSPA
	STR0193																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF1'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'MF1_ECCND1'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0190																	, ; //X3_TITULO    		//'Cond Metodo1'
	STR0190																	, ; //X3_TITSPA
	STR0190																	, ; //X3_TITENG
	STR0191																	, ; //X3_DESCRIC		//'Condicao do Metodo 1'
	STR0191																	, ; //X3_DESCSPA
	STR0191																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF1'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'MF1_ECRET1'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0285																	, ; //X3_TITULO				//'Retorno 1'
	STR0285																	, ; //X3_TITSPA
	STR0285																	, ; //X3_TITENG
	STR0286																	, ; //X3_DESCRIC            //'Retorno 1'
	STR0286																	, ; //X3_DESCSPA
	STR0286																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF1'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'MF1_ECMET2'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0194																	, ; //X3_TITULO			//'Metodo 2'
	STR0194																	, ; //X3_TITSPA
	STR0194																	, ; //X3_TITENG
	STR0195																	, ; //X3_DESCRIC        //'Metodo 2'
	STR0195																	, ; //X3_DESCSPA
	STR0195																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF1'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'MF1_ECCND2'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0196																	, ; //X3_TITULO         //'Cond Metodo2'
	STR0196																	, ; //X3_TITSPA
	STR0196																	, ; //X3_TITENG
	STR0197																	, ; //X3_DESCRIC		//'Condicao Metodo 2'
	STR0197																	, ; //X3_DESCSPA
	STR0197																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF1'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'MF1_ECRET2'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0287																	, ; //X3_TITULO			//'Retorno 2'
	STR0287																	, ; //X3_TITSPA
	STR0287																	, ; //X3_TITENG
	STR0288																	, ; //X3_DESCRIC		//'Retorno do Segundo Metodo'
	STR0288																	, ; //X3_DESCSPA
	STR0288																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF1'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'MF1_ECDESC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0289																	, ; //X3_TITULO		//'Desc Export'
	STR0289																	, ; //X3_TITSPA
	STR0289																	, ; //X3_TITENG
	STR0290																	, ; //X3_DESCRIC	//'Descricao da exportacao'	
	STR0290																	, ; //X3_DESCSPA
	STR0290																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF1'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'MF1_ECFUNC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	60																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0291																	, ; //X3_TITULO			//'Funcao final'
	STR0291																	, ; //X3_TITSPA
	STR0291																	, ; //X3_TITENG
	STR0292																	, ; //X3_DESCRIC		//'Funcao final da Exportaca'
	STR0292																	, ; //X3_DESCSPA
	STR0292																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF1'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'MF1_ECQRY'																, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0201																	, ; //X3_TITULO			//'Condicao'
	STR0201																	, ; //X3_TITSPA         
	STR0201																	, ; //X3_TITENG
	STR0204																	, ; //X3_DESCRIC		//'Condicao de Filtro'
	STR0204																	, ; //X3_DESCSPA
	STR0204																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF1'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'MF1_ECPARM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0183																	, ; //X3_TITULO			//'Parametros'
	STR0183																	, ; //X3_TITSPA
	STR0183																	, ; //X3_TITENG
	STR0185																	, ; //X3_DESCRIC		//'Parametros informados.'
	STR0185																	, ; //X3_DESCSPA
	STR0185																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF1'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'MF1_ECALIA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0205																	, ; //X3_TITULO			//'Nome  Alias'
	STR0205																	, ; //X3_TITSPA
	STR0205																	, ; //X3_TITENG
	STR0206																	, ; //X3_DESCRIC		//'Nome do Alias usado.'
	STR0206																	, ; //X3_DESCSPA
	STR0206																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF1'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'MF1_ECIND'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0211											 						, ; //X3_TITULO				//'Numero indic'
	STR0211																	, ; //X3_TITSPA
	STR0211																	, ; //X3_TITENG
	STR0210																	, ; //X3_DESCRIC			//'Numero do indice usado.'
	STR0210																	, ; //X3_DESCSPA
	STR0210																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF1'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'MF1_ECDTEX'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0293																	, ; //X3_TITULO			//'Campo Exp'
	STR0293																	, ; //X3_TITSPA
	STR0293																	, ; //X3_TITENG
	STR0294																	, ; //X3_DESCRIC		//'Campo de Exportacao'
	STR0294																	, ; //X3_DESCSPA
	STR0294																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF1'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'MF1_ECCNDX'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0295																	, ; //X3_TITULO		//'Cond DtExp'
	STR0295																	, ; //X3_TITSPA
	STR0295																	, ; //X3_TITENG
	STR0296																	, ; //X3_DESCRIC	//'Condicao gravar Dt Export'
	STR0296																	, ; //X3_DESCSPA
	STR0296																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF1'																	, ; //X3_ARQUIVO
	'22'																	, ; //X3_ORDEM
	'MF1_ECINTR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0297																	, ; //X3_TITULO			//'Intermed SN'
	STR0297																	, ; //X3_TITSPA
	STR0297																	, ; //X3_TITENG
	STR0298																	, ; //X3_DESCRIC		//'Intermediaria Sim ou Nao'
	STR0298																	, ; //X3_DESCSPA
	STR0298																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0180																	, ; //X3_CBOX		//'1=Sim;2=Nao'
	STR0180																	, ; //X3_CBOXSPA
	STR0180																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela MF2
//
aAdd( aSX3, { ;
	'MF2'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MF2_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0131																	, ; //X3_TITULO         //'Filial'
	STR0131																	, ; //X3_TITSPA
	STR0131																	, ; //X3_TITENG
	STR0132																	, ; //X3_DESCRIC		//'Filial do Sistema'
	STR0132																	, ; //X3_DESCSPA
	STR0132																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF2'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MF2_ECWS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0170																	, ; //X3_TITULO         //'Nome'
	STR0170																	, ; //X3_TITSPA
	STR0170																	, ; //X3_TITENG
	STR0179																	, ; //X3_DESCRIC		//'Nome do WebService'
	STR0179																	, ; //X3_DESCSPA
	STR0179																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF2'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MF2_ECMETO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0181																	, ; //X3_TITULO         //'Metodo'
	STR0181																	, ; //X3_TITSPA
	STR0181																	, ; //X3_TITENG
	STR0182																	, ; //X3_DESCRIC		//'Metodo do WebService'
	STR0182																	, ; //X3_DESCSPA
	STR0182																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF2'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MF2_ECFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0133																	, ; //X3_TITULO		//'Status'
	STR0133																	, ; //X3_TITSPA
	STR0133																	, ; //X3_TITENG
	STR0198																	, ; //X3_DESCRIC	//'Status do Metodo'
	STR0198																	, ; //X3_DESCSPA
	STR0198																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF2'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MF2_ECSEQ'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0279																	, ; //X3_TITULO				//'Sequencia'
	STR0279																	, ; //X3_TITSPA
	STR0279																	, ; //X3_TITENG
	STR0280																	, ; //X3_DESCRIC                //'Sequencia'
	STR0280																	, ; //X3_DESCSPA
	STR0280																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF2'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MF2_ECOBS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0299																	, ; //X3_TITULO			//'Observacao'
	STR0299																	, ; //X3_TITSPA
	STR0299																	, ; //X3_TITENG
	STR0300																	, ; //X3_DESCRIC        //'Observacao'
	STR0300																	, ; //X3_DESCSPA
	STR0300																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF2'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MF2_ECTAG'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	150																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0301																	, ; //X3_TITULO			//'Nome da Tag'
	STR0301																	, ; //X3_TITSPA
	STR0301																	, ; //X3_TITENG
	STR0302																	, ; //X3_DESCRIC		//'Nome da Tag com dados'
	STR0302																	, ; //X3_DESCSPA
	STR0302																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF2'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'MF2_ECVAL'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	175																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0303																	, ; //X3_TITULO		//'Valores'
	STR0303																	, ; //X3_TITSPA
	STR0303																	, ; //X3_TITENG
	STR0304																	, ; //X3_DESCRIC	//'Valores a serem enviados.'
	STR0304																	, ; //X3_DESCSPA
	STR0304																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF2'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'MF2_ECCOND'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0201  																, ; //X3_TITULO			//'Condicao'
	STR0201	   																, ; //X3_TITSPA
	STR0201																	, ; //X3_TITENG
	STR0202																	, ; //X3_DESCRIC        //'Condicao'
	STR0202																	, ; //X3_DESCSPA
	STR0202																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela MF3
//
aAdd( aSX3, { ;
	'MF3'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MF3_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0131																	, ; //X3_TITULO     //'Filial'
	STR0131																	, ; //X3_TITSPA
	STR0131																	, ; //X3_TITENG
	STR0132																	, ; //X3_DESCRIC	//'Filial do Sistema'
	STR0132																	, ; //X3_DESCSPA
	STR0132																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF3'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MF3_ECFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0305																	, ; //X3_TITULO		//'Status Int'
	STR0305																	, ; //X3_TITSPA
	STR0305																	, ; //X3_TITENG
	STR0306																	, ; //X3_DESCRIC	//'Status da integracao'
	STR0306																	, ; //X3_DESCSPA
	STR0306																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF3'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MF3_ECSEQ'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0153																	, ; //X3_TITULO				//'Numero Seq'
	STR0153																	, ; //X3_TITSPA
	STR0153																	, ; //X3_TITENG
	STR0234																	, ; //X3_DESCRIC			//'Numero Sequencial'
	STR0234																	, ; //X3_DESCSPA
	STR0234																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF3'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MF3_ECWS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0170																	, ; //X3_TITULO         //'Nome'
	STR0170																	, ; //X3_TITSPA
	STR0170																	, ; //X3_TITENG
	STR0179																	, ; //X3_DESCRIC		//'Nome do WebService'
	STR0179																	, ; //X3_DESCSPA
	STR0179																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF3'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MF3_ECORD'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0281																	, ; //X3_TITULO			//'Ordem'
	STR0281																	, ; //X3_TITSPA
	STR0281																	, ; //X3_TITENG
	STR0282																	, ; //X3_DESCRIC        //'Ordem'
	STR0282																	, ; //X3_DESCSPA
	STR0282																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF3'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MF3_ECMETO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0181																	, ; //X3_TITULO			//'Metodo'
	STR0181																	, ; //X3_TITSPA
	STR0181																	, ; //X3_TITENG
	STR0307	 																, ; //X3_DESCRIC		//'Nome do Metodo.'
	STR0307																	, ; //X3_DESCSPA
	STR0307																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF3'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MF3_ECALIA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0207																	, ; //X3_TITULO			//'Alias'
	STR0207																	, ; //X3_TITSPA
	STR0207																	, ; //X3_TITENG
	STR0208																	, ; //X3_DESCRIC	    //'Nome do Alias'
	STR0208																	, ; //X3_DESCSPA
	STR0208																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF3'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'MF3_ECIND'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0212 																, ; //X3_TITULO				//'Indice'
	STR0212																	, ; //X3_TITSPA
	STR0212																	, ; //X3_TITENG
	STR0210																	, ; //X3_DESCRIC			//'Numero do Indice usado'
	STR0210																	, ; //X3_DESCSPA
	STR0210																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF3'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'MF3_ECCCHV'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	150																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0228																	, ; //X3_TITULO			//'Chave Indice'
	STR0228																	, ; //X3_TITSPA
	STR0228																	, ; //X3_TITENG
	STR0227																	, ; //X3_DESCRIC		//'Chave referente ao indice'
	STR0227																	, ; //X3_DESCSPA
	STR0227																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF3'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'MF3_ECVCHV'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	150																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0229																	, ; //X3_TITULO			//'Cod Chave'
	STR0229																	, ; //X3_TITSPA
	STR0229																	, ; //X3_TITENG
	STR0230																	, ; //X3_DESCRIC		//'Codigo da Chave'
	STR0230																	, ; //X3_DESCSPA
	STR0230																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME             

aAdd( aSX3, { ;
	'MF3'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'MF3_ECDATA'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0231																	, ; //X3_TITULO				//'Data de Exp'
	STR0231																	, ; //X3_TITSPA
	STR0231																	, ; //X3_TITENG
	STR0086																	, ; //X3_DESCRIC			//'Data da Exportacao'
	STR0086																	, ; //X3_DESCSPA
	STR0086																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF3'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'MF3_ECHORA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0257																	, ; //X3_TITULO         //'Hora Exporta'
	STR0257																	, ; //X3_TITSPA
	STR0257																	, ; //X3_TITENG
	STR0258																	, ; //X3_DESCRIC		//'Hora da Exportacao'
	STR0258																	, ; //X3_DESCSPA
	STR0258																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF3'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'MF3_ECDTE'																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0255																	, ; //X3_TITULO				//'Data Exporta'
	STR0255																	, ; //X3_TITSPA
	STR0255																	, ; //X3_TITENG
	STR0086																	, ; //X3_DESCRIC			//'Data da Exportacao'
	STR0086																	, ; //X3_DESCSPA
	STR0086																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF3'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'MF3_ECHRE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0308																	, ; //X3_TITULO			//'Hora Expo'
	STR0308																	, ; //X3_TITSPA
	STR0308																	, ; //X3_TITENG
	STR0309																	, ; //X3_DESCRIC		//'Hora Exportacao'
	STR0309																	, ; //X3_DESCSPA
	STR0309																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF3'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'MF3_ECJOB'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0259																	, ; //X3_TITULO			//'Desc Job'
	STR0259																	, ; //X3_TITSPA
	STR0259																	, ; //X3_TITENG
	STR0260																	, ; //X3_DESCRIC		//'Descricao do Job a ser ex'
	STR0260																	, ; //X3_DESCSPA
	STR0260																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF3'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'MF3_ECRET'																, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0261																	, ; //X3_TITULO		//'Retorno'
	STR0261																	, ; //X3_TITSPA
	STR0261																	, ; //X3_TITENG
	STR0263																	, ; //X3_DESCRIC		//'Retorno da integracao'
	STR0263																	, ; //X3_DESCSPA
	STR0263																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF3'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'MF3_ECERRO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0310																	, ; //X3_TITULO			//'Erro Exp'
	STR0310																	, ; //X3_TITSPA
	STR0310																	, ; //X3_TITENG
	STR0311																	, ; //X3_DESCRIC		//'Cod Erro Exportacao'
	STR0311																	, ; //X3_DESCSPA
	STR0311																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF3'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'MF3_ECNPRO'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0312																	, ; //X3_TITULO			//'No Procesmto'
	STR0312																	, ; //X3_TITSPA
	STR0312																	, ; //X3_TITENG
	STR0313																	, ; //X3_DESCRIC		//'No de vezes processado'
	STR0313																	, ; //X3_DESCSPA
	STR0313																	, ; //X3_DESCENG
	'9'																		, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela MF4
//
aAdd( aSX3, { ;
	'MF4'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MF4_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0131 																, ; //X3_TITULO         //'Filial'
	STR0131 																, ; //X3_TITSPA
	STR0131																	, ; //X3_TITENG
	STR0132																	, ; //X3_DESCRIC		//'Filial do Sistema'
	STR0132																	, ; //X3_DESCSPA
	STR0132																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF4'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MF4_ECFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0133																	, ; //X3_TITULO			//'Status'
	STR0133																	, ; //X3_TITSPA
	STR0133																	, ; //X3_TITENG
	STR0134																	, ; //X3_DESCRIC		//'Status WebService'
	STR0134																	, ; //X3_DESCSPA
	STR0134																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF4'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MF4_ECSEQ'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0153																	, ; //X3_TITULO			//'Numero Seq'
	STR0153																	, ; //X3_TITSPA
	STR0153																	, ; //X3_TITENG
	STR0234																	, ; //X3_DESCRIC		//'Numero Sequencial'
	STR0234																	, ; //X3_DESCSPA
	STR0234																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF4'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MF4_ECREFE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0268 																, ; //X3_TITULO			//'Referencia'
	STR0268																	, ; //X3_TITSPA
	STR0268																	, ; //X3_TITENG
	STR0269																	, ; //X3_DESCRIC            //'Referencia'
	STR0269																	, ; //X3_DESCSPA
	STR0269																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF4'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MF4_ECWS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0170																	, ; //X3_TITULO         //'Nome'
	STR0170																	, ; //X3_TITSPA
	STR0170																	, ; //X3_TITENG
	STR0179																	, ; //X3_DESCRIC		//'Nome do WebService'
	STR0179																	, ; //X3_DESCSPA
	STR0179																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF4'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MF4_ECORD'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0281																	, ; //X3_TITULO			//'Ordem'
	STR0281																	, ; //X3_TITSPA
	STR0281																	, ; //X3_TITENG
	STR0282																	, ; //X3_DESCRIC        //'Ordem'
	STR0282																	, ; //X3_DESCSPA
	STR0282																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF4'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MF4_ECCHAV'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0225																	, ; //X3_TITULO			//'Chave'
	STR0225																	, ; //X3_TITSPA
	STR0225																	, ; //X3_TITENG
	STR0226																	, ; //X3_DESCRIC        //'Chave'
	STR0226																	, ; //X3_DESCSPA
	STR0226																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF4'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'MF4_ECMETO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0181	 																, ; //X3_TITULO			//'Metodo'
	STR0181																	, ; //X3_TITSPA
	STR0181																	, ; //X3_TITENG
	STR0307																	, ; //X3_DESCRIC		//'Nome do Metodo.'
	STR0307																	, ; //X3_DESCSPA
	STR0307																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF4'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'MF4_ECDATA'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0251																	, ; //X3_TITULO			//'Data'
	STR0251																	, ; //X3_TITSPA
	STR0251																	, ; //X3_TITENG
	STR0252																	, ; //X3_DESCRIC        //'Data'
	STR0252																	, ; //X3_DESCSPA
	STR0252																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF4'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'MF4_ECHORA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0253																	, ; //X3_TITULO			//'Hora'
	STR0253																	, ; //X3_TITSPA
	STR0253																	, ; //X3_TITENG
	STR0254																	, ; //X3_DESCRIC        //'Hora'
	STR0254																	, ; //X3_DESCSPA
	STR0254																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF4'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'MF4_ECMENS'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0270																	, ; //X3_TITULO				//'Mensagem'
	STR0270																	, ; //X3_TITSPA
	STR0270																	, ; //X3_TITENG
	STR0271																	, ; //X3_DESCRIC            //'Mensagem'
	STR0271																	, ; //X3_DESCSPA
	STR0271																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF4'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'MF4_ECJOB'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0259																	, ; //X3_TITULO			//'Desc Job'
	STR0259																	, ; //X3_TITSPA
	STR0259																	, ; //X3_TITENG
	STR0260																	, ; //X3_DESCRIC		//'Descricao do Job a ser ex'
	STR0260																	, ; //X3_DESCSPA
	STR0260																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF4'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'MF4_ECDTS'																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0274																	, ; //X3_TITULO					//'Data Solucao'
	STR0274																	, ; //X3_TITSPA
	STR0274																	, ; //X3_TITENG
	STR0273																	, ; //X3_DESCRIC				//'Data da Solucao'
	STR0273																	, ; //X3_DESCSPA
	STR0273																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF4'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'MF4_ECHRS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0275																	, ; //X3_TITULO         //'Hora Solucao'
	STR0275																	, ; //X3_TITSPA
	STR0275																	, ; //X3_TITENG
	STR0276																	, ; //X3_DESCRIC		//'Hora da Solucao'
	STR0276																	, ; //X3_DESCSPA
	STR0276																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF4'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'MF4_ECUSER'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0277																	, ; //X3_TITULO			//'Usuario'
	STR0277																	, ; //X3_TITSPA
	STR0277																	, ; //X3_TITENG
	STR0278																	, ; //X3_DESCRIC		//'Usuario'
	STR0278																	, ; //X3_DESCSPA
	STR0278																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela MF5
//
aAdd( aSX3, { ;
	'MF5'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MF5_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0131																	, ; //X3_TITULO         //'Filial'
	STR0131																	, ; //X3_TITSPA
	STR0131																	, ; //X3_TITENG
	STR0132    																, ; //X3_DESCRIC		//'Filial do Sistema'
	STR0132																	, ; //X3_DESCSPA
	STR0132																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF5'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MF5_ECALIA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0205																	, ; //X3_TITULO			//'Nome Alias'
	STR0205																	, ; //X3_TITSPA
	STR0205																	, ; //X3_TITENG
	STR0206																	, ; //X3_DESCRIC		//'Nome do Alias usado'
	STR0206																	, ; //X3_DESCSPA
	STR0206																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF5'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MF5_ECIND'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0209																	, ; //X3_TITULO			//'Numero Ind'
	STR0209																	, ; //X3_TITSPA
	STR0209																	, ; //X3_TITENG
	STR0210																	, ; //X3_DESCRIC		//'Numero do Indice usado.'
	STR0210																	, ; //X3_DESCSPA
	STR0210																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF5'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MF5_ECCCHV'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	80																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0225																	, ; //X3_TITULO			//'Chave'
	STR0225																	, ; //X3_TITSPA
	STR0225																	, ; //X3_TITENG
	STR0227																	, ; //X3_DESCRIC		//'Chave referente ao indice'
	STR0227																	, ; //X3_DESCSPA
	STR0227																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF5'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MF5_ECVCHV'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	80																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0314																	, ; //X3_TITULO			//'Valor Chave'
	STR0314																	, ; //X3_TITSPA
	STR0314																	, ; //X3_TITENG
	STR0315																	, ; //X3_DESCRIC        //'Valor Chave'
	STR0315																	, ; //X3_DESCSPA
	STR0315																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF5'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MF5_ECFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0316																	, ; //X3_TITULO			//'Flag'
	STR0316																	, ; //X3_TITSPA
	STR0316																	, ; //X3_TITENG
	STR0317																	, ; //X3_DESCRIC
	STR0317																	, ; //X3_DESCSPA		//'Flag Ativo ou Inativo'
	STR0317																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0084																	, ; //X3_CBOX  		//'1=Ativo;2=Inativo'
	STR0084																	, ; //X3_CBOXSPA    //'1=Ativo;2=Inativo'
	STR0084																	, ; //X3_CBOXENG	//'1=Ativo;2=Inativo'
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF5'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MF5_ECDATA'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0251																	, ; //X3_TITULO			//'Data'
	STR0251																	, ; //X3_TITSPA
	STR0251																	, ; //X3_TITENG
	STR0252																	, ; //X3_DESCRIC        //'Data'
	STR0252																	, ; //X3_DESCSPA
	STR0252																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF5'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'MF5_ECHORA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0253																	, ; //X3_TITULO			//'Hora'
	STR0253																	, ; //X3_TITSPA
	STR0253																	, ; //X3_TITENG
	STR0254																	, ; //X3_DESCRIC        //'Hora'
	STR0254																	, ; //X3_DESCSPA
	STR0254																	, ; //X3_DESCENG
	'00:00:00'																, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF5'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'MF5_ECXML'																, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0249																	, ; //X3_TITULO			//'XML'
	STR0249																	, ; //X3_TITSPA
	STR0249																	, ; //X3_TITENG
	STR0250																	, ; //X3_DESCRIC        //'XML'
	STR0250																	, ; //X3_DESCSPA
	STR0250																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF5'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'MF5_ECPEDI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0318																	, ; //X3_TITULO			//'Ped.E-commer'
	STR0318																	, ; //X3_TITSPA
	STR0318																	, ; //X3_TITENG
	STR0319																	, ; //X3_DESCRIC		//'Pedido E-commerce'
	STR0319																	, ; //X3_DESCSPA
	STR0319																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF5'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'MF5_ECPEDC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0320																	, ; //X3_TITULO			//'PedClie ecom'	
	STR0320																	, ; //X3_TITSPA
	STR0320																	, ; //X3_TITENG
	STR0321																	, ; //X3_DESCRIC		//'Pedido Cliente e-Commerce'
	STR0321																	, ; //X3_DESCSPA
	STR0321																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF5'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'MF5_ECPAGO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0322																	, ; //X3_TITULO			//'Pgto E-Comme'
	STR0322																	, ; //X3_TITSPA
	STR0322																	, ; //X3_TITENG
	STR0323																	, ; //X3_DESCRIC		//'Pagamento de E-commerce'
	STR0323																	, ; //X3_DESCSPA
	STR0323																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	STR0324																	, ; //X3_VLDUSER				//'1-Sim;2-Nao'
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF5'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'MF5_ECDTEX'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0325																	, ; //X3_TITULO			//'Dt  Exportac'
	STR0325																	, ; //X3_TITSPA
	STR0325																	, ; //X3_TITENG
	STR0326																	, ; //X3_DESCRIC		//'Campo Dt de Exportacao'
	STR0326																	, ; //X3_DESCSPA
	STR0326																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF5'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'MF5_ECSEQ'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0327																	, ; //X3_TITULO			//'Seq Exportac'
	STR0327																	, ; //X3_TITSPA
	STR0327																	, ; //X3_TITENG
	STR0328																	, ; //X3_DESCRIC		//'Seq de Exportacao'
	STR0328																	, ; //X3_DESCSPA
	STR0328																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF5'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'MF5_ECPREF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0329																	, ; //X3_TITULO         //'Prefixo'
	STR0329																	, ; //X3_TITSPA
	STR0329																	, ; //X3_TITENG
	STR0330																	, ; //X3_DESCRIC		//'Prefixo Tit eCommerce'
	STR0330																	, ; //X3_DESCSPA
	STR0330																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF5'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'MF5_ECTITU'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0331																	, ; //X3_TITULO         //'Titulo ecomm'
	STR0331																	, ; //X3_TITSPA
	STR0331																	, ; //X3_TITENG
	STR0332																	, ; //X3_DESCRIC		//'Titulo ecommerce'
	STR0332																	, ; //X3_DESCSPA
	STR0332																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF5'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'MF5_ECCONT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0333																	, ; //X3_TITULO			//'Contato'
	STR0333																	, ; //X3_TITSPA
	STR0333																	, ; //X3_TITENG
	STR0334																	, ; //X3_DESCRIC        //'Contato'
	STR0334																	, ; //X3_DESCSPA
	STR0334																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF5'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'MF5_ECENDE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0335																	, ; //X3_TITULO			//'Cd End Entre'
	STR0335																	, ; //X3_TITSPA
	STR0335																	, ; //X3_TITENG
	STR0336																	, ; //X3_DESCRIC		//'Codigo Endereco Entrega'
	STR0336																	, ; //X3_DESCSPA
	STR0336																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF5'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'MF5_ECSTAT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0337																	, ; //X3_TITULO			//'Status ecomm'
	STR0337																	, ; //X3_TITSPA
	STR0337																	, ; //X3_TITENG
	STR0338																	, ; //X3_DESCRIC		//'Status ecommerce'
	STR0338																	, ; //X3_DESCSPA
	STR0338																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF5'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'MF5_ECSTAX'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0339																	, ; //X3_TITULO			//'Status Copia'
	STR0339																	, ; //X3_TITSPA
	STR0339																	, ; //X3_TITENG
	STR0340																	, ; //X3_DESCRIC        //'Status Copia'
	STR0340																	, ; //X3_DESCSPA
	STR0340																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF5'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'MF5_CLIENT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	02																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0521																	, ; //X3_TITULO			//"Cli Entr"
	STR0521																	, ; //X3_TITSPA    "Cli Entr"
	STR0522																	, ; //X3_TITENG    "Cli Entr"
	STR0522																	, ; //X3_DESCRIC		//"Cliente de Entrega"
	STR0522																	, ; //X3_DESCSPA          "Cliente de Entrega"
	STR0522																	, ; //X3_DESCENG          "Cliente de Entrega"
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'002'																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME



//
// Tabela MF6
//
aAdd( aSX3, { ;
	'MF6'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MF6_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0131																	, ; //X3_TITULO			//'Filial'
	STR0131																	, ; //X3_TITSPA
	STR0131																	, ; //X3_TITENG
	STR0132																	, ; //X3_DESCRIC		//'Filial do Sistema'
	STR0132																	, ; //X3_DESCSPA
	STR0132																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF6'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MF6_CEPDE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0341																	, ; //X3_TITULO			//'Cep de'
	STR0341																	, ; //X3_TITSPA
	STR0341																	, ; //X3_TITENG
	STR0342																	, ; //X3_DESCRIC        //'Cep de'
	STR0342																	, ; //X3_DESCSPA
	STR0342																	, ; //X3_DESCENG
	'@R 99999-999'															, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF6'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MF6_CEPATE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0343																	, ; //X3_TITULO			//'Cep ate'
	STR0343																	, ; //X3_TITSPA
	STR0343																	, ; //X3_TITENG
	STR0344																	, ; //X3_DESCRIC   		//'Cep ate'
	STR0344																	, ; //X3_DESCSPA
	STR0344																	, ; //X3_DESCENG
	'@R 99999-999'															, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	'(M->MF6_CEPATE >= M->MF6_CEPDE)'										, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF6'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MF6_XFILIA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0345																	, ; //X3_TITULO			//'Filial Estoq'
	STR0345																	, ; //X3_TITSPA
	STR0345																	, ; //X3_TITENG
	STR0346																	, ; //X3_DESCRIC		//'Filial de reserva de estq'
	STR0346																	, ; //X3_DESCSPA
	STR0346																	, ; //X3_DESCENG
	'@!'															        , ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF6'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MF6_LOCAL'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0347																	, ; //X3_TITULO             //'Local Estoq'
	STR0347																	, ; //X3_TITSPA
	STR0347																	, ; //X3_TITENG
	STR0348																	, ; //X3_DESCRIC			//'Local de reserva de Estoq'
	STR0348																	, ; //X3_DESCSPA
	STR0348																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF6'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MF6_DIASRE'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0349																	, ; //X3_TITULO			//'Dias Reserva'
	STR0349																	, ; //X3_TITSPA
	STR0349																	, ; //X3_TITENG
	STR0350																	, ; //X3_DESCRIC		//'Dias de reserva de Estoq'
	STR0350																	, ; //X3_DESCSPA
	STR0350																	, ; //X3_DESCENG
	'99'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela MF9
//
aAdd( aSX3, { ;
	'MF9'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MF9_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0131																	, ; //X3_TITULO         //'Filial'
	STR0131																	, ; //X3_TITSPA
	STR0131																	, ; //X3_TITENG
	STR0132																	, ; //X3_DESCRIC		//'Filial do Sistema'
	STR0132																	, ; //X3_DESCSPA
	STR0132																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF9'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MF9_ECCODI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0351																	, ; //X3_TITULO			//'Codigo'
	STR0351																	, ; //X3_TITSPA
	STR0351																	, ; //X3_TITENG
	STR0352																	, ; //X3_DESCRIC		//'Codigo do Tipo de Filtro'
	STR0352																	, ; //X3_DESCSPA
	STR0352																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'GETSX8NUM("MF9","MF9_ECCODI")'											, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF9'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MF9_ECNOME'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	24																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0353																	, ; //X3_TITULO			//'Nome'
	STR0353																	, ; //X3_TITSPA
	STR0353																	, ; //X3_TITENG
	STR0354																	, ; //X3_DESCRIC		//'Nome do Tipo de Filtro'
	STR0354																	, ; //X3_DESCSPA
	STR0354																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF9'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MF9_ECDESC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	128																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0356																	, ; //X3_TITULO		//'Descricao'
	STR0356																	, ; //X3_TITSPA
	STR0356																	, ; //X3_TITENG
	STR0357																	, ; //X3_DESCRIC    //'Descricao Tipo de Filtro'
	STR0357																	, ; //X3_DESCSPA
	STR0357																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF9'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MF9_ECSEQ'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0358  																, ; //X3_TITULO         //'Seq.Exp'
	STR0358																	, ; //X3_TITSPA
	STR0358																	, ; //X3_TITENG
	STR0359																	, ; //X3_DESCRIC		//'Seq.Exportac Intermed'
	STR0359																	, ; //X3_DESCSPA
	STR0359																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF9'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MF9_ECDTEX'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0360																	, ; //X3_TITULO		//'Dt Exportac'
	STR0360																	, ; //X3_TITSPA
	STR0360																	, ; //X3_TITENG
	STR0361																	, ; //X3_DESCRIC	//'Dt Exportacao e-Commerce'
	STR0361																	, ; //X3_DESCSPA
	STR0361																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF9'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MF9_ECFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0141																	, ; //X3_TITULO		//'Status'
	STR0141																	, ; //X3_TITSPA
	STR0141																	, ; //X3_TITENG
	STR0142																	, ; //X3_DESCRIC	//'Status e-Commerce'
	STR0142																	, ; //X3_DESCSPA
	STR0142																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0084																	, ; //X3_CBOX		//'1=Ativo;2=Inativo'
	STR0084																	, ; //X3_CBOXSPA	//'1=Ativo;2=Inativo'
	STR0084																	, ; //X3_CBOXENG	//'1=Ativo;2=Inativo'
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela MFA
//
aAdd( aSX3, { ;
	'MFA'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MFA_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0131																	, ; //X3_TITULO         //'Filial'
	STR0131																	, ; //X3_TITSPA
	STR0131																	, ; //X3_TITENG
	STR0132																	, ; //X3_DESCRIC		//'Filial do Sistema'
	STR0132																	, ; //X3_DESCSPA
	STR0132																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MFA'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MFA_ECFILT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0363																	, ; //X3_TITULO         //'Tipo Filtro'
	STR0363																	, ; //X3_TITSPA
	STR0363																	, ; //X3_TITENG
	STR0364																	, ; //X3_DESCRIC		//'Tipo de Filtro'
	STR0364																	, ; //X3_DESCSPA
	STR0364																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MFA'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MFA_ECITEM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0443																	, ; //X3_TITULO				//'Sequencial'
	STR0443																	, ; //X3_TITSPA
	STR0443																	, ; //X3_TITENG
	STR0444																	, ; //X3_DESCRIC			//'Seq do Conteúdo do Filtro'
	STR0444																	, ; //X3_DESCSPA
	STR0444																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MFA'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MFA_ECDESC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	24																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0445																	, ; //X3_TITULO			//'Descricao'
	STR0445																	, ; //X3_TITSPA
	STR0445																	, ; //X3_TITENG
	STR0446																	, ; //X3_DESCRIC			//'Desc Conteudo do Filtro'
	STR0446																	, ; //X3_DESCSPA
	STR0446																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela MFB
//
aAdd( aSX3, { ;
	'MFB'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MFB_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0131  																, ; //X3_TITULO 		//'Filial'
	STR0131																	, ; //X3_TITSPA
	STR0131																	, ; //X3_TITENG
	STR0132																	, ; //X3_DESCRIC		//'Filial do Sistema'
	STR0132																	, ; //X3_DESCSPA
	STR0132																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MFB'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MFB_ECCATE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0366																	, ; //X3_TITULO		//'Categoria'
	STR0366																	, ; //X3_TITSPA
	STR0366																	, ; //X3_TITENG
	STR0367																	, ; //X3_DESCRIC    //'Categoria'
	STR0367																	, ; //X3_DESCSPA
	STR0367																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'LJ867Valid(1)'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'ACUPAI'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MFB'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MFB_ECDSCA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0368																	, ; //X3_TITULO			//'Desc Categor'
	STR0368																	, ; //X3_TITSPA
	STR0368																	, ; //X3_TITENG
	STR0071																	, ; //X3_DESCRIC		//'Descricao da Categoria'
	STR0071																	, ; //X3_DESCSPA
	STR0071																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'If(!INCLUI,Posicione("ACU",1,xFilial("ACU")+MFB->MFB_ECCATE,"ACU_DESC"),"")', ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	'Posicione("ACU",1,xFilial("ACU")+MFB->MFB_ECCATE,"ACU_DESC")'			, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MFB'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MFB_ECFILT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0363																	, ; //X3_TITULO 		//'Tipo Filtro'
	STR0363																	, ; //X3_TITSPA
	STR0363																	, ; //X3_TITENG
	STR0364																	, ; //X3_DESCRIC			//'Tipo de Filtro'
	STR0364																	, ; //X3_DESCSPA
	STR0364																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'LJ867Valid(2)'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'MF9'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MFB'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MFB_ECNMFI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	24																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0355																	, ; //X3_TITULO			//'Nome Filtro'
	STR0355																	, ; //X3_TITSPA
	STR0355																	, ; //X3_TITENG
	STR0365																	, ; //X3_DESCRIC 		 //'Nome do Filtro'
	STR0365																	, ; //X3_DESCSPA
	STR0365																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'If(!INCLUI,Posicione("MF9",1,xFilial("MF9")+MFB->MFB_ECFILT,"MF9_ECDESC"),"")', ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	'Posicione("MF9",1,xFilial("MF9")+MFB->MFB_ECFILT,"MF9_ECDESC")'		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela MFC
//
aAdd( aSX3, { ;
	'MFC'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MFC_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0131																	, ; //X3_TITULO			//'Filial'
	STR0131																	, ; //X3_TITSPA
	STR0131																	, ; //X3_TITENG
	STR0132																	, ; //X3_DESCRIC		//'Filial do Sistema'
	STR0132																	, ; //X3_DESCSPA
	STR0132																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MFC'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MFC_ECCATE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0366																	, ; //X3_TITULO		//'Categoria'
	STR0366																	, ; //X3_TITSPA
	STR0366																	, ; //X3_TITENG
	STR0367																	, ; //X3_DESCRIC    //'Categoria'
	STR0367																	, ; //X3_DESCSPA
	STR0367																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MFC'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MFC_ECDSCA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0368																	, ; //X3_TITULO			//'Desc Categor'
	STR0368																	, ; //X3_TITSPA
	STR0368																	, ; //X3_TITENG
	STR0071																	, ; //X3_DESCRIC		//'Descricao da Categoria'
	STR0071																	, ; //X3_DESCSPA
	STR0071																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MFC'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MFC_ECPROD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0369																	, ; //X3_TITULO			//'Produto'
	STR0369																	, ; //X3_TITSPA
	STR0369																	, ; //X3_TITENG
	STR0370																	, ; //X3_DESCRIC    	//'Produto'
	STR0370																	, ; //X3_DESCSPA
	STR0370																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'030'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MFC'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MFC_ECFILT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0363																	, ; //X3_TITULO			//'Tipo Filtro'
	STR0363																	, ; //X3_TITSPA
	STR0363																	, ; //X3_TITENG
	STR0364																	, ; //X3_DESCRIC		//'Tipo de Filtro'
	STR0364																	, ; //X3_DESCSPA
	STR0364																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MFC'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MFC_ECNMFI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	24																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0355																	, ; //X3_TITULO   	//'Nome Filtro'
	STR0355																	, ; //X3_TITSPA
	STR0355																	, ; //X3_TITENG
	STR0354																	, ; //X3_DESCRIC		//'Nome do Tipo de Filtro'
	STR0354																	, ; //X3_DESCSPA
	STR0354																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MFC'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MFC_ECCONT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0371																	, ; //X3_TITULO		//'Conteudo'
	STR0371																	, ; //X3_TITSPA
	STR0371																	, ; //X3_TITENG
	STR0372																	, ; //X3_DESCRIC	//'Conteudo do Filtro'	
	STR0372																	, ; //X3_DESCSPA
	STR0372																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MFC'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'MFC_ECDSCO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	24																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0373																	, ; //X3_TITULO    //'Desc Conteud'
	STR0373																	, ; //X3_TITSPA
	STR0373																	, ; //X3_TITENG
	STR0374																	, ; //X3_DESCRIC	//'Descricao do Conteudo'
	STR0374																	, ; //X3_DESCSPA
	STR0374																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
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
	''																		} ) //X3_PYME


aAdd( aSX3, { ;
	'MFC'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'MFC_ECDTEX'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0085																	, ; //X3_TITULO	   		//'Dt Exp'
	STR0085																	, ; //X3_TITSPA
	STR0085																	, ; //X3_TITENG
	STR0086																	, ; //X3_DESCRIC		//'Data da Exportacao'
	STR0086																	, ; //X3_DESCSPA
	STR0086																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MFC'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'MFC_ECFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0133																	, ; //X3_TITULO		//'Status'
	STR0133																	, ; //X3_TITSPA		//'Status'
	STR0133																	, ; //X3_TITENG		//'Status'
	STR0134																	, ; //X3_DESCRIC	//'Status WebService'
	STR0134																	, ; //X3_DESCSPA	//'Status WebService'
	STR0134																	, ; //X3_DESCENG	//'Status WebService'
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME


//
// Tabela SA1
//
aAdd( aSX3, { ;
	'SA1'																	, ; //X3_ARQUIVO
	'L8'																	, ; //X3_ORDEM
	'A1_ECSEQ'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0375											 						, ; //X3_TITULO		//'Cd ecommerce'
	STR0375																	, ; //X3_TITSPA
	STR0375																	, ; //X3_TITENG
	STR0376																	, ; //X3_DESCRIC	//'Codigo ecommerce'
	STR0376																	, ; //X3_DESCSPA
	STR0376																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		} ) //X3_PYME

//
// Tabela SA2
//
aAdd( aSX3, { ;
	'SA2'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'A2_NOME'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0377																	, ; //X3_TITULO		//'Razao Social'
	STR0377																	, ; //X3_TITSPA
	STR0377																	, ; //X3_TITENG
	STR0378																	, ; //X3_DESCRIC    // 'Nome ou Razao Social'
	STR0378																	, ; //X3_DESCSPA
	STR0378																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(147) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	'texto()'																, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SA2'																	, ; //X3_ARQUIVO
	'I6'																	, ; //X3_ORDEM
	'A2_ECDTEX'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0085																	, ; //X3_TITULO			//'Dt Exp'
	STR0085																	, ; //X3_TITSPA
	STR0085																	, ; //X3_TITENG
	STR0086																	, ; //X3_DESCRIC		//'Data da Exportacao'
	STR0086																	, ; //X3_DESCSPA
	STR0086																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SA2'																	, ; //X3_ARQUIVO
	'I7'																	, ; //X3_ORDEM
	'A2_ECSEQ'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0358																	, ; //X3_TITULO		//'Seq.Exp'
	STR0358																	, ; //X3_TITSPA
	STR0358																	, ; //X3_TITENG
	STR0359																	, ; //X3_DESCRIC			//'Seq. Exportac Intermed'
	STR0359																	, ; //X3_DESCSPA
	STR0359																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SA2'																	, ; //X3_ARQUIVO
	'I8'																	, ; //X3_ORDEM
	'A2_ECFLAG'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0074																	, ; //X3_TITULO			//'E-commerce'
	STR0074																	, ; //X3_TITSPA
	STR0074																	, ; //X3_TITENG
	STR0075																	, ; //X3_DESCRIC		//'Status E-commerce'
	STR0075																	, ; //X3_DESCSPA
	STR0075																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0084																	, ; //X3_CBOX   	//'1=Ativo;2=Inativo'
	STR0084																	, ; //X3_CBOXSPA	//'1=Ativo;2=Inativo'
	STR0084																	, ; //X3_CBOXENG	//'1=Ativo;2=Inativo'
	''																		, ; //X3_PICTVAR
	'SuperGetMV("MV_LJECOMM",,.F.)'											, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela SA4
//
aAdd( aSX3, { ;
	'SA4'																	, ; //X3_ARQUIVO
	'33'																	, ; //X3_ORDEM
	'A4_ECSERVI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0379																	, ; //X3_TITULO        //'Cod. e-Comme'
	STR0379																	, ; //X3_TITSPA
	STR0379																	, ; //X3_TITENG
	STR0380																	, ; //X3_DESCRIC		//'Cod. e-Commerce'
	STR0380																	, ; //X3_DESCSPA
	STR0380																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'', ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela SA5
//
aAdd( aSX3, { ;
	'SA5'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'A5_PRODUTO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0369								  									, ; //X3_TITULO		//'Produto'
	STR0369																	, ; //X3_TITSPA
	STR0369																	, ; //X3_TITENG
	STR0381																	, ; //X3_DESCRIC		//'Codigo do Produto'
	STR0381																	, ; //X3_DESCSPA
	STR0381																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Existcpo("SB1") .And. A060Valid("A5_PRODUTO")'							, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(168)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SB1PAI'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'030'																	, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SA5'																	, ; //X3_ARQUIVO
	'A7'																	, ; //X3_ORDEM
	'A5_ECFLAG'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0074																	, ; //X3_TITULO		//'E-Commerce'
	STR0074																	, ; //X3_TITSPA
	STR0074																	, ; //X3_TITENG
	STR0075																	, ; //X3_DESCRIC	//'E-Commerce  Status'		
	STR0075																	, ; //X3_DESCSPA
	STR0075																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'A060Valid("A5_ECFLAG")'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0140  																, ; //X3_CBOX			//'1=Ativo'
	STR0140	 																, ; //X3_CBOXSPA		//'1=Ativo'
	STR0140																	, ; //X3_CBOXENG        //'1=Ativo'
	''																		, ; //X3_PICTVAR
	'SuperGetMV("MV_LJECOMM",,.F.)'											, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SA5'																	, ; //X3_ARQUIVO
	'A8'																	, ; //X3_ORDEM
	'A5_ECDTEX'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0085																	, ; //X3_TITULO			//'Dt Exp'
	STR0085																	, ; //X3_TITSPA
	STR0085																	, ; //X3_TITENG
	STR0139																	, ; //X3_DESCRIC		//'Data Exportacao Intermedi'
	STR0139																	, ; //X3_DESCSPA
	STR0139																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SA5'																	, ; //X3_ARQUIVO
	'A9'																	, ; //X3_ORDEM
	'A5_ECSEQ'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0153																	, ; //X3_TITULO			//'Numero Seq'
	STR0153																	, ; //X3_TITSPA
	STR0153																	, ; //X3_TITENG
	STR0234																	, ; //X3_DESCRIC		//'Numero Sequencial'
	STR0234																	, ; //X3_DESCSPA
	STR0234																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		} ) //X3_PYME

//
// Tabela SAE
//
aAdd( aSX3, { ;
	'SAE'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'AE_ECCODIG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0379																	, ; //X3_TITULO		//'Cod. e-Comme'
	STR0379																	, ; //X3_TITSPA
	STR0379																	, ; //X3_TITENG
	STR0376																	, ; //X3_DESCRIC	//'Codigo ecommerce'
	STR0376																	, ; //X3_DESCSPA
	STR0376																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela SB0
//
aAdd( aSX3, { ;
	'SB0'																	, ; //X3_ARQUIVO
	'22'																	, ; //X3_ORDEM
	'B0_ECFLAG'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0074 																, ; //X3_TITULO  //'E-Commerce'
	STR0074																	, ; //X3_TITSPA
	STR0074																	, ; //X3_TITENG
	STR0142																	, ; //X3_DESCRIC	//'Status e-Commerce'
	STR0142																	, ; //X3_DESCSPA
	STR0142																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0084																	, ; //X3_CBOX		//'1=Ativo;2=Inativo'
	STR0084																	, ; //X3_CBOXSPA	//'1=Ativo;2=Inativo'
	STR0084																	, ; //X3_CBOXENG	//'1=Ativo;2=Inativo'
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB0'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'B0_ECFLAX'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0382	  																, ; //X3_TITULO		//'E-Commerce 2'
	STR0382																	, ; //X3_TITSPA
	STR0382																	, ; //X3_TITENG
	STR0383																	, ; //X3_DESCRIC		//'E-Commerce Status Copia'
	STR0383																	, ; //X3_DESCSPA
	STR0383																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB0'																	, ; //X3_ARQUIVO
	'24'																	, ; //X3_ORDEM
	'B0_ECPRV'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0384																	, ; //X3_TITULO		//'Prc Calculad'
	STR0384																	, ; //X3_TITSPA
	STR0384																	, ; //X3_TITENG
	STR0385																	, ; //X3_DESCRIC	//'Preco calculado e-Comm'
	STR0385																	, ; //X3_DESCSPA
	STR0385																	, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB0'																	, ; //X3_ARQUIVO
	'25'																	, ; //X3_ORDEM
	'B0_ECDTEX'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0360																	, ; //X3_TITULO		//'Dt Exportac'
	STR0360																	, ; //X3_TITSPA
	STR0360																	, ; //X3_TITENG
	STR0362																	, ; //X3_DESCRIC		//'Dt. Exportacao Intermed.'
	STR0362																	, ; //X3_DESCSPA
	STR0362																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB0'																	, ; //X3_ARQUIVO
	'26'																	, ; //X3_ORDEM
	'B0_ECSEQ'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0386																	, ; //X3_TITULO			//'Seq. Export.'
	STR0386																	, ; //X3_TITSPA
	STR0386																	, ; //X3_TITENG
	STR0387																	, ; //X3_DESCRIC		//'Seq. Exportacao Intermed.'
	STR0387																	, ; //X3_DESCSPA
	STR0387																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela SB2
//
aAdd( aSX3, { ;
	'SB2'																	, ; //X3_ARQUIVO
	'80'																	, ; //X3_ORDEM
	'B2_ECSALDO'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0388																	, ; //X3_TITULO         //'Saldo ecomme'
	STR0388																	, ; //X3_TITSPA
	STR0388																	, ; //X3_TITENG
	STR0389																	, ; //X3_DESCRIC		//'Saldo ecommerce'
	STR0389																	, ; //X3_DESCSPA
	STR0389																	, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		} ) //X3_PYME


//
// Tabela SB5
//
aAdd( aSX3, { ;
	'SB5'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'B5_COD'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0369																	, ; //X3_TITULO			//'Produto'
	STR0369																	, ; //X3_TITSPA
	STR0369																	, ; //X3_TITENG
	STR0381																	, ; //X3_DESCRIC				//'Codigo do Produto'
	STR0381																	, ; //X3_DESCSPA
	STR0381																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'existcpo("SB1").and.existchav("SB5") .and. Freeforuse("SB5")'			, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SB1PAI'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(131) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'030'																	, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB5'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'B5_CEME'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	200																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0390																	, ; //X3_TITULO			//'Nome Cientif'
	STR0390																	, ; //X3_TITSPA
	STR0390																	, ; //X3_TITENG
	STR0391																	, ; //X3_DESCRIC 	//'Descricao cientifica'
	STR0391																	, ; //X3_DESCSPA
	STR0391																	, ; //X3_DESCENG
	'@S45'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(147) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	'texto()'																, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB5'																	, ; //X3_ARQUIVO
	'B2'																	, ; //X3_ORDEM
	'B5_ECDESCR'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0392																	, ; //X3_TITULO			//'Descricao'
	STR0392																	, ; //X3_TITSPA
	STR0392																	, ; //X3_TITENG
	STR0393																	, ; //X3_DESCRIC		//'Descricao do Produto'
	STR0393																	, ; //X3_DESCSPA
	STR0393																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB5'																	, ; //X3_ARQUIVO
	'B3'																	, ; //X3_ORDEM
	'B5_ECCARAC'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0394																	, ; //X3_TITULO			//'Caracterist.'
	STR0394																	, ; //X3_TITSPA
	STR0394																	, ; //X3_TITENG
	STR0395																	, ; //X3_DESCRIC		//'Caracteristicas  Produto'
	STR0395																	, ; //X3_DESCSPA
	STR0395																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB5'																	, ; //X3_ARQUIVO
	'B4'																	, ; //X3_ORDEM
	'B5_ECENQUA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0396																	, ; //X3_TITULO			//'Cod Int Enqu'
	STR0396																	, ; //X3_TITSPA
	STR0396																	, ; //X3_TITENG
	STR0397																	, ; //X3_DESCRIC		//'Cod Interno Enquadramento'
	STR0397																	, ; //X3_DESCSPA
	STR0397																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB5'																	, ; //X3_ARQUIVO
	'B5'																	, ; //X3_ORDEM
	'B5_ECPESOE'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0398																	, ; //X3_TITULO		//'Peso Emb'
	STR0398																	, ; //X3_TITSPA
	STR0398																	, ; //X3_TITENG
	STR0399																	, ; //X3_DESCRIC 	//'Peso da Embalagem'
	STR0399																	, ; //X3_DESCSPA
	STR0399																	, ; //X3_DESCENG
	'@E 9,999,999.99'														, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB5'																	, ; //X3_ARQUIVO
	'B6'																	, ; //X3_ORDEM
	'B5_ECALTEM'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0400													 				, ; //X3_TITULO		//'Alt Emb'
	STR0400																	, ; //X3_TITSPA
	STR0400																	, ; //X3_TITENG
	STR0401																	, ; //X3_DESCRIC	//'Altura da Embalagem'
	STR0401																	, ; //X3_DESCSPA
	STR0401																	, ; //X3_DESCENG
	'@E 9,999,999.99'														, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB5'																	, ; //X3_ARQUIVO
	'B7'																	, ; //X3_ORDEM
	'B5_ECLARGE'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0402																	, ; //X3_TITULO         //'Largura Emb'
	STR0402																	, ; //X3_TITSPA
	STR0402																	, ; //X3_TITENG
	STR0403																	, ; //X3_DESCRIC		//'Largura da Embalagem'
	STR0403																	, ; //X3_DESCSPA
	STR0403																	, ; //X3_DESCENG
	'@E 9,999,999.99'														, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB5'																	, ; //X3_ARQUIVO
	'B8'																	, ; //X3_ORDEM
	'B5_ECPROFU'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0404																	, ; //X3_TITULO    //'Profundidade'
	STR0404																	, ; //X3_TITSPA
	STR0404																	, ; //X3_TITENG
	STR0405																	, ; //X3_DESCRIC	//'Profundidade do Produto'
	STR0405																	, ; //X3_DESCSPA
	STR0405																	, ; //X3_DESCENG
	'@E 9,999,999.99'														, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB5'																	, ; //X3_ARQUIVO
	'B9'																	, ; //X3_ORDEM
	'B5_ECPROFE'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0406																	, ; //X3_TITULO         //'Profund Emb'
	STR0406																	, ; //X3_TITSPA
	STR0406																	, ; //X3_TITENG
	STR0407																	, ; //X3_DESCRIC		//'Profundidade da Embalagem'
	STR0407																	, ; //X3_DESCSPA
	STR0407																	, ; //X3_DESCENG
	'@E 9,999,999.99'														, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB5'																	, ; //X3_ARQUIVO
	'C0'																	, ; //X3_ORDEM
	'B5_ECENTRE'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0408																	, ; //X3_TITULO         //'Prazo Adic'
	STR0408																	, ; //X3_TITSPA
	STR0408																	, ; //X3_TITENG
	STR0409																	, ; //X3_DESCRIC		//'Prazo Adicional d Entrega'
	STR0409																	, ; //X3_DESCSPA
	STR0409																	, ; //X3_DESCENG
	'999'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB5'																	, ; //X3_ARQUIVO
	'C1'																	, ; //X3_ORDEM
	'B5_ECQTMAX'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0410																	, ; //X3_TITULO         //'Qtd Max'
	STR0410																	, ; //X3_TITSPA
	STR0410																	, ; //X3_TITENG
	STR0411																	, ; //X3_DESCRIC		//'Qtde Maxima por Venda'
	STR0411																	, ; //X3_DESCSPA
	STR0411																	, ; //X3_DESCENG
	'999'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'1'																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB5'																	, ; //X3_ARQUIVO
	'C2'																	, ; //X3_ORDEM
	'B5_ECTIPOP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0412																	, ; //X3_TITULO     //'Tipo Prod'
	STR0412																	, ; //X3_TITSPA
	STR0412																	, ; //X3_TITENG
	STR0413																	, ; //X3_DESCRIC    //'Tipo do Produto'
	STR0413																	, ; //X3_DESCSPA
	STR0413																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0414																	, ; //X3_CBOX		//'1=Produto;2=Brinde;3=Gratis;4=Vale Presente;5=Personalizado'
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'8'																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB5'																	, ; //X3_ARQUIVO
	'C3'																	, ; //X3_ORDEM
	'B5_ECPRESE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0415																	, ; //X3_TITULO			//'Fl Presente'            
	STR0415																	, ; //X3_TITSPA
	STR0415																	, ; //X3_TITENG
	STR0416																	, ; //X3_DESCRIC		//'Flag embalagem presente'
	STR0416																	, ; //X3_DESCSPA
	STR0416																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0180																	, ; //X3_CBOX		//'1=Sim;2=Nao'
	STR0180																	, ; //X3_CBOXSPA
	STR0180																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'8'																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB5'																	, ; //X3_ARQUIVO
	'C4'																	, ; //X3_ORDEM
	'B5_ECISBN'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	13																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0417																	, ; //X3_TITULO		//'ISBN'
	STR0417																	, ; //X3_TITSPA
	STR0417																	, ; //X3_TITENG
	STR0418																	, ; //X3_DESCRIC	//'ISBN10 ou ISBN13'
	STR0418																	, ; //X3_DESCSPA
	STR0418																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB5'																	, ; //X3_ARQUIVO
	'C5'																	, ; //X3_ORDEM
	'B5_ECEAN1'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0419																	, ; //X3_TITULO			//'Cod EAN13'
	STR0419																	, ; //X3_TITSPA
	STR0419																	, ; //X3_TITENG
	STR0420																	, ; //X3_DESCRIC		//'Codigo EAN13'
	STR0420																	, ; //X3_DESCSPA
	STR0420																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB5'																	, ; //X3_ARQUIVO
	'C6'																	, ; //X3_ORDEM
	'B5_ECYOUT'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0421																	, ; //X3_TITULO			//'Vd YouTube'
	STR0421																	, ; //X3_TITSPA
	STR0421																	, ; //X3_TITENG
	STR0422																	, ; //X3_DESCRIC		//'Video no YouTube'
	STR0422																	, ; //X3_DESCSPA
	STR0422																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB5'																	, ; //X3_ARQUIVO
	'C7'																	, ; //X3_ORDEM
	'B5_ECTITU'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0423																	, ; //X3_TITULO             //'Titulo'
	STR0423																	, ; //X3_TITSPA             
	STR0423																	, ; //X3_TITENG
	STR0424																	, ; //X3_DESCRIC			//'Titulo do Produto'
	STR0424																	, ; //X3_DESCSPA
	STR0424																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB5'																	, ; //X3_ARQUIVO
	'C8'																	, ; //X3_ORDEM
	'B5_ECSUBT'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0425																	, ; //X3_TITULO			//'Subtitulo'
	STR0425																	, ; //X3_TITSPA
	STR0425																	, ; //X3_TITENG
	STR0426																	, ; //X3_DESCRIC        //'Subtitulo'
	STR0426																	, ; //X3_DESCSPA
	STR0426																	, ; //X3_DESCENG
	'@1'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB5'																	, ; //X3_ARQUIVO
	'C9'																	, ; //X3_ORDEM
	'B5_ECDTEX'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0360																	, ; //X3_TITULO			//'Dt Exportac'
	STR0360																	, ; //X3_TITSPA
	STR0360																	, ; //X3_TITENG
	STR0362																	, ; //X3_DESCRIC		//'Data da Exportacao Interm'
	STR0362																	, ; //X3_DESCSPA
	STR0362																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB5'																	, ; //X3_ARQUIVO
	'D0'																	, ; //X3_ORDEM
	'B5_ECSEQ'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0427																	, ; //X3_TITULO			//'Seq Export'
	STR0427																	, ; //X3_TITSPA
	STR0427																	, ; //X3_TITENG
	STR0428																	, ; //X3_DESCRIC		//'Seq Export Intermediaria'
	STR0428																	, ; //X3_DESCSPA
	STR0428																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB5'																	, ; //X3_ARQUIVO
	'D1'																	, ; //X3_ORDEM
	'B5_ECFLAG'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0074																	, ; //X3_TITULO					//'E-Commerce'
	STR0074																	, ; //X3_TITSPA
	STR0074																	, ; //X3_TITENG
	STR0075																	, ; //X3_DESCRIC						//'E-Commerce  Status'
	STR0075																	, ; //X3_DESCSPA
	STR0075																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0084																	, ; //X3_CBOX		//'1=Ativo;2=Inativo'
	STR0084																	, ; //X3_CBOXSPA	//'1=Ativo;2=Inativo'
	STR0084																	, ; //X3_CBOXENG	//'1=Ativo;2=Inativo'
	''																		, ; //X3_PICTVAR
	'SuperGetMV("MV_LJECOMM",,.F.)'											, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'8'																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela SC5
//
aAdd( aSX3, { ;
	'SC5'																	, ; //X3_ARQUIVO
	'A0'																	, ; //X3_ORDEM
	'C5_ECSEDEX'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	13																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0429																	, ; //X3_TITULO         //'Sedex EC'
	STR0429																	, ; //X3_TITSPA
	STR0429																	, ; //X3_TITENG
	STR0430																	, ; //X3_DESCRIC  		//'Sedex E-Commerce'
	STR0430																	, ; //X3_DESCSPA
	STR0430																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC5'																	, ; //X3_ARQUIVO
	'A1'																	, ; //X3_ORDEM
	'C5_ECPRESN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0431																	, ; //X3_TITULO         //'Ped.Presente'
	STR0431																	, ; //X3_TITSPA
	STR0431																	, ; //X3_TITENG
	STR0432																	, ; //X3_DESCRIC  		//'Pedido Presente'
	STR0432																	, ; //X3_DESCSPA
	STR0432																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC5'																	, ; //X3_ARQUIVO
	'A2'																	, ; //X3_ORDEM
	'C5_ECVINCU'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0433																	, ; //X3_TITULO         //'Ped Vinculad'
	STR0433																	, ; //X3_TITSPA
	STR0433																	, ; //X3_TITENG
	STR0434																	, ; //X3_DESCRIC		//'Pedido Vinculado'
	STR0434																	, ; //X3_DESCSPA
	STR0434																	, ; //X3_DESCENG
	'@X'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		} ) //X3_PYME

//
// Tabela SF2
//
aAdd( aSX3, { ;
	'SF2'																	, ; //X3_ARQUIVO
	'H0'																	, ; //X3_ORDEM
	'F2_ECVINC1'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0435																	, ; //X3_TITULO			//'NF.Vincula'
	STR0435																	, ; //X3_TITSPA
	STR0435																	, ; //X3_TITENG
	STR0436																	, ; //X3_DESCRIC		//'Nota Fiscal Vinculada'
	STR0436																	, ; //X3_DESCSPA
	STR0436																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SF2'																	, ; //X3_ARQUIVO
	'H1'																	, ; //X3_ORDEM
	'F2_ECVINC2'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0437																	, ; //X3_TITULO         //'Serie Vinc'
	STR0437																	, ; //X3_TITSPA
	STR0437																	, ; //X3_TITENG
	STR0438																	, ; //X3_DESCRIC		//'Serie NF Vinculada'
	STR0438																	, ; //X3_DESCSPA
	STR0438																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela SL1
//
aAdd( aSX3, { ;
	'SL1'																	, ; //X3_ARQUIVO
	'E8'																	, ; //X3_ORDEM
	'L1_PEDPRS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0431																	, ; //X3_TITULO			//'Ped.Presente'
	STR0431																	, ; //X3_TITSPA
	STR0431																	, ; //X3_TITENG
	STR0432																	, ; //X3_DESCRIC
	STR0432																	, ; //X3_DESCSPA
	STR0432																	, ; //X3_DESCENG				//'Pedido Presente'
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SL1'																	, ; //X3_ARQUIVO
	'E9'																	, ; //X3_ORDEM
	'L1_ECFLAG'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0074																	, ; //X3_TITULO			//'E-Commerce'
	STR0074																	, ; //X3_TITSPA
	STR0074    																, ; //X3_TITENG
	STR0142																	, ; //X3_DESCRIC		//'Status e-Commerce'
	STR0142																	, ; //X3_DESCSPA
	STR0142																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0140					 												, ; //X3_CBOX     	//'1=Ativo'
	STR0140																	, ; //X3_CBOXSPA	//'1=Ativo'
	STR0140																	, ; //X3_CBOXENG	//'1=Ativo'
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
 
//
// Campos Tabela SL1
//

aAdd( aSX3, { ;
	'SL1'																	, ; //X3_ARQUIVO
	'EA'																	, ; //X3_ORDEM
	'L1_ECPEDC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0523																	, ; //X3_TITULO			//'E-Commerce'
	STR0523																	, ; //X3_TITSPA
	STR0523   																, ; //X3_TITENG
	STR0524																	, ; //X3_DESCRIC		//'Status e-Commerce'
	STR0524																	, ; //X3_DESCSPA
	STR0524																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) 					, ; //X3_USADO
	'Posicione("MF5",1,xFilial("MF5")+"SL1"+xFilial("SL1")+M->L1_NUM, "MF5_ECPEDC")', ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''					 												, ; //X3_CBOX     	//'1=Ativo'
	''																	, ; //X3_CBOXSPA	//'1=Ativo'
	''																	, ; //X3_CBOXENG	//'1=Ativo'
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	'Posicione("MF5",1,xFilial("MF5")+"SL1"+SL1->(L1_FILIAL+L1_NUM), "MF5_ECPEDC")'																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

/*aAdd( aSX3, { ;
	 'SL1'																	 ; //X3_ARQUIVO
	 'EA'																	, ; //X3_ORDEM
	 'L1_ECPEDC'															, ; //X3_CAMPO
	 'C'																	,  ; //X3_TIPO
	 30																	    , ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	 STR0523   															    ,; //X3_TITULO 'PedCli ECom'
	 STR0523														      	,  ; //X3_TITSPA 'PedCli ECom'
	 STR0523														     	,  ; //X3_TITENG 'PedCli ECom'
	 STR0524											                    ,  ; //X3_DESCRIC "Pedido Cliente ECommerce"
	 STR0524											                    ,  ; //X3_DESCSPA "Pedido Cliente ECommerce"
	 STR0524										                    	, ; //X3_DESCENG "Pedido Cliente ECommerce"
	 ''																    	,  ; //X3_PICTURE
	 ''																	    ,  ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) 				    ,  ; //X3_USADO
	 'Posicione("MF5",1,xFilial("MF5")+"SL1"+xFilial("SL1")+M->L1_NUM, "MF5_ECPEDC")',;	  //															
   	 ''																	    , ; //X3_F3
	 0																		, ; //X3_NIVEL
	 Chr(254) + Chr(192)												   	, ; //X3_RESERV
	''																	    ,  ; //X3_CHECK
 	 ''																	    ,  ; //X3_TRIGGER
 	 'S'																	,  ; //X3_PROPRI
	 'S'																	,  ; //X3_BROWSE
	 'V'																	,  ; //X3_VISUAL
	 'V'																	,  ; //X3_CONTEXT
	 ''																      	,  ; //X3_OBRIGAT
	 ''																	    , ; //X3_VLDUSER
	 ''																	    ,  ; //X3_CBOX
	 ''																	    ,  ; //X3_CBOXSPA
	 ''																	    ,  ; //X3_CBOXENG
	 ''																	    , ; //X3_PICTVAR
	 ''																	    , ; //X3_WHEN
	 'Posicione("MF5",1,xFilial("MF5")+"SL1"+SL1->(L1_FILIAL+L1_NUM), "MF5_ECPEDC")',  ; //X3_INIBRW
	 ''																	    , ; //X3_GRPSXG
	 ''																	   , ; //X3_FOLDER
	 ''																     	}) //X3_PYME
*/


//
// Tabela SL2
//
aAdd( aSX3, { ;
	'SL2'																	, ; //X3_ARQUIVO
	'A3'																	, ; //X3_ORDEM
	'L2_ECPRESN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0439																	, ; //X3_TITULO             //'Presente SN'
	STR0439																	, ; //X3_TITSPA
	STR0439																	, ; //X3_TITENG
	STR0440																	, ; //X3_DESCRIC  			//'Presente SN ecommerce'
	STR0440																	, ; //X3_DESCSPA
	STR0440																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0180																	, ; //X3_CBOX				'1=Sim;2=Nao'
	STR0180																	, ; //X3_CBOXSPA
	STR0180																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SL2'																	, ; //X3_ARQUIVO
	'A4'																	, ; //X3_ORDEM
	'L2_ECSEDEX'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	13																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0429																	, ; //X3_TITULO				//'Sedex EC'
	STR0429																	, ; //X3_TITSPA
	STR0429																	, ; //X3_TITENG
	STR0430																	, ; //X3_DESCRIC      		//'Sedex E-Commerce'
	STR0430																	, ; //X3_DESCSPA
	STR0430																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SL2'																	, ; //X3_ARQUIVO
	'A5'																	, ; //X3_ORDEM
	'L2_PEDPRS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0431																	, ; //X3_TITULO				//'Ped.Presente'
	STR0431																	, ; //X3_TITSPA
	STR0431																	, ; //X3_TITENG
	STR0432																	, ; //X3_DESCRIC				//'Pedido Presente'
	STR0432																	, ; //X3_DESCSPA
	STR0432																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SL2'																	, ; //X3_ARQUIVO
	'A6'																	, ; //X3_ORDEM
	'L2_ECMSGPR'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0441																	, ; //X3_TITULO   		//'Msg Presente'
	STR0441																	, ; //X3_TITSPA
	STR0441																	, ; //X3_TITENG
	STR0442																	, ; //X3_DESCRIC		//'Msg Presente eCommerce'
	STR0442																	, ; //X3_DESCSPA
	STR0442																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		} ) //X3_PYME

//
// Tabela SLQ
//
aAdd( aSX3, { ;
	'SLQ'																	, ; //X3_ARQUIVO
	'D3'																	, ; //X3_ORDEM
	'LQ_PEDPRS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0431																	, ; //X3_TITULO			//'Ped.Presente'
	STR0431																	, ; //X3_TITSPA
	STR0431																	, ; //X3_TITENG
	STR0432																	, ; //X3_DESCRIC		//'Pedido Presente'
	STR0432																	, ; //X3_DESCSPA
	STR0432																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SLQ'																	, ; //X3_ARQUIVO
	'D4'																	, ; //X3_ORDEM
	'LQ_ECFLAG'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0074																	, ; //X3_TITULO         //'E-Commerce'
	STR0074																	, ; //X3_TITSPA
	STR0074																	, ; //X3_TITENG
	STR0142																	, ; //X3_DESCRIC		//'Status e-Commerce'
	STR0142																	, ; //X3_DESCSPA
	STR0142																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0140																	, ; //X3_CBOX			//'1=Ativo'
	STR0140																	, ; //X3_CBOXSPA		//'1=Ativo'
	STR0140																	, ; //X3_CBOXENG  		//'1=Ativo'
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela SLR
//
aAdd( aSX3, { ;
	'SLR'																	, ; //X3_ARQUIVO
	'A2'																	, ; //X3_ORDEM
	'LR_ECPRESN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0439																	, ; //X3_TITULO			//'Presente SN'
	STR0439																	, ; //X3_TITSPA
	STR0439																	, ; //X3_TITENG
	STR0440																	, ; //X3_DESCRIC		//'Presente SN ecommerce'
	STR0440																	, ; //X3_DESCSPA
	STR0440																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SLR'																	, ; //X3_ARQUIVO
	'A3'																	, ; //X3_ORDEM
	'LR_ECSEDEX'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	13																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0429																	, ; //X3_TITULO			//'Sedex EC'
	STR0429																	, ; //X3_TITSPA
	STR0429																	, ; //X3_TITENG
	STR0430																	, ; //X3_DESCRIC        //'Sedex E-Commerce'
	STR0430																	, ; //X3_DESCSPA
	STR0430																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SLR'																	, ; //X3_ARQUIVO
	'A4'																	, ; //X3_ORDEM
	'LR_PEDPRS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0431																	, ; //X3_TITULO			//'Ped.Presente'
	STR0431																	, ; //X3_TITSPA
	STR0431																	, ; //X3_TITENG
	STR0432																	, ; //X3_DESCRIC				//'Pedido Presente'
	STR0432																	, ; //X3_DESCSPA
	STR0432																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SLR'																	, ; //X3_ARQUIVO
	'A5'																	, ; //X3_ORDEM
	'LR_ECMSGPR'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0441																	, ; //X3_TITULO			//'Msg Presente'
	STR0441																	, ; //X3_TITSPA
	STR0441																	, ; //X3_TITENG
	STR0442																	, ; //X3_DESCRIC		//'Msg Presente eCommerce'
	STR0442																	, ; //X3_DESCSPA
	STR0442																	, ; //X3_DESCENG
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
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	''																		} ) //X3_PYME





//
// Atualizando dicionário
//

nPosArq := aScan( aEstrut, { |x| AllTrim( x ) == "X3_ARQUIVO" } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x ) == "X3_ORDEM"   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x ) == "X3_CAMPO"   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x ) == "X3_TAMANHO" } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x ) == "X3_GRPSXG"  } ) 
nPosVld := aScan( aEstrut, { |x| AllTrim( x ) == "X3_VALID"  } )
nPosFolder := aScan( aEstrut, { |x| AllTrim( x ) == "X3_FOLDER"  } ) 

aSort( aSX3,,, { |x,y| x[nPosArq]+x[nPosOrd]+x[nPosCpo] < y[nPosArq]+y[nPosOrd]+y[nPosCpo] } )

oProcess:SetRegua2( Len( aSX3 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 )
cAliasAtu := ""

For nI := 1 To Len( aSX3 )

	If !Empty( aSX3[nI][nPosSXG] )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX3[nI][nPosSXG] ) )
			If aSX3[nI][nPosTam] <> SXG->XG_SIZE
				aSX3[nI][nPosTam] := SXG->XG_SIZE
				cTexto += STR0076 + aSX3[nI][nPosCpo] + STR0077 //"O tamanho do campo "###" nao atualizado e foi mantido em ["
				cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF
				cTexto += STR0078 + SX3->X3_GRPSXG + "]" + CRLF + CRLF //"   por pertencer ao grupo de campos ["
			EndIf
		EndIf
	EndIf

	
	//Verifica se o campo faz parte de um folder a ajusta a sequencia
	If !Empty( aSX3[nI][nPosFolder] )
		nPosSXA := aScan(aSXA, {|a| a[1] == aSX3[nI][nPosArq] .AND. a[7] == aSX3[nI][nPosFolder]})
		If nPosSXA > 0
			aSX3[nI][nPosFolder] := aSXA[nPosSXA][2]
		EndIf 
	EndIf
	
	SX3->( dbSetOrder( 2 ) )

	If !( aSX3[nI][nPosArq] $ cAlias )
		cAlias += aSX3[nI][nPosArq] + "/"
		aAdd( aArqUpd, aSX3[nI][nPosArq] )
	EndIf

	If !SX3->( dbSeek( PadR( aSX3[nI][nPosCpo], nTamSeek ) ) )

		cSeqAtu   := "00"
		cAliasAtu := aSX3[nI][nPosArq]

		SX3->(dbSetOrder( 1 ))
		SX3->( dbSeek( cAliasAtu + "ZZ", .T. ) )
		SX3->(dbSkip( -1 ))

		If ( RTrim(SX3->X3_ARQUIVO) == RTrim(cAliasAtu) )
			cSeqAtu := SX3->X3_ORDEM
		EndIf


		cSeqAtu := Soma1(cSeqAtu)
		
		aSX3[nI][nPosOrd] := cSeqAtu

		RecLock( "SX3", .T. )
		For nJ := 1 To Len( aSX3[nI] )
		
				FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )

		
		Next nJ

		dbCommit()
		MsUnLock()

		cTexto += STR0079 + aSX3[nI][nPosCpo] + CRLF //"Criado o campo "
		
	ElseIf SX3->(Found()) .AND. RTrim(SX3->X3_CAMPO) == "A4_ECSERVI" .AND. !Empty(SX3->X3_VALID)
		RecLock( "SX3", .F. )
		SX3->X3_VALID := 'If(!Empty(M->A4_ECSERVI), (M->A4_ECSERVI:=StrZero(Val(M->A4_ECSERVI),TamSx3("A4_ECSERVI")[1]),.T.), .T.)'
		SX3->(dbCommit())
		SX3->(MsUnLock())
	EndIf
       

	oProcess:IncRegua2( STR0083 ) //"Atualizando Campos de Tabelas (SX3)..."

Next nI

cTexto += CRLF + STR0050 + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSX3 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ LJ114SIXAtu º Autor ³ TOTVS Protheus  º Data ³  07/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ LJ114SIXAtu- Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ114SIXAtu( cTexto , aSIX )
Local aEstrut   := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0

Default cTexto 	:= ""
Default aSIX	:= {}

cTexto  += STR0043 + " SIX" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }

//
// Tabela MDY
//
aAdd( aSIX, { ;
	'MDY'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MDY_FILIAL+MDY_ECFLAG+MDY_ECTARF+MDY_ECSEQ'							, ; //CHAVE
	STR0144																	, ; //DESCRICAO			//'Status+Tarefa+Cod.Servico'
	STR0144																	, ; //DESCSPA			//'Status+Tarefa+Cod.Servico'
	STR0144																	, ; //DESCENG           //'Status+Tarefa+Cod.Servico'
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MDY'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'MDY_FILIAL+MDY_ECFLAG+MDY_ECWS+MDY_ECMETO'								, ; //CHAVE
	STR0145																	, ; //DESCRICAO			//'Status+Nome+Metodo'
	STR0145																	, ; //DESCSPA
	STR0145																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela MEL
//
aAdd( aSIX, { ;
	'MEL'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MEL_FILIAL+MEL_ECWS+MEL_ECMETO+MEL_ECFLAG+MEL_ECSEQ'					, ; //CHAVE
	STR0146																	, ; //DESCRICAO			//'Nome+Metodo+Status+Numero Seq'
	STR0146																	, ; //DESCSPA
	STR0146																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela MEY
//
aAdd( aSIX, { ;
	'MEY'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MEY_FILIAL+MEY_ECSEQ'													, ; //CHAVE
	STR0147																	, ; //DESCRICAO			//'Cod.Seq'
	STR0147																	, ; //DESCSPA
	STR0147																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MEY'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'MEY_FILIAL+MEY_ECFLAG+MEY_ECNVL+MEY_ECSEQ'								, ; //CHAVE
	STR0148																	, ; //DESCRICAO			//'Status+Nivel+Cod.Seq'
	STR0148																	, ; //DESCSPA
	STR0148																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MEY'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'MEY_FILIAL+MEY_ECFLAG+MEY_ECWS+MEY_ECMETO+MEY_ECALIA+MEY_ECIND+MEY_ECVCHV'	, ; //CHAVE
	STR0149																	, ; //DESCRICAO			//'Status+Nome+Metodo+Nome Alias+Numero Ind+Cod Chave'
	STR0149																	, ; //DESCSPA
	STR0149																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MEY'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'MEY_FILIAL+MEY_ECFLAG+MEY_ECWS+MEY_ECMETO+MEY_ECCCHV'					, ; //CHAVE
	STR0150																	, ; //DESCRICAO			//'Status+Nome+Metodo+Chave'
	STR0150																	, ; //DESCSPA
	STR0150																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela MEZ
//
aAdd( aSIX, { ;
	'MEZ'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MEZ_FILIAL+MEZ_ECFLAG+MEZ_ECSEQ'										, ; //CHAVE
	STR0151																	, ; //DESCRICAO		//'Status+Numero Seq'
	STR0151																	, ; //DESCSPA
	STR0151																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MEZ'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'MEZ_FILIAL+MEZ_ECFLAG+MEZ_ECWS+MEZ_ECMETO+MEZ_ECREFE'					, ; //CHAVE
	STR0152																	, ; //DESCRICAO			//'Status+Nome+Metodo+Referencia'
	STR0152																	, ; //DESCSPA
	STR0152																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MEZ'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'MEZ_FILIAL+MEZ_ECSEQ'													, ; //CHAVE
	STR0153																	, ; //DESCRICAO			//'Numero Seq'
	STR0153																	, ; //DESCSPA
	STR0153																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MEZ'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'MEZ_FILIAL+MEZ_ECWS+MEZ_ECMETO+MEZ_ECREFE'								, ; //CHAVE
	STR0154																	, ; //DESCRICAO			//'Nome+Metodo+Referencia'
	STR0154																	, ; //DESCSPA
	STR0154																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela MF1
//
aAdd( aSIX, { ;
	'MF1'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MF1_FILIAL+MF1_ECFLAG+MF1_ECTARF+MF1_ECSEQ'							, ; //CHAVE
	STR0155																	, ; //DESCRICAO		//'Status+Tarefa+Cod.Service'
	STR0155																	, ; //DESCSPA
	STR0155																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MF1'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'MF1_FILIAL+MF1_ECFLAG+MF1_ECWS+MF1_ECORD'								, ; //CHAVE
	STR0156																	, ; //DESCRICAO		//'Status+Nome+Ordem'
	STR0156																	, ; //DESCSPA
	STR0156																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela MF2
//
aAdd( aSIX, { ;
	'MF2'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MF2_FILIAL+MF2_ECWS+MF2_ECMETO+MF2_ECFLAG+MF2_ECSEQ'					, ; //CHAVE
	STR0157																	, ; //DESCRICAO		//'Nome+Metodo+Status+Numero Seq'
	STR0157																	, ; //DESCSPA
	STR0157																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	'MF2_1'																	, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela MF3
//
aAdd( aSIX, { ;
	'MF3'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MF3_FILIAL+MF3_ECSEQ'													, ; //CHAVE
	STR0158																	, ; //DESCRICAO			//'Numero Seq'
	STR0158																	, ; //DESCSPA
	STR0158																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	'MF3_1'																	, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MF3'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'MF3_FILIAL+MF3_ECFLAG+MF3_ECSEQ'										, ; //CHAVE
	STR0159																	, ; //DESCRICAO			//'Status Int+Numero Seq'
	STR0159																	, ; //DESCSPA
	STR0159																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MF3'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'MF3_FILIAL+MF3_ECWS+MF3_ECORD+MF3_ECALIA+MF3_ECIND+MF3_ECVCHV'			, ; //CHAVE
	STR0160																	, ; //DESCRICAO			//'Nome+Ordem+Alias+Indice+Chave'
	STR0160																	, ; //DESCSPA
	STR0160																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela MF4
//
aAdd( aSIX, { ;
	'MF4'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MF4_FILIAL+MF4_ECFLAG+MF4_ECSEQ'										, ; //CHAVE
	STR0161																	, ; //DESCRICAO			//'Status+Codigo WS'
	STR0161																	, ; //DESCSPA
	STR0161																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MF4'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'MF4_FILIAL+MF4_ECFLAG+MF4_ECWS+MF4_ECORD+MF4_ECCHAV'					, ; //CHAVE
	STR0162																	, ; //DESCRICAO			//'Status WS+Nome WS+Ordem + Chave'
	STR0162																	, ; //DESCSPA
	STR0162																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MF4'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'MF4_FILIAL+MF4_ECSEQ'													, ; //CHAVE
	STR0163																	, ; //DESCRICAO			//'Codigo do WS'
	STR0163																	, ; //DESCSPA
	STR0163																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MF4'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'MF4_FILIAL+MF4_ECWS+MF4_ECORD+MF4_ECCHAV'								, ; //CHAVE
	STR0164																	, ; //DESCRICAO			//'Nome WS+ Ordem + Chave'
	STR0164																	, ; //DESCSPA
	STR0164																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MF4'																	, ; //INDICE
	'5'																		, ; //ORDEM
	'MF4_FILIAL+MF4_ECFLAG+MF4_ECWS+MF4_ECMETO+MF4_ECCHAV'					, ; //CHAVE
	STR0165																	, ; //DESCRICAO			//'Status WS + Nome WS + Metodo + Chave'
	STR0165																	, ; //DESCSPA
	STR0165																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela MF5
//
aAdd( aSIX, { ;
	'MF5'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MF5_FILIAL+MF5_ECALIA+MF5_ECVCHV'										, ; //CHAVE
	STR0166																	, ; //DESCRICAO			//'Nome Alias+Cod Chave'
	STR0166																	, ; //DESCSPA
	STR0166																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela MF6
//
aAdd( aSIX, { ;
	'MF6'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MF6_FILIAL+MF6_CEPDE+MF6_CEPATE'										, ; //CHAVE
	STR0167																	, ; //DESCRICAO		//'Cep de+Cep ate'
	STR0167																	, ; //DESCSPA
	STR0167																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MF6'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'MF6_FILIAL+MF6_CEPATE'													, ; //CHAVE
	STR0168																	, ; //DESCRICAO		//'Cep ate'
	STR0168																	, ; //DESCSPA
	STR0168																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela MF9
//
aAdd( aSIX, { ;
	'MF9'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MF9_FILIAL+MF9_ECCODI'													, ; //CHAVE
	STR0169																	, ; //DESCRICAO		//'Codigo'
	STR0169																	, ; //DESCSPA
	STR0169																	, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MF9'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'MF9_FILIAL+MF9_ECNOME'													, ; //CHAVE
	STR0170																	, ; //DESCRICAO			//'Nome'
	STR0170																	, ; //DESCSPA
	STR0170																	, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela MFA
//
aAdd( aSIX, { ;
	'MFA'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MFA_FILIAL+MFA_ECFILT+MFA_ECITEM'										, ; //CHAVE
	STR0171																	, ; //DESCRICAO		//'Tipo Filtro+Sequencial'
	STR0171																	, ; //DESCSPA
	STR0171																	, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MFA'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'MFA_FILIAL+MFA_ECFILT+MFA_ECDESC'										, ; //CHAVE
	STR0172																 	, ; //DESCRICAO			//'Tipo Filtro+Descricao'
	STR0172																	, ; //DESCSPA
	STR0172																	, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela MFB
//
aAdd( aSIX, { ;
	'MFB'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MFB_FILIAL+MFB_ECCATE+MFB_ECFILT'										, ; //CHAVE
	STR0173																	, ; //DESCRICAO			//'Categoria+Tipo Filtro'
	STR0173																	, ; //DESCSPA
	STR0173																	, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MFB'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'MFB_FILIAL+MFB_ECFILT+MFB_ECCATE'										, ; //CHAVE
	STR0174																	, ; //DESCRICAO			//'Tipo Filtro+Categoria'
	STR0174																	, ; //DESCSPA
	STR0174																	, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela MFC
//
aAdd( aSIX, { ;
	'MFC'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MFC_FILIAL+MFC_ECCATE+MFC_ECPROD+MFC_ECFILT+MFC_ECCONT'				, ; //CHAVE
	STR0175																	, ; //DESCRICAO			//'Categoria+Produto+Tipo Filtro+Conteudo'
	STR0175																	, ; //DESCSPA
	STR0175																	, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela SA4
//
aAdd( aSIX, { ;
	'SA4'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'A4_FILIAL+A4_ECSERVI'													, ; //CHAVE
	STR0176																	, ; //DESCRICAO			//'Cod. e-Comme'
	STR0176																	, ; //DESCSPA
	STR0176																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( "SIX" )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		RecLock( "SIX", .T. )
		lDelInd := .F.
		cTexto += STR0091 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF //"Índice criado "
	Else
		lAlt := .F.
		RecLock( "SIX", .F. )
	EndIf

	If !(StrTran( Upper( AllTrim( CHAVE )       ), " ", "") == ;
	    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" ) ) .OR. ;
	    AllTrim( SHOWPESQ ) <>  aAdd( aArqUpd, aSIX[nI][10] )

		If lAlt
			If !(StrTran( Upper( AllTrim( CHAVE )       ), " ", "") == ;
	    		 StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" ) ) 
				lDelInd := .T. // Se for alteracao precisa apagar o indice do banco
				aAdd( aArqUpd, aSIX[nI][1] )
			EndIf
			cTexto += STR0092 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF //"Índice alterado "
		EndIf

		For nJ := 1 To Len( aSIX[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
			EndIf
		Next nJ

		If lDelInd
			TcInternal( 60, RetSqlName( aSIX[nI][1] ) + "|" + RetSqlName( aSIX[nI][1] ) + aSIX[nI][2] ) // Exclui sem precisar baixar o TOP
		EndIf
		
	EndIf

	dbCommit()
	MsUnLock()

	oProcess:IncRegua2( STR0093 ) //"Atualizando índices..."

Next nI

cTexto += CRLF + STR0050 + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSIX )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ LJ114SX6Atu º Autor ³ TOTVS Protheus  º Data ³  07/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX6 - Parâmetros    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ LJ114SX6Atu   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS     ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ114SX6Atu( cTexto , aSX6)
Local aEstrut   := {}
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

Default cTexto 	:= ""
Default aSX6	:= {}

cTexto  += STR0043 + " SX6" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "X6_FIL"    , "X6_VAR"  , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , "X6_DSCSPA1",;
             "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI" , "X6_PYME" }

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECOM1'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0447																	, ; //X6_DESCRIC			//'Codigo da Loja para a reserva do estoque do Orcame'
	STR0447																	, ; //X6_DSCSPA
	STR0447																	, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'000001'																, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECOM2'															, ; //X6_VAR
	'N'																		, ; //X6_TIPO
	STR0448																	, ; //X6_DESCRIC			//'Numero de dias para validade do Orcamento do'
	STR0448																	, ; //X6_DSCSPA
	STR0448																	, ; //X6_DSCENG
	STR0449																	, ; //X6_DESC1			//'Boleto (FI).'
	STR0449																	, ; //X6_DSCSPA1
	STR0449																	, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'5'																		, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECOM3'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0450																	, ; //X6_DESCRIC		//'Tipo do Titulo. Exemplo: DP => Para DUPLICATAS'
	STR0450																	, ; //X6_DSCSPA
	STR0450																	, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	STR0451																	, ; //X6_CONTEUD				//'DP'
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECOM4'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0452																	, ; //X6_DESCRIC			//'Natureza do Titulo'
	STR0452																	, ; //X6_DSCSPA
	STR0452																	, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	STR0453																	, ; //X6_CONTEUD    	//'OUTROS'
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECOM5'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0454																	, ; //X6_DESCRIC		//'Prefixo do Titulo. Configurar com o valor EC0'
	STR0454																	, ; //X6_DSCSPA
	STR0454																	, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'EC0'																	, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECOM6'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0455																	, ; //X6_DESCRIC		//'Cod. Condicao de Pagto FI (Boleto)'
	STR0455																	, ; //X6_DSCSPA
	STR0455																	, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'010'																	, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECOM7'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0456																	, ; //X6_DESCRIC			//'Cod. Condicao de Pagto CC'
	STR0456																	, ; //X6_DSCSPA
	STR0456																	, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'020'																	, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECOM8'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0457																	, ; //X6_DESCRIC		//'Cod. Condicao de Pagto CD'
	STR0457																	, ; //X6_DSCSPA
	STR0457																	, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'030'																	, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECOM9'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0458																	, ; //X6_DESCRIC		//'Tipo Frete (C/F) - CIF ou FOB'
	STR0458																	, ; //X6_DSCSPA
	STR0458																		, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'C'																		, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECOMA'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0459 																, ; //X6_DESCRIC		//'Vendedor'
	STR0459																	, ; //X6_DSCSPA
	STR0459																	, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'000001'																, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECOMB'															, ; //X6_VAR
	'N'																		, ; //X6_TIPO
	STR0460																	, ; //X6_DESCRIC		//'Numero de dias para validade do Orcamento do Carta'
	STR0460																	, ; //X6_DSCSPA
	STR0460																	, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'3'																		, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECOMC'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0461																	, ; //X6_DESCRIC //'Codigo TES E-commerce Ped.Venda Presente'
	STR0461																	, ; //X6_DSCSPA
	STR0461																	, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'502'																	, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECOMD'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0462																	, ; //X6_DESCRIC			//'Codigo da Formula a ser executada na NF de Pedido'
	STR0462																	, ; //X6_DSCSPA
	STR0462																	, ; //X6_DSCENG
	STR0463																	, ; //X6_DESC1				//'Presente.'
	STR0463																	, ; //X6_DSCSPA1
	STR0463																	, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'001'																	, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECOME'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0525																	, ; //X6_DESCRIC			//"TES para Pedido de Venda e-commerce"
	STR0525																	, ; //X6_DSCSPA
	STR0523																	, ; //X6_DSCENG
	""																	, ; //X6_DESC1				//
	""																	, ; //X6_DSCSPA1
	""																	, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'501'																	, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECOMF'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0464																	, ; //X6_DESCRIC	//'Determina se ira agregar a filial ao codigo do'
	STR0464																	, ; //X6_DSCSPA
	STR0464																	, ; //X6_DSCENG
	STR0465																	, ; //X6_DESC1		//'Fornecedor e ao Codigo do Cliente, 1=Agregar'
	STR0465																	, ; //X6_DSCSPA1
	STR0465																	, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'1'																		, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECOMM'															, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	STR0466																	, ; //X6_DESCRIC	//'Identifica que o sistema utiliza eCommerce'
	STR0466																	, ; //X6_DSCSPA
	STR0466																	, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'.F.'																	, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECOMN'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0467																	, ; //X6_DESCRIC		//'Nome do Usuario do eCommerce. Configurar com o val'
	STR0467																	, ; //X6_DSCSPA
	STR0467																	, ; //X6_DSCENG
	STR0468																	, ; //X6_DESC1		//'or ECOMMERCE'
	STR0468																	, ; //X6_DSCSPA1
	STR0468																	, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'ECOMMERCE'																, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECOMP'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0469																	, ; //X6_DESCRIC  //'Produto embalagem para presente'
	STR0469																	, ; //X6_DSCSPA
	STR0469																	, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'1'																		, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECOMT'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0470																	, ; //X6_DESCRIC		//'Tabela de preco padrao do eCommerce. Padrao 1.'
	STR0470																	, ; //X6_DSCSPA
	STR0470																	, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'1'																		, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECOMU'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0471																	, ; //X6_DESCRIC		//'UserID do Usuario do eCommerce'
	STR0471																	, ; //X6_DSCSPA
	STR0471																	, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'000003'																, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECOMY'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0520																	, ; //X6_DESCRIC		//"Status para confirmação de pagamento do boleto
	STR0520																	, ; //X6_DSCSPA "Status para confirmação de pagamento do boleto
	STR0520																	, ; //X6_DSCENG"Status para confirmação de pagamento do boleto 
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'7'																		, ; //X6_CONTEUD
	'7'																		, ; //X6_CONTSPA
	'7'																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECOMZ'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0473																	, ; //X6_DESCRIC		//'Utiliza ou nao Multiloja. ("1"==Multiloja).'
	STR0473																	, ; //X6_DSCSPA
	STR0473																	, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'1'																		, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME


aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECOMZ'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0473																	, ; //X6_DESCRIC		//'Utiliza ou nao Multiloja. ("1"==Multiloja).'
	STR0473																	, ; //X6_DSCSPA
	STR0473																	, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'1'																		, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_RELDEST'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0474																	, ; //X6_DESCRIC		//'Endereco de e-mail de solicitacao de compras gerad'
	STR0474																	, ; //X6_DSCSPA
	STR0474																	, ; //X6_DSCENG
	STR0475																	, ; //X6_DESC1		//'a dos pedidos cujos produtos estao sem estoque.'
	STR0475																	, ; //X6_DSCSPA1
	STR0475																	, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	''																		, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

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
		cTexto += STR0094 + aSX6[nI][1] + aSX6[nI][2] + STR0095 + AllTrim( aSX6[nI][13] ) + "]"+ CRLF //"Foi incluído o parâmetro "###" Conteúdo ["
	Else
		lContinua := .F.
		lReclock  := .F.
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

	oProcess:IncRegua2( STR0098 ) //"Atualizando Arquivos (SX6)..."

Next nI

cTexto += CRLF + STR0050 + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSX6 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ LJ114SX7Atu º Autor ³ TOTVS Protheus  º Data ³  07/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ LJ114SX7Atu   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS     ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ114SX7Atu( cTexto ,aSX7 )
Local aEstrut   := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )

Default cTexto 	:= ""
Default aSX7	:= {}

cTexto  += STR0043 + " SX7" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }

//
// Campo MFB_CATEGO
//
aAdd( aSX7, { ;
	'MFB_ECCATE'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'ACU->ACU_DESC'															, ; //X7_REGRA
	'MFB_ECDSCA'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'ACU'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("ACU")+M->MFB_ECCATE'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo MFB_FILTRO
//
aAdd( aSX7, { ;
	'MFB_ECFILT'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'MF9->MF9_ECNOME'														, ; //X7_REGRA
	'MFB_ECNMFI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'MF9'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("MF9")+M->MFB_ECFILT'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX7 ) )

dbSelectArea( "SX7" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX7 )

	If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ) )

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			cTexto += STR0099 + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF //"Foi incluído o gatilho "
		EndIf

		RecLock( "SX7", .T. )
	Else

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			cTexto += STR0100 + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF //"Foi alterado o gatilho "
		EndIf

		RecLock( "SX7", .F. )
	EndIf

	For nJ := 1 To Len( aSX7[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSX7[nI][nJ] )
		EndIf
	Next nJ

	dbCommit()
	MsUnLock()

	oProcess:IncRegua2( STR0101 ) //"Atualizando Arquivos (SX7)..."

Next nI

cTexto += CRLF + STR0050 + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSX7 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ LJ114SXAAtu º Autor ³ TOTVS Protheus     º Data ³  07/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SXA - Pastas        ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ LJ114SXAAtu   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ114SXAAtu( cTexto, aSXA ) 
Local aEstrut   := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local cSeqAtu	:= "" //Soma atual
Local lInclui   := .T.

Default cTexto 	:= ""
Default aSXA 	:= {}

cTexto  += STR0043 + " SXA" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "XA_ALIAS",  "XA_ORDEM", "XA_DESCRIC", "XA_DESCSPA", "XA_DESCENG", "XA_PROPRI" }

//
// Tabela SB5
//
aAdd( aSXA, { ;
	'SB5'																	, ; //XA_ALIAS
	'8'																		, ; //XA_ORDEM
	STR0074																	, ; //XA_DESCRIC		//'E-Commerce'
	STR0074																	, ; //XA_DESCSPA		//'E-Commerce'
	STR0074																	, ; //XA_DESCENG		//'E-Commerce'
	'S'																		, ;//XA_PROPRI
	'8'} ) 

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSXA ) )

DbSelectArea( "SXA" )
DbSetOrder( 1 )

For nI := 1 To Len( aSXA )
	
	If SXA->( DbSeek( aSXA[nI][1] + aSXA[nI][2] )  .AND. !(Upper(AllTrim(XA_DESCRIC)) == Upper(AllTrim( aSXA[nI][3]))) )
    	
    	SXA->( DbSeek( aSXA[nI][1] + "1" ) )
    	
    	While SXA->( !Eof() .AND. RTrim(Field->XA_ALIAS) == aSXA[nI][1])
    		
    		If SXA->( Upper(AllTrim(XA_DESCRIC)) == Upper(AllTrim( aSXA[nI][3])))
    			cSeqAtu := SXA->XA_ORDEM
    			lInclui := .F.
    			Exit
    		Else
    			cSeqAtu := Soma1(SXA->XA_ORDEM)
    		EndIf
    		
    		SXA->(DbSkip())
    	
    	End
   Else
       cSeqAtu := aSXA[nI][2]  
       lInclui := !SXA->(Found())     
   EndIf 
    
	If lInclui
		aSXA[nI] [02] := cSeqAtu
		
		If !( aSXA[nI][1] $ cAlias )
			cAlias += aSXA[nI][1] + "/"
		EndIf
	
		RecLock( "SXA", .T. )
		For nJ := 1 To Len( aEstrut )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSXA[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
	
		cTexto += STR0102 + aSXA[nI][1] + "/" + aSXA[nI][2]  + CRLF //"Foi incluída a pasta "

	EndIf
	oProcess:IncRegua2( STR0103 ) //"Atualizando Arquivos (SXA)..."

	//EndIf

Next nI

cTexto += CRLF + STR0050 + " SXA" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSXA )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ LJ114SXBAtu º Autor ³ TOTVS Protheus  º Data ³  07/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SXB - Consultas Pad ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ LJ114SXBAtu   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS     ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ114SXBAtu( cTexto , aSXB )
Local aEstrut   := {}
Local cAlias    := ""
Local cMsg      := ""
Local nI        := 0
Local nJ        := 0

Default cTexto 	:= ""
Default aSXB 	:= {}

cTexto  += STR0043 + " SXB" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "XB_ALIAS",  "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , ;
             "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }

//
// Consulta ACUPAI
//
aAdd( aSXB, { ;
	'ACUPAI'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	STR0366																	, ; //XB_DESCRI		//'Categoria'
	STR0366																	, ; //XB_DESCSPA
	STR0366																	, ; //XB_DESCENG
	'ACU'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'ACUPAI'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0351																	, ; //XB_DESCRI		//'Codigo'
	STR0351																	, ; //XB_DESCSPA
	STR0351																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'ACUPAI'																, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0476																	, ; //XB_DESCRI		//'Cadastra Novo'
	STR0476																	, ; //XB_DESCSPA
	STR0476																	, ; //XB_DESCENG
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'ACUPAI'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0351																	, ; //XB_DESCRI		//'Codigo'
	STR0351																	, ; //XB_DESCSPA
	STR0351																	, ; //XB_DESCENG
	'ACU->ACU_COD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'ACUPAI'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0356																	, ; //XB_DESCRI		//'Descricao'
	STR0356																	, ; //XB_DESCSPA
	STR0356																	, ; //XB_DESCENG
	'ACU->ACU_DESC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'ACUPAI'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'ACU->ACU_COD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'ACUPAI'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'Empty(ACU_CODPAI)'													    } ) //XB_CONTEM

//
// Consulta MF9
//
aAdd( aSXB, { ;
	'MF9'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	STR0364																	, ; //XB_DESCRI		//'Tipo de Filtro'
	STR0364																	, ; //XB_DESCSPA
	STR0364																	, ; //XB_DESCENG
	'MF9'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MF9'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0351																	, ; //XB_DESCRI		//'Codigo'
	STR0351																	, ; //XB_DESCSPA
	STR0351																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MF9'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0476																	, ; //XB_DESCRI		//'Cadastra Novo'
	STR0476																	, ; //XB_DESCSPA
	STR0476																	, ; //XB_DESCENG
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MF9'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0351																	, ; //XB_DESCRI		//'Codigo'
	STR0351																	, ; //XB_DESCSPA
	STR0351																	, ; //XB_DESCENG
	'MF9->MF9_ECCODI'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MF9'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0356																	, ; //XB_DESCRI	//'Descricao'
	STR0356																	, ; //XB_DESCSPA
	STR0356																	, ; //XB_DESCENG
	'MF9->MF9_ECDESC'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MF9'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'MF9->MF9_ECCODI'														} ) //XB_CONTEM

//
// Consulta SB1PAI
//
aAdd( aSXB, { ;
	'SB1PAI'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	STR0369																	, ; //XB_DESCRI		//'Produto'
	STR0369																	, ; //XB_DESCSPA
	STR0369																	, ; //XB_DESCENG
	'SB1'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1PAI'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0351																	, ; //XB_DESCRI			//'Codigo'
	STR0351																	, ; //XB_DESCSPA
	STR0351																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1PAI'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	STR0477																	, ; //XB_DESCRI			//'Descrição'
	STR0477																	, ; //XB_DESCSPA
	STR0477																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1PAI'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	STR0478																	, ; //XB_DESCRI			//'Grupo'
	STR0478																	, ; //XB_DESCSPA
	STR0478																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1PAI'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0351																	, ; //XB_DESCRI			//'Código'
	STR0351																	, ; //XB_DESCSPA
	STR0351																	, ; //XB_DESCENG
	'B1_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1PAI'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0477																	, ; //XB_DESCRI		//'Descrição'
	STR0477																	, ; //XB_DESCSPA
	STR0477																	, ; //XB_DESCENG
	'B1_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1PAI'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	STR0351																	, ; //XB_DESCRI		//'Codigo'
	STR0351																	, ; //XB_DESCSPA
	STR0351																	, ; //XB_DESCENG
	'B1_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1PAI'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	STR0477																	, ; //XB_DESCRI		//'Descrição'	
	STR0477																	, ; //XB_DESCSPA
	STR0477																	, ; //XB_DESCENG
	'B1_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1PAI'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	STR0478																	, ; //XB_DESCRI		//'Grupo'
	STR0478																	, ; //XB_DESCSPA
	STR0478																	, ; //XB_DESCENG
	'B1_GRUPO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1PAI'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	STR0477																	, ; //XB_DESCRI		//'Descrição'
	STR0477																	, ; //XB_DESCSPA
	STR0477																	, ; //XB_DESCENG
	'B1_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1PAI'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SB1->B1_COD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1PAI'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'Empty(SB1->B1_PRODPAI) .Or. (SB1->B1_COD == SB1->B1_PRODPAI)'			} ) //XB_CONTEM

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
				cTexto += STR0104 + aSXB[nI][1] + CRLF //"Foi incluída a consulta padrão "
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
					cTexto += STR0109 + aSXB[nI][1] + CRLF //"Foi Alterada a consulta padrao "
				EndIf

			Next

		EndIf

	EndIf

	oProcess:IncRegua2( STR0110 ) //"Atualizando Consultas Padroes (SXB)..."

Next nI

cTexto += CRLF + STR0050 + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSXB )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ LJ114SX9Atu º Autor ³ TOTVS Protheus  º Data ³  22/04/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX9 - Relacionament ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ LJ114SX9Atu   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS     ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ114SX9Atu( cTexto , aSX9)
Local aEstrut   := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX9->X9_DOM )

Default cTexto 	:= ""
Default aSX9 	:= {}

cTexto  += STR0043 + " SX9" + CRLF + CRLF             //"Inicio da Atualizacao"

aEstrut := { "X9_DOM"   , "X9_IDENT"  , "X9_CDOM"   , "X9_EXPDOM", "X9_EXPCDOM" ,"X9_PROPRI", ;
             "X9_LIGDOM", "X9_LIGCDOM", "X9_CONDSQL", "X9_USEFIL", "X9_ENABLE" }

//
// Dominio ACU
//
	aAdd( aSX9, { ;
                'ACU'                                                      , ; //X9_DOM
                '001'                                                      , ; //X9_IDENT
                'MFB'                                                      , ; //X9_CDOM
                'ACU_COD'                                                  , ; //X9_EXPDOM
                'MFB_ECCATE'                                               , ; //X9_EXPCDOM
                'S'                                                        , ; //X9_PROPRI
                '1'                                                        , ; //X9_LIGDOM
                'N'                                                        , ; //X9_LIGCDOM
                ''                                                         , ; //X9_CONDSQL
                'S'                                                        , ; //X9_USEFIL
                'S'                                                        } ) //X9_ENABLE

//
// Dominio ACV
//
aAdd( aSX9, { ;
                'ACV'                                                      , ; //X9_DOM
                '001'                                                      , ; //X9_IDENT
                'MFC'                                                      , ; //X9_CDOM
                'ACV_CATEGO+ACV_CODPRO'                                    , ; //X9_EXPDOM
                'MFC_ECCATE+MFC_ECPROD'                                    , ; //X9_EXPCDOM
                'S'                                                        , ; //X9_PROPRI
                '1'                                                        , ; //X9_LIGDOM
                'N'                                                        , ; //X9_LIGCDOM
                ''                                                         , ; //X9_CONDSQL
                'S'                                                        , ; //X9_USEFIL
                'S'                                                        } ) //X9_ENABLE

//
// Dominio MF9
//
aAdd( aSX9, { ;
                'MF9'                                                      , ; //X9_DOM
                '001'                                                      , ; //X9_IDENT
                'MFA'                                                      , ; //X9_CDOM
                'MF9_ECCODI'                                               , ; //X9_EXPDOM
                'MFA_ECFILT'                                               , ; //X9_EXPCDOM
                'S'                                                        , ; //X9_PROPRI
                '1'                                                        , ; //X9_LIGDOM
                'N'                                                        , ; //X9_LIGCDOM
                ''                                                         , ; //X9_CONDSQL
                'S'                                                        , ; //X9_USEFIL
                'S'                                                        } ) //X9_ENABLE

aAdd( aSX9, { ;
                'MF9'                                                      , ; //X9_DOM
                '001'                                                      , ; //X9_IDENT
                'MFB'                                                      , ; //X9_CDOM
                'MF9_ECCODI'                                               , ; //X9_EXPDOM
                'MFB_ECFILT'                                               , ; //X9_EXPCDOM
                'S'                                                        , ; //X9_PROPRI
                '1'                                                        , ; //X9_LIGDOM
                'N'                                                        , ; //X9_LIGCDOM
                ''                                                         , ; //X9_CONDSQL
                'S'                                                        , ; //X9_USEFIL
                'S'                                                        } ) //X9_ENABLE

//
// Dominio MFA
//
aAdd( aSX9, { ;
                'MFA'                                                      , ; //X9_DOM
                '001'                                                      , ; //X9_IDENT
                'MFC'                                                      , ; //X9_CDOM
                'MFA_ECFILT+MFA_ECITEM'                                    , ; //X9_EXPDOM
                'MFC_ECFILT+ MFC_ECCONT'                                   , ; //X9_EXPCDOM
                'S'                                                        , ; //X9_PROPRI
                '1'                                                        , ; //X9_LIGDOM
                'N'                                                        , ; //X9_LIGCDOM
                ''                                                         , ; //X9_CONDSQL
                'S'                                                        , ; //X9_USEFIL
                'S'                                                        } ) //X9_ENABLE

//
// Dominio MFB
//
aAdd( aSX9, { ;
                'MFB'                                                      , ; //X9_DOM
                '001'                                                      , ; //X9_IDENT
                'MFC'                                                      , ; //X9_CDOM
                'MFB_ECCATE+MFB_ECFILT'                                    , ; //X9_EXPDOM
                'MFC_ECCATE+MFC_ECFILT'                                    , ; //X9_EXPCDOM
                'S'                                                        , ; //X9_PROPRI
                '1'                                                        , ; //X9_LIGDOM
                'N'                                                        , ; //X9_LIGCDOM
                ''                                                         , ; //X9_CONDSQL
                'S'                                                        , ; //X9_USEFIL
                'S'                                                        } ) //X9_ENABLE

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

		cTexto += STR0479 + aSX9[nI][1] + "/" + aSX9[nI][3] + CRLF		//"Foi incluído o relacionamento "

		oProcess:IncRegua2( STR0480 )		//"Atualizando Arquivos (SX9)..."

	EndIf

Next nI

cTexto += CRLF + STR0050 + " SX9" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSX9 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ LJ114SX5Atu º Autor ³ TOTVS Protheus  º Data ³  07/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX5 - Indices       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ LJ114SX5Atu   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS     ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ114SX5Atu( cTexto , aSX5)
Local aEstrut   := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0

Default cTexto 	:= ""
Default aSX5 	:= {}

cTexto  += STR0111 + CRLF + CRLF //"Inicio Atualizacao SX5"

aEstrut := { "X5_FILIAL", "X5_TABELA", "X5_CHAVE", "X5_DESCRI", "X5_DESCSPA", "X5_DESCENG" }

//
// Tabela 00
//
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'00'																	, ; //X5_TABELA
	'TU'																	, ; //X5_CHAVE
	STR0112																	, ; //X5_DESCRI		//'RELACIONAMENTO FILIAIS X LOJAS E-COMMERCE'
	STR0112																	, ; //X5_DESCSPA	//'RELACIONAMENTO FILIAIS X LOJAS E-COMMERCE'
	STR0112																	} ) //X5_DESCENG	//'RELACIONAMENTO FILIAIS X LOJAS E-COMMERCE'

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'00'																	, ; //X5_TABELA
	'TV'																	, ; //X5_CHAVE
	STR0113																	, ; //X5_DESCRI		//'PAISES DO ECOMMERCE'
	STR0113																	, ; //X5_DESCSPA	//'PAISES DO ECOMMERCE'
	STR0113																	} ) //X5_DESCENG	//'PAISES DO ECOMMERCE'

//
// Tabela 01
//
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'01'																	, ; //X5_TABELA
	'EC0'																	, ; //X5_CHAVE
	'000000000'							   									, ; //X5_DESCRI
	''																		, ; //X5_DESCSPA
	''																		} ) //X5_DESCENG

//
// Tabela TU
//
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TU'																	, ; //X5_TABELA
	'01'																	, ; //X5_CHAVE
	'1'																		, ; //X5_DESCRI
	'1'																		, ; //X5_DESCSPA
	'1'																		} ) //X5_DESCENG

//
// Tabela TV
//
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'1'																		, ; //X5_CHAVE
	'13'																	, ; //X5_DESCRI
	'13'																	, ; //X5_DESCSPA
	'13'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'10'																	, ; //X5_CHAVE
	'47'																	, ; //X5_DESCRI
	'47'																	, ; //X5_DESCSPA
	'47'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'100'																	, ; //X5_CHAVE
	'137'																	, ; //X5_DESCRI
	'137'																	, ; //X5_DESCSPA
	'137'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'101'																	, ; //X5_CHAVE
	'165'																	, ; //X5_DESCRI
	'165'																	, ; //X5_DESCSPA
	'165'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'102'																	, ; //X5_CHAVE
	'183'																	, ; //X5_DESCRI
	'183'																	, ; //X5_DESCSPA
	'183'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'103'																	, ; //X5_CHAVE
	'259'																	, ; //X5_DESCRI
	'259'																	, ; //X5_DESCSPA
	'259'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'104'																	, ; //X5_CHAVE
	'870'																	, ; //X5_DESCRI
	'870'																	, ; //X5_DESCSPA
	'870'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'105'																	, ; //X5_CHAVE
	'999'																	, ; //X5_DESCRI
	'999'																	, ; //X5_DESCSPA
	'999'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'106'																	, ; //X5_CHAVE
	'999'																	, ; //X5_DESCRI
	'999'																	, ; //X5_DESCSPA
	'999'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'107'																	, ; //X5_CHAVE
	'255'																	, ; //X5_DESCRI
	'255'																	, ; //X5_DESCSPA
	'255'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'108'																	, ; //X5_CHAVE
	'472'																	, ; //X5_DESCRI
	'472'																	, ; //X5_DESCSPA
	'472'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'109'																	, ; //X5_CHAVE
	'476'																	, ; //X5_DESCRI
	'476'																	, ; //X5_DESCSPA
	'476'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'11'																	, ; //X5_CHAVE
	'53'																	, ; //X5_DESCRI
	'53'																	, ; //X5_DESCSPA
	'53'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'110'																	, ; //X5_CHAVE
	'677'																	, ; //X5_DESCRI
	'677'																	, ; //X5_DESCSPA
	'677'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'111'																	, ; //X5_CHAVE
	'823'																	, ; //X5_DESCRI
	'823'																	, ; //X5_DESCSPA
	'823'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'112'																	, ; //X5_CHAVE
	'866'																	, ; //X5_DESCRI
	'866'																	, ; //X5_DESCSPA
	'866'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'113'																	, ; //X5_CHAVE
	'863'																	, ; //X5_DESCRI
	'863'																	, ; //X5_DESCSPA
	'863'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'114'																	, ; //X5_CHAVE
	'361'																	, ; //X5_DESCRI
	'361'																	, ; //X5_DESCSPA
	'361'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'115'																	, ; //X5_CHAVE
	'365'																	, ; //X5_DESCRI
	'365'																	, ; //X5_DESCSPA
	'365'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'116'																	, ; //X5_CHAVE
	'372'																	, ; //X5_DESCRI
	'372'																	, ; //X5_DESCSPA
	'372'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'117'																	, ; //X5_CHAVE
	'369'																	, ; //X5_DESCRI
	'369'																	, ; //X5_DESCSPA
	'369'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'118'																	, ; //X5_CHAVE
	'375'																	, ; //X5_DESCRI
	'375'																	, ; //X5_DESCSPA
	'375'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'119'																	, ; //X5_CHAVE
	'379'																	, ; //X5_DESCRI
	'379'																	, ; //X5_DESCSPA
	'379'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'12'																	, ; //X5_CHAVE
	'59'																	, ; //X5_DESCRI
	'59'																	, ; //X5_DESCSPA
	'59'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'120'																	, ; //X5_CHAVE
	'383'																	, ; //X5_DESCRI
	'383'																	, ; //X5_DESCSPA
	'383'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'121'																	, ; //X5_CHAVE
	'386'																	, ; //X5_DESCRI
	'386'																	, ; //X5_DESCSPA
	'386'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'122'																	, ; //X5_CHAVE
	'388'																	, ; //X5_DESCRI
	'388'																	, ; //X5_DESCSPA
	'388'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'123'																	, ; //X5_CHAVE
	'391'																	, ; //X5_DESCRI
	'391'																	, ; //X5_DESCSPA
	'391'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'124'																	, ; //X5_CHAVE
	'399'																	, ; //X5_DESCRI
	'399'																	, ; //X5_DESCSPA
	'399'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'125'																	, ; //X5_CHAVE
	'403'																	, ; //X5_DESCRI
	'403'																	, ; //X5_DESCSPA
	'403'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'126'																	, ; //X5_CHAVE
	'411'																	, ; //X5_DESCRI
	'411'																	, ; //X5_DESCSPA
	'411'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'127'																	, ; //X5_CHAVE
	'198'																	, ; //X5_DESCRI
	'198'																	, ; //X5_DESCSPA
	'198'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'128'																	, ; //X5_CHAVE
	'420'																	, ; //X5_DESCRI
	'420'																	, ; //X5_DESCSPA
	'420'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'129'																	, ; //X5_CHAVE
	'426'																	, ; //X5_DESCRI
	'426'																	, ; //X5_DESCSPA
	'426'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'13'																	, ; //X5_CHAVE
	'63'																	, ; //X5_DESCRI
	'63'																	, ; //X5_DESCSPA
	'63'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'130'																	, ; //X5_CHAVE
	'427'																	, ; //X5_DESCRI
	'427'																	, ; //X5_DESCSPA
	'427'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'131'																	, ; //X5_CHAVE
	'431'																	, ; //X5_DESCRI
	'431'																	, ; //X5_DESCSPA
	'431'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'132'																	, ; //X5_CHAVE
	'434'																	, ; //X5_DESCRI
	'434'																	, ; //X5_DESCSPA
	'434'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'133'																	, ; //X5_CHAVE
	'438'																	, ; //X5_DESCRI
	'438'																	, ; //X5_DESCSPA
	'438'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'134'																	, ; //X5_CHAVE
	'440'																	, ; //X5_DESCRI
	'440'																	, ; //X5_DESCSPA
	'440'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'135'																	, ; //X5_CHAVE
	'442'																	, ; //X5_DESCRI
	'442'																	, ; //X5_DESCSPA
	'442'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'136'																	, ; //X5_CHAVE
	'445'																	, ; //X5_DESCRI
	'445'																	, ; //X5_DESCSPA
	'445'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'137'																	, ; //X5_CHAVE
	'447'																	, ; //X5_DESCRI
	'447'																	, ; //X5_DESCSPA
	'447'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'138'																	, ; //X5_CHAVE
	'450'																	, ; //X5_DESCRI
	'450'																	, ; //X5_DESCSPA
	'450'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'139'																	, ; //X5_CHAVE
	'455'																	, ; //X5_DESCRI
	'455'																	, ; //X5_DESCSPA
	'455'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'14'																	, ; //X5_CHAVE
	'64'																	, ; //X5_DESCRI
	'64'																	, ; //X5_DESCSPA
	'64'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'140'																	, ; //X5_CHAVE
	'458'																	, ; //X5_DESCRI
	'458'																	, ; //X5_DESCSPA
	'458'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'141'																	, ; //X5_CHAVE
	'461'																	, ; //X5_DESCRI
	'461'																	, ; //X5_DESCSPA
	'461'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'142'																	, ; //X5_CHAVE
	'464'																	, ; //X5_DESCRI
	'464'																	, ; //X5_DESCSPA
	'464'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'143'																	, ; //X5_CHAVE
	'467'																	, ; //X5_DESCRI
	'467'																	, ; //X5_DESCSPA
	'467'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'144'																	, ; //X5_CHAVE
	'474'																	, ; //X5_DESCRI
	'474'																	, ; //X5_DESCSPA
	'474'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'145'																	, ; //X5_CHAVE
	'477'																	, ; //X5_DESCRI
	'477'																	, ; //X5_DESCSPA
	'477'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'146'																	, ; //X5_CHAVE
	'485'																	, ; //X5_DESCRI
	'485'																	, ; //X5_DESCSPA
	'485'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'147'																	, ; //X5_CHAVE
	'488'																	, ; //X5_DESCRI
	'488'																	, ; //X5_DESCSPA
	'488'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'148'																	, ; //X5_CHAVE
	'999'																	, ; //X5_DESCRI
	'999'																	, ; //X5_DESCSPA
	'999'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'149'																	, ; //X5_CHAVE
	'493'																	, ; //X5_DESCRI
	'493'																	, ; //X5_DESCSPA
	'493'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'15'																	, ; //X5_CHAVE
	'65'																	, ; //X5_DESCRI
	'65'																	, ; //X5_DESCSPA
	'65'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'150'																	, ; //X5_CHAVE
	'499'																	, ; //X5_DESCRI
	'499'																	, ; //X5_DESCSPA
	'499'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'151'																	, ; //X5_CHAVE
	'505'																	, ; //X5_DESCRI
	'505'																	, ; //X5_DESCSPA
	'505'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'152'																	, ; //X5_CHAVE
	'999'																	, ; //X5_DESCRI
	'999'																	, ; //X5_DESCSPA
	'999'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'153'																	, ; //X5_CHAVE
	'495'																	, ; //X5_DESCRI
	'495'																	, ; //X5_DESCSPA
	'495'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'154'																	, ; //X5_CHAVE
	'497'																	, ; //X5_DESCRI
	'497'																	, ; //X5_DESCSPA
	'497'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'155'																	, ; //X5_CHAVE
	'501'																	, ; //X5_DESCRI
	'501'																	, ; //X5_DESCSPA
	'501'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'156'																	, ; //X5_CHAVE
	'93'																	, ; //X5_DESCRI
	'93'																	, ; //X5_DESCSPA
	'93'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'157'																	, ; //X5_CHAVE
	'507'																	, ; //X5_DESCRI
	'507'																	, ; //X5_DESCSPA
	'507'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'158'																	, ; //X5_CHAVE
	'508'																	, ; //X5_DESCRI
	'508'																	, ; //X5_DESCSPA
	'508'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'159'																	, ; //X5_CHAVE
	'517'																	, ; //X5_DESCRI
	'517'																	, ; //X5_DESCSPA
	'517'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'16'																	, ; //X5_CHAVE
	'69'																	, ; //X5_DESCRI
	'69'																	, ; //X5_DESCSPA
	'69'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'160'																	, ; //X5_CHAVE
	'521'																	, ; //X5_DESCRI
	'521'																	, ; //X5_DESCSPA
	'521'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'161'																	, ; //X5_CHAVE
	'525'																	, ; //X5_DESCRI
	'525'																	, ; //X5_DESCSPA
	'525'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'162'																	, ; //X5_CHAVE
	'528'																	, ; //X5_DESCRI
	'528'																	, ; //X5_DESCSPA
	'528'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'163'																	, ; //X5_CHAVE
	'531'																	, ; //X5_DESCRI
	'531'																	, ; //X5_DESCSPA
	'531'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'164'																	, ; //X5_CHAVE
	'538'																	, ; //X5_DESCRI
	'538'																	, ; //X5_DESCSPA
	'538'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'165'																	, ; //X5_CHAVE
	'542'																	, ; //X5_DESCRI
	'542'																	, ; //X5_DESCSPA
	'542'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'166'																	, ; //X5_CHAVE
	'548'																	, ; //X5_DESCRI
	'548'																	, ; //X5_DESCSPA
	'548'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'167'																	, ; //X5_CHAVE
	'556'																	, ; //X5_DESCRI
	'556'																	, ; //X5_DESCSPA
	'556'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'168'																	, ; //X5_CHAVE
	'575'																	, ; //X5_DESCRI
	'575'																	, ; //X5_DESCSPA
	'575'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'169'																	, ; //X5_CHAVE
	'580'																	, ; //X5_DESCRI
	'580'																	, ; //X5_DESCSPA
	'580'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'17'																	, ; //X5_CHAVE
	'72'																	, ; //X5_DESCRI
	'72'																	, ; //X5_DESCSPA
	'72'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'170'																	, ; //X5_CHAVE
	'583'																	, ; //X5_DESCRI
	'583'																	, ; //X5_DESCSPA
	'583'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'171'																	, ; //X5_CHAVE
	'576'																	, ; //X5_DESCRI
	'576'																	, ; //X5_DESCSPA
	'576'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'172'																	, ; //X5_CHAVE
	'586'																	, ; //X5_DESCRI
	'586'																	, ; //X5_DESCSPA
	'586'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'173'																	, ; //X5_CHAVE
	'589'																	, ; //X5_DESCRI
	'589'																	, ; //X5_DESCSPA
	'589'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'174'																	, ; //X5_CHAVE
	'593'																	, ; //X5_DESCRI
	'593'																	, ; //X5_DESCSPA
	'593'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'175'																	, ; //X5_CHAVE
	'599'																	, ; //X5_DESCRI
	'599'																	, ; //X5_DESCSPA
	'599'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'176'																	, ; //X5_CHAVE
	'603'																	, ; //X5_DESCRI
	'603'																	, ; //X5_DESCSPA
	'603'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'177'																	, ; //X5_CHAVE
	'611'																	, ; //X5_DESCRI
	'611'																	, ; //X5_DESCSPA
	'611'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'178'																	, ; //X5_CHAVE
	'607'																	, ; //X5_DESCRI
	'607'																	, ; //X5_DESCSPA
	'607'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'179'																	, ; //X5_CHAVE
	'623'																	, ; //X5_DESCRI
	'623'																	, ; //X5_DESCSPA
	'623'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'18'																	, ; //X5_CHAVE
	'73'																	, ; //X5_DESCRI
	'73'																	, ; //X5_DESCSPA
	'73'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'180'																	, ; //X5_CHAVE
	'625'																	, ; //X5_DESCRI
	'625'																	, ; //X5_DESCSPA
	'625'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'181'																	, ; //X5_CHAVE
	'628'																	, ; //X5_DESCRI
	'628'																	, ; //X5_DESCSPA
	'628'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'182'																	, ; //X5_CHAVE
	'640'																	, ; //X5_DESCRI
	'640'																	, ; //X5_DESCSPA
	'640'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'183'																	, ; //X5_CHAVE
	'449'																	, ; //X5_DESCRI
	'449'																	, ; //X5_DESCSPA
	'449'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'184'																	, ; //X5_CHAVE
	'888'																	, ; //X5_DESCRI
	'888'																	, ; //X5_DESCSPA
	'888'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'185'																	, ; //X5_CHAVE
	'647'																	, ; //X5_DESCRI
	'647'																	, ; //X5_DESCSPA
	'647'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'186'																	, ; //X5_CHAVE
	'790'																	, ; //X5_DESCRI
	'790'																	, ; //X5_DESCSPA
	'790'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'187'																	, ; //X5_CHAVE
	'660'																	, ; //X5_DESCRI
	'660'																	, ; //X5_DESCSPA
	'660'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'188'																	, ; //X5_CHAVE
	'670'																	, ; //X5_DESCRI
	'670'																	, ; //X5_DESCSPA
	'670'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'189'																	, ; //X5_CHAVE
	'675'																	, ; //X5_DESCRI
	'675'																	, ; //X5_DESCSPA
	'675'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'19'																	, ; //X5_CHAVE
	'77'																	, ; //X5_DESCRI
	'77'																	, ; //X5_DESCSPA
	'77'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'190'																	, ; //X5_CHAVE
	'676'																	, ; //X5_DESCRI
	'676'																	, ; //X5_DESCSPA
	'676'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'191'																	, ; //X5_CHAVE
	'999'																	, ; //X5_DESCRI
	'999'																	, ; //X5_DESCSPA
	'999'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'192'																	, ; //X5_CHAVE
	'690'																	, ; //X5_DESCRI
	'690'																	, ; //X5_DESCSPA
	'690'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'193'																	, ; //X5_CHAVE
	'691'																	, ; //X5_DESCRI
	'691'																	, ; //X5_DESCSPA
	'691'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'194'																	, ; //X5_CHAVE
	'697'																	, ; //X5_DESCRI
	'697'																	, ; //X5_DESCSPA
	'697'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'195'																	, ; //X5_CHAVE
	'710'																	, ; //X5_DESCRI
	'710'																	, ; //X5_DESCSPA
	'710'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'196'																	, ; //X5_CHAVE
	'715'																	, ; //X5_DESCRI
	'715'																	, ; //X5_DESCSPA
	'715'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'197'																	, ; //X5_CHAVE
	'720'																	, ; //X5_DESCRI
	'720'																	, ; //X5_DESCSPA
	'720'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'198'																	, ; //X5_CHAVE
	'705'																	, ; //X5_DESCRI
	'705'																	, ; //X5_DESCSPA
	'705'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'199'																	, ; //X5_CHAVE
	'728'																	, ; //X5_DESCRI
	'728'																	, ; //X5_DESCSPA
	'728'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'2'																		, ; //X5_CHAVE
	'756'																	, ; //X5_DESCRI
	'756'																	, ; //X5_DESCSPA
	'756'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'20'																	, ; //X5_CHAVE
	'80'																	, ; //X5_DESCRI
	'80'																	, ; //X5_DESCSPA
	'80'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'200'																	, ; //X5_CHAVE
	'735'																	, ; //X5_DESCRI
	'735'																	, ; //X5_DESCSPA
	'735'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'201'																	, ; //X5_CHAVE
	'731'																	, ; //X5_DESCRI
	'731'																	, ; //X5_DESCSPA
	'731'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'202'																	, ; //X5_CHAVE
	'744'																	, ; //X5_DESCRI
	'744'																	, ; //X5_DESCSPA
	'744'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'203'																	, ; //X5_CHAVE
	'748'																	, ; //X5_DESCRI
	'748'																	, ; //X5_DESCSPA
	'748'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'204'																	, ; //X5_CHAVE
	'750'																	, ; //X5_DESCRI
	'750'																	, ; //X5_DESCSPA
	'750'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'205'																	, ; //X5_CHAVE
	'678'																	, ; //X5_DESCRI
	'678'																	, ; //X5_DESCSPA
	'678'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'206'																	, ; //X5_CHAVE
	'754'																	, ; //X5_DESCRI
	'754'																	, ; //X5_DESCSPA
	'754'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'207'																	, ; //X5_CHAVE
	'759'																	, ; //X5_DESCRI
	'759'																	, ; //X5_DESCSPA
	'759'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'208'																	, ; //X5_CHAVE
	'764'																	, ; //X5_DESCRI
	'764'																	, ; //X5_DESCSPA
	'764'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'209'																	, ; //X5_CHAVE
	'767'																	, ; //X5_DESCRI
	'767'																	, ; //X5_DESCSPA
	'767'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'21'																	, ; //X5_CHAVE
	'81'																	, ; //X5_DESCRI
	'81'																	, ; //X5_DESCSPA
	'81'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'210'																	, ; //X5_CHAVE
	'770'																	, ; //X5_DESCRI
	'770'																	, ; //X5_DESCSPA
	'770'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'211'																	, ; //X5_CHAVE
	'999'																	, ; //X5_DESCRI
	'999'																	, ; //X5_DESCSPA
	'999'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'212'																	, ; //X5_CHAVE
	'772'																	, ; //X5_DESCRI
	'772'																	, ; //X5_DESCSPA
	'772'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'213'																	, ; //X5_CHAVE
	'776'																	, ; //X5_DESCRI
	'776'																	, ; //X5_DESCSPA
	'776'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'214'																	, ; //X5_CHAVE
	'161'																	, ; //X5_DESCRI
	'161'																	, ; //X5_DESCSPA
	'161'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'215'																	, ; //X5_CHAVE
	'780'																	, ; //X5_DESCRI
	'780'																	, ; //X5_DESCSPA
	'780'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'216'																	, ; //X5_CHAVE
	'782'																	, ; //X5_DESCRI
	'782'																	, ; //X5_DESCSPA
	'782'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'217'																	, ; //X5_CHAVE
	'999'																	, ; //X5_DESCRI
	'999'																	, ; //X5_DESCSPA
	'999'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'218'																	, ; //X5_CHAVE
	'999'																	, ; //X5_DESCRI
	'999'																	, ; //X5_DESCSPA
	'999'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'219'																	, ; //X5_CHAVE
	'795'																	, ; //X5_DESCRI
	'795'																	, ; //X5_DESCSPA
	'795'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'22'																	, ; //X5_CHAVE
	'83'																	, ; //X5_DESCRI
	'83'																	, ; //X5_DESCSPA
	'83'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'220'																	, ; //X5_CHAVE
	'800'																	, ; //X5_DESCRI
	'800'																	, ; //X5_DESCSPA
	'800'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'221'																	, ; //X5_CHAVE
	'805'																	, ; //X5_DESCRI
	'805'																	, ; //X5_DESCSPA
	'805'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'222'																	, ; //X5_CHAVE
	'810'																	, ; //X5_DESCRI
	'810'																	, ; //X5_DESCSPA
	'810'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'223'																	, ; //X5_CHAVE
	'815'																	, ; //X5_DESCRI
	'815'																	, ; //X5_DESCSPA
	'815'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'224'																	, ; //X5_CHAVE
	'820'																	, ; //X5_DESCRI
	'820'																	, ; //X5_DESCSPA
	'820'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'225'																	, ; //X5_CHAVE
	'824'																	, ; //X5_DESCRI
	'824'																	, ; //X5_DESCSPA
	'824'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'226'																	, ; //X5_CHAVE
	'827'																	, ; //X5_DESCRI
	'827'																	, ; //X5_DESCSPA
	'827'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'227'																	, ; //X5_CHAVE
	'828'																	, ; //X5_DESCRI
	'828'																	, ; //X5_DESCSPA
	'828'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'228'																	, ; //X5_CHAVE
	'831'																	, ; //X5_DESCRI
	'831'																	, ; //X5_DESCSPA
	'831'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'229'																	, ; //X5_CHAVE
	'833'																	, ; //X5_DESCRI
	'833'																	, ; //X5_DESCSPA
	'833'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'23'																	, ; //X5_CHAVE
	'85'																	, ; //X5_DESCRI
	'85'																	, ; //X5_DESCSPA
	'85'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'230'																	, ; //X5_CHAVE
	'845'																	, ; //X5_DESCRI
	'845'																	, ; //X5_DESCSPA
	'845'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'231'																	, ; //X5_CHAVE
	'847'																	, ; //X5_DESCRI
	'847'																	, ; //X5_DESCSPA
	'847'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'232'																	, ; //X5_CHAVE
	'551'																	, ; //X5_DESCRI
	'551'																	, ; //X5_DESCSPA
	'551'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'233'																	, ; //X5_CHAVE
	'850'																	, ; //X5_DESCRI
	'850'																	, ; //X5_DESCSPA
	'850'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'234'																	, ; //X5_CHAVE
	'858'																	, ; //X5_DESCRI
	'858'																	, ; //X5_DESCSPA
	'858'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'235'																	, ; //X5_CHAVE
	'875'																	, ; //X5_DESCRI
	'875'																	, ; //X5_DESCSPA
	'875'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'236'																	, ; //X5_CHAVE
	'890'																	, ; //X5_DESCRI
	'890'																	, ; //X5_DESCSPA
	'890'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'237'																	, ; //X5_CHAVE
	'665'																	, ; //X5_DESCRI
	'665'																	, ; //X5_DESCSPA
	'665'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'24'																	, ; //X5_CHAVE
	'87'																	, ; //X5_DESCRI
	'87'																	, ; //X5_DESCSPA
	'87'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'25'																	, ; //X5_CHAVE
	'88'																	, ; //X5_DESCRI
	'88'																	, ; //X5_DESCSPA
	'88'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'26'																	, ; //X5_CHAVE
	'229'																	, ; //X5_DESCRI
	'229'																	, ; //X5_DESCSPA
	'229'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'27'																	, ; //X5_CHAVE
	'90'																	, ; //X5_DESCRI
	'90'																	, ; //X5_DESCSPA
	'90'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'28'																	, ; //X5_CHAVE
	'97'																	, ; //X5_DESCRI
	'97'																	, ; //X5_DESCSPA
	'97'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'29'																	, ; //X5_CHAVE
	'98'																	, ; //X5_DESCRI
	'98'																	, ; //X5_DESCSPA
	'98'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'3'																		, ; //X5_CHAVE
	'17'																	, ; //X5_DESCRI
	'17'																	, ; //X5_DESCSPA
	'17'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'30'																	, ; //X5_CHAVE
	'101'																	, ; //X5_DESCRI
	'101'																	, ; //X5_DESCSPA
	'101'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'31'																	, ; //X5_CHAVE
	'105'																	, ; //X5_DESCRI
	'105'																	, ; //X5_DESCSPA
	'105'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'32'																	, ; //X5_CHAVE
	'108'																	, ; //X5_DESCRI
	'108'																	, ; //X5_DESCSPA
	'108'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'33'																	, ; //X5_CHAVE
	'111'																	, ; //X5_DESCRI
	'111'																	, ; //X5_DESCSPA
	'111'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'34'																	, ; //X5_CHAVE
	'310'																	, ; //X5_DESCRI
	'310'																	, ; //X5_DESCSPA
	'310'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'35'																	, ; //X5_CHAVE
	'115'																	, ; //X5_DESCRI
	'115'																	, ; //X5_DESCSPA
	'115'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'36'																	, ; //X5_CHAVE
	'119'																	, ; //X5_DESCRI
	'119'																	, ; //X5_DESCSPA
	'119'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'37'																	, ; //X5_CHAVE
	'127'																	, ; //X5_DESCRI
	'127'																	, ; //X5_DESCSPA
	'127'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'38'																	, ; //X5_CHAVE
	'145'																	, ; //X5_DESCRI
	'145'																	, ; //X5_DESCSPA
	'145'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'39'																	, ; //X5_CHAVE
	'141'																	, ; //X5_DESCRI
	'141'																	, ; //X5_DESCSPA
	'141'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'4'																		, ; //X5_CHAVE
	'23'																	, ; //X5_DESCRI
	'23'																	, ; //X5_DESCSPA
	'23'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'40'																	, ; //X5_CHAVE
	'149'																	, ; //X5_DESCRI
	'149'																	, ; //X5_DESCSPA
	'149'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'41'																	, ; //X5_CHAVE
	'154'																	, ; //X5_DESCRI
	'154'																	, ; //X5_DESCSPA
	'154'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'42'																	, ; //X5_CHAVE
	'153'																	, ; //X5_DESCRI
	'153'																	, ; //X5_DESCSPA
	'153'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'43'																	, ; //X5_CHAVE
	'788'																	, ; //X5_DESCRI
	'788'																	, ; //X5_DESCSPA
	'788'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'44'																	, ; //X5_CHAVE
	'158'																	, ; //X5_DESCRI
	'158'																	, ; //X5_DESCSPA
	'158'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'45'																	, ; //X5_CHAVE
	'160'																	, ; //X5_DESCRI
	'160'																	, ; //X5_DESCSPA
	'160'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'46'																	, ; //X5_CHAVE
	'163'																	, ; //X5_DESCRI
	'163'																	, ; //X5_DESCSPA
	'163'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'47'																	, ; //X5_CHAVE
	'848'																	, ; //X5_DESCRI
	'848'																	, ; //X5_DESCSPA
	'848'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'48'																	, ; //X5_CHAVE
	'741'																	, ; //X5_DESCRI
	'741'																	, ; //X5_DESCSPA
	'741'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'49'																	, ; //X5_CHAVE
	'169'																	, ; //X5_DESCRI
	'169'																	, ; //X5_DESCSPA
	'169'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'5'																		, ; //X5_CHAVE
	'37'																	, ; //X5_DESCRI
	'37'																	, ; //X5_DESCSPA
	'37'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'50'																	, ; //X5_CHAVE
	'173'																	, ; //X5_DESCRI
	'173'																	, ; //X5_DESCSPA
	'173'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'51'																	, ; //X5_CHAVE
	'177'																	, ; //X5_DESCRI
	'177'																	, ; //X5_DESCSPA
	'177'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'52'																	, ; //X5_CHAVE
	'190'																	, ; //X5_DESCRI
	'190'																	, ; //X5_DESCSPA
	'190'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'53'																	, ; //X5_CHAVE
	'187'																	, ; //X5_DESCRI
	'187'																	, ; //X5_DESCSPA
	'187'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'54'																	, ; //X5_CHAVE
	'193'																	, ; //X5_DESCRI
	'193'																	, ; //X5_DESCSPA
	'193'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'55'																	, ; //X5_CHAVE
	'196'																	, ; //X5_DESCRI
	'196'																	, ; //X5_DESCSPA
	'196'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'56'																	, ; //X5_CHAVE
	'195'																	, ; //X5_DESCRI
	'195'																	, ; //X5_DESCSPA
	'195'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'57'																	, ; //X5_CHAVE
	'199'																	, ; //X5_DESCRI
	'199'																	, ; //X5_DESCSPA
	'199'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'58'																	, ; //X5_CHAVE
	'232'																	, ; //X5_DESCRI
	'232'																	, ; //X5_DESCSPA
	'232'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'59'																	, ; //X5_CHAVE
	'783'																	, ; //X5_DESCRI
	'783'																	, ; //X5_DESCSPA
	'783'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'6'																		, ; //X5_CHAVE
	'40'																	, ; //X5_DESCRI
	'40'																	, ; //X5_DESCSPA
	'40'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'60'																	, ; //X5_CHAVE
	'235'																	, ; //X5_DESCRI
	'235'																	, ; //X5_DESCSPA
	'235'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'61'																	, ; //X5_CHAVE
	'240'																	, ; //X5_DESCRI
	'240'																	, ; //X5_DESCSPA
	'240'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'62'																	, ; //X5_CHAVE
	'687'																	, ; //X5_DESCRI
	'687'																	, ; //X5_DESCSPA
	'687'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'63'																	, ; //X5_CHAVE
	'244'																	, ; //X5_DESCRI
	'244'																	, ; //X5_DESCSPA
	'244'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'64'																	, ; //X5_CHAVE
	'239'																	, ; //X5_DESCRI
	'239'																	, ; //X5_DESCSPA
	'239'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'65'																	, ; //X5_CHAVE
	'999'																	, ; //X5_DESCRI
	'999'																	, ; //X5_DESCSPA
	'999'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'66'																	, ; //X5_CHAVE
	'247'																	, ; //X5_DESCRI
	'247'																	, ; //X5_DESCSPA
	'247'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'67'																	, ; //X5_CHAVE
	'246'																	, ; //X5_DESCRI
	'246'																	, ; //X5_DESCSPA
	'246'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'68'																	, ; //X5_CHAVE
	'245'																	, ; //X5_DESCRI
	'245'																	, ; //X5_DESCSPA
	'245'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'69'																	, ; //X5_CHAVE
	'249'																	, ; //X5_DESCRI
	'249'																	, ; //X5_DESCSPA
	'249'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'7'																		, ; //X5_CHAVE
	'41'																	, ; //X5_DESCRI
	'41'																	, ; //X5_DESCSPA
	'41'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'70'																	, ; //X5_CHAVE
	'251'																	, ; //X5_DESCRI
	'251'																	, ; //X5_DESCSPA
	'251'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'71'																	, ; //X5_CHAVE
	'253'																	, ; //X5_DESCRI
	'253'																	, ; //X5_DESCSPA
	'253'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'72'																	, ; //X5_CHAVE
	'267'																	, ; //X5_DESCRI
	'267'																	, ; //X5_DESCSPA
	'267'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'73'																	, ; //X5_CHAVE
	'271'																	, ; //X5_DESCRI
	'271'																	, ; //X5_DESCSPA
	'271'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'74'																	, ; //X5_CHAVE
	'275'																	, ; //X5_DESCRI
	'275'																	, ; //X5_DESCSPA
	'275'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'75'																	, ; //X5_CHAVE
	'281'																	, ; //X5_DESCRI
	'281'																	, ; //X5_DESCSPA
	'281'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'76'																	, ; //X5_CHAVE
	'285'																	, ; //X5_DESCRI
	'285'																	, ; //X5_DESCSPA
	'285'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'77'																	, ; //X5_CHAVE
	'289'																	, ; //X5_DESCRI
	'289'																	, ; //X5_DESCSPA
	'289'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'78'																	, ; //X5_CHAVE
	'291'																	, ; //X5_DESCRI
	'291'																	, ; //X5_DESCSPA
	'291'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'79'																	, ; //X5_CHAVE
	'293'																	, ; //X5_DESCRI
	'293'																	, ; //X5_DESCSPA
	'293'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'8'																		, ; //X5_CHAVE
	'999'																	, ; //X5_DESCRI
	'999'																	, ; //X5_DESCSPA
	'999'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'80'																	, ; //X5_CHAVE
	'301'																	, ; //X5_DESCRI
	'301'																	, ; //X5_DESCSPA
	'301'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'81'																	, ; //X5_CHAVE
	'297'																	, ; //X5_DESCRI
	'297'																	, ; //X5_DESCSPA
	'297'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'82'																	, ; //X5_CHAVE
	'305'																	, ; //X5_DESCRI
	'305'																	, ; //X5_DESCSPA
	'305'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'83'																	, ; //X5_CHAVE
	'309'																	, ; //X5_DESCRI
	'309'																	, ; //X5_DESCSPA
	'309'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'84'																	, ; //X5_CHAVE
	'313'																	, ; //X5_DESCRI
	'313'																	, ; //X5_DESCSPA
	'313'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'85'																	, ; //X5_CHAVE
	'317'																	, ; //X5_DESCRI
	'317'																	, ; //X5_DESCSPA
	'317'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'86'																	, ; //X5_CHAVE
	'337'																	, ; //X5_DESCRI
	'337'																	, ; //X5_DESCSPA
	'337'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'87'																	, ; //X5_CHAVE
	'325'																	, ; //X5_DESCRI
	'325'																	, ; //X5_DESCSPA
	'325'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'88'																	, ; //X5_CHAVE
	'329'																	, ; //X5_DESCRI
	'329'																	, ; //X5_DESCSPA
	'329'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'89'																	, ; //X5_CHAVE
	'331'																	, ; //X5_DESCRI
	'331'																	, ; //X5_DESCSPA
	'331'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'9'																		, ; //X5_CHAVE
	'43'																	, ; //X5_DESCRI
	'43'																	, ; //X5_DESCSPA
	'43'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'90'																	, ; //X5_CHAVE
	'334'																	, ; //X5_DESCRI
	'334'																	, ; //X5_DESCSPA
	'334'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'91'																	, ; //X5_CHAVE
	'341'																	, ; //X5_DESCRI
	'341'																	, ; //X5_DESCSPA
	'341'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'92'																	, ; //X5_CHAVE
	'573'																	, ; //X5_DESCRI
	'573'																	, ; //X5_DESCSPA
	'573'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'93'																	, ; //X5_CHAVE
	'345'																	, ; //X5_DESCRI
	'345'																	, ; //X5_DESCSPA
	'345'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'94'																	, ; //X5_CHAVE
	'351'																	, ; //X5_DESCRI
	'351'																	, ; //X5_DESCSPA
	'351'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'95'																	, ; //X5_CHAVE
	'355'																	, ; //X5_DESCRI
	'355'																	, ; //X5_DESCSPA
	'355'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'96'																	, ; //X5_CHAVE
	'357'																	, ; //X5_DESCRI
	'357'																	, ; //X5_DESCSPA
	'357'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'97'																	, ; //X5_CHAVE
	'999'																	, ; //X5_DESCRI
	'999'																	, ; //X5_DESCSPA
	'999'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'98'																	, ; //X5_CHAVE
	'511'																	, ; //X5_DESCRI
	'511'																	, ; //X5_DESCSPA
	'511'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'TV'																	, ; //X5_TABELA
	'99'																	, ; //X5_CHAVE
	'535'																	, ; //X5_DESCRI
	'535'																	, ; //X5_DESCSPA
	'535'																	} ) //X5_DESCENG


//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX5 ) )

dbSelectArea( "SX5" )
SX5->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX5 )

	oProcess:IncRegua2( STR0114 ) //"Atualizando tabelas..."

	If !SX5->( dbSeek( aSX5[nI][1] + aSX5[nI][2] + aSX5[nI][3]) )
		cTexto += STR0115 + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + "/" + aSX5[nI][3] + CRLF //"Item da tabela criado. Tabela "
		RecLock( "SX5", .T. )
	Else
		//cTexto += STR0116 + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + "/" + aSX5[nI][3] + CRLF //"Item da tabela alterado. Tabela "
		//RecLock( "SX5", .F. )
		Loop  //Nao alterar o que ja existe.
	EndIf

	For nJ := 1 To Len( aSX5[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSX5[nI][nJ] )
		EndIf
	Next nJ

	MsUnLock()

	aAdd( aArqUpd, aSX5[nI][1] )

	If !( aSX5[nI][1] $ cAlias )
		cAlias += aSX5[nI][1] + "/"
	EndIf

Next nI

cTexto += CRLF + STR0050 + " SX5" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSX5 )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ LJ114HLPAtu º Autor ³ TOTVS Protheus  º Data ³  07/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao dos Helps de Campos    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ LJ114HLPAtu   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS     ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ114HLPAtu( cTexto ,aHlpPor ,aHlpEng , aHlpSpa )

Default cTexto		:= ""
Default aHlpPor   	:= {}
Default aHlpEng   	:= {}
Default aHlpSpa   	:= {}

cTexto  += STR0043 + " " + STR0118 + CRLF + CRLF //"Inicio da Atualizacao"###"Helps de Campos"

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0482 ) //"Informar a Linha cadastrada como CABEÇALHO ."                                                                                                                                                                                                                                                                                                                                                                                                                                                                      Informar a Linha cadastrada como CABEÇALHO .
PutHelp( "PMFF_CABECA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0483 ) //E-Commerce  Status.
PutHelp( "PACU_ECFLAG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0484 ) //Data da Exportacao.
PutHelp( "PACU_ECDTEX", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0485 ) //Seq.Exportac Intermed.
PutHelp( "PACU_ECSEQ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0486 ) //Informe o código do produto, da rotina cadastro de produtos.
PutHelp( "PACV_CODPRO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0487 ) //Data da Exportacao.
PutHelp( "PACV_ECDTEX", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0485 ) //Seq.Exportac Intermed.
PutHelp( "PACV_ECSEQ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0489 ) //Filial do Sistema.
PutHelp( "PMDY_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0490 ) //Status WebService.
PutHelp( "PMDY_ECFLAG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0491 ) //Tarefa WS.
PutHelp( "PMDY_ECTARF", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0492 ) //Codigo Sequencial.
PutHelp( "PMDY_ECSEQ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0493 ) //Nivel.
PutHelp( "PMDY_ECNVL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0494 ) //Nome do WebService.
PutHelp( "PMDY_ECWS", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0495 ) //Metodo do WebService.
PutHelp( "PMDY_ECMETO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0496 ) //Parametros.
PutHelp( "PMDY_ECPARO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0497 ) //Condicao do Metodo.
PutHelp( "PMDY_ECCNDM", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0498 ) //Metodo Validar.
PutHelp( "PMDY_ECMETV", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0499 ) // E-Commerce Status.
PutHelp( "PB5_ECFLAG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0485 ) //Seq.Exportac Intermed.
PutHelp( "PB5_ECSEQ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0500 ) //Data da Exportacao Interm
PutHelp( "PB5_ECDTEX", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0501 ) //Subtitulo.
PutHelp( "PB5_ECSUBT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0502 ) //Titulo do Produto.
PutHelp( "PB5_ECTITU", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0503 ) //Video no YouTube.
PutHelp( "PB5_ECYOUT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0504 ) //Codigo EAN13.
PutHelp( "PB5_ECEAN1", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0505 ) //ISBN10 ou ISBN13.
PutHelp( "PB5_ECISBN", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0506 ) //Flag embalagem presente.
PutHelp( "PB5_ECPRESE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0507 ) //Tipo do Produto.
PutHelp( "PB5_ECTIPOP", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0508 ) //Qtde Maxima por Venda.
PutHelp( "PB5_ECQTMAX", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0509 ) //Prazo Adicional d Entrega.
PutHelp( "PB5_ECENTRE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0510 ) //Profundidade da Embalagem.
PutHelp( "PB5_ECPROFE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0511 ) //Profundidade do Produto.
PutHelp( "PB5_ECPROFU", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0512 ) //Largura da Embalagem
PutHelp( "PB5_ECLARGE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0513 ) //Altura da Embalagem.
PutHelp( "PB5_ECALTEM", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0514 ) //Peso da Embalagem.
PutHelp( "PB5_ECPESOE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0515 ) //Cod Interno Enquadramento.
PutHelp( "PB5_ECENQUA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0516 ) //Caracteristicas Produto.
PutHelp( "PB5_ECCARAC", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0517 ) //Descricao do Produto.
PutHelp( "PB5_ECDESCR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0518 ) //Descrição científica do produto, isto é,uma  descrição  mais  longa, em especialpara impressão na nota fiscal de venda.
PutHelp( "PB5_CEME", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0519 ) //Código identificador do produto junto ao sistema. Tecla [F3] Disponível.
PutHelp( "PB5_COD", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp(  STR0526  ) //"Informe o código da transportadora/método de entrega cadastrado no e-commece"
PutHelp( "PA4_ECSERVI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp(  STR0527  ) //"Informe o código da administradora financeira/método de pagamento cadastrado no e-commerce."
PutHelp( "PAE_ECCODIG", aHlpPor, aHlpEng, aHlpSpa, .T. )

oProcess:IncRegua2( STR0117 ) //"Atualizando Helps de Campos ..."

cTexto += CRLF + STR0050 + " " + STR0118 + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"###"Helps de Campos"

Return {}


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuMDY º Autor ³ TOTVS Protheus     º Data ³  28/03/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do MDY - Tabela de     ³±±
±±º          ³ Configuracao de Importacao do e-Commerce                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuMDY   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FSAtuMDY( cTexto )
Local aEstrut   := {}          
Local aMDY      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local cSeqAtu	  := "" //Soma atual
Local lInclui   := .T.

cTexto  += STR0043 + " MDY" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { 'MDY_FILIAL','MDY_ECFLAG','MDY_ECTARF','MDY_ECSEQ','MDY_ECNVL','MDY_ECWS','MDY_ECMETO','MDY_ECPARO','MDY_ECCNDM','MDY_ECMETV','MDY_ECPARV','MDY_ECCOND','MDY_ECALIA','MDY_ECIND','MDY_ECLOJA','MDY_ECEXEC','MDY_ECTAGB','MDY_ECTAGU','MDY_ECESTR','MDY_ECDTIM','MDY_ECCHAV','MDY_ECCNDP' }

//
// Tabela MDY
//

aAdd( aMDY, { ;
      xFilial('MDY')           , ; //MDY_FILIAL
      'A'          , ; //MDY_ECFLAG
      'A'          , ; //MDY_ECTARF
      '0010'          , ; //MDY_ECSEQ
      '01'          , ; //MDY_ECNVL
      'CLIENTE'          , ; //MDY_ECWS
      'LISTARNOVOS'          , ; //MDY_ECMETO
      'oObj:nLojaCodigo := 0'          , ; //MDY_ECPARO
      '(oObj:oWSListarNovosResult:nCodigo == 1)'          , ; //MDY_ECCNDM
      'VALIDAR'          , ; //MDY_ECMETV
      'oObj:nLojaCodigo := 0'+Chr(13)+Chr(10)+'oObj:cEmail := xx:_clsUsuario:_Email:TEXT'+Chr(13)+Chr(10)+'oObj:cContaCodigoInterno := zzChave'          , ; //MDY_ECPARV
      '!( Empty(oObj:oWSListarNovosResult:oWSLista:oWSClsUsuario[xxPos]:cEMail) )'          , ; //MDY_ECCOND
      'SA1'          , ; //MDY_ECALIA
      '03'          , ; //MDY_ECIND
      '0'          , ; //MDY_ECLOJA
      'LJ862CLIEN'          , ; //MDY_ECEXEC
      '</Lista>'          , ; //MDY_ECTAGB
      '</clsUsuario>'          , ; //MDY_ECTAGU
      'E1|SA1|xx:_clsUsuario:_Enderecos:_clsEndereco'+Chr(13)+Chr(10)+'E2|SU5|xx:_clsUsuario:_Enderecos:_clsEndereco'+Chr(13)+Chr(10)+'E3|XA1|xx:_clsUsuario:_Enderecos:_clsEndereco'          , ; //MDY_ECESTR
      'A1_ECDTIM'          , ; //MDY_ECDTIM
      'oObj:oWSListarNovosResult:oWSLista:oWSClsUsuario[xxPos]:cEMail'          , ; //MDY_ECCHAV
      ''          } ) //MDY_ECCNDP


aAdd( aMDY, { ;
      xFilial('MDY')           , ; //MDY_FILIAL
      'A'          , ; //MDY_ECFLAG
      'A'          , ; //MDY_ECTARF
      '0020'          , ; //MDY_ECSEQ
      '02'          , ; //MDY_ECNVL
      'PEDIDO'          , ; //MDY_ECWS
      'LISTARNOVOS'          , ; //MDY_ECMETO
      'oObj:nLojaCodigo := 0'+Chr(13)+Chr(10)+'oObj:nStatusPedido := 0'+Chr(13)+Chr(10)+'oObj:cStatusInternoPedido := ""'          , ; //MDY_ECPARO
      '(oObj:oWSListarNovosResult:nCodigo == 1)'          , ; //MDY_ECCNDM
      'VALIDARCOMSTATUS'          , ; //MDY_ECMETV
      'oObj:nLojaCodigo := 0'+Chr(13)+Chr(10)+;
      'oObj:nCodigoPedido := Val(xx:_clsPedido:_PedidoCodigo:TEXT)'+Chr(13)+Chr(10)+;
      'oObj:cCodigoInternoPedido := zzChave'+Chr(13)+Chr(10)+;
      'oObj:nStatusPedido := Val(xx:_clsPedido:_PedidoStatus:TEXT)'+Chr(13)+Chr(10)+''          , ; //MDY_ECPARV
      '!( Empty(oObj:oWSListarNovosResult:oWSLista:oWSClsPedido[xxPos]:nPedidoCodigo) )'          , ; //MDY_ECCOND
      'SL1'          , ; //MDY_ECALIA
      '01'          , ; //MDY_ECIND
      '0'          , ; //MDY_ECLOJA
      'LJ862ORCAM'          , ; //MDY_ECEXEC
      '</Lista>'          , ; //MDY_ECTAGB
      '</clsPedido>'          , ; //MDY_ECTAGU
      'E1|SL2|xx:_clsPedido:_Itens:_Item'+Chr(13)+Chr(10)+'E2|SL4|xx:_clsPedido:_Cartao'          , ; //MDY_ECESTR
      'L1_ECDTIM'          , ; //MDY_ECDTIM
      'StrZero(oObj:oWSListarNovosResult:oWSLista:oWSClsPedido[xxPos]:nPedidoCodigo,15)'          , ; //MDY_ECCHAV
       '(xx:_clsPedido:_FormaPgto:TEXT == "1" .OR. xx:_clsPedido:_FormaPgto:TEXT == "2" .OR. xx:_clsPedido:_FormaPgto:TEXT == "3")  .AND. IIF( FindFunction("LJ862LocCli"), LJ862LocCli(xx:_clsPedido:_CNPJ:TEXT, xx:_clsPedido:_CPF:TEXT, xx:_clsPedido:_Nome:TEXT, xx:_clsPedido:_SobreNome:TEXT, xx:_clsPedido:_RazaoSocial:TEXT, @xMens),'+;
           ' !Empty(If(!Empty(xx:_clsPedido:_CNPJ:TEXT),Posicione("SA1",3,xFilial("SA1")+Alltrim(xx:_clsPedido:_CNPJ:TEXT),"A1_COD"),Posicione("SA1",3,xFilial("SA1")+Alltrim(xx:_clsPedido:_CPF:TEXT),"A1_COD"))))'          } )


//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aMDY ) )

DbSelectArea( "MDY" )
DbSetOrder( 1 )

For nI := 1 To Len( aMDY )
	
	lInclui := !( MDY->( DbSeek(aMDY[nI][1] + aMDY[nI][2] + aMDY[nI][3] + aMDY[nI][4]) ) )
    
	RecLock( "MDY", lInclui )
	For nJ := 1 To Len( aEstrut )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aMDY[nI][nJ] )
		EndIf
	Next nJ
	dbCommit()
	MsUnLock()

	cTexto += STR0528 + aMDY[nI][6] + "/" + aMDY[nI][7]  + CRLF //"Foi incluída/alterado a configuração do WebService "

	oProcess:IncRegua2( STR0105 ) //"Atualizando Arquivos (MDY)..."

	//EndIf

Next nI

cTexto += CRLF + STR0050 + " MDY" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aMDY )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuMEL º Autor ³ TOTVS Protheus     º Data ³  28/03/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do MEL - Tabela de     ³±±
±±º          ³ Configuracao de Importacao do e-Commerce                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuMEL   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FSAtuMEL( cTexto )
Local aEstrut   := {}          
Local aMEL      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local cSeqAtu	  := "" //Soma atual
Local lInclui   := .T.

cTexto  += STR0043 + " MEL" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { 'MEL_FILIAL','MEL_ECWS','MEL_ECMETO','MEL_ECALIA','MEL_ECFLAG','MEL_ECSEQ','MEL_ECTIPO','MEL_ECESTR','MEL_ECOBRI','MEL_ECCAMP','MEL_ECTAG','MEL_ECCOND' }

//
// Tabela MEL
//

aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0010'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_NOME'          , ; //MEL_ECCAMP
      'ftAcento(xx:_clsUsuario:_Nome:TEXT + " " + xx:_clsUsuario:_Sobrenome:TEXT)'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaFísica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0020'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_NOME'          , ; //MEL_ECCAMP
      'ftAcento(xx:_clsUsuario:_Conta:_RazaoSocial:TEXT)'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaJurídica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0030'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_NREDUZ'          , ; //MEL_ECCAMP
      'ftAcento(xx:_clsUsuario:_Nome:TEXT)'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaFísica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0040'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_NREDUZ'          , ; //MEL_ECCAMP
      'ftAcento(xx:_clsUsuario:_Conta:_NomeFantasia:TEXT)'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaJurídica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0050'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_END'          , ; //MEL_ECCAMP
      'Upper(ftAcento(yy:_TipoLogradouro:TEXT+" "+yy:_Logradouro:TEXT+","+yy:_Numero:TEXT))'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Contato")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0060'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_TIPO'          , ; //MEL_ECCAMP
      '"F"'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0070'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_BAIRRO'          , ; //MEL_ECCAMP
      'Upper(ftAcento(yy:_Bairro:TEXT))'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Contato")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0075'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_MUN'          , ; //MEL_ECCAMP
      'ftAcento(Upper(yy:_Cidade:TEXT)) '          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Contato")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0080'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_EST'          , ; //MEL_ECCAMP
      'Alltrim(Upper(yy:_Estado:TEXT))'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Contato")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0085'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_COD_MUN'          , ; //MEL_ECCAMP
      'LJ862MUN(yy:_Estado:TEXT, ftAcento(Upper(yy:_Cidade:TEXT)))   '          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Contato") .And. !( Empty(LJ862MUN(yy:_Estado:TEXT, ftAcento(Upper(yy:_Cidade:TEXT)))) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0090'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_PESSOA'          , ; //MEL_ECCAMP
      '"F"'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaFísica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0100'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_PESSOA'          , ; //MEL_ECCAMP
      '"J"'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaJurídica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0110'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_CGC'          , ; //MEL_ECCAMP
      'Alltrim(xx:_clsUsuario:_Conta:_CNPJ:TEXT)'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaJurídica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0120'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_CGC'          , ; //MEL_ECCAMP
      'Alltrim(xx:_clsUsuario:_Conta:_CPF:TEXT)'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaFísica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0130'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_RG'          , ; //MEL_ECCAMP
      'Alltrim(xx:_clsUsuario:_Conta:_RG:TEXT)'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaFísica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0140'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_INSCR'          , ; //MEL_ECCAMP
      'Alltrim(xx:_clsUsuario:_Conta:_IE:TEXT)'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaJurídica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0150'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_INSCRM'          , ; //MEL_ECCAMP
      'Alltrim(xx:_clsUsuario:_Conta:_IM:TEXT)'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaJurídica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0160'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_DTNASC'          , ; //MEL_ECCAMP
      'StoD(Strtran(Substr(xx:_clsUsuario:_Conta:_DataNascimento:TEXT,1,10),"-","",))'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaFísica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0170'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_MSBLQL'          , ; //MEL_ECCAMP
      '"2"'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_ContaStatus:TEXT == "Ativo"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0180'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_MSBLQL'          , ; //MEL_ECCAMP
      '"1"'          , ; //MEL_ECTAG
      'xx:_clsUsuario:_Conta:_ContaStatus:TEXT == "Inativo"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0190'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_MSBLQL'          , ; //MEL_ECCAMP
      '"2"'          , ; //MEL_ECTAG
      '(xx:_clsUsuario:_Conta:_ContaStatus:TEXT == "Nenhum")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0200'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_ECSEQ'          , ; //MEL_ECCAMP
      'MEY->MEY_ECSEQ'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0210'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_EMAIL'          , ; //MEL_ECCAMP
      'ftAcento(xx:_clsUsuario:_Email:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0300'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'U5_CONTAT'          , ; //MEL_ECCAMP
      'ftAcento(yy:_Nome:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0310'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'U5_EMAIL'          , ; //MEL_ECCAMP
      'ftAcento(xx:_clsUsuario:_Email:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0320'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGA_TIPO'          , ; //MEL_ECCAMP
      '"1"'          , ; //MEL_ECTAG
      '(yy:_Tipo:TEXT == "Comercial")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0330'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGA_TIPO'          , ; //MEL_ECCAMP
      '"2"'          , ; //MEL_ECTAG
      '(yy:_Tipo:TEXT == "Residencial")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0340'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGA_PADRAO'          , ; //MEL_ECCAMP
      '"1"'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0350'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGA_END'          , ; //MEL_ECCAMP
      'ftAcento(yy:_TipoLogradouro:TEXT+" "+yy:_Logradouro:TEXT+","+yy:_Numero:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0360'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGA_CEP'          , ; //MEL_ECCAMP
      'yy:_CEP:TEXT'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0370'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGA_BAIRRO'          , ; //MEL_ECCAMP
      'Upper(ftAcento(yy:_Bairro:TEXT))'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0380'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGA_MUNDES'          , ; //MEL_ECCAMP
      'ftAcento(Upper(yy:_Cidade:TEXT))'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0390'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGA_EST'          , ; //MEL_ECCAMP
      'Upper(ftAcento(yy:_Estado:TEXT))'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0400'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGA_MUN'          , ; //MEL_ECCAMP
      'LJ862MUN(yy:_Estado:TEXT, ftAcento(Upper(yy:_Cidade:TEXT)))'          , ; //MEL_ECTAG
      '!( Empty(LJ862MUN(yy:_Estado:TEXT, ftAcento(Upper(yy:_Cidade:TEXT)))) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0410'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGA_COMP'          , ; //MEL_ECCAMP
      'ftAcento(yy:_Complemento:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0450'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TIPO'          , ; //MEL_ECCAMP
      '"1"'          , ; //MEL_ECTAG
      '(yy:_Tipo:TEXT == "Comercial") .And. !Empty(yy:_Telefone1:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0460'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TIPO'          , ; //MEL_ECCAMP
      '"2"'          , ; //MEL_ECTAG
      '(yy:_Tipo:TEXT == "Residencial") .And. !Empty(yy:_Telefone1:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0470'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_PADRAO'          , ; //MEL_ECCAMP
      '"1"'          , ; //MEL_ECTAG
      '!Empty(yy:_Telefone1:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0480'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_DDD'          , ; //MEL_ECCAMP
      'yy:_DDD1:TEXT'          , ; //MEL_ECTAG
      '!Empty(yy:_Telefone1:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0490'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TELEFO'          , ; //MEL_ECCAMP
      'yy:_Telefone1:TEXT'          , ; //MEL_ECTAG
      '!Empty(yy:_Telefone1:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0500'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_COMP'          , ; //MEL_ECCAMP
      '"Ramal: " + yy:_Ramal1:TEXT'          , ; //MEL_ECTAG
      '!Empty(yy:_Telefone1:TEXT) .And. !Empty(yy:_Ramal1:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0510'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TIPO'          , ; //MEL_ECCAMP
      '"1"'          , ; //MEL_ECTAG
      '(yy:_Tipo:TEXT == "Comercial") .And. !Empty(yy:_Telefone2:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0520'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TIPO'          , ; //MEL_ECCAMP
      '"2"'          , ; //MEL_ECTAG
      '(yy:_Tipo:TEXT == "Residencial") .And. !Empty(yy:_Telefone2:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0530'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_PADRAO'          , ; //MEL_ECCAMP
      '"2"'          , ; //MEL_ECTAG
      '!Empty(yy:_Telefone2:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0540'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_DDD'          , ; //MEL_ECCAMP
      'yy:_DDD2:TEXT'          , ; //MEL_ECTAG
      '!Empty(yy:_Telefone2:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0550'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TELEFO'          , ; //MEL_ECCAMP
      'yy:_Telefone2:TEXT'          , ; //MEL_ECTAG
      '!Empty(yy:_Telefone2:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0560'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_COMP'          , ; //MEL_ECCAMP
      '"Ramal: " + yy:_Ramal2:TEXT'          , ; //MEL_ECTAG
      '!Empty(yy:_Telefone2:TEXT) .And. !Empty(yy:_Ramal2:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0570'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TIPO'          , ; //MEL_ECCAMP
      '"1"'          , ; //MEL_ECTAG
      '(yy:_Tipo:TEXT == "Comercial") .And. !Empty(yy:_Telefone3:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0580'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TIPO'          , ; //MEL_ECCAMP
      '"2"'          , ; //MEL_ECTAG
      '(yy:_Tipo:TEXT == "Residencial") .And. !Empty(yy:_Telefone3:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0590'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_PADRAO'          , ; //MEL_ECCAMP
      '"2"'          , ; //MEL_ECTAG
      '!Empty(yy:_Telefone3:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0600'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_DDD'          , ; //MEL_ECCAMP
      'yy:_DDD3:TEXT'          , ; //MEL_ECTAG
      '!Empty(yy:_Telefone3:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0610'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TELEFO'          , ; //MEL_ECCAMP
      'yy:_Telefone3:TEXT'          , ; //MEL_ECTAG
      '!Empty(yy:_Telefone3:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0620'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_COMP'          , ; //MEL_ECCAMP
      '"Ramal: " + yy:_Ramal3:TEXT'          , ; //MEL_ECTAG
      '!Empty(yy:_Telefone3:TEXT) .And. !Empty(yy:_Ramal3:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0660'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TIPO'          , ; //MEL_ECCAMP
      '"5"'          , ; //MEL_ECTAG
      '!Empty(yy:_Celular:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0670'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_PADRAO'          , ; //MEL_ECCAMP
      '"2"'          , ; //MEL_ECTAG
      '!Empty(yy:_Celular:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0680'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_DDD'          , ; //MEL_ECCAMP
      'yy:_DDDCelular:TEXT'          , ; //MEL_ECTAG
      '!Empty(yy:_Celular:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0690'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TELEFO'          , ; //MEL_ECCAMP
      'yy:_Celular:TEXT'          , ; //MEL_ECTAG
      '!Empty(yy:_Celular:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0700'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_COMP'          , ; //MEL_ECCAMP
      '" "'          , ; //MEL_ECTAG
      '!Empty(yy:_Celular:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0750'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TIPO'          , ; //MEL_ECCAMP
      '"3"'          , ; //MEL_ECTAG
      '(yy:_Tipo:TEXT == "Comercial") .And. !Empty(yy:_Fax:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0760'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TIPO'          , ; //MEL_ECCAMP
      '"4"'          , ; //MEL_ECTAG
      '(yy:_Tipo:TEXT == "Residencial") .And. !Empty(yy:_Fax:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0770'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_PADRAO'          , ; //MEL_ECCAMP
      '"1"'          , ; //MEL_ECTAG
      '!Empty(yy:_Fax:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0780'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_DDD'          , ; //MEL_ECCAMP
      'yy:_DDDFax:TEXT'          , ; //MEL_ECTAG
      '!Empty(yy:_Fax:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0790'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_TELEFO'          , ; //MEL_ECCAMP
      'yy:_Fax:TEXT'          , ; //MEL_ECTAG
      '!Empty(yy:_Fax:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SU5'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0800'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'AGB_COMP'          , ; //MEL_ECCAMP
      '" "'          , ; //MEL_ECTAG
      '!Empty(yy:_Fax:TEXT)'          } ) //MEL_ECCOND




aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0910'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_NOME'          , ; //MEL_ECCAMP
      'ftAcento(xx:_clsUsuario:_Nome:TEXT + " " + xx:_clsUsuario:_Sobrenome:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaFísica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0920'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_NOME'          , ; //MEL_ECCAMP
      'ftAcento(xx:_clsUsuario:_Conta:_RazaoSocial:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaJurídica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0930'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_NREDUZ'          , ; //MEL_ECCAMP
      'ftAcento(xx:_clsUsuario:_Nome:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaFísica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0940'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_NREDUZ'          , ; //MEL_ECCAMP
      'ftAcento(xx:_clsUsuario:_Conta:_NomeFantasia:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaJurídica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0950'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_END'          , ; //MEL_ECCAMP
      'Upper(ftAcento(yy:_TipoLogradouro:TEXT+" "+yy:_Logradouro:TEXT+","+yy:_Numero:TEXT))'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0960'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_TIPO'          , ; //MEL_ECCAMP
      '"F"'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0970'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_BAIRRO'          , ; //MEL_ECCAMP
      'Upper(ftAcento(yy:_Bairro:TEXT))'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0975'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_MUN'          , ; //MEL_ECCAMP
      'ftAcento(Upper(yy:_Cidade:TEXT)) '          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0980'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_EST'          , ; //MEL_ECCAMP
      'Alltrim(Upper(yy:_Estado:TEXT))'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0985'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_COD_MUN'          , ; //MEL_ECCAMP
      'LJ862MUN(yy:_Estado:TEXT, ftAcento(Upper(yy:_Cidade:TEXT)))   '          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .And. !( Empty(LJ862MUN(yy:_Estado:TEXT, ftAcento(Upper(yy:_Cidade:TEXT)))) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0990'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_PESSOA'          , ; //MEL_ECCAMP
      '"F"'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaFísica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '1000'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_PESSOA'          , ; //MEL_ECCAMP
      '"J"'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaJurídica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '1110'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_CGC'          , ; //MEL_ECCAMP
      'Alltrim(xx:_clsUsuario:_Conta:_CNPJ:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaJurídica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '1120'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_CGC'          , ; //MEL_ECCAMP
      'Alltrim(xx:_clsUsuario:_Conta:_CPF:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaFísica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '1130'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_RG'          , ; //MEL_ECCAMP
      'Alltrim(xx:_clsUsuario:_Conta:_RG:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaFísica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '1140'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_INSCR'          , ; //MEL_ECCAMP
      'Alltrim(xx:_clsUsuario:_Conta:_IE:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaJurídica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '1150'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_INSCRM'          , ; //MEL_ECCAMP
      'Alltrim(xx:_clsUsuario:_Conta:_IM:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaJurídica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '1160'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_DTNASC'          , ; //MEL_ECCAMP
      'StoD(Strtran(Substr(xx:_clsUsuario:_Conta:_DataNascimento:TEXT,1,10),"-","",))'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_Tipo:TEXT == "PessoaFísica"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '1170'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_MSBLQL'          , ; //MEL_ECCAMP
      '"2"'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_ContaStatus:TEXT == "Ativo"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0180'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_MSBLQL'          , ; //MEL_ECCAMP
      '"1"'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. xx:_clsUsuario:_Conta:_ContaStatus:TEXT == "Inativo"'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '1190'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_MSBLQL'          , ; //MEL_ECCAMP
      '"2"'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega") .AND. (xx:_clsUsuario:_Conta:_ContaStatus:TEXT == "Nenhum")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '1200'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_ECSEQ'          , ; //MEL_ECCAMP
      'MEY->MEY_ECSEQ'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '1210'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_EMAIL'          , ; //MEL_ECCAMP
      'ftAcento(xx:_clsUsuario:_Email:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND






aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0010'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_CLIENTE'          , ; //MEL_ECCAMP
      'Posicione("SA1",3,xFilial("SA1")+xx:_clsPedido:_CNPJ:TEXT,"A1_COD")'          , ; //MEL_ECTAG
      '!( Empty(xx:_clsPedido:_CNPJ:TEXT) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0020'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_CLIENTE'          , ; //MEL_ECCAMP
      'Posicione("SA1",3,xFilial("SA1")+xx:_clsPedido:_CPF:TEXT,"A1_COD")'          , ; //MEL_ECTAG
      '!( Empty(xx:_clsPedido:_CPF:TEXT) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0030'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_LOJA'          , ; //MEL_ECCAMP
      'SA1->A1_LOJA'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0040'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_TIPOCLI'          , ; //MEL_ECCAMP
      '"J"'          , ; //MEL_ECTAG
      '!( Empty(xx:_clsPedido:_CNPJ:TEXT) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0050'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_TIPOCLI'          , ; //MEL_ECCAMP
      '"F"'          , ; //MEL_ECTAG
      '!( Empty(xx:_clsPedido:_CPF:TEXT) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0060'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_VEND'          , ; //MEL_ECCAMP
      'SA1->( If(Empty(A1_VEND), GetMV("MV_LJECOMA",,"000001"), A1_VEND) )'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0070'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_VLQTOT'          , ; //MEL_ECCAMP
      'Val(xx:_clsPedido:_ValorTotal:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0080'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_DESCONT'          , ; //MEL_ECCAMP
      'Val(xx:_clsPedido:_Desconto:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0090'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_VLQLIQ'          , ; //MEL_ECCAMP
      'Val(xx:_clsPedido:_ValorTotal:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0100'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_VALBRUT'          , ; //MEL_ECCAMP
      'Val(xx:_clsPedido:_ValorTotal:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0110'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_VALMERC'          , ; //MEL_ECCAMP
      'Val(xx:_clsPedido:_ValorTotal:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0120'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_PARCELA'          , ; //MEL_ECCAMP
      '1'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0130'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_CONDPG'          , ; //MEL_ECCAMP
      'SuperGetMV("MV_LJECOM6",,"010")'          , ; //MEL_ECTAG
      '(xx:_clsPedido:_FormaPgto:TEXT == "2")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0140'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_CONDPG'          , ; //MEL_ECCAMP
      'SuperGetMV("MV_LJECOM7",,"011")'          , ; //MEL_ECTAG
      '(xx:_clsPedido:_FormaPgto:TEXT == "1")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0150'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_CONDPG'          , ; //MEL_ECCAMP
      'SuperGetMV("MV_LJECOM8",,"012")'          , ; //MEL_ECTAG
      '(xx:_clsPedido:_FormaPgto:TEXT == "3")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0160'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_EMISSAO'          , ; //MEL_ECCAMP
      'StoD(Strtran(Substr(xx:_clsPedido:_Data:TEXT,1,10),"-","",))'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0170'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_DTLIM'          , ; //MEL_ECCAMP
      'Date() + SuperGetMV("MV_LJECOM2",,5)'          , ; //MEL_ECTAG
      '(xx:_clsPedido:_FormaPgto:TEXT == "2")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0175'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_DTLIM'          , ; //MEL_ECCAMP
      'Date() + SuperGetMV("MV_LJECOMB",,5)'          , ; //MEL_ECTAG
      '(xx:_clsPedido:_FormaPgto:TEXT != "2")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0180'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_IMPRIME'          , ; //MEL_ECCAMP
      '"1N        "'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0190'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_TPFRETE'          , ; //MEL_ECCAMP
      'SuperGetMV("MV_LJECOM9",,"C")'          , ; //MEL_ECTAG
      '(Val(xx:_clsPedido:_ValorFreteCobrado:TEXT) > 0)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0200'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_FRETE'          , ; //MEL_ECCAMP
      'Val(xx:_clsPedido:_ValorFreteCobrado:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0210'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_VLQDEBI'          , ; //MEL_ECCAMP
      '0'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0220'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_HORA'          , ; //MEL_ECCAMP
      '""'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0230'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_NUMMOV'          , ; //MEL_ECCAMP
      '"1"'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0240'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_ECFLAG'          , ; //MEL_ECCAMP
      '"1"'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0250'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_TRANSP'          , ; //MEL_ECCAMP
      'Posicione("SA4",4,xFilial("SA4")+StrZero(Val(xx:_clsPedido:_ServicoEntregaCodigo:TEXT),3),"A4_COD")'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0340'          , ; //MEL_ECSEQ
      'X'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'MF5_ECPEDI'          , ; //MEL_ECCAMP
      'xx:_clsPedido:_PedidoCodigo:TEXT'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0350'          , ; //MEL_ECSEQ
      'X'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'MF5_ECPEDC'          , ; //MEL_ECCAMP
      'xx:_clsPedido:_PedidoCodigoCliente:TEXT'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0360'          , ; //MEL_ECSEQ
      'X'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'MF5_ECSEQ'          , ; //MEL_ECCAMP
      'MEY->MEY_ECSEQ'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0370'          , ; //MEL_ECSEQ
      'X'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'MF5_ECCONT'          , ; //MEL_ECCAMP
      'LJ862ENDENT(SA1->(A1_FILIAL+A1_COD+A1_LOJA),ftAcento(xx:_clsPedido:_NomeDestinatario:TEXT),FtAcento(xx:_clsPedido:_TipoLogradouro:TEXT+" "+xx:_clsPedido:_Logradouro:TEXT+","+xx:_clsPedido:_Numero:TEXT),@xMens, xx:_clsPedido:_CEP:TEXT, xx:_clsPedido)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0380'          , ; //MEL_ECSEQ
      'X'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'MF5_ECENDE'          , ; //MEL_ECCAMP
      'AGA->AGA_CODIGO /*Posicionado na funcao acima LJ862ENDENT()*/'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND

aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0385'          , ; //MEL_ECSEQ
      'X'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'MF5_CLIENT'          , ; //MEL_ECCAMP
      'Lj862EnPed(SA1->A1_COD, SA1->A1_LOJA, xx:_clsPedido,@xMens) '          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND                                                                                                                                                                                             

aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0390'          , ; //MEL_ECSEQ
      'X'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'MF5_ECSTAT'          , ; //MEL_ECCAMP
      'xx:_clsPedido:_PedidoStatus:TEXT'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0400'          , ; //MEL_ECSEQ
      'X'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'MF5_ECSTAX'          , ; //MEL_ECCAMP
      'xx:_clsPedido:_PedidoStatus:TEXT'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0500'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_PRODUTO'          , ; //MEL_ECCAMP
      'yy:_CodigoInterno:TEXT'          , ; //MEL_ECTAG
      'Empty(yy:_ItemPartNumber:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0505'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_PRODUTO'          , ; //MEL_ECCAMP
      'yy:_ItemPartNumber:TEXT'          , ; //MEL_ECTAG
      '!( Empty(yy:_ItemPartNumber:TEXT) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0510'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_ITEM'          , ; //MEL_ECCAMP
      'StrZero(xItem,2)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0520'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_QUANT'          , ; //MEL_ECCAMP
      'Val(yy:_ItemQtde:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0530'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_VRUNIT'          , ; //MEL_ECCAMP
      'Lj862ItVl( Val(yy:_ItemValor:TEXT) , iiF(Empty(yy:_ItemPartNumber:TEXT), yy:_CodigoInterno:TEXT , yy:_ItemPartNumber:TEXT), Val(yy:_ItemValorFinal:TEXT)) '          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0540'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_DESC'          , ; //MEL_ECCAMP
      '0'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0550'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_VALDESC'          , ; //MEL_ECCAMP
      'Lj862itDsc(Val(yy:_ItemValorFinal:TEXT), Val(yy:_ItemValor:TEXT), iiF(Empty(yy:_ItemPartNumber:TEXT), yy:_CodigoInterno:TEXT , yy:_ItemPartNumber:TEXT) ) *  Val(yy:_ItemQtde:TEXT) '          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0560'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_TES'          , ; //MEL_ECCAMP
      'SuperGetMV("MV_LJTESPE",,"507")'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0570'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_ENTREGA'          , ; //MEL_ECCAMP
      '"3"'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0580'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_VDMOST'          , ; //MEL_ECCAMP
      '"N"'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0590'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_DESCPRO'          , ; //MEL_ECCAMP
      '0'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0600'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_ECPRESN'          , ; //MEL_ECCAMP
      'If(yy:_Presente:TEXT == "Sim","1","2")'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0610'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_ECSEDEX'          , ; //MEL_ECCAMP
      'If(Empty(yy:_Sedex:TEXT),"",yy:_Sedex:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0620'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_ECMSGPR'          , ; //MEL_ECCAMP
      'yy:_ItemMsgPresente:TEXT'          , ; //MEL_ECTAG
      '!( Empty(yy:_ItemMsgPresente:TEXT) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0625'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_LOTECTL'          , ; //MEL_ECCAMP
      '""'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0630'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_NLOTE'          , ; //MEL_ECCAMP
      '""'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0635'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_LOCAL'          , ; //MEL_ECCAMP
      '""'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0640'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_LOCALIZ'          , ; //MEL_ECCAMP
      '""'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0650'          , ; //MEL_ECSEQ
      'X'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'PRESENTESN'          , ; //MEL_ECCAMP
      'yy:_Presente:TEXT'          , ; //MEL_ECTAG
      '(yy:_Presente:TEXT == "Sim")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0660'          , ; //MEL_ECSEQ
      'X'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'PRESENTEVL'          , ; //MEL_ECCAMP
      'Val(yy:_ItemValorPresente:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Presente:TEXT == "Sim")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0670'          , ; //MEL_ECSEQ
      'X'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'PRESENTEQT'          , ; //MEL_ECCAMP
      'Val(yy:_ItemQtde:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Presente:TEXT == "Sim")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL2'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0950'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'LR_PRCTAB'          , ; //MEL_ECCAMP
      'Lj862ItVl( Val(yy:_ItemValor:TEXT) , iiF(Empty(yy:_ItemPartNumber:TEXT), yy:_CodigoInterno:TEXT , yy:_ItemPartNumber:TEXT), Val(yy:_ItemValorFinal:TEXT)) '          , ; //MEL_ECTAG
      ''          } ) //MEL_ECC


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0800'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'L4_DATA'          , ; //MEL_ECCAMP
      'StoD(Strtran(Substr(xx:_clsPedido:_Data:TEXT,1,10),"-","",))'         , ; //MEL_ECTAG
      '!( Empty(yy:_CarTID:TEXT) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0810'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI      
      'L4_DATA'          , ; //MEL_ECCAMP
      'StoD(Strtran(Substr(xx:_clsPedido:_Data:TEXT,1,10),"-","",))+SuperGetMV("MV_LJECOM2",,7)'          , ; //MEL_ECTAG
      'Empty(yy:_CarTID:TEXT)'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0820'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'L4_VALOR'          , ; //MEL_ECCAMP
      'Val(xx:_clsPedido:_ValorTotal:TEXT)'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0830'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'L4_FORMA'          , ; //MEL_ECCAMP
      '"FI"'          , ; //MEL_ECTAG
      '(xx:_clsPedido:_FormaPgto:TEXT == "2")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0840'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'L4_FORMA'          , ; //MEL_ECCAMP
      '"CC"'          , ; //MEL_ECTAG
      '(xx:_clsPedido:_FormaPgto:TEXT == "1")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0850'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'L4_FORMA'          , ; //MEL_ECCAMP
      '"CD"'          , ; //MEL_ECTAG
      '(xx:_clsPedido:_FormaPgto:TEXT == "3")'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0860'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'L4_ADMINIS'          , ; //MEL_ECCAMP
      '" "'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0880'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '1'          , ; //MEL_ECOBRI
      'L4_FORMAID'          , ; //MEL_ECCAMP
      '" "'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0890'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'L4_MOEDA'          , ; //MEL_ECCAMP
      '0'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0900'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'L4_DOCTEF'          , ; //MEL_ECCAMP
      'Right(yy:_CarOperadoraRetornoMensagem:TEXT,6)'          , ; //MEL_ECTAG
      '!( Empty(yy:_CarOperadoraRetornoMensagem:TEXT) )'          } ) //MEL_ECCOND




aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0910'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'L4_AUTORIZ'          , ; //MEL_ECCAMP
      'yy:_CarAutorizacaoCodigo:TEXT'          , ; //MEL_ECTAG
      '!( Empty(yy:_CarTID:TEXT) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0920'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'L4_NUMCART'          , ; //MEL_ECCAMP
      'yy:_Numero:TEXT'          , ; //MEL_ECTAG
      '!( Empty(yy:_CarTID:TEXT) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0930'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'L4_CGC'          , ; //MEL_ECCAMP
      'yy:_CarCPFCNPJ:TEXT'          , ; //MEL_ECTAG
      '!( Empty(yy:_CarTID:TEXT) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0940'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'L4_NOMECLI'          , ; //MEL_ECCAMP
      'yy:_Titular:TEXT'          , ; //MEL_ECTAG
      '!( Empty(yy:_CarTID:TEXT) )'          } ) //MEL_ECCOND



aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL4'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0960'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E2'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'L4_NSUTEF'          , ; //MEL_ECCAMP
      'Right(yy:_CarOperadoraRetornoMensagem:TEXT,6)'          , ; //MEL_ECTAG
      '!( Empty(yy:_CarOperadoraRetornoMensagem:TEXT) )'          } ) //MEL_ECCOND


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0055'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_COMPLEM'          , ; //MEL_ECCAMP
      'Upper(ftAcento(yy:_Complemento:TEXT))'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Contato")'          } ) //MEL_ECCOND

aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0955'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_COMPLEM'          , ; //MEL_ECCAMP
      'Upper(ftAcento(yy:_Complemento:TEXT))'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND  
      
      
aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0071'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_CEP'          , ; //MEL_ECCAMP
      'Upper(yy:_CEP:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Contato")'          } ) //MEL_ECCOND      
      
aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0971'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_CEP'          , ; //MEL_ECCAMP
      'Upper(yy:_CEP:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND    


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0077'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_PAIS'          , ; //MEL_ECCAMP
      '"105"'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Contato")'          } ) //MEL_ECCOND    
      
 aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0977'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_PAIS'          , ; //MEL_ECCAMP
      '"105"'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND  
      
      
aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0241'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_CODPAIS'          , ; //MEL_ECCAMP
      '"01058"'          , ; //MEL_ECTAG
      ''          } ) //MEL_ECCOND 
      
      
      
aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '1241'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_CODPAIS'          , ; //MEL_ECCAMP
      '"01058"'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND       
      

aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0093'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_DDD'          , ; //MEL_ECCAMP
      'yy:_DDD1:TEXT'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Contato")'          } ) //MEL_ECCOND 
      
      
      
aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0993'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_DDD'          , ; //MEL_ECCAMP
      'yy:_DDD1:TEXT'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND          
       

aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0095'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E1'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_TEL'          , ; //MEL_ECCAMP
      'StrTran(yy:_Telefone1:TEXT,"-")'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Contato")'          } ) //MEL_ECCOND 
      
      
      
aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0995'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_TEL'          , ; //MEL_ECCAMP
      'StrTran(yy:_Telefone1:TEXT,"-")'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND  


      
aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'CLIENTE'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'XA1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0997'          , ; //MEL_ECSEQ
      'M'          , ; //MEL_ECTIPO
      'E3'          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'A1_CONTATO'          , ; //MEL_ECCAMP
      'ftAcento(yy:_Nome:TEXT)'          , ; //MEL_ECTAG
      '(yy:_Finalidade:TEXT == "Entrega")'          } ) //MEL_ECCOND  


aAdd( aMEL, { ;
      xFilial('MEL')           , ; //MEL_FILIAL
      'PEDIDO'          , ; //MEL_ECWS
      'LISTARNOVOS'          , ; //MEL_ECMETO
      'SL1'          , ; //MEL_ECALIA
      'A'          , ; //MEL_ECFLAG
      '0215'          , ; //MEL_ECSEQ
      'A'          , ; //MEL_ECTIPO
      ''          , ; //MEL_ECESTR
      '2'          , ; //MEL_ECOBRI
      'LQ_TRANSP'          , ; //MEL_ECCAMP
      'Posicione("SA4",4,xFilial("SA4")+PadL(xx:_clsPedido:_ServicoEntregaCodigo:TEXT, SA4->(TamSx3("A4_ECSERVI")[1]), "0"), "A4_COD")'          , ; //MEL_ECTAG
      '!Empty(xx:_clsPedido:_ServicoEntregaCodigo:TEXT)'          } ) //MEL_ECCOND  


//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aMEL ) )

DbSelectArea( "MEL" )
DbSetOrder( 1 )

For nI := 1 To Len( aMEL )
	
	lInclui := !( MEL->( DbSeek(aMEL[nI][1] + PadR(aMEL[nI][2],TamSX3(aEstrut[2])[1]) + PadR(aMEL[nI][3],TamSX3(aEstrut[3])[1]) + PadR(aMEL[nI][5],TamSX3(aEstrut[5])[1]) + aMEL[nI][6]) ) )
    
	RecLock( "MEL", lInclui )
	For nJ := 1 To Len( aEstrut )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aMEL[nI][nJ] )
		EndIf
	Next nJ
	dbCommit()
	MsUnLock()

	cTexto += STR0102 + aMEL[nI][1] + "/" + aMEL[nI][2]  + CRLF //"Foi incluída a pasta "

	oProcess:IncRegua2( STR0106 ) //"Atualizando Arquivos (MEL)..."

	//EndIf

Next nI

cTexto += CRLF + STR0050 + " MEL" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aMEL )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuMF1 º Autor ³ TOTVS Protheus     º Data ³  28/03/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do MF1 - Tabela de     ³±±
±±º          ³ Configuracao de Importacao do e-Commerce                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuMF1   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FSAtuMF1( cTexto )
Local aEstrut   := {}          
Local aMF1      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local cSeqAtu	  := "" //Soma atual
Local lInclui   := .T.

cTexto  += STR0043 + " MF1" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { 'MF1_FILIAL','MF1_ECFLAG','MF1_ECTARF','MF1_ECSEQ','MF1_ECWS','MF1_ECORD','MF1_ECFVAL','MF1_ECMET1','MF1_ECCND1','MF1_ECRET1','MF1_ECMET2','MF1_ECCND2','MF1_ECRET2','MF1_ECDESC','MF1_ECFUNC','MF1_ECQRY','MF1_ECPARM','MF1_ECALIA','MF1_ECIND','MF1_ECDTEX','MF1_ECCNDX','MF1_ECINTR' }

//
// Tabela MF1
//

aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0010'          , ; //MF1_ECSEQ
      'FABRICANTE'          , ; //MF1_ECWS
      '01'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'SALVAR'          , ; //MF1_ECMET1
      '(oObj:oWSSalvarResult:nCodigo == 1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSSalvarResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSSalvarResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSSalvarResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSSalvarResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSSalvarResult:oWSLista:oWSclsFabricante[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"CodigoInterno: " + oObj:oWSSalvarResult:oWSLista:oWSclsFabricante[1]:cCodigoInterno'+Chr(13)+Chr(10)+'"Nome: " + oObj:oWSSalvarResult:oWSLista:oWSclsFabricante[1]:cNome'+Chr(13)+Chr(10)+'"FabricanteStatus: " + oObj:oWSSalvarResult:oWSLista:oWSclsFabricante[1]:oWSFabricanteStatus:Value'          , ; //MF1_ECRET1
      'EXCLUIR'          , ; //MF1_ECMET2
      '(oObj:oWSExcluirResult:nCodigo == 1)'          , ; //MF1_ECCND2
      '"Acao: " + oObj:oWSExcluirResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSExcluirResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSExcluirResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSExcluirResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSExcluirResult:oWSLista:oWSclsFabricante[1]:nLojaCodigo))'+Chr(13)+Chr(10)+'"CodigoInterno: " + oObj:oWSExcluirResult:oWSLista:oWSclsFabricante[1]:cCodigoInterno'+Chr(13)+Chr(10)+'"Nome: " +  oObj:oWSExcluirResult:oWSLista:oWSclsFabricante[1]:cNome'+Chr(13)+Chr(10)+'"FabricanteStatus: " + oObj:oWSExcluirResult:oWSLista:oWSclsFabricante[1]:oWSFabricanteStatus:Value'          , ; //MF1_ECRET2
      'Exportacao Fornecedores'          , ; //MF1_ECDESC
      ''          , ; //MF1_ECFUNC
      "SELECT SA2.R_E_C_N_O_ SA2RECNO"+Chr(13)+Chr(10)+"FROM __SA2 SA2"+Chr(13)+Chr(10)+"WHERE SA2.A2_FILIAL=  __FILIALSA2 "+Chr(13)+Chr(10)+"AND   SA2.A2_ECFLAG <> ' '"+Chr(13)+Chr(10)+"AND   SA2.A2_ECDTEX = ' '"+Chr(13)+Chr(10)+"AND   SA2.A2_COD >= __PARAM01"+Chr(13)+Chr(10)+"AND   SA2.A2_COD <=  __PARAM02"+Chr(13)+Chr(10)+"GROUP BY SA2.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"      ","ZZZZZZ"'          , ; //MF1_ECPARM
      'SA2'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      'A2_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0020'          , ; //MF1_ECSEQ
      'CATEGORIA'          , ; //MF1_ECWS
      '01'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'SALVAR'          , ; //MF1_ECMET1
      '(oObj:oWSSalvarResult:nCodigo == 1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSSalvarResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSSalvarResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSSalvarResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSSalvarResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSSalvarResult:oWSLista:oWSclsCategoria[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"CodigoInterno: " + oObj:oWSSalvarResult:oWSLista:oWSclsCategoria[1]:cCategoriaCodigoInterno'+Chr(13)+Chr(10)+'"Nome: " + oObj:oWSSalvarResult:oWSLista:oWSclsCategoria[1]:cNome'+Chr(13)+Chr(10)+'"PaiInterno:	" + oObj:oWSSalvarResult:oWSLista:oWSclsCategoria[1]:cPaiInterno'+Chr(13)+Chr(10)+'"CategoriaStatus: " + oObj:oWSSalvarResult:oWSLista:oWSclsCategoria[1]:oWSCategoriaStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Exportacao Categorias'          , ; //MF1_ECDESC
      ''          , ; //MF1_ECFUNC
      "SELECT ACU.R_E_C_N_O_ ACURECNO"+Chr(13)+Chr(10)+"FROM __ACU ACU"+Chr(13)+Chr(10)+"WHERE ACU.ACU_ECDTEX = ''	"+Chr(13)+Chr(10)+"AND   ACU.ACU_ECFLAG <> ''"+Chr(13)+Chr(10)+"AND   ACU.ACU_FILIAL= __FILIALACU"+Chr(13)+Chr(10)+"AND   ACU.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)+"ORDER BY ACU_CODPAI ASC"          , ; //MF1_ECQRY
      '"      ","ZZZZZZ"'          , ; //MF1_ECPARM
      'ACU'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      'ACU_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0040'          , ; //MF1_ECSEQ
      'PRODUTO'          , ; //MF1_ECWS
      '01'          , ; //MF1_ECORD
      'LJ861LOCAL(@x)'          , ; //MF1_ECFVAL
      'SALVAR'          , ; //MF1_ECMET1
      '(oObj:oWSSalvarResult:nCodigo==1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSSalvarResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSSalvarResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSSalvarResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSSalvarResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSSalvarResult:oWSLista:oWSclsProduto[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"CodigoInterno: " + oObj:oWSSalvarResult:oWSLista:oWSclsProduto[1]:cProdutoCodigoInterno'+Chr(13)+Chr(10)+'"Nome: " + oObj:oWSSalvarResult:oWSLista:oWSclsProduto[1]:cNome'+Chr(13)+Chr(10)+'"ProdutoStatus: " + oObj:oWSSalvarResult:oWSLista:oWSclsProduto[1]:oWSProdutoStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Exportacao Produtos'          , ; //MF1_ECDESC
      'LJ861SA5()'          , ; //MF1_ECFUNC
      "SELECT SB1.R_E_C_N_O_ SB1RECNO, "+Chr(13)+Chr(10)+"SB5.R_E_C_N_O_ SB5RECNO,"+Chr(13)+Chr(10)+"SA5.R_E_C_N_O_ SA5RECNO"+Chr(13)+Chr(10)+"FROM __SB1 SB1, __SB5 SB5, __SA5 SA5, __SA2 SA2, __SB0 SB0"+Chr(13)+Chr(10)+"WHERE SB1.B1_COD     = SB5.B5_COD"+Chr(13)+Chr(10)+"AND   SB1.B1_COD     = SA5.A5_PRODUTO"+Chr(13)+Chr(10)+"AND   SB1.B1_COD     =  SB0.B0_COD"+Chr(13)+Chr(10)+"AND   SA2.A2_COD     = SA5.A5_FORNECE"+Chr(13)+Chr(10)+"AND   SA2.A2_LOJA    = SA5.A5_LOJA"+Chr(13)+Chr(10)+"AND   SB0.B0_FILIAL  = __FILIALSB0 "+Chr(13)+Chr(10)+"AND   SB1.B1_FILIAL  = __FILIALSB1"+Chr(13)+Chr(10)+"AND   SB5.B5_FILIAL  = __FILIALSB5"+Chr(13)+Chr(10)+;
      "AND   SA5.A5_FILIAL  = __FILIALSA5"+Chr(13)+Chr(10)+"AND   SA2.A2_FILIAL  = __FILIALSA2"+Chr(13)+Chr(10)+"AND   ((SB1.B1_PRODPAI = '') OR (SB1.B1_PRODPAI = SB1.B1_COD)) "+Chr(13)+Chr(10)+"AND   SB0.B0_PRV__XMV01 > 0"+Chr(13)+Chr(10)+"AND   SB5.B5_ECDTEX  = ''"+Chr(13)+Chr(10)+"AND   SB5.B5_ECFLAG <> ''"+Chr(13)+Chr(10)+"AND   SA2.A2_ECFLAG <> ''"+Chr(13)+Chr(10)+"AND   SA5.A5_ECFLAG <> ''"+Chr(13)+Chr(10)+"AND   SB0.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)+"AND   SB1.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)+"AND   SB5.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)+"AND   SA5.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)+"AND   SA2.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)+"AND   SB1.B1_COD >= __PARAM01"+Chr(13)+Chr(10)+;
      "AND   SB1.B1_COD <= __PARAM02"+Chr(13)+Chr(10)+"GROUP BY SB1.R_E_C_N_O_, SB5.R_E_C_N_O_, SA5.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"               ","ZZZZZZZZZZZZZZZ"'          , ; //MF1_ECPARM
      'SB5|SB1|SA5|SA2|SB0'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      'B5_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0050'          , ; //MF1_ECSEQ
      'PRODUTO'          , ; //MF1_ECWS
      '02'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'ALTERARPRECO'          , ; //MF1_ECMET1
      '(oObj:oWSAlterarPrecoResult:nCodigo==1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSAlterarPrecoResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSAlterarPrecoResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSAlterarPrecoResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSAlterarPrecoResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSAlterarPrecoResult:oWSLista:oWSclsProduto[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"Status: " + oObj:oWSAlterarPrecoResult:oWSLista:oWSclsProduto[1]:oWSProdutoStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Alteracao de Preco do Produto'          , ; //MF1_ECDESC
      'LJ861PRV()'          , ; //MF1_ECFUNC
      "SELECT SB0.R_E_C_N_O_ SB0RECNO, "+Chr(13)+Chr(10)+"SB5.R_E_C_N_O_ SB5RECNO,"+Chr(13)+Chr(10)+"SB1.R_E_C_N_O_ SB1RECNO"+Chr(13)+Chr(10)+"FROM __SB1 SB1, __SB5 SB5, __SB0 SB0, __SA5 SA5, __SA2 SA2"+Chr(13)+Chr(10)+"WHERE SB1.B1_COD     =  SB0.B0_COD"+Chr(13)+Chr(10)+"AND   SB1.B1_COD     =  SB5.B5_COD"+Chr(13)+Chr(10)+"AND   SB1.B1_COD     =  SA5.A5_PRODUTO "+Chr(13)+Chr(10)+"AND   SA5.A5_FORNECE =  SA2.A2_COD"+Chr(13)+Chr(10)+"AND   SA5.A5_LOJA    =  SA2.A2_LOJA"+Chr(13)+Chr(10)+;
      "AND   SB1.B1_FILIAL  =  __FILIALSB1"+Chr(13)+Chr(10)+"AND   SB0.B0_FILIAL  =  __FILIALSB0"+Chr(13)+Chr(10)+"AND   SB5.B5_FILIAL  =  __FILIALSB5"+Chr(13)+Chr(10)+"AND   SA5.A5_FILIAL  =  __FILIALSA5"+Chr(13)+Chr(10)+"AND   SA2.A2_FILIAL  =  __FILIALSA2"+Chr(13)+Chr(10)+"AND ((SB1.B1_PRODPAI =  '') OR (SB1.B1_PRODPAI = SB1.B1_COD)) "+Chr(13)+Chr(10)+"AND   SA2.A2_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND   SA5.A5_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND   SB5.B5_ECFLAG  <> ''"+Chr(13)+Chr(10)+;
      "AND   SB5.B5_ECSEQ   <> ''"+Chr(13)+Chr(10)+"AND   SB0.B0_PRV__XMV01 > 0"+Chr(13)+Chr(10)+"AND   SB0.B0_PRV__XMV01 <> SB0.B0_ECPRV"+Chr(13)+Chr(10)+"AND   SB0.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+"AND   SB1.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+"AND   SA5.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+"AND   SB5.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+"AND   SA2.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+"AND   SB0.B0_COD     >= __PARAM01"+Chr(13)+Chr(10)+"AND   SB0.B0_COD     <= __PARAM02"+Chr(13)+Chr(10)+"GROUP BY SB0.R_E_C_N_O_, SB5.R_E_C_N_O_, SB1.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"               ","ZZZZZZZZZZZZZZZ"'          , ; //MF1_ECPARM
      'SB0|SB5|SA5|SB1|SA2'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      ''          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0060'          , ; //MF1_ECSEQ
      'SKU'          , ; //MF1_ECWS
      '01'          , ; //MF1_ECORD
      'LJ861LOCAL(@x)'          , ; //MF1_ECFVAL
      'SALVAR'          , ; //MF1_ECMET1
      '(oObj:oWSSalvarResult:nCodigo==1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSSalvarResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSSalvarResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSSalvarResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSSalvarResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSSalvarResult:oWSLista:oWSclsProdutoCaracteristica[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"SkuStatus: " + oObj:oWSSalvarResult:oWSLista:oWSclsProdutoCaracteristica[1]:oWSProdutoCaracteristicaStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Exportacao Produto Filho'          , ; //MF1_ECDESC
      'LJ861SKU()'          , ; //MF1_ECFUNC
      "SELECT SB0.R_E_C_N_O_ SB0RECNO, SB1.R_E_C_N_O_ SB1RECNO,SB5.R_E_C_N_O_ SB5RECNO"+Chr(13)+Chr(10)+;
      "FROM __SB1 SB1 LEFT OUTER JOIN __SB5 SB5 ON (SB1.B1_PRODPAI = SB5.B5_COD), __SA5 SA5, __SB0 SB0, __SA2 SA2"+Chr(13)+Chr(10)+;
      "WHERE  SB1.B1_FILIAL  =  __FILIALSB1 "+Chr(13)+Chr(10)+;
      "AND  SB0.B0_FILIAL  =  __FILIALSB0 "+Chr(13)+Chr(10)+;
      "AND  SB5.B5_FILIAL  =  __FILIALSB5 "+Chr(13)+Chr(10)+;
      "AND  SA5.A5_FILIAL  =  __FILIALSA5 "+Chr(13)+Chr(10)+;
      "AND  SA2.A2_FILIAL  =  __FILIALSA2"+Chr(13)+Chr(10)+;
      "AND  SB1.B1_PRODPAI <> '' "+Chr(13)+Chr(10)+;
      "AND  SA2.A2_ECFLAG  <> ''"+Chr(13)+Chr(10)+;
      "AND  SA5.A5_ECFLAG  <> ''"+Chr(13)+Chr(10)+;
      "AND  SB5.B5_ECFLAG  <> '' "+Chr(13)+Chr(10)+;
      "AND  SB5.B5_ECSEQ   <> ''"+Chr(13)+Chr(10)+;
      "AND  SB5.B5_COD     =  SA5.A5_PRODUTO"+Chr(13)+Chr(10)+;
      "AND  SA5.A5_FORNECE =  SA2.A2_COD"+Chr(13)+Chr(10)+;
      "AND  SA5.A5_LOJA    =  SA2.A2_LOJA"+Chr(13)+Chr(10)+;
      "AND  SB1.B1_COD     =  SB0.B0_COD"+Chr(13)+Chr(10)+;
      "AND  SB0.B0_ECFLAG <>  '' "+Chr(13)+Chr(10)+;
      "AND  SB0.B0_ECDTEX  =  '' "+Chr(13)+Chr(10)+;
      "AND  SB0.B0_PRV__XMV01 > 0"+Chr(13)+Chr(10)+;
      "AND  SB0.B0_ECSEQ   =  ''"+Chr(13)+Chr(10)+;
      "AND  SB0.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+;
      "AND  SB1.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+;
      "AND  SB5.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+;
      "AND  SA5.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+;
      "AND  SA2.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+;
      "AND  SB1.B1_COD     >= __PARAM01 "+Chr(13)+Chr(10)+;
      "AND  SB1.B1_COD     <= __PARAM02"+Chr(13)+Chr(10)+;
      "GROUP BY SB0.R_E_C_N_O_, SB5.R_E_C_N_O_, SB1.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"               ","ZZZZZZZZZZZZZZZ"'          , ; //MF1_ECPARM
      'SB1|SB5|SA5|SB0|SA2'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      'B0_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0070'          , ; //MF1_ECSEQ
      'SKU'          , ; //MF1_ECWS
      '02'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'EXCLUIR'          , ; //MF1_ECMET1
      '(oObj:oWSExcluirResult:nCodigo == 1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSExcluirResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSExcluirResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSExcluirResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSExcluirResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSExcluirResult:oWSLista:oWSclsProdutoCaracteristica[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"SkuStatus: " + oObj:oWSExcluirResult:oWSLista:oWSclsProdutoCaracteristica[1]:oWSProdutoCaracteristicaStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Exclusao Produto Filho'          , ; //MF1_ECDESC
      ''          , ; //MF1_ECFUNC
      "SELECT SB0.R_E_C_N_O_ SB0RECNO, SB1.R_E_C_N_O_ SB1RECNO,SB5.R_E_C_N_O_ SB5RECNO"+Chr(13)+Chr(10)+;
      "FROM __SB1 SB1 LEFT OUTER JOIN __SB5 SB5 ON (SB1.B1_PRODPAI = SB5.B5_COD), __SA5 SA5, __SB0 SB0, __SA2 SA2"+Chr(13)+Chr(10)+;
      "WHERE  SB1.B1_FILIAL  =  __FILIALSB1 "+Chr(13)+Chr(10)+;
      "AND  SB0.B0_FILIAL  =  __FILIALSB0 "+Chr(13)+Chr(10)+;
      "AND  SB5.B5_FILIAL  =  __FILIALSB5 "+Chr(13)+Chr(10)+;
      "AND  SA5.A5_FILIAL  =  __FILIALSA5 "+Chr(13)+Chr(10)+;
      "AND  SA2.A2_FILIAL  =  __FILIALSA2"+Chr(13)+Chr(10)+;
      "AND  SB1.B1_PRODPAI <> '' "+Chr(13)+Chr(10)+;
      "AND  SA2.A2_ECFLAG  <> ''"+Chr(13)+Chr(10)+;
      "AND  SA5.A5_ECFLAG  <> ''"+Chr(13)+Chr(10)+;
      "AND  SB5.B5_ECFLAG  <> '' "+Chr(13)+Chr(10)+;
      "AND  SB5.B5_ECSEQ   <> ''"+Chr(13)+Chr(10)+;
      "AND  SB5.B5_COD     =  SA5.A5_PRODUTO"+Chr(13)+Chr(10)+;
      "AND  SA5.A5_FORNECE =  SA2.A2_COD"+Chr(13)+Chr(10)+;
      "AND  SA5.A5_LOJA    =  SA2.A2_LOJA"+Chr(13)+Chr(10)+;
      "AND  SB1.B1_COD     =  SB0.B0_COD"+Chr(13)+Chr(10)+;   
      "AND  SB0.B0_ECFLAG  <>  '' "+Chr(13)+Chr(10)+;
      "AND  SB0.B0_ECDTEX  =  '' "+Chr(13)+Chr(10)+;
      "AND  SB0.D_E_L_E_T_ <>  ''"+Chr(13)+Chr(10)+;
      "AND  SB1.D_E_L_E_T_ <>  ''"+Chr(13)+Chr(10)+;
      "AND  SB1.B1_COD     >= __PARAM01 "+Chr(13)+Chr(10)+;
      "AND  SB1.B1_COD     <= __PARAM02"+Chr(13)+Chr(10)+;
      "GROUP BY SB0.R_E_C_N_O_, SB5.R_E_C_N_O_, SB1.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"               ","ZZZZZZZZZZZZZZZ"'          , ; //MF1_ECPARM
      'SB0|SB5|SA5|SB1|SA2'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      'B0_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0080'          , ; //MF1_ECSEQ
      'SKU'          , ; //MF1_ECWS
      '03'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'ALTERARSTATUS'          , ; //MF1_ECMET1
      '(oObj:oWSAlterarStatusResult:nCodigo==1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSAlterarStatusResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSAlterarStatusResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSAlterarStatusResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSAlterarStatusResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSAlterarStatusResult:oWSLista:oWSclsProdutoCaracteristica[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"SkuStatus: " + oObj:oWSAlterarStatusResult:oWSLista:oWSclsProdutoCaracteristica[1]:oWSProdutoCaracteristicaStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Status do Produto Filho'          , ; //MF1_ECDESC
      'LJ861STATS()'          , ; //MF1_ECFUNC
      "SELECT SB0.R_E_C_N_O_ SB0RECNO, SB1.R_E_C_N_O_ SB1RECNO,SB5.R_E_C_N_O_ SB5RECNO"+Chr(13)+Chr(10)+"FROM __SB1 SB1 LEFT OUTER JOIN __SB5 SB5 ON (SB1.B1_PRODPAI = SB5.B5_COD), __SA5 SA5, __SB0 SB0, __SA2 SA2"+Chr(13)+Chr(10)+"WHERE  SB1.B1_FILIAL  =  __FILIALSB1 "+Chr(13)+Chr(10)+"AND  SB0.B0_FILIAL  =  __FILIALSB0 "+Chr(13)+Chr(10)+"AND  SB5.B5_FILIAL  =  __FILIALSB5 "+Chr(13)+Chr(10)+"AND  SA5.A5_FILIAL  =  __FILIALSA5 "+Chr(13)+Chr(10)+"AND  SA2.A2_FILIAL  =  __FILIALSA2"+Chr(13)+Chr(10)+"AND  SB1.B1_PRODPAI <> '' "+Chr(13)+Chr(10)+;
      "AND  SA2.A2_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND  SA5.A5_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND  SB5.B5_ECFLAG  <> '' "+Chr(13)+Chr(10)+"AND  SB5.B5_ECSEQ   <> ''"+Chr(13)+Chr(10)+"AND  SB5.B5_COD     =  SA5.A5_PRODUTO"+Chr(13)+Chr(10)+"AND  SB1.B1_COD     =  SB0.B0_COD"+Chr(13)+Chr(10)+"AND  SB0.B0_PRV__XMV01 > 0"+Chr(13)+Chr(10)+"AND  SB0.B0_ECFLAG <> SB0.B0_ECFLAX"+Chr(13)+Chr(10)+"AND  SA5.A5_FORNECE =  SA2.A2_COD"+Chr(13)+Chr(10)+"AND  SA5.A5_LOJA    =  SA2.A2_LOJA"+Chr(13)+Chr(10)+"AND  SB0.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+"AND  SB1.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+;
      "AND  SB5.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+"AND  SA5.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+"AND  SA2.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+"AND  SB1.B1_COD     >= __PARAM01 "+Chr(13)+Chr(10)+"AND  SB1.B1_COD     <= __PARAM02"+Chr(13)+Chr(10)+"GROUP BY SB0.R_E_C_N_O_, SB5.R_E_C_N_O_, SB1.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"               ","ZZZZZZZZZZZZZZZ"'          , ; //MF1_ECPARM
      'SB0|SB5|SA5|SB1|SA2'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      ''          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0090'          , ; //MF1_ECSEQ
      'SKU'          , ; //MF1_ECWS
      '04'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'ALTERARPRECO'          , ; //MF1_ECMET1
      '(oObj:oWSAlterarPrecoResult:nCodigo==1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSAlterarPrecoResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSAlterarPrecoResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSAlterarPrecoResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSAlterarPrecoResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSAlterarPrecoResult:oWSLista:oWSclsProdutoCaracteristica[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"SkuStatus: " + oObj:oWSAlterarPrecoResult:oWSLista:oWSclsProdutoCaracteristica[1]:oWSProdutoCaracteristicaStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Exportacao Preco Produto Filho'          , ; //MF1_ECDESC
      'LJ861PRV()'          , ; //MF1_ECFUNC
      "SELECT SB0.R_E_C_N_O_ SB0RECNO, "+Chr(13)+Chr(10)+;
      "SB5.R_E_C_N_O_ SB5RECNO,"+Chr(13)+Chr(10)+;
      "SB1.R_E_C_N_O_ SB1RECNO"+Chr(13)+Chr(10)+;
      "FROM __SB1 SB1 LEFT OUTER JOIN __SB5 SB5 ON (SB1.B1_PRODPAI = SB5.B5_COD), __SB0 SB0, __SA5 SA5, __SA2 SA2"+Chr(13)+Chr(10)+;
      "WHERE SB1.B1_COD     = SB0.B0_COD"+Chr(13)+Chr(10)+;
      "AND   SB5.B5_COD     = SA5.A5_PRODUTO "+Chr(13)+Chr(10)+;
      "AND   SA5.A5_FORNECE = SA2.A2_COD"+Chr(13)+Chr(10)+;
      "AND   SA5.A5_LOJA    = SA2.A2_LOJA"+Chr(13)+Chr(10)+;
      "AND   SB1.B1_FILIAL  = __FILIALSB1"+Chr(13)+Chr(10)+;
      "AND   SB0.B0_FILIAL  = __FILIALSB0"+Chr(13)+Chr(10)+;
      "AND   SB5.B5_FILIAL  = __FILIALSB5"+Chr(13)+Chr(10)+;
      "AND   SA5.A5_FILIAL  = __FILIALSA5"+Chr(13)+Chr(10)+;
      "AND   SA2.A2_FILIAL  = __FILIALSA2"+Chr(13)+Chr(10)+;
      "AND   SA2.A2_ECFLAG  <> ''"+Chr(13)+Chr(10)+;
      "AND   SA5.A5_ECFLAG  <> ''"+Chr(13)+Chr(10)+;
      "AND   SB5.B5_ECFLAG  <> ''"+Chr(13)+Chr(10)+;
      "AND   SB5.B5_ECSEQ   <> ''"+Chr(13)+Chr(10)+;
      "AND   SB1.B1_PRODPAI <> '' "+Chr(13)+Chr(10)+;
      "AND   SB0.B0_ECFLAG  <>  '' "+Chr(13)+Chr(10)+;
      "AND   SB0.B0_COD     >= __PARAM01"+Chr(13)+Chr(10)+;
      "AND   SB0.B0_COD     <= __PARAM02"+Chr(13)+Chr(10)+;
      "AND   SB0.B0_PRV__XMV01 > 0"+Chr(13)+Chr(10)+;
      "AND   SB0.B0_PRV__XMV01 <> SB0.B0_ECPRV"+Chr(13)+Chr(10)+;
      "AND   SB0.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)+;
      "AND   SB1.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)+;
      "AND   SA5.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)+;
      "AND   SB5.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)+;
      "AND   SA2.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+;
      "GROUP BY SB0.R_E_C_N_O_, SB5.R_E_C_N_O_, SB1.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"               ","ZZZZZZZZZZZZZZZ"'          , ; //MF1_ECPARM
      'SB0|SB5|SA5|SB1|SA2'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      ''          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0100'          , ; //MF1_ECSEQ
      'PRODUTO'          , ; //MF1_ECWS
      '03'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'EXCLUIR'          , ; //MF1_ECMET1
      '(oObj:oWSExcluirResult:nCodigo == 1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSExcluirResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSExcluirResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSExcluirResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSExcluirResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSExcluirResult:oWSLista:oWSclsProduto[1]:nLojaCodigo))'+Chr(13)+Chr(10)+'"CodigoInterno: " + oObj:oWSExcluirResult:oWSLista:oWSclsProduto[1]:cProdutoCodigoInterno'+Chr(13)+Chr(10)+'"Nome: " +  oObj:oWSExcluirResult:oWSLista:oWSclsProduto[1]:cNome'+Chr(13)+Chr(10)+'"ProdutoStatus: " + oObj:oWSExcluirResult:oWSLista:oWSclsProduto[1]:oWSProdutoStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Exclusao de Produtos'          , ; //MF1_ECDESC
      ''          , ; //MF1_ECFUNC
      "SELECT SB1.R_E_C_N_O_ SB1RECNO, "+Chr(13)+Chr(10)+"SB5.R_E_C_N_O_ SB5RECNO"+Chr(13)+Chr(10)+"FROM __SB1 SB1, __SB5 SB5, __SA5 SA5, __SA2 SA2"+Chr(13)+Chr(10)+"WHERE SB1.B1_COD     =  SB5.B5_COD"+Chr(13)+Chr(10)+"AND   SB5.B5_COD     =  SA5.A5_PRODUTO "+Chr(13)+Chr(10)+"AND   SA5.A5_FORNECE =  SA2.A2_COD"+Chr(13)+Chr(10)+"AND   SA5.A5_LOJA    =  SA2.A2_LOJA"+Chr(13)+Chr(10)+"AND   SB1.B1_FILIAL  =  __FILIALSB1"+Chr(13)+Chr(10)+"AND   SB5.B5_FILIAL  =  __FILIALSB5"+Chr(13)+Chr(10)+"AND   SA5.A5_FILIAL  =  __FILIALSA5"+Chr(13)+Chr(10)+"AND   SA2.A2_FILIAL  =  __FILIALSA2"+Chr(13)+Chr(10)+"AND   ((SB1.B1_PRODPAI  = '') OR (SB1.B1_PRODPAI = SB1.B1_COD)) "+Chr(13)+Chr(10)+;
      "AND   SB5.B5_ECDTEX  =  ''"+Chr(13)+Chr(10)+"AND   SA2.A2_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND   SA5.A5_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND   SB5.B5_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND   SB5.B5_ECSEQ   <> ''"+Chr(13)+Chr(10)+"AND   SB1.D_E_L_E_T_ <> ''"+Chr(13)+Chr(10)+"AND   SB5.D_E_L_E_T_ <> ''"+Chr(13)+Chr(10)+"AND   SB1.B1_COD >= __PARAM01"+Chr(13)+Chr(10)+"AND   SB1.B1_COD <= __PARAM02"+Chr(13)+Chr(10)+"GROUP BY SB1.R_E_C_N_O_, SB5.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"               ","ZZZZZZZZZZZZZZZ"'          , ; //MF1_ECPARM
      'SB5|SB1|SA5|SA2'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      'B5_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0110'          , ; //MF1_ECSEQ
      'PRODUTO'          , ; //MF1_ECWS
      '04'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'EXCLUIR'          , ; //MF1_ECMET1
      '(oObj:oWSExcluirResult:nCodigo == 1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSExcluirResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSExcluirResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSExcluirResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSExcluirResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSExcluirResult:oWSLista:oWSclsProduto[1]:nLojaCodigo))'+Chr(13)+Chr(10)+'"CodigoInterno: " + oObj:oWSExcluirResult:oWSLista:oWSclsProduto[1]:cProdutoCodigoInterno'+Chr(13)+Chr(10)+'"Nome: " +  oObj:oWSExcluirResult:oWSLista:oWSclsProduto[1]:cNome'+Chr(13)+Chr(10)+'"ProdutoStatus: " + oObj:oWSExcluirResult:oWSLista:oWSclsProduto[1]:oWSProdutoStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Exclusao pela amarracao Fornec'          , ; //MF1_ECDESC
      'LJ861PRD()'          , ; //MF1_ECFUNC
      "SELECT SA5.R_E_C_N_O_ SA5RECNO,"+Chr(13)+Chr(10)+"SB1.R_E_C_N_O_ SB1RECNO, "+Chr(13)+Chr(10)+"SB5.R_E_C_N_O_ SB5RECNO"+Chr(13)+Chr(10)+"FROM __SA5 SA5, __SB1 SB1, __SB5 SB5, __SA2 SA2"+Chr(13)+Chr(10)+"WHERE SA5.A5_PRODUTO = SB5.B5_COD"+Chr(13)+Chr(10)+"AND   SA5.A5_PRODUTO = SB1.B1_COD     "+Chr(13)+Chr(10)+"AND   SA5.A5_FORNECE = SA2.A2_COD"+Chr(13)+Chr(10)+"AND   SA5.A5_LOJA    = SA2.A2_LOJA"+Chr(13)+Chr(10)+"AND   SB1.B1_FILIAL  = __FILIALSB1"+Chr(13)+Chr(10)+"AND   SB5.B5_FILIAL  = __FILIALSB5"+Chr(13)+Chr(10)+"AND   SA5.A5_FILIAL  = __FILIALSA5"+Chr(13)+Chr(10)+"AND   SA2.A2_FILIAL  = __FILIALSA2"+Chr(13)+Chr(10)+"AND   ((SB1.B1_PRODPAI = '') OR (SB1.B1_PRODPAI = SB1.B1_COD)) "+Chr(13)+Chr(10)+;
      "AND   SA2.A2_ECFLAG <> ''"+Chr(13)+Chr(10)+"AND   SA5.A5_ECDTEX  =  ''"+Chr(13)+Chr(10)+"AND   SA5.A5_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND   SB5.B5_ECSEQ   <> ''"+Chr(13)+Chr(10)+"AND   SB5.B5_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND   SA5.D_E_L_E_T_ <> ''"+Chr(13)+Chr(10)+"AND   SB1.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+"AND   SB5.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+"AND   SB1.B1_COD >= __PARAM01"+Chr(13)+Chr(10)+"AND   SB1.B1_COD <= __PARAM02"+Chr(13)+Chr(10)+"GROUP BY SA5.R_E_C_N_O_, SB1.R_E_C_N_O_, SB5.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"               ","ZZZZZZZZZZZZZZZ"'          , ; //MF1_ECPARM
      'SB5|SB1|SA5|SA2'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      'A5_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0120'          , ; //MF1_ECSEQ
      'PRODUTOCATEGORIA'          , ; //MF1_ECWS
      '01'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'SALVAR'          , ; //MF1_ECMET1
      '(oObj:oWSSalvarResult:nCodigo == 1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSSalvarResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSSalvarResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSSalvarResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSSalvarResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSSalvarResult:oWSLista:OWSCLSProdutoCategoria[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"CategoriaStatus: " + oObj:oWSSalvarResult:oWSLista:OWSCLSProdutoCategoria[1]:oWSProdutoCategoriaStatus:Value'          , ; //MF1_ECRET1
      'EXCLUIR'          , ; //MF1_ECMET2
      '(oObj:oWSExcluirResult:nCodigo == 1)'          , ; //MF1_ECCND2
      '"Acao: " + oObj:oWSExcluirResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSExcluirResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSExcluirResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSExcluirResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSExcluirResult:oWSLista:OWSCLSProdutoCategoria[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"CategoriaStatus: " + oObj:oWSExcluirResult:oWSLista:OWSCLSProdutoCategoria[1]:oWSProdutoCategoriaStatus:Value'          , ; //MF1_ECRET2
      'Exportacao ProdutoCategorias'          , ; //MF1_ECDESC
      ''          , ; //MF1_ECFUNC
      "SELECT ACV.R_E_C_N_O_ ACVRECNO "+Chr(13)+Chr(10)+"FROM __ACV ACV, __SA5 SA5, __SB1 SB1, __SB5 SB5, __SA2 SA2, __ACU ACU"+Chr(13)+Chr(10)+"WHERE ACV.ACV_CODPRO =  SA5.A5_PRODUTO"+Chr(13)+Chr(10)+"AND   ACV.ACV_CODPRO =  SB1.B1_COD "+Chr(13)+Chr(10)+"AND   ACV.ACV_CODPRO =  SB5.B5_COD "+Chr(13)+Chr(10)+"AND   ACV.ACV_CATEGO =  ACU.ACU_COD "+Chr(13)+Chr(10)+"AND   SA5.A5_FORNECE =  SA2.A2_COD"+Chr(13)+Chr(10)+"AND   SA5.A5_LOJA    =  SA2.A2_LOJA"+Chr(13)+Chr(10)+"AND   ((SB1.B1_COD   =  SB1.B1_PRODPAI) OR (SB1.B1_PRODPAI = ' ')) "+Chr(13)+Chr(10)+;
      "AND   ACV.ACV_FILIAL =  __FILIALACV"+Chr(13)+Chr(10)+"AND   ACU.ACU_FILIAL =  __FILIALACU"+Chr(13)+Chr(10)+"AND   SA5.A5_FILIAL  =  __FILIALSA5"+Chr(13)+Chr(10)+"AND   SB1.B1_FILIAL  =  __FILIALSB1"+Chr(13)+Chr(10)+"AND   SB5.B5_FILIAL  =  __FILIALSB5"+Chr(13)+Chr(10)+"AND   SA2.A2_FILIAL  =  __FILIALSA2"+Chr(13)+Chr(10)+"AND   SA2.A2_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND   SA5.A5_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND   SB5.B5_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND   ACU.ACU_ECFLAG <> ''"+Chr(13)+Chr(10)+"AND   SB5.B5_ECSEQ   <> ''"+Chr(13)+Chr(10)+;
      "AND   ACV.ACV_ECDTEX =  ''"+Chr(13)+Chr(10)+"AND   ACV.ACV_CODPRO >= __PARAM01"+Chr(13)+Chr(10)+"AND   ACV.ACV_CODPRO <= __PARAM02"+Chr(13)+Chr(10)+"AND   SA5.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+"AND   SB1.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+"AND   SB5.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+"AND   SA2.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+"AND   ACU.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+"GROUP BY ACV.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"     ","ZZZZZZ"'          , ; //MF1_ECPARM
      'ACV|SA5|SA2|SB1|SB5|ACU'          , ; //MF1_ECALIA
      '05'          , ; //MF1_ECIND
      'ACV_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0125'          , ; //MF1_ECSEQ
      'CATEGORIA'          , ; //MF1_ECWS
      '02'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'EXCLUIR'          , ; //MF1_ECMET1
      '(oObj:oWSExcluirResult:nCodigo == 1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSExcluirResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSExcluirResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSExcluirResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSExcluirResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSExcluirResult:oWSLista:oWSclsCategoria[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"CodigoInterno: " + oObj:oWSExcluirResult:oWSLista:oWSclsCategoria[1]:cCategoriaCodigoInterno'+Chr(13)+Chr(10)+'"Nome: " + oObj:oWSExcluirResult:oWSLista:oWSclsCategoria[1]:cNome'+Chr(13)+Chr(10)+'"PaiInterno:	" + oObj:oWSExcluirResult:oWSLista:oWSclsCategoria[1]:cPaiInterno'+Chr(13)+Chr(10)+'"CategoriaStatus: " + oObj:oWSExcluirResult:oWSLista:oWSclsCategoria[1]:oWSCategoriaStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Exclusao das Categorias'          , ; //MF1_ECDESC
      ''          , ; //MF1_ECFUNC
      "SELECT ACU.R_E_C_N_O_ ACURECNO"+Chr(13)+Chr(10)+"FROM __ACU ACU"+Chr(13)+Chr(10)+"WHERE ACU.ACU_ECDTEX = ''	"+Chr(13)+Chr(10)+"AND   ACU.ACU_ECFLAG <> ''"+Chr(13)+Chr(10)+"AND   ACU.ACU_FILIAL= __FILIALACU"+Chr(13)+Chr(10)+"AND   ACU.D_E_L_E_T_ <> ''"+Chr(13)+Chr(10)+"ORDER BY ACU_CODPAI DESC"          , ; //MF1_ECQRY
      '"      ","ZZZZZZ"'          , ; //MF1_ECPARM
      'ACU'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      'ACU_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0130'          , ; //MF1_ECSEQ
      'PEDIDO'          , ; //MF1_ECWS
      '01'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'ALTERARSTATUS'          , ; //MF1_ECMET1
      '(oObj:oWSAlterarStatusResult:nCodigo == 1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSAlterarStatusResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSAlterarStatusResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSAlterarStatusResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSAlterarStatusResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSAlterarStatusResult:oWSLista:OWSCLSPedido[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"AlterarStatus: " + Alltrim(Str(oObj:oWSAlterarStatusResult:oWSLista:OWSCLSPedido[1]:nPedidoStatus))'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      '"Acao: " + oObj:oWSAlterarStatusItemResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSAlterarStatusItemResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSAlterarStatusItemResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSAlterarStatusItemResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSAlterarStatusItemResult:oWSLista:OWSCLSPedido[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"CategoriaStatus: " + oObj:oWSAlterarStatusItemResult:oWSLista:OWSCLSPedido[1]:nPedidoStatus:Value'          , ; //MF1_ECRET2
      'Exportacao de Status Pedido'          , ; //MF1_ECDESC
      'LJ861STATX()'          , ; //MF1_ECFUNC
      "SELECT SL1.R_E_C_N_O_ SL1RECNO, MF5.R_E_C_N_O_ MF5RECNO"+Chr(13)+Chr(10)+"FROM  __SL1 SL1, __MF5 MF5"+Chr(13)+Chr(10)+"WHERE MF5.MF5_ECDTEX =  ''"+Chr(13)+Chr(10)+"AND   MF5.MF5_ECALIA =  'SL1'"+Chr(13)+Chr(10)+"AND   MF5.MF5_ECSTAT <> '' "+Chr(13)+Chr(10)+"AND   MF5.MF5_ECSTAT <> MF5.MF5_ECSTAX "+Chr(13)+Chr(10)+"AND   MF5.MF5_ECVCHV =  SL1.L1_FILIAL+SL1.L1_NUM"+Chr(13)+Chr(10)+"AND   SL1.L1_NUM     >= __PARAM01 "+Chr(13)+Chr(10)+"AND   SL1.L1_NUM     <= __PARAM02"+Chr(13)+Chr(10)+"AND   SL1.L1_FILIAL= __FILIALSL1"+Chr(13)+Chr(10)+"AND   MF5.MF5_FILIAL= __FILIALMF5"+Chr(13)+Chr(10)+"AND   MF5.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+"GROUP BY SL1.R_E_C_N_O_, MF5.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"    ","ZZZZZZ"'          , ; //MF1_ECPARM
      'SL1|SC5|MF5'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      'MF5_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR

aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0150'          , ; //MF1_ECSEQ
      'FILTRO'          , ; //MF1_ECWS
      '01'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'SALVAR'          , ; //MF1_ECMET1
      '(oObj:oWSSalvarResult:nCodigo == 1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSSalvarResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSSalvarResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSSalvarResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSSalvarResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSSalvarResult:oWSLista:oWSclsCaracteristicas[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"FiltroStatus: " + oObj:oWSSalvarResult:oWSLista:oWSclsCaracteristicas[1]:oWSCaracteristicasStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2																																																																																											
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Exportacao de Tipos de Filtros'          , ; //MF1_ECDESC
      ''          , ; //MF1_ECFUNC
      "SELECT MF9.R_E_C_N_O_ MF9RECNO "+Chr(13)+Chr(10)+;
      "FROM __MF9 MF9"+Chr(13)+Chr(10)+;
      "WHERE "+Chr(13)+Chr(10)+;
      "      MF9.MF9_ECFLAG <> ''"+Chr(13)+Chr(10)+;
      "AND   MF9.MF9_ECDTEX =  ''"+Chr(13)+Chr(10)+;
      "AND   MF9.MF9_ECCODI >= __PARAM01"+Chr(13)+Chr(10)+;
      "AND   MF9.MF9_ECCODI <= __PARAM02"+Chr(13)+Chr(10)+;  
      "AND  MF9.MF9_FILIAL = __FILIALMF9"+Chr(13)+Chr(10)+; 
      "AND   MF9.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+;
      "GROUP BY MF9.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"     ","ZZZZZZ"'          , ; //MF1_ECPARM
      'MF9'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      'MF9_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0160'          , ; //MF1_ECSEQ
      'FILTRO'          , ; //MF1_ECWS
      '02'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'EXCLUIR'          , ; //MF1_ECMET1
      '(oObj:oWSExcluirResult:nCodigo == 1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSExcluirResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSExcluirResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSExcluirResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSExcluirResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSExcluirResult:oWSLista:oWSclsCaracteristicas[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"FiltroStatus: " + oObj:oWSExcluirResult:oWSLista:oWSclsCaracteristicas[1]:oWSCaracteristicasStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Exclusao de Tipos de Filtros'          , ; //MF1_ECDESC
      ''          , ; //MF1_ECFUNC
      "SELECT MF9.R_E_C_N_O_ MF9RECNO "+Chr(13)+Chr(10)+;
      "FROM __MF9 MF9"+Chr(13)+Chr(10)+;
      "WHERE "+Chr(13)+Chr(10)+;
      "      MF9.MF9_ECFLAG <> ''"+Chr(13)+Chr(10)+;
      "AND   MF9.MF9_ECCODI >= __PARAM01"+Chr(13)+Chr(10)+;
      "AND   MF9.MF9_ECCODI <= __PARAM02"+Chr(13)+Chr(10)+;
      "AND   MF9.MF9_FILIAL = __FILIALMF9"+Chr(13)+Chr(10)+; 
      "AND   MF9.D_E_L_E_T_ <>  '' "+Chr(13)+Chr(10)+;
      "GROUP BY MF9.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"     ","ZZZZZZ"'          , ; //MF1_ECPARM
      'MF9'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      'MF9_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0170'          , ; //MF1_ECSEQ
      'FILTROPRODUTO'          , ; //MF1_ECWS
      '01'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'SALVAR'          , ; //MF1_ECMET1
      '(oObj:oWSSalvarResult:nCodigo == 1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSSalvarResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSSalvarResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSSalvarResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSSalvarResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSSalvarResult:oWSLista:oWSclsProdutoCaracteristicas[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"AmarracaoStatus: " + oObj:oWSSalvarResult:oWSLista:oWSclsProdutoCaracteristicas[1]:oWSStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Export amarrac Filtros x Prod'          , ; //MF1_ECDESC
      ''          , ; //MF1_ECFUNC
      "SELECT MFC.R_E_C_N_O_ MFCRECNO "+Chr(13)+Chr(10)+;
      "FROM __MFC MFC"+Chr(13)+Chr(10)+;
      "WHERE "+Chr(13)+Chr(10)+;
      "          MFC.MFC_ECFLAG <> ''"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECDTEX =  ''"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECCATE >= __PARAM01"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECCATE <= __PARAM02"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECPROD >= __PARAM03"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECPROD <= __PARAM04"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECFILT >= __PARAM05"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECFILT <= __PARAM06"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_FILIAL = __FILIALMFC"+Chr(13)+Chr(10)+; 
      "AND   MFC.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+;
      "GROUP BY MFC.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"      ","ZZZZZZ","               ","ZZZZZZZZZZZZZZZ","      ","ZZZZZZ"'          , ; //MF1_ECPARM
      'MFC'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      'MFC_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'A'          , ; //MF1_ECTARF
      '0180'          , ; //MF1_ECSEQ
      'FILTROPRODUTO'          , ; //MF1_ECWS
      '01'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'EXCLUIR'          , ; //MF1_ECMET1
      '(oObj:oWSExcluirResult:nCodigo == 1)'          , ; //MF1_ECCND1
      '"Acao: " + oObj:oWSExcluirResult:cAcao'+Chr(13)+Chr(10)+'"Data: " + oObj:oWSExcluirResult:cData'+Chr(13)+Chr(10)+'"Codigo: " + Alltrim(Str(oObj:oWSExcluirResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao: " + oObj:oWSExcluirResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSExcluirResult:oWSLista:oWSclsProdutoCaracteristicas[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"AmarracaoStatus: " + oObj:oWSExcluirResult:oWSLista:oWSclsProdutoCaracteristicas[1]:oWSStatus:Value'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Exclusao amarrac Filtro x Prod'          , ; //MF1_ECDESC
      ''          , ; //MF1_ECFUNC
      "SELECT MFC.R_E_C_N_O_ MFCRECNO "+Chr(13)+Chr(10)+;
      "FROM __MFC MFC"+Chr(13)+Chr(10)+"WHERE "+Chr(13)+Chr(10)+;
      "          MFC.MFC_ECFLAG <> ''"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECDTEX =  ''"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECCATE >= __PARAM01"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECCATE <= __PARAM02"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECPROD >= __PARAM03"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECPROD <= __PARAM04"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECFILT >= __PARAM05"+Chr(13)+Chr(10)+;
      "AND   MFC.MFC_ECFILT <= __PARAM06"+Chr(13)+Chr(10)+; 
      "AND   MFC.MFC_FILIAL = __FILIALMFC"+Chr(13)+Chr(10)+; 
      "AND   MFC.D_E_L_E_T_ <>  '' "+Chr(13)+Chr(10)+;
      "GROUP BY MFC.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"      ","ZZZZZZ","               ","ZZZZZZZZZZZZZZZ","      ","ZZZZZZ"'          , ; //MF1_ECPARM
      'MFC'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      'MFC_ECDTEX'          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '1'          } ) //MF1_ECINTR


aAdd( aMF1, { ;
      xFilial('MF1')           , ; //MF1_FILIAL
      'A'          , ; //MF1_ECFLAG
      'B'          , ; //MF1_ECTARF
      '0140'          , ; //MF1_ECSEQ
      'ESTOQUE'          , ; //MF1_ECWS
      '01'          , ; //MF1_ECORD
      ''          , ; //MF1_ECFVAL
      'SALVAR'          , ; //MF1_ECMET1
      '(oObj:oWSSalvarResult:nCodigo == 1)'          , ; //MF1_ECCND1
      '"Acao:       " + oObj:oWSSalvarResult:cAcao'+Chr(13)+Chr(10)+'"Data:       " + oObj:oWSSalvarResult:cData'+Chr(13)+Chr(10)+'"Codigo:     " + Alltrim(Str(oObj:oWSSalvarResult:nCodigo))'+Chr(13)+Chr(10)+'"Descricao:  " + oObj:oWSSalvarResult:cDescricao'+Chr(13)+Chr(10)+'"LojaCodigo: " + Alltrim(Str(oObj:oWSSalvarResult:oWSLista:oWSclsEstoque[1]:nLojaCodigo))	'+Chr(13)+Chr(10)+'"Qtde:       " + Alltrim(Str(oObj:oWSSalvarResult:oWSLista:oWSclsEstoque[1]:nQtde))'+Chr(13)+Chr(10)+'"QtdeMinimo: " + Alltrim(Str(oObj:oWSSalvarResult:oWSLista:oWSclsEstoque[1]:nQtdeMinimo))'          , ; //MF1_ECRET1
      ''          , ; //MF1_ECMET2
      ''          , ; //MF1_ECCND2
      ''          , ; //MF1_ECRET2
      'Posicao de Estoque'          , ; //MF1_ECDESC
      'LJ861ESTQ(SB2->B2_COD, .T.)'          , ; //MF1_ECFUNC
      "SELECT SB2.R_E_C_N_O_ SB2RECNO, "+Chr(13)+Chr(10)+"SB5.R_E_C_N_O_ SB5RECNO,"+Chr(13)+Chr(10)+"SB1.R_E_C_N_O_ SB1RECNO"+Chr(13)+Chr(10)+"FROM __SB1 SB1 LEFT OUTER JOIN __SB5 SB5 ON (SB1.B1_COD = SB5.B5_COD OR SB1.B1_PRODPAI = SB5.B5_COD), __SA5 SA5, __SA2 SA2,"+Chr(13)+Chr(10)+"     (SELECT B2_FILIAL, B2_COD, XSB2.D_E_L_E_T_, XSB2.R_E_C_N_O_ "+Chr(13)+Chr(10)+"             FROM __SB2 XSB2, __MF6 XMF6"+Chr(13)+Chr(10)+"             WHERE  (B2_ECSALDO <> (B2_QATU-B2_RESERVA-B2_QEMPN))"+Chr(13)+Chr(10)+"             AND XSB2.B2_FILIAL  = XMF6.MF6_XFILIA"+Chr(13)+Chr(10)+;
      "             AND XSB2.B2_LOCAL = XMF6.MF6_LOCAL"+Chr(13)+Chr(10)+"             AND XSB2.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)+"             AND XMF6.D_E_L_E_T_ = '') SB2"+Chr(13)+Chr(10)+"WHERE SB1.B1_COD     =  SB2.B2_COD"+Chr(13)+Chr(10)+"AND   SB5.B5_COD     =  SA5.A5_PRODUTO "+Chr(13)+Chr(10)+"AND   SA5.A5_FORNECE =  SA2.A2_COD"+Chr(13)+Chr(10)+"AND   SA5.A5_LOJA    =  SA2.A2_LOJA"+Chr(13)+Chr(10)+"AND   SB1.B1_FILIAL  =  __FILIALSB1"+Chr(13)+Chr(10)+"AND   SB2.B2_FILIAL  =  __FILIALSB2"+Chr(13)+Chr(10)+"AND   SB5.B5_FILIAL  =  __FILIALSB5"+Chr(13)+Chr(10)+"AND   SA5.A5_FILIAL  =  __FILIALSA5"+Chr(13)+Chr(10)+;
      "AND   SA2.A2_FILIAL  =  __FILIALSA2"+Chr(13)+Chr(10)+"AND   SA2.A2_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND   SA5.A5_ECFLAG  <> ''"+Chr(13)+Chr(10)+"AND   SB5.B5_ECFLAG  =  '1'"+Chr(13)+Chr(10)+"AND   SB5.B5_ECSEQ   <> ''"+Chr(13)+Chr(10)+"AND   SB2.B2_COD     >= __PARAM01"+Chr(13)+Chr(10)+"AND   SB2.B2_COD     <= __PARAM02"+Chr(13)+Chr(10)+"AND   SB2.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+"AND   SB1.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+"AND   SA5.D_E_L_E_T_ =  ''"+Chr(13)+Chr(10)+"AND   SB5.D_E_L_E_T_ = ''"+Chr(13)+Chr(10)+"AND   SA2.D_E_L_E_T_ =  '' "+Chr(13)+Chr(10)+"GROUP BY SB2.R_E_C_N_O_, SB5.R_E_C_N_O_, SB1.R_E_C_N_O_"          , ; //MF1_ECQRY
      '"               ","ZZZZZZZZZZZZZZZ"'          , ; //MF1_ECPARM
      'SB2|SB5|SA5|SB1|MF6|SA2'          , ; //MF1_ECALIA
      '01'          , ; //MF1_ECIND
      ''          , ; //MF1_ECDTEX
      ''          , ; //MF1_ECCNDX
      '2'          } ) //MF1_ECINTR


//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aMF1 ) )

DbSelectArea( "MF1" )
DbSetOrder( 1 )

For nI := 1 To Len( aMF1 )
	
	lInclui := !( MF1->( DbSeek(aMF1[nI][1] + PadR(aMF1[nI][2],TamSX3(aEstrut[2])[1]) + PadR(aMF1[nI][3],TamSX3(aEstrut[3])[1]) + aMF1[nI][4]) ) )
    
	RecLock( "MF1", lInclui )
	For nJ := 1 To Len( aEstrut )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aMF1[nI][nJ] )
		EndIf
	Next nJ
	dbCommit()
	MsUnLock()

	cTexto += STR0102 + aMF1[nI][1] + "/" + aMF1[nI][2]  + CRLF //"Foi incluída a pasta "

	oProcess:IncRegua2( STR0107 ) //"Atualizando Arquivos (MF1)..."

	//EndIf

Next nI

cTexto += CRLF + STR0050 + " MF1" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aMF1 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuMF2 º Autor ³ TOTVS Protheus     º Data ³  28/03/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do MF2 - Tabela de     ³±±
±±º          ³ Configuracao de Importacao do e-Commerce                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuMF2   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FSAtuMF2( cTexto )
Local aEstrut   := {}          
Local aMF2      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local cSeqAtu	  := "" //Soma atual
Local lInclui   := .T.

cTexto  += STR0043 + " MF2" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { 'MF2_FILIAL','MF2_ECWS','MF2_ECMETO','MF2_ECFLAG','MF2_ECSEQ','MF2_ECOBS','MF2_ECTAG','MF2_ECVAL','MF2_ECCOND' }

//
// Tabela MF2
//

aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'CATEGORIA'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'CATEGORIA'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoCategoria'          , ; //MF2_ECTAG
      'Alltrim(ACU->ACU_COD)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'CATEGORIA'          , ; //MF2_ECWS
      'LISTAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'CATEGORIA'          , ; //MF2_ECWS
      'LISTAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoCategoria'          , ; //MF2_ECTAG
      'Alltrim(ACU->ACU_COD)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'CATEGORIA'          , ; //MF2_ECWS
      'LISTAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nCategoriaStatus'          , ; //MF2_ECTAG
      'Val(ACU->ACU_ECFLAG)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'CATEGORIA'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'CATEGORIA'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoCategoria'          , ; //MF2_ECTAG
      'Alltrim(ACU->ACU_COD)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'CATEGORIA'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCategoriaPai'          , ; //MF2_ECTAG
      'ACU->( If(Empty(ACU_CODPAI),"0",ACU_CODPAI) )'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'CATEGORIA'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0004'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nCategoriaStatus'          , ; //MF2_ECTAG
      'Val(ACU->ACU_ECFLAG)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'CATEGORIA'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0005'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cNomeCategoria'          , ; //MF2_ECTAG
      'Alltrim(ACU->ACU_DESC)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'ESTOQUE'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'ESTOQUE'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoProdutoInterno'          , ; //MF2_ECTAG
      'If(Empty(LJ861Pos("SB1",1,xFilial("SB1")+SB2->B2_COD,"B1_PRODPAI")),Alltrim(SB2->B2_COD), SB1->B1_PRODPAI)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'ESTOQUE'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cPartNumber'          , ; //MF2_ECTAG
      'If(Empty(SB1->B1_PRODPAI), NIL, Alltrim(SB2->B2_COD))'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'ESTOQUE'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0004'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nQtdEstoque'          , ; //MF2_ECTAG
      'LJ861ESTQ(SB2->B2_COD, .F.)   /* .F. para nao gravar o B2_ECSALDO agora, somente no final do processo */'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'ESTOQUE'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0005'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nQtdMinima'          , ; //MF2_ECTAG
      'SB1->B1_EMIN'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'ESTOQUE'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0006'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nTipoAlteracao'          , ; //MF2_ECTAG
      '3'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FABRICANTE'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FABRICANTE'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoFabricante'          , ; //MF2_ECTAG
      'SA2->(zFilial+A2_COD+A2_LOJA)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FABRICANTE'          , ; //MF2_ECWS
      'LISTAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FABRICANTE'          , ; //MF2_ECWS
      'LISTAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoFabricante'          , ; //MF2_ECTAG
      'SA2->(zFilial+A2_COD+A2_LOJA)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FABRICANTE'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FABRICANTE'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoFabricante'          , ; //MF2_ECTAG
      'SA2->(zFilial+A2_COD+A2_LOJA)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FABRICANTE'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cNomeFabricante'          , ; //MF2_ECTAG
      'Alltrim(SA2->A2_NOME)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FABRICANTE'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0004'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nFabricanteStatus'          , ; //MF2_ECTAG
      'Val(SA2->A2_ECFLAG)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTRO'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTRO'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoFiltro'          , ; //MF2_ECTAG
      'Alltrim(MF9->MF9_ECCODI)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTRO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTRO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoFiltro'          , ; //MF2_ECTAG
      'Alltrim(MF9->MF9_ECCODI)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTRO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      'Vetor Catego'          , ; //MF2_ECOBS
      'oWSCategoriasCodigoInterno:cString[@@]'          , ; //MF2_ECTAG
      'LJ861MCatg(Alltrim(MF9->MF9_ECCODI), @@)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTRO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0004'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cNomeFiltro'          , ; //MF2_ECTAG
      'Alltrim(MF9->MF9_ECNOME)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTRO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0005'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cDescricaoFiltro'          , ; //MF2_ECTAG
      'Alltrim(MF9->MF9_ECDESC)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTRO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0006'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nObrigatorio'          , ; //MF2_ECTAG
      '1'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTRO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0007'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nStatusFiltro'          , ; //MF2_ECTAG
      'Val(MF9->MF9_ECFLAG)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTROPRODUTO'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTROPRODUTO'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoFiltro'          , ; //MF2_ECTAG
      'Alltrim(MFC->MFC_ECFILT)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTROPRODUTO'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoProduto'          , ; //MF2_ECTAG
      'Alltrim(MFC->MFC_ECPROD)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTROPRODUTO'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0004'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nStatusFiltroProduto'          , ; //MF2_ECTAG
      '1'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND
      
      
aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTROPRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTROPRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoFiltro'          , ; //MF2_ECTAG
      'Alltrim(MFC->MFC_ECFILT)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTROPRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoProduto'          , ; //MF2_ECTAG
      'Alltrim(MFC->MFC_ECPROD)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTROPRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0004'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cValorFiltroProduto'          , ; //MF2_ECTAG
      'Alltrim(Posicione("MFA",1,xFilial("MFA")+MFC->(MFC_ECFILT+MFC_ECCONT),"MFA_ECDESC"))'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'FILTROPRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0005'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nStatusFiltroProduto'          , ; //MF2_ECTAG
      '1'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PEDIDO'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      '0'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PEDIDO'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nCodigoPedido'          , ; //MF2_ECTAG
      'Val(Posicione("MF5",1,xFilial("MF5")+"SL1"+xFilial("SL1")+SL1->L1_NUM,"MF5_ECPEDI"))'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PEDIDO'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0004'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoPedido'          , ; //MF2_ECTAG
      'Alltrim(MF5->MF5_ECVCHV)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PEDIDO'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0005'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nPedidoStatus'          , ; //MF2_ECTAG
      'Val(MF5->MF5_ECSTAT)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PEDIDO'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0006'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cStatusInternoPedido'          , ; //MF2_ECTAG
      '""'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PEDIDO'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0007'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cObjetoSedex'          , ; //MF2_ECTAG
      '""'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PEDIDO'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0008'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nNotaFiscal'          , ; //MF2_ECTAG
      'Val(Posicione("SC5",1,xFilial("SC5")+GetAdvFVal("SL1","L1_PEDRES",SL1->(L1_FILIAL+L1_NUM), 14, SL1->L1_PEDRES), "C5_NOTA"))'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PEDIDO'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0009'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cSerie'          , ; //MF2_ECTAG
      'Alltrim(SC5->C5_SERIE)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'ALTERARPRECO'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'ALTERARPRECO'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoProduto'          , ; //MF2_ECTAG
      'Alltrim(LJ861Pos("SB1",1,xFilial("SB1")+SB0->B0_COD,"B1_COD")) /*Posiciono no SB1 para condicionar os registros abaixo*/'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'ALTERARPRECO'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      'CONDICAO 01'          , ; //MF2_ECOBS
      'nPrecoCheio'          , ; //MF2_ECTAG
      'SB1->B1_PRV1'          , ; //MF2_ECVAL
      '(SB1->B1_PRV1 > 0)'          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'ALTERARPRECO'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0004'          , ; //MF2_ECSEQ
      'CONDICAO 02'          , ; //MF2_ECOBS
      'nPrecoCheio'          , ; //MF2_ECTAG
      'SB0->(FieldGet(FieldPos("B0_PRV"+Alltrim(SuperGetMV("MV_LJECOMT",,SuperGetMV("MV_TABPAD"))))))'          , ; //MF2_ECVAL
      '(SB1->B1_PRV1 <= 0)'          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'ALTERARPRECO'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0005'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nPrecoPor'          , ; //MF2_ECTAG
      'SB0->(FieldGet(FieldPos("B0_PRV"+Alltrim(SuperGetMV("MV_LJECOMT",,SuperGetMV("MV_TABPAD"))))))'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoProduto'          , ; //MF2_ECTAG
      'SB5->B5_COD'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nStatusProduto'          , ; //MF2_ECTAG
      'Val(SB5->B5_ECFLAG)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoProduto'          , ; //MF2_ECTAG
      'SB5->B5_COD'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'LISTAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'LISTAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoProduto'          , ; //MF2_ECTAG
      'SB5->B5_COD'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'LISTAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cTipoProduto'          , ; //MF2_ECTAG
      'Val(SB5->B5_ECTIPOP)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoProduto'          , ; //MF2_ECTAG
      'Alltrim(LJ861Pos("SB1",1,xFilial("SB1")+SB5->B5_COD,"B1_COD")) /*Posiciono no SB1 para condicionar os registros abaixo*/'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoFornecedor'          , ; //MF2_ECTAG
      'IIF(!FindFunction("Lj861PrFab"),Alltrim(SA5->(zFilial+LJ861Pos("SA5",2,xFilial("SA5")+SB5->B5_COD,"A5_FORNECE")+A5_LOJA)),Lj861PrFab(SA5->(zFilial),SB5->B5_COD))'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0004'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cNomeProduto'          , ; //MF2_ECTAG
      'Alltrim(SB5->B5_CEME)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0005'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nPesoEmbalagemProduto'          , ; //MF2_ECTAG
      'SB5->(B5_ECPESOE+B5_PESO)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0006'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nAlturaProduto'          , ; //MF2_ECTAG
      'SB5->B5_ALTURA'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0007'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nAlturaEmbalagemProduto'          , ; //MF2_ECTAG
      'SB5->(B5_ECALTEM+B5_ALTURA)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0008'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLarguraProduto'          , ; //MF2_ECTAG
      'SB5->B5_LARG'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0009'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLarguraEmbalagemProduto'          , ; //MF2_ECTAG
      'SB5->(B5_ECLARGE+B5_LARG)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0010'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nProfundidadeProduto'          , ; //MF2_ECTAG
      'SB5->B5_ECPROFU'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0011'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nProfundidadeEmbalagemProduto'          , ; //MF2_ECTAG
      'SB5->(B5_ECPROFE+B5_ECPROFU)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0012'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nEntregaProduto'          , ; //MF2_ECTAG
      'SB5->B5_ECENTRE'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0013'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nQuantidadeMaximaPorVenda'          , ; //MF2_ECTAG
      'SB5->B5_ECQTMAX'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0014'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nStatusProduto'          , ; //MF2_ECTAG
      'Val(SB5->B5_ECFLAG)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0015'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cTipoProduto'          , ; //MF2_ECTAG
      'SB5->B5_ECTIPOP'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0016'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nPresente'          , ; //MF2_ECTAG
      'Val(SB5->B5_ECPRESE)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0017'          , ; //MF2_ECSEQ
      'CONDICAO 01'          , ; //MF2_ECOBS
      'nPrecoCheioProduto'          , ; //MF2_ECTAG
      'LJ861Pos("SB0",1,xFilial("SB0")+SB5->B5_COD,"B0_PRV"+Alltrim(SuperGetMV("MV_LJECOMT",,SuperGetMV("MV_TABPAD"))))'          , ; //MF2_ECVAL
      '(SB1->B1_PRV1 <= 0)'          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0018'          , ; //MF2_ECSEQ
      'CONDICAO 02'          , ; //MF2_ECOBS
      'nPrecoCheioProduto'          , ; //MF2_ECTAG
      'SB1->B1_PRV1'          , ; //MF2_ECVAL
      '(SB1->B1_PRV1 > 0)'          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0019'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nPrecoPor'          , ; //MF2_ECTAG
      'LJ861Pos("SB0",1,xFilial("SB0")+SB5->B5_COD,"B0_PRV"+Alltrim(SuperGetMV("MV_LJECOMT",,SuperGetMV("MV_TABPAD"))))'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0020'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nNumero1Produto'          , ; //MF2_ECTAG
      '0'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0021'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nNumero2Produto'          , ; //MF2_ECTAG
      '0'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0022'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nNumero3Produto'          , ; //MF2_ECTAG
      '0'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0023'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nNumero4Produto'          , ; //MF2_ECTAG
      '0'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0024'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nNumero5Produto'          , ; //MF2_ECTAG
      '0'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0025'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nNumero6Produto'          , ; //MF2_ECTAG
      '0'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0026'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nNumero7Produto'          , ; //MF2_ECTAG
      '0'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0027'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nNumero8Produto'          , ; //MF2_ECTAG
      '0'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0028'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nNumero9Produto'          , ; //MF2_ECTAG
      '0'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0029'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nNumero10Produto'          , ; //MF2_ECTAG
      '0'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0030'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nPesoProduto'          , ; //MF2_ECTAG
      'SB5->B5_PESO'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0031'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nPersonalizacaoExtra'          , ; //MF2_ECTAG
      '2'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0032'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cSubTituloProduto'          , ; //MF2_ECTAG
      'Alltrim(SB5->B5_ECSUBT)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0033'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cDescricaoProduto'          , ; //MF2_ECTAG
      'Alltrim(SB5->B5_ECDESCR)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0034'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCaracteristicaProduto'          , ; //MF2_ECTAG
      'Alltrim(SB5->B5_ECCARAC)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0035'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cTexto1Produto'          , ; //MF2_ECTAG
      '" "'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0036'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cTexto2Produto'          , ; //MF2_ECTAG
      '" "'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0037'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cTexto3Produto'          , ; //MF2_ECTAG
      '" "'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0038'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cTexto4Produto'          , ; //MF2_ECTAG
      '" "'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0039'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cTexto5Produto'          , ; //MF2_ECTAG
      '" "'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0040'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cTexto6Produto'          , ; //MF2_ECTAG
      '" "'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0041'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cTexto7Produto'          , ; //MF2_ECTAG
      '" "'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0042'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cTexto8Produto'          , ; //MF2_ECTAG
      '" "'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0043'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cTexto9Produto'          , ; //MF2_ECTAG
      '" "'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0044'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cTexto10Produto'          , ; //MF2_ECTAG
      '" "'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0045'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoEnquadramento'          , ; //MF2_ECTAG
      'Alltrim(SB5->B5_ECENQUA)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0046'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cModeloProduto'          , ; //MF2_ECTAG
      '" "'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0047'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cPersonalizacaoLabel'          , ; //MF2_ECTAG
      '" "'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0048'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cISBN'          , ; //MF2_ECTAG
      'Alltrim(SB5->B5_ECISBN)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0049'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cEAN13'          , ; //MF2_ECTAG
      'Alltrim(SB5->B5_ECEAN1)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0050'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cYouTubeCode'          , ; //MF2_ECTAG
      'Alltrim(SB5->B5_ECYOUT)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTO'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0051'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cTituloProduto'          , ; //MF2_ECTAG
      'Alltrim(SB5->B5_ECTITU)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTOCATEGORIA'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTOCATEGORIA'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoProduto'          , ; //MF2_ECTAG
      'Alltrim(ACV->ACV_CODPRO)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTOCATEGORIA'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoCategoria'          , ; //MF2_ECTAG
      'Alltrim(ACV->ACV_CATEGO)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTOCATEGORIA'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTOCATEGORIA'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoProduto'          , ; //MF2_ECTAG
      'Alltrim(ACV->ACV_CODPRO)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'PRODUTOCATEGORIA'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoCategoria'          , ; //MF2_ECTAG
      'Alltrim(ACV->ACV_CATEGO)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'ALTERARPRECO'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'ALTERARPRECO'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cPartnumber'          , ; //MF2_ECTAG
      'SB0->B0_COD'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'ALTERARPRECO'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nPrecoPor'          , ; //MF2_ECTAG
      'SB0->(FieldGet(FieldPos("B0_PRV"+Alltrim(SuperGetMV("MV_LJECOMT",,SuperGetMV("MV_TABPAD"))))))'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cPartnumber'          , ; //MF2_ECTAG
      'SB0->B0_COD'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'ALTERARSTATUS'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nStatusSKU'          , ; //MF2_ECTAG
      'Val(SB0->B0_ECFLAG)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'EXCLUIR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cPartnumber'          , ; //MF2_ECTAG
      'SB0->B0_COD'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'LISTAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'LISTAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoProduto'          , ; //MF2_ECTAG
      'SB1->B1_PRODPAI'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'LISTAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cPartnumber'          , ; //MF2_ECTAG
      'SB1->B1_COD'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'LISTAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0004'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nStatusSKU'          , ; //MF2_ECTAG
      'Val(LJ861Pos("SB5",1,xFilial("SB5")+SB1->B1_PRODPAI,"B5_ECFLAG"))'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0001'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nLojaCodigo'          , ; //MF2_ECTAG
      'LJ861MLoja()'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0002'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cCodigoInternoProduto'          , ; //MF2_ECTAG
      'Alltrim(SB1->B1_PRODPAI)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0003'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'cPartNumber'          , ; //MF2_ECTAG
      'Alltrim(SB1->B1_COD)'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0004'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nPrecoPor'          , ; //MF2_ECTAG
      'LJ861Pos("SB0",1,xFilial("SB0")+SB1->B1_COD,"B0_PRV"+Alltrim(SuperGetMV("MV_LJECOMT",,SuperGetMV("MV_TABPAD"))))'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0005'          , ; //MF2_ECSEQ
      'CONDICAO 01'          , ; //MF2_ECOBS
      'oWSsku1:cString[xx]'          , ; //MF2_ECTAG
      'LJ861DGrade(LJ861Pos("SB4",1,xFilial("SB4")+SubStr(SB1->B1_COD,1,zGRDTAMRAIZ),"B4_LINHA"))'          , ; //MF2_ECVAL
      '(Left(Right(Alltrim(SB1->B1_COD),zGRDTAMLC),zGRDTAMLIN) != "zZEROSLIN")'          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0006'          , ; //MF2_ECSEQ
      'CONDICAO 01'          , ; //MF2_ECOBS
      'oWSsku1:cString[xx]'          , ; //MF2_ECTAG
      'AllTrim(LJ861Pos("SBV",1,xFilial("SBV")+SB4->B4_LINHA+Left(Right(Alltrim(SB1->B1_COD),zGRDTAMLC),zGRDTAMLIN),"BV_DESCRI"))'          , ; //MF2_ECVAL
      '(Left(Right(Alltrim(SB1->B1_COD),zGRDTAMLC),zGRDTAMLIN) != "zZEROSLIN")'          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0007'          , ; //MF2_ECSEQ
      'CONDICAO 01'          , ; //MF2_ECOBS
      'oWSsku2:cString[xx]'          , ; //MF2_ECTAG
      'LJ861DGrade(SB4->B4_COLUNA)'          , ; //MF2_ECVAL
      '(Left(Right(Alltrim(SB1->B1_COD),zGRDTAMLC),zGRDTAMLIN) != "zZEROSLIN") .And. (Right(Alltrim(SB1->B1_COD),zGRDTAMCOL) != "zZEROSCOL")'          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0008'          , ; //MF2_ECSEQ
      'CONDICAO 01'          , ; //MF2_ECOBS
      'oWSsku2:cString[xx]'          , ; //MF2_ECTAG
      'AllTrim(LJ861Pos("SBV",1,xFilial("SBV")+SB4->B4_COLUNA+Right(Alltrim(SB1->B1_COD),zGRDTAMCOL),"BV_DESCRI"))'          , ; //MF2_ECVAL
      '(Left(Right(Alltrim(SB1->B1_COD),zGRDTAMLC),zGRDTAMLIN) != "zZEROSLIN") .And. (Right(Alltrim(SB1->B1_COD),zGRDTAMCOL) != "zZEROSCOL")'          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0010'          , ; //MF2_ECSEQ
      'CONDICAO 02'          , ; //MF2_ECOBS
      'oWSsku1:cString[xx]'          , ; //MF2_ECTAG
      'LJ861DGrade(LJ861Pos("SB4",1,xFilial("SB4")+SubStr(SB1->B1_COD,1,zGRDTAMRAIZ),"B4_COLUNA"))'          , ; //MF2_ECVAL
      '(Left(Right(Alltrim(SB1->B1_COD),zGRDTAMLC),zGRDTAMLIN) == "zZEROSLIN")'          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0011'          , ; //MF2_ECSEQ
      'CONDICAO 02'          , ; //MF2_ECOBS
      'oWSsku1:cString[xx]'          , ; //MF2_ECTAG
      'AllTrim(LJ861Pos("SBV",1,xFilial("SBV")+SB4->B4_COLUNA+Right(Alltrim(SB1->B1_COD),zGRDTAMCOL),"BV_DESCRI"))'          , ; //MF2_ECVAL
      '(Left(Right(Alltrim(SB1->B1_COD),zGRDTAMLC),zGRDTAMLIN) == "zZEROSLIN")'          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0012'          , ; //MF2_ECSEQ
      'CONDICAO 02'          , ; //MF2_ECOBS
      'oWSsku2'          , ; //MF2_ECTAG
      'NIL'          , ; //MF2_ECVAL
      '(Left(Right(Alltrim(SB1->B1_COD),zGRDTAMLC),zGRDTAMLIN) == "zZEROSLIN") .Or. (Right(Alltrim(SB1->B1_COD),zGRDTAMCOL) == "zZEROSCOL")'          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0021'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'oWSsku3'          , ; //MF2_ECTAG
      'NIL'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0022'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'oWSsku4'          , ; //MF2_ECTAG
      'NIL'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0023'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'oWSsku5'          , ; //MF2_ECTAG
      'NIL'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND


aAdd( aMF2, { ;
      xFilial('MF2')           , ; //MF2_FILIAL
      'SKU'          , ; //MF2_ECWS
      'SALVAR'          , ; //MF2_ECMETO
      'A'          , ; //MF2_ECFLAG
      '0024'          , ; //MF2_ECSEQ
      ''          , ; //MF2_ECOBS
      'nStatusSKU'          , ; //MF2_ECTAG
      'If(!Empty(SB0->B0_ECFLAG), Val(SB0->B0_ECFLAG), Val(LJ861Pos("SB5",1,xFilial("SB5")+SB1->B1_PRODPAI,"B5_ECFLAG")))'          , ; //MF2_ECVAL
      ''          } ) //MF2_ECCOND





//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aMF2 ) )

DbSelectArea( "MF2" )
DbSetOrder( 1 )

For nI := 1 To Len( aMF2 )
	
	lInclui := !( MF2->( DbSeek(aMF2[nI][1] + PadR(aMF2[nI][2],TamSX3(aEstrut[2])[1]) + PadR(aMF2[nI][3],TamSX3(aEstrut[3])[1]) + aMF2[nI][4] + aMF2[nI][5]) ) )

	RecLock( "MF2", lInclui )
	For nJ := 1 To Len( aEstrut )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aMF2[nI][nJ] )
		EndIf
	Next nJ
	dbCommit()
	MsUnLock()

	cTexto += STR0102 + aMF2[nI][1] + "/" + aMF2[nI][2]  + CRLF //"Foi incluída a pasta "

	oProcess:IncRegua2( STR0108 ) //"Atualizando Arquivos (MF2)..."

	//EndIf

Next nI

cTexto += CRLF + STR0050 + " MF2" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aMF2 )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºRotina    ³ESCEMPRESAºAutor  ³ Ernani Forastieri  º Data ³  27/09/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao Generica para escolha de Empresa, montado pelo SM0_ º±±
±±º          ³ Retorna vetor contendo as selecoes feitas.                 º±±
±±º          ³ Se nao For marcada nenhuma o vetor volta vazio.            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function EscEmpresa()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametro  nTipo                           ³
//³ 1  - Monta com Todas Empresas/Filiais      ³
//³ 2  - Monta so com Empresas                 ³
//³ 3  - Monta so com Filiais de uma Empresa   ³
//³                                            ³
//³ Parametro  aMarcadas                       ³
//³ Vetor com Empresas/Filiais pre marcadas    ³
//³                                            ³
//³ Parametro  cEmpSel                         ³
//³ Empresa que sera usada para montar selecao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

oDlg:cToolTip := STR0119 //"Tela para Múltiplas Seleções de Empresas/Filiais"

oDlg:cTitle   := STR0120//"Selecione a(s) Empresa(s) para Atualização"

@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", STR0121 Size 178, 095 Of oDlg Pixel //"Empresa"
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oLbx:nAt ), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

//@ 112, 10 CheckBox oChkMar Var  lChk Prompt STR0481 + " " + STR0122   Message  Size 40, 007 Pixel Of oDlg; //"Todos"###"Marca / Desmarca Todos"
//on Click MarcaTodos( lChk, @aVetor, oLbx )

//@ 123, 10 Button oButInv Prompt STR0123  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Inverter"
//Message STR0123 Of oDlg //"Inverter Seleção"

// Marca/Desmarca por mascara
//@ 113, 51 Say  oSay Prompt STR0121 Size  40, 08 Of oDlg Pixel //"Empresa"
//@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), cMascFil := StrTran( cMascFil, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
//Message STR0124  Of oDlg //"Máscara Empresa ( ?? )"
//@ 123, 50 Button oButMarc Prompt STR0125    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Marcar"
//Message STR0126    Of oDlg //"Marcar usando máscara ( ?? )"
//@ 123, 80 Button oButDMar Prompt STR0127 Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Desmarcar"
//Message STR0128 Of oDlg //"Desmarcar usando máscara ( ?? )"

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop STR0129  Enable Of oDlg //"Confirma a Seleção"
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop STR0130 Enable Of oDlg //"Abandona a Seleção"
Activate MSDialog  oDlg Center

RestArea( aSalvAmb )
dbSelectArea( "SM0" )
dbCloseArea()

Return  aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºRotina    ³MARCATODOSºAutor  ³ Ernani Forastieri  º Data ³  27/09/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao Auxiliar para marcar/desmarcar todos os itens do    º±±
±±º          ³ ListBox ativo                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºRotina    ³INVSELECAOºAutor  ³ Ernani Forastieri  º Data ³  27/09/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao Auxiliar para inverter selecao do ListBox Ativo     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºRotina    ³RETSELECAOºAutor  ³ Ernani Forastieri  º Data ³  27/09/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao Auxiliar que monta o retorno com as selecoes        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºRotina    ³ MARCAMAS ºAutor  ³ Ernani Forastieri  º Data ³  20/11/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao para marcar/desmarcar usando mascaras               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºRotina    ³ VERTODOS ºAutor  ³ Ernani Forastieri  º Data ³  20/11/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao auxiliar para verificar se estao todos marcardos    º±±
±±º          ³ ou nao                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VerTodos( aVetor, lChk, nPos )
Local nI     := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := IIf(nI <> nPos, .F., aVetor[nI][1] )
Next nI

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ MyOpenSM0º Autor ³ TOTVS Protheus     º Data ³  07/08/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento abertura do SM0 modo exclusivo     ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ MyOpenSM0  - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
	MsgStop( STR0053 + ; //"Não foi possível a abertura da tabela "
	IIf( lShared, STR0054, STR0055 ), STR0022 ) //"de empresas (SM0)."###"de empresas (SM0) de forma exclusiva."###"ATENÇÃO"
EndIf

Return lOpen     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FormataHelpºAutor  ³Vendas Clientes       º Data ³  13/08/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para formatar uma string em uma array respeitando       º±±
±±º          ³um tamanho maximo para visualizacao de help de campo           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FormataHelp(cTexto,nLimite)

Local aRet      := {}
Local nI        := 0
Local nTam      := 0
Local nCont     := 1
Local nPos      := 0
Local cConsoa   := "BCDFGHJKLMNPQRSTVXWYZÇÑ"
Local cVogais   := "AEIOUÁÉÍÓÚÂÊÎÔÛÀÈÌÒÙÃÕÄËÏÖÜ"
Local cPontua   := "(){}[]:.,;"
Local cEspaco   := " " + Chr(13) + Chr(10)
Local cNum      := "0123456789"
Local lPontua   := .F.
Local lUltVog   := .F.
Local lEncVoc   := .F.
Local lEncCon   := .F.
Local lTritongo := .F.
Local lEspaco   := .F.
Local lConEsp   := .F.
Local lPalDuas  := .F.
Local lPalTres  := .F. 
Local nLinMax   := 40 //Limite maximo
                
Default cTexto  := ""
Default nLimite := 35

If Empty(cTexto)
	Return aRet
EndIf

cTexto	:= AllTrim(cTexto)
nTam  	:= Len(cTexto)
aRet    := Array(1)
nPos    := Len(aRet)

If nTam > nLimite
                               
	aRet[nPos] := ""
    For nI := 1 to nTam 
                                              
		If nI > 1
                                                               
			lPontua := Upper(Substr(cTexto,nI,1)) $ (cPontua + cNum)
			lUltVog := Upper(Right(aRet[nPos],1)) $ cVogais
			lEncVoc := Upper(Substr(cTexto,nI,1)) $ cVogais .AND. lUltVog
			lEncCon := Upper(Substr(cTexto,nI,1)) $ cConsoa .AND. Upper(Substr(cTexto,nI + 1,1)) $ cConsoa
                                                               
				If lEncCon
                                                                              
					If Upper(Substr(cTexto,nI + 2,1)) $ "LR"
                                                                                              
						lTritongo := .T.
					Else
						lTritongo := .F.
					EndIf
		  
				Else
                                                               
					lTritongo := .F.
				
				EndIf
                                                               
			lEspaco := Upper(Substr(cTexto,nI,1)) $ cEspaco
			lConEsp := Upper(Substr(cTexto,nI,1)) $ cConsoa .AND. Upper(Substr(cTexto,nI + 1,1)) $ cEspaco 
                                                               
//Palavra duas letras, que nao deve ser quebrada

			If nI > 2
                                                                              
				lPalDuas := Upper(Substr(cTexto,nI - 2,1)) $ cEspaco .AND. Upper(Substr(cTexto,nI,1)) $ (cConsoa + cVogais) .AND. ;
				Upper(Substr(cTexto,nI + 2,1)) $ (cEspaco + cPontua)
	
			Else
                                                                              
				lPalDuas := .F.
	
			EndIf                                    
                                                               
//Palavra tres letras, que nao deve ser quebrada

			If !lPalDuas .AND. nI > 2
                                                                              
				lPalTres := Upper(Substr(cTexto,nI - 2,1)) $ cEspaco .AND. Upper(Substr(cTexto,nI,1)) $ (cConsoa + cVogais) .AND. ;
                Upper(Substr(cTexto,nI + 1,1)) $ (cConsoa + cVogais) .AND. Upper(Substr(cTexto,nI + 2,1)) $ (cEspaco + cPontua)
			Else
                                                               
				lPalTres := .F.
				
			EndIf
                                                               
				If nCont > nLimite .AND. ((!lPontua .AND. lUltVog .AND. !lEncVoc .AND. (!lEncCon .OR. lTritongo) .AND. !lConEsp .AND. ;
                                                                                                                                                                            !lPalDuas .AND. !lPalTres) .OR. (lEspaco))
					nCont := 0
                                                                              
						//Se nao for o ultimo caracter

						If nI < nTam
                                                                              
							//Se o caracter processado for uma consoante ou vogal e nao for um tritongo inserir o separador
	
							If Upper(Substr(cTexto,nI,1)) $ (cVogais + cConsoa)
                                                                                              
								If lTritongo
                                                                                                              
									aRet[nPos] += Substr(cTexto,nI,1) + "-"
                        
						        Else
                                                                                                              
									aRet[nPos] += "-"
					
								EndIf
                                                                                                              
							EndIf
                                                                                              
						EndIf
                                                                              
					aAdd(aRet,"")
					nPos := Len(aRet)
                                                                              
				Else
                                                               
					//Negar o tritongo, pois nao havera necessidade de quebra e a letra precisa ser adicionada
					
					lTritongo := .F.
				EndIf
                                                               
		EndIf
                                               
			If !lTritongo
                                               
				//Se for o último caractere trunca de qualquer maneira 
				
				If Len(aRet[nPos]) == nLinMax .AND. !lEspaco //nao pode adicionar mais nada trunca
				
					nCont := 0
					aAdd(aRet,"")
					nPos := Len(aRet) 
					
				EndIf
				
				aRet[nPos] += Substr(cTexto,nI,1)
			
			EndIf
     nCont++
                                               
    Next nI
                               
    For nI := 1 to Len(aRet)
                                               
		aRet[nI] := LTrim(aRet[nI])
		Next nI 
		
    Else
                               
    aRet[nPos] := cTexto
	
EndIf

Return aRet
 