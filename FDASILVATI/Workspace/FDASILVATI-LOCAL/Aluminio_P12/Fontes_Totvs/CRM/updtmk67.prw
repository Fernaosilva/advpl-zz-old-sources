#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ UPDTMK67 บ Autor ณ TOTVS Protheus     บ Data ณ  14/03/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ UPDTMK67   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function UPDTMK67( cEmpAmb, cFilAmb )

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

		If lAuto
			If lOk
				MsgStop( "Atualiza็ใo Realizada.", "UPDTMK67" )
				dbCloseAll()
			Else
				MsgStop( "Atualiza็ใo nใo Realizada.", "UPDTMK67" )
				dbCloseAll()
			EndIf
		Else
			If lOk
				Final( "Atualiza็ใo Concluํda." )
			Else
				Final( "Atualiza็ใo nใo Realizada." )
			EndIf
		EndIf

		Else
			MsgStop( "Atualiza็ใo nใo Realizada.", "UPDTMK67" )

		EndIf

	Else
		MsgStop( "Atualiza็ใo nใo Realizada.", "UPDTMK67" )

	EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ TOTVS Protheus     บ Data ณ  14/03/2013 บฑฑ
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

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += "Empresa : " + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF

			oProcess:SetRegua1( 8 )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX6         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Dicionแrio de parโmetros" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX6( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza os helps                 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Helps de Campo" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuHlp( @cTexto )

			RpcClearEnv()

		Next nI

		If MyOpenSm0(.T.)

			cAux += Replicate( "-", 128 ) + CRLF
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += "LOG DA ATUALIZACAO DOS DICIONมRIOS" + CRLF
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
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX6 บ Autor ณ TOTVS Protheus     บ Data ณ  14/03/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX6 - Parโmetros    ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX6   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
	'MV_TMKPESQ'															, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	'Pesquisa rapida de clientes nao identificados'							, ; //X6_DESCRIC
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	'eletronicamente (URA)'													, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'.T.'																	, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'U'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

