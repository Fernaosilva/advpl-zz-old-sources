#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ UPDFST69 º Autor ³ TOTVS Protheus     º Data ³  24/05/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de update dos dicionários para compatibilização     ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDFST69   - Gerado por EXPORDIC / Upd. V.4.7.2 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDFST69()

Local   aSay      := {}
Local   aButton   := {}
Local   aMarcadas := {}
Local   cTitulo   := "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"
Local   cDesc1    := "Esta rotina tem como função fazer  a atualização  dos dicionários do Sistema ( SX?/SIX )"
Local   cDesc2    := "Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros"
Local   cDesc3    := "usuários  ou  jobs utilizando  o sistema.  É extremamente recomendavél  que  se  faça um"
Local   cDesc4    := "BACKUP  dos DICIONÁRIOS  e da  BASE DE DADOS antes desta atualização, para que caso "
Local   cDesc5    := "ocorra eventuais falhas, esse backup seja ser restaurado."
Local   cDesc6    := ""
Local   cDesc7    := ""
Local   lOk       := .F.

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

FormBatch(  cTitulo,  aSay,  aButton )

If lOk
	aMarcadas := EscEmpresa()

	If !Empty( aMarcadas )
		If  MsgNoYes( "Confirma a atualização dos dicionários ?", cTitulo )
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

			If lOk
				Final( "Atualização Concluída." )
			Else
				Final( "Atualização não Realizada." )
			EndIf

		Else
			MsgStop( "Atualização não Realizada.", "UPDFST69" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "UPDFST69" )

	EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSTProc  º Autor ³ TOTVS Protheus     º Data ³  24/05/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravação dos arquivos           ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSTProc    - Gerado por EXPORDIC / Upd. V.4.7.2 EFS        ³±±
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

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX2         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de arquivos - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX2( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX3         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FSAtuSX3( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SIX         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de índices - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSIX( @cTexto )

			oProcess:IncRegua1( "Dicionário de dados - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			oProcess:IncRegua2( "Atualizando campos/índices" )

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
					MsgStop( "Ocorreu um erro desconhecido durante a atualização da tabela : " + aArqUpd[nX] + ". Verifique a integridade do dicionário e da tabela.", "ATENÇÃO" )
					cTexto += "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : " + aArqUpd[nX] + CRLF
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX6         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de parâmetros - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX6( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX7         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de gatilhos - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX7( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SXA         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de pastas - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXA( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SXB         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de consultas padrão - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXB( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX5         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de tabelas sistema - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX5( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX9         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de relacionamentos - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX9( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX1         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Dicionário de perguntas - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX1( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os helps                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Helps de Campo - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuHlp( @cTexto )
			FSAtuHlpX1( @cTexto )

			RpcClearEnv()

		Next nI

		If MyOpenSm0(.T.)

			cAux += Replicate( "-", 128 ) + CRLF
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += "LOG DA ATUALIZACAO DOS DICIONÁRIOS" + CRLF
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF
			cAux += " Dados Ambiente" + CRLF
			cAux += " --------------------"  + CRLF
			cAux += " Empresa / Filial...: " + cEmpAnt + "/" + cFilAnt  + CRLF
			cAux += " Nome Empresa.......: " + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF
			cAux += " Nome Filial........: " + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF
			cAux += " DataBase...........: " + DtoC( dDataBase )  + CRLF
			cAux += " Data / Hora Inicio.: " + DtoC( Date() )  + " / " + Time()  + CRLF
			cAux += " Environment........: " + GetEnvServer()  + CRLF
			cAux += " StartPath..........: " + GetSrvProfString( "StartPath", "" )  + CRLF
			cAux += " RootPath...........: " + GetSrvProfString( "RootPath" , "" )  + CRLF
			cAux += " Versao.............: " + GetVersao(.T.)  + CRLF
			cAux += " Usuario TOTVS .....: " + __cUserId + " " +  cUserName + CRLF
			cAux += " Computer Name......: " + GetComputerName() + CRLF

			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				cAux += " "  + CRLF
				cAux += " Dados Thread" + CRLF
				cAux += " --------------------"  + CRLF
				cAux += " Usuario da Rede....: " + aInfo[nPos][1] + CRLF
				cAux += " Estacao............: " + aInfo[nPos][2] + CRLF
				cAux += " Programa Inicial...: " + aInfo[nPos][5] + CRLF
				cAux += " Environment........: " + aInfo[nPos][6] + CRLF
				cAux += " Conexao............: " + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) )  + CRLF
			EndIf
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF

			cTexto := cAux + cTexto + CRLF

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += " Data / Hora Final.: " + DtoC( Date() ) + " / " + Time()  + CRLF
			cTexto += Replicate( "-", 128 ) + CRLF

			cFileLog := MemoWrite( CriaTrab( , .F. ) + ".log", cTexto )

			Define Font oFont Name "Mono AS" Size 5, 12

			Define MsDialog oDlg Title "Atualizacao concluida." From 3, 0 to 340, 417 Pixel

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
±±º Programa ³ FSAtuSX2 º Autor ³ TOTVS Protheus     º Data ³  24/05/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX2   - Gerado por EXPORDIC / Upd. V.4.7.2 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSX2( cTexto )
Local aEstrut   := {}
Local aSX2      := {}
Local cAlias    := ""
Local cEmpr     := ""
Local cPath     := ""
Local nI        := 0
Local nJ        := 0

cTexto  += "Inicio da Atualizacao" + " SX2" + CRLF + CRLF

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"  , "X2_NOMESPA", "X2_NOMEENG", ;
             "X2_DELET"  , "X2_MODO"   , "X2_TTS"    , "X2_ROTINA", "X2_PYME"   , "X2_UNICO"  , ;
             "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela COJ
//
aAdd( aSX2, { ;
	'COJ'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'COJ'+cEmpr																, ; //X2_ARQUIVO
	'SC X GRUPO DE APROVACAO'												, ; //X2_NOME
	'SC X GRUPO DE APROVACAO'												, ; //X2_NOMESPA
	'SC X GRUPO DE APROVACAO'												, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'COJ_FILIAL+COJ_CUSTO+COJ_PREFIX'										, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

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
			cTexto += "Foi incluída a tabela " + aSX2[nI][1] + CRLF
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

		If  !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), " ", "" ) == StrTran( Upper( AllTrim( aSX2[nI][12]  ) ), " ", "" ) )
			If MSFILE( RetSqlName( aSX2[nI][1] ),RetSqlName( aSX2[nI][1] ) + "_UNQ"  )
				TcInternal( 60, RetSqlName( aSX2[nI][1] ) + "|" + RetSqlName( aSX2[nI][1] ) + "_UNQ" )
				cTexto += "Foi alterada chave unica da tabela " + aSX2[nI][1] + CRLF
			Else
				cTexto += "Foi criada   chave unica da tabela " + aSX2[nI][1] + CRLF
			EndIf
		EndIf

	EndIf

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return aClone( aSX2 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSX3 º Autor ³ TOTVS Protheus     º Data ³  24/05/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX3   - Gerado por EXPORDIC / Upd. V.4.7.2 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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
// Tabela COJ
//
aAdd( aSX3, { ;
	'COJ'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'COJ_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	7																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal'																, ; //X3_DESCSPA
	'Branch of the System'													, ; //X3_DESCENG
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
	'U'																		, ; //X3_PROPRI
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
	'COJ'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'COJ_CODIGO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Codigo'																, ; //X3_TITULO
	'Codigo'																, ; //X3_TITSPA
	'Code'																	, ; //X3_TITENG
	'Codigo'																, ; //X3_DESCRIC
	'Codigo'																, ; //X3_DESCSPA
	'Code'																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'GETSXENUM("COJ","COJ_CODIGO")'											, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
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
	'COJ'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'COJ_CUSTO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'C Custo'																, ; //X3_TITULO
	'C Costo'																, ; //X3_TITSPA
	'C Center'																, ; //X3_TITENG
	'Centro de Custo'														, ; //X3_DESCRIC
	'Centro de Costo'														, ; //X3_DESCSPA
	'Cost Center'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CTT'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	'EXISTCPO("CTT", M->COJ_CUSTO)'											, ; //X3_VLDUSER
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
	'COJ'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'COJ_PREFIX'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Prefixo'																, ; //X3_TITULO
	'Prefijo'																, ; //X3_TITSPA
	'Prefix'																, ; //X3_TITENG
	'Prefixo Conta Contabil'												, ; //X3_DESCRIC
	'Prefijo de la Cuenta'													, ; //X3_DESCSPA
	'Account Prefix'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CT2'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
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
	'COJ'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'COJ_COD'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Grupo'																	, ; //X3_TITULO
	'Grupo'																	, ; //X3_TITSPA
	'Group'																	, ; //X3_TITENG
	'Grupo de Aprovacao'													, ; //X3_DESCRIC
	'Grupo de Aprobacion'													, ; //X3_DESCSPA
	'Approval Group'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SAL'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	'EXISTCPO("SAL", M->COJ_COD)'											, ; //X3_VLDUSER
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
	'COJ'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'COJ_DESC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descricao'																, ; //X3_TITULO
	'Descripcion'															, ; //X3_TITSPA
	'Description'															, ; //X3_TITENG
	'Descricao Gr Aprovacao'												, ; //X3_DESCRIC
	'Descripcion Gr Aprobacion'												, ; //X3_DESCSPA
	'Description Approval Gr'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'IF (!INCLUI, POSICIONE("SAL", 1, XFILIAL("SAL")+COJ->COJ_COD,"SAL->AL_DESC"),"")', ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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

//
// Tabela CT1
//
aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'CT1_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	7																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal del Sistema'													, ; //X3_DESCSPA
	'System Branch'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(128) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'CT1_CONTA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod Conta'																, ; //X3_TITULO
	'Cod Cuenta'															, ; //X3_TITSPA
	'Account Code'															, ; //X3_TITENG
	'Codigo da Conta'														, ; //X3_DESCRIC
	'Codigo de la Cuenta'													, ; //X3_DESCSPA
	'Account Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Ctb020cta()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(131) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'003'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'CT1_DESC01'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Moeda 1'															, ; //X3_TITULO
	'Desc Moned 1'															, ; //X3_TITSPA
	'Curr.1 Desc.'															, ; //X3_TITENG
	'Descricao na Moeda 1'													, ; //X3_DESCRIC
	'Descripcion en Moneda 1'												, ; //X3_DESCSPA
	'Currency 1 Description'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(151) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'CT1'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'CT1_DESC02'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Moeda 2'															, ; //X3_TITULO
	'Desc Moned 2'															, ; //X3_TITSPA
	'Curr.2 Desc.'															, ; //X3_TITENG
	'Descricao na Moeda 2'													, ; //X3_DESCRIC
	'Descripcion en Moneda 2'												, ; //X3_DESCSPA
	'Currency 2 Description'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'CT1_DESC03'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Moeda 3'															, ; //X3_TITULO
	'Desc Moned 3'															, ; //X3_TITSPA
	'Curr.3 Desc.'															, ; //X3_TITENG
	'Descricao na Moeda 3'													, ; //X3_DESCRIC
	'Descripcion en Moneda 3'												, ; //X3_DESCSPA
	'Currency 3 Description'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'CT1_DESC04'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Moeda 4'															, ; //X3_TITULO
	'Desc Moned 4'															, ; //X3_TITSPA
	'Curr.4 Desc.'															, ; //X3_TITENG
	'Descricao na Moeda 4'													, ; //X3_DESCRIC
	'Descripcion en Moneda 4'												, ; //X3_DESCSPA
	'Currency 4 Description'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'CT1_DESC05'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Moeda 5'															, ; //X3_TITULO
	'Desc Moned 5'															, ; //X3_TITSPA
	'Curr.5 Desc.'															, ; //X3_TITENG
	'Descricao na Moeda 5'													, ; //X3_DESCRIC
	'Descripcion en Moneda 5'												, ; //X3_DESCSPA
	'Currency 5 Description'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'CT1_CLASSE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Classe Conta'															, ; //X3_TITULO
	'Clase Cuenta'															, ; //X3_TITSPA
	'Accnt.Cat.'															, ; //X3_TITENG
	'Classe da Conta'														, ; //X3_DESCRIC
	'Clase de la Cuenta'													, ; //X3_DESCSPA
	'Account Category'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12").And.Ctb020Prox(.f.).And.Ctb020Var().And.Ctb020LP()'		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(131) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sintetica;2=Analitica'												, ; //X3_CBOX
	'1=Sintetica;2=Analitica'												, ; //X3_CBOXSPA
	'1=Summarized;2=Detailed'												, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'CT1_NORMAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cond Normal'															, ; //X3_TITULO
	'Cond Normal'															, ; //X3_TITSPA
	'Regul.Cond.'															, ; //X3_TITENG
	'Condicao Normal'														, ; //X3_DESCRIC
	'Condicion Normal'														, ; //X3_DESCSPA
	'Regular Condition'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(131) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Devedora;2=Credora'													, ; //X3_CBOX
	'1=Deudora;2=Acreedora'													, ; //X3_CBOXSPA
	'1=Debtor;2=Creditor'													, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'CT1_RES'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod Reduzido'															, ; //X3_TITULO
	'Cod Reducido'															, ; //X3_TITSPA
	'Reduced Code'															, ; //X3_TITENG
	'Codigo Reduzido'														, ; //X3_DESCRIC
	'Codigo Reducido'														, ; //X3_DESCSPA
	'Reduced Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Ctb020NoRe().and.(Vazio() .or. ExistChav("CT1",,2,"CODRESUM"))'		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(146) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'CT1_BLOQ'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cta Bloq'																, ; //X3_TITULO
	'Cta. Bloq.'															, ; //X3_TITSPA
	'Lock.Account'															, ; //X3_TITENG
	'Conta Bloqueada'														, ; //X3_DESCRIC
	'Cuenta Bloqueada'														, ; //X3_DESCSPA
	'Locked Account'														, ; //X3_DESCENG
	'!'																		, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Bloqueada;2=Nao Bloqueada'											, ; //X3_CBOX
	'1=Bloqueada;2=No Bloqueada'											, ; //X3_CBOXSPA
	'1=Locked;2=Unlocked'													, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'CT1_DTBLIN'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt Ini Bloq'															, ; //X3_TITULO
	'Fch Ini Bloq'															, ; //X3_TITSPA
	'Blck.Ini.Dt.'															, ; //X3_TITENG
	'Data Inicio Bloqueio'													, ; //X3_DESCRIC
	'Fecha Inicio Bloqueo'													, ; //X3_DESCSPA
	'Blocking Initial Date'													, ; //X3_DESCENG
	'99/99/9999'															, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'CT1_DTBLFI'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt Fim Bloq'															, ; //X3_TITULO
	'Fch Fin Bloq'															, ; //X3_TITSPA
	'Blck.Fin.Dt.'															, ; //X3_TITENG
	'Data Fim Bloqueio'														, ; //X3_DESCRIC
	'Fecha Fin Bloqueo'														, ; //X3_DESCSPA
	'Blocking Final Date'													, ; //X3_DESCENG
	'99/99/9999'															, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'CT1_DC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dig Controle'															, ; //X3_TITULO
	'Dig Control'															, ; //X3_TITSPA
	'Cont.Digit'															, ; //X3_TITENG
	'Digito de Controle'													, ; //X3_DESCRIC
	'Digitac de Control'													, ; //X3_DESCSPA
	'Control Digit'															, ; //X3_DESCENG
	'!'																		, ; //X3_PICTURE
	'Entre("1","9").And.Ctb020Dc()'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(168)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'CT1_NCUSTO'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dig C. Custo'															, ; //X3_TITULO
	'Dig C. Costo'															, ; //X3_TITSPA
	'C.C.No.Dig.'															, ; //X3_TITENG
	'NrDigitos Centro de Custo'												, ; //X3_DESCRIC
	'Nr.Digit. Centro de Costo'												, ; //X3_DESCSPA
	'Cost Center Digit Number'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Ctb020Cust()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'CT1_CC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod CC Cont'															, ; //X3_TITULO
	'Cod. CC Cont'															, ; //X3_TITSPA
	'Led.Acc.Code'															, ; //X3_TITENG
	'Codigo CC Contabil'													, ; //X3_DESCRIC
	'Codigo CC Contable'													, ; //X3_DESCSPA
	'Ledger Account Code'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'004'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'CT1_CVD02'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Conv M2 Deb'															, ; //X3_TITULO
	'Conv M2 Deb'															, ; //X3_TITSPA
	'Deb C2 Conv'															, ; //X3_TITENG
	'Crit Conv Moeda 2 Debito'												, ; //X3_DESCRIC
	'Crit Conv Moneda 2 Debito'												, ; //X3_DESCSPA
	'Debit Crncy 2 Conv Crit'												, ; //X3_DESCENG
	'!'																		, ; //X3_PICTURE
	'Pertence("123456789")'													, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Diaria;2=Media;3=Mensal;4=Informada;5=Nao tem Conversao;6=Fixo;7=Mensal Historica;8=Media Historica;9=Vencimento', ; //X3_CBOX
	'1=Diaria;2=Promedio;3=Mensual;4=Informada;5=No tiene Conversion;6=Fijo;7=Mensual Hist.;8=Promedio Hist.;9=Vencimiento', ; //X3_CBOXSPA
	'1=Daily;2=Averg;3=Mthly.;4=Informed;5=No Conversion;6=Fixed;7=Monthly History;8=Average History; 9=Due Date', ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'CT1_CVD03'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Conv M3 Deb'															, ; //X3_TITULO
	'Conv M3 Deb'															, ; //X3_TITSPA
	'Deb C3 Conv'															, ; //X3_TITENG
	'Crit Conv Moeda 3 Debito'												, ; //X3_DESCRIC
	'Crit Conv Moneda 3 Debito'												, ; //X3_DESCSPA
	'Debit Crncy 3 Conv Crit'												, ; //X3_DESCENG
	'!'																		, ; //X3_PICTURE
	'Pertence("123456789")'													, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Diaria;2=Media;3=Mensal;4=Informada;5=Nao tem Conversao;6=Fixo;7=Mensal Historica;8=Media Historica;9=Vencimento', ; //X3_CBOX
	'1=Diaria;2=Promedio;3=Mensual;4=Informada;5=No tiene Conversion;6=Fijo;7=Mensual Hist.;8=Promedio Hist.;9=Vencimiento', ; //X3_CBOXSPA
	'1=Daily;2=Averg;3=Mthly.;4=Informed;5=No Conversion;6=Fixed;7=Monthly History;8=Average History;9=Due Date', ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'CT1_CVD04'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Conv M4 Deb'															, ; //X3_TITULO
	'Conv M4 Deb'															, ; //X3_TITSPA
	'Deb C4 Conv'															, ; //X3_TITENG
	'Crit Conv Moeda 4 Debito'												, ; //X3_DESCRIC
	'Crit Conv Moneda 4 Debito'												, ; //X3_DESCSPA
	'Debit Crncy 4 Conv Crit'												, ; //X3_DESCENG
	'!'																		, ; //X3_PICTURE
	'Pertence("123456789")'													, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Diaria;2=Media;3=Mensal;4=Informada;5=Nao tem Conversao;6=Fixo;7=Mensal Historica;8=Media Historica;9=Vencimento', ; //X3_CBOX
	'1=Diaria;2=Promedio;3=Mensual;4=Informada;5=No tiene Conversion;6=Fijo;7=Mensual Hist.;8=Promedio Hist.;9=Vencimiento', ; //X3_CBOXSPA
	'1=Daily;2=Averg;3=Mthly.;4=Informed;5=No Conversion;6=Fixed;7=Monthly History;8=Average History;9=Due Date', ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'CT1_CVD05'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Conv M5 Deb'															, ; //X3_TITULO
	'Conv M5 Deb'															, ; //X3_TITSPA
	'Deb C5 Conv'															, ; //X3_TITENG
	'Crit Conv Moeda 5 Debito'												, ; //X3_DESCRIC
	'Crit Conv Moneda 5 Debito'												, ; //X3_DESCSPA
	'Debit Crncy 5 Conv Crit'												, ; //X3_DESCENG
	'!'																		, ; //X3_PICTURE
	'Pertence("123456789")'													, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Diaria;2=Media;3=Mensal;4=Informada;5=Nao tem Conversao;6=Fixo;7=Mensal Historica;8=Media Historica;9=Vencimento', ; //X3_CBOX
	'1=Diaria;2=Promedio;3=Mensual;4=Informada;5=No tiene Conversion;6=Fijo;7=Mensual Hist.;8=Promedio Hist.;9=Vencimiento', ; //X3_CBOXSPA
	'1=Daily;2=Averg;3=Mthly.;4=Informed;5=No Conversion;6=Fixed;7=Monthly History;8=Average History;9=Due Date', ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'CT1_CVC02'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Conv M2 Crd'															, ; //X3_TITULO
	'Conv M2 Crd'															, ; //X3_TITSPA
	'Crd C2 Conv'															, ; //X3_TITENG
	'Crit Conv Moeda 2 Credito'												, ; //X3_DESCRIC
	'Crit Conv Moneda 2 Credit'												, ; //X3_DESCSPA
	'Credit Crncy 2 Conv Crit'												, ; //X3_DESCENG
	'!'																		, ; //X3_PICTURE
	'Pertence("123456789")'													, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Diaria;2=Media;3=Mensal;4=Informada;5=Nao tem Conversao;6=Fixo;7=Mensal Historica;8=Media Historica;9=Vencimento', ; //X3_CBOX
	'1=Diaria;2=Promedio;3=Mensual;4=Informada;5=No tiene Conversion;6=Fijo;7=Mensual Hist.;8=Promedio Hist.;9=Vencimiento', ; //X3_CBOXSPA
	'1=Daily;2=Averg;3=Mthly.;4=Informed;5=No Conversion;6=Fixed;7=Monthly History;8=Average History;9=Due Date', ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'22'																	, ; //X3_ORDEM
	'CT1_CVC03'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Conv M3 Crd'															, ; //X3_TITULO
	'Conv M3 Crd'															, ; //X3_TITSPA
	'Crd C3 Conv'															, ; //X3_TITENG
	'Crit Conv Moeda 3 Credito'												, ; //X3_DESCRIC
	'Crit Conv Moneda 3 Credit'												, ; //X3_DESCSPA
	'Credit Crncy 3 Conv Crit'												, ; //X3_DESCENG
	'!'																		, ; //X3_PICTURE
	'Pertence("123456789")'													, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Diaria;2=Media;3=Mensal;4=Informada;5=Nao tem Conversao;6=Fixo;7=Mensal Historica;8=Media Historica;9=Vencimento', ; //X3_CBOX
	'1=Diaria;2=Promedio;3=Mensual;4=Informada;5=No tiene Conversion;6=Fijo;7=Mensual Hist.;8=Promedio Hist.;9=Vencimiento', ; //X3_CBOXSPA
	'1=Daily;2=Averg;3=Mthly.;4=Informed;5=No Conversion;6=Fixed;7=Monthly History;8=Average History;9=Due Date', ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'CT1_CVC04'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Conv M4 Crd'															, ; //X3_TITULO
	'Conv M4 Crd'															, ; //X3_TITSPA
	'Crd C4 Conv'															, ; //X3_TITENG
	'Crit Conv Moeda 4 Credito'												, ; //X3_DESCRIC
	'Crit Conv Moneda 4 Credit'												, ; //X3_DESCSPA
	'Credit Crncy 4 Conv Crit'												, ; //X3_DESCENG
	'!'																		, ; //X3_PICTURE
	'Pertence("123456789")'													, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Diaria;2=Media;3=Mensal;4=Informada;5=Nao tem Conversao;6=Fixo;7=Mensal Historica;8=Media Historica;9=Vencimento', ; //X3_CBOX
	'1=Diaria;2=Promedio;3=Mensual;4=Informada;5=No tiene Conversion;6=Fijo;7=Mensual Hist.;8=Promedio Hist.;9=Vencimiento', ; //X3_CBOXSPA
	'1=Daily;2=Averg;3=Mthly.;4=Informed;5=No Conversion;6=Fixed;7=Monthly History;8=Average History;9=Due Date', ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'24'																	, ; //X3_ORDEM
	'CT1_CVC05'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Conv M5 Crd'															, ; //X3_TITULO
	'Conv M5 Crd'															, ; //X3_TITSPA
	'Crd C5 Conv'															, ; //X3_TITENG
	'Crit Conv Moeda 5 Credito'												, ; //X3_DESCRIC
	'Crit Conv Moneda 5 Credit'												, ; //X3_DESCSPA
	'Credit Crncy 5 Conv Crit'												, ; //X3_DESCENG
	'!'																		, ; //X3_PICTURE
	'Pertence("123456789")'													, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Diaria;2=Media;3=Mensal;4=Informada;5=Nao tem Conversao;6=Fixo;7=Mensal Historica;8=Media Historica;9=Vencimento', ; //X3_CBOX
	'1=Diaria;2=Promedio;3=Mensual;4=Informada;5=No tiene Conversion;6=Fijo;7=Mensual Hist.;8=Promedio Hist.;9=Vencimiento', ; //X3_CBOXSPA
	'1=Daily;2=Averg;3=Mthly.;4=Informed;5=No Conversion;6=Fixed;7=Monthly History;8=Average History;9=Due Date', ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'25'																	, ; //X3_ORDEM
	'CT1_CTASUP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cta Superior'															, ; //X3_TITULO
	'Cta. Superio'															, ; //X3_TITSPA
	'Superior Acc'															, ; //X3_TITENG
	'Conta Superior'														, ; //X3_DESCRIC
	'Cuenta Superior'														, ; //X3_DESCSPA
	'Superior Account'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ValCtaSup(M->CT1_CTASUP,M->CT1_CONTA)'									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CT1'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'003'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'26'																	, ; //X3_ORDEM
	'CT1_HP'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hist Padrao'															, ; //X3_TITULO
	'Hist Estand.'															, ; //X3_TITSPA
	'Stand.Hist.'															, ; //X3_TITENG
	'Historico Padrao'														, ; //X3_DESCRIC
	'Historial Estandar'													, ; //X3_DESCSPA
	'Standard History'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio().Or.ExistCpo("CT8",,1)'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CT8'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(198) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'27'																	, ; //X3_ORDEM
	'CT1_ACITEM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Aceita Item'															, ; //X3_TITULO
	'+Acept Item?'															, ; //X3_TITSPA
	'Accept Item?'															, ; //X3_TITENG
	'Aceita Item no Lcto Cont?'												, ; //X3_DESCRIC
	'+Acepta Item  Asto.Cont.?'												, ; //X3_DESCSPA
	'Accep.Item in Acc. Entry?'												, ; //X3_DESCENG
	'!'																		, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Nao'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'28'																	, ; //X3_ORDEM
	'CT1_ACCUST'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Aceita CC'																, ; //X3_TITULO
	'+Acepta CC ?'															, ; //X3_TITSPA
	'Accept CC'																, ; //X3_TITENG
	'Aceita CC no Lcto Cont?'												, ; //X3_DESCRIC
	'+Acepta CC en Asto.Cont.?'												, ; //X3_DESCSPA
	'Accep. CC in Acc. Entry'												, ; //X3_DESCENG
	'!'																		, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Nao'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'29'																	, ; //X3_ORDEM
	'CT1_ACCLVL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Aceita CLVL'															, ; //X3_TITULO
	'+Acept CLVL?'															, ; //X3_TITSPA
	'Accept VlCl?'															, ; //X3_TITENG
	'Aceita Cl Vl no Lcto ?'												, ; //X3_DESCRIC
	'+Acepta Cl Vl en Asto.  ?'												, ; //X3_DESCSPA
	'Accep.Val.Clas.in Entry'												, ; //X3_DESCENG
	'!'																		, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Nao'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'30'																	, ; //X3_ORDEM
	'CT1_DTEXIS'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt Ini Exist'															, ; //X3_TITULO
	'Fch Ini Exis'															, ; //X3_TITSPA
	'Exst.Ini.Dt.'															, ; //X3_TITENG
	'Data Inicio Existencia'												, ; //X3_DESCRIC
	'Fecha Inicio Existencia'												, ; //X3_DESCSPA
	'Existence Initial Date'												, ; //X3_DESCENG
	'99/99/9999'															, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(168)					, ; //X3_USADO
	'CTOD("01/01/80")'														, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(198) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'31'																	, ; //X3_ORDEM
	'CT1_DTEXSF'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt Fim Exist'															, ; //X3_TITULO
	'Fch Fin Exis'															, ; //X3_TITSPA
	'Fin.Exist.Dt'															, ; //X3_TITENG
	'Data Final de Existencia'												, ; //X3_DESCRIC
	'Fecha Final de Existencia'												, ; //X3_DESCSPA
	'Final Existence Date'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(168)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(65)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'32'																	, ; //X3_ORDEM
	'CT1_CTAVM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Var Monet'																, ; //X3_TITULO
	'Var Monet'																, ; //X3_TITSPA
	'Monet.Var.'															, ; //X3_TITENG
	'Conta Var Monetaria'													, ; //X3_DESCRIC
	'Cuenta Var Monetaria'													, ; //X3_DESCSPA
	'Monetary Variat. Account'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio().Or.ValidaConta(M->CT1_CTAVM)'									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'GetMv("MV_CTAVM")'														, ; //X3_RELACAO
	'CT1'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(198) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'003'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'33'																	, ; //X3_ORDEM
	'CT1_CTARED'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Red Variacao'															, ; //X3_TITULO
	'Red Variac.'															, ; //X3_TITSPA
	'Variat.Red.'															, ; //X3_TITENG
	'Conta Redutora Var Monet'												, ; //X3_DESCRIC
	'Cuenta Reductor.Var Monet'												, ; //X3_DESCSPA
	'Monet.Var. Reduc.Account'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio().Or.ValidaConta(M->CT1_CTARED)'									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CT1'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(198) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'003'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'34'																	, ; //X3_ORDEM
	'CT1_CTALP'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Lucr/Perd'																, ; //X3_TITULO
	'Gananc/Perd'															, ; //X3_TITSPA
	'Profit/Loss'															, ; //X3_TITENG
	'Conta Lucros/Perdas'													, ; //X3_DESCRIC
	'Cuenta Ganancias/Perdidas'												, ; //X3_DESCSPA
	'Profit/Loss Account'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"Vazio() .Or. ValidaConta(M->CT1_CTALP) .Or. (M->CT1_CTALP = '*')"		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CT1'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(198) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'003'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'35'																	, ; //X3_ORDEM
	'CT1_CTAPON'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ponte LP'																, ; //X3_TITULO
	'Puente LP'																, ; //X3_TITSPA
	'P/L Bridge'															, ; //X3_TITENG
	'Conta Ponte Lucros/Perdas'												, ; //X3_DESCRIC
	'Cuenta Puente Gananc/Perd'												, ; //X3_DESCSPA
	'Profit/Loss Bridge Accoun'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"Vazio() .Or. ValidaConta(M->CT1_CTAPON) .Or. (M->CT1_CTAPON = '*')"	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CT1'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(198) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'003'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'36'																	, ; //X3_ORDEM
	'CT1_BOOK'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Conf. Livros'															, ; //X3_TITULO
	'Conf. Libros'															, ; //X3_TITSPA
	'T.Rec.Conf.'															, ; //X3_TITENG
	'Configuracao de Livros'												, ; //X3_DESCRIC
	'Configuracion de Libros'												, ; //X3_DESCSPA
	'Tax Records Config.'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'37'																	, ; //X3_ORDEM
	'CT1_GRUPO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Natureza'																, ; //X3_TITULO
	'Modalidad'																, ; //X3_TITSPA
	'Class'																	, ; //X3_TITENG
	'Natureza Contabil'														, ; //X3_DESCRIC
	'Modalidad Contable'													, ; //X3_DESCSPA
	'Accounting class'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. ExistCpo("CTR",,1)'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CTR'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'CT1'																	, ; //X3_ARQUIVO
	'38'																	, ; //X3_ORDEM
	'CT1_AGLSLD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Aglut.Saldo'															, ; //X3_TITULO
	'+Aglut.Sdo.?'															, ; //X3_TITSPA
	'Group Bal. ?'															, ; //X3_TITENG
	'Aglutina Saldos         ?'												, ; //X3_DESCRIC
	'+Aglomera Saldos        ?'												, ; //X3_DESCSPA
	'Group Balances'														, ; //X3_DESCENG
	'!'																		, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Nao'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'39'																	, ; //X3_ORDEM
	'CT1_RGNV1'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Regra Nivel1'															, ; //X3_TITULO
	'Regl.Nivel 1'															, ; //X3_TITSPA
	'Level 1 Rule'															, ; //X3_TITENG
	'Regra de Ligacao Nivel 1'												, ; //X3_DESCRIC
	'Regla de Vinculo Nivel 1'												, ; //X3_DESCSPA
	'Level 1 Linking Rule'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. CtbValLig(M->CT1_CLASSE)'									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'40'																	, ; //X3_ORDEM
	'CT1_RGNV2'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Regra Nivel2'															, ; //X3_TITULO
	'Regl.Nivel 2'															, ; //X3_TITSPA
	'Level 2 Rule'															, ; //X3_TITENG
	'Regra de Ligacao Nivel 2'												, ; //X3_DESCRIC
	'Regla de Vinculo Nivel 2'												, ; //X3_DESCSPA
	'Level 2 Linking Rule'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or.  CtbValLig(M->CT1_CLASSE)'								, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'41'																	, ; //X3_ORDEM
	'CT1_RGNV3'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Regra Nivel3'															, ; //X3_TITULO
	'Regl.Nivel 3'															, ; //X3_TITSPA
	'Level 3 Rule'															, ; //X3_TITENG
	'Regra de Ligacao Nivel 3'												, ; //X3_DESCRIC
	'Regla de Vinculo Nivel 3'												, ; //X3_DESCSPA
	'Level 3 Linking Rule'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. CtbValLig(M->CT1_CLASSE)'									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'42'																	, ; //X3_ORDEM
	'CT1_CCOBRG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'CC Obrigat.'															, ; //X3_TITULO
	'+CC Oblig. ?'															, ; //X3_TITSPA
	'Mand.CC.'																, ; //X3_TITENG
	'CC Obrigatorio Lcto Cont?'												, ; //X3_DESCRIC
	'+CC Oblig. en Asto.Cont.?'												, ; //X3_DESCSPA
	'Accnt.Entry Mand.CC.'													, ; //X3_DESCENG
	'!'																		, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Nao'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'43'																	, ; //X3_ORDEM
	'CT1_ITOBRG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item Obrig.'															, ; //X3_TITULO
	'+Item Obl. ?'															, ; //X3_TITSPA
	'Item Comp. ?'															, ; //X3_TITENG
	'Item Obrig. Lcto Cont?'												, ; //X3_DESCRIC
	'+Item Oblig. Asto.Cont.?'												, ; //X3_DESCSPA
	'Compulsory Item Ac.Entry?'												, ; //X3_DESCENG
	'!'																		, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Nao'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'44'																	, ; //X3_ORDEM
	'CT1_CLOBRG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'CLVL Obrig.'															, ; //X3_TITULO
	'+CLVL Obl. ?'															, ; //X3_TITSPA
	'M.Vl.Cl.Ent.'															, ; //X3_TITENG
	'Cl Vl Obrigatorio Lcto ?'												, ; //X3_DESCRIC
	'+Cl Vl Oblig. en Asto.?'												, ; //X3_DESCSPA
	'Mandat.Value Class Entry'												, ; //X3_DESCENG
	'!'																		, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Nao'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'45'																	, ; //X3_ORDEM
	'CT1_TRNSEF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ajuste Conv'															, ; //X3_TITULO
	'Ajuste Conv'															, ; //X3_TITSPA
	'Conv. Adj.'															, ; //X3_TITENG
	'Conta de Ajuste da Conver'												, ; //X3_DESCRIC
	'Cuenta de Ajuste de Conv.'												, ; //X3_DESCSPA
	'Conv. Adjust. Account'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or.  ValidaConta(M->CT1_TRNSEF)'								, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CT1'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'003'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'46'																	, ; //X3_ORDEM
	'CT1_AGLUT'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Aglutina'																, ; //X3_TITULO
	'Aglomera'																, ; //X3_TITSPA
	'Group'																	, ; //X3_TITENG
	'Aglutina'																, ; //X3_DESCRIC
	'Aglomera'																, ; //X3_DESCSPA
	'Group'																	, ; //X3_DESCENG
	'!'																		, ; //X3_PICTURE
	'Vazio() .Or. Pertence("12")'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim; 2=Nao'															, ; //X3_CBOX
	'1=Si; 2=No'															, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'47'																	, ; //X3_ORDEM
	'CT1_LALUR'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Lalur'															, ; //X3_TITULO
	'Tipo Lalur'															, ; //X3_TITSPA
	'Lalur Type'															, ; //X3_TITENG
	'Tipo de Conta Lalur'													, ; //X3_DESCRIC
	'TipoCta.LibroDet.GciaReal'												, ; //X3_DESCSPA
	'Lalur Account Type'													, ; //X3_DESCENG
	'!'																		, ; //X3_PICTURE
	'Pertence(" 012345")'													, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"0"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'0=Nao pertence;1=Adicao dedutivel;2=Adicao Indedutivel;3=Exclusao Dedutivel;4=Exclusao Indedutivel;5=Lucro Liq. antes da C.S.', ; //X3_CBOX
	'0=No pertenrvr;1=Suma deducible;2=Suma No deducible;3=Borrado Deducible;4=Borrado no deducible;5=Gananc.Neta antes de C.S.', ; //X3_CBOXSPA
	'0=Doesn¦t Belong;1=Deduct. Add.;2=Non Deduc. Add.;3=Deduc. Exclusion;4=Non Deduc. Excl.;5=Net Profit before C.S.', ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'48'																	, ; //X3_ORDEM
	'CT1_CTLALU'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Conta Lalur'															, ; //X3_TITULO
	'Cuenta LALUR'															, ; //X3_TITSPA
	'Lalur Act.'															, ; //X3_TITENG
	'Conta Lalur'															, ; //X3_DESCRIC
	'Cuenta Lalur'															, ; //X3_DESCSPA
	'Lalur Account'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CT1'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(150) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'003'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'49'																	, ; //X3_ORDEM
	'CT1_TPLALU'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Class.Lalur'															, ; //X3_TITULO
	'Clas Lalur'															, ; //X3_TITSPA
	'LALUR class.'															, ; //X3_TITENG
	'Classificação no Lalur'												, ; //X3_DESCRIC
	'Clasificacion en el Lalur'												, ; //X3_DESCSPA
	'LALUR classification'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'LL'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'50'																	, ; //X3_ORDEM
	'CT1_LALHIR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hist.Lalur ?'															, ; //X3_TITULO
	'¿Hist.Lalur?'															, ; //X3_TITSPA
	'LALURhistory'															, ; //X3_TITENG
	'Historico no Lalur ?'													, ; //X3_DESCRIC
	'Historial en Lalur'													, ; //X3_DESCSPA
	'LALUR history'															, ; //X3_DESCENG
	'@9'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(214) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Não'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'51'																	, ; //X3_ORDEM
	'CT1_RATEIO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Rateio'															, ; //X3_TITULO
	'Cod.Prorrat.'															, ; //X3_TITSPA
	'Prorat. Code'															, ; //X3_TITENG
	'Codigo de Rateio'														, ; //X3_DESCRIC
	'Codigo de Prorrateo'													, ; //X3_DESCSPA
	'Proration Code'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. ExistCpo("CT9")'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CT9'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'52'																	, ; //X3_ORDEM
	'CT1_ESTOUR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Conta Estour'															, ; //X3_TITULO
	'Cuenta Exced'															, ; //X3_TITSPA
	'Revers. Act.'															, ; //X3_TITENG
	'Conta Estourada'														, ; //X3_DESCRIC
	'Cuenta Excedida'														, ; //X3_DESCSPA
	'Reversed Account'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence(" 12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(128) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Nao'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'53'																	, ; //X3_ORDEM
	'CT1_CODIMP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod Impress'															, ; //X3_TITULO
	'Cod Impres'															, ; //X3_TITSPA
	'Print. Code'															, ; //X3_TITENG
	'Codigo de Impressao'													, ; //X3_DESCRIC
	'Codigo de Impresion'													, ; //X3_DESCSPA
	'Printing Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(198) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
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
	'003'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'54'																	, ; //X3_ORDEM
	'CT1_AJ_INF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ajusta Inf?'															, ; //X3_TITULO
	'Ajusta Inf'															, ; //X3_TITSPA
	'InflationAdj'															, ; //X3_TITENG
	'Ajusta por inflacao'													, ; //X3_DESCRIC
	'Ajusta por Inflacion'													, ; //X3_DESCSPA
	'Inflation Adjustment'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	"PERTENCE('12')"														, ; //X3_VLDUSER
	'1=Sim;2=Nao'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	"M->CT1_CLASSE=='2'"													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'55'																	, ; //X3_ORDEM
	'CT1_NATCTA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nat. Conta'															, ; //X3_TITULO
	'Mod. Cuenta'															, ; //X3_TITSPA
	'Account Nat.'															, ; //X3_TITENG
	'Natureza da conta Contabi'												, ; //X3_DESCRIC
	'Modal. de la Cta. Contab.'												, ; //X3_DESCSPA
	'Ledger Account Nature'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"Pertence('01,02,03,04,05,09')"											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(128) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'01=Conta de Ativo;02=Conta de Passivo;03=Patrimônio Líquido;04=Conta de Resultado;05=Conta de Compensação;09=Outras', ; //X3_CBOX
	'01=Cuenta de Activo;02=Cuenta de Pasivo;03=Patrimonio Neto;04=Cuenta de Resultado;05=Cuenta de Compensacion;09=Otras', ; //X3_CBOXSPA
	'01=Asset Account;02=Liability Account;03=Net Equity;04=Result Account;05=Compensation Account;09=Others', ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'56'																	, ; //X3_ORDEM
	'CT1_ACATIV'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ac.Outra At?'															, ; //X3_TITULO
	'Ac.Outra At?'															, ; //X3_TITSPA
	'Ac.Outra At?'															, ; //X3_TITENG
	'Aceita Outra Atividade?'												, ; //X3_DESCRIC
	'Aceita Outra Atividade?'												, ; //X3_DESCSPA
	'Aceita Outra Atividade?'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'PERTENCE("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Não'															, ; //X3_CBOX
	'1=Sim;2=Não'															, ; //X3_CBOXSPA
	'1=Sim;2=Não'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'57'																	, ; //X3_ORDEM
	'CT1_ATOBRG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Outr.At.Ob?'															, ; //X3_TITULO
	'Outr.At.Ob?'															, ; //X3_TITSPA
	'Outr.At.Ob?'															, ; //X3_TITENG
	'Outra ativ. obrigatoria?'												, ; //X3_DESCRIC
	'Outra ativ. obrigatoria?'												, ; //X3_DESCSPA
	'Outra ativ. obrigatoria?'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'PERTENCE("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Não'															, ; //X3_CBOX
	'1=Sim;2=Não'															, ; //X3_CBOXSPA
	'1=Sim;2=Não'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'58'																	, ; //X3_ORDEM
	'CT1_ACET05'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Aceita Ent05'															, ; //X3_TITULO
	'Acepta Ent05'															, ; //X3_TITSPA
	'Accept Ent05'															, ; //X3_TITENG
	'Aceita entidade 05?'													, ; //X3_DESCRIC
	'Acepta ente 05'														, ; //X3_DESCSPA
	'Accept Entity 05'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"pertence('12')"														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	"'2'"																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Nao'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'59'																	, ; //X3_ORDEM
	'CT1_05OBRG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Obrg.Ent.05?'															, ; //X3_TITULO
	'Oblig.Ent.05'															, ; //X3_TITSPA
	'Mand.Ent.05'															, ; //X3_TITENG
	'Obrigatória entidade 05?'												, ; //X3_DESCRIC
	'Obligatoria ente 05'													, ; //X3_DESCSPA
	'Mandatory Entity 05'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"pertence('12')"														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	"'2'"																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Nao'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'60'																	, ; //X3_ORDEM
	'CT1_INDNAT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Class. Manad'															, ; //X3_TITULO
	'Clas. Manad'															, ; //X3_TITSPA
	'Manad Class.'															, ; //X3_TITENG
	'Class. Manad'															, ; //X3_DESCRIC
	'Clas. Manad'															, ; //X3_DESCSPA
	'Manad Class.'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(128) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Ativo; 2=Passivo; 3=Patrimônio Líquido; 4=Despesa/Custo; 5=Receita; 9=Outros', ; //X3_CBOX
	'1=Activo; 2=Pasivo; 3=Patrimonio Neto; 4=Gasto/Costo; 5=Ingreso; 9=Otros'	, ; //X3_CBOXSPA
	'1=Assets; 2=Liabilities; 3=Net Equity; 4=Expense/Cost; 5=Income; 9=Others'	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'61'																	, ; //X3_ORDEM
	'CT1_SPEDST'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'SPED Sint.'															, ; //X3_TITULO
	'SPED Sint.'															, ; //X3_TITSPA
	'SPED Sint.'															, ; //X3_TITENG
	'SPED Conta Sintetica'													, ; //X3_DESCRIC
	'SPED Conta Sintetica'													, ; //X3_DESCSPA
	'SPED Conta Sintetica'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"Pertence('1,2')"														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Não'															, ; //X3_CBOX
	'1=Sim;2=Não'															, ; //X3_CBOXSPA
	'1=Sim;2=Não'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'62'																	, ; //X3_ORDEM
	'CT1_NTSPED'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nat. Conta'															, ; //X3_TITULO
	'Nat. Conta'															, ; //X3_TITSPA
	'Nat. Conta'															, ; //X3_TITENG
	'Natureza da conta contabi'												, ; //X3_DESCRIC
	'Natureza da conta contabi'												, ; //X3_DESCSPA
	'Natureza da conta contabi'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	"Pertence('01,02,03,04,05,09')"											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'01=Conta de Ativo;02=Conta de Passivo;03=Patrimônio Líquido;04=Conta de Resultado;05=Conta de Compensação;09=Outras', ; //X3_CBOX
	'01=Conta de Ativo;02=Conta de Passivo;03=Patrimônio Líquido;04=Conta de Resultado;05=Conta de Compensação;09=Outras', ; //X3_CBOXSPA
	'01=Conta de Ativo;02=Contas de Passivo;03=Patrimônio Líquido;04=Contas de Resultado;05=Conta de Compensação;09=Outras', ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'63'																	, ; //X3_ORDEM
	'CT1_ACAT01'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ativ.01 Ac.'															, ; //X3_TITULO
	'Ativ.01 Ac.'															, ; //X3_TITSPA
	'Ativ.01 Ac.'															, ; //X3_TITENG
	'Aceita Atividade 01'													, ; //X3_DESCRIC
	'Aceita Atividade 01'													, ; //X3_DESCSPA
	'Aceita Atividade 01'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'PERTENCE("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Não'															, ; //X3_CBOX
	'1=Sim;2=Não'															, ; //X3_CBOXSPA
	'1=Sim;2=Não'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'64'																	, ; //X3_ORDEM
	'CT1_AT01OB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ativ.01 Ob.'															, ; //X3_TITULO
	'Ativ.01 Ob.'															, ; //X3_TITSPA
	'Ativ.01 Ob.'															, ; //X3_TITENG
	'Obrigatório Ativ.01'													, ; //X3_DESCRIC
	'Obrigatório Ativ.01'													, ; //X3_DESCSPA
	'Obrigatório Ativ.01'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'PERTENCE("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Não'															, ; //X3_CBOX
	'1=Sim;2=Não'															, ; //X3_CBOXSPA
	'1=Sim;2=Não'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'65'																	, ; //X3_ORDEM
	'CT1_ACAT02'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ativ.02 Ac.'															, ; //X3_TITULO
	'Ativ.02 Ac.'															, ; //X3_TITSPA
	'Ativ.02 Ac.'															, ; //X3_TITENG
	'Aceita Atividade 02'													, ; //X3_DESCRIC
	'Aceita Atividade 02'													, ; //X3_DESCSPA
	'Aceita Atividade 02'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'PERTENCE("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Não'															, ; //X3_CBOX
	'1=Sim;2=Não'															, ; //X3_CBOXSPA
	'1=Sim;2=Não'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'66'																	, ; //X3_ORDEM
	'CT1_AT02OB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ativ.02 Ob.'															, ; //X3_TITULO
	'Ativ.02 Ob.'															, ; //X3_TITSPA
	'Ativ.02 Ob.'															, ; //X3_TITENG
	'Obrigatório Ativ.02'													, ; //X3_DESCRIC
	'Obrigatório Ativ.02'													, ; //X3_DESCSPA
	'Obrigatório Ativ.02'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'PERTENCE("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Não'															, ; //X3_CBOX
	'1=Sim;2=Não'															, ; //X3_CBOXSPA
	'1=Sim;2=Não'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'67'																	, ; //X3_ORDEM
	'CT1_ACAT03'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ativ.03 Ac.'															, ; //X3_TITULO
	'Ativ.03 Ac.'															, ; //X3_TITSPA
	'Ativ.03 Ac.'															, ; //X3_TITENG
	'Aceita Atividade 03'													, ; //X3_DESCRIC
	'Aceita Atividade 03'													, ; //X3_DESCSPA
	'Aceita Atividade 03'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'PERTENCE("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Não'															, ; //X3_CBOX
	'1=Sim;2=Não'															, ; //X3_CBOXSPA
	'1=Sim;2=Não'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'68'																	, ; //X3_ORDEM
	'CT1_AT03OB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ativ.03 Ob.'															, ; //X3_TITULO
	'Ativ.03 Ob.'															, ; //X3_TITSPA
	'Ativ.03 Ob.'															, ; //X3_TITENG
	'Obrigatório Ativ.03'													, ; //X3_DESCRIC
	'Obrigatório Ativ.03'													, ; //X3_DESCSPA
	'Obrigatório Ativ.03'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'PERTENCE("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Não'															, ; //X3_CBOX
	'1=Sim;2=Não'															, ; //X3_CBOXSPA
	'1=Sim;2=Não'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'69'																	, ; //X3_ORDEM
	'CT1_ACAT04'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ativ.04 Ac.'															, ; //X3_TITULO
	'Ativ.04 Ac.'															, ; //X3_TITSPA
	'Ativ.04 Ac.'															, ; //X3_TITENG
	'Aceita Atividade 04'													, ; //X3_DESCRIC
	'Aceita Atividade 04'													, ; //X3_DESCSPA
	'Aceita Atividade 04'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'PERTENCE("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Não'															, ; //X3_CBOX
	'1=Sim;2=Não'															, ; //X3_CBOXSPA
	'1=Sim;2=Não'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'70'																	, ; //X3_ORDEM
	'CT1_AT04OB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ativ.04 Ob.'															, ; //X3_TITULO
	'Ativ.04 Ob.'															, ; //X3_TITSPA
	'Ativ.04 Ob.'															, ; //X3_TITENG
	'Obrigatório Ativ.04'													, ; //X3_DESCRIC
	'Obrigatório Ativ.04'													, ; //X3_DESCSPA
	'Obrigatório Ativ.04'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'PERTENCE("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Não'															, ; //X3_CBOX
	'1=Sim;2=Não'															, ; //X3_CBOXSPA
	'1=Sim;2=Não'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'71'																	, ; //X3_ORDEM
	'CT1_TPO01'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo 01'																, ; //X3_TITULO
	'Tipo 01'																, ; //X3_TITSPA
	'Tipo 01'																, ; //X3_TITENG
	'Tipo 01'																, ; //X3_DESCRIC
	'Tipo 01'																, ; //X3_DESCSPA
	'Tipo 01'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'1'																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'72'																	, ; //X3_ORDEM
	'CT1_TPO02'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo 02'																, ; //X3_TITULO
	'Tipo 02'																, ; //X3_TITSPA
	'Tipo 02'																, ; //X3_TITENG
	'Tipo 02'																, ; //X3_DESCRIC
	'Tipo 02'																, ; //X3_DESCSPA
	'Tipo 02'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'1'																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'73'																	, ; //X3_ORDEM
	'CT1_TPO03'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo 03'																, ; //X3_TITULO
	'Tipo 03'																, ; //X3_TITSPA
	'Tipo 03'																, ; //X3_TITENG
	'Tipo 03'																, ; //X3_DESCRIC
	'Tipo 03'																, ; //X3_DESCSPA
	'Tipo 03'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'1'																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'74'																	, ; //X3_ORDEM
	'CT1_TPO04'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo 04'																, ; //X3_TITULO
	'Tipo 04'																, ; //X3_TITSPA
	'Tipo 04'																, ; //X3_TITENG
	'Tipo 04'																, ; //X3_DESCRIC
	'Tipo 04'																, ; //X3_DESCSPA
	'Tipo 04'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'1'																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CT1'																	, ; //X3_ARQUIVO
	'75'																	, ; //X3_ORDEM
	'CT1_PREFIX'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Prefixo'																, ; //X3_TITULO
	'Prefijo'																, ; //X3_TITSPA
	'Prefix'																, ; //X3_TITENG
	'Prefixo da Conta Contabil'												, ; //X3_DESCRIC
	'Prefijo de la Cuenta'													, ; //X3_DESCSPA
	'Prefix Account'														, ; //X3_DESCENG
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
	'U'																		, ; //X3_PROPRI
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
// Tabela SC1
//
aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'C1_FILIAL'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	7																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial'																, ; //X3_TITULO
	'Sucursal'																, ; //X3_TITSPA
	'Branch'																, ; //X3_TITENG
	'Filial do Sistema'														, ; //X3_DESCRIC
	'Sucursal del Sistema'													, ; //X3_DESCSPA
	'System Branch'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'A110DtNec()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(128) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'C1_NUM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Numero da SC'															, ; //X3_TITULO
	'Nro.Solc.Com'															, ; //X3_TITSPA
	'P.R. No.'																, ; //X3_TITENG
	'Numero da Solic.de Compra'												, ; //X3_DESCRIC
	'Nro. Solicitud de Compra'												, ; //X3_DESCSPA
	'Purchase Requis. Number'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'A110Numero(M->C1_NUM)'													, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, ; //X3_USADO
	'GetSX8Num("SC1")'														, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(131) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	'CM060VL4()'															, ; //X3_VLDUSER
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
	'SC1'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'C1_ITEM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item da SC'															, ; //X3_TITULO
	'Item Sl.Comp'															, ; //X3_TITSPA
	'Pur.Req.Item'															, ; //X3_TITENG
	'Item da Solicitacao'													, ; //X3_DESCRIC
	'Item de la Solicitud'													, ; //X3_DESCSPA
	'Purchase Request Item'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	'SC1'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'C1_PRODUTO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Produto'																, ; //X3_TITULO
	'Producto'																, ; //X3_TITSPA
	'Product'																, ; //X3_TITENG
	'Codigo do Produto'														, ; //X3_DESCRIC
	'Codigo del Producto'													, ; //X3_DESCSPA
	'Code of Product'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'A093Prod().And.A110Produto()'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SB1'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(131) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'C1_UM'																	, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Unid Medida'															, ; //X3_TITULO
	'Unid. Medida'															, ; //X3_TITSPA
	'Measure Unit'															, ; //X3_TITENG
	'Unidade de medida'														, ; //X3_DESCRIC
	'Unidad de Medida'														, ; //X3_DESCSPA
	'Unit of Measure'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("SAH")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SAH'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(131) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	'SC1'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'C1_QUANT'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Quantidade'															, ; //X3_TITULO
	'Cantidad'																, ; //X3_TITSPA
	'Quantity'																, ; //X3_TITENG
	'Quantidade da SC'														, ; //X3_DESCRIC
	'Cantidad de la SC'														, ; //X3_DESCSPA
	'Quantity Purchase Requis.'												, ; //X3_DESCENG
	'@E 999999999.99'														, ; //X3_PICTURE
	'positivo().and.A110QtdGra().and.A110valid("Q").And.A100Segum().And.PMSQtdeSC()', ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(155) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'SC1'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'C1_SEGUM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Segunda UM'															, ; //X3_TITULO
	'Segunda UM'															, ; //X3_TITSPA
	'2nd U.Meas.'															, ; //X3_TITENG
	'Segunda Unidade de Medida'												, ; //X3_DESCRIC
	'Segunda Unidad de Medida'												, ; //X3_DESCSPA
	'2nd. Unit of Measure'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio().Or.ExistCpo("SAH")'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SAH'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(144) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	'SC1'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'C1_QTSEGUM'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Qtd. 2a UM'															, ; //X3_TITULO
	'Ctd 2a. UM'															, ; //X3_TITSPA
	'2nd M.U.Qty.'															, ; //X3_TITENG
	'Qtde na Segunda Unidade'												, ; //X3_DESCRIC
	'Cantidad 2a.Unidad Medida'												, ; //X3_DESCSPA
	'Quantity in 2 Meas. Unit'												, ; //X3_DESCENG
	'@E 99999999.99'														, ; //X3_PICTURE
	'(positivo().or.Vazio()).and.A110QtdGra().And.A100Segum().And.PMSQtdeSC()'	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(154) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'C1_VUNIT'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	11																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vlr Unitario'															, ; //X3_TITULO
	'Val Unitario'															, ; //X3_TITSPA
	'Unit Vl.'																, ; //X3_TITENG
	'Valor Unitario'														, ; //X3_DESCRIC
	'Valor Unitario'														, ; //X3_DESCSPA
	'Unit Value'															, ; //X3_DESCENG
	'@E 9999,999.99'														, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(154) + Chr(65)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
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
	'SC1'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'C1_DATPRF'																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Necessidade'															, ; //X3_TITULO
	'Necesidad'																, ; //X3_TITSPA
	'Necessity'																, ; //X3_TITENG
	'Data prev. da Necessidade'												, ; //X3_DESCRIC
	'Fecha prev. de Necesidad'												, ; //X3_DESCSPA
	'Necessity Estim. Date'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'A110DtNec() .And. A110QtdGra()'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'dDataBase'																, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(131) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'C1_LOCAL'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Armazem'																, ; //X3_TITULO
	'Deposito'																, ; //X3_TITSPA
	'Warehouse'																, ; //X3_TITENG
	'Armazem'																, ; //X3_DESCRIC
	'Deposito'																, ; //X3_DESCSPA
	'Warehouse'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(131) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'024'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'C1_OBS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Observacao'															, ; //X3_TITULO
	'Observacion'															, ; //X3_TITSPA
	'Notes'																	, ; //X3_TITENG
	'Observacao'															, ; //X3_DESCRIC
	'Observacion'															, ; //X3_DESCSPA
	'Notes'																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(146) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'C1_OP'																	, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	13																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ord Producao'															, ; //X3_TITULO
	'Ord. Prodn.'															, ; //X3_TITSPA
	'Prod.Order'															, ; //X3_TITENG
	'Ordem de Producao'														, ; //X3_DESCRIC
	'Orden de Produccion'													, ; //X3_DESCSPA
	'Production Order'														, ; //X3_DESCENG
	'@9'																	, ; //X3_PICTURE
	'Vazio() .Or. Existcpo("SC2").And.A110NumOP()'							, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SC2'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'C1_CC'																	, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'C Custo'																, ; //X3_TITULO
	'Centro Costo'															, ; //X3_TITSPA
	'Cost Center'															, ; //X3_TITENG
	'Centro de Custo'														, ; //X3_DESCRIC
	'Centro de Costo'														, ; //X3_DESCSPA
	'Cost Center'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio(M->C1_CC) .Or. Ctb105CC()'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(32)						, ; //X3_USADO
	'cCusto'																, ; //X3_RELACAO
	'CTT'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(65)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'.F.'																	, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'004'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'C1_CONTA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cta Contabil'															, ; //X3_TITULO
	'Cta.Contable'															, ; //X3_TITSPA
	'Ledger Acct.'															, ; //X3_TITENG
	'Conta Contabil do Produto'												, ; //X3_DESCRIC
	'Cta.Contable del Producto'												, ; //X3_DESCSPA
	'Product Ledger Acct.'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. CTB105CTA()'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CT1'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'003'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'C1_EMISSAO'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'DT Emissao'															, ; //X3_TITULO
	'Fch Emision'															, ; //X3_TITSPA
	'issue Date'															, ; //X3_TITENG
	'Data de Emissao da SC'													, ; //X3_DESCRIC
	'Fecha Emision Sol.Compra'												, ; //X3_DESCSPA
	'Purchase Requis.Issue Dt.'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'NaoVazio(M->C1_EMISSAO)'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'ddatabase'																, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(144) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'C1_ITEMCTA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'C.Respon'																, ; //X3_TITULO
	'Item Cuenta'															, ; //X3_TITSPA
	'Account Item'															, ; //X3_TITENG
	'Item Da Conta Contabil'												, ; //X3_DESCRIC
	'Item de la Cuenta'														, ; //X3_DESCSPA
	'Ledger Account Item'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. Ctb105Item()'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CTD'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(146) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'005'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'C1_COTACAO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Num. Cotacao'															, ; //X3_TITULO
	'Nro.Cotizac.'															, ; //X3_TITSPA
	'Quot. No.'																, ; //X3_TITENG
	'Numero da cotacao gerada'												, ; //X3_DESCRIC
	'Nro. Cotizacion Generada'												, ; //X3_DESCSPA
	'Quote Number'															, ; //X3_DESCENG
	'@9'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'C1_DESCRI'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descricao'																, ; //X3_TITULO
	'Descripcion'															, ; //X3_TITSPA
	'Description'															, ; //X3_TITENG
	'Descricao do Produto'													, ; //X3_DESCRIC
	'Descripcion del Producto'												, ; //X3_DESCSPA
	'Description of Product'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(146) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'C1_FORNECE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fornecedor'															, ; //X3_TITULO
	'Proveedor'																, ; //X3_TITSPA
	'Supplier'																, ; //X3_TITENG
	'Codigo do fornecedor'													, ; //X3_DESCRIC
	'Codigo del Proveedor'													, ; //X3_DESCSPA
	'Supplier´s Code'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio().Or.A110IniLoj()'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SA2'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'001'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'C1_LOJA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Loja do Forn'															, ; //X3_TITULO
	'Tda. Proveed'															, ; //X3_TITSPA
	'Unit'																	, ; //X3_TITENG
	'Loja do fornecedor'													, ; //X3_DESCRIC
	'Tienda del Proveedor'													, ; //X3_DESCSPA
	'Unit of Supplier'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio().Or.A110ChkLoj()'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'002'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'22'																	, ; //X3_ORDEM
	'C1_PEDIDO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Num. Pedido'															, ; //X3_TITULO
	'Num. Pedido'															, ; //X3_TITSPA
	'Order'																	, ; //X3_TITENG
	'Numero do pedido de compr'												, ; //X3_DESCRIC
	'Num. del Pedido de Compra'												, ; //X3_DESCSPA
	'Purchase Order Number'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'C1_SOLICIT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	25																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Solicitante'															, ; //X3_TITULO
	'Solicitante'															, ; //X3_TITSPA
	'Petitioner'															, ; //X3_TITENG
	'Nome do Solicitante'													, ; //X3_DESCRIC
	'Nombre del Solicitante'												, ; //X3_DESCSPA
	'Name of Petitioner'													, ; //X3_DESCENG
	'@S25'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'UsrRetName(RetCodUsr())'												, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(145) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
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
	'SC1'																	, ; //X3_ARQUIVO
	'24'																	, ; //X3_ORDEM
	'C1_ITEMPED'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item Pedido'															, ; //X3_TITULO
	'Item Pedido'															, ; //X3_TITSPA
	'Item Ordered'															, ; //X3_TITENG
	'Item do pedido de compra'												, ; //X3_DESCRIC
	'Item del Pedido de Compra'												, ; //X3_DESCSPA
	'Item of Purchase Order'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'25'																	, ; //X3_ORDEM
	'C1_QUJE'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Quant.em Ped'															, ; //X3_TITULO
	'Ctd.en Pedid'															, ; //X3_TITSPA
	'Order Qty.'															, ; //X3_TITENG
	'Quantidade em Pedido'													, ; //X3_DESCRIC
	'Cantidad en Pedido'													, ; //X3_DESCSPA
	'Quantity in Orders'													, ; //X3_DESCENG
	'@E 999999999.99'														, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(152) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'SC1'																	, ; //X3_ARQUIVO
	'26'																	, ; //X3_ORDEM
	'C1_TX'																	, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Transmissao'															, ; //X3_TITULO
	'Transmision'															, ; //X3_TITSPA
	'Transmission'															, ; //X3_TITENG
	'Flag para Transmissao'													, ; //X3_DESCRIC
	'Flag para Transmision'													, ; //X3_DESCSPA
	'Transmission Flag'														, ; //X3_DESCENG
	'!!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(144) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'27'																	, ; //X3_ORDEM
	'C1_OK'																	, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ok'																	, ; //X3_TITULO
	'OK'																	, ; //X3_TITSPA
	'OK'																	, ; //X3_TITENG
	"Flag para SC's marcadas"												, ; //X3_DESCRIC
	"Flag para SC's marcadas"												, ; //X3_DESCSPA
	'Flag for PR marked'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(144) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'28'																	, ; //X3_ORDEM
	'C1_IDENT'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Identif.'																, ; //X3_TITULO
	'Identif.'																, ; //X3_TITSPA
	'Identifier'															, ; //X3_TITENG
	'Identificador Rastream.'												, ; //X3_DESCRIC
	'Identificador Rastreo'													, ; //X3_DESCSPA
	'Tracking Identifier'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(154) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	'SC1'																	, ; //X3_ARQUIVO
	'29'																	, ; //X3_ORDEM
	'C1_IMPORT'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Produto Imp.'															, ; //X3_TITULO
	'Producto Imp'															, ; //X3_TITSPA
	'Imp Product'															, ; //X3_TITENG
	'Produto Importado'														, ; //X3_DESCRIC
	'Producto Importado'													, ; //X3_DESCSPA
	'Import Product'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'pertence("SN ")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(144) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'S=Sim;N=Näo'															, ; //X3_CBOX
	'S=Si;N=No'																, ; //X3_CBOXSPA
	'S=Yes;N=Näo'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'30'																	, ; //X3_ORDEM
	'C1_UNIDREQ'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Unid. Requis'															, ; //X3_TITULO
	'Unid. Requis'															, ; //X3_TITSPA
	'Req. Unit'																, ; //X3_TITENG
	'Unidade Requisitante'													, ; //X3_DESCRIC
	'Unidad Requisitante'													, ; //X3_DESCSPA
	'Requirer Unit'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SY3'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(144) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'31'																	, ; //X3_ORDEM
	'C1_CODCOMP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Comprad'															, ; //X3_TITULO
	'Cod. Comprad'															, ; //X3_TITSPA
	'Acquir. Cd.'															, ; //X3_TITENG
	'Codigo do Comprador'													, ; //X3_DESCRIC
	'Codigo del Comprador'													, ; //X3_DESCSPA
	'Buyer Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SY1'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(128) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'32'																	, ; //X3_ORDEM
	'C1_CLASS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Class.Import'															, ; //X3_TITULO
	'Clas.Import'															, ; //X3_TITSPA
	'Import Clas'															, ; //X3_TITENG
	'Classificacao Importacao'												, ; //X3_DESCRIC
	'Clasificac. Importacion'												, ; //X3_DESCSPA
	'Import Classification'													, ; //X3_DESCENG
	'9'																		, ; //X3_PICTURE
	'ExistCpo("SX5","Y1"+M->C1_CLASS)'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	'Y1'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(128) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'33'																	, ; //X3_ORDEM
	'C1_FABR'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fabricante'															, ; //X3_TITULO
	'Fabricante'															, ; //X3_TITSPA
	'Manufacturer'															, ; //X3_TITENG
	'Cod. Fabricante'														, ; //X3_DESCRIC
	'Codigo del Fabricante'													, ; //X3_DESCSPA
	'Manufacturer Code'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(144) + Chr(136) + Chr(132) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'W13'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(128) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'34'																	, ; //X3_ORDEM
	'C1_OS'																	, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Num.OS'																, ; //X3_TITULO
	'Nro.Ord.Serv'															, ; //X3_TITSPA
	'S.O. No.'																, ; //X3_TITENG
	'Numero da OS'															, ; //X3_DESCRIC
	'Nro. de Orden de Servicio'												, ; //X3_DESCSPA
	'Service Order Number'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(137) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(130) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(131) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(250) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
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
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'35'																	, ; //X3_ORDEM
	'C1_NUM_SI'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Num.Solic.Im'															, ; //X3_TITULO
	'Nro.Ped.Impo'															, ; //X3_TITSPA
	'Import Req.'															, ; //X3_TITENG
	'Num. Solic. de Importacao'												, ; //X3_DESCRIC
	'Nro. Pedido Importacion'												, ; //X3_DESCSPA
	'Number of Import Request'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(144) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'36'																	, ; //X3_ORDEM
	'C1_FABRLOJ'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fabric. Loja'															, ; //X3_TITULO
	'Fabric. Tda.'															, ; //X3_TITSPA
	'Manuf.Unit'															, ; //X3_TITENG
	'Loja do Fabricante'													, ; //X3_DESCRIC
	'Tienda del Fabricante'													, ; //X3_DESCSPA
	"Manufacturer's Unit"													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(144) + Chr(136) + Chr(132) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'002'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'37'																	, ; //X3_ORDEM
	'C1_TPOP'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Op'																, ; //X3_TITULO
	'Tipo Op'																, ; //X3_TITSPA
	'Type of PO'															, ; //X3_TITENG
	'Tipo da Ordem de Produção'												, ; //X3_DESCRIC
	'Tipo de Orden de Producc.'												, ; //X3_DESCSPA
	'Type of Production Order'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("FP")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'"F"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(198) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'F=Firme;P=Prevista'													, ; //X3_CBOX
	'F=Firme;P=Prevista'													, ; //X3_CBOXSPA
	'F=Confirmed;P=Expected'												, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'38'																	, ; //X3_ORDEM
	'C1_GRUPCOM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Gr. Compras'															, ; //X3_TITULO
	'Gr. Compras'															, ; //X3_TITSPA
	'Buyers Grp'															, ; //X3_TITENG
	'Grupo de Compradores'													, ; //X3_DESCRIC
	'Grupo de Compradores'													, ; //X3_DESCSPA
	'Group of Buyers'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("SAJ",M->C1_GRUPCOM)'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SAJ'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'39'																	, ; //X3_ORDEM
	'C1_USER'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Usuario'															, ; //X3_TITULO
	'Cod. Usuario'															, ; //X3_TITSPA
	'User´s Code'															, ; //X3_TITENG
	'Codigo do Usuario'														, ; //X3_DESCRIC
	'Cod. Usuario'															, ; //X3_DESCSPA
	'Code of the User'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	'SC1'																	, ; //X3_ARQUIVO
	'40'																	, ; //X3_ORDEM
	'C1_QUJE2'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Qtd.Seg.Ped.'															, ; //X3_TITULO
	'Ctd.Seg.Ped.'															, ; //X3_TITSPA
	'Order Qty'																, ; //X3_TITENG
	'Quantidade Seg. em Pedido'												, ; //X3_DESCRIC
	'Cantidad Seg. en Pedido'												, ; //X3_DESCSPA
	'Order Quantity'														, ; //X3_DESCENG
	'@E 999999999.99'														, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(154) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'.F.'																	, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'41'																	, ; //X3_ORDEM
	'C1_ORIGEM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Rotina Ger.'															, ; //X3_TITULO
	'Rutina Ger.'															, ; //X3_TITSPA
	'Gen. Routine'															, ; //X3_TITENG
	'Rotina Geradora'														, ; //X3_DESCRIC
	'Rutina Generadora'														, ; //X3_DESCSPA
	'Generating Routine'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'42'																	, ; //X3_ORDEM
	'C1_CLVL'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'C Proveito'															, ; //X3_TITULO
	'Clase Valor'															, ; //X3_TITSPA
	'Value Class'															, ; //X3_TITENG
	'Classe Valor Contabil'													, ; //X3_DESCRIC
	'Clase Valor Contable'													, ; //X3_DESCSPA
	'Account Value Class'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. CTB105CLVL()'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CTH'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(146) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'CtbInUse()'															, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'006'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'43'																	, ; //X3_ORDEM
	'C1_PROJETO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ger.Projetos'															, ; //X3_TITULO
	'Ges.Proyect.'															, ; //X3_TITSPA
	'Project Man.'															, ; //X3_TITENG
	'Utiliza Gerenc. Projetos'												, ; //X3_DESCRIC
	'Utiliza Gest. Proyectos'												, ; //X3_DESCSPA
	'Project Managem. is used'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Nao'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'44'																	, ; //X3_ORDEM
	'C1_CODGRP'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Grupo'																	, ; //X3_TITULO
	'Grupo'																	, ; //X3_TITSPA
	'Group'																	, ; //X3_TITENG
	'Grupo Veiculos/Oficina'												, ; //X3_DESCRIC
	'Grupo Vehiculos/Taller'												, ; //X3_DESCSPA
	'Vehicle/Repair Shop Group'												, ; //X3_DESCENG
	'@!!!!'																	, ; //X3_PICTURE
	'VldAuxCod1("C1_CODGRP","C1_CODITE")'									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'IniAuxCod(SC1->C1_PRODUTO,"C1_CODGRP")'								, ; //X3_RELACAO
	'SBM'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(210) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	'IniAuxCod(SC1->C1_PRODUTO,"C1_CODGRP")'								, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'45'																	, ; //X3_ORDEM
	'C1_CODITE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	27																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Produto'															, ; //X3_TITULO
	'Cod.Producto'															, ; //X3_TITSPA
	'Product Code'															, ; //X3_TITENG
	'Produto Veiculos/Oficina'												, ; //X3_DESCRIC
	'Product.Vehiculos/Oficina'												, ; //X3_DESCSPA
	'Vehicle Prod./Repair Shop'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'VldAuxCod2("C1_PRODUTO","C1_CODGRP")'									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'IniAuxCod(SC1->C1_PRODUTO,"C1_CODITE")'								, ; //X3_RELACAO
	'B00'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(210) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	'RtPict("C1_CODGRP")'													, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	'IniAuxCod(SC1->C1_PRODUTO,"C1_CODITE")'								, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'46'																	, ; //X3_ORDEM
	'C1_SEQMRP'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Seq MRP'																, ; //X3_TITULO
	'Sec MRP'																, ; //X3_TITSPA
	'MRP Seq.'																, ; //X3_TITENG
	'Seq MRP que originou SC'												, ; //X3_DESCRIC
	'Sec MRP que origino SC'												, ; //X3_DESCSPA
	'MRP Seq originated SC'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(172) + Chr(144) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(137) + Chr(240) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(130) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(148) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	'SC1'																	, ; //X3_ARQUIVO
	'47'																	, ; //X3_ORDEM
	'C1_FILENT'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	7																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fil.Entrega'															, ; //X3_TITULO
	'Suc. Entrega'															, ; //X3_TITSPA
	'Deliv.Branch'															, ; //X3_TITENG
	'Filial de Entrega'														, ; //X3_DESCRIC
	'Sucursal de Entrega'													, ; //X3_DESCSPA
	'Delivery Branch'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'A110FilEnt(M->C1_FILENT)'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136)					, ; //X3_USADO
	'xFilial("SC7")'														, ; //X3_RELACAO
	'SM0_01'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'48'																	, ; //X3_ORDEM
	'C1_CONDPAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cond. Pagto'															, ; //X3_TITULO
	'Cond. Pago'															, ; //X3_TITSPA
	'Pmt Term'																, ; //X3_TITENG
	'Condicao de Pagamento'													, ; //X3_DESCRIC
	'Condicion de Pago'														, ; //X3_DESCSPA
	'Payment Term'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'IF(GETNEWPAR("MV_SIGAGSP","0") == "1",ExistCPO("SE4"),.T.)'			, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(132) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SE4'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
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
	'SC1'																	, ; //X3_ARQUIVO
	'49'																	, ; //X3_ORDEM
	'C1_CODORCA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Orcam.'															, ; //X3_TITULO
	'Cod. Presup.'															, ; //X3_TITSPA
	'Budget Cd'																, ; //X3_TITENG
	'Codigo do Orcamento'													, ; //X3_DESCRIC
	'Codigo del Presupuesto'												, ; //X3_DESCSPA
	'Budget Code'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(132) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'GETNEWPAR("MV_PLAPAD","PADRAOPR")'										, ; //X3_RELACAO
	'N13'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'SC1'																	, ; //X3_ARQUIVO
	'50'																	, ; //X3_ORDEM
	'C1_RESIDUO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Elim.Residuo'															, ; //X3_TITULO
	'Elim.Residuo'															, ; //X3_TITSPA
	'Remv. Resid.'															, ; //X3_TITENG
	'Solic. eliminado residuo'												, ; //X3_DESCRIC
	'Solic.eliminado residuo'												, ; //X3_DESCSPA
	'Request Remv. Residue'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(160) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(160) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'.F.'																	, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'51'																	, ; //X3_ORDEM
	'C1_QTDORIG'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Qtd.Original'															, ; //X3_TITULO
	'Cant. Orig.'															, ; //X3_TITSPA
	'Org. Qtty.'															, ; //X3_TITENG
	'Quantidade Original'													, ; //X3_DESCRIC
	'Cantidad Original'														, ; //X3_DESCSPA
	'Original Quantity'														, ; //X3_DESCENG
	'@e 99999999.99'														, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(160) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(160) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(136)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(156) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'52'																	, ; //X3_ORDEM
	'C1_TIPOEMP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo empenho'															, ; //X3_TITULO
	'Tipo reserva'															, ; //X3_TITSPA
	'Allocat. Tp.'															, ; //X3_TITENG
	'Tipo de empenho'														, ; //X3_DESCRIC
	'Tipo de reserva'														, ; //X3_DESCSPA
	'Allocation Type'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12345")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(132) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(196) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Dispensada;2=Tomada de Preco;3=Concorrencia;4=Carta Convite;5=Outra'		, ; //X3_CBOX
	'1=Dispensada;2=Toma de Precio;3=Competencia;4=Carta Invitacion;5=Otra'		, ; //X3_CBOXSPA
	'1=Dissmissed;2=Price Taking;3=Competition;4=Letter Invta.;5=Other'		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'53'																	, ; //X3_ORDEM
	'C1_PRECO'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Prc Unitario'															, ; //X3_TITULO
	'Prc Unitario'															, ; //X3_TITSPA
	'Unit Price'															, ; //X3_TITENG
	'Preco unitario do item'												, ; //X3_DESCRIC
	'Precio unitario del item'												, ; //X3_DESCSPA
	'Item Unit Price'														, ; //X3_DESCENG
	'@E 999,999,999.99'														, ; //X3_PICTURE
	'A113Preco(M->C1_PRECO)'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(155) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'54'																	, ; //X3_ORDEM
	'C1_TOTAL'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vlr.Total'																, ; //X3_TITULO
	'Val.Total'																, ; //X3_TITSPA
	'Total Value'															, ; //X3_TITENG
	'Valor total do item'													, ; //X3_DESCRIC
	'Valor total del item'													, ; //X3_DESCSPA
	'Item Total Item'														, ; //X3_DESCENG
	'@E 999,999,999.99'														, ; //X3_PICTURE
	'A113Total(M->C1_TOTAL)'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(155) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'55'																	, ; //X3_ORDEM
	'C1_ESPEMP'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Especie emp.'															, ; //X3_TITULO
	'Tp. Reserva'															, ; //X3_TITSPA
	'Alloc. Spec.'															, ; //X3_TITENG
	'Especie de empenho'													, ; //X3_DESCRIC
	'Tipo de reserva'														, ; //X3_DESCSPA
	'Allocation Species'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("123")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(132) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(198) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Ordinario;2=Global;3=Estimativo'										, ; //X3_CBOX
	'1=Ordinario;2=Global;3=Estimativo'										, ; //X3_CBOXSPA
	'1=Ordinary;2=Global;3=Estimate'										, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'56'																	, ; //X3_ORDEM
	'C1_TIPO'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo'																	, ; //X3_TITULO
	'Tipo'																	, ; //X3_TITSPA
	'Type'																	, ; //X3_TITENG
	'Controle de SC ou SI'													, ; //X3_DESCRIC
	'Control de SC o SI'													, ; //X3_DESCSPA
	'Sc or SI Control'														, ; //X3_DESCENG
	'9'																		, ; //X3_PICTURE
	'Pertence(" ,2")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'SC1'																	, ; //X3_ARQUIVO
	'57'																	, ; //X3_ORDEM
	'C1_APROV'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Flag Aprov.'															, ; //X3_TITULO
	'Flag Aprob'															, ; //X3_TITSPA
	'Approv Flag'															, ; //X3_TITENG
	'Flag de Aprovacäo'														, ; //X3_DESCRIC
	'Flag de Aprobacion'													, ; //X3_DESCSPA
	'Approval Flag'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'.f.'																	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'58'																	, ; //X3_ORDEM
	'C1_MOEDA'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Moeda'																	, ; //X3_TITULO
	'Moneda'																, ; //X3_TITSPA
	'Currency'																, ; //X3_TITENG
	'Moeda'																	, ; //X3_DESCRIC
	'Moneda'																, ; //X3_DESCSPA
	'Currency'																, ; //X3_DESCENG
	'99'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'1'																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'59'																	, ; //X3_ORDEM
	'C1_GERACTR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Gera Contr.'															, ; //X3_TITULO
	'Gen. Contr.'															, ; //X3_TITSPA
	'Gen Contract'															, ; //X3_TITENG
	'Gera contratos'														, ; //X3_DESCRIC
	'Genera contratos'														, ; //X3_DESCSPA
	'Generate Contracts'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(132) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Nao'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'60'																	, ; //X3_ORDEM
	'C1_SIGLA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod.Loc.Entr'															, ; //X3_TITULO
	'Cod.Loc.Entr'															, ; //X3_TITSPA
	'Del Loc Cd'															, ; //X3_TITENG
	'Local Entreg'															, ; //X3_DESCRIC
	'Local Entrega'															, ; //X3_DESCSPA
	'Delivery Location'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DB4",M->C1_SIGLA)'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DB4'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(131) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'61'																	, ; //X3_ORDEM
	'C1_QTDREEM'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Reemissão'																, ; //X3_TITULO
	'Reemision'																, ; //X3_TITSPA
	'Reissue'																, ; //X3_TITENG
	'Quantidade de Reemissões'												, ; //X3_DESCRIC
	'Cantidad de reemisiones'												, ; //X3_DESCSPA
	'Reissue quantity'														, ; //X3_DESCENG
	'99'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(158) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'62'																	, ; //X3_ORDEM
	'C1_FABRICA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fabricante'															, ; //X3_TITULO
	'Fabricante'															, ; //X3_TITSPA
	'Manufacturer'															, ; //X3_TITENG
	'Fabricante'															, ; //X3_DESCRIC
	'Fabricante'															, ; //X3_DESCSPA
	'Manufacturer'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio().Or.A113IniLoj()'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'001'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'63'																	, ; //X3_ORDEM
	'C1_PROJET'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Projeto'																, ; //X3_TITULO
	'Proyecto'																, ; //X3_TITSPA
	'Project'																, ; //X3_TITENG
	'Codigo do Projeto'														, ; //X3_DESCRIC
	'Cod del Proyecto'														, ; //X3_DESCSPA
	'Project Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio().Or.(ExistCpo("AF8",,1) .And. PmsVldFase("AF8",M->C1_PROJET,"52") .And. PmSc1PrjVld())', ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'AF8'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'64'																	, ; //X3_ORDEM
	'C1_REVISA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Versao'																, ; //X3_TITULO
	'Version'																, ; //X3_TITSPA
	'Version'																, ; //X3_TITENG
	'Versao do Projeto'														, ; //X3_DESCRIC
	'Version del Proyecto'													, ; //X3_DESCSPA
	'Project Version'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'65'																	, ; //X3_ORDEM
	'C1_LOJFABR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fabric. Loja'															, ; //X3_TITULO
	'Fabric. Tda'															, ; //X3_TITSPA
	'Unit Manuf.'															, ; //X3_TITENG
	'Loja do Fabricante'													, ; //X3_DESCRIC
	'Tda. del Fabricante'													, ; //X3_DESCSPA
	'Unit do Fabricante'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio().Or.A113ChkLoj()'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'002'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'66'																	, ; //X3_ORDEM
	'C1_TAREFA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tarefa'																, ; //X3_TITULO
	'Tarea'																	, ; //X3_TITSPA
	'Task'																	, ; //X3_TITENG
	'Codigo da Tarefa'														, ; //X3_DESCRIC
	'Cod de la Tarea'														, ; //X3_DESCSPA
	'Task Code'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio().Or.PMSc1TrfVal()'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'AF9'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'PmSc1TrfWhen()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'67'																	, ; //X3_ORDEM
	'C1_ITEMGRD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item Grade'															, ; //X3_TITULO
	'Item Grilla'															, ; //X3_TITSPA
	'Grid Item'																, ; //X3_TITENG
	'Item de Grade'															, ; //X3_DESCRIC
	'Item de Grilla'														, ; //X3_DESCSPA
	'Grid Item'																, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(168)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	'SC1'																	, ; //X3_ARQUIVO
	'68'																	, ; //X3_ORDEM
	'C1_TRT'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Seq. Empenho'															, ; //X3_TITULO
	'Sec. Reserva'															, ; //X3_TITSPA
	'Allocat. seq'															, ; //X3_TITENG
	'Sequencia do empenho'													, ; //X3_DESCRIC
	'Secuencia de reserva'													, ; //X3_DESCSPA
	'Allocation Sequence'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio().Or.PMSTRTSC1()'												, ; //X3_VALID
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
	'V'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'PmSc1TrfWhen()'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'69'																	, ; //X3_ORDEM
	'C1_GRADE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Grade'																	, ; //X3_TITULO
	'Grilla'																, ; //X3_TITSPA
	'Grid'																	, ; //X3_TITENG
	'Grade'																	, ; //X3_DESCRIC
	'Grilla'																, ; //X3_DESCSPA
	'Grid'																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(168)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	'SC1'																	, ; //X3_ARQUIVO
	'70'																	, ; //X3_ORDEM
	'C1_NOMAPRO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	25																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome'																	, ; //X3_TITULO
	'Nombre'																, ; //X3_TITSPA
	'Name'																	, ; //X3_TITENG
	'Nome Completo'															, ; //X3_DESCRIC
	'Nombre Completo'														, ; //X3_DESCSPA
	'Full Name'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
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
	'SC1'																	, ; //X3_ARQUIVO
	'71'																	, ; //X3_ORDEM
	'C1_FLAGGCT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ctr Contrato'															, ; //X3_TITULO
	'Ctr Contrato'															, ; //X3_TITSPA
	'ContractCtrl'															, ; //X3_TITENG
	'Controle de Contrato'													, ; //X3_DESCRIC
	'Control de Contrato'													, ; //X3_DESCSPA
	'Contract Control'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'72'																	, ; //X3_ORDEM
	'C1_PROGRAM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Programa Prd'															, ; //X3_TITULO
	'Programa Prd'															, ; //X3_TITSPA
	'Program Prd'															, ; //X3_TITENG
	'Programa Prd'															, ; //X3_DESCRIC
	'Programa Prd'															, ; //X3_DESCSPA
	'Program Prd'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(198) + Chr(192)														, ; //X3_RESERV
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
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'73'																	, ; //X3_ORDEM
	'C1_TPSC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Solicit'															, ; //X3_TITULO
	'Tipo Solicit'															, ; //X3_TITSPA
	'Tipo Solicit'															, ; //X3_TITENG
	'Tipo de Solicitacao'													, ; //X3_DESCRIC
	'Tipo de Solicitacao'													, ; //X3_DESCSPA
	'Tipo de Solicitacao'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(146) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Normal;2=Licitacao'													, ; //X3_CBOX
	'1=Normal;2=Licitacao'													, ; //X3_CBOXSPA
	'1=Normal;2=Licitacao'													, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'INCLUI'																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'74'																	, ; //X3_ORDEM
	'C1_MODAL'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Modalidade'															, ; //X3_TITULO
	'Modalidade'															, ; //X3_TITSPA
	'Modalidade'															, ; //X3_TITENG
	'Modalidade'															, ; //X3_DESCRIC
	'Modalidade'															, ; //X3_DESCSPA
	'Modalidade'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("SX5","LF"+M->C1_MODAL)'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'LF'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(146) + Chr(128)														, ; //X3_RESERV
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
	'SC1'																	, ; //X3_ARQUIVO
	'75'																	, ; //X3_ORDEM
	'C1_TPMOD'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo Modal'															, ; //X3_TITULO
	'Tipo Modal'															, ; //X3_TITSPA
	'Tipo Modal'															, ; //X3_TITENG
	'Tipo Modal'															, ; //X3_DESCRIC
	'Tipo Modal'															, ; //X3_DESCSPA
	'Tipo Modal'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("SX5","LG"+M->C1_TPMOD)'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'LG'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(146) + Chr(128)														, ; //X3_RESERV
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
	'SC1'																	, ; //X3_ARQUIVO
	'76'																	, ; //X3_ORDEM
	'C1_CODED'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cod. Edital'															, ; //X3_TITULO
	'Cod. Edital'															, ; //X3_TITSPA
	'Cod. Edital'															, ; //X3_TITENG
	'Codigo do Edital'														, ; //X3_DESCRIC
	'Codigo do Edital'														, ; //X3_DESCSPA
	'Codigo do Edital'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(146) + Chr(128)														, ; //X3_RESERV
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
	'SC1'																	, ; //X3_ARQUIVO
	'77'																	, ; //X3_ORDEM
	'C1_NUMPR'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nr. Processo'															, ; //X3_TITULO
	'Nr. Processo'															, ; //X3_TITSPA
	'Nr. Processo'															, ; //X3_TITENG
	'Numero Processo'														, ; //X3_DESCRIC
	'Numero Processo'														, ; //X3_DESCSPA
	'Numero Processo'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(146) + Chr(128)														, ; //X3_RESERV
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
	'SC1'																	, ; //X3_ARQUIVO
	'78'																	, ; //X3_ORDEM
	'C1_ACCNUM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Sol. ACC'																, ; //X3_TITULO
	'Sol. ACC'																, ; //X3_TITSPA
	'ACC Req.'																, ; //X3_TITENG
	'Solicitação ACC'														, ; //X3_DESCRIC
	'Solicitud ACC'															, ; //X3_DESCSPA
	'ACC Request'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(198) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'79'																	, ; //X3_ORDEM
	'C1_ACCPROC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'ACC?'																	, ; //X3_TITULO
	'¿ACC?'																	, ; //X3_TITSPA
	'ACC'																	, ; //X3_TITENG
	'Indica se está no ACC.'												, ; //X3_DESCRIC
	'Indica si está en ACC.'												, ; //X3_DESCSPA
	'Indicates if it is in ACC'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(160) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(198) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Não'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'80'																	, ; //X3_ORDEM
	'C1_ACCITEM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item ACC'																, ; //X3_TITULO
	'Item ACC'																, ; //X3_TITSPA
	'ACC Item'																, ; //X3_TITENG
	'Item Sol. ACC'															, ; //X3_DESCRIC
	'Item Sol. ACC'															, ; //X3_DESCSPA
	'ACC Req. Item'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(198) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'81'																	, ; //X3_ORDEM
	'C1_USRCODE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Usr MultiCot'															, ; //X3_TITULO
	'Usr MultiCot'															, ; //X3_TITSPA
	'MultiUsrQuot'															, ; //X3_TITENG
	'Geração Cotação Multi-Usr'												, ; //X3_DESCRIC
	'Gener. Cotizacion Mult-Us'												, ; //X3_DESCSPA
	'Multi-User Quote Gen.'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'82'																	, ; //X3_ORDEM
	'C1_XURGENT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Urgente'																, ; //X3_TITULO
	'Urgente'																, ; //X3_TITSPA
	'Urgente'																, ; //X3_TITENG
	''																		, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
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
	'U'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	'Pertence("12")'														, ; //X3_VLDUSER
	'1=Sim;2=Nao'															, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'83'																	, ; //X3_ORDEM
	'C1_XDTINI'																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt Ini Proc'															, ; //X3_TITULO
	'Dt Ini Proc'															, ; //X3_TITSPA
	'Dt Ini Proc'															, ; //X3_TITENG
	''																		, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'Stod(" ")'																, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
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
	'SC1'																	, ; //X3_ARQUIVO
	'84'																	, ; //X3_ORDEM
	'C1_XHRINI'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hr Ini Proc'															, ; //X3_TITULO
	'Hr Ini Proc'															, ; //X3_TITSPA
	'Hr Ini Proc'															, ; //X3_TITENG
	''																		, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'99:99'																	, ; //X3_PICTURE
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
	'SC1'																	, ; //X3_ARQUIVO
	'85'																	, ; //X3_ORDEM
	'C1_XDTFIM'																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dt Fim Proc'															, ; //X3_TITULO
	'Dt Fim Proc'															, ; //X3_TITSPA
	'Dt Fim Proc'															, ; //X3_TITENG
	''																		, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'Stod(" ")'																, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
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
	'SC1'																	, ; //X3_ARQUIVO
	'86'																	, ; //X3_ORDEM
	'C1_XHRFIM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hr Fim Proc'															, ; //X3_TITULO
	'Hr Fim Proc'															, ; //X3_TITSPA
	'Hr Fim Proc'															, ; //X3_TITENG
	''																		, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'99:99'																	, ; //X3_PICTURE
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
	'SC1'																	, ; //X3_ARQUIVO
	'87'																	, ; //X3_ORDEM
	'C1_XGRPAPR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Grupo Aprov.'															, ; //X3_TITULO
	'Grupo Aprov.'															, ; //X3_TITSPA
	'Grupo Aprov.'															, ; //X3_TITENG
	'Grupo Aprovacao'														, ; //X3_DESCRIC
	'Grupo Aprovacao'														, ; //X3_DESCSPA
	'Grupo Aprovacao'														, ; //X3_DESCENG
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
	'U'																		, ; //X3_PROPRI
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
	'SC1'																	, ; //X3_ARQUIVO
	'88'																	, ; //X3_ORDEM
	'C1_WFE'																, ; //X3_CAMPO
	'L'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Flag Envio'															, ; //X3_TITULO
	'Flag Envio'															, ; //X3_TITSPA
	'Flag Envio'															, ; //X3_TITENG
	'Flag Envio para aprovador'												, ; //X3_DESCRIC
	'Flag Envio para aprovador'												, ; //X3_DESCSPA
	'Flag Envio para aprovador'												, ; //X3_DESCENG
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
	'SC1'																	, ; //X3_ARQUIVO
	'89'																	, ; //X3_ORDEM
	'C1_XTIPOSC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo SC'																, ; //X3_TITULO
	'Tipo SC'																, ; //X3_TITSPA
	'Tipo SC'																, ; //X3_TITENG
	'Tipo SC'																, ; //X3_DESCRIC
	'Tipo SC'																, ; //X3_DESCSPA
	'Tipo SC'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'COD1'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	'existCpo("COD",M->C1_XTIPOSC).And.(CM060VL3(M->C1_XTIPOSC))'			, ; //X3_VLDUSER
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
	'SC1'																	, ; //X3_ARQUIVO
	'90'																	, ; //X3_ORDEM
	'C1_JUSTIFI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Justificativ'															, ; //X3_TITULO
	'Justificativ'															, ; //X3_TITSPA
	'Justificativ'															, ; //X3_TITENG
	'Justificativa de precos'												, ; //X3_DESCRIC
	'Justificativa de precos'												, ; //X3_DESCSPA
	'Justificativa de precos'												, ; //X3_DESCENG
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
	'U'																		, ; //X3_PROPRI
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
	'SC1'																	, ; //X3_ARQUIVO
	'91'																	, ; //X3_ORDEM
	'C1_XSTATUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Status Urge.'															, ; //X3_TITULO
	'Status Urge.'															, ; //X3_TITSPA
	'Status Urge.'															, ; //X3_TITENG
	'Status da Urgencia'													, ; //X3_DESCRIC
	'Status da Urgencia'													, ; //X3_DESCSPA
	'Status da Urgencia'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'U'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	"Pertence('123')"														, ; //X3_VLDUSER
	'1=Urgente;2=Normal;3=Intermediario;'									, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'92'																	, ; //X3_ORDEM
	'C1_XTPDESC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc Tp Doc'															, ; //X3_TITULO
	'Desc Tp Doc'															, ; //X3_TITSPA
	'Desc Tp Doc'															, ; //X3_TITENG
	'Descricao tipo doc'													, ; //X3_DESCRIC
	'Descricao tipo doc'													, ; //X3_DESCSPA
	'Descricao tipo doc'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'IF(!INCLUI, POSICIONE("COD",1,XFILIAL("COD")+SC1->C1_XTIPOSC,"COD_DESC"), " " )', ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
	'SC1'																	, ; //X3_ARQUIVO
	'93'																	, ; //X3_ORDEM
	'C1_XNUMCT'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Num Contrato'															, ; //X3_TITULO
	'Num Contrato'															, ; //X3_TITSPA
	'Num Contrato'															, ; //X3_TITENG
	'Numero do contrato'													, ; //X3_DESCRIC
	'Numero do contrato'													, ; //X3_DESCSPA
	'Numero do contrato'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CN9'																	, ; //X3_F3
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'94'																	, ; //X3_ORDEM
	'C1_XSOL'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Requisitante'															, ; //X3_TITULO
	'Requisitante'															, ; //X3_TITSPA
	'Requisitante'															, ; //X3_TITENG
	'Requisitante Solicitacao'												, ; //X3_DESCRIC
	'Requisitante Solicitacao'												, ; //X3_DESCSPA
	'Requisitante Solicitacao'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'USR'																	, ; //X3_F3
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'95'																	, ; //X3_ORDEM
	'C1_XDIVIS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Divisao'																, ; //X3_TITULO
	'Divisao'																, ; //X3_TITSPA
	'Divisao'																, ; //X3_TITENG
	'Divisao'																, ; //X3_DESCRIC
	'Divisao'																, ; //X3_DESCSPA
	'Divisao'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CTD'																	, ; //X3_F3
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'96'																	, ; //X3_ORDEM
	'C1_XPZCONT'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Prazo Cont.'															, ; //X3_TITULO
	'Prazo Cont.'															, ; //X3_TITSPA
	'Prazo Cont.'															, ; //X3_TITENG
	'Prazo Contratacao'														, ; //X3_DESCRIC
	'Prazo Contratacao'														, ; //X3_DESCSPA
	'Prazo Contratacao'														, ; //X3_DESCENG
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'97'																	, ; //X3_ORDEM
	'C1_XSTGCT'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Status GCT'															, ; //X3_TITULO
	'Status GCT'															, ; //X3_TITSPA
	'Status GCT'															, ; //X3_TITENG
	'Status GCT'															, ; //X3_DESCRIC
	'Status GCT'															, ; //X3_DESCSPA
	'Status GCT'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	"'2'"																	, ; //X3_RELACAO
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
	'1=Sim;2=Nao'															, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'98'																	, ; //X3_ORDEM
	'C1_XCTADT'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'N. Adit. Con'															, ; //X3_TITULO
	'N. Adit. Con'															, ; //X3_TITSPA
	'N. Adit. Con'															, ; //X3_TITENG
	'N. Aditivo Contrato'													, ; //X3_DESCRIC
	'N. Aditivo Contrato'													, ; //X3_DESCSPA
	'N. Aditivo Contrato'													, ; //X3_DESCENG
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'99'																	, ; //X3_ORDEM
	'C1_PREFIX'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Prefixo'																, ; //X3_TITULO
	'Prefijo'																, ; //X3_TITSPA
	'Prefix'																, ; //X3_TITENG
	'Prefixo Conta Contabil'												, ; //X3_DESCRIC
	'Prefijo de la Cuenta'													, ; //X3_DESCSPA
	'Account Prefix'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'CT2'																	, ; //X3_F3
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
	'.F.'																	, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'C6'																	, ; //X3_ORDEM
	'C1_XCLASSI'															, ; //X3_CAMPO
	'L'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Classif.?'																, ; //X3_TITULO
	'Classif.?'																, ; //X3_TITSPA
	'Classif.?'																, ; //X3_TITENG
	'Classificada?'															, ; //X3_DESCRIC
	'Classificada?'															, ; //X3_DESCSPA
	'Classificada?'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'.F.'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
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
	'SC1'																	, ; //X3_ARQUIVO
	'C7'																	, ; //X3_ORDEM
	'C1_XNUMREV'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Revisao Ct.'																, ; //X3_TITULO
	'Revisao Ct.'																, ; //X3_TITSPA
	'Revisao Ct.'																, ; //X3_TITENG
	'Revisao Ct.'															, ; //X3_DESCRIC
	'Revisao Ct.'															, ; //X3_DESCSPA
	'Revisao Ct.'															, ; //X3_DESCENG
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SCP'																	, ; //X3_ARQUIVO
	'48'																	, ; //X3_ORDEM
	'CP_XPZCONT'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Prazo Cont.'															, ; //X3_TITULO
	'Prazo Cont.'															, ; //X3_TITSPA
	'Prazo Cont.'															, ; //X3_TITENG
	'Prazo Contratacao'														, ; //X3_DESCRIC
	'Prazo Contratacao'														, ; //X3_DESCSPA
	'Prazo Contratacao'														, ; //X3_DESCENG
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
	'SCP'																	, ; //X3_ARQUIVO
	'49'																	, ; //X3_ORDEM
	'CP_XSTATUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Status Urge.'															, ; //X3_TITULO
	'Status Urge.'															, ; //X3_TITSPA
	'Status Urge.'															, ; //X3_TITENG
	'Status de Urgencia'													, ; //X3_DESCRIC
	'Status de Urgencia'													, ; //X3_DESCSPA
	'Status de Urgencia'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'U'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	'Pertence("123")'														, ; //X3_VLDUSER
	'1=Urgente;2=Normal;3=Intermediario;'									, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
         

//
// Tabela CN9
//             
aAdd( aSX3, { ;
	'CN9'																	, ; //X3_ARQUIVO
	'80'																	, ; //X3_ORDEM
	'CN9_XSC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Via SC?'																, ; //X3_TITULO
	'Via SC?'																, ; //X3_TITSPA
	'Via SC?'																, ; //X3_TITENG
	'Via Solicitacao Compra?'												, ; //X3_DESCRIC
	'Via Solicitacao Compra?'												, ; //X3_DESCSPA
	'Via Solicitacao Compra?'												, ; //X3_DESCENG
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
	'U'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	'Pertence("12")'														, ; //X3_VLDUSER
	'1=Sim;2=Nao'															, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CN9'																	, ; //X3_ARQUIVO
	'83'																	, ; //X3_ORDEM
	'CN9_XSCORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'S.C. Origem'															, ; //X3_TITULO
	'S.C. Origem'															, ; //X3_TITSPA
	'S.C. Origem'															, ; //X3_TITENG
	'S.C. Origem'															, ; //X3_DESCRIC
	'S.C. Origem'															, ; //X3_DESCSPA
	'S.C. Origem'															, ; //X3_DESCENG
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CN9'																	, ; //X3_ARQUIVO
	'84'																	, ; //X3_ORDEM
	'CN9_XCTORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ct. Origem'															, ; //X3_TITULO
	'Ct. Origem'															, ; //X3_TITSPA
	'Ct. Origem'															, ; //X3_TITENG
	'Ct. Origem'															, ; //X3_DESCRIC
	'Ct. Origem'															, ; //X3_DESCSPA
	'Ct. Origem'															, ; //X3_DESCENG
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
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
     
aAdd( aSX3, { ;
	'CN9'																	, ; //X3_ARQUIVO
	'85'																	, ; //X3_ORDEM
	'CN9_XRVORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Rv. Ct. Orig'															, ; //X3_TITULO
	'Rv. Ct. Orig'															, ; //X3_TITSPA
	'Rv. Ct. Orig'															, ; //X3_TITENG
	'Rv. Ct. Orig'															, ; //X3_DESCRIC
	'Rv. Ct. Orig'															, ; //X3_DESCSPA
	'Rv. Ct. Orig'															, ; //X3_DESCENG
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
			If     nJ == 2    // Ordem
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

			//
			// Se o campo estiver diferente da estrutura
			//
			If aEstrut[nJ] == SX3->( FieldName( nJ ) ) .AND. ;
				PadR( StrTran( AllToChar( SX3->( FieldGet( nJ ) ) ), " ", "" ), 250 ) <> ;
				PadR( StrTran( AllToChar( aSX3[nI][nJ] )           , " ", "" ), 250 ) .AND. ;
				AllTrim( SX3->( FieldName( nJ ) ) ) <> "X3_ORDEM" 
				
				// Para não acrescentar campos padrões
			    If (AllTrim( SX3->( FieldName( nJ ) ) ) == "X3_PROPRI" .And. SX3->X3_PROPRI == 'U')

					cMsg := "O campo " + aSX3[nI][nPosCpo] + " está com o " + SX3->( FieldName( nJ ) ) + ;
					" com o conteúdo" + CRLF + ;
					"[" + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;
					"que será substituido pelo NOVO conteúdo" + CRLF + ;
					"[" + RTrim( AllToChar( aSX3[nI][nJ] ) ) + "]" + CRLF + ;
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
						cTexto += "Alterado o campo " + aSX3[nI][nPosCpo] + CRLF
						cTexto += "   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + " de [" + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF
						cTexto += "            para [" + AllToChar( aSX3[nI][nJ] )          + "]" + CRLF + CRLF
	
						RecLock( "SX3", .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
						dbCommit()
						MsUnLock()
	
					EndIf
             EndIf
			EndIf

		Next

	EndIf

	oProcess:IncRegua2( "Atualizando Campos de Tabelas (SX3)..." )

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return aClone( aSX3 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSIX º Autor ³ TOTVS Protheus     º Data ³  24/05/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSIX   - Gerado por EXPORDIC / Upd. V.4.7.2 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSIX( cTexto )
Local aEstrut   := {}
Local aSIX      := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0

cTexto  += "Inicio da Atualizacao" + " SIX" + CRLF + CRLF

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }

//
// Tabela COJ
//
aAdd( aSIX, { ;
	'COJ'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'COJ_FILIAL+COJ_CUSTO+COJ_PREFIX'										, ; //CHAVE
	'Filial + Centro de Custo + Prefixo'									, ; //DESCRICAO
	'Filial + Centro de Custo + Prefixo'									, ; //DESCSPA
	'Filial + Centro de Custo + Prefixo'									, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'COJ'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'COJ_FILIAL+ COJ_CUSTO+COJ_PREFIX+COJ_COD'								, ; //CHAVE
	'Filial + Centro de Custo + Prefixo + Grupo Aprovador'					, ; //DESCRICAO
	'Filial + Centro de Custo + Prefixo + Grupo Aprovador'					, ; //DESCSPA
	'Filial + Centro de Custo + Prefixo + Grupo Aprovador'					, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela CT1
//
aAdd( aSIX, { ;
	'CT1'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'CT1_FILIAL+CT1_CONTA'													, ; //CHAVE
	'Cod Conta'																, ; //DESCRICAO
	'Cod Cuenta'															, ; //DESCSPA
	'Account Code'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'CT1'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'CT1_FILIAL+CT1_RES'													, ; //CHAVE
	'Cod Reduzido'															, ; //DESCRICAO
	'Cod Reducido'															, ; //DESCSPA
	'Reduced Code'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'CT1'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'CT1_FILIAL+CT1_CLASSE+CT1_CONTA'										, ; //CHAVE
	'Classe Conta + Cod Conta'												, ; //DESCRICAO
	'Clase Cuenta + Cod Cuenta'												, ; //DESCSPA
	'Accnt.Cat. + Account Code'												, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'CT1'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'CT1_FILIAL+CT1_GRUPO+CT1_CONTA'										, ; //CHAVE
	'Grupo + Cod Conta'														, ; //DESCRICAO
	'Grupo + Cod Cuenta'													, ; //DESCSPA
	'Group + Account Code'													, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'CT1'																	, ; //INDICE
	'5'																		, ; //ORDEM
	'CT1_FILIAL+CT1_CTASUP'													, ; //CHAVE
	'Cta Superior'															, ; //DESCRICAO
	'Cta. Superio'															, ; //DESCSPA
	'Superior Acc'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'CT1'																	, ; //INDICE
	'6'																		, ; //ORDEM
	'CT1_FILIAL+CT1_DESC01'													, ; //CHAVE
	'Desc Moeda 1'															, ; //DESCRICAO
	'Desc Moned 1'															, ; //DESCSPA
	'Curr.1 Desc.'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'CT1'																	, ; //INDICE
	'7'																		, ; //ORDEM
	'CT1_FILIAL+CT1_CC'														, ; //CHAVE
	'Cod CC Cont'															, ; //DESCRICAO
	'Cod. CC Cont'															, ; //DESCSPA
	'Led.Acc.Code'															, ; //DESCENG
	'S'																		, ; //PROPRI
	'CT3'																	, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela SC1
//
aAdd( aSIX, { ;
	'SC1'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'C1_FILIAL+C1_NUM+C1_ITEM'												, ; //CHAVE
	'Numero da SC + Item da SC'												, ; //DESCRICAO
	'Nro.Solc.Com + Item Sl.Comp'											, ; //DESCSPA
	'P.R. No. + Pur.Req.Item'												, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SC1'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'C1_FILIAL+C1_PRODUTO+C1_NUM+C1_ITEM+C1_FORNECE+C1_LOJA'				, ; //CHAVE
	'Produto + Numero da SC + Item da SC + Fornecedor + Loja do Forn'		, ; //DESCRICAO
	'Producto + Nro.Solc.Com + Item Sl.Comp + Proveedor + Tda. Proveed'		, ; //DESCSPA
	'Product + P.R. No. + Pur.Req.Item + Supplier + Unit'					, ; //DESCENG
	'S'																		, ; //PROPRI
	'SB1+XXX+XXX+SA2'														, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SC1'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'C1_FILIAL+C1_FORNECE+C1_LOJA+C1_PRODUTO+C1_DESCRI+DTOS(C1_DATPRF)'		, ; //CHAVE
	'Fornecedor + Loja do Forn + Produto + Descricao + Necessidade'			, ; //DESCRICAO
	'Proveedor + Tda. Proveed + Producto + Descripcion + Necesidad'			, ; //DESCSPA
	'Supplier + Unit + Product + Description + Necessity'					, ; //DESCENG
	'S'																		, ; //PROPRI
	'SA2+XXX+SB1'															, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SC1'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'C1_FILIAL+C1_OP+C1_NUM+C1_ITEM'										, ; //CHAVE
	'Ord Producao + Numero da SC + Item da SC'								, ; //DESCRICAO
	'Ord. Prodn. + Nro.Solc.Com + Item Sl.Comp'								, ; //DESCSPA
	'Prod.Order + P.R. No. + Pur.Req.Item'									, ; //DESCENG
	'S'																		, ; //PROPRI
	'SC2'																	, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SC1'																	, ; //INDICE
	'5'																		, ; //ORDEM
	'C1_FILIAL+C1_COTACAO+C1_PRODUTO+C1_IDENT'								, ; //CHAVE
	'Num. Cotacao + Produto + Identif.'										, ; //DESCRICAO
	'Nro.Cotizac. + Producto + Identif.'									, ; //DESCSPA
	'Quot. No. + Product + Identifier'										, ; //DESCENG
	'S'																		, ; //PROPRI
	'XXX+SB1'																, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SC1'																	, ; //INDICE
	'6'																		, ; //ORDEM
	'C1_FILIAL+C1_PEDIDO+C1_ITEMPED+C1_PRODUTO'								, ; //CHAVE
	'Num. Pedido + Item Pedido + Produto'									, ; //DESCRICAO
	'Num. Pedido + Item Pedido + Producto'									, ; //DESCSPA
	'Order + Item Ordered + Product'										, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SC1'																	, ; //INDICE
	'7'																		, ; //ORDEM
	'C1_FILIAL+C1_TPOP+C1_OP+C1_NUM+C1_ITEM'								, ; //CHAVE
	'Tipo Op + Ord Producao + Numero da SC + Item da SC'					, ; //DESCRICAO
	'Tipo Op + Ord. Prodn. + Nro.Solc.Com + Item Sl.Comp'					, ; //DESCSPA
	'Type of PO + Prod.Order + P.R. No. + Pur.Req.Item'						, ; //DESCENG
	'S'																		, ; //PROPRI
	'XXX+SC2'																, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SC1'																	, ; //INDICE
	'8'																		, ; //ORDEM
	'C1_FILIAL+C1_CODED+C1_NUMPR+C1_PRODUTO+C1_NUM+C1_ITEM'					, ; //CHAVE
	'Cod. Edital + Nr. Processo + Produto + Numero da SC + Item da SC'		, ; //DESCRICAO
	'Cod. Edicto + Nº Proceso + Producto + Nro.Solc.Com + Item Sl.Comp'		, ; //DESCSPA
	'Notice Cd. + Process Numb + Product + P.R. No. + Pur.Req.Item'			, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SC1'																	, ; //INDICE
	'9'																		, ; //ORDEM
	'C1_FILIAL+C1_ACCNUM+C1_ACCITEM'										, ; //CHAVE
	'Sol. ACC + Item ACC'													, ; //DESCRICAO
	'Sol. ACC + Item ACC'													, ; //DESCSPA
	'ACC Req. + ACC Item'													, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	'SC109'																	, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( "SIX" )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt := .F.    
	
	// Para não acrescentar indices padrões
    If (aSIX[nI][7] == 'U')

		If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
			RecLock( "SIX", .T. )
			lDelInd := .F.
			cTexto += "Índice criado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF
		Else
			lAlt := .F.
			RecLock( "SIX", .F. )
		EndIf
	
		If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "") == ;
		    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
			aAdd( aArqUpd, aSIX[nI][1] )
	
			If lAlt
				lDelInd := .T. // Se for alteracao precisa apagar o indice do banco
				cTexto += "Índice alterado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF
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
	
		oProcess:IncRegua2( "Atualizando índices..." ) 
	Endif

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return aClone( aSIX )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSX6 º Autor ³ TOTVS Protheus     º Data ³  24/05/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX6 - Parâmetros    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX6   - Gerado por EXPORDIC / Upd. V.4.7.2 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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

cTexto  += "Inicio da Atualizacao" + " SX6" + CRLF + CRLF

aEstrut := { "X6_FIL"    , "X6_VAR"  , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , "X6_DSCSPA1",;
             "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI" , "X6_PYME" }

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_CFOPERD'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Determina quais CFOPs sao utilizados nas movimenta'					, ; //X6_DESCRIC
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	'oes com Transferencia de IPI.'											, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'1601/1101'																, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_CTBSPRC'															, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	''																		, ; //X6_DESCRIC
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'.T.'																	, ; //X6_CONTEUD
	'.T.'																	, ; //X6_CONTSPA
	'.T.'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_NUMMTO'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Numero Da Operacao De Mutuo'											, ; //X6_DESCRIC
	'Numero Da Operacao De Mutuo'											, ; //X6_DSCSPA
	'Numero Da Operacao De Mutuo'											, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'0046'																	, ; //X6_CONTEUD
	'0046'																	, ; //X6_CONTSPA
	'0046'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_PREEMPR'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Prefixo para a geracao e titulos de emprestimos en'					, ; //X6_DESCRIC
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	'tre filiais'															, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'EMP'																	, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_SEQESP'																, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	'.T. = Utiliza sequencia especifica para o numero'						, ; //X6_DESCRIC
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	'da solicitacao de compra, .F. = Utiliza sequencia'						, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	'padrao do protheus para o numero da SC'								, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'.T.'																	, ; //X6_CONTEUD
	'.T.'																	, ; //X6_CONTSPA
	'.T.'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_TPCTO'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Tipo de Contrato = aditivo'											, ; //X6_DESCRIC
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'2'																		, ; //X6_CONTEUD
	'2'																		, ; //X6_CONTSPA
	'2'																		, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_TPSCCT'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Tipo de SC "Aditivo Contrato"'											, ; //X6_DESCRIC
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'002'																	, ; //X6_CONTEUD
	'002'																	, ; //X6_CONTSPA
	'002'																	, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_WFDIRWF'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Diretorio de gravacao do workflow'										, ; //X6_DESCRIC
	'Diretorio de gravacao do workflow'										, ; //X6_DSCSPA
	'Diretorio de gravacao do workflow'										, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'\workflow'																, ; //X6_CONTEUD
	'\workflow'																, ; //X6_CONTSPA
	'\workflow'																, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_XWFHTTP'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Diretorio de gravacao do WF'											, ; //X6_DESCRIC
	'Diretorio de gravacao do WF'											, ; //X6_DSCSPA
	'Diretorio de gravacao do WF'											, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'http://192.168.1.100:8089/workflow/messenger/emp01/'					, ; //X6_CONTEUD
	'http://192.168.1.100:8089/workflow/messenger/emp01/'					, ; //X6_CONTSPA
	'http://192.168.1.100:8089/workflow/messenger/emp01/'					, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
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
		cTexto += "Foi incluído o parâmetro " + aSX6[nI][1] + aSX6[nI][2] + " Conteúdo [" + AllTrim( aSX6[nI][13] ) + "]"+ CRLF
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

cTexto += CRLF + "Final da Atualizacao" + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return aClone( aSX6 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSX7 º Autor ³ TOTVS Protheus     º Data ³  24/05/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX7   - Gerado por EXPORDIC / Upd. V.4.7.2 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSX7( cTexto )
Local aEstrut   := {}
Local aSX7      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )

cTexto  += "Inicio da Atualizacao" + " SX7" + CRLF + CRLF

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }

//
// Campo C1_PRECO
//
aAdd( aSX7, { ;
	'C1_PRECO'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->C1_TOTAL := NoRound(M->C1_PRECO*M->C1_QUANT,TamSX3("C1_TOTAL")[2])'		, ; //X7_REGRA
	'C1_TOTAL'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo C1_PRODUTO
//
aAdd( aSX7, { ;
	'C1_PRODUTO'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SB1->B1_UPRC'															, ; //X7_REGRA
	'C1_VUNIT'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SB1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SB1")+M->C1_PRODUTO'											, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo C1_PROJET
//
aAdd( aSX7, { ;
	'C1_PROJET'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'AF8->AF8_REVISA'														, ; //X7_REGRA
	'C1_REVISA'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'AF8'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"xFilial('AF8')+M->C1_PROJET"											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo C1_XTIPOSC
//
aAdd( aSX7, { ;
	'C1_XTIPOSC'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'COD->COD_DESC'															, ; //X7_REGRA
	'C1_XTPDESC'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'COD'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("COD")+M->C1_XTIPOSC'											, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC
//
// Campo C1_PRODUTO
//
aAdd( aSX7, { ;
	'C1_PRODUTO'															, ; //X7_CAMPO
	'008'																	, ; //X7_SEQUENC
	'SubStr(aCols[n][aScan(aHeader,{|x| AllTrim(x[2]) == "C1_CONTA"})],1,2)'												, ; //X7_REGRA
	'C1_PREFIX'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo C1_PRODUTO
//
aAdd( aSX7, { ;
	'C1_CONTA'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SubStr(aCols[n][aScan(aHeader,{|x| AllTrim(x[2]) == "C1_CONTA"})],1,2)'												, ; //X7_REGRA
	'C1_PREFIX'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo COJ_COD
//
aAdd( aSX7, { ;
	'COJ_COD'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SAL->AL_DESC'															, ; //X7_REGRA
	'COJ_DESC'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SAL'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SAL")+COJ_COD'												, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo CT1_CONTA
//
aAdd( aSX7, { ;
	'CT1_CONTA'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->CT1_CONTA'															, ; //X7_REGRA
	'CT1_CTLALU'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'CT1_CONTA'																, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'M->CT1_CONTA'															, ; //X7_REGRA
	'CT1_PREFIX'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo CP_DATPRF
//
aAdd( aSX7, { ;
	'CP_DATPRF'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->CP_XSTATUS := IIF((M->CP_XPZCONT > M->CP_DATPRF),"1","2")'			, ; //X7_REGRA
	'CP_XSTATUS'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	'SCP'																	, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	'!EMPTY(M->CP_DATPRF)'													} ) //X7_CONDIC

//
// Campo CP_PRODUTO
//
aAdd( aSX7, { ;
	'CP_PRODUTO'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'DDATABASE + SB1->B1_XTIME'												, ; //X7_REGRA
	'CP_XPZCONT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SB1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SB1")+M->CP_PRODUTO'											, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	'!EMPTY(M->CP_PRODUTO)'													} ) //X7_CONDIC

aAdd( aSX7, { ;
	'CP_PRODUTO'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'M->C1_XSTATUS := IIF((M->CP_XPZCONT > M->CP_DATPRF),"1","2")'			, ; //X7_REGRA
	'CP_XSTATUS'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	'SCP'																	, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	'!EMPTY(M->CP_PRODUTO)'													} ) //X7_CONDIC

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX7 ) )

dbSelectArea( "SX7" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX7 ) 

	If (aSX7[nI][10] == 'U')

		If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ) )
	
			If !( aSX7[nI][1] $ cAlias )
				cAlias += aSX7[nI][1] + "/"
				cTexto += "Foi incluído o gatilho " + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF
			EndIf
	
			RecLock( "SX7", .T. )
		Else
	
			If !( aSX7[nI][1] $ cAlias )
				cAlias += aSX7[nI][1] + "/"
				cTexto += "Foi alterado o gatilho " + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF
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
	
		oProcess:IncRegua2( "Atualizando Arquivos (SX7)..." )
	EndIf
	
Next nI

cTexto += CRLF + "Final da Atualizacao" + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return aClone( aSX7 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSXA º Autor ³ TOTVS Protheus     º Data ³  24/05/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SXA - Pastas        ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSXA   - Gerado por EXPORDIC / Upd. V.4.7.2 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSXA( cTexto )
Local aEstrut   := {}
Local aSXA      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0

cTexto  += "Inicio da Atualizacao" + " SXA" + CRLF + CRLF

aEstrut := { "XA_ALIAS", "XA_ORDEM", "XA_DESCRIC", "XA_DESCSPA", "XA_DESCENG", "XA_PROPRI" }

cTexto += CRLF + "Final da Atualizacao" + " SXA" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return aClone( aSXA )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSXB º Autor ³ TOTVS Protheus     º Data ³  24/05/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SXB - Consultas Pad ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSXB   - Gerado por EXPORDIC / Upd. V.4.7.2 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSXB( cTexto )
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ""
Local cMsg      := ""
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0

cTexto  += "Inicio da Atualizacao" + " SXB" + CRLF + CRLF

aEstrut := { "XB_ALIAS",  "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , ;
             "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }

//
// Consulta AF8
//
aAdd( aSXB, { ;
	'AF8'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Projetos'																, ; //XB_DESCRI
	'Proyectos'																, ; //XB_DESCSPA
	'Projects'																, ; //XB_DESCENG
	'AF8'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AF8'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Projeto'																, ; //XB_DESCRI
	'Proyecto'																, ; //XB_DESCSPA
	'Project'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AF8'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Projeto'																, ; //XB_DESCRI
	'Proyecto'																, ; //XB_DESCSPA
	'Project'																, ; //XB_DESCENG
	'AF8_PROJET'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AF8'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'AF8_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AF8'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Data'																	, ; //XB_DESCRI
	'Fecha'																	, ; //XB_DESCSPA
	'Date'																	, ; //XB_DESCENG
	'AF8_DATA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AF8'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	''																		, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'AF8->AF8_PROJET'														} ) //XB_CONTEM

//
// Consulta AF9
//
aAdd( aSXB, { ;
	'AF9'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Tarefas'																, ; //XB_DESCRI
	'Tareas'																, ; //XB_DESCSPA
	'Tasks'																	, ; //XB_DESCENG
	'SX5'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AF9'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'PmsTskPad()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AF9'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'AF9->AF9_TAREFA'														} ) //XB_CONTEM

//
// Consulta B00
//
aAdd( aSXB, { ;
	'B00'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Cadastro de Itens'														, ; //XB_DESCRI
	'Archivo de Itemes'														, ; //XB_DESCSPA
	'Items File'															, ; //XB_DESCENG
	'SB1'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B00'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Grp Item e Cod Item'													, ; //XB_DESCRI
	'Grp Item y Cod Item'													, ; //XB_DESCSPA
	'Item Group/Code'														, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B00'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'B1_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B00'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SB1->B1_CODITE'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B00'																	, ; //XB_ALIAS
	'7'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'xFilial("SB1")+RetGrupo()'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'B00'																	, ; //XB_ALIAS
	'7'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'xFilial("SB1")+RetGrupo()'												} ) //XB_CONTEM

//
// Consulta CN9
//
aAdd( aSXB, { ;
	'CN9'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Contratos'																, ; //XB_DESCRI
	'Contratos'																, ; //XB_DESCSPA
	'Contracts'																, ; //XB_DESCENG
	'CN9'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CN9'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Nr. Contrato + Revis'													, ; //XB_DESCRI
	'Nr. Contrato + Revis'													, ; //XB_DESCSPA
	'Contract + Revis'														, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CN9'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Nr. Contrato'															, ; //XB_DESCRI
	'Nr. Contrato'															, ; //XB_DESCSPA
	'Contract Nr.'															, ; //XB_DESCENG
	'CN9_NUMERO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CN9'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Revisao'																, ; //XB_DESCRI
	'Revision'																, ; //XB_DESCSPA
	'Revision'																, ; //XB_DESCENG
	'CN9_REVISA'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CN9'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CN9->CN9_NUMERO'														} ) //XB_CONTEM

//
// Consulta COD1
//
aAdd( aSXB, { ;
	'COD1'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Tipo de Documento'														, ; //XB_DESCRI
	'Tipo de Documento'														, ; //XB_DESCSPA
	'Tipo de Documento'														, ; //XB_DESCENG
	'COD'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'COD1'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Codigo'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'COD1'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Incluye Nuevo'															, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'COD1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Filial'																, ; //XB_DESCRI
	'Sucursal'																, ; //XB_DESCSPA
	'Branch'																, ; //XB_DESCENG
	'COD_FILIAL'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'COD1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Codigo'																, ; //XB_DESCENG
	'COD_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'COD1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descricao'																, ; //XB_DESCSPA
	'Descricao'																, ; //XB_DESCENG
	'COD_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'COD1'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'COD->COD_COD'															} ) //XB_CONTEM

//
// Consulta CT1
//
aAdd( aSXB, { ;
	'CT1'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Contas Contabeis'														, ; //XB_DESCRI
	'Cuentas Contables'														, ; //XB_DESCSPA
	'Ledger Accounts'														, ; //XB_DESCENG
	'CT1'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CT1'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Conta'																	, ; //XB_DESCRI
	'Cuenta'																, ; //XB_DESCSPA
	'Account'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CT1'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CT1'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Reduzida'																, ; //XB_DESCRI
	'Reducida'																, ; //XB_DESCSPA
	'Reduced'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CT1'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Incluye Nuevo'															, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CT1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'CT1_CONTA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CT1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'CT1_DESC01'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CT1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'CT1_DESC01'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CT1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'CT1_CONTA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CT1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cod Reduz'																, ; //XB_DESCRI
	'Cod Reducido'															, ; //XB_DESCSPA
	'Reduced Code'															, ; //XB_DESCENG
	'CT1_RES'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CT1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'CT1_DESC01'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CT1'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CT1->CT1_CONTA'														} ) //XB_CONTEM

//
// Consulta CT2
//
aAdd( aSXB, { ;
	'CT2'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Prefixo Ct Contabil'													, ; //XB_DESCRI
	'Prefixo Ct Contabil'													, ; //XB_DESCSPA
	'Prefixo Ct Contabil'													, ; //XB_DESCENG
	'CT1'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CT2'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cod Conta'																, ; //XB_DESCRI
	'Cod Cuenta'															, ; //XB_DESCSPA
	'Account Code'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CT2'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Incluye Nuevo'															, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CT2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cod Conta'																, ; //XB_DESCRI
	'Cod Cuenta'															, ; //XB_DESCSPA
	'Account Code'															, ; //XB_DESCENG
	'CT1_CONTA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CT2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Desc Moeda 1'															, ; //XB_DESCRI
	'Desc Moned 1'															, ; //XB_DESCSPA
	'Curr.1 Desc.'															, ; //XB_DESCENG
	'CT1_DESC01'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CT2'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CT1->CT1_PREFIX'														} ) //XB_CONTEM

//
// Consulta CT8
//
aAdd( aSXB, { ;
	'CT8'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Hist Padrao'															, ; //XB_DESCRI
	'Hist. Estandar'														, ; //XB_DESCSPA
	'Standard Hist.'														, ; //XB_DESCENG
	'CT8'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CT8'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CT8'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'CT8_HIST'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CT8'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CT8_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CT8'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CT8->CT8_HIST'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CT8'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CT8->CT8_SEQUEN=@#"000001"'											} ) //XB_CONTEM

//
// Consulta CT9
//
aAdd( aSXB, { ;
	'CT9'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Rateios Contabeis'														, ; //XB_DESCRI
	'Prorrateos Cont.'														, ; //XB_DESCSPA
	'Account.Prorations'													, ; //XB_DESCENG
	'CT9'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CT9'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CT9'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'CT9_RAT_ON'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CT9'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'CT9_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CT9'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CT9_RAT_ON'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CT9'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CT9->CT9_SEQUEN=@#"001"'												} ) //XB_CONTEM

//
// Consulta CTD
//
aAdd( aSXB, { ;
	'CTD'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Item Contabil'															, ; //XB_DESCRI
	'Item Contable'															, ; //XB_DESCSPA
	'Accounting Item'														, ; //XB_DESCENG
	'CTD'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTD'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTD'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTD'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Cod. Reduzido'															, ; //XB_DESCRI
	'Cod. Reducido'															, ; //XB_DESCSPA
	'Reduced Code'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTD'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Registra Nuevo'														, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTD'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'CTD_ITEM'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTD'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'CTD_DESC01'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTD'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'CTD_DESC01'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTD'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'CTD_ITEM'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTD'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cod. Reduzido'															, ; //XB_DESCRI
	'Cod. Reducido'															, ; //XB_DESCSPA
	'Reduced Code'															, ; //XB_DESCENG
	'CTD_RES'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTD'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'CTD_DESC01'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTD'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'If(FunName()$"CTBA080,CONA010",'+'"'+'CTD->CTD_ITEM'+'"'+',CTD->CTD_ITEM)' } ) //XB_CONTEM
	
//
// Consulta CTH
//
aAdd( aSXB, { ;
	'CTH'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Classe Valor'															, ; //XB_DESCRI
	'Clase Valor'															, ; //XB_DESCSPA
	'Value Class'															, ; //XB_DESCENG
	'CTH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTH'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTH'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTH'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Cod. Reduzido'															, ; //XB_DESCRI
	'Cod. Reducido'															, ; //XB_DESCSPA
	'Reduced Code'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTH'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Registra Nuevo'														, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTH'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'CTH_CLVL'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTH'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'CTH_DESC01'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTH'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'CTH_DESC01'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTH'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'CTH_CLVL'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTH'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cod. Reduzido'															, ; //XB_DESCRI
	'Cod. Reducido'															, ; //XB_DESCSPA
	'Reduced Code'															, ; //XB_DESCENG
	'CTH_RES'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTH'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'CTH_DESC01'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTH'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'If(FunName()$"CTBA080,CONA010",'+'"'+'CTH->CTH_CLVL'+'"'+',CTH->CTH_CLVL)' } ) //XB_CONTEM
	
//
// Consulta CTR
//
aAdd( aSXB, { ;
	'CTR'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Grupo Contabil'														, ; //XB_DESCRI
	'Grupo Contable'														, ; //XB_DESCSPA
	'Accounting Group'														, ; //XB_DESCENG
	'CTR'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTR'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Grupo'																	, ; //XB_DESCRI
	'Grupo'																	, ; //XB_DESCSPA
	'Group'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTR'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Registra Nuevo'														, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTR'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Grupo'																	, ; //XB_DESCRI
	'Grupo'																	, ; //XB_DESCSPA
	'Group'																	, ; //XB_DESCENG
	'CTR_GRUPO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTR'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'CTR_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTR'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CTR->CTR_GRUPO'														} ) //XB_CONTEM

//
// Consulta CTT
//
aAdd( aSXB, { ;
	'CTT'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Centro Custo'															, ; //XB_DESCRI
	'Centro Costo'															, ; //XB_DESCSPA
	'Cost Center'															, ; //XB_DESCENG
	'CTT'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTT'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTT'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTT'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Cod. Reduzido'															, ; //XB_DESCRI
	'Cod. Reducido'															, ; //XB_DESCSPA
	'Reduced Code'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTT'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Registra Nuevo'														, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	'#CtbA030Inc'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTT'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'CTT_CUSTO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTT'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'CTT_DESC01'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTT'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'CTT_DESC01'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTT'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'CTT_CUSTO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTT'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cod. Reduzido'															, ; //XB_DESCRI
	'Cod. Reducido'															, ; //XB_DESCSPA
	'Reduced Code'															, ; //XB_DESCENG
	'CTT_RES'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTT'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'CTT_DESC01'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CTT'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CTT->CTT_CUSTO'														} ) //XB_CONTEM

//
// Consulta DB4
//
aAdd( aSXB, { ;
	'DB4'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Local Entrega'															, ; //XB_DESCRI
	'Lugar Entrega'															, ; //XB_DESCSPA
	'Delivery Location'														, ; //XB_DESCENG
	'DB4'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DB4'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DB4'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Sigla'																	, ; //XB_DESCRI
	'Sigla'																	, ; //XB_DESCSPA
	'Abbreviation'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DB4'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Registra Nuevo'														, ; //XB_DESCSPA
	'Register New'															, ; //XB_DESCENG
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DB4'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'DB4_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DB4'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Sigla'																	, ; //XB_DESCRI
	'Sigla'																	, ; //XB_DESCSPA
	'Abbreviation'															, ; //XB_DESCENG
	'DB4_SIGLA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DB4'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Sigla'																	, ; //XB_DESCRI
	'Sigla'																	, ; //XB_DESCSPA
	'Abbreviation'															, ; //XB_DESCENG
	'DB4_SIGLA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DB4'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'DB4_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'DB4'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'DB4->DB4_SIGLA'														} ) //XB_CONTEM

//
// Consulta N13
//
aAdd( aSXB, { ;
	'N13'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Cadastro Orcamentos'													, ; //XB_DESCRI
	'Archivo Presupuestos'													, ; //XB_DESCSPA
	'Budgt Files'															, ; //XB_DESCENG
	'N13'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'N13'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'N13'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'N13'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Registra Nuevo'														, ; //XB_DESCSPA
	'Register New'															, ; //XB_DESCENG
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'N13'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'N13_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'N13'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'N13_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'N13'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'N13_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'N13'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Código'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'N13_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'N13'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'N13->N13_CODIGO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'N13'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'N13_ANO ==@#GSPN001()'													} ) //XB_CONTEM

//
// Consulta SA2
//
aAdd( aSXB, { ;
	'SA2'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Fornecedor'															, ; //XB_DESCRI
	'Proveedor'																, ; //XB_DESCSPA
	'Supplier'																, ; //XB_DESCENG
	'SA2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'CNPJ/CPF'																, ; //XB_DESCRI
	'CNPJ/CPF'																, ; //XB_DESCSPA
	'CNPJ/CPF'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Registra Nuevo'														, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'A2_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Loja'																	, ; //XB_DESCRI
	'Tienda'																, ; //XB_DESCSPA
	'Unit'																	, ; //XB_DESCENG
	'A2_LOJA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	'Substr(A2_NOME,1,30)'													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'A2_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Loja'																	, ; //XB_DESCRI
	'Tienda'																, ; //XB_DESCSPA
	'Unit'																	, ; //XB_DESCENG
	'A2_LOJA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	'Substr(A2_NOME,1,30)'													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'CNPJ/CPF'																, ; //XB_DESCRI
	'CNPJ/CPF'																, ; //XB_DESCSPA
	'CNPJ / CPF'															, ; //XB_DESCENG
	'A2_CGC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	'Substr(A2_NOME,1,30)'													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SA2->A2_COD'															} ) //XB_CONTEM

//
// Consulta SAH
//
aAdd( aSXB, { ;
	'SAH'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Unidades de Medida'													, ; //XB_DESCRI
	'Unidades de Medida'													, ; //XB_DESCSPA
	'Units of Measurement'													, ; //XB_DESCENG
	'SAH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SAH'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'SAH->AH_UNIMED'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SAH'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Registra Nuevo'														, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SAH'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'SAH->AH_UNIMED'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SAH'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descr. Resumida'														, ; //XB_DESCRI
	'Descripcion Resumida'													, ; //XB_DESCSPA
	'Summ. Description'														, ; //XB_DESCENG
	'SAH->AH_UMRES'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SAH'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'SAH->AH_DESCPO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SAH'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SAH->AH_UNIMED'														} ) //XB_CONTEM

//
// Consulta SAJ
//
aAdd( aSXB, { ;
	'SAJ'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Grupos de Compras'														, ; //XB_DESCRI
	'Grupos de Compras'														, ; //XB_DESCSPA
	'Purchase Groups'														, ; //XB_DESCENG
	'SAJ'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SAJ'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SAJ'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'AJ_GRCOM'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SAJ'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Compradores'															, ; //XB_DESCRI
	'Compradores'															, ; //XB_DESCSPA
	'Purchasers'															, ; //XB_DESCENG
	'UsrRetName(AJ_USER)'													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SAJ'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SAJ->AJ_GRCOM'															} ) //XB_CONTEM

//
// Consulta SAL
//
aAdd( aSXB, { ;
	'SAL'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Grupos de Aprovação'													, ; //XB_DESCRI
	'Grupos de Aprobacion'													, ; //XB_DESCSPA
	'Approval Groups'														, ; //XB_DESCENG
	'SAL'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SAL'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código do Grupo'														, ; //XB_DESCRI
	'Codigo del Grupo'														, ; //XB_DESCSPA
	'Group Code'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SAL'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Grupo'																	, ; //XB_DESCRI
	'Grupo'																	, ; //XB_DESCSPA
	'Group'																	, ; //XB_DESCENG
	'AL_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SAL'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome Aprovador'														, ; //XB_DESCRI
	'Nombre del Aprobador'													, ; //XB_DESCSPA
	"Approver's Name"														, ; //XB_DESCENG
	'UsrRetName(AL_USER)'													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SAL'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nivel'																	, ; //XB_DESCRI
	'Nivel'																	, ; //XB_DESCSPA
	'Level'																	, ; //XB_DESCENG
	'AL_NIVEL'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SAL'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SAL->AL_COD'															} ) //XB_CONTEM

//
// Consulta SB1
//
aAdd( aSXB, { ;
	'SB1'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Produto'																, ; //XB_DESCRI
	'Producto'																, ; //XB_DESCSPA
	'Product'																, ; //XB_DESCENG
	'SB1FA093SB1();Config;SBP->BP_BASE'										} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Grupo'																	, ; //XB_DESCRI
	'Grupo'																	, ; //XB_DESCSPA
	'Group'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Registra nuevo'														, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	'01#A010INCLUI#A010VISUL'												} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'B1_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'B1_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'B1_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'B1_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Grupo'																	, ; //XB_DESCRI
	'Grupo'																	, ; //XB_DESCSPA
	'Group'																	, ; //XB_DESCENG
	'B1_GRUPO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'B1_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SB1->B1_COD'															} ) //XB_CONTEM

//
// Consulta SBM
//
aAdd( aSXB, { ;
	'SBM'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Grupo'																	, ; //XB_DESCRI
	'Grupo'																	, ; //XB_DESCSPA
	'Group'																	, ; //XB_DESCENG
	'SBM'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SBM'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SBM'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Registra Nuevo'														, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SBM'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'SBM->BM_GRUPO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SBM'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'SBM->BM_DESC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SBM'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Marca'																	, ; //XB_DESCRI
	'Marca'																	, ; //XB_DESCSPA
	'Brand'																	, ; //XB_DESCENG
	'SBM->BM_CODMAR'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SBM'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SBM->BM_GRUPO'															} ) //XB_CONTEM

//
// Consulta SC1
//
aAdd( aSXB, { ;
	'SC1'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Solicitação Compra'													, ; //XB_DESCRI
	'Solicitud Compra'														, ; //XB_DESCSPA
	'Purchase Request'														, ; //XB_DESCENG
	'SC1'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC1'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'N·mero'																, ; //XB_DESCRI
	'Numero'																, ; //XB_DESCSPA
	'Number'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC1'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Produto'																, ; //XB_DESCRI
	'Producto'																, ; //XB_DESCSPA
	'Produto'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'N·mero'																, ; //XB_DESCRI
	'Numero'																, ; //XB_DESCSPA
	'Number'																, ; //XB_DESCENG
	'C1_NUM'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Item'																	, ; //XB_DESCRI
	'Item'																	, ; //XB_DESCSPA
	'Item'																	, ; //XB_DESCENG
	'C1_ITEM'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Produto'																, ; //XB_DESCRI
	'Producto'																, ; //XB_DESCSPA
	'Produto'																, ; //XB_DESCENG
	'C1_PRODUTO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Quantidade'															, ; //XB_DESCRI
	'Cantidad'																, ; //XB_DESCSPA
	'Quantity'																, ; //XB_DESCENG
	'C1_QUANT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Entrega'																, ; //XB_DESCRI
	'Entrega'																, ; //XB_DESCSPA
	'Delivery'																, ; //XB_DESCENG
	'C1_DATPRF'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'N·mero'																, ; //XB_DESCRI
	'Numero'																, ; //XB_DESCSPA
	'Number'																, ; //XB_DESCENG
	'C1_NUM'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Item'																	, ; //XB_DESCRI
	'Item'																	, ; //XB_DESCSPA
	'Item'																	, ; //XB_DESCENG
	'C1_ITEM'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Produto'																, ; //XB_DESCRI
	'Producto'																, ; //XB_DESCSPA
	'Produto'																, ; //XB_DESCENG
	'C1_PRODUTO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Quantidade'															, ; //XB_DESCRI
	'Cantidad'																, ; //XB_DESCSPA
	'Quantity'																, ; //XB_DESCENG
	'C1_QUANT'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'10'																	, ; //XB_COLUNA
	'Entrega'																, ; //XB_DESCRI
	'Entrega'																, ; //XB_DESCSPA
	'Delivery'																, ; //XB_DESCENG
	'C1_DATPRF'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC1'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SC1->C1_NUM'															} ) //XB_CONTEM

//
// Consulta SC2
//
aAdd( aSXB, { ;
	'SC2'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Ordem de Produção'														, ; //XB_DESCRI
	'Orden de Produccion'													, ; //XB_DESCSPA
	'Production Order'														, ; //XB_DESCENG
	'SC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC2'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'N·mero'																, ; //XB_DESCRI
	'Numero'																, ; //XB_DESCSPA
	'Number'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC2'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Produto'																, ; //XB_DESCRI
	'Producto'																, ; //XB_DESCSPA
	'Product'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'N·mero'																, ; //XB_DESCRI
	'Numero'																, ; //XB_DESCSPA
	'Number'																, ; //XB_DESCENG
	'C2_NUM'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Item'																	, ; //XB_DESCRI
	'Item'																	, ; //XB_DESCSPA
	'Item'																	, ; //XB_DESCENG
	'C2_ITEM'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Sequência'																, ; //XB_DESCRI
	'Secuencia'																, ; //XB_DESCSPA
	'Sequence'																, ; //XB_DESCENG
	'C2_SEQUEN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Produto'																, ; //XB_DESCRI
	'Producto'																, ; //XB_DESCSPA
	'Product'																, ; //XB_DESCENG
	'C2_PRODUTO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Saldo'																	, ; //XB_DESCRI
	'Saldo'																	, ; //XB_DESCSPA
	'Balance'																, ; //XB_DESCENG
	'aSC2Sld()'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Inic.Prev'																, ; //XB_DESCRI
	'Inicio Previsto'														, ; //XB_DESCSPA
	'Estimated Start'														, ; //XB_DESCENG
	'C2_DATPRI'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Entr.Prev'																, ; //XB_DESCRI
	'Entrega Prevista'														, ; //XB_DESCSPA
	'Estimated Delivery'													, ; //XB_DESCENG
	'C2_DATPRF'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Entr.Real'																, ; //XB_DESCRI
	'Entrega Real'															, ; //XB_DESCSPA
	'Real Delivery'															, ; //XB_DESCENG
	'C2_DATRF'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'It. Grade'																, ; //XB_DESCRI
	'Item Cuadricula'														, ; //XB_DESCSPA
	'Grid item'																, ; //XB_DESCENG
	'C2_ITEMGRD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'N·mero'																, ; //XB_DESCRI
	'Numero'																, ; //XB_DESCSPA
	'Number'																, ; //XB_DESCENG
	'C2_NUM'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Item'																	, ; //XB_DESCRI
	'Item'																	, ; //XB_DESCSPA
	'Item'																	, ; //XB_DESCENG
	'C2_ITEM'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Sequência'																, ; //XB_DESCRI
	'Secuencia'																, ; //XB_DESCSPA
	'Sequence'																, ; //XB_DESCENG
	'C2_SEQUEN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Produto'																, ; //XB_DESCRI
	'Producto'																, ; //XB_DESCSPA
	'Product'																, ; //XB_DESCENG
	'C2_PRODUTO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Saldo'																	, ; //XB_DESCRI
	'Saldo'																	, ; //XB_DESCSPA
	'Balance'																, ; //XB_DESCENG
	'aSC2Sld()'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Inic.Prev'																, ; //XB_DESCRI
	'Inicio Previsto'														, ; //XB_DESCSPA
	'Estimated Start'														, ; //XB_DESCENG
	'C2_DATPRI'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Entr.Prev'																, ; //XB_DESCRI
	'Entrega Prevista'														, ; //XB_DESCSPA
	'Estimated Delivery'													, ; //XB_DESCENG
	'C2_DATPRF'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Entr.Real'																, ; //XB_DESCRI
	'Entrega Real'															, ; //XB_DESCSPA
	'Real Delivery'															, ; //XB_DESCENG
	'C2_DATRF'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC2'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'It. Grade'																, ; //XB_DESCRI
	'Item Cuadricula'														, ; //XB_DESCSPA
	'Grid item'																, ; //XB_DESCENG
	'C2_ITEMGRD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SC2'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN+SC2->C2_ITEMGRD'				} ) //XB_CONTEM

//
// Consulta SE4
//
aAdd( aSXB, { ;
	'SE4'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Cond. de Pagamento'													, ; //XB_DESCRI
	'Cond.de Pago'															, ; //XB_DESCSPA
	'Payment Term'															, ; //XB_DESCENG
	'SE4'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SE4'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SE4'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Incluye Nuevo'															, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	'01#A360MAN("SE4",,3)#A360MAN("SE4",SE4->(RECNO()),2)'					} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SE4'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'E4_CODIGO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SE4'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Condição'																, ; //XB_DESCRI
	'Condicion'																, ; //XB_DESCSPA
	'Status'																, ; //XB_DESCENG
	'E4_DESCRI'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SE4'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Tipo'																	, ; //XB_DESCRI
	'Tipo'																	, ; //XB_DESCSPA
	'Type'																	, ; //XB_DESCENG
	'E4_TIPO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SE4'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SE4->E4_CODIGO'														} ) //XB_CONTEM

//
// Consulta SM0_01
//
aAdd( aSXB, { ;
	'SM0_01'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'AR'																	, ; //XB_COLUNA
	'Grupo de Filiais'														, ; //XB_DESCRI
	'Grupo de Sucursales'													, ; //XB_DESCSPA
	'Branch Group'															, ; //XB_DESCENG
	'FWLSM0_01(cEmpAnt)'													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SM0_01'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SM0_01'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Empresa+Unid+Filial'													, ; //XB_DESCRI
	'Empresa+Unid+Sucursa'													, ; //XB_DESCSPA
	'Comp.+Unit+Branch'														, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SM0_01'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Unid+Filial'															, ; //XB_DESCRI
	'Unid+Sucursal'															, ; //XB_DESCSPA
	'Unit+Branch'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SM0_01'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Filial'																, ; //XB_DESCRI
	'Sucursal'																, ; //XB_DESCSPA
	'Branch'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SM0_01'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'1'																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SM0_01'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Empresa'																, ; //XB_DESCRI
	'Empresa'																, ; //XB_DESCSPA
	'Company'																, ; //XB_DESCENG
	'2'																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SM0_01'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Unid'																	, ; //XB_DESCRI
	'Unid'																	, ; //XB_DESCSPA
	'Unit'																	, ; //XB_DESCENG
	'3'																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SM0_01'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Filial'																, ; //XB_DESCRI
	'Sucursal'																, ; //XB_DESCSPA
	'Branch'																, ; //XB_DESCENG
	'4'																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SM0_01'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Descr. Filial'															, ; //XB_DESCRI
	'Descr. Sucursal'														, ; //XB_DESCSPA
	'Branch Descr.'															, ; //XB_DESCENG
	'5'																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SM0_01'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'1'																		} ) //XB_CONTEM

//
// Consulta SY1
//
aAdd( aSXB, { ;
	'SY1'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Compradores'															, ; //XB_DESCRI
	'Compradores'															, ; //XB_DESCSPA
	'Purchasers'															, ; //XB_DESCENG
	'SY1'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SY1'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SY1'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SY1'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Registra Nuevo'														, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SY1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	'Y1_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SY1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'Y1_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SY1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'Y1_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SY1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	'Y1_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SY1'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SY1->Y1_COD'															} ) //XB_CONTEM

//
// Consulta SY3
//
aAdd( aSXB, { ;
	'SY3'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Unidade Requisitante'													, ; //XB_DESCRI
	'Unidad Solicitante'													, ; //XB_DESCSPA
	'Petitioner Unit'														, ; //XB_DESCENG
	'SY3'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SY3'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SY3'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SY3'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Registra Nuevo'														, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SY3'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'Y3_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SY3'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'Y3_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SY3'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Código'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'Y3_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SY3'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descrição'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'Y3_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SY3'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SY3->Y3_COD'															} ) //XB_CONTEM

//
// Consulta USR
//
aAdd( aSXB, { ;
	'USR'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'US'																	, ; //XB_COLUNA
	'Usuários'																, ; //XB_DESCRI
	'Usuarios'																, ; //XB_DESCSPA
	'Users'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'USR'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'ID'																	} ) //XB_CONTEM

//
// Consulta W13
//
aAdd( aSXB, { ;
	'W13'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Fabricantes do Item'													, ; //XB_DESCRI
	'Fabricantes del Item'													, ; //XB_DESCSPA
	'Item Manufacturers'													, ; //XB_DESCENG
	'SA5'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'W13'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'W13'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'W13'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Registra Nuevo'														, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'W13'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'A5_FABR'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'W13'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Fabricante'															, ; //XB_DESCRI
	'Fabricante'															, ; //XB_DESCSPA
	'Manufacturer'															, ; //XB_DESCENG
	'Subs(A5_NOMEFOR,1,15)'													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'W13'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SA5->A5_FABR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'W13'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	"SA5->A5_PRODUTO == aCols[N][aScan(aHeader,{|x| AllTrim(x[2]) == 'C1_PRODUTO'})] .AND. SA5->A5_FORNECE == aCols[N][aScan(aHeader,{|x| AllTrim(x[2]) == 'C1_FORNECE'})]"} ) //XB_CONTEM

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

				//
				// Se o campo estiver diferente da estrutura
				//
				If aEstrut[nJ] == SXB->( FieldName( nJ ) ) .AND. ;
					!StrTran( AllToChar( SXB->( FieldGet( nJ ) ) ), " ", "" ) == ;
					 StrTran( AllToChar( aSXB[nI][nJ]            ), " ", "" )

					cMsg := "A consulta padrao " + aSXB[nI][1] + " está com o " + SXB->( FieldName( nJ ) ) + ;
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
							cTexto += "Foi Alterada a consulta padrao " + aSXB[nI][1] + CRLF
						EndIf

					EndIf

				EndIf

			Next

		EndIf

	EndIf

	oProcess:IncRegua2( "Atualizando Consultas Padroes (SXB)..." )

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return aClone( aSXB )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSX5 º Autor ³ TOTVS Protheus     º Data ³  24/05/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX5 - Indices       ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX5   - Gerado por EXPORDIC / Upd. V.4.7.2 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSX5( cTexto )
Local aEstrut   := {}
Local aSX5      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0

cTexto  += "Inicio Atualizacao SX5" + CRLF + CRLF

aEstrut := { "X5_FILIAL", "X5_TABELA", "X5_CHAVE", "X5_DESCRI", "X5_DESCSPA", "X5_DESCENG" }

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX5 ) )

dbSelectArea( "SX5" )
SX5->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX5 )

	oProcess:IncRegua2( "Atualizando tabelas..." )

	If !SX5->( dbSeek( aSX5[nI][1] + aSX5[nI][2] + aSX5[nI][3]) )
		cTexto += "Item da tabela criado. Tabela " + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + "/" + aSX5[nI][3] + CRLF
		RecLock( "SX5", .T. )
	Else
		cTexto += "Item da tabela alterado. Tabela " + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + "/" + aSX5[nI][3] + CRLF
		RecLock( "SX5", .F. )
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

cTexto += CRLF + "Final da Atualizacao" + " SX5" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return aClone( aSX5 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSX1 º Autor ³ TOTVS Protheus     º Data ³  24/05/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX1 - Perguntas     ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX1   - Gerado por EXPORDIC / Upd. V.4.7.2 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSX1( cTexto )
Local aEstrut   := {}
Local aSX1      := {}
Local aStruDic  := SX1->( dbStruct() )
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTam1     := Len( SX1->X1_GRUPO )
Local nTam2     := Len( SX1->X1_ORDEM )

cTexto  += "Inicio Atualizacao " + cAlias + CRLF + CRLF

aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
             "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
             "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
             "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
             "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
             "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
             "X1_IDFIL"   }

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

Return aClone( aSX1 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSX9 º Autor ³ TOTVS Protheus     º Data ³  24/05/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX9 - Relacionament ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX9   - Gerado por EXPORDIC / Upd. V.4.7.2 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSX9( cTexto )
Local aEstrut   := {}
Local aSX9      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX9->X9_DOM )

cTexto  += "Inicio da Atualizacao" + " SX9" + CRLF + CRLF

aEstrut := { "X9_DOM"   , "X9_IDENT"  , "X9_CDOM"   , "X9_EXPDOM", "X9_EXPCDOM" ,"X9_PROPRI", ;
             "X9_LIGDOM", "X9_LIGCDOM", "X9_CONDSQL", "X9_USEFIL", "X9_ENABLE" }

//
// Dominio CT1
//
aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'RCZ'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'RCZ_CONTA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'SCQ'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CQ_CONTA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'003'																	, ; //X9_IDENT
	'SC7'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'C7_CONTA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'004'																	, ; //X9_IDENT
	'SD2'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'D2_CONTA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'005'																	, ; //X9_IDENT
	'SCP'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CP_CONTA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'006'																	, ; //X9_IDENT
	'CTZ'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CTZ_CONTA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'011'																	, ; //X9_IDENT
	'SCY'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CY_CONTA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'008'																	, ; //X9_IDENT
	'SA2'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'A2_CONTA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'009'																	, ; //X9_IDENT
	'SB1'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'B1_CONTA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'010'																	, ; //X9_IDENT
	'SN6'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'N6_CONTA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'011'																	, ; //X9_IDENT
	'SC1'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'C1_CONTA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'012'																	, ; //X9_IDENT
	'CVD'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CVD_CONTA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'013'																	, ; //X9_IDENT
	'SA1'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'A1_CONTA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'014'																	, ; //X9_IDENT
	'CT7'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CT7_CONTA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'015'																	, ; //X9_IDENT
	'CTI'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CTI_CONTA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'016'																	, ; //X9_IDENT
	'CT1'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CT1_CTASUP'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'017'																	, ; //X9_IDENT
	'CT1'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CT1_CTAVM'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'018'																	, ; //X9_IDENT
	'CT1'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CT1_CTARED'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'019'																	, ; //X9_IDENT
	'CT1'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CT1_CTALP'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'020'																	, ; //X9_IDENT
	'CT1'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CT1_CTAPON'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'021'																	, ; //X9_IDENT
	'CT9'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CT9_DEBITO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#CT9_DC     IN ('1','3')"												, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'022'																	, ; //X9_IDENT
	'CT9'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CT9_CREDIT'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#CT9_DC     IN ('2','3')"												, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'023'																	, ; //X9_IDENT
	'CTK'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CTK_DEBITO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#CTK_DC     IN ('1','3')"												, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'024'																	, ; //X9_IDENT
	'CTK'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CTK_CREDIT'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#CTK_DC     IN ('2','3')"												, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'025'																	, ; //X9_IDENT
	'CTS'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CTS_CT1INI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'026'																	, ; //X9_IDENT
	'CTS'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CTS_CT1FIM'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'028'																	, ; //X9_IDENT
	'VE4'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'VE4_CTACTB'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#VE4_CTACTB<>'                    '"									, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'028'																	, ; //X9_IDENT
	'SET'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'ET_CONTA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'029'																	, ; //X9_IDENT
	'SE2'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'E2_CONTAD'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'030'																	, ; //X9_IDENT
	'CT1'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CT1_TRNSEF'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'031'																	, ; //X9_IDENT
	'CV3'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CV3_DEBITO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#CV3_DC     IN ('1','3')"												, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'032'																	, ; //X9_IDENT
	'CV3'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CV3_CREDIT'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#CV3_DC     IN ('2','3')"												, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'033'																	, ; //X9_IDENT
	'SN4'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'N4_CONTA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'034'																	, ; //X9_IDENT
	'SNA'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'NA_CONTA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'035'																	, ; //X9_IDENT
	'SD1'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'D1_CONTA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'036'																	, ; //X9_IDENT
	'CT2'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CT2_DEBITO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#CT2_DC     IN ('1','3')"												, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'037'																	, ; //X9_IDENT
	'CT2'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CT2_CREDIT'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#CT2_DC     IN ('2','3')"												, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'038'																	, ; //X9_IDENT
	'CT4'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CT4_CONTA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'039'																	, ; //X9_IDENT
	'CTJ'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CTJ_DEBITO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'040'																	, ; //X9_IDENT
	'CTJ'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CTJ_CREDIT'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'041'																	, ; //X9_IDENT
	'CV1'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CV1_CT1INI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'042'																	, ; //X9_IDENT
	'CV1'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CV1_CT1FIM'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'043'																	, ; //X9_IDENT
	'SDE'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'DE_CONTA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'044'																	, ; //X9_IDENT
	'SN5'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'N5_CONTA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'045'																	, ; //X9_IDENT
	'SNC'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'NC_CONTA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'046'																	, ; //X9_IDENT
	'SNG'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'NG_CCONTAB'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'047'																	, ; //X9_IDENT
	'SNG'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'NG_CDEPREC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'048'																	, ; //X9_IDENT
	'SNG'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'NG_CCDEPR'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'049'																	, ; //X9_IDENT
	'SNG'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'NG_CDESP'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'050'																	, ; //X9_IDENT
	'SNG'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'NG_CCORREC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'051'																	, ; //X9_IDENT
	'SN3'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'N3_CCONTAB'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'052'																	, ; //X9_IDENT
	'SN3'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'N3_CDEPREC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'053'																	, ; //X9_IDENT
	'SN3'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'N3_CCDEPR'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'054'																	, ; //X9_IDENT
	'SN3'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'N3_CDESP'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'055'																	, ; //X9_IDENT
	'SN3'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'N3_CCORREC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'056'																	, ; //X9_IDENT
	'SEU'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'EU_CONTA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'057'																	, ; //X9_IDENT
	'CT3'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CT3_CONTA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'058'																	, ; //X9_IDENT
	'CTB'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CTB_CT1INI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'059'																	, ; //X9_IDENT
	'CTB'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CTB_CT1FIM'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'060'																	, ; //X9_IDENT
	'SD3'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'D3_CONTA'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'061'																	, ; //X9_IDENT
	'CTQ'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CTQ_CTORI'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'062'																	, ; //X9_IDENT
	'CTQ'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CTQ_CTPAR'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'CT1'																	, ; //X9_DOM
	'063'																	, ; //X9_IDENT
	'CTQ'																	, ; //X9_CDOM
	'CT1_CONTA'																, ; //X9_EXPDOM
	'CTQ_CTCPAR'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

//
// Dominio SC1
//
aAdd( aSX9, { ;
	'SC1'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'SFJ'																	, ; //X9_CDOM
	'C1_NUM'																, ; //X9_EXPDOM
	'FJ_SOLICIT'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SC1'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'SC7'																	, ; //X9_CDOM
	'C1_NUM+C1_ITEM'														, ; //X9_EXPDOM
	'C7_NUMSC+C7_ITEMSC'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	'#C7_TIPO   =1'															, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SC1'																	, ; //X9_DOM
	'003'																	, ; //X9_IDENT
	'CNB'																	, ; //X9_CDOM
	'C1_NUM+C1_ITEM'														, ; //X9_EXPDOM
	'CNB_NUMSC+CNB_ITEMSC'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SC1'																	, ; //X9_DOM
	'004'																	, ; //X9_IDENT
	'SCY'																	, ; //X9_CDOM
	'C1_NUM+C1_ITEM'														, ; //X9_EXPDOM
	'CY_NUMSC+CY_ITEMSC'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	'#CY_TIPO   =1'															, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SC1'																	, ; //X9_DOM
	'005'																	, ; //X9_IDENT
	'RA8'																	, ; //X9_CDOM
	'C1_NUM'																, ; //X9_EXPDOM
	'RA8_NUMSC'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

//
// Dominio SC2
//
aAdd( aSX9, { ;
	'SC2'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'SC1'																	, ; //X9_CDOM
	'C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD'									, ; //X9_EXPDOM
	'C1_OP'																	, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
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

		cTexto += "Foi incluído o relacionamento " + aSX9[nI][1] + "/" + aSX9[nI][3] + CRLF

		oProcess:IncRegua2( "Atualizando Arquivos (SX9)..." )

	EndIf

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SX9" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return aClone( aSX9 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuHlp º Autor ³ TOTVS Protheus     º Data ³  24/05/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao dos Helps de Campos    ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuHlp   - Gerado por EXPORDIC / Upd. V.4.7.2 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuHlp( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto  += "Inicio da Atualizacao" + " " + "Helps de Campos" + CRLF + CRLF


oProcess:IncRegua2( "Atualizando Helps de Campos ..." )

//
// Helps Tabela COJ
//
aHlpPor := {}
aAdd( aHlpPor, 'Codigo SC x Grupo de Aprovacao' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCOJ_CODIGO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Esse código do Centro de' )
aAdd( aHlpPor, 'Custo não está cadastrado na tabela de' )
aAdd( aHlpPor, 'Centro de Custo. Insira um código' )
aAdd( aHlpPor, 'valido.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCOJ_CUSTO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Prefixo da Conta Contabil' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCOJ_PREFIX", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do grupo de aprovaçao. Digite um' )
aAdd( aHlpPor, 'codigo valido.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCOJ_COD   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descricao de Grupo de Aprovacao' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCOJ_DESC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

//
// Helps Tabela CT1
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código da Conta Contábil. Poderá conter' )
aAdd( aHlpPor, 'números / letras. Seu tamanho mínimo é' )
aAdd( aHlpPor, 'de 20 caracteres e máximo de 70.' )
aAdd( aHlpPor, 'O tamanho padrão é de 20 caracteres.' )
aAdd( aHlpPor, 'Para alterar esse tamanho utilize o' )
aAdd( aHlpPor, 'módulo Configurador.' )
aAdd( aHlpPor, 'Obs: NUNCA utilize pontos (ou outros' )
aAdd( aHlpPor, 'separadores) no código da conta. Para' )
aAdd( aHlpPor, 'cadastrar os caracteres separadores vá' )
aAdd( aHlpPor, 'até a Opção de Menu "Config Contábeis" e' )
aAdd( aHlpPor, 'acesse a rotina "Máscara Entidades' )
aAdd( aHlpPor, 'Contábeis".' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_CONTA ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica a Nomenclatura da Conta na Moeda' )
aAdd( aHlpPor, '01 dentro de Plano de Contas. Quando um' )
aAdd( aHlpPor, 'relatório (por exemplo) for emitido' )
aAdd( aHlpPor, 'considerando a Moeda 01, está será a' )
aAdd( aHlpPor, 'Descrição que será impressa.' )
aAdd( aHlpPor, 'Obs: Para utilizar a descrição nas' )
aAdd( aHlpPor, 'demais moedas, coloque o campo em uso' )
aAdd( aHlpPor, 'pelo módulo Configurador.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_DESC01", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica a Nomenclatura da Conta na Moeda' )
aAdd( aHlpPor, '02 dentro de Plano de Contas.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_DESC02", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Conta Contábil na Moeda 03.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_DESC03", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Conta Contábil na Moeda 04.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_DESC04", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição da Conta Contábil na Moeda 05.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_DESC05", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Classe da Conta Contábil. Podera ser:' )
aAdd( aHlpPor, '1 = Sintetica (Totalizadora de Valores)' )
aAdd( aHlpPor, '2 = Analitica (Recebe Valores no Lcto)' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_CLASSE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Condição Normal da Conta Contábil' )
aAdd( aHlpPor, '(natureza). Poderá ser:' )
aAdd( aHlpPor, '- Conta de Natureza Devedora' )
aAdd( aHlpPor, '- Conta de Natureza Credora' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_NORMAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica um “apelido” para a conta (que' )
aAdd( aHlpPor, 'poderá conter letras ou números) e que' )
aAdd( aHlpPor, 'poderá ser utilizado na digitação dos' )
aAdd( aHlpPor, 'lançamentos contábeis, facilitando essa' )
aAdd( aHlpPor, 'digitação. O sistema poderá:' )
aAdd( aHlpPor, '- Criar automaticamente o código' )
aAdd( aHlpPor, 'reduzido' )
aAdd( aHlpPor, '- Utilizar uma fórmula para a criação do' )
aAdd( aHlpPor, 'código reduzido' )
aAdd( aHlpPor, '- Não sugerir o código' )
aAdd( aHlpPor, 'Essas opções poderão ser configuradas a' )
aAdd( aHlpPor, 'partir da tela de Perguntas. Pressione' )
aAdd( aHlpPor, '<F12> para visualizar essa tela.' )
aAdd( aHlpPor, 'Se o código reduzido de sua empresa for' )
aAdd( aHlpPor, 'menor que o sugerido pelo sistema,' )
aAdd( aHlpPor, 'altere no Configurador o tamanho deste' )
aAdd( aHlpPor, 'campo (CT1_RES) antes de iniciar o' )
aAdd( aHlpPor, 'cadastramento do Plano de Contas.' )
aAdd( aHlpPor, 'Para utilizar o Código Reduzido de uma' )
aAdd( aHlpPor, 'entidade configure o parâmetro' )
aAdd( aHlpPor, 'MV_REDUZID. Ao configurar este parâmetro' )
aAdd( aHlpPor, 'com “S”, o sistema passará a considerar' )
aAdd( aHlpPor, 'que a digitação de qualquer entidade' )
aAdd( aHlpPor, 'contábil será feita pelo seu código' )
aAdd( aHlpPor, 'reduzido. Se o parâmetro for mantido com' )
aAdd( aHlpPor, '“N”, a digitação de qualquer código' )
aAdd( aHlpPor, 'reduzido deverá ser precedido de “*”. Ao' )
aAdd( aHlpPor, 'digitar o código reduzido, o sistema o' )
aAdd( aHlpPor, 'converte automaticamente para a entidade' )
aAdd( aHlpPor, 'original. Todo e qualquer lançamento' )
aAdd( aHlpPor, 'será gravado com os códigos das' )
aAdd( aHlpPor, 'entidades originais.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_RES   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a conta está ou não bloqueada' )
aAdd( aHlpPor, 'para os lançamentos contábeis.' )
aAdd( aHlpPor, '1 - Conta Bloqueada' )
aAdd( aHlpPor, '2 - Conta Ativa' )
aAdd( aHlpPor, 'Se a conta for bloqueada, nenhum' )
aAdd( aHlpPor, 'lançamento contábil poderá ser feito com' )
aAdd( aHlpPor, 'essa conta.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_BLOQ  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Especifica uma data a partir da qual a' )
aAdd( aHlpPor, 'Conta estará bloqueada. Se não for' )
aAdd( aHlpPor, 'especificada, será assumido que a Conta' )
aAdd( aHlpPor, 'está bloqueada para qualquer data.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_DTBLIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Especifica uma data até a qual a Conta' )
aAdd( aHlpPor, 'estará bloqueada. Se não for' )
aAdd( aHlpPor, 'especificada, será assumido que a Conta' )
aAdd( aHlpPor, 'estará bloqueada para qualquer data.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_DTBLFI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'O Sistema gera automaticamente um dígito' )
aAdd( aHlpPor, 'de controle para a Conta cadastrada' )
aAdd( aHlpPor, 'utilizando o algoritmo "módulo 11". Este' )
aAdd( aHlpPor, 'dígito poderá ser utilizado na Digitação' )
aAdd( aHlpPor, 'dos Lançamentos Contábeis, para a' )
aAdd( aHlpPor, 'certificação de que a conta correta foi' )
aAdd( aHlpPor, 'lançada.' )
aAdd( aHlpPor, 'Para utilizar o Dígito de Controle no' )
aAdd( aHlpPor, 'Lançamento Contábil, coloque em uso os' )
aAdd( aHlpPor, 'campos: CT2_DCD (Dígito de Controle' )
aAdd( aHlpPor, 'Débito) e CT2_DCC (Dígito de Controle' )
aAdd( aHlpPor, 'Crédito) no arquivo de Lançamento' )
aAdd( aHlpPor, 'Contábil.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_DC    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Utilizado para indicar o número de digi' )
aAdd( aHlpPor, 'tos do Centro de Custo Contábil. Por' )
aAdd( aHlpPor, 'ex:Conta: 111010011000' )
aAdd( aHlpPor, 'CT1_NCUSTO = 4' )
aAdd( aHlpPor, 'Conclui-se que o C.Custo é: 1000' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_NCUSTO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do C.Custo contábil. O Sistema' )
aAdd( aHlpPor, 'gera automaticamente a partir da infor-' )
aAdd( aHlpPor, 'mação do número de digitos do C.Custo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_CC    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Especifica o critério de conversão a ser' )
aAdd( aHlpPor, 'utilizado na conversão dos valores' )
aAdd( aHlpPor, 'lançados no Lançamento Contábil. Este' )
aAdd( aHlpPor, 'critério será utilizado para lançamentos' )
aAdd( aHlpPor, 'a débito na Moeda 03. Os critérios' )
aAdd( aHlpPor, 'poderão ser:' )
aAdd( aHlpPor, '1;9 - Taxa Diária: o sistema efetua a' )
aAdd( aHlpPor, 'conversão dos valores pela taxa diária' )
aAdd( aHlpPor, '(informada no Cadastro de Câmbio)' )
aAdd( aHlpPor, '2;8 - Taxa Média: o sistema efetua a' )
aAdd( aHlpPor, 'conversão dos valores utilizando a taxa' )
aAdd( aHlpPor, 'da média do mês (o cálculo da média' )
aAdd( aHlpPor, 'mensal é efetuado a partir do Cadastro' )
aAdd( aHlpPor, 'de Câmbio).' )
aAdd( aHlpPor, '3;7 - Taxa Mensal: o sistema efetua a' )
aAdd( aHlpPor, 'do último dia do mês (informada no' )
aAdd( aHlpPor, 'Cadastro de Câmbio).' )
aAdd( aHlpPor, '4 - Informada: informado no lançamento -' )
aAdd( aHlpPor, 'o valor da conversão é informada na hora' )
aAdd( aHlpPor, 'do lançamento.' )
aAdd( aHlpPor, '5 - Não tem conversao: não existe' )
aAdd( aHlpPor, 'conversão para essa moeda.' )
aAdd( aHlpPor, '6 - Fixo: terá sempre o mesmo valor' )
aAdd( aHlpPor, 'estipulado.' )
aAdd( aHlpPor, 'A - Não Ajusta' )
aAdd( aHlpPor, 'Obs: No caso do critério de conversão a' )
aAdd( aHlpPor, 'débito ser diferente do crédito, não é' )
aAdd( aHlpPor, 'aconselhável que se façam lançamentos' )
aAdd( aHlpPor, 'contábeis de partida dobrada. Nesta' )
aAdd( aHlpPor, 'situação crie duas linhas de lançamentos' )
aAdd( aHlpPor, 'contábeis (Déb. / Créd.)' )
aAdd( aHlpPor, 'Exemplo:' )
aAdd( aHlpPor, 'Conta => 11101' )
aAdd( aHlpPor, 'Crit. Déb. => 1 (Diário)' )
aAdd( aHlpPor, 'Conta => 21101' )
aAdd( aHlpPor, 'Crit. Créd. => 2 (Mensal)' )
aAdd( aHlpPor, 'No lançamento contábil partida dobrada,' )
aAdd( aHlpPor, 'o sistema considerará o critério da' )
aAdd( aHlpPor, 'última conta digitada. Caso não seja' )
aAdd( aHlpPor, 'conveniente esse procedimento, crie duas' )
aAdd( aHlpPor, 'linhas de lançamento contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'linhas de lançamento contábil.' )
aAdd( aHlpEng, 'Determine the conversion criterion to be' )
aAdd( aHlpEng, 'used while converting the entered values' )
aAdd( aHlpEng, 'in the Accounting Entry. This criterion' )
aAdd( aHlpEng, 'will be used for debit entries in' )
aAdd( aHlpEng, 'Currency 02. Criteria could be:' )
aAdd( aHlpEng, '1;9- Daily Rate: the system executes the' )
aAdd( aHlpEng, 'value conversion using the daily rate' )
aAdd( aHlpEng, '(informed in the Exchange File)' )
aAdd( aHlpEng, '2;8 - Average Rate: the system executes' )
aAdd( aHlpEng, 'the value conversion using the monthly' )
aAdd( aHlpEng, 'average rate (the monthly average' )
aAdd( aHlpEng, 'calculation is executed based on the' )
aAdd( aHlpEng, 'Exchange File).' )
aAdd( aHlpEng, '3;7- Monthly Rate: the system executes' )
aAdd( aHlpEng, 'the value conversion using the last day' )
aAdd( aHlpEng, 'monthly rate (informed in the Exchange' )
aAdd( aHlpEng, 'File).' )
aAdd( aHlpEng, '4 - Informed: informed in the entry -' )
aAdd( aHlpEng, 'the conversion value is informed at the' )
aAdd( aHlpEng, 'time you register the entry.' )
aAdd( aHlpEng, '5 - There is no conversion: there is' )
aAdd( aHlpEng, 'no conversion for this currency.' )
aAdd( aHlpEng, '6 - Fixed: it will always hold the same' )
aAdd( aHlpEng, 'specific value.' )
aAdd( aHlpEng, 'A - Not Adjust' )
aAdd( aHlpEng, 'Note: In case the debit conversion' )
aAdd( aHlpEng, 'criterion is different from the credit' )
aAdd( aHlpEng, 'one, accounting double entries are not' )
aAdd( aHlpEng, 'advised to be executed. Create two' )
aAdd( aHlpEng, 'accounting entry rows (Deb. / Cred.)' )
aAdd( aHlpEng, 'Example:' )
aAdd( aHlpEng, 'Account => 11101' )
aAdd( aHlpEng, 'Deb.Crit. => 1 (Daily)' )
aAdd( aHlpEng, 'Account => 21101' )
aAdd( aHlpEng, 'Cred.Crit. => 2 (Monthly)' )
aAdd( aHlpEng, 'In the accounting double entry, the' )
aAdd( aHlpEng, 'system will consider the last entered' )
aAdd( aHlpEng, 'account criterion. If this procedure' )
aAdd( aHlpEng, 'is not convenient, create two' )
aAdd( aHlpEng, 'accounting entry rows.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Especifica el criterio de conversion que' )
aAdd( aHlpSpa, 'se utilizara en la conversion de los 	' )
aAdd( aHlpSpa, 'valores registrados en el Asiento' )
aAdd( aHlpSpa, 'Contable. 								' )
aAdd( aHlpSpa, 'Este criterio se utilizara para asientos' )
aAdd( aHlpSpa, 'credito en la Moneda 02. los criterios' )
aAdd( aHlpSpa, 'podran ser:							' )
aAdd( aHlpSpa, '1;9 - Tasa Diaria: el sistema efectua la' )
aAdd( aHlpSpa, 'conversion de los valores por la tasa' )
aAdd( aHlpSpa, 'diaria (informada en el Archivo de' )
aAdd( aHlpSpa, 'Cambio)' )
aAdd( aHlpSpa, '2;8 - Tasa Promedio: el sistema efectua' )
aAdd( aHlpSpa, 'la conversion de los valores utilizando' )
aAdd( aHlpSpa, 'la tasa del promedio del mes (el calculo' )
aAdd( aHlpSpa, 'del promedio mensual se efectua a partir' )
aAdd( aHlpSpa, 'del Archivo de Cambio).' )
aAdd( aHlpSpa, '3;7- Tasa Mensual: el sistema efectua la' )
aAdd( aHlpSpa, 'conversion de los valores utilizando la' )
aAdd( aHlpSpa, 'tasa del ultimo dia del mes (informada' )
aAdd( aHlpSpa, 'en el Archivo de Cambio).' )
aAdd( aHlpSpa, '4 - Informada: informado en el asiento -' )
aAdd( aHlpSpa, 'el valor de la conversion se informa en' )
aAdd( aHlpSpa, 'el momento del asiento.' )
aAdd( aHlpSpa, '5 - No hay conversion: no existe' )
aAdd( aHlpSpa, 'conversion para esta moneda.' )
aAdd( aHlpSpa, '6 - Fijo: tendra siempre el mismo valor' )
aAdd( aHlpSpa, 'estipulado.							' )
aAdd( aHlpSpa, 'A - No Ajust							' )
aAdd( aHlpSpa, 'Obs.: Si el criterio de conversion a' )
aAdd( aHlpSpa, 'debito difiere del de credito, no se' )
aAdd( aHlpSpa, 'recomienda que se hagan asientos' )
aAdd( aHlpSpa, 'contables de partida doble. En este caso' )
aAdd( aHlpSpa, 'cree dos lineas de asientos contables 	' )
aAdd( aHlpSpa, '(Debito/Credito)' )
aAdd( aHlpSpa, 'Ejemplo:' )
aAdd( aHlpSpa, 'Cuenta => 11101' )
aAdd( aHlpSpa, 'Crit. Deb. => 1 (Diario)' )
aAdd( aHlpSpa, 'Cuenta => 21101' )
aAdd( aHlpSpa, 'Crit. Cred. => 2 (Mensual)' )
aAdd( aHlpSpa, 'En el asiento contable de partida doble,' )
aAdd( aHlpSpa, 'considerara el criterio de la ultima cu' )
aAdd( aHlpSpa, 'digitada. Si este procedimiento no es co' )
aAdd( aHlpSpa, 'cree dos lineas de asiento contable.' )

PutHelp( "PCT1_CVD02 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Especifica o critério de conversão a ser' )
aAdd( aHlpPor, 'utilizado na conversão dos valores' )
aAdd( aHlpPor, 'lançados no Lançamento Contábil. Este' )
aAdd( aHlpPor, 'critério será utilizado para lançamentos' )
aAdd( aHlpPor, 'a débito na Moeda 03. Os critérios' )
aAdd( aHlpPor, 'poderão ser:' )
aAdd( aHlpPor, '1;9 - Taxa Diária: o sistema efetua a' )
aAdd( aHlpPor, 'conversão dos valores pela taxa diária' )
aAdd( aHlpPor, '(informada no Cadastro de Câmbio)' )
aAdd( aHlpPor, '2;8 - Taxa Média: o sistema efetua a' )
aAdd( aHlpPor, 'conversão dos valores utilizando a taxa' )
aAdd( aHlpPor, 'da média do mês (o cálculo da média' )
aAdd( aHlpPor, 'mensal é efetuado a partir do Cadastro' )
aAdd( aHlpPor, 'de Câmbio).' )
aAdd( aHlpPor, '3;7 - Taxa Mensal: o sistema efetua a' )
aAdd( aHlpPor, 'do último dia do mês (informada no' )
aAdd( aHlpPor, 'Cadastro de Câmbio).' )
aAdd( aHlpPor, '4 - Informada: informado no lançamento -' )
aAdd( aHlpPor, 'o valor da conversão é informada na hora' )
aAdd( aHlpPor, 'do lançamento.' )
aAdd( aHlpPor, '5 - Não tem conversao: não existe' )
aAdd( aHlpPor, 'conversão para essa moeda.' )
aAdd( aHlpPor, '6 - Fixo: terá sempre o mesmo valor' )
aAdd( aHlpPor, 'estipulado.' )
aAdd( aHlpPor, 'A - Não Ajusta' )
aAdd( aHlpPor, 'Obs: No caso do critério de conversão a' )
aAdd( aHlpPor, 'débito ser diferente do crédito, não é' )
aAdd( aHlpPor, 'aconselhável que se façam lançamentos' )
aAdd( aHlpPor, 'contábeis de partida dobrada. Nesta' )
aAdd( aHlpPor, 'situação crie duas linhas de lançamentos' )
aAdd( aHlpPor, 'contábeis (Déb. / Créd.)' )
aAdd( aHlpPor, 'Exemplo:' )
aAdd( aHlpPor, 'Conta => 11101' )
aAdd( aHlpPor, 'Crit. Déb. => 1 (Diário)' )
aAdd( aHlpPor, 'Conta => 21101' )
aAdd( aHlpPor, 'Crit. Créd. => 2 (Mensal)' )
aAdd( aHlpPor, 'No lançamento contábil partida dobrada,' )
aAdd( aHlpPor, 'o sistema considerará o critério da' )
aAdd( aHlpPor, 'última conta digitada. Caso não seja' )
aAdd( aHlpPor, 'conveniente esse procedimento, crie duas' )
aAdd( aHlpPor, 'linhas de lançamento contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'linhas de lançamento contábil.' )
aAdd( aHlpEng, 'Determine the conversion criterion to be' )
aAdd( aHlpEng, 'used while converting the entered values' )
aAdd( aHlpEng, 'in the Accounting Entry. This criterion' )
aAdd( aHlpEng, 'will be used for debit entries in' )
aAdd( aHlpEng, 'Currency 02. Criteria could be:' )
aAdd( aHlpEng, '1;9- Daily Rate: the system executes the' )
aAdd( aHlpEng, 'value conversion using the daily rate' )
aAdd( aHlpEng, '(informed in the Exchange File)' )
aAdd( aHlpEng, '2;8 - Average Rate: the system executes' )
aAdd( aHlpEng, 'the value conversion using the monthly' )
aAdd( aHlpEng, 'average rate (the monthly average' )
aAdd( aHlpEng, 'calculation is executed based on the' )
aAdd( aHlpEng, 'Exchange File).' )
aAdd( aHlpEng, '3;7- Monthly Rate: the system executes' )
aAdd( aHlpEng, 'the value conversion using the last day' )
aAdd( aHlpEng, 'monthly rate (informed in the Exchange' )
aAdd( aHlpEng, 'File).' )
aAdd( aHlpEng, '4 - Informed: informed in the entry -' )
aAdd( aHlpEng, 'the conversion value is informed at the' )
aAdd( aHlpEng, 'time you register the entry.' )
aAdd( aHlpEng, '5 - There is no conversion: there is' )
aAdd( aHlpEng, 'no conversion for this currency.' )
aAdd( aHlpEng, '6 - Fixed: it will always hold the same' )
aAdd( aHlpEng, 'specific value.' )
aAdd( aHlpEng, 'A - Not Adjust' )
aAdd( aHlpEng, 'Note: In case the debit conversion' )
aAdd( aHlpEng, 'criterion is different from the credit' )
aAdd( aHlpEng, 'one, accounting double entries are not' )
aAdd( aHlpEng, 'advised to be executed. Create two' )
aAdd( aHlpEng, 'accounting entry rows (Deb. / Cred.)' )
aAdd( aHlpEng, 'Example:' )
aAdd( aHlpEng, 'Account => 11101' )
aAdd( aHlpEng, 'Deb.Crit. => 1 (Daily)' )
aAdd( aHlpEng, 'Account => 21101' )
aAdd( aHlpEng, 'Cred.Crit. => 2 (Monthly)' )
aAdd( aHlpEng, 'In the accounting double entry, the' )
aAdd( aHlpEng, 'system will consider the last entered' )
aAdd( aHlpEng, 'account criterion. If this procedure' )
aAdd( aHlpEng, 'is not convenient, create two' )
aAdd( aHlpEng, 'accounting entry rows.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Especifica el criterio de conversion que' )
aAdd( aHlpSpa, 'se utilizara en la conversion de los 	' )
aAdd( aHlpSpa, 'valores registrados en el Asiento' )
aAdd( aHlpSpa, 'Contable. 								' )
aAdd( aHlpSpa, 'Este criterio se utilizara para asientos' )
aAdd( aHlpSpa, 'credito en la Moneda 02. los criterios' )
aAdd( aHlpSpa, 'podran ser:							' )
aAdd( aHlpSpa, '1;9 - Tasa Diaria: el sistema efectua la' )
aAdd( aHlpSpa, 'conversion de los valores por la tasa' )
aAdd( aHlpSpa, 'diaria (informada en el Archivo de' )
aAdd( aHlpSpa, 'Cambio)' )
aAdd( aHlpSpa, '2;8 - Tasa Promedio: el sistema efectua' )
aAdd( aHlpSpa, 'la conversion de los valores utilizando' )
aAdd( aHlpSpa, 'la tasa del promedio del mes (el calculo' )
aAdd( aHlpSpa, 'del promedio mensual se efectua a partir' )
aAdd( aHlpSpa, 'del Archivo de Cambio).' )
aAdd( aHlpSpa, '3;7- Tasa Mensual: el sistema efectua la' )
aAdd( aHlpSpa, 'conversion de los valores utilizando la' )
aAdd( aHlpSpa, 'tasa del ultimo dia del mes (informada' )
aAdd( aHlpSpa, 'en el Archivo de Cambio).' )
aAdd( aHlpSpa, '4 - Informada: informado en el asiento -' )
aAdd( aHlpSpa, 'el valor de la conversion se informa en' )
aAdd( aHlpSpa, 'el momento del asiento.' )
aAdd( aHlpSpa, '5 - No hay conversion: no existe' )
aAdd( aHlpSpa, 'conversion para esta moneda.' )
aAdd( aHlpSpa, '6 - Fijo: tendra siempre el mismo valor' )
aAdd( aHlpSpa, 'estipulado.							' )
aAdd( aHlpSpa, 'A - No Ajust							' )
aAdd( aHlpSpa, 'Obs.: Si el criterio de conversion a' )
aAdd( aHlpSpa, 'debito difiere del de credito, no se' )
aAdd( aHlpSpa, 'recomienda que se hagan asientos' )
aAdd( aHlpSpa, 'contables de partida doble. En este caso' )
aAdd( aHlpSpa, 'cree dos lineas de asientos contables 	' )
aAdd( aHlpSpa, '(Debito/Credito)' )
aAdd( aHlpSpa, 'Ejemplo:' )
aAdd( aHlpSpa, 'Cuenta => 11101' )
aAdd( aHlpSpa, 'Crit. Deb. => 1 (Diario)' )
aAdd( aHlpSpa, 'Cuenta => 21101' )
aAdd( aHlpSpa, 'Crit. Cred. => 2 (Mensual)' )
aAdd( aHlpSpa, 'En el asiento contable de partida doble,' )
aAdd( aHlpSpa, 'considerara el criterio de la ultima cu' )
aAdd( aHlpSpa, 'digitada. Si este procedimiento no es co' )
aAdd( aHlpSpa, 'cree dos lineas de asiento contable.' )

PutHelp( "PCT1_CVD03 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Especifica o critério de conversão a ser' )
aAdd( aHlpPor, 'utilizado na conversão dos valores' )
aAdd( aHlpPor, 'lançados no Lançamento Contábil. Este' )
aAdd( aHlpPor, 'critério será utilizado para lançamentos' )
aAdd( aHlpPor, 'a débito na Moeda 03. Os critérios' )
aAdd( aHlpPor, 'poderão ser:' )
aAdd( aHlpPor, '1;9 - Taxa Diária: o sistema efetua a' )
aAdd( aHlpPor, 'conversão dos valores pela taxa diária' )
aAdd( aHlpPor, '(informada no Cadastro de Câmbio)' )
aAdd( aHlpPor, '2;8 - Taxa Média: o sistema efetua a' )
aAdd( aHlpPor, 'conversão dos valores utilizando a taxa' )
aAdd( aHlpPor, 'da média do mês (o cálculo da média' )
aAdd( aHlpPor, 'mensal é efetuado a partir do Cadastro' )
aAdd( aHlpPor, 'de Câmbio).' )
aAdd( aHlpPor, '3;7 - Taxa Mensal: o sistema efetua a' )
aAdd( aHlpPor, 'do último dia do mês (informada no' )
aAdd( aHlpPor, 'Cadastro de Câmbio).' )
aAdd( aHlpPor, '4 - Informada: informado no lançamento -' )
aAdd( aHlpPor, 'o valor da conversão é informada na hora' )
aAdd( aHlpPor, 'do lançamento.' )
aAdd( aHlpPor, '5 - Não tem conversao: não existe' )
aAdd( aHlpPor, 'conversão para essa moeda.' )
aAdd( aHlpPor, '6 - Fixo: terá sempre o mesmo valor' )
aAdd( aHlpPor, 'estipulado.' )
aAdd( aHlpPor, 'A - Não Ajusta' )
aAdd( aHlpPor, 'Obs: No caso do critério de conversão a' )
aAdd( aHlpPor, 'débito ser diferente do crédito, não é' )
aAdd( aHlpPor, 'aconselhável que se façam lançamentos' )
aAdd( aHlpPor, 'contábeis de partida dobrada. Nesta' )
aAdd( aHlpPor, 'situação crie duas linhas de lançamentos' )
aAdd( aHlpPor, 'contábeis (Déb. / Créd.)' )
aAdd( aHlpPor, 'Exemplo:' )
aAdd( aHlpPor, 'Conta => 11101' )
aAdd( aHlpPor, 'Crit. Déb. => 1 (Diário)' )
aAdd( aHlpPor, 'Conta => 21101' )
aAdd( aHlpPor, 'Crit. Créd. => 2 (Mensal)' )
aAdd( aHlpPor, 'No lançamento contábil partida dobrada,' )
aAdd( aHlpPor, 'o sistema considerará o critério da' )
aAdd( aHlpPor, 'última conta digitada. Caso não seja' )
aAdd( aHlpPor, 'conveniente esse procedimento, crie duas' )
aAdd( aHlpPor, 'linhas de lançamento contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'linhas de lançamento contábil.' )
aAdd( aHlpEng, 'Determine the conversion criterion to be' )
aAdd( aHlpEng, 'used while converting the entered values' )
aAdd( aHlpEng, 'in the Accounting Entry. This criterion' )
aAdd( aHlpEng, 'will be used for debit entries in' )
aAdd( aHlpEng, 'Currency 02. Criteria could be:' )
aAdd( aHlpEng, '1;9- Daily Rate: the system executes the' )
aAdd( aHlpEng, 'value conversion using the daily rate' )
aAdd( aHlpEng, '(informed in the Exchange File)' )
aAdd( aHlpEng, '2;8 - Average Rate: the system executes' )
aAdd( aHlpEng, 'the value conversion using the monthly' )
aAdd( aHlpEng, 'average rate (the monthly average' )
aAdd( aHlpEng, 'calculation is executed based on the' )
aAdd( aHlpEng, 'Exchange File).' )
aAdd( aHlpEng, '3;7- Monthly Rate: the system executes' )
aAdd( aHlpEng, 'the value conversion using the last day' )
aAdd( aHlpEng, 'monthly rate (informed in the Exchange' )
aAdd( aHlpEng, 'File).' )
aAdd( aHlpEng, '4 - Informed: informed in the entry -' )
aAdd( aHlpEng, 'the conversion value is informed at the' )
aAdd( aHlpEng, 'time you register the entry.' )
aAdd( aHlpEng, '5 - There is no conversion: there is' )
aAdd( aHlpEng, 'no conversion for this currency.' )
aAdd( aHlpEng, '6 - Fixed: it will always hold the same' )
aAdd( aHlpEng, 'specific value.' )
aAdd( aHlpEng, 'A - Not Adjust' )
aAdd( aHlpEng, 'Note: In case the debit conversion' )
aAdd( aHlpEng, 'criterion is different from the credit' )
aAdd( aHlpEng, 'one, accounting double entries are not' )
aAdd( aHlpEng, 'advised to be executed. Create two' )
aAdd( aHlpEng, 'accounting entry rows (Deb. / Cred.)' )
aAdd( aHlpEng, 'Example:' )
aAdd( aHlpEng, 'Account => 11101' )
aAdd( aHlpEng, 'Deb.Crit. => 1 (Daily)' )
aAdd( aHlpEng, 'Account => 21101' )
aAdd( aHlpEng, 'Cred.Crit. => 2 (Monthly)' )
aAdd( aHlpEng, 'In the accounting double entry, the' )
aAdd( aHlpEng, 'system will consider the last entered' )
aAdd( aHlpEng, 'account criterion. If this procedure' )
aAdd( aHlpEng, 'is not convenient, create two' )
aAdd( aHlpEng, 'accounting entry rows.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Especifica el criterio de conversion que' )
aAdd( aHlpSpa, 'se utilizara en la conversion de los 	' )
aAdd( aHlpSpa, 'valores registrados en el Asiento' )
aAdd( aHlpSpa, 'Contable. 								' )
aAdd( aHlpSpa, 'Este criterio se utilizara para asientos' )
aAdd( aHlpSpa, 'credito en la Moneda 02. los criterios' )
aAdd( aHlpSpa, 'podran ser:							' )
aAdd( aHlpSpa, '1;9 - Tasa Diaria: el sistema efectua la' )
aAdd( aHlpSpa, 'conversion de los valores por la tasa' )
aAdd( aHlpSpa, 'diaria (informada en el Archivo de' )
aAdd( aHlpSpa, 'Cambio)' )
aAdd( aHlpSpa, '2;8 - Tasa Promedio: el sistema efectua' )
aAdd( aHlpSpa, 'la conversion de los valores utilizando' )
aAdd( aHlpSpa, 'la tasa del promedio del mes (el calculo' )
aAdd( aHlpSpa, 'del promedio mensual se efectua a partir' )
aAdd( aHlpSpa, 'del Archivo de Cambio).' )
aAdd( aHlpSpa, '3;7- Tasa Mensual: el sistema efectua la' )
aAdd( aHlpSpa, 'conversion de los valores utilizando la' )
aAdd( aHlpSpa, 'tasa del ultimo dia del mes (informada' )
aAdd( aHlpSpa, 'en el Archivo de Cambio).' )
aAdd( aHlpSpa, '4 - Informada: informado en el asiento -' )
aAdd( aHlpSpa, 'el valor de la conversion se informa en' )
aAdd( aHlpSpa, 'el momento del asiento.' )
aAdd( aHlpSpa, '5 - No hay conversion: no existe' )
aAdd( aHlpSpa, 'conversion para esta moneda.' )
aAdd( aHlpSpa, '6 - Fijo: tendra siempre el mismo valor' )
aAdd( aHlpSpa, 'estipulado.							' )
aAdd( aHlpSpa, 'A - No Ajust							' )
aAdd( aHlpSpa, 'Obs.: Si el criterio de conversion a' )
aAdd( aHlpSpa, 'debito difiere del de credito, no se' )
aAdd( aHlpSpa, 'recomienda que se hagan asientos' )
aAdd( aHlpSpa, 'contables de partida doble. En este caso' )
aAdd( aHlpSpa, 'cree dos lineas de asientos contables 	' )
aAdd( aHlpSpa, '(Debito/Credito)' )
aAdd( aHlpSpa, 'Ejemplo:' )
aAdd( aHlpSpa, 'Cuenta => 11101' )
aAdd( aHlpSpa, 'Crit. Deb. => 1 (Diario)' )
aAdd( aHlpSpa, 'Cuenta => 21101' )
aAdd( aHlpSpa, 'Crit. Cred. => 2 (Mensual)' )
aAdd( aHlpSpa, 'En el asiento contable de partida doble,' )
aAdd( aHlpSpa, 'considerara el criterio de la ultima cu' )
aAdd( aHlpSpa, 'digitada. Si este procedimiento no es co' )
aAdd( aHlpSpa, 'cree dos lineas de asiento contable.' )

PutHelp( "PCT1_CVD04 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Especifica o critério de conversão a ser' )
aAdd( aHlpPor, 'utilizado na conversão dos valores' )
aAdd( aHlpPor, 'lançados no Lançamento Contábil. Este' )
aAdd( aHlpPor, 'critério será utilizado para lançamentos' )
aAdd( aHlpPor, 'a débito na Moeda 03. Os critérios' )
aAdd( aHlpPor, 'poderão ser:' )
aAdd( aHlpPor, '1;9 - Taxa Diária: o sistema efetua a' )
aAdd( aHlpPor, 'conversão dos valores pela taxa diária' )
aAdd( aHlpPor, '(informada no Cadastro de Câmbio)' )
aAdd( aHlpPor, '2;8 - Taxa Média: o sistema efetua a' )
aAdd( aHlpPor, 'conversão dos valores utilizando a taxa' )
aAdd( aHlpPor, 'da média do mês (o cálculo da média' )
aAdd( aHlpPor, 'mensal é efetuado a partir do Cadastro' )
aAdd( aHlpPor, 'de Câmbio).' )
aAdd( aHlpPor, '3;7 - Taxa Mensal: o sistema efetua a' )
aAdd( aHlpPor, 'do último dia do mês (informada no' )
aAdd( aHlpPor, 'Cadastro de Câmbio).' )
aAdd( aHlpPor, '4 - Informada: informado no lançamento -' )
aAdd( aHlpPor, 'o valor da conversão é informada na hora' )
aAdd( aHlpPor, 'do lançamento.' )
aAdd( aHlpPor, '5 - Não tem conversao: não existe' )
aAdd( aHlpPor, 'conversão para essa moeda.' )
aAdd( aHlpPor, '6 - Fixo: terá sempre o mesmo valor' )
aAdd( aHlpPor, 'estipulado.' )
aAdd( aHlpPor, 'A - Não Ajusta' )
aAdd( aHlpPor, 'Obs: No caso do critério de conversão a' )
aAdd( aHlpPor, 'débito ser diferente do crédito, não é' )
aAdd( aHlpPor, 'aconselhável que se façam lançamentos' )
aAdd( aHlpPor, 'contábeis de partida dobrada. Nesta' )
aAdd( aHlpPor, 'situação crie duas linhas de lançamentos' )
aAdd( aHlpPor, 'contábeis (Déb. / Créd.)' )
aAdd( aHlpPor, 'Exemplo:' )
aAdd( aHlpPor, 'Conta => 11101' )
aAdd( aHlpPor, 'Crit. Déb. => 1 (Diário)' )
aAdd( aHlpPor, 'Conta => 21101' )
aAdd( aHlpPor, 'Crit. Créd. => 2 (Mensal)' )
aAdd( aHlpPor, 'No lançamento contábil partida dobrada,' )
aAdd( aHlpPor, 'o sistema considerará o critério da' )
aAdd( aHlpPor, 'última conta digitada. Caso não seja' )
aAdd( aHlpPor, 'conveniente esse procedimento, crie duas' )
aAdd( aHlpPor, 'linhas de lançamento contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'linhas de lançamento contábil.' )
aAdd( aHlpEng, 'Determine the conversion criterion to be' )
aAdd( aHlpEng, 'used while converting the entered values' )
aAdd( aHlpEng, 'in the Accounting Entry. This criterion' )
aAdd( aHlpEng, 'will be used for debit entries in' )
aAdd( aHlpEng, 'Currency 02. Criteria could be:' )
aAdd( aHlpEng, '1;9- Daily Rate: the system executes the' )
aAdd( aHlpEng, 'value conversion using the daily rate' )
aAdd( aHlpEng, '(informed in the Exchange File)' )
aAdd( aHlpEng, '2;8 - Average Rate: the system executes' )
aAdd( aHlpEng, 'the value conversion using the monthly' )
aAdd( aHlpEng, 'average rate (the monthly average' )
aAdd( aHlpEng, 'calculation is executed based on the' )
aAdd( aHlpEng, 'Exchange File).' )
aAdd( aHlpEng, '3;7- Monthly Rate: the system executes' )
aAdd( aHlpEng, 'the value conversion using the last day' )
aAdd( aHlpEng, 'monthly rate (informed in the Exchange' )
aAdd( aHlpEng, 'File).' )
aAdd( aHlpEng, '4 - Informed: informed in the entry -' )
aAdd( aHlpEng, 'the conversion value is informed at the' )
aAdd( aHlpEng, 'time you register the entry.' )
aAdd( aHlpEng, '5 - There is no conversion: there is' )
aAdd( aHlpEng, 'no conversion for this currency.' )
aAdd( aHlpEng, '6 - Fixed: it will always hold the same' )
aAdd( aHlpEng, 'specific value.' )
aAdd( aHlpEng, 'A - Not Adjust' )
aAdd( aHlpEng, 'Note: In case the debit conversion' )
aAdd( aHlpEng, 'criterion is different from the credit' )
aAdd( aHlpEng, 'one, accounting double entries are not' )
aAdd( aHlpEng, 'advised to be executed. Create two' )
aAdd( aHlpEng, 'accounting entry rows (Deb. / Cred.)' )
aAdd( aHlpEng, 'Example:' )
aAdd( aHlpEng, 'Account => 11101' )
aAdd( aHlpEng, 'Deb.Crit. => 1 (Daily)' )
aAdd( aHlpEng, 'Account => 21101' )
aAdd( aHlpEng, 'Cred.Crit. => 2 (Monthly)' )
aAdd( aHlpEng, 'In the accounting double entry, the' )
aAdd( aHlpEng, 'system will consider the last entered' )
aAdd( aHlpEng, 'account criterion. If this procedure' )
aAdd( aHlpEng, 'is not convenient, create two' )
aAdd( aHlpEng, 'accounting entry rows.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Especifica el criterio de conversion que' )
aAdd( aHlpSpa, 'se utilizara en la conversion de los 	' )
aAdd( aHlpSpa, 'valores registrados en el Asiento' )
aAdd( aHlpSpa, 'Contable. 								' )
aAdd( aHlpSpa, 'Este criterio se utilizara para asientos' )
aAdd( aHlpSpa, 'credito en la Moneda 02. los criterios' )
aAdd( aHlpSpa, 'podran ser:							' )
aAdd( aHlpSpa, '1;9 - Tasa Diaria: el sistema efectua la' )
aAdd( aHlpSpa, 'conversion de los valores por la tasa' )
aAdd( aHlpSpa, 'diaria (informada en el Archivo de' )
aAdd( aHlpSpa, 'Cambio)' )
aAdd( aHlpSpa, '2;8 - Tasa Promedio: el sistema efectua' )
aAdd( aHlpSpa, 'la conversion de los valores utilizando' )
aAdd( aHlpSpa, 'la tasa del promedio del mes (el calculo' )
aAdd( aHlpSpa, 'del promedio mensual se efectua a partir' )
aAdd( aHlpSpa, 'del Archivo de Cambio).' )
aAdd( aHlpSpa, '3;7- Tasa Mensual: el sistema efectua la' )
aAdd( aHlpSpa, 'conversion de los valores utilizando la' )
aAdd( aHlpSpa, 'tasa del ultimo dia del mes (informada' )
aAdd( aHlpSpa, 'en el Archivo de Cambio).' )
aAdd( aHlpSpa, '4 - Informada: informado en el asiento -' )
aAdd( aHlpSpa, 'el valor de la conversion se informa en' )
aAdd( aHlpSpa, 'el momento del asiento.' )
aAdd( aHlpSpa, '5 - No hay conversion: no existe' )
aAdd( aHlpSpa, 'conversion para esta moneda.' )
aAdd( aHlpSpa, '6 - Fijo: tendra siempre el mismo valor' )
aAdd( aHlpSpa, 'estipulado.							' )
aAdd( aHlpSpa, 'A - No Ajust							' )
aAdd( aHlpSpa, 'Obs.: Si el criterio de conversion a' )
aAdd( aHlpSpa, 'debito difiere del de credito, no se' )
aAdd( aHlpSpa, 'recomienda que se hagan asientos' )
aAdd( aHlpSpa, 'contables de partida doble. En este caso' )
aAdd( aHlpSpa, 'cree dos lineas de asientos contables 	' )
aAdd( aHlpSpa, '(Debito/Credito)' )
aAdd( aHlpSpa, 'Ejemplo:' )
aAdd( aHlpSpa, 'Cuenta => 11101' )
aAdd( aHlpSpa, 'Crit. Deb. => 1 (Diario)' )
aAdd( aHlpSpa, 'Cuenta => 21101' )
aAdd( aHlpSpa, 'Crit. Cred. => 2 (Mensual)' )
aAdd( aHlpSpa, 'En el asiento contable de partida doble,' )
aAdd( aHlpSpa, 'considerara el criterio de la ultima cu' )
aAdd( aHlpSpa, 'digitada. Si este procedimiento no es co' )
aAdd( aHlpSpa, 'cree dos lineas de asiento contable.' )

PutHelp( "PCT1_CVD05 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Especifica o critério de conversão a ser' )
aAdd( aHlpPor, 'utilizado na conversão dos valores' )
aAdd( aHlpPor, 'lançados no Lançamento Contábil. Este' )
aAdd( aHlpPor, 'critério será utilizado para lançamentos' )
aAdd( aHlpPor, 'a débito na Moeda 03. Os critérios' )
aAdd( aHlpPor, 'poderão ser:' )
aAdd( aHlpPor, '1;9 - Taxa Diária: o sistema efetua a' )
aAdd( aHlpPor, 'conversão dos valores pela taxa diária' )
aAdd( aHlpPor, '(informada no Cadastro de Câmbio)' )
aAdd( aHlpPor, '2;8 - Taxa Média: o sistema efetua a' )
aAdd( aHlpPor, 'conversão dos valores utilizando a taxa' )
aAdd( aHlpPor, 'da média do mês (o cálculo da média' )
aAdd( aHlpPor, 'mensal é efetuado a partir do Cadastro' )
aAdd( aHlpPor, 'de Câmbio).' )
aAdd( aHlpPor, '3;7 - Taxa Mensal: o sistema efetua a' )
aAdd( aHlpPor, 'do último dia do mês (informada no' )
aAdd( aHlpPor, 'Cadastro de Câmbio).' )
aAdd( aHlpPor, '4 - Informada: informado no lançamento -' )
aAdd( aHlpPor, 'o valor da conversão é informada na hora' )
aAdd( aHlpPor, 'do lançamento.' )
aAdd( aHlpPor, '5 - Não tem conversao: não existe' )
aAdd( aHlpPor, 'conversão para essa moeda.' )
aAdd( aHlpPor, '6 - Fixo: terá sempre o mesmo valor' )
aAdd( aHlpPor, 'estipulado.' )
aAdd( aHlpPor, 'A - Não Ajusta' )
aAdd( aHlpPor, 'Obs: No caso do critério de conversão a' )
aAdd( aHlpPor, 'débito ser diferente do crédito, não é' )
aAdd( aHlpPor, 'aconselhável que se façam lançamentos' )
aAdd( aHlpPor, 'contábeis de partida dobrada. Nesta' )
aAdd( aHlpPor, 'situação crie duas linhas de lançamentos' )
aAdd( aHlpPor, 'contábeis (Déb. / Créd.)' )
aAdd( aHlpPor, 'Exemplo:' )
aAdd( aHlpPor, 'Conta => 11101' )
aAdd( aHlpPor, 'Crit. Déb. => 1 (Diário)' )
aAdd( aHlpPor, 'Conta => 21101' )
aAdd( aHlpPor, 'Crit. Créd. => 2 (Mensal)' )
aAdd( aHlpPor, 'No lançamento contábil partida dobrada,' )
aAdd( aHlpPor, 'o sistema considerará o critério da' )
aAdd( aHlpPor, 'última conta digitada. Caso não seja' )
aAdd( aHlpPor, 'conveniente esse procedimento, crie duas' )
aAdd( aHlpPor, 'linhas de lançamento contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'linhas de lançamento contábil.' )
aAdd( aHlpEng, 'Determine the conversion criterion to be' )
aAdd( aHlpEng, 'used while converting the entered values' )
aAdd( aHlpEng, 'in the Accounting Entry. This criterion' )
aAdd( aHlpEng, 'will be used for debit entries in' )
aAdd( aHlpEng, 'Currency 02. Criteria could be:' )
aAdd( aHlpEng, '1;9- Daily Rate: the system executes the' )
aAdd( aHlpEng, 'value conversion using the daily rate' )
aAdd( aHlpEng, '(informed in the Exchange File)' )
aAdd( aHlpEng, '2;8 - Average Rate: the system executes' )
aAdd( aHlpEng, 'the value conversion using the monthly' )
aAdd( aHlpEng, 'average rate (the monthly average' )
aAdd( aHlpEng, 'calculation is executed based on the' )
aAdd( aHlpEng, 'Exchange File).' )
aAdd( aHlpEng, '3;7- Monthly Rate: the system executes' )
aAdd( aHlpEng, 'the value conversion using the last day' )
aAdd( aHlpEng, 'monthly rate (informed in the Exchange' )
aAdd( aHlpEng, 'File).' )
aAdd( aHlpEng, '4 - Informed: informed in the entry -' )
aAdd( aHlpEng, 'the conversion value is informed at the' )
aAdd( aHlpEng, 'time you register the entry.' )
aAdd( aHlpEng, '5 - There is no conversion: there is' )
aAdd( aHlpEng, 'no conversion for this currency.' )
aAdd( aHlpEng, '6 - Fixed: it will always hold the same' )
aAdd( aHlpEng, 'specific value.' )
aAdd( aHlpEng, 'A - Not Adjust' )
aAdd( aHlpEng, 'Note: In case the debit conversion' )
aAdd( aHlpEng, 'criterion is different from the credit' )
aAdd( aHlpEng, 'one, accounting double entries are not' )
aAdd( aHlpEng, 'advised to be executed. Create two' )
aAdd( aHlpEng, 'accounting entry rows (Deb. / Cred.)' )
aAdd( aHlpEng, 'Example:' )
aAdd( aHlpEng, 'Account => 11101' )
aAdd( aHlpEng, 'Deb.Crit. => 1 (Daily)' )
aAdd( aHlpEng, 'Account => 21101' )
aAdd( aHlpEng, 'Cred.Crit. => 2 (Monthly)' )
aAdd( aHlpEng, 'In the accounting double entry, the' )
aAdd( aHlpEng, 'system will consider the last entered' )
aAdd( aHlpEng, 'account criterion. If this procedure' )
aAdd( aHlpEng, 'is not convenient, create two' )
aAdd( aHlpEng, 'accounting entry rows.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Especifica el criterio de conversion que' )
aAdd( aHlpSpa, 'se utilizara en la conversion de los 	' )
aAdd( aHlpSpa, 'valores registrados en el Asiento' )
aAdd( aHlpSpa, 'Contable. 								' )
aAdd( aHlpSpa, 'Este criterio se utilizara para asientos' )
aAdd( aHlpSpa, 'credito en la Moneda 02. los criterios' )
aAdd( aHlpSpa, 'podran ser:							' )
aAdd( aHlpSpa, '1;9 - Tasa Diaria: el sistema efectua la' )
aAdd( aHlpSpa, 'conversion de los valores por la tasa' )
aAdd( aHlpSpa, 'diaria (informada en el Archivo de' )
aAdd( aHlpSpa, 'Cambio)' )
aAdd( aHlpSpa, '2;8 - Tasa Promedio: el sistema efectua' )
aAdd( aHlpSpa, 'la conversion de los valores utilizando' )
aAdd( aHlpSpa, 'la tasa del promedio del mes (el calculo' )
aAdd( aHlpSpa, 'del promedio mensual se efectua a partir' )
aAdd( aHlpSpa, 'del Archivo de Cambio).' )
aAdd( aHlpSpa, '3;7- Tasa Mensual: el sistema efectua la' )
aAdd( aHlpSpa, 'conversion de los valores utilizando la' )
aAdd( aHlpSpa, 'tasa del ultimo dia del mes (informada' )
aAdd( aHlpSpa, 'en el Archivo de Cambio).' )
aAdd( aHlpSpa, '4 - Informada: informado en el asiento -' )
aAdd( aHlpSpa, 'el valor de la conversion se informa en' )
aAdd( aHlpSpa, 'el momento del asiento.' )
aAdd( aHlpSpa, '5 - No hay conversion: no existe' )
aAdd( aHlpSpa, 'conversion para esta moneda.' )
aAdd( aHlpSpa, '6 - Fijo: tendra siempre el mismo valor' )
aAdd( aHlpSpa, 'estipulado.							' )
aAdd( aHlpSpa, 'A - No Ajust							' )
aAdd( aHlpSpa, 'Obs.: Si el criterio de conversion a' )
aAdd( aHlpSpa, 'debito difiere del de credito, no se' )
aAdd( aHlpSpa, 'recomienda que se hagan asientos' )
aAdd( aHlpSpa, 'contables de partida doble. En este caso' )
aAdd( aHlpSpa, 'cree dos lineas de asientos contables 	' )
aAdd( aHlpSpa, '(Debito/Credito)' )
aAdd( aHlpSpa, 'Ejemplo:' )
aAdd( aHlpSpa, 'Cuenta => 11101' )
aAdd( aHlpSpa, 'Crit. Deb. => 1 (Diario)' )
aAdd( aHlpSpa, 'Cuenta => 21101' )
aAdd( aHlpSpa, 'Crit. Cred. => 2 (Mensual)' )
aAdd( aHlpSpa, 'En el asiento contable de partida doble,' )
aAdd( aHlpSpa, 'considerara el criterio de la ultima cu' )
aAdd( aHlpSpa, 'digitada. Si este procedimiento no es co' )
aAdd( aHlpSpa, 'cree dos lineas de asiento contable.' )

PutHelp( "PCT1_CVC02 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Especifica o critério de conversão a ser' )
aAdd( aHlpPor, 'utilizado na conversão dos valores' )
aAdd( aHlpPor, 'lançados no Lançamento Contábil. Este' )
aAdd( aHlpPor, 'critério será utilizado para lançamentos' )
aAdd( aHlpPor, 'a débito na Moeda 03. Os critérios' )
aAdd( aHlpPor, 'poderão ser:' )
aAdd( aHlpPor, '1;9 - Taxa Diária: o sistema efetua a' )
aAdd( aHlpPor, 'conversão dos valores pela taxa diária' )
aAdd( aHlpPor, '(informada no Cadastro de Câmbio)' )
aAdd( aHlpPor, '2;8 - Taxa Média: o sistema efetua a' )
aAdd( aHlpPor, 'conversão dos valores utilizando a taxa' )
aAdd( aHlpPor, 'da média do mês (o cálculo da média' )
aAdd( aHlpPor, 'mensal é efetuado a partir do Cadastro' )
aAdd( aHlpPor, 'de Câmbio).' )
aAdd( aHlpPor, '3;7 - Taxa Mensal: o sistema efetua a' )
aAdd( aHlpPor, 'do último dia do mês (informada no' )
aAdd( aHlpPor, 'Cadastro de Câmbio).' )
aAdd( aHlpPor, '4 - Informada: informado no lançamento -' )
aAdd( aHlpPor, 'o valor da conversão é informada na hora' )
aAdd( aHlpPor, 'do lançamento.' )
aAdd( aHlpPor, '5 - Não tem conversao: não existe' )
aAdd( aHlpPor, 'conversão para essa moeda.' )
aAdd( aHlpPor, '6 - Fixo: terá sempre o mesmo valor' )
aAdd( aHlpPor, 'estipulado.' )
aAdd( aHlpPor, 'A - Não Ajusta' )
aAdd( aHlpPor, 'Obs: No caso do critério de conversão a' )
aAdd( aHlpPor, 'débito ser diferente do crédito, não é' )
aAdd( aHlpPor, 'aconselhável que se façam lançamentos' )
aAdd( aHlpPor, 'contábeis de partida dobrada. Nesta' )
aAdd( aHlpPor, 'situação crie duas linhas de lançamentos' )
aAdd( aHlpPor, 'contábeis (Déb. / Créd.)' )
aAdd( aHlpPor, 'Exemplo:' )
aAdd( aHlpPor, 'Conta => 11101' )
aAdd( aHlpPor, 'Crit. Déb. => 1 (Diário)' )
aAdd( aHlpPor, 'Conta => 21101' )
aAdd( aHlpPor, 'Crit. Créd. => 2 (Mensal)' )
aAdd( aHlpPor, 'No lançamento contábil partida dobrada,' )
aAdd( aHlpPor, 'o sistema considerará o critério da' )
aAdd( aHlpPor, 'última conta digitada. Caso não seja' )
aAdd( aHlpPor, 'conveniente esse procedimento, crie duas' )
aAdd( aHlpPor, 'linhas de lançamento contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'linhas de lançamento contábil.' )
aAdd( aHlpEng, 'Determine the conversion criterion to be' )
aAdd( aHlpEng, 'used while converting the entered values' )
aAdd( aHlpEng, 'in the Accounting Entry. This criterion' )
aAdd( aHlpEng, 'will be used for debit entries in' )
aAdd( aHlpEng, 'Currency 02. Criteria could be:' )
aAdd( aHlpEng, '1;9- Daily Rate: the system executes the' )
aAdd( aHlpEng, 'value conversion using the daily rate' )
aAdd( aHlpEng, '(informed in the Exchange File)' )
aAdd( aHlpEng, '2;8 - Average Rate: the system executes' )
aAdd( aHlpEng, 'the value conversion using the monthly' )
aAdd( aHlpEng, 'average rate (the monthly average' )
aAdd( aHlpEng, 'calculation is executed based on the' )
aAdd( aHlpEng, 'Exchange File).' )
aAdd( aHlpEng, '3;7- Monthly Rate: the system executes' )
aAdd( aHlpEng, 'the value conversion using the last day' )
aAdd( aHlpEng, 'monthly rate (informed in the Exchange' )
aAdd( aHlpEng, 'File).' )
aAdd( aHlpEng, '4 - Informed: informed in the entry -' )
aAdd( aHlpEng, 'the conversion value is informed at the' )
aAdd( aHlpEng, 'time you register the entry.' )
aAdd( aHlpEng, '5 - There is no conversion: there is' )
aAdd( aHlpEng, 'no conversion for this currency.' )
aAdd( aHlpEng, '6 - Fixed: it will always hold the same' )
aAdd( aHlpEng, 'specific value.' )
aAdd( aHlpEng, 'A - Not Adjust' )
aAdd( aHlpEng, 'Note: In case the debit conversion' )
aAdd( aHlpEng, 'criterion is different from the credit' )
aAdd( aHlpEng, 'one, accounting double entries are not' )
aAdd( aHlpEng, 'advised to be executed. Create two' )
aAdd( aHlpEng, 'accounting entry rows (Deb. / Cred.)' )
aAdd( aHlpEng, 'Example:' )
aAdd( aHlpEng, 'Account => 11101' )
aAdd( aHlpEng, 'Deb.Crit. => 1 (Daily)' )
aAdd( aHlpEng, 'Account => 21101' )
aAdd( aHlpEng, 'Cred.Crit. => 2 (Monthly)' )
aAdd( aHlpEng, 'In the accounting double entry, the' )
aAdd( aHlpEng, 'system will consider the last entered' )
aAdd( aHlpEng, 'account criterion. If this procedure' )
aAdd( aHlpEng, 'is not convenient, create two' )
aAdd( aHlpEng, 'accounting entry rows.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Especifica el criterio de conversion que' )
aAdd( aHlpSpa, 'se utilizara en la conversion de los 	' )
aAdd( aHlpSpa, 'valores registrados en el Asiento' )
aAdd( aHlpSpa, 'Contable. 								' )
aAdd( aHlpSpa, 'Este criterio se utilizara para asientos' )
aAdd( aHlpSpa, 'credito en la Moneda 02. los criterios' )
aAdd( aHlpSpa, 'podran ser:							' )
aAdd( aHlpSpa, '1;9 - Tasa Diaria: el sistema efectua la' )
aAdd( aHlpSpa, 'conversion de los valores por la tasa' )
aAdd( aHlpSpa, 'diaria (informada en el Archivo de' )
aAdd( aHlpSpa, 'Cambio)' )
aAdd( aHlpSpa, '2;8 - Tasa Promedio: el sistema efectua' )
aAdd( aHlpSpa, 'la conversion de los valores utilizando' )
aAdd( aHlpSpa, 'la tasa del promedio del mes (el calculo' )
aAdd( aHlpSpa, 'del promedio mensual se efectua a partir' )
aAdd( aHlpSpa, 'del Archivo de Cambio).' )
aAdd( aHlpSpa, '3;7- Tasa Mensual: el sistema efectua la' )
aAdd( aHlpSpa, 'conversion de los valores utilizando la' )
aAdd( aHlpSpa, 'tasa del ultimo dia del mes (informada' )
aAdd( aHlpSpa, 'en el Archivo de Cambio).' )
aAdd( aHlpSpa, '4 - Informada: informado en el asiento -' )
aAdd( aHlpSpa, 'el valor de la conversion se informa en' )
aAdd( aHlpSpa, 'el momento del asiento.' )
aAdd( aHlpSpa, '5 - No hay conversion: no existe' )
aAdd( aHlpSpa, 'conversion para esta moneda.' )
aAdd( aHlpSpa, '6 - Fijo: tendra siempre el mismo valor' )
aAdd( aHlpSpa, 'estipulado.							' )
aAdd( aHlpSpa, 'A - No Ajust							' )
aAdd( aHlpSpa, 'Obs.: Si el criterio de conversion a' )
aAdd( aHlpSpa, 'debito difiere del de credito, no se' )
aAdd( aHlpSpa, 'recomienda que se hagan asientos' )
aAdd( aHlpSpa, 'contables de partida doble. En este caso' )
aAdd( aHlpSpa, 'cree dos lineas de asientos contables 	' )
aAdd( aHlpSpa, '(Debito/Credito)' )
aAdd( aHlpSpa, 'Ejemplo:' )
aAdd( aHlpSpa, 'Cuenta => 11101' )
aAdd( aHlpSpa, 'Crit. Deb. => 1 (Diario)' )
aAdd( aHlpSpa, 'Cuenta => 21101' )
aAdd( aHlpSpa, 'Crit. Cred. => 2 (Mensual)' )
aAdd( aHlpSpa, 'En el asiento contable de partida doble,' )
aAdd( aHlpSpa, 'considerara el criterio de la ultima cu' )
aAdd( aHlpSpa, 'digitada. Si este procedimiento no es co' )
aAdd( aHlpSpa, 'cree dos lineas de asiento contable.' )

PutHelp( "PCT1_CVC03 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Especifica o critério de conversão a ser' )
aAdd( aHlpPor, 'utilizado na conversão dos valores' )
aAdd( aHlpPor, 'lançados no Lançamento Contábil. Este' )
aAdd( aHlpPor, 'critério será utilizado para lançamentos' )
aAdd( aHlpPor, 'a débito na Moeda 03. Os critérios' )
aAdd( aHlpPor, 'poderão ser:' )
aAdd( aHlpPor, '1;9 - Taxa Diária: o sistema efetua a' )
aAdd( aHlpPor, 'conversão dos valores pela taxa diária' )
aAdd( aHlpPor, '(informada no Cadastro de Câmbio)' )
aAdd( aHlpPor, '2;8 - Taxa Média: o sistema efetua a' )
aAdd( aHlpPor, 'conversão dos valores utilizando a taxa' )
aAdd( aHlpPor, 'da média do mês (o cálculo da média' )
aAdd( aHlpPor, 'mensal é efetuado a partir do Cadastro' )
aAdd( aHlpPor, 'de Câmbio).' )
aAdd( aHlpPor, '3;7 - Taxa Mensal: o sistema efetua a' )
aAdd( aHlpPor, 'do último dia do mês (informada no' )
aAdd( aHlpPor, 'Cadastro de Câmbio).' )
aAdd( aHlpPor, '4 - Informada: informado no lançamento -' )
aAdd( aHlpPor, 'o valor da conversão é informada na hora' )
aAdd( aHlpPor, 'do lançamento.' )
aAdd( aHlpPor, '5 - Não tem conversao: não existe' )
aAdd( aHlpPor, 'conversão para essa moeda.' )
aAdd( aHlpPor, '6 - Fixo: terá sempre o mesmo valor' )
aAdd( aHlpPor, 'estipulado.' )
aAdd( aHlpPor, 'A - Não Ajusta' )
aAdd( aHlpPor, 'Obs: No caso do critério de conversão a' )
aAdd( aHlpPor, 'débito ser diferente do crédito, não é' )
aAdd( aHlpPor, 'aconselhável que se façam lançamentos' )
aAdd( aHlpPor, 'contábeis de partida dobrada. Nesta' )
aAdd( aHlpPor, 'situação crie duas linhas de lançamentos' )
aAdd( aHlpPor, 'contábeis (Déb. / Créd.)' )
aAdd( aHlpPor, 'Exemplo:' )
aAdd( aHlpPor, 'Conta => 11101' )
aAdd( aHlpPor, 'Crit. Déb. => 1 (Diário)' )
aAdd( aHlpPor, 'Conta => 21101' )
aAdd( aHlpPor, 'Crit. Créd. => 2 (Mensal)' )
aAdd( aHlpPor, 'No lançamento contábil partida dobrada,' )
aAdd( aHlpPor, 'o sistema considerará o critério da' )
aAdd( aHlpPor, 'última conta digitada. Caso não seja' )
aAdd( aHlpPor, 'conveniente esse procedimento, crie duas' )
aAdd( aHlpPor, 'linhas de lançamento contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'linhas de lançamento contábil.' )
aAdd( aHlpEng, 'Determine the conversion criterion to be' )
aAdd( aHlpEng, 'used while converting the entered values' )
aAdd( aHlpEng, 'in the Accounting Entry. This criterion' )
aAdd( aHlpEng, 'will be used for debit entries in' )
aAdd( aHlpEng, 'Currency 02. Criteria could be:' )
aAdd( aHlpEng, '1;9- Daily Rate: the system executes the' )
aAdd( aHlpEng, 'value conversion using the daily rate' )
aAdd( aHlpEng, '(informed in the Exchange File)' )
aAdd( aHlpEng, '2;8 - Average Rate: the system executes' )
aAdd( aHlpEng, 'the value conversion using the monthly' )
aAdd( aHlpEng, 'average rate (the monthly average' )
aAdd( aHlpEng, 'calculation is executed based on the' )
aAdd( aHlpEng, 'Exchange File).' )
aAdd( aHlpEng, '3;7- Monthly Rate: the system executes' )
aAdd( aHlpEng, 'the value conversion using the last day' )
aAdd( aHlpEng, 'monthly rate (informed in the Exchange' )
aAdd( aHlpEng, 'File).' )
aAdd( aHlpEng, '4 - Informed: informed in the entry -' )
aAdd( aHlpEng, 'the conversion value is informed at the' )
aAdd( aHlpEng, 'time you register the entry.' )
aAdd( aHlpEng, '5 - There is no conversion: there is' )
aAdd( aHlpEng, 'no conversion for this currency.' )
aAdd( aHlpEng, '6 - Fixed: it will always hold the same' )
aAdd( aHlpEng, 'specific value.' )
aAdd( aHlpEng, 'A - Not Adjust' )
aAdd( aHlpEng, 'Note: In case the debit conversion' )
aAdd( aHlpEng, 'criterion is different from the credit' )
aAdd( aHlpEng, 'one, accounting double entries are not' )
aAdd( aHlpEng, 'advised to be executed. Create two' )
aAdd( aHlpEng, 'accounting entry rows (Deb. / Cred.)' )
aAdd( aHlpEng, 'Example:' )
aAdd( aHlpEng, 'Account => 11101' )
aAdd( aHlpEng, 'Deb.Crit. => 1 (Daily)' )
aAdd( aHlpEng, 'Account => 21101' )
aAdd( aHlpEng, 'Cred.Crit. => 2 (Monthly)' )
aAdd( aHlpEng, 'In the accounting double entry, the' )
aAdd( aHlpEng, 'system will consider the last entered' )
aAdd( aHlpEng, 'account criterion. If this procedure' )
aAdd( aHlpEng, 'is not convenient, create two' )
aAdd( aHlpEng, 'accounting entry rows.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Especifica el criterio de conversion que' )
aAdd( aHlpSpa, 'se utilizara en la conversion de los 	' )
aAdd( aHlpSpa, 'valores registrados en el Asiento' )
aAdd( aHlpSpa, 'Contable. 								' )
aAdd( aHlpSpa, 'Este criterio se utilizara para asientos' )
aAdd( aHlpSpa, 'credito en la Moneda 02. los criterios' )
aAdd( aHlpSpa, 'podran ser:							' )
aAdd( aHlpSpa, '1;9 - Tasa Diaria: el sistema efectua la' )
aAdd( aHlpSpa, 'conversion de los valores por la tasa' )
aAdd( aHlpSpa, 'diaria (informada en el Archivo de' )
aAdd( aHlpSpa, 'Cambio)' )
aAdd( aHlpSpa, '2;8 - Tasa Promedio: el sistema efectua' )
aAdd( aHlpSpa, 'la conversion de los valores utilizando' )
aAdd( aHlpSpa, 'la tasa del promedio del mes (el calculo' )
aAdd( aHlpSpa, 'del promedio mensual se efectua a partir' )
aAdd( aHlpSpa, 'del Archivo de Cambio).' )
aAdd( aHlpSpa, '3;7- Tasa Mensual: el sistema efectua la' )
aAdd( aHlpSpa, 'conversion de los valores utilizando la' )
aAdd( aHlpSpa, 'tasa del ultimo dia del mes (informada' )
aAdd( aHlpSpa, 'en el Archivo de Cambio).' )
aAdd( aHlpSpa, '4 - Informada: informado en el asiento -' )
aAdd( aHlpSpa, 'el valor de la conversion se informa en' )
aAdd( aHlpSpa, 'el momento del asiento.' )
aAdd( aHlpSpa, '5 - No hay conversion: no existe' )
aAdd( aHlpSpa, 'conversion para esta moneda.' )
aAdd( aHlpSpa, '6 - Fijo: tendra siempre el mismo valor' )
aAdd( aHlpSpa, 'estipulado.							' )
aAdd( aHlpSpa, 'A - No Ajust							' )
aAdd( aHlpSpa, 'Obs.: Si el criterio de conversion a' )
aAdd( aHlpSpa, 'debito difiere del de credito, no se' )
aAdd( aHlpSpa, 'recomienda que se hagan asientos' )
aAdd( aHlpSpa, 'contables de partida doble. En este caso' )
aAdd( aHlpSpa, 'cree dos lineas de asientos contables 	' )
aAdd( aHlpSpa, '(Debito/Credito)' )
aAdd( aHlpSpa, 'Ejemplo:' )
aAdd( aHlpSpa, 'Cuenta => 11101' )
aAdd( aHlpSpa, 'Crit. Deb. => 1 (Diario)' )
aAdd( aHlpSpa, 'Cuenta => 21101' )
aAdd( aHlpSpa, 'Crit. Cred. => 2 (Mensual)' )
aAdd( aHlpSpa, 'En el asiento contable de partida doble,' )
aAdd( aHlpSpa, 'considerara el criterio de la ultima cu' )
aAdd( aHlpSpa, 'digitada. Si este procedimiento no es co' )
aAdd( aHlpSpa, 'cree dos lineas de asiento contable.' )

PutHelp( "PCT1_CVC04 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Especifica o critério de conversão a ser' )
aAdd( aHlpPor, 'utilizado na conversão dos valores' )
aAdd( aHlpPor, 'lançados no Lançamento Contábil. Este' )
aAdd( aHlpPor, 'critério será utilizado para lançamentos' )
aAdd( aHlpPor, 'a débito na Moeda 03. Os critérios' )
aAdd( aHlpPor, 'poderão ser:' )
aAdd( aHlpPor, '1;9 - Taxa Diária: o sistema efetua a' )
aAdd( aHlpPor, 'conversão dos valores pela taxa diária' )
aAdd( aHlpPor, '(informada no Cadastro de Câmbio)' )
aAdd( aHlpPor, '2;8 - Taxa Média: o sistema efetua a' )
aAdd( aHlpPor, 'conversão dos valores utilizando a taxa' )
aAdd( aHlpPor, 'da média do mês (o cálculo da média' )
aAdd( aHlpPor, 'mensal é efetuado a partir do Cadastro' )
aAdd( aHlpPor, 'de Câmbio).' )
aAdd( aHlpPor, '3;7 - Taxa Mensal: o sistema efetua a' )
aAdd( aHlpPor, 'do último dia do mês (informada no' )
aAdd( aHlpPor, 'Cadastro de Câmbio).' )
aAdd( aHlpPor, '4 - Informada: informado no lançamento -' )
aAdd( aHlpPor, 'o valor da conversão é informada na hora' )
aAdd( aHlpPor, 'do lançamento.' )
aAdd( aHlpPor, '5 - Não tem conversao: não existe' )
aAdd( aHlpPor, 'conversão para essa moeda.' )
aAdd( aHlpPor, '6 - Fixo: terá sempre o mesmo valor' )
aAdd( aHlpPor, 'estipulado.' )
aAdd( aHlpPor, 'A - Não Ajusta' )
aAdd( aHlpPor, 'Obs: No caso do critério de conversão a' )
aAdd( aHlpPor, 'débito ser diferente do crédito, não é' )
aAdd( aHlpPor, 'aconselhável que se façam lançamentos' )
aAdd( aHlpPor, 'contábeis de partida dobrada. Nesta' )
aAdd( aHlpPor, 'situação crie duas linhas de lançamentos' )
aAdd( aHlpPor, 'contábeis (Déb. / Créd.)' )
aAdd( aHlpPor, 'Exemplo:' )
aAdd( aHlpPor, 'Conta => 11101' )
aAdd( aHlpPor, 'Crit. Déb. => 1 (Diário)' )
aAdd( aHlpPor, 'Conta => 21101' )
aAdd( aHlpPor, 'Crit. Créd. => 2 (Mensal)' )
aAdd( aHlpPor, 'No lançamento contábil partida dobrada,' )
aAdd( aHlpPor, 'o sistema considerará o critério da' )
aAdd( aHlpPor, 'última conta digitada. Caso não seja' )
aAdd( aHlpPor, 'conveniente esse procedimento, crie duas' )
aAdd( aHlpPor, 'linhas de lançamento contábil.' )
aHlpEng := {}
aAdd( aHlpEng, 'linhas de lançamento contábil.' )
aAdd( aHlpEng, 'Determine the conversion criterion to be' )
aAdd( aHlpEng, 'used while converting the entered values' )
aAdd( aHlpEng, 'in the Accounting Entry. This criterion' )
aAdd( aHlpEng, 'will be used for debit entries in' )
aAdd( aHlpEng, 'Currency 02. Criteria could be:' )
aAdd( aHlpEng, '1;9- Daily Rate: the system executes the' )
aAdd( aHlpEng, 'value conversion using the daily rate' )
aAdd( aHlpEng, '(informed in the Exchange File)' )
aAdd( aHlpEng, '2;8 - Average Rate: the system executes' )
aAdd( aHlpEng, 'the value conversion using the monthly' )
aAdd( aHlpEng, 'average rate (the monthly average' )
aAdd( aHlpEng, 'calculation is executed based on the' )
aAdd( aHlpEng, 'Exchange File).' )
aAdd( aHlpEng, '3;7- Monthly Rate: the system executes' )
aAdd( aHlpEng, 'the value conversion using the last day' )
aAdd( aHlpEng, 'monthly rate (informed in the Exchange' )
aAdd( aHlpEng, 'File).' )
aAdd( aHlpEng, '4 - Informed: informed in the entry -' )
aAdd( aHlpEng, 'the conversion value is informed at the' )
aAdd( aHlpEng, 'time you register the entry.' )
aAdd( aHlpEng, '5 - There is no conversion: there is' )
aAdd( aHlpEng, 'no conversion for this currency.' )
aAdd( aHlpEng, '6 - Fixed: it will always hold the same' )
aAdd( aHlpEng, 'specific value.' )
aAdd( aHlpEng, 'A - Not Adjust' )
aAdd( aHlpEng, 'Note: In case the debit conversion' )
aAdd( aHlpEng, 'criterion is different from the credit' )
aAdd( aHlpEng, 'one, accounting double entries are not' )
aAdd( aHlpEng, 'advised to be executed. Create two' )
aAdd( aHlpEng, 'accounting entry rows (Deb. / Cred.)' )
aAdd( aHlpEng, 'Example:' )
aAdd( aHlpEng, 'Account => 11101' )
aAdd( aHlpEng, 'Deb.Crit. => 1 (Daily)' )
aAdd( aHlpEng, 'Account => 21101' )
aAdd( aHlpEng, 'Cred.Crit. => 2 (Monthly)' )
aAdd( aHlpEng, 'In the accounting double entry, the' )
aAdd( aHlpEng, 'system will consider the last entered' )
aAdd( aHlpEng, 'account criterion. If this procedure' )
aAdd( aHlpEng, 'is not convenient, create two' )
aAdd( aHlpEng, 'accounting entry rows.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Especifica el criterio de conversion que' )
aAdd( aHlpSpa, 'se utilizara en la conversion de los 	' )
aAdd( aHlpSpa, 'valores registrados en el Asiento' )
aAdd( aHlpSpa, 'Contable. 								' )
aAdd( aHlpSpa, 'Este criterio se utilizara para asientos' )
aAdd( aHlpSpa, 'credito en la Moneda 02. los criterios' )
aAdd( aHlpSpa, 'podran ser:							' )
aAdd( aHlpSpa, '1;9 - Tasa Diaria: el sistema efectua la' )
aAdd( aHlpSpa, 'conversion de los valores por la tasa' )
aAdd( aHlpSpa, 'diaria (informada en el Archivo de' )
aAdd( aHlpSpa, 'Cambio)' )
aAdd( aHlpSpa, '2;8 - Tasa Promedio: el sistema efectua' )
aAdd( aHlpSpa, 'la conversion de los valores utilizando' )
aAdd( aHlpSpa, 'la tasa del promedio del mes (el calculo' )
aAdd( aHlpSpa, 'del promedio mensual se efectua a partir' )
aAdd( aHlpSpa, 'del Archivo de Cambio).' )
aAdd( aHlpSpa, '3;7- Tasa Mensual: el sistema efectua la' )
aAdd( aHlpSpa, 'conversion de los valores utilizando la' )
aAdd( aHlpSpa, 'tasa del ultimo dia del mes (informada' )
aAdd( aHlpSpa, 'en el Archivo de Cambio).' )
aAdd( aHlpSpa, '4 - Informada: informado en el asiento -' )
aAdd( aHlpSpa, 'el valor de la conversion se informa en' )
aAdd( aHlpSpa, 'el momento del asiento.' )
aAdd( aHlpSpa, '5 - No hay conversion: no existe' )
aAdd( aHlpSpa, 'conversion para esta moneda.' )
aAdd( aHlpSpa, '6 - Fijo: tendra siempre el mismo valor' )
aAdd( aHlpSpa, 'estipulado.							' )
aAdd( aHlpSpa, 'A - No Ajust							' )
aAdd( aHlpSpa, 'Obs.: Si el criterio de conversion a' )
aAdd( aHlpSpa, 'debito difiere del de credito, no se' )
aAdd( aHlpSpa, 'recomienda que se hagan asientos' )
aAdd( aHlpSpa, 'contables de partida doble. En este caso' )
aAdd( aHlpSpa, 'cree dos lineas de asientos contables 	' )
aAdd( aHlpSpa, '(Debito/Credito)' )
aAdd( aHlpSpa, 'Ejemplo:' )
aAdd( aHlpSpa, 'Cuenta => 11101' )
aAdd( aHlpSpa, 'Crit. Deb. => 1 (Diario)' )
aAdd( aHlpSpa, 'Cuenta => 21101' )
aAdd( aHlpSpa, 'Crit. Cred. => 2 (Mensual)' )
aAdd( aHlpSpa, 'En el asiento contable de partida doble,' )
aAdd( aHlpSpa, 'considerara el criterio de la ultima cu' )
aAdd( aHlpSpa, 'digitada. Si este procedimiento no es co' )
aAdd( aHlpSpa, 'cree dos lineas de asiento contable.' )

PutHelp( "PCT1_CVC05 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica qual é a conta superior à que' )
aAdd( aHlpPor, 'está sendo cadastrada (dentro da' )
aAdd( aHlpPor, 'hierarquia do Plano de Contas). Esta' )
aAdd( aHlpPor, 'conta será utilizada para calcular os' )
aAdd( aHlpPor, 'valores dos saldos nas contas sintéticas' )
aAdd( aHlpPor, 'superiores. Todas as contas precisam ter' )
aAdd( aHlpPor, 'a sua conta superior, com exceção das' )
aAdd( aHlpPor, 'Contas Indicadoras de Grupo (por ex., a' )
aAdd( aHlpPor, 'conta  1- Ativo). Estas contas não podem' )
aAdd( aHlpPor, 'ter a Conta Superior informada, pois não' )
aAdd( aHlpPor, 'existe, dentro da hierarquia do Plano de' )
aAdd( aHlpPor, 'Contas nenhuma conta que seja superior a' )
aAdd( aHlpPor, 'elas.' )
aAdd( aHlpPor, 'Tecle [F3] para selecionar uma Conta já' )
aAdd( aHlpPor, 'cadastrada que será a Conta Superior.' )
aAdd( aHlpPor, 'O sistema poderá:' )
aAdd( aHlpPor, '- Criar automaticamente a Conta Superior' )
aAdd( aHlpPor, '- Utilizar uma fórmula para a criação da' )
aAdd( aHlpPor, 'Conta Superior' )
aAdd( aHlpPor, '- Não sugerir a Conta Superior' )
aAdd( aHlpPor, 'Essas opções poderão ser configuradas a' )
aAdd( aHlpPor, 'partir da tela de Perguntas. Pressione' )
aAdd( aHlpPor, '<F12> para visualizar essa tela.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_CTASUP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Especifica qual o Histórico Padrão que' )
aAdd( aHlpPor, 'será utilizado no Lançamento Contábil' )
aAdd( aHlpPor, 'quando está conta for utilizada. Este' )
aAdd( aHlpPor, 'campo é um facilitador de digitação.' )
aAdd( aHlpPor, 'Para maiores detalhes vide o Cadastro' )
aAdd( aHlpPor, '“Histórico Inteligente”.' )
aAdd( aHlpPor, 'Utilize <F3> para selecionar.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_HP    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indique se ao efetuar um Lançamento' )
aAdd( aHlpPor, 'Contábil com esta conta o Item Contábil' )
aAdd( aHlpPor, 'poderá ser informadO.' )
aAdd( aHlpPor, 'Caso esteja como "Não", ao efetuar o' )
aAdd( aHlpPor, 'Lançamento Contábil, e se digitar um' )
aAdd( aHlpPor, 'Item Contábil, o sistema não permitirá a' )
aAdd( aHlpPor, 'gravação.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_ACITEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indique se ao efetuar um Lançamento' )
aAdd( aHlpPor, 'Contábil com esta conta o Centro de' )
aAdd( aHlpPor, 'Custo poderá ser informado.' )
aAdd( aHlpPor, 'Caso esteja como "Não", ao efetuar o' )
aAdd( aHlpPor, 'Lançamento Contábil, e se digitar um' )
aAdd( aHlpPor, 'Centro de Custo, o sistema não permitirá' )
aAdd( aHlpPor, 'a gravação.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_ACCUST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indique se ao efetuar um Lançamento' )
aAdd( aHlpPor, 'Contábil com esta conta a Classe de' )
aAdd( aHlpPor, 'Valor poderá ser informada.' )
aAdd( aHlpPor, 'Caso esteja como "Não", ao efetuar o' )
aAdd( aHlpPor, 'Lançamento Contábil, e se digitar uma' )
aAdd( aHlpPor, 'Classe de Valor, o sistema não permitirá' )
aAdd( aHlpPor, 'a gravação.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_ACCLVL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Especifica qual a Data de Início de' )
aAdd( aHlpPor, 'Existência para esta conta. Lançamentos' )
aAdd( aHlpPor, 'Contábeis que utilizam esta conta e' )
aAdd( aHlpPor, 'possuam datas anteriores a esta não' )
aAdd( aHlpPor, 'serão permitidos.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_DTEXIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Especifica qual a Data final de' )
aAdd( aHlpPor, 'Existência para esta conta. Lançamentos' )
aAdd( aHlpPor, 'Contábeis que utilizam esta conta e' )
aAdd( aHlpPor, 'possuam datas posteriores a esta não' )
aAdd( aHlpPor, 'serão permitidos.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_DTEXSF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica a Conta de Variação Monetária.' )
aAdd( aHlpPor, 'Será nesta conta que serão lançados os' )
aAdd( aHlpPor, 'valores apurados de Variação Monetária' )
aAdd( aHlpPor, 'durante o processamento da rotina' )
aAdd( aHlpPor, 'especificada. Para que o sistema' )
aAdd( aHlpPor, 'preencha automaticamente este campo,' )
aAdd( aHlpPor, 'configure na tela de perguntas <F12> o' )
aAdd( aHlpPor, 'conteúdo deste campo.' )
aAdd( aHlpPor, 'Se este campo não for preenchido, a' )
aAdd( aHlpPor, 'rotina de Variação Monetária não' )
aAdd( aHlpPor, 'considerará esta conta para efeito de' )
aAdd( aHlpPor, 'cálculo.' )
aAdd( aHlpPor, 'Utilize <F3> para escolher.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_CTAVM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica a Conta Redutora da Variação' )
aAdd( aHlpPor, 'Monetária. Se informada, esta conta será' )
aAdd( aHlpPor, 'utilizada como contra-partida do' )
aAdd( aHlpPor, 'lançamento contábil de Variação' )
aAdd( aHlpPor, 'Monetária, deixando dessa forma intactos' )
aAdd( aHlpPor, 'os saldos da Conta na qual se apurou a' )
aAdd( aHlpPor, 'Variação Monetária. Para que o sistema' )
aAdd( aHlpPor, 'preencha automáticamente este campo,' )
aAdd( aHlpPor, 'configure na tela de perguntas <F12> o' )
aAdd( aHlpPor, 'conteúdo deste campo.' )
aAdd( aHlpPor, 'Se este campo não for preenchido, a' )
aAdd( aHlpPor, 'rotina de Variação Monetária não' )
aAdd( aHlpPor, 'considerará esta conta para efeito de' )
aAdd( aHlpPor, 'lançamentos.' )
aAdd( aHlpPor, 'Utilize <F3> para selecionar.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_CTARED", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica a Conta de Apuração de Resultado.' )
aAdd( aHlpPor, 'Será nesta conta que serão lançados os' )
aAdd( aHlpPor, 'valores apurados de Lucros e Perdas' )
aAdd( aHlpPor, 'durante o processamento da rotina' )
aAdd( aHlpPor, 'especificada. Para que o sistema' )
aAdd( aHlpPor, 'preencha automaticamente este campo,' )
aAdd( aHlpPor, 'configure na tela de perguntas <F12> o' )
aAdd( aHlpPor, 'conteúdo deste campo.' )
aAdd( aHlpPor, 'Utilize <F3> para escolher.' )
aAdd( aHlpPor, 'OBS: Se não quiser que esta conta entre' )
aAdd( aHlpPor, 'no cálculo da Apuração de Resultado' )
aAdd( aHlpPor, 'faça:' )
aAdd( aHlpPor, '1. Caso se execute a Apuração de' )
aAdd( aHlpPor, 'Resultado considerando as Entidades do' )
aAdd( aHlpPor, 'Plano de Contas, deixe este campo em' )
aAdd( aHlpPor, 'branco.' )
aAdd( aHlpPor, '2. Caso se execute a Apuração de' )
aAdd( aHlpPor, 'Resultado considerando Entidades da' )
aAdd( aHlpPor, 'Rotina de Apuração, preencha este campo' )
aAdd( aHlpPor, 'com "*".' )
aAdd( aHlpPor, '<Para maiores detalhes vide a rotina de' )
aAdd( aHlpPor, '"Apuração de Resultado">.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_CTALP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica a Conta Ponte de Apuração de' )
aAdd( aHlpPor, 'Resultado. Se informada, esta conta será' )
aAdd( aHlpPor, 'utilizada como contra-partida do' )
aAdd( aHlpPor, 'lançamento contábil de Apuração de' )
aAdd( aHlpPor, 'Resultado, deixando dessa forma intactos' )
aAdd( aHlpPor, 'os saldos da Conta na qual se apurou a' )
aAdd( aHlpPor, 'Diferença. Para que o sistema preencha' )
aAdd( aHlpPor, 'automaticamente este campo, configure na' )
aAdd( aHlpPor, 'tela de perguntas <F12> o conteúdo deste' )
aAdd( aHlpPor, 'campo.' )
aAdd( aHlpPor, 'Utilize <F3> para escolher.' )
aAdd( aHlpPor, 'OBS: Se não quiser que esta conta entre' )
aAdd( aHlpPor, 'no cálculo da Apuração de Resultado' )
aAdd( aHlpPor, 'faça:' )
aAdd( aHlpPor, '1. Caso se execute a Apuração de' )
aAdd( aHlpPor, 'Resultado considerando as Entidades do' )
aAdd( aHlpPor, 'Plano de Contas, deixe este campo em' )
aAdd( aHlpPor, 'branco.' )
aAdd( aHlpPor, '2. Caso se execute a Apuração de' )
aAdd( aHlpPor, 'Resultado considerando Entidades da' )
aAdd( aHlpPor, 'Rotina de Apuração, preencha este campo' )
aAdd( aHlpPor, 'com "*".' )
aAdd( aHlpPor, '<Para maiores detalhes vide a rotina de' )
aAdd( aHlpPor, '"Apuração de Resultado">.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_CTAPON", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Este é o elo de ligação entre o Cadastro' )
aAdd( aHlpPor, 'Configuração de Livros e a Conta' )
aAdd( aHlpPor, 'Contábil. Informe neste campo a' )
aAdd( aHlpPor, 'qual/quais livro/s pertencerá esta' )
aAdd( aHlpPor, 'conta. Separe os códigos dos Livros por' )
aAdd( aHlpPor, '“/”.' )
aAdd( aHlpPor, 'Exemplo: 001/003/004' )
aAdd( aHlpPor, 'Quando num relatório for informado que' )
aAdd( aHlpPor, 'se deseja obter o livro “001” esta Conta' )
aAdd( aHlpPor, 'aparecerá nesse livro. Mas quando se' )
aAdd( aHlpPor, 'informar o livro “002”, esta Conta não' )
aAdd( aHlpPor, 'aparecerá.' )
aAdd( aHlpPor, 'Para maiores detalhes vide' )
aAdd( aHlpPor, '“Configurações Contábeis - Configuração' )
aAdd( aHlpPor, 'de Livros”' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_BOOK  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica a qual grupo contábil pertence a' )
aAdd( aHlpPor, 'Conta. Este grupo Contábil poderá ser' )
aAdd( aHlpPor, 'utilizado como um classificador de' )
aAdd( aHlpPor, 'Contas.' )
aAdd( aHlpPor, 'Utilize <F3> para selecionar uma Grupo' )
aAdd( aHlpPor, 'já cadastrado.' )
aAdd( aHlpPor, 'Para maiores detalhes vide “Cadastro' )
aAdd( aHlpPor, 'Grupos Contábeis”' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_GRUPO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indicativo de que se esta conta podera' )
aAdd( aHlpPor, 'aglutinar saldos diferentes nos relato-' )
aAdd( aHlpPor, 'rios. Ex: Saldo Gerencial+Saldo Orcado' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_AGLSLD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica qual a regra de amarração será' )
aAdd( aHlpPor, 'utilizada durante o Lançamento Contábil.' )
aAdd( aHlpPor, 'A Regra Nível 1 é a Ligação entre uma' )
aAdd( aHlpPor, 'entidade qualquer (neste caso a Conta' )
aAdd( aHlpPor, 'Contábil) e o Centro de Custo.' )
aAdd( aHlpPor, 'Este é um recurso que poderá ser' )
aAdd( aHlpPor, 'utilizado para evitar que Contas sejam' )
aAdd( aHlpPor, 'lançadas em Centros de Custos errados,' )
aAdd( aHlpPor, 'por exemplo.' )
aAdd( aHlpPor, 'Para maiores detalhes vide “Cadastro de' )
aAdd( aHlpPor, 'Amarração”' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_RGNV1 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica qual a regra de amarração será' )
aAdd( aHlpPor, 'utilizada durante o Lançamento Contábil.' )
aAdd( aHlpPor, 'A Regra Nível 2 é a Ligação entre uma' )
aAdd( aHlpPor, 'entidade qualquer (neste caso a Conta' )
aAdd( aHlpPor, 'Contábil) e o Item Contábil.' )
aAdd( aHlpPor, 'Este é um recurso que poderá ser' )
aAdd( aHlpPor, 'utilizado para evitar que Contas sejam' )
aAdd( aHlpPor, 'lançadas em Itens Contábeis errados, por' )
aAdd( aHlpPor, 'exemplo.' )
aAdd( aHlpPor, 'Para maiores detalhes vide “Cadastro de' )
aAdd( aHlpPor, 'Amarração”' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_RGNV2 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica qual a regra de amarração será' )
aAdd( aHlpPor, 'utilizada durante o Lançamento Contábil.' )
aAdd( aHlpPor, 'A Regra Nível 3 é a Ligação entre uma' )
aAdd( aHlpPor, 'entidade qualquer (neste caso a Conta' )
aAdd( aHlpPor, 'Contábil) e a Classe de Valor.' )
aAdd( aHlpPor, 'Este é um recurso que poderá ser' )
aAdd( aHlpPor, 'utilizado para evitar que Contas sejam' )
aAdd( aHlpPor, 'lançadas em Classes de Valores errados,' )
aAdd( aHlpPor, 'por exemplo.' )
aAdd( aHlpPor, 'Para maiores detalhes vide “Cadastro de' )
aAdd( aHlpPor, 'Amarração”' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_RGNV3 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indique se ao efetuar um Lançamento' )
aAdd( aHlpPor, 'Contábil com esta conta o Centro de' )
aAdd( aHlpPor, 'Custo deverá ser informado' )
aAdd( aHlpPor, 'obrigatoriamente.' )
aAdd( aHlpPor, 'Caso esteja como "Sim", ao efetuar o' )
aAdd( aHlpPor, 'Lançamento Contábil, e não se digitar um' )
aAdd( aHlpPor, 'Centro de Custo, o sistema não permitirá' )
aAdd( aHlpPor, 'a gravação enquanto o mesmo não for' )
aAdd( aHlpPor, 'digitado.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_CCOBRG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indique se ao efetuar um Lançamento' )
aAdd( aHlpPor, 'Contábil com esta conta o Item Contábil' )
aAdd( aHlpPor, 'deverá ser informado obrigatoriamente.' )
aAdd( aHlpPor, 'Caso esteja como "Sim", ao efetuar o' )
aAdd( aHlpPor, 'Lançamento Contábil, e não se digitar um' )
aAdd( aHlpPor, 'Item Contábil, o sistema não permitirá a' )
aAdd( aHlpPor, 'gravação enquanto o mesmo não for' )
aAdd( aHlpPor, 'digitado.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_ITOBRG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indique se ao efetuar um Lançamento' )
aAdd( aHlpPor, 'Contábil com esta conta a Classe de' )
aAdd( aHlpPor, 'Valor deverá ser informada' )
aAdd( aHlpPor, 'obrigatoriamente.' )
aAdd( aHlpPor, 'Caso esteja como "Sim", ao efetuar o' )
aAdd( aHlpPor, 'Lançamento Contábil, e não se digitar' )
aAdd( aHlpPor, 'uma Classe de Valor, o sistema não' )
aAdd( aHlpPor, 'permitirá a gravação enquanto a mesma' )
aAdd( aHlpPor, 'não for digitada.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_CLOBRG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta de Ajuste da Conversão de Moedas' )
aAdd( aHlpPor, '(Translation Effects). Para que esta' )
aAdd( aHlpPor, 'conta seja considerada no cálculo do' )
aAdd( aHlpPor, 'Ajuste da Conversão, informe este campo' )
aAdd( aHlpPor, 'com uma conta que receba esses valores.' )
aAdd( aHlpPor, 'Se este campo for deixado em branco,' )
aAdd( aHlpPor, 'esta conta não será considerada no' )
aAdd( aHlpPor, 'cálculo do Ajuste de Conversão.' )
aAdd( aHlpPor, 'Utilize <F3> para escolher.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_TRNSEF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Esse campo será utilizado nos' )
aAdd( aHlpPor, 'lançamentos contábeis de integração.' )
aAdd( aHlpPor, 'Quando solicitar para não aglutinar os' )
aAdd( aHlpPor, 'lançamentos nas rotinas de integração e' )
aAdd( aHlpPor, 'esse campo estiver preenchido com  "1" =' )
aAdd( aHlpPor, '(Sim), o sistema ira utilizar esse campo' )
aAdd( aHlpPor, 'para identificar se o lançamento será' )
aAdd( aHlpPor, 'aglutinado por essa conta.' )
aAdd( aHlpPor, '<Funcionalidade ainda não disponível' )
aAdd( aHlpPor, 'nesta versão>.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_AGLUT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Identificador do tipo a ser utilizado no' )
aAdd( aHlpPor, 'Lalur:' )
aAdd( aHlpPor, '0 = Não pertence ao Lalur' )
aAdd( aHlpPor, '1 = Adição Dedutível' )
aAdd( aHlpPor, '2 = Adição Idedutível' )
aAdd( aHlpPor, '3 = Exclusão Dedutível' )
aAdd( aHlpPor, '4 = Exclusão Idedutível' )
aAdd( aHlpPor, '5 = Lucro antes Contr Social.' )
aAdd( aHlpPor, 'Esta identificação é válida ao se' )
aAdd( aHlpPor, 'utilizar a integração do módulo' )
aAdd( aHlpPor, 'Contabilidade Gerencial com o sistema' )
aAdd( aHlpPor, 'LALUR da LALUR Ltda.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_LALUR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código da conta que será gerada no' )
aAdd( aHlpPor, 'sistema Lalur da Lalur Ltda. Esta conta' )
aAdd( aHlpPor, 'não precisa necessariamente estar' )
aAdd( aHlpPor, 'cadastrada no Sigactb.' )
aAdd( aHlpPor, 'Observe que se quiser aglutinar várias' )
aAdd( aHlpPor, 'contas do Sigactb em apenas uma no' )
aAdd( aHlpPor, 'Lalur, informe sempre o mesmo código de' )
aAdd( aHlpPor, 'conta neste campo para todas as contas' )
aAdd( aHlpPor, 'do Sigactb.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_CTLALU", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a classificacao que sera' )
aAdd( aHlpPor, 'utilizada no Lalur' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_TPLALU", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe se o historico ira para o Lalur' )
aAdd( aHlpPor, '( Sim ou Nao)' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_LALHIR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe neste campo um código de Rateio' )
aAdd( aHlpPor, 'On-Line válido. Utilize <F3> para' )
aAdd( aHlpPor, 'selecionar.' )
aAdd( aHlpPor, 'O código digitado aqui será usado no' )
aAdd( aHlpPor, 'lançamento contábil para gerar um rateio' )
aAdd( aHlpPor, 'de Custos -> Centro de Custo, Item' )
aAdd( aHlpPor, 'Contábil ou Classe de Valor. O rateio' )
aAdd( aHlpPor, 'gerado a partir desta conta, repetirá' )
aAdd( aHlpPor, 'esta conta por todas as linhas geradas,' )
aAdd( aHlpPor, 'variando somente as entidades de Custo' )
aAdd( aHlpPor, 'gerencial (Centro de Custo, Item' )
aAdd( aHlpPor, 'Contábil e Classe de Valor). Só será' )
aAdd( aHlpPor, 'permitida a digitação de contas com' )
aAdd( aHlpPor, 'rateio na última linha do lançamento' )
aAdd( aHlpPor, 'contábil. Ao efetuar um lançamento' )
aAdd( aHlpPor, 'contábil de partida dobrada com contas' )
aAdd( aHlpPor, 'que possuam este campo preenchido, o' )
aAdd( aHlpPor, 'sistema irá considerar a PRIMEIRA conta' )
aAdd( aHlpPor, 'digitada para montar o rateio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_RATEIO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'É a Conta "Estourada". Alguns contadores' )
aAdd( aHlpPor, 'classificam como contas "estouradas"' )
aAdd( aHlpPor, 'aquelas que estão com saldo contrário à' )
aAdd( aHlpPor, 'sua condição normal.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_ESTOUR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica um “apelido” para a conta (que' )
aAdd( aHlpPor, 'poderá conter letras ou números) e que' )
aAdd( aHlpPor, 'poderá ser utilizado na impressão dos' )
aAdd( aHlpPor, 'seguintes relatórios:' )
aAdd( aHlpPor, '- Diário Contábil' )
aAdd( aHlpPor, '- Razão Contábil' )
aAdd( aHlpPor, 'Obs: O lançamento contábil nunca será' )
aAdd( aHlpPor, 'feito por este código.' )
aAdd( aHlpPor, 'Ao selecionar um dos relatórios' )
aAdd( aHlpPor, 'indicados, coloque na pergunta "Imprime' )
aAdd( aHlpPor, 'Cod Conta?" a opção "Impressão".' )
aAdd( aHlpPor, 'O código de impressão não é um' )
aAdd( aHlpPor, 'aglutinador de contas contábeis. Este' )
aAdd( aHlpPor, 'campo substitui o código original da' )
aAdd( aHlpPor, 'conta (CT1_CONTA) na impressão dos' )
aAdd( aHlpPor, 'relatórios citados.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_CODIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a conta contábil dever sofrer' )
aAdd( aHlpPor, 'ajuste por inflação.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_AJ_INF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Define se aceita as outras informações' )
aAdd( aHlpPor, 'contábeis a débito ou a crédito.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_ACATIV", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Define se as outras informações' )
aAdd( aHlpPor, 'contábeis a débito ou a crédito serão' )
aAdd( aHlpPor, 'obrigatórias.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_ATOBRG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Define se aceita a entidade contábil 05' )
aAdd( aHlpPor, 'á debito ou a crédito.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_ACET05", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Define se a entidade contábil 05 a' )
aAdd( aHlpPor, 'débito ou a crédito serão obrigatórias.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_05OBRG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica a classificação da conta a ser' )
aAdd( aHlpPor, 'utilizada na geração do meio magnético' )
aAdd( aHlpPor, 'Manad.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_INDNAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica a natureza da conta contábil,' )
aAdd( aHlpPor, 'conforme as opções abaixo. Será uti-' )
aAdd( aHlpPor, 'lizado no SPED Contábil.' )
aAdd( aHlpPor, '01-Conta do Ativo' )
aAdd( aHlpPor, '02-Conta do Passivo' )
aAdd( aHlpPor, '03-Patrimônio Líquido' )
aAdd( aHlpPor, '04-Conta de Resultado' )
aAdd( aHlpPor, '05-Conta de Compensação' )
aAdd( aHlpPor, '09-Outras' )
aHlpEng := {}
aAdd( aHlpEng, 'Indica a natureza da conta contábil,' )
aAdd( aHlpEng, 'conforme as opções abaixo. Será uti-' )
aAdd( aHlpEng, 'lizado no SPED Contábil.' )
aAdd( aHlpEng, '01-Conta do Ativo' )
aAdd( aHlpEng, '02-Conta do Passivo' )
aAdd( aHlpEng, '03-Patrimônio Líquido' )
aAdd( aHlpEng, '04-Conta de Resultado' )
aAdd( aHlpEng, '05-Conta de Compensação' )
aAdd( aHlpEng, '09-Outras' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Indica a natureza da conta contábil,' )
aAdd( aHlpSpa, 'conforme as opções abaixo. Será uti-' )
aAdd( aHlpSpa, 'lizado no SPED Contábil.' )
aAdd( aHlpSpa, '01-Conta do Ativo' )
aAdd( aHlpSpa, '02-Conta do Passivo' )
aAdd( aHlpSpa, '03-Patrimônio Líquido' )
aAdd( aHlpSpa, '04-Conta de Resultado' )
aAdd( aHlpSpa, '05-Conta de Compensação' )
aAdd( aHlpSpa, '09-Outras' )

PutHelp( "PCT1_NTSPED", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se a Atividade 01 aceitara' )
aAdd( aHlpPor, 'lançamentos. 1=Sim 2=Nao.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar se a Atividade 01 aceitara' )
aAdd( aHlpEng, 'lançamentos. 1=Sim 2=Nao.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar se a Atividade 01 aceitara' )
aAdd( aHlpSpa, 'lançamentos. 1=Sim 2=Nao.' )

PutHelp( "PCT1_ACAT01", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se a Atividade 01 é obriga' )
aAdd( aHlpPor, 'toria. 1=Sim 2=Nao.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar se a Atividade 01 é obriga' )
aAdd( aHlpEng, 'toria. 1=Sim 2=Nao.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar se a Atividade 01 é obriga' )
aAdd( aHlpSpa, 'toria. 1=Sim 2=Nao.' )

PutHelp( "PCT1_AT01OB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se a Atividade 02 aceitara' )
aAdd( aHlpPor, 'lançamentos. 1=Sim 2=Nao.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar se a Atividade 02 aceitara' )
aAdd( aHlpEng, 'lançamentos. 1=Sim 2=Nao.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar se a Atividade 02 aceitara' )
aAdd( aHlpSpa, 'lançamentos. 1=Sim 2=Nao.' )

PutHelp( "PCT1_ACAT02", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se a Atividade 02 é obriga' )
aAdd( aHlpPor, 'toria. 1=Sim 2=Nao.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar se a Atividade 02 é obriga' )
aAdd( aHlpEng, 'toria. 1=Sim 2=Nao.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar se a Atividade 02 é obriga' )
aAdd( aHlpSpa, 'toria. 1=Sim 2=Nao.' )

PutHelp( "PCT1_AT02OB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se a Atividade 03 aceitara' )
aAdd( aHlpPor, 'lançamentos. 1=Sim 2=Nao.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar se a Atividade 03 aceitara' )
aAdd( aHlpEng, 'lançamentos. 1=Sim 2=Nao.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar se a Atividade 03 aceitara' )
aAdd( aHlpSpa, 'lançamentos. 1=Sim 2=Nao.' )

PutHelp( "PCT1_ACAT03", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se a Atividade 03 é obriga' )
aAdd( aHlpPor, 'toria. 1=Sim 2=Nao.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar se a Atividade 03 é obriga' )
aAdd( aHlpEng, 'toria. 1=Sim 2=Nao.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar se a Atividade 03 é obriga' )
aAdd( aHlpSpa, 'toria. 1=Sim 2=Nao.' )

PutHelp( "PCT1_AT03OB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se a Atividade 04 aceitara' )
aAdd( aHlpPor, 'lançamentos. 1=Sim 2=Nao.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar se a Atividade 04 aceitara' )
aAdd( aHlpEng, 'lançamentos. 1=Sim 2=Nao.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar se a Atividade 04 aceitara' )
aAdd( aHlpSpa, 'lançamentos. 1=Sim 2=Nao.' )

PutHelp( "PCT1_ACAT04", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se a Atividade 04 é obriga' )
aAdd( aHlpPor, 'toria. 1=Sim 2=Nao.' )
aHlpEng := {}
aAdd( aHlpEng, 'Informar se a Atividade 04 é obriga' )
aAdd( aHlpEng, 'toria. 1=Sim 2=Nao.' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Informar se a Atividade 04 é obriga' )
aAdd( aHlpSpa, 'toria. 1=Sim 2=Nao.' )

PutHelp( "PCT1_AT04OB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Prefixo da Conta Contabil. Constituido' )
aAdd( aHlpPor, 'pelos dois primeiros caracteres do' )
aAdd( aHlpPor, 'codigo da conta contabil' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PCT1_PREFIX", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

//
// Helps Tabela SC1
//
aHlpPor := {}
aAdd( aHlpPor, 'Código que identifica a filial da' )
aAdd( aHlpPor, 'empre-sa usuária do sistema.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_FILIAL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número da solicitação de compra.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_NUM    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Item da solicitação de compra.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_ITEM   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código identificador do material' )
aAdd( aHlpPor, 'solici-tado.' )
aAdd( aHlpPor, 'Tecla <F3> disponível.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_PRODUTO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Unidade  de medida indicada em todos' )
aAdd( aHlpPor, 'osmovimentos, desde compras até vendas.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_UM     ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade total de  material da' )
aAdd( aHlpPor, 'solicitação de compras. Caso esta' )
aAdd( aHlpPor, 'solicitação possuir saldo comprometido,' )
aAdd( aHlpPor, 'a quantidade não poderá ser inferior ao' )
aAdd( aHlpPor, 'saldo comprometido.' )
aAdd( aHlpPor, 'Caso exista fator de conversão entre as' )
aAdd( aHlpPor, 'unidades de medida a conversão é feita' )
aAdd( aHlpPor, 'automaticamente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_QUANT  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Segunda unidade de  medida  indicada' )
aAdd( aHlpPor, 'emtodos  os  movimentos, desde compras' )
aAdd( aHlpPor, 'atévendas.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_SEGUM  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade do material solicitada na' )
aAdd( aHlpPor, 'segunda unidade de medida.' )
aAdd( aHlpPor, 'Caso exista fator de conversão entre as' )
aAdd( aHlpPor, 'unidades de medida a conversão é feita' )
aAdd( aHlpPor, 'automaticamente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_QTSEGUM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor unitário do item a ser solicitado,' )
aAdd( aHlpPor, 'este valor é um valor estimado que serve' )
aAdd( aHlpPor, 'para reserva de valores nos orçamentos.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_VUNIT  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data prevista para a entrega do material' )
aAdd( aHlpPor, 'solicitado. Esta data informa para o' )
aAdd( aHlpPor, 'sistema quando o material estará' )
aAdd( aHlpPor, 'disponível para utilização. O módulo' )
aAdd( aHlpPor, 'PCP  utiliza esta data para determinar o' )
aAdd( aHlpPor, 'estoque do produto para alocação de' )
aAdd( aHlpPor, 'carga máquina ou projeção de estoques.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_DATPRF ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código  do Armazem no qual será' )
aAdd( aHlpPor, 'estocadoo produto.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_LOCAL  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Observaçöes a serem impressas  no' )
aAdd( aHlpPor, 'pedidode compras.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_OBS    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número da  ordem de produção para a' )
aAdd( aHlpPor, 'qualo  material  solicitado  será' )
aAdd( aHlpPor, 'destinado,caso o sistema identifique a' )
aAdd( aHlpPor, 'necessidadepor O.P.' )
aAdd( aHlpPor, 'Tecla <F3> disponível.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_OP     ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código  do  centro  de  custo onde' )
aAdd( aHlpPor, 'serãoalocadas as compras.' )
aAdd( aHlpPor, 'Tecla <F3> disponível.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_CC     ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta Contábil.' )
aAdd( aHlpPor, 'Tecla <F3> disponível.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_CONTA  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data da emissão da solicitação  de' )
aAdd( aHlpPor, 'com-pra.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_EMISSAO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Item da Conta Contábil' )
aAdd( aHlpPor, 'Tecla [F3] disponivel.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_ITEMCTA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número da cotação gerada' )
aAdd( aHlpPor, 'automaticamentepelo sistema.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_COTACAO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descrição do produto. O módulo de' )
aAdd( aHlpPor, 'compras utiliza esta informação para' )
aAdd( aHlpPor, 'identificação do material. Esta' )
aAdd( aHlpPor, 'funcionalidade é muito utíl para as' )
aAdd( aHlpPor, 'solicitações de material de consumo ou' )
aAdd( aHlpPor, 'imobilizado, quando o usuário não deseja' )
aAdd( aHlpPor, 'criar um código de produto para o mesmo,' )
aAdd( aHlpPor, 'desta forma, o usuário informa um código' )
aAdd( aHlpPor, 'de produto genérico ( note que este' )
aAdd( aHlpPor, 'produto somente deve ser utilizado para' )
aAdd( aHlpPor, 'esta finalidade ) e altera sua descrição' )
aAdd( aHlpPor, 'especificando o produto solicitado.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_DESCRI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o código do fornecedor deste' )
aAdd( aHlpPor, 'material. Caso informado o módulo de' )
aAdd( aHlpPor, 'compras somente realizará a cotação de' )
aAdd( aHlpPor, 'produto para este fornecedor.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_FORNECE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a loja do fornecedor. Para' )
aAdd( aHlpPor, 'maiores informações consulte a ajuda do' )
aAdd( aHlpPor, 'campo C1_FORNECE.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_LOJA   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número do pedido de compra que atendeu' )
aAdd( aHlpPor, 'asolicitação.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_PEDIDO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Solicitante.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_SOLICIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número do ítem do pedido de compra.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_ITEMPED", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade já pedida do material' )
aAdd( aHlpPor, 'solici-tado.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_QUJE   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Flag para transmissão.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_TX     ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Flag para SC.s marcadas.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_OK     ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Identificador para rastreamento da' )
aAdd( aHlpPor, 'Cotação.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_IDENT  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o produto solicitado será' )
aAdd( aHlpPor, 'Importado (pedido efetuado pelo módulo' )
aAdd( aHlpPor, 'de Importação - SIGAEIC) ou Nacional (' )
aAdd( aHlpPor, 'pedido efetuado pelo módulo de Compras -' )
aAdd( aHlpPor, 'SIGACOM ).' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_IMPORT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Unidade requisitante.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_UNIDREQ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do comprador' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_CODCOMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a classificaçao de produto' )
aAdd( aHlpPor, 'quanto a importaçao. Esta informação é' )
aAdd( aHlpPor, 'utilizada somente para integração com o' )
aAdd( aHlpPor, 'módulo de importação. Caso seja' )
aAdd( aHlpPor, 'necessário utilize a tecla de consulta.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_CLASS  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do fabricante do material' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_FABR   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número de solicitaçao de importaçao' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_NUM_SI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Loja o fabricante do material' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_FABRLOJ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo da Ordem de Produção que gerou' )
aAdd( aHlpPor, 'estaSolicitação de Compra:' )
aAdd( aHlpPor, 'F - Firme' )
aAdd( aHlpPor, 'P - Prevista' )
aAdd( aHlpPor, '(Campo atualizado na abertura de' )
aAdd( aHlpPor, 'OP/MRP)' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_TPOP   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Grupo de compras do material' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_GRUPCOM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do usuário que efetuou a' )
aAdd( aHlpPor, 'solicitaçao.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_USER   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade já entregue na segunda' )
aAdd( aHlpPor, 'unidade de medida.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_QUJE2  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome da rotina que gerou a solicitaçao' )
aAdd( aHlpPor, 'de compras' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_ORIGEM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Classe de Valor Contábil. Digite um' )
aAdd( aHlpPor, 'código valido ou utilize <F3>.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_CLVL   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Flag indicatido do módulo PMS' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_PROJETO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do grupo da peca.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_CODGRP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Código do item.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_CODITE ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Número sequencial que identifica qual' )
aAdd( aHlpPor, 'programação do MRP gerou a solicitação' )
aAdd( aHlpPor, 'de compra.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_SEQMRP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Filial de entrega do item da solicitação' )
aAdd( aHlpPor, 'de compra.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_FILENT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Condição de Pagamento desejada, será' )
aAdd( aHlpPor, 'automaticamente definida como sendo esta' )
aAdd( aHlpPor, 'condição nas negociações com os' )
aAdd( aHlpPor, 'fornecedores.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_CONDPAG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar neste campo o Código do Plano' )
aAdd( aHlpPor, 'Orçamentário, a solicitação será' )
aAdd( aHlpPor, 'validada neste plano quanto ao orçado e' )
aAdd( aHlpPor, 'realizado. O sistema sempre inicializará' )
aAdd( aHlpPor, 'este campo com o plano padrão definido' )
aAdd( aHlpPor, 'no parâmetro MV_PLAPAD. No entanto o' )
aAdd( aHlpPor, 'usuário deverá informar o plano que' )
aAdd( aHlpPor, 'deseja efetuar a compra,' )
aAdd( aHlpPor, 'consequentemente efetuando a reserva dos' )
aAdd( aHlpPor, 'valores pré-definidos neste Plano.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_CODORCA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Solic. eliminado residuo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_RESIDUO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Quantidade Original.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_QTDORIG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de empenho (Dispensada, Tomada de' )
aAdd( aHlpPor, 'preço, Concorrência, Carta Convite,' )
aAdd( aHlpPor, 'Outra)' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_TIPOEMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o Preço Unitário do Produto.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_PRECO  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor total do item composto por valor' )
aAdd( aHlpPor, 'unitário multiplicado pela quantidade.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_TOTAL  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Espécime de empenho (Ordinário, Global,' )
aAdd( aHlpPor, 'estimativo).' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_ESPEMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Flag de aprovação ou rejeição da' )
aAdd( aHlpPor, 'solicitação de compra.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_APROV  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe qual moeda representa os valores' )
aAdd( aHlpPor, 'informados nessa solicitação de' )
aAdd( aHlpPor, 'Importação.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_MOEDA  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Gera Contratos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_GERACTR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o local de entrega.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_SIGLA  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Flag de Impressão' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_QTDREEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o fabricante do produto,' )
aAdd( aHlpPor, 'utilizar um fornecedor destacado como' )
aAdd( aHlpPor, 'fabricante no cadastro de fornecedores,' )
aAdd( aHlpPor, 'campo A2_FABRICA = 1.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_FABRICA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Projeto' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_PROJET ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Versão do Projeto' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_REVISA ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o fabricante do produto,' )
aAdd( aHlpPor, 'utilizar um fornecedor destacado como' )
aAdd( aHlpPor, 'fabricante no cadastro de fornecedores,' )
aAdd( aHlpPor, 'campo A2_FABRICA = 1.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_LOJFABR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Codigo da Tarefa' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_TAREFA ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Identificador do item de grade' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_ITEMGRD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sequencia de Empenho' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_TRT    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Identificador de grade no item' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_GRADE  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do Aprovador' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_NOMAPRO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Solicitação de Compra gerada pelo Modulo' )
aAdd( aHlpPor, 'de Gestao de Contratos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_FLAGGCT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de Solicitacao' )
aHlpEng := {}
aAdd( aHlpEng, 'Tipo de Solicitacao' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Tipo de Solicitacao' )

PutHelp( "PC1_TPSC   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Modalidade' )
aHlpEng := {}
aAdd( aHlpEng, 'Modalidade' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Modalidade' )

PutHelp( "PC1_MODAL  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo Modal' )
aHlpEng := {}
aAdd( aHlpEng, 'Tipo Modal' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Tipo Modal' )

PutHelp( "PC1_TPMOD  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Edital' )
aHlpEng := {}
aAdd( aHlpEng, 'Codigo do Edital' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Codigo do Edital' )

PutHelp( "PC1_CODED  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Numero Processo' )
aHlpEng := {}
aAdd( aHlpEng, 'Numero Processo' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Numero Processo' )

PutHelp( "PC1_NUMPR  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Codigo do Usuario que detem a marca da' )
aAdd( aHlpPor, 'geração da cotação em modo' )
aAdd( aHlpPor, 'multi-Usuario. Quando o usuario marca a' )
aAdd( aHlpPor, 'SC para gerar a cotação o C1_OK recebe a' )
aAdd( aHlpPor, 'marca e este campo recebe o codigo do' )
aAdd( aHlpPor, 'usuario que a marcou no momento. Após a' )
aAdd( aHlpPor, 'geração da cotação ao sair do menu o' )
aAdd( aHlpPor, 'campo tem seu conteúdo limpo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_USRCODE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a SC é urgente Sim ou Não.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_XURGENT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Grupo Aprovacao' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_XGRPAPR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Flag Envio para aprovador' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_WFE    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo SC' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_XTIPOSC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se a SC é urgente Sim ou Não.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_XSTATUS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Item contábil' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_XDIVIS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Prefixo da Conta Contabil' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PC1_PREFIX ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + SX3->X3_CAMPO + CRLF

cTexto += CRLF + "Final da Atualizacao" + " " + "Helps de Campos" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return {}


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuHlpXº Autor ³ TOTVS Protheus     º Data ³  24/05/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao dos Helps de Perguntas ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuHlpX1 - Gerado por EXPORDIC / Upd. V.4.7.2 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuHlpX1( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto  += "Inicio da Atualizacao" + " " + "Helps de Perguntas" + CRLF + CRLF

cTexto += CRLF + "Final da Atualizacao" + " " + "Helps de Perguntas" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return {}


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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ MyOpenSM0º Autor ³ TOTVS Protheus     º Data ³  24/05/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento abertura do SM0 modo exclusivo     ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ MyOpenSM0  - Gerado por EXPORDIC / Upd. V.4.7.2 EFS        ³±±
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
	MsgStop( "Não foi possível a abertura da tabela " + ;
	IIf( lShared, "de empresas (SM0).", "de empresas (SM0) de forma exclusiva." ), "ATENÇÃO" )
EndIf

Return lOpen


/////////////////////////////////////////////////////////////////////////////