//
// Atualizando dicionแrio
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
		cTexto += "Foi incluํdo o parโmetro " + aSX6[nI][1] + aSX6[nI][2] + " Conte๚do [" + AllTrim( aSX6[nI][13] ) + "]"+ CRLF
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

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuHlp บ Autor ณ TOTVS Protheus     บ Data ณ  14/03/2013 บฑฑ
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
// Helps Tabela SA1
//
aHlpPor := {}
aAdd( aHlpPor, 'C๓digo que identifica a filial da' )
aAdd( aHlpPor, 'empre-sa usuแria do sistema.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_FILIAL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo  que  individualiza  cada  um dos' )
aAdd( aHlpPor, 'clientes da empresa. ษ complementado' )
aAdd( aHlpPor, 'pelo c๓digo da loja.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_COD    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_COD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo que identifica a loja do Cliente.' )
aAdd( aHlpPor, 'Permite que haja um controle das' )
aAdd( aHlpPor, 'opera็oes por loja.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_LOJA   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_LOJA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Pessoa Fisica/Juridica' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_PESSOA ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_PESSOA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome ou razใo social do cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_NOME   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_NOME" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'ษ o nome reduzido pelo qual o cliente ้' )
aAdd( aHlpPor, 'mais conhecido dentro da empresa.' )
aAdd( aHlpPor, 'Auxilia nas consultas e relat๓rios do' )
aAdd( aHlpPor, 'sistema.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_NREDUZ ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_NREDUZ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Endere็o do cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_END    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_END" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de Cliente :' )
aAdd( aHlpPor, 'Op็๕es Brasil (L,F,R,S,X):' )
aAdd( aHlpPor, 'L - Produtor Rural; F - Cons.Final;' )
aAdd( aHlpPor, 'R - Revendedor; S - ICMS Solidแrio sem' )
aAdd( aHlpPor, 'IPI na base; X - Exporta็ใo.' )
aAdd( aHlpPor, 'Outros Paํses :' )
aAdd( aHlpPor, 'Verificar op็๕es disponํveis' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_TIPO   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_TIPO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Unidade da federa็ใo do cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_EST    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_EST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o Estado do cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_ESTADO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_ESTADO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o codigo do municipio. No Brasil' )
aAdd( aHlpPor, '้ o c๓digo do IBGE de 5 digitos.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_COD_MUN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_COD_MUN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Municํpio do cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_MUN    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_MUN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Bairro do cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_BAIRRO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_BAIRRO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo de municํpios do IBGE' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_IBGE   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_IBGE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Campo utilizado para informar a natureza' )
aAdd( aHlpPor, 'do tํtulo, quando gerado, para o m๓dulo' )
aAdd( aHlpPor, 'financeiro.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_NATUREZ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_NATUREZ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo de endere็amento postal do' )
aAdd( aHlpPor, 'cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CEP    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CEP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo DDI do Paํs do Cliente.' )
aAdd( aHlpPor, 'Pressione [F3] para selecionar o DDI.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_DDI    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_DDI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do DDD do cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_DDD    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_DDD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero do telefone do cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_TEL    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_TEL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero do telex do cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_TELEX  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_TELEX" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero do FAX do cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_FAX    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_FAX" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Endere็o de cobran็a do cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_ENDCOB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_ENDCOB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Selecione  o  Pais  no  qual se' )
aAdd( aHlpPor, 'localizao Cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_PAIS   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_PAIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo do pais do cliente. Esta e a' )
aAdd( aHlpPor, 'descri็ใo proveniente do cadastro de' )
aAdd( aHlpPor, 'paises.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_PAISDES", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_PAISDES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Endere็o da central de compras do' )
aAdd( aHlpPor, 'cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_ENDREC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_ENDREC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Endere็o de entrega do cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_ENDENT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_ENDENT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Digite o CNPJ (Cadastro Nacional da' )
aAdd( aHlpPor, 'Pessoa Jurํdica) ou CPF  (Cadastro de' )
aAdd( aHlpPor, 'Pessoa Fํsica) do cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CGC    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CGC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do contato da empresa no cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CONTATO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CONTATO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero da inscri็ใo estadual do cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_INSCR  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_INSCR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'RG para pessoa fํsica, C้dula de' )
aAdd( aHlpPor, 'Cidadania, C้dula  de Estrangeiro ou' )
aAdd( aHlpPor, 'Cartใo de Identidade do Cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_PFISICA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_PFISICA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero da inscri็ใo municipal do' )
aAdd( aHlpPor, 'clien-te ou c๓digo do registro de' )
aAdd( aHlpPor, 'autonomo  sepessoa fํsica.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_INSCRM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_INSCRM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo  do  vendedor  responsแvel   pelo' )
aAdd( aHlpPor, 'cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_VEND   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_VEND" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Percentual apresentado  como  default na' )
aAdd( aHlpPor, 'tela do pedido para cแlculo de comissใo.' )
aAdd( aHlpPor, 'Tem  prioridade  sobre  o % informado no' )
aAdd( aHlpPor, 'cadastro de  vendedor, por้m nใo sobre o' )
aAdd( aHlpPor, '% informado no produto.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_COMIS  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_COMIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Regiใo de vendas que o cliente pertence.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_REGIAO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_REGIAO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo da conta contแbil onde devem  ser' )
aAdd( aHlpPor, 'lan็adas (via f๓rmula) as  movimenta็๕es' )
aAdd( aHlpPor, 'do cliente  na  integra็ใo contแbil,se' )
aAdd( aHlpPor, 'houver.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CONTA  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CONTA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do agente cobrador sugerido  como' )
aAdd( aHlpPor, 'primeira op็ใo para a distribui็ใo' )
aAdd( aHlpPor, 'automแtica dos tํtulos do cliente  para' )
aAdd( aHlpPor, 'a montagem de um border๔ de cobran็a.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_BCO1   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_BCO1" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do agente cobrador sugerido  como' )
aAdd( aHlpPor, 'segunda op็ใo para a distribui็ใo' )
aAdd( aHlpPor, 'automแtica dos tํtulos do cliente  para' )
aAdd( aHlpPor, 'a montagem de um border๔ de cobran็a.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_BCO2   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_BCO2" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do agente cobrador sugerido  como' )
aAdd( aHlpPor, 'terceira op็ใo para a distribui็ใo' )
aAdd( aHlpPor, 'automแtica dos tํtulos do cliente para' )
aAdd( aHlpPor, 'a montagem de um border๔ de cobran็a.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_BCO3   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_BCO3" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do agente cobrador sugerido  como' )
aAdd( aHlpPor, 'quarta op็ใo para a distribui็ใo' )
aAdd( aHlpPor, 'automแtica dos tํtulos do cliente para a' )
aAdd( aHlpPor, 'montagem de um border๔ de cobran็a.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_BCO4   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_BCO4" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do agente cobrador sugerido  como' )
aAdd( aHlpPor, 'quinta op็ใo para a distribui็ใo' )
aAdd( aHlpPor, 'automแtica dos tํtulos do cliente para a' )
aAdd( aHlpPor, 'montagem de um border๔ de cobran็a.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_BCO5   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_BCO5" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo da transportadora padrใo para  a' )
aAdd( aHlpPor, 'remessa de mercadorias para o cliente.' )
aAdd( aHlpPor, 'Este campo ้ sugerido por ocasiใo da' )
aAdd( aHlpPor, 'digita็ใo do pedido de venda.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_TRANSP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_TRANSP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de frete do cliente.' )
aAdd( aHlpPor, 'C = CIF   F = FOB' )
aAdd( aHlpPor, 'Campo Informativo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_TPFRET ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_TPFRET" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo da condi็ใo de pagamento  padrใo' )
aAdd( aHlpPor, 'para o cliente. Sugerido por ocasiใo do' )
aAdd( aHlpPor, 'pedido.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_COND   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_COND" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Percentual de desconto padrใo  concedido' )
aAdd( aHlpPor, 'ao cliente como sugestใo a cada' )
aAdd( aHlpPor, 'faturamento.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_DESC   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_DESC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Prioridade de atendimento do cliente' )
aAdd( aHlpPor, 'face sua contribui็ใo com a empresa.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_PRIOR  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_PRIOR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Grau de Risco na aprova็ใo do Cr้dito do' )
aAdd( aHlpPor, 'Cliente em Pedidos de Venda (A,B,C,D,E):' )
aAdd( aHlpPor, 'A: Cr้dito Ok;' )
aAdd( aHlpPor, 'B,C e D: Libera็ใo definida atrav้s dos' )
aAdd( aHlpPor, 'parโmetros: MV_RISCO(B,C,D);' )
aAdd( aHlpPor, 'E: Libera็ใo manual;' )
aAdd( aHlpPor, 'Z: Libera็ใo atrav้s de integra็ใo com' )
aAdd( aHlpPor, 'software de terceiro.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_RISCO  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_RISCO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Limite de cr้dito estabelecido para o' )
aAdd( aHlpPor, 'cliente. Valor armazenado na moeda forte' )
aAdd( aHlpPor, 'definida no campo A1_MOEDALC. Default' )
aAdd( aHlpPor, 'moeda 2.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_LC     ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_LC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de vencimento do limite de cr้dito.' )
aAdd( aHlpPor, 'O sistema bloqueia os pedidos  quando a' )
aAdd( aHlpPor, 'data do limite de cr้dito estiver' )
aAdd( aHlpPor, 'expirada.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_VENCLC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_VENCLC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Classe do Cliente. Esta informa็ใo ้' )
aAdd( aHlpPor, 'utilizada na avalia็ใo de cr้dito. A' )
aAdd( aHlpPor, 'classe fornece uma forma de avalia็ใo' )
aAdd( aHlpPor, 'do LC por pedido de venda.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CLASSE ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CLASSE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Limite de credito secundario.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_LCFIN  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_LCFIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Moeda do controle de credito' )
aAdd( aHlpPor, 'Cadastrando zero, serแ usada a moeda' )
aAdd( aHlpPor, 'cadastrada no parโmetro MV_MCUSTO (Moeda' )
aAdd( aHlpPor, 'forte).' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_MOEDALC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_MOEDALC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do maior saldo devedor do' )
aAdd( aHlpPor, 'cliente.Altera automaticamente com base' )
aAdd( aHlpPor, 'no saldoda  carteira de tํtulos. Valor' )
aAdd( aHlpPor, 'armazena-do na moeda forte definida no' )
aAdd( aHlpPor, 'campo     A1_MOEDALC.Default moeda 2.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_MSALDO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_MSALDO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor da maior compra do cliente na' )
aAdd( aHlpPor, 'em-presa. Este  campo  ้ calculado com' )
aAdd( aHlpPor, 'basenas notas fiscais ou tํtulos' )
aAdd( aHlpPor, 'implantadosValor armazenado na moeda' )
aAdd( aHlpPor, 'forte definidano parโmetro MV_MCUSTO.' )
aAdd( aHlpPor, 'Default moeda 2.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_MCOMPRA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_MCOMPRA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'M้dia de atrasos (em dias)  dos' )
aAdd( aHlpPor, 'tํtulosquitados pelo cliente. O sistema' )
aAdd( aHlpPor, 'recal-cula este campo a cada baixa com' )
aAdd( aHlpPor, 'base noatraso do tํtulo e no  campo' )
aAdd( aHlpPor, 'n๚mero  depagamentos (A1_NROPAG).' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_METR   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_METR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data da primeira  compra  do  cliente.' )
aAdd( aHlpPor, 'Osistema atualiza este campo por' )
aAdd( aHlpPor, 'ocasiใoda  emissใo  da primeira  nota' )
aAdd( aHlpPor, 'fiscal ouinclusใo  do tํtulo. Para' )
aAdd( aHlpPor, 'clientes anti-gos deve ser informado na' )
aAdd( aHlpPor, 'implanta็ใo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_PRICOM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_PRICOM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data da ๚ltima compra do cliente na' )
aAdd( aHlpPor, 'empresa.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_ULTCOM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_ULTCOM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero de compras efetuadas pelo' )
aAdd( aHlpPor, 'clientena empresa. O  sistema  soma' )
aAdd( aHlpPor, 'automแtica-mente um a cada pedido de' )
aAdd( aHlpPor, 'venda.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_NROCOM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_NROCOM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Formula para cแlculo da proxima Visita' )
aAdd( aHlpPor, 'ao cliente. A Formula deve retornar uma' )
aAdd( aHlpPor, 'data valida.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_FORMVIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_FORMVIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Intervalo de dias que o cliente deve' )
aAdd( aHlpPor, 'servisitado pelo vendedor responsแvel.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_TEMVIS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_TEMVIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data da ๚ltima  visita  do  vendedor' )
aAdd( aHlpPor, 'aocliente. Campo informativo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_ULTVIS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_ULTVIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tempo a ser considerado para a Visita' )
aAdd( aHlpPor, 'do Representante Comercial. Este serแ o' )
aAdd( aHlpPor, 'tempo que o sistema irแ alocar para o' )
aAdd( aHlpPor, 'Representante Comercial efetuar a' )
aAdd( aHlpPor, 'visita.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_TMPVIS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_TMPVIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tempo Padrใo de deslocamento. Serแ' )
aAdd( aHlpPor, 'considerado na Aloca็ใo do Tecnico e na' )
aAdd( aHlpPor, 'Aloca็ใo do Vendedor.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_TMPSTD ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_TMPSTD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Classifica็ใo de Vendas para o Cliente,' )
aAdd( aHlpPor, 'segundo criterios da curva ABC.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CLASVEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CLASVEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo da mensagem padrใo a ser' )
aAdd( aHlpPor, 'listadapara o cliente na nota fiscal.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_MENSAGE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_MENSAGE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Saldo em valor dos tํtulos em aberto' )
aAdd( aHlpPor, 'docliente no contas a receber.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_SALDUP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_SALDUP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o cliente recolhe ou nao o' )
aAdd( aHlpPor, 'ISS. Se recolher deverแ ser preenchido' )
aAdd( aHlpPor, "com 'S', caso contrแrio deverแ ser" )
aAdd( aHlpPor, "preenchido com 'N' ou branco." )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_RECISS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_RECISS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Saldo dos  Pedidos de  Venda  liberados' )
aAdd( aHlpPor, 'sem bloqueio no Cr้dito (na Moeda cadas' )
aAdd( aHlpPor, 'trada no campo A1_MOEDALC).' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_SALPEDL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_SALPEDL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero de pagamentos do cliente. O' )
aAdd( aHlpPor, 'sis-tema utiliza este campo para' )
aAdd( aHlpPor, 'calcular  am้dia de atraso do cliente. A' )
aAdd( aHlpPor, 'cada paga-mento efetuado soma-se um.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_NROPAG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_NROPAG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Flag  para  transfer๊ncias  de' )
aAdd( aHlpPor, 'arquivosentre mแquinas nใo interligadas' )
aAdd( aHlpPor, 'de novosregistros  cadastrados.' )
aAdd( aHlpPor, '(Disponํvel  naversใo 2.0).' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_TRANSF ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_TRANSF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do cliente na SUFRAMA.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_SUFRAMA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_SUFRAMA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Somat๓ria dos valores em atraso  levando' )
aAdd( aHlpPor, 'em considera็ใo o n๚mero de dias' )
aAdd( aHlpPor, 'definidos no risco do cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_ATR    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_ATR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor  total  da carteira  de  pedido' )
aAdd( aHlpPor, 'docliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_VACUM  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_VACUM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Saldo dos Pedidos de Venda em aberto' )
aAdd( aHlpPor, '(namoeda cadastrada no campo A1_MOEDALC)' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_SALPED ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_SALPED" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero de tํtulos protestados  do' )
aAdd( aHlpPor, 'cliente. Campo informativo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_TITPROT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_TITPROT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data do ๚ltimo tํtulo protestado do' )
aAdd( aHlpPor, 'cliente. Campo informativo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_DTULTIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_DTULTIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero de cheques devolvidos do cliente.' )
aAdd( aHlpPor, 'Deve ser informado pelo usuแrio. ษ' )
aAdd( aHlpPor, 'apresentado por ocasiใo da libera็ใo de' )
aAdd( aHlpPor, 'cr้dito. Campo informativo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CHQDEVO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CHQDEVO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Maior atraso do cliente para o' )
aAdd( aHlpPor, 'pagamentode um  tํtulo. O sistema' )
aAdd( aHlpPor, 'atualiza  estecampo automaticamente com' )
aAdd( aHlpPor, 'base nas  bai-xas de tํtulos. Campo' )
aAdd( aHlpPor, 'expresso em n๚merode dias.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_MATR   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_MATR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data do ๚ltimo cheque devolvido   do' )
aAdd( aHlpPor, 'cliente. Campo informativo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_DTULCHQ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_DTULCHQ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor da maior duplicata do  cliente' )
aAdd( aHlpPor, 'naempresa. Valor armazenado na moeda' )
aAdd( aHlpPor, 'fortedefinida no parโmetro MV_MCUSTO.' )
aAdd( aHlpPor, 'Defaultmoeda 2.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_MAIDUPL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_MAIDUPL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tabela padrใo  do  pre็o de venda do' )
aAdd( aHlpPor, 'ca-dastro de produtos para o cliente.' )
aAdd( aHlpPor, 'Suge-rido pelo sistema na digita็ใo  do' )
aAdd( aHlpPor, 'pedi-do.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_TABELA ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_TABELA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Se o ISS estiver embutido no pre็o,' )
aAdd( aHlpPor, 'informar "S", se desejar incluir o ISS' )
aAdd( aHlpPor, 'no total da NF, informar "N".' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_INCISS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_INCISS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Saldo das duplicatas do cliente na' )
aAdd( aHlpPor, 'moedacadastrada no campo A1_MOEDALC.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_SALDUPM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_SALDUPM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Pagamentos feitos com Atraso.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_PAGATR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_PAGATR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo da atividade que o cliente' )
aAdd( aHlpPor, 'pertence. Possibilita a emissใo de' )
aAdd( aHlpPor, 'relat๓rios e consultas por este campo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_ATIVIDA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_ATIVIDA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Cargo do Contato Comercial' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CARGO1 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CARGO1" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Cargo do Contato CPD' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CARGO2 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CARGO2" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Cargo do Contato Contas a Receber' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CARGO3 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CARGO3" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Alํquota de Imposto de Renda Retido  na' )
aAdd( aHlpPor, 'Fonte.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_ALIQIR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_ALIQIR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo da Franquia Responsavel' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_SUPER  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_SUPER" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do Representante Tecnico' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_RTEC   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_RTEC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Observa็๕es referente ao cliente' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_OBSERV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_OBSERV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Neste local poderแ ser informado o' )
aAdd( aHlpPor, 'n๚me-ro do RG do cliente para controle' )
aAdd( aHlpPor, 'de    cheques pr้ datados no m๓dulo' )
aAdd( aHlpPor, 'SIGALOJA.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_RG     ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_RG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar  se  deve  calcular  ou  nใo o' )
aAdd( aHlpPor, 'desconto de 7% para clientes com c๓digo' )
aAdd( aHlpPor, 'SUFRAMA.' )
aAdd( aHlpPor, 'VALIDAวฤO:' )
aAdd( aHlpPor, '(N) - Nใo efetua o cแlculo do desconto' )
aAdd( aHlpPor, 'SUFRAMA' )
aAdd( aHlpPor, '(Branco),(S) - Calcula o Desconto de' )
aAdd( aHlpPor, 'Pis, Cofins e ICMS, dependendo da' )
aAdd( aHlpPor, 'configura็ใo no cadastro do produto.' )
aAdd( aHlpPor, '(I) - Calcula o desconto apenas' )
aAdd( aHlpPor, 'referente ao ICMS, nใo calculando o' )
aAdd( aHlpPor, 'desconto para Pis e Cofins, tamb้m' )
aAdd( aHlpPor, 'dependendo da configura็ใo no cadastro' )
aAdd( aHlpPor, 'do produto para permitir o cแlculo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CALCSUF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CALCSUF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Neste campo poderแ ser informada a data' )
aAdd( aHlpPor, 'de nascimento do cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_DTNASC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_DTNASC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Saldo de Pedidos de Venda liberados com' )
aAdd( aHlpPor, 'bloqueio no Cr้dito (na moeda' )
aAdd( aHlpPor, 'cadastradano campo A1_MOEDALC)' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_SALPEDB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_SALPEDB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Este campo deve ser usado para informar' )
aAdd( aHlpPor, 'para qual cliente deve ser faturada a' )
aAdd( aHlpPor, 'nota fiscal.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CLIFAT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CLIFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Grupo de tributa็ใo para tratamento em' )
aAdd( aHlpPor, 'exce็ใo fiscal.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_GRPTRIB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_GRPTRIB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Bairro de cobran็a' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_BAIRROC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_BAIRROC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Cep de cobran็a' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CEPC   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CEPC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Municipio de cobran็a' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_MUNC   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_MUNC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Estado de cobran็a' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_ESTC   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_ESTC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Cep de entrega' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CEPE   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CEPE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Bairro de entrega' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_BAIRROE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_BAIRROE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Municipio de entrega' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_MUNE   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_MUNE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Estado de Entrega' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_ESTE   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_ESTE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Determina qual o 1o. segmento de neg๓cio' )
aAdd( aHlpPor, 'da empresa.' )
aAdd( aHlpPor, 'Pressione [F3] para escolher o segmento.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_SATIV1 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_SATIV1" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo da Atividade do Segmento 1' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_DSATIV1", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_DSATIV1" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Determina qual o 2o. segmento de neg๓cio' )
aAdd( aHlpPor, 'da empresa.' )
aAdd( aHlpPor, 'Pressione [F3] para escolher o segmento.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_SATIV2 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_SATIV2" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o Codigo do Pais segundo tabela' )
aAdd( aHlpPor, 'do Banco Central do Brasil' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CODPAIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CODPAIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo da atividade do segmento 2.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_DSATIV2", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_DSATIV2" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o principal ramo de atividade do' )
aAdd( aHlpPor, 'cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_TPESSOA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_TPESSOA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓d. da Localidade do municํpio' )
aAdd( aHlpPor, 'referente เ Zona Franca de Manaus e มrea' )
aAdd( aHlpPor, 'de Livre Com้rcio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CODLOC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CODLOC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de Escritura็ใo para o ISSQN de' )
aAdd( aHlpPor, 'Porto Alegre/RS.' )
aAdd( aHlpPor, '01=Outro Tipo - Receita Bruta;' )
aAdd( aHlpPor, '02=Ag๊ncia de Publicidade e Propaganda;' )
aAdd( aHlpPor, '03=Ag๊ncia de Viagem e Operadora de' )
aAdd( aHlpPor, 'Turismo;' )
aAdd( aHlpPor, '04=Substituto Tributแrio Nใo Prestador' )
aAdd( aHlpPor, 'de Servi็os - Seg./Cia.A้rea;' )
aAdd( aHlpPor, '05=ำrgใo da Administra็ใo P๚blica;' )
aAdd( aHlpPor, '07=Sociedade de Profissionais;' )
aAdd( aHlpPor, '08=Tแxi e Transporte Escolar;' )
aAdd( aHlpPor, '09=Regime Especial - Banco/Financeira/' )
aAdd( aHlpPor, 'Corretora;' )
aAdd( aHlpPor, '10=Equipamento Emissor de Cupom Fiscal;' )
aAdd( aHlpPor, '11=Constru็ใo Civil / Incorpora็ใo' )
aAdd( aHlpPor, 'Imobiliแria;' )
aAdd( aHlpPor, '12=Entidade Imune / Isenta;' )
aAdd( aHlpPor, '14=Regime de Estimativa;' )
aAdd( aHlpPor, '15=Receita Bruta com redu็ใo de Base' )
aAdd( aHlpPor, 'de Cแlculo;' )
aAdd( aHlpPor, '16=Simples Nacional;' )
aAdd( aHlpPor, '17=Planos de sa๚de;' )
aAdd( aHlpPor, '18=Sal๕es de beleza, barbearias e' )
aAdd( aHlpPor, 'cong๊neres;' )
aAdd( aHlpPor, '19=Escrit๓rio de Contabilidade - Simples' )
aAdd( aHlpPor, 'Nacional.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_TPISSRS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_TPISSRS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Determina qual o 3o. segmento de neg๓cio' )
aAdd( aHlpPor, 'da empresa.' )
aAdd( aHlpPor, 'Pressione [F3] para escolher o segmento.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_SATIV3 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_SATIV3" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo da atividade do segmento 3.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_DSATIV3", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_DSATIV3" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Determina qual o 4o. segmento de negocio' )
aAdd( aHlpPor, 'da empresa.' )
aAdd( aHlpPor, 'Pressione [F3] para escolher o segmento.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_SATIV4 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_SATIV4" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo da atividade do segmento 4.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_DSATIV4", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_DSATIV4" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Determina qual o 5o. segmento de negocio' )
aAdd( aHlpPor, 'da empresa.' )
aAdd( aHlpPor, 'Pressione [F3] para escolher o segmento.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_SATIV5 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_SATIV5" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo da atividade do segmento 5.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_DSATIV5", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_DSATIV5" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Determina qual o 6o. segmento de negocio' )
aAdd( aHlpPor, 'da empresa.' )
aAdd( aHlpPor, 'Pressione [F3] para escolher o segmento.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_SATIV6 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_SATIV6" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo da atividade do segmento 6.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_DSATIV6", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_DSATIV6" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Determina qual o 7o. segmento de neg๓cio' )
aAdd( aHlpPor, 'da empresa.' )
aAdd( aHlpPor, 'Pressione [F3] para escolher o segmento.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_SATIV7 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_SATIV7" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo da atividade do segmento 7.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_DSATIV7", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_DSATIV7" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Determina qual o 8o. segmento de neg๓cio' )
aAdd( aHlpPor, 'da empresa.' )
aAdd( aHlpPor, 'Pressione [F3] para escolher o segmento.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_SATIV8 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_SATIV8" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo do atividade do segmento 8.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_DSATIV8", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_DSATIV8" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo utilizado pelo sistema para o' )
aAdd( aHlpPor, 'controle de campos do tipo "memo" (SYP).' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CODMARC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CODMARC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Selecione o Agente recebedor de comissao' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CODAGE ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CODAGE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica a marca็ใo a ser impressas nos' )
aAdd( aHlpPor, 'documentos da exporta็ใo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_VM_MARC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_VM_MARC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o percentual a ser pago de comis' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_COMAGE ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_COMAGE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Selecione o tipo de cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_TIPCLI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_TIPCLI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'E-Mail do Cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_EMAIL  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_EMAIL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Selecione o porto/aeroporto (destino que' )
aAdd( aHlpPor, 'atende o cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_DEST_1 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_DEST_1" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Selecione o porto/aeroporto (destino)' )
aAdd( aHlpPor, 'que atende o cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_DEST_2 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_DEST_2" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do municํpio utilizado para a' )
aAdd( aHlpPor, 'Zona Franca de Manaus e แrea de Livre' )
aAdd( aHlpPor, 'Com้rcio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CODMUN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CODMUN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Home-Page do Cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_HPAGE  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_HPAGE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Selecione o porto/aeroporto (destino)' )
aAdd( aHlpPor, 'que atende o cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_DEST_3 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_DEST_3" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Cadastro brasileiro de ocupa็๕es.' )
aAdd( aHlpPor, 'Informado para clientes pessoa fํsica.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CBO    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CBO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Cadastro Nacional de Atividades' )
aAdd( aHlpPor, 'Econ๔micas. Informado para clientes' )
aAdd( aHlpPor, 'pessoa jurํdica. Utilizado para atender' )
aAdd( aHlpPor, 'a Resolu็ใo Normativa 117 25/09/2005 no' )
aAdd( aHlpPor, 'm๓dulo Plano de Sa๚de' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CNAE   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CNAE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Selecione a condi็ใo de pagamento padrใo' )
aAdd( aHlpPor, 'para o cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CONDPAG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CONDPAG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Selecione a condi็ใo de pagamento padrใo' )
aAdd( aHlpPor, 'para o cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_DIASPAG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_DIASPAG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ao da condi็ao de pagamento' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_DESCPAG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_DESCPAG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Observa็๕es Gerais' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_OBS    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_OBS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Agregador para gera็ใo da Nota Fiscal.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_AGREG  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_AGREG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Observa็๕es relativas ao cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_VM_OBS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_VM_OBS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Link para campo memo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CODHIST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CODHIST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Campo para tratamento de efetiva็ใo de' )
aAdd( aHlpPor, 'cแlculo ou nใo de INSS nos tํtulos deste' )
aAdd( aHlpPor, 'cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_RECINSS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_RECINSS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Campo para tratamento de efetiva็ใo de' )
aAdd( aHlpPor, 'cแlculo ou nใo de COFINS nos tํtulos' )
aAdd( aHlpPor, 'deste cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_RECCOFI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_RECCOFI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Campo para tratamento de efetiva็ใo de' )
aAdd( aHlpPor, 'cแlculo ou nใo de CSLL nos tํtulos deste' )
aAdd( aHlpPor, 'cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_RECCSLL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_RECCSLL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Campo para tratamento de efetiva็ใo de' )
aAdd( aHlpPor, 'cแlculo ou nใo de PIS nos tํtulos deste' )
aAdd( aHlpPor, 'cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_RECPIS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_RECPIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Historico de atendimento' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_HISTMK ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_HISTMK" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o Tipo de Perํodo p/ fechamento' )
aAdd( aHlpPor, 'das duplicatas provisorias a serem efe-' )
aAdd( aHlpPor, 'tivadas no sistema para os clientes' )
aAdd( aHlpPor, 'periodicos.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_TIPPER ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_TIPPER" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Saldo acumulado dos titulos que inciden' )
aAdd( aHlpPor, 'no limite de credito secundario. O saldo' )
aAdd( aHlpPor, 'esta na moeda corrente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_SALFIN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_SALFIN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta Contแbil.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CONTAB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CONTAB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Saldo acumulado dos titulos que inciden' )
aAdd( aHlpPor, 'no limite de credito secundario. O saldo' )
aAdd( aHlpPor, 'esta na moeda forte.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_SALFINM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_SALFINM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Identificador se cliente utiliza' )
aAdd( aHlpPor, 'com้rcio eletr๔nico' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_B2B    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_B2B" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do grupo de clientes.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_GRPVEN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_GRPVEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Cliente conv๊nio (S/N).' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CLICNV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CLICNV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe neste campo o n๚mero da' )
aAdd( aHlpPor, 'inscri็ใo do produtor rural.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_INSCRUR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_INSCRUR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se esse cliente deve ser' )
aAdd( aHlpPor, 'bloqueado para o uso pelo sistema.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_MSBLQL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_MSBLQL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situa็ใo Front Loja.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_SITUA  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_SITUA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo da RA do aluno.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_NUMRA  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_NUMRA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sub C๓digo para gerar automaticamente a' )
aAdd( aHlpPor, 'partir deste campo o numero sequencial' )
aAdd( aHlpPor, 'do Codigo do Contribuinte.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_SUBCOD ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_SUBCOD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Regiใo do cliente. Teste' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CDRDES ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CDRDES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo da regiใo do cliente' )
aHlpEng := {}
aAdd( aHlpEng, 'Description of the customer region' )
aHlpSpa := {}
aAdd( aHlpSpa, 'Descripcion de la region del cliente' )

PutHelp( "PA1_REGDES ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_REGDES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo da filial de d้bito.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_FILDEB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_FILDEB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo de identifica็ใo do fornecedor' )
aAdd( aHlpPor, 'utilizado internamente pelo cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CODFOR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CODFOR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Codigo ABICS utilizado no C.O OIC.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_ABICS  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_ABICS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o Cliente receberแ o boleto,' )
aAdd( aHlpPor, 'enviado pelo banco, via email ou por via' )
aAdd( aHlpPor, 'normal. 1 = Sim, o Cliente receberแ o' )
aAdd( aHlpPor, 'boleto via email, ou, 2 = Nใo, o Cliente' )
aAdd( aHlpPor, 'receberแ o boleto por vias normais.' )
aAdd( aHlpPor, 'Salientamos que este dado estแ' )
aAdd( aHlpPor, 'relacionado ao CNAB e a disponibilidade' )
aAdd( aHlpPor, 'do servi็o por parte do banco conveniado' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_BLEMAIL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_BLEMAIL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo de Cliente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_TIPOCLI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_TIPOCLI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica o tipo do vinculo comercial do' )
aAdd( aHlpPor, 'participante com o emitente, caso' )
aAdd( aHlpPor, 'possua. Esta informa็ใo ้ utilizada no' )
aAdd( aHlpPor, 'relat๓rio Transfer Price e no arquivo' )
aAdd( aHlpPor, 'magn้tico do Audin.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_VINCULO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_VINCULO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data em que se iniciou o' )
aAdd( aHlpPor, 'vํnculo comercial do participante com o' )
aAdd( aHlpPor, 'emitente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_DTINIV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_DTINIV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a data em que se encerrou /' )
aAdd( aHlpPor, 'encerrarแ o vํnculo comercial do' )
aAdd( aHlpPor, 'participante com o emitente.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_DTFIMV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_DTFIMV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Endere็o de destino.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_LOCCONS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_LOCCONS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do Bairro de entrega' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CBAIRRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CBAIRRE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do Municipio de entrega' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CODMUNE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CODMUNE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nota de Perfil do cliente' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_PERFIL ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_PERFIL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tempo de locomocao ate o cliente' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_HRTRANS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_HRTRANS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Unidade de Venda' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_UNIDVEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_UNIDVEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Define o tipo de perfil diferenciado do' )
aAdd( aHlpPor, 'cliente. Quando habilitado, os chamados' )
aAdd( aHlpPor, 'do Service Desk deste cliente sใo' )
aAdd( aHlpPor, 'apresentados em destaque.' )
aAdd( aHlpPor, 'Utilizado apenas na rotina de Service' )
aAdd( aHlpPor, 'Desk do Call Center.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_TIPPRFL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_TIPPRFL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Define a data de validade para exibir' )
aAdd( aHlpPor, 'como cliente diferenciado. Se em branco,' )
aAdd( aHlpPor, 'nใo controla a data.' )
aAdd( aHlpPor, 'Utilizado na rotina de Service Desk do' )
aAdd( aHlpPor, 'Call Center.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_PRF_VLD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_PRF_VLD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Armazena o c๓digo do campo memo de' )
aAdd( aHlpPor, 'Observa็ใo do perfil diferenciado.' )
aAdd( aHlpPor, 'Utilizado na rotina de Service Desk do' )
aAdd( aHlpPor, 'Call Center.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_PRF_COD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_PRF_COD" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Observa็๕es que serใo exibidas quando o' )
aAdd( aHlpPor, 'perfil diferenciado estiver vแlido.' )
aAdd( aHlpPor, 'Utilizado na rotina de Service Desk do' )
aAdd( aHlpPor, 'Call Center.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_PRF_OBS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_PRF_OBS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Regime exclusivo do estado da Paraํba e' )
aAdd( aHlpPor, 'nใo estแ relacionado a mercadoria' )
aAdd( aHlpPor, 'vendida, mais sim ao tipo de cliente,' )
aAdd( aHlpPor, 'ele deve operar  exclusivamente com' )
aAdd( aHlpPor, 'vendas a consumidor final e estar' )
aAdd( aHlpPor, 'habilitado pelo fisco paraibano' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_REGPB  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_REGPB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Cliente Aderiu ao DDA ? D้bito Direto' )
aAdd( aHlpPor, 'Autorizado' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_USADDA ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_USADDA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o cliente ้ optante pelo' )
aAdd( aHlpPor, 'Regime de Apura็ใo do Simples/SC, para' )
aAdd( aHlpPor, 'apura็ใo do ICMS.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_SIMPLES", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_SIMPLES" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe se o endere็o do cliente usa uma' )
aAdd( aHlpPor, 'formatacao especifica, diferente do' )
aAdd( aHlpPor, 'padrใo (Logradouro, Num Complemento).' )
aAdd( aHlpPor, 'Ex: Endere็os de areas rurais, endere็os' )
aAdd( aHlpPor, 'da cidade dede Brasilia.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_ENDNOT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_ENDNOT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe se este produto deve respeitar o' )
aAdd( aHlpPor, 'valor mํnimo de reten็ใo de ISSQN.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_FRETISS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_FRETISS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do SIAFI que define o municํpio' )
aAdd( aHlpPor, 'do tomador de servi็os.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CODSIAF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CODSIAF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Contribuinte Tare ?' )
aAdd( aHlpPor, '1=Sim;' )
aAdd( aHlpPor, '2=Nใo' )
aAdd( aHlpPor, 'Esta op็ใo serve para indicar se cliente' )
aAdd( aHlpPor, 'tamb้m se enquadra no regime especial' )
aAdd( aHlpPor, 'TARE, pois quando for efetuada uma venda' )
aAdd( aHlpPor, 'de contribuinte TARE para outro tamb้m' )
aAdd( aHlpPor, 'contribuinte TARE, o c๓digo conforme' )
aAdd( aHlpPor, 'tabela da Portaria 384/01 deverแ ser 90,' )
aAdd( aHlpPor, 'independente do produto.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CTARE  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CTARE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o c๓digo do CEI.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CEINSS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CEINSS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Este campo informa se o modo de' )
aAdd( aHlpPor, 'abatimento do imposto ้ atrav้s de' )
aAdd( aHlpPor, 'cแlculo do sistema, efetua reten็ใo ou' )
aAdd( aHlpPor, 'nใo efetua reten็ใo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_ABATIMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_ABATIMP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe se o cliente ้ participante do' )
aAdd( aHlpPor, 'programa Fome Zero do Governo Federal.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_FOMEZER", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_FOMEZER" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o c๓digo do TimeKeeper.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_TIMEKEE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_TIMEKEE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sinaliza se o cliente encontra-se, em um' )
aAdd( aHlpPor, 'local de dificil acesso.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_TDA    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_TDA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Recolhe o FETHAB (1=Sim/2=Nใo).' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_RECFET ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_RECFET" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Complemnto do endere็o do cliente' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_COMPLEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_COMPLEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o cliente ้ contribuinte ou' )
aAdd( aHlpPor, 'nใo do ICMS em seu estado. Caso este' )
aAdd( aHlpPor, 'campo esteja configurado como 2-Nใo,' )
aAdd( aHlpPor, 'mesmo que o cliente possua Inscri็ใo' )
aAdd( aHlpPor, 'Estadual, ele serแ tratado como nใo' )
aAdd( aHlpPor, 'contribuinte do ICMS pelo sistema,' )
aAdd( aHlpPor, 'utilizando essa configura็ใo para' )
aAdd( aHlpPor, 'determinar a alํquota do ICMS durante  o' )
aAdd( aHlpPor, 'faturamento.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_CONTRIB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_CONTRIB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe se Cliente faz parte do' )
aAdd( aHlpPor, 'Incentivo' )
aAdd( aHlpPor, 'a Cultura.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_INCULT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_INCULT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o recolhimento do IRRF serแ' )
aAdd( aHlpPor, 'feito pelo cliente (1 = Sim) ou pelo' )
aAdd( aHlpPor, 'emitente do documento (2 = Nao).' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PA1_RECIRRF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "A1_RECIRRF" + CRLF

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
ฑฑบ Programa ณ MyOpenSM0บ Autor ณ TOTVS Protheus     บ Data ณ  14/03/2013 บฑฑ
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
