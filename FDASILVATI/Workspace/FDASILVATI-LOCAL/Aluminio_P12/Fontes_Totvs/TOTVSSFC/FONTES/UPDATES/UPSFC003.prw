#INCLUDE "PROTHEUS.CH"
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ UPSFC003 บ Autor ณ TOTVS Protheus     บ Data ณ  20/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ UPSFC003   - Gerado por COMPADIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function UPSFC003( cEmpAmb, cFilAmb )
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
				MsgStop( "Atualiza็ใo Realizada.", "UPSFC003" )
				dbCloseAll()
			Else
				MsgStop( "Atualiza็ใo nใo Realizada.", "UPSFC003" )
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
			MsgStop( "Atualiza็ใo nใo Realizada.", "UPSFC003" )

		EndIf

	Else
		MsgStop( "Atualiza็ใo nใo Realizada.", "UPSFC003" )

	EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ TOTVS Protheus     บ Data ณ  20/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da grava็ใo dos arquivos           ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSTProc    - Gerado por COMPADIC / Upd. V.4.10.6 EFS       ณฑฑ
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
			//ณAtualiza o dicionแrio SX3         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			FSAtuSX3( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SIX         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Dicionแrio de ํndices" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSIX( @cTexto )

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
			//ณAtualiza o dicionแrio SX6         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Dicionแrio de parโmetros" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX6( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX7         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Dicionแrio de gatilhos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX7( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SXA         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Dicionแrio de pastas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXA( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SXB         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Dicionแrio de consultas padrใo" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXB( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX9         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Dicionแrio de relacionamentos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX9( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX1         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Dicionแrio de perguntas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX1( @cTexto )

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
ฑฑบ Programa ณ FSAtuSX3 บ Autor ณ TOTVS Protheus     บ Data ณ  20/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX3 - Campos        ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX3   - Gerado por COMPADIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX3( cTexto )
Local aSX3      := {}
Local aCriaSX3  := {}
Local aEstrut   := {}
Local cAlias    := ""
Local cAliasAtu := ""
Local cMsg      := ""
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )
Local lGrupo    := .F.

aEstrut := { "X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", ;
             "X3_TITULO" , "X3_TITSPA" , "X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", ;
             "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  , ;
             "X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" , ;
             "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", ;
             "X3_PICTVAR", "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"   }

cTexto  += "Inicio da Atualizacao" + " SX3" + CRLF + CRLF

// Verifica se os campos de lote no pcp jแ possuem grupo
if SX3->( dbSeek( 'H6_LOTECTL' ) ) .AND. SX3->X3_GRPSXG == '068'
	lGrupo := .T.
Endif

aAdd( aSX3, { 'CY0', 'CY0_CDRF'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY0', 'CY0_DSRF'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY0', 'CY0_DSRF'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CY0', 'CY0_QTRF'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CY0', 'CY0_QTRT'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CY1', 'CY1_DSTB'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY1', 'CY1_DSTB'  , 'X3_RESERV' , Chr(151) + Chr(192) } )
aAdd( aSX3, { 'CY2', 'CY2_NRSQ'  , 'X3_PICTURE', '99999' } )
aAdd( aSX3, { 'CY2', 'CY2_DSRS'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY2', 'CY2_DSRS'  , 'X3_RESERV' , Chr(151) + Chr(192) } )
aAdd( aSX3, { 'CY2', 'CY2_VLRS'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CY3', 'CY3_CDIN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY3', 'CY3_CDINSO', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY3', 'CY3_DSINSO', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY3', 'CY3_DSINSO', 'X3_RELACAO', 'IF( !INCLUI,GetAdvFVal( "CYJ", "CYJ_DSIN", XFILIAL("CYJ")+CY3->CY3_CDINSO,1),"")' } )
aAdd( aSX3, { 'CY3', 'CY3_DSINSO', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CY4', 'CY4_IDMEPO', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY4', 'CY4_NRSQME', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY4', 'CY4_CDMQ'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY4', 'CY4_CDAC'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY4', 'CY4_CDRE'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY4', 'CY4_TPMV'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY4', 'CY4_NRORPO', 'X3_PICTURE', '' } )
aAdd( aSX3, { 'CY4', 'CY4_IDAT'  , 'X3_PICTURE', '9999999999' } )
aAdd( aSX3, { 'CY4', 'CY4_IDATQO', 'X3_PICTURE', '99999' } )
aAdd( aSX3, { 'CY4', 'CY4_NRTN'  , 'X3_PICTURE', '99999' } )
aAdd( aSX3, { 'CY4', 'CY4_QTTEPL', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CY4', 'CY4_QTPLAT', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CY4', 'CY4_QTPLUN', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CY5', 'CY5_IDMEPO', 'X3_PICTURE', '9999999999' } )
aAdd( aSX3, { 'CY5', 'CY5_CDMEPO', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY5', 'CY5_CDMQ'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY5', 'CY5_DSMQ'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY5', 'CY5_DSMQ'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CY5', 'CY5_NRTN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY5', 'CY5_QTTEPL', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CY8', 'CY8_IDMEPO', 'X3_PICTURE', '9999999999' } )
aAdd( aSX3, { 'CY8', 'CY8_IDMEPO', 'X3_PICTURE', '9999999999' } )
aAdd( aSX3, { 'CY8', 'CY8_DSMI'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY8', 'CY8_DSMI'  , 'X3_RESERV' , Chr(148) + Chr(128) } )
aAdd( aSX3, { 'CY8', 'CY8_CDIN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY8', 'CY8_DSXA'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY8', 'CY8_DSXA'  , 'X3_RESERV' , Chr(148) + Chr(128) } )
aAdd( aSX3, { 'CY8', 'CY8_DSMX'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY8', 'CY8_DSMX'  , 'X3_RESERV' , Chr(148) + Chr(128) } )
aAdd( aSX3, { 'CY8', 'CY8_VLPNMI', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CY8', 'CY8_VLPNMX', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CY8', 'CY8_DSSIMI', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY8', 'CY8_DSSIMI', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CY8', 'CY8_DSMSMI', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY8', 'CY8_DSMSMI', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CY8', 'CY8_RGBXA' , 'X3_USADO'  , Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) } )
aAdd( aSX3, { 'CY8', 'CY8_RGBXA' , 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CY8', 'CY8_DSSIXA', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY8', 'CY8_DSSIXA', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CY8', 'CY8_DSMSXA', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY8', 'CY8_DSMSXA', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CY8', 'CY8_RGBMX' , 'X3_USADO'  , Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) } )
aAdd( aSX3, { 'CY8', 'CY8_RGBMX' , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CY8', 'CY8_DSSIMX', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY8', 'CY8_DSSIMX', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CY8', 'CY8_DSMSMX', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY8', 'CY8_DSMSMX', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CY9', 'CY9_NRORPO', 'X3_PICTURE', '' } )
aAdd( aSX3, { 'CY9', 'CY9_CDAT'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY9', 'CY9_DSAT'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY9', 'CY9_DSAT'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_DSAC'  , 'X3_TAMANHO', 60 } )
aAdd( aSX3, { 'CY9', 'CY9_DSAC'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY9', 'CY9_DSAC'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CY9', 'CY9_CDCETR', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY9', 'CY9_DSCETR', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY9', 'CY9_DSCETR', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CY9', 'CY9_QTTERC', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTTEMQ', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTTESU', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_CDRT'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY9', 'CY9_QTRC'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_VLPNOV', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_VLPN'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_CDMOD' , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY9', 'CY9_CDMOD' , 'X3_TAMANHO', 8 } )
aAdd( aSX3, { 'CY9', 'CY9_NRUNAC', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTPO'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_CDATAV', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY9', 'CY9_CDUNAT', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CY9', 'CY9_VLRFAC', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_VLPNRF', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTTEPP', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTVM'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTCG'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTAP'  , 'X3_DESCRIC', 'Quantidade Aprovada' } )
aAdd( aSX3, { 'CY9', 'CY9_QTAP'  , 'X3_DESCSPA', 'Cantidad Aprobada' } )
aAdd( aSX3, { 'CY9', 'CY9_QTAP'  , 'X3_DESCENG', 'Approved Amount' } )
aAdd( aSX3, { 'CY9', 'CY9_QTAP'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTRT'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTRF'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTRP'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_VLATAC', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_VLMTAC', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTLOPA', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTLOMU', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTLOMI', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CY9', 'CY9_QTAT'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYA', 'CYA_CDARPO', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYA', 'CYA_DSARPO', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYA', 'CYA_DSARPO', 'X3_RESERV' , Chr(151) + Chr(192) } )
aAdd( aSX3, { 'CYA', 'CYA_CDTN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYA', 'CYA_DSTN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYA', 'CYA_DSTN'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYA', 'CYA_CDCL'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYA', 'CYA_DSCL'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYA', 'CYA_DSCL'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYA', 'CYA_CDES'  , 'X3_DESCENG', 'Stablishment' } )
aAdd( aSX3, { 'CYA', 'CYA_CDES'  , 'X3_RESERV' , Chr(135) + Chr(192) } )
aAdd( aSX3, { 'CYA', 'CYA_CDUS'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYB', 'CYB_CDMQ'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYB', 'CYB_CDMQ'  , 'X3_VALID'  , 'ExistChav("CYB",M->CYB_CDMQ)' } )
aAdd( aSX3, { 'CYB', 'CYB_DSMQ'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYB', 'CYB_DSMQ'  , 'X3_RESERV' , Chr(151) + Chr(192) } )
aAdd( aSX3, { 'CYB', 'CYB_CDCETR', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYB', 'CYB_DSCETR', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYB', 'CYB_DSCETR', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYB', 'CYB_QTVMMQ', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYB', 'CYB_VLEFMQ', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYB', 'CYB_QTOEMQ', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYB', 'CYB_QTATSM', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYB', 'CYB_CDCECS', 'X3_F3'     , 'CTT' } )
aAdd( aSX3, { 'CYB', 'CYB_CDARPO', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYC', 'CYC_CDRC'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYC', 'CYC_IDRC'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYC', 'CYC_NMRC'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYC', 'CYC_NMRC'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYC', 'CYC_CDMQ'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYC', 'CYC_QTCI'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYD', 'CYD_NRORPO', 'X3_PICTURE', '' } )
aAdd( aSX3, { 'CYD', 'CYD_CDAT'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYD', 'CYD_CDRT'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYD', 'CYD_CDATPV', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYD', 'CYD_CDRTPV', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYD', 'CYD_VLPNOV', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYD', 'CYD_QTTETS', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYE', 'CYE_CDMQ'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYE', 'CYE_CDVF'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYE', 'CYE_DSVF'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYE', 'CYE_DSVF'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYE', 'CYE_VLVFMI', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYE', 'CYE_VLVFMX', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYF', 'CYF_CDTN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYF', 'CYF_DSTN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYF', 'CYF_DSTN'  , 'X3_RESERV' , Chr(151) + Chr(192) } )
aAdd( aSX3, { 'CYF', 'CYF_NRTN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYF', 'CYF_QTTEUT', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYF', 'CYF_QTTESP', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYG', 'CYG_CDCL'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYG', 'CYG_DSCL'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYG', 'CYG_DSCL'  , 'X3_RESERV' , Chr(151) + Chr(192) } )
aAdd( aSX3, { 'CYH', 'CYH_IDRC'  , 'X3_PICTURE', '9999999999' } )
aAdd( aSX3, { 'CYH', 'CYH_CDRC'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYH', 'CYH_NMRC'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYH', 'CYH_NMRC'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYH', 'CYH_CDARPO', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYH', 'CYH_DSARPO', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYH', 'CYH_DSARPO', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYH', 'CYH_CDMOD' , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYH', 'CYH_QTUNCI', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYH', 'CYH_DSMPRC', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYH', 'CYH_DSMPRC', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYI', 'CYI_CDCETR', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYI', 'CYI_DSCETR', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYI', 'CYI_DSCETR', 'X3_RESERV' , Chr(151) + Chr(192) } )
aAdd( aSX3, { 'CYI', 'CYI_NRUNTE', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYI', 'CYI_NRUNTE', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYI', 'CYI_CDCL'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYI', 'CYI_DSCL'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYI', 'CYI_DSCL'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYI', 'CYI_CDARPO', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYI', 'CYI_DSARPO', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYI', 'CYI_DSARPO', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYI', 'CYI_QTVMCE', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYI', 'CYI_CDUNVM', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYI', 'CYI_QTCG'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYI', 'CYI_CDCECS', 'X3_F3'     , 'CTT' } )
aAdd( aSX3, { 'CYI', 'CYI_HRUTDY', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYI', 'CYI_DSELUS', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYI', 'CYI_DSELUS', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYJ', 'CYJ_CDIN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYJ', 'CYJ_CDIN'  , 'X3_FOLDER' , '1' } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSIN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSIN'  , 'X3_FOLDER' , '1' } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSIN'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYJ', 'CYJ_CDUN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYJ', 'CYJ_CDUN'  , 'X3_FOLDER' , '1' } )
aAdd( aSX3, { 'CYJ', 'CYJ_TPAN'  , 'X3_FOLDER' , '1' } )
aAdd( aSX3, { 'CYJ', 'CYJ_TPIN'  , 'X3_FOLDER' , '1' } )
aAdd( aSX3, { 'CYJ', 'CYJ_RGBMI' , 'X3_FOLDER' , '2' } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSMI'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSMI'  , 'X3_RESERV' , Chr(149) + Chr(128) } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSMI'  , 'X3_FOLDER' , '2' } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSXA'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSXA'  , 'X3_RESERV' , Chr(149) + Chr(128) } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSXA'  , 'X3_FOLDER' , '3' } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSMX'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSMX'  , 'X3_RESERV' , Chr(149) + Chr(128) } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSMX'  , 'X3_FOLDER' , '4' } )
aAdd( aSX3, { 'CYJ', 'CYJ_RGBXA' , 'X3_FOLDER' , '3' } )
aAdd( aSX3, { 'CYJ', 'CYJ_RGBMX' , 'X3_FOLDER' , '4' } )
aAdd( aSX3, { 'CYJ', 'CYJ_TPMSMI', 'X3_FOLDER' , '2' } )
aAdd( aSX3, { 'CYJ', 'CYJ_TPMSXA', 'X3_FOLDER' , '3' } )
aAdd( aSX3, { 'CYJ', 'CYJ_TPMSMX', 'X3_FOLDER' , '4' } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSSIMI', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSSIMI', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSSIMI', 'X3_FOLDER' , '2' } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSMSMI', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSMSMI', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSMSMI', 'X3_FOLDER' , '2' } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSSIXA', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSSIXA', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSSIXA', 'X3_FOLDER' , '3' } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSMSXA', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSMSXA', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSMSXA', 'X3_FOLDER' , '3' } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSSIMX', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSSIMX', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSSIMX', 'X3_FOLDER' , '4' } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSMSMX', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSMSMX', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSMSMX', 'X3_FOLDER' , '4' } )
aAdd( aSX3, { 'CYJ', 'CYJ_VLBGMI', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYJ', 'CYJ_VLBGMI', 'X3_FOLDER' , '2' } )
aAdd( aSX3, { 'CYJ', 'CYJ_VLEDMI', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYJ', 'CYJ_VLEDMI', 'X3_FOLDER' , '2' } )
aAdd( aSX3, { 'CYJ', 'CYJ_VLBGXA', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYJ', 'CYJ_VLBGXA', 'X3_FOLDER' , '3' } )
aAdd( aSX3, { 'CYJ', 'CYJ_VLEDXA', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYJ', 'CYJ_VLEDXA', 'X3_FOLDER' , '3' } )
aAdd( aSX3, { 'CYJ', 'CYJ_VLBGMX', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYJ', 'CYJ_VLBGMX', 'X3_FOLDER' , '4' } )
aAdd( aSX3, { 'CYJ', 'CYJ_VLEDMX', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYJ', 'CYJ_VLEDMX', 'X3_FOLDER' , '4' } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSFUEY', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSFUEY', 'X3_RESERV' , Chr(148) + Chr(192) } )
aAdd( aSX3, { 'CYJ', 'CYJ_DSFUEY', 'X3_FOLDER' , '1' } )
aAdd( aSX3, { 'CYK', 'CYK_CDVF'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYK', 'CYK_DSVF'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYK', 'CYK_DSVF'  , 'X3_RESERV' , Chr(151) + Chr(192) } )
aAdd( aSX3, { 'CYK', 'CYK_VLFM'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYK', 'CYK_VLFM'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYK', 'CYK_VLSI'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYK', 'CYK_VLSI'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYK', 'CYK_CDTB'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYK', 'CYK_DSTB'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYK', 'CYK_DSTB'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYL', 'CYL_CDMQ'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYL', 'CYL_CDTN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYL', 'CYL_DSTN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYL', 'CYL_DSTN'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYM', 'CYM_CDTN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYM', 'CYM_CDTN'  , 'X3_VALID'  , 'ExistChav("CYM",M->CYM_CDTN)' } )
aAdd( aSX3, { 'CYM', 'CYM_DSTN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYM', 'CYM_DSTN'  , 'X3_RESERV' , Chr(151) + Chr(192) } )
aAdd( aSX3, { 'CYM', 'CYM_QTTEWK', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYN', 'CYM_QTSPWK', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYM', 'CYN_CDSP'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYN', 'CYN_DSSP'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYN', 'CYN_DSSP'  , 'X3_RESERV' , Chr(151) + Chr(192) } )
aAdd( aSX3, { 'CYO', 'CYO_CDRF'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYO', 'CYO_DSRF'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYO', 'CYO_DSRF'  , 'X3_RESERV' , Chr(151) + Chr(192) } )
aAdd( aSX3, { 'CYP', 'CYP_NRORPO', 'X3_PICTURE', '' } )
aAdd( aSX3, { 'CYP', 'CYP_DSMT'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYP', 'CYP_DSMT'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYP', 'CYP_DSACPI', 'X3_TAMANHO', 60 } )
aAdd( aSX3, { 'CYP', 'CYP_DSACPI', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYP', 'CYP_DSACPI', 'X3_USADO'  , Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) } )
aAdd( aSX3, { 'CYP', 'CYP_DSACPI', 'X3_RELACAO', 'IF(!INCLUI,GETADVFVAL("CZ3", "CZ3_DSAC", XFILIAL("CZ3")+CYP->CYP_CDACPI, 1,""),"")' } )
aAdd( aSX3, { 'CYP', 'CYP_DSACPI', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYP', 'CYP_CDRE'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYP', 'CYP_CDRT'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYP', 'CYP_CDAT'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYP', 'CYP_CDLC'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYP', 'CYP_CDLO'  , 'X3_PICTURE', '@!' } )
IF lGrupo
	aAdd( aSX3, { 'CYP', 'CYP_CDLO'  , 'X3_GRPSXG' , '068' } )
Endif
aAdd( aSX3, { 'CYP', 'CYP_CDLO'  , 'X3_TAMANHO', 40 } )
aAdd( aSX3, { 'CYP', 'CYP_QTRP'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYP', 'CYP_CDUN'  , 'X3_PICTURE', '@!' } ) 
aAdd( aSX3, { 'CYP', 'CYP_CDTBMT', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYP', 'CYP_NRSQMT', 'X3_PICTURE', '999' } )
aAdd( aSX3, { 'CYQ', 'CYQ_NRORPO', 'X3_PICTURE', '' } )
aAdd( aSX3, { 'CYQ', 'CYQ_DSAC'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYQ', 'CYQ_DSAC'  , 'X3_TAMANHO', 60 } )
aAdd( aSX3, { 'CYQ', 'CYQ_DSAC'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYQ', 'CYQ_QTOR'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYQ', 'CYQ_QTORMI', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYQ', 'CYQ_QTORMX', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYQ', 'CYQ_QTORRP', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYQ', 'CYQ_QTORAP', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYQ', 'CYQ_QTORRT', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYQ', 'CYQ_CDUN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYQ', 'CYQ_CDPDOR', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYQ', 'CYQ_CDLIPO', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYQ', 'CYQ_DSLI'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYQ', 'CYQ_DSLI'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYQ', 'CYQ_CDRE'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYQ', 'CYQ_CDUSPL', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYQ', 'CYQ_NMUSPL', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYQ', 'CYQ_NMUSPL', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYQ', 'CYQ_QTTELB', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYQ', 'CYQ_QTORBG', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CYQ', 'CYQ_QTORED', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYQ', 'CYQ_NMSIFB', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYQ', 'CYQ_CDGRFB', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYQ', 'CYQ_CDPD'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYQ', 'CYQ_NRSQ'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYQ', 'CYQ_CDLO'  , 'X3_PICTURE', '@!' } )
if lGrupo
	aAdd( aSX3, { 'CYQ', 'CYQ_CDLO'  , 'X3_GRPSXG' , '068' } )
Endif
aAdd( aSX3, { 'CYQ', 'CYQ_CDLO'  , 'X3_TAMANHO', 40 } )
aAdd( aSX3, { 'CYQ', 'CYQ_CDTBMT', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYQ', 'CYQ_CDRT'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYQ', 'CYQ_VLRFAC', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYQ', 'CYQ_CDUNNG', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYQ', 'CYQ_CDGE'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYQ', 'CYQ_DSGE'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYQ', 'CYQ_DSGE'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYQ', 'CYQ_CDFA'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYQ', 'CYQ_DSFA'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYQ', 'CYQ_DSFA'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYQ', 'CYQ_VLPSLQ', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYQ', 'CYQ_VLPSBR', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYR', 'CYR_NRTN'  , 'X3_PICTURE', '99999' } )
aAdd( aSX3, { 'CYR', 'CYR_CDTN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYR', 'CYR_DSSP'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYR', 'CYR_DSSP'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYS', 'CYS_DSAC'  , 'X3_TAMANHO', 60 } )
aAdd( aSX3, { 'CYS', 'CYS_DSAC'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYS', 'CYS_DSAC'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYS', 'CYS_CDRE'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYS', 'CYS_NRTN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYS', 'CYS_NRORPO', 'X3_PICTURE', '' } )
aAdd( aSX3, { 'CYS', 'CYS_IDAT'  , 'X3_PICTURE', '9999999999' } )
aAdd( aSX3, { 'CYS', 'CYS_IDATQO', 'X3_PICTURE', '99999' } )
aAdd( aSX3, { 'CYS', 'CYS_QTPLUN', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYS', 'CYS_QTPLAT', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYS', 'CYS_QTTEPL', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYS', 'CYS_IDMEPO', 'X3_PICTURE', '9999999999' } )
aAdd( aSX3, { 'CYS', 'CYS_CDMQ'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYT', 'CYT_CDMQ'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYT', 'CYT_DSMQ'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYT', 'CYT_DSMQ'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYT', 'CYT_CDVF'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYT', 'CYT_DSVF'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYT', 'CYT_DSVF'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYT', 'CYT_VLRS'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYT', 'CYT_DSRS'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYT', 'CYT_DSRS'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYU', 'CYU_CDMEPO', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYU', 'CYU_CDMEPO', 'X3_VALID'  , 'ExistChav("CYU",M->CYU_CDMEPO)' } )
aAdd( aSX3, { 'CYU', 'CYU_DSME'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYU', 'CYU_DSME'  , 'X3_RESERV' , Chr(151) + Chr(192) } )
aAdd( aSX3, { 'CYU', 'CYU_NRLV'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYV', 'CYV_NRORPO', 'X3_PICTURE', '' } )
aAdd( aSX3, { 'CYV', 'CYV_CDMQ'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYV', 'CYV_DSMQ'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYV', 'CYV_DSMQ'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYV', 'CYV_CDAT'  , 'X3_PICTURE', '@!' } ) 
aAdd( aSX3, { 'CYV', 'CYV_DSAC'  , 'X3_TAMANHO', 60 } )
aAdd( aSX3, { 'CYV', 'CYV_DSAC'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYV', 'CYV_DSAC'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYV', 'CYV_QTATRP', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYV', 'CYV_QTATRP', 'X3_TRIGGER', 'S' } )
aAdd( aSX3, { 'CYV', 'CYV_QTATAP', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYV', 'CYV_DTBGSU', 'X3_TRIGGER', 'S' } )
aAdd( aSX3, { 'CYV', 'CYV_HRBGSU', 'X3_TRIGGER', 'S' } )
aAdd( aSX3, { 'CYV', 'CYV_HCBGSU', 'X3_TITULO' , 'Hr Inic Pre' } )
aAdd( aSX3, { 'CYV', 'CYV_DTEDSU', 'X3_TRIGGER', 'S' } )
aAdd( aSX3, { 'CYV', 'CYV_HREDSU', 'X3_TRIGGER', 'S' } )
aAdd( aSX3, { 'CYV', 'CYV_HCEDSU', 'X3_TITULO' , 'Hora Fim Pre' } )
aAdd( aSX3, { 'CYV', 'CYV_DTRPBG', 'X3_TRIGGER', 'S' } )
aAdd( aSX3, { 'CYV', 'CYV_HRRPBG', 'X3_TRIGGER', 'S' } )
aAdd( aSX3, { 'CYV', 'CYV_DTRPED', 'X3_TRIGGER', 'S' } )
aAdd( aSX3, { 'CYV', 'CYV_HRRPED', 'X3_TRIGGER', 'S' } )
aAdd( aSX3, { 'CYV', 'CYV_QTTERP', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYV', 'CYV_QTTEEX', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYV', 'CYV_QTTESP', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYV', 'CYV_QTTEOE', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYV', 'CYV_CDTN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYV', 'CYV_DSTN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYV', 'CYV_DSTN'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CYV', 'CYV_NRDO'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYV', 'CYV_NRSR'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYV', 'CYV_CDLOSR', 'X3_PICTURE', '@!' } )
if lGrupo
	aAdd( aSX3, { 'CYV', 'CYV_CDLOSR', 'X3_GRPSXG' , '068' } )
Endif
aAdd( aSX3, { 'CYV', 'CYV_CDLOSR', 'X3_TAMANHO', 40 } )
aAdd( aSX3, { 'CYV', 'CYV_CDRE'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYV', 'CYV_CDLC'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYV', 'CYV_CDLCOT', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYV', 'CYV_NRRPET', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYV', 'CYV_CDFEPO', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYV', 'CYV_DSFEPO', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYV', 'CYV_DSFEPO', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYV', 'CYV_CDSU'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYV', 'CYV_DSSU'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYV', 'CYV_DSSU'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYV', 'CYV_NRBG'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYV', 'CYV_NRED'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYV', 'CYV_NMUSRP', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYV', 'CYV_NMUSRP', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYV', 'CYV_NMUSOE', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYV', 'CYV_NMUSOE', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYV', 'CYV_NRRPET', 'X3_USADO'  , Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160) } )
aAdd( aSX3, { 'CYW', 'CYW_IDOE'  , 'X3_PICTURE', '9999999999' } )
aAdd( aSX3, { 'CYW', 'CYW_CDOE'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYW', 'CYW_NMOE'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYW', 'CYW_NMOE'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYW', 'CYW_CDGROE', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYW', 'CYW_IDGROE', 'X3_PICTURE', '9999999999' } )
aAdd( aSX3, { 'CYW', 'CYW_QTTEOE', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYW', 'CYW_QTTEEX', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYW', 'CYW_QTTEUT', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYW', 'CYW_CDTN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYX', 'CYX_CDMQ'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYX', 'CYX_DSMQ'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYX', 'CYX_DSMQ'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYX', 'CYX_NRORMN', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYX', 'CYX_NRORMN', 'X3_VISUAL' , 'A' } )
aAdd( aSX3, { 'CYX', 'CYX_NRORMN', 'X3_CONTEXT', 'R' } )
aAdd( aSX3, { 'CYX', 'CYX_CDSP'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYX', 'CYX_CDSP'  , 'X3_WHEN'   , 'INCLUI' } )
aAdd( aSX3, { 'CYX', 'CYX_DSSP'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYX', 'CYX_DSSP'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYX', 'CYX_DTBGSP', 'X3_TRIGGER', 'S' } )
aAdd( aSX3, { 'CYX', 'CYX_HRBGSP', 'X3_TRIGGER', 'S' } )
aAdd( aSX3, { 'CYX', 'CYX_HCBGSP', 'X3_TRIGGER', 'S' } )
aAdd( aSX3, { 'CYX', 'CYX_DTEDSP', 'X3_TRIGGER', 'S' } )
aAdd( aSX3, { 'CYX', 'CYX_HREDSP', 'X3_TRIGGER', 'S' } )
aAdd( aSX3, { 'CYX', 'CYX_HCEDSP', 'X3_TRIGGER', 'S' } )
aAdd( aSX3, { 'CYX', 'CYX_HRTEUT', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYX', 'CYX_HRTEEX', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYX', 'CYX_CDFEPO', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYX', 'CYX_DSFEPO', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYX', 'CYX_DSFEPO', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYX', 'CYX_CDGROE', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYX', 'CYX_DSGR'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYX', 'CYX_DSGR'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYX', 'CYX_CDOE'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYX', 'CYX_NMOE'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYX', 'CYX_NMOE'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYX', 'CYX_CDTN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYX', 'CYX_DSTN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYX', 'CYX_DSTN'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYX', 'CYX_QTTEUT', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYX', 'CYX_QTTEEX', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYX', 'CYX_IDSPTT', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYX', 'CYX_IDSPTT', 'X3_VISUAL' , 'V' } )
aAdd( aSX3, { 'CYX', 'CYX_NMUSRP', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYX', 'CYX_NMUSRP', 'X3_RESERV' , Chr(148) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_NRORPO', 'X3_PICTURE', '' } )
aAdd( aSX3, { 'CYY', 'CYY_CDAC'  , 'X3_CONTEXT', 'R' } )
aAdd( aSX3, { 'CYY', 'CYY_CDAC'  , 'X3_RELACAO', '' } )
aAdd( aSX3, { 'CYY', 'CYY_CDAC'  , 'X3_INIBRW' , '' } )
aAdd( aSX3, { 'CYY', 'CYY_DSAC'  , 'X3_TAMANHO', 60 } )
aAdd( aSX3, { 'CYY', 'CYY_DSAC'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYY', 'CYY_DSAC'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_DSAC'  , 'X3_VISUAL' , 'V' } )
aAdd( aSX3, { 'CYY', 'CYY_DSAC'  , 'X3_RELACAO', 'IF(!INCLUI,GetAdvFVal("CZ3", "CZ3_DSAC", XFILIAL("CZ3")+CYY->CYY_CDAC, 1, "" ),"")' } )
aAdd( aSX3, { 'CYY', 'CYY_DSAC'  , 'X3_INIBRW' , 'GetAdvFVal("CZ3", "CZ3_DSAC", XFILIAL("CZ3")+CYY->CYY_CDAC, 1, "" )' } )
aAdd( aSX3, { 'CYY', 'CYY_QTATAP', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_QTATRF', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_CDMQ'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYY', 'CYY_DSMQ'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYY', 'CYY_DSMQ'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_CDFE'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYY', 'CYY_QTGRAC', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_QTAT'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_QTPASU', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_QTPAAT', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_QTPAPP', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_QTPAMQ', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_QTPAOE', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_QTVMAT', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_QTATRT', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_QTATRP', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_QTTESU', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_QTTEAT', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_QTTEPP', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_QTTEMQ', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_QTTEOE', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_QTTEEX', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_QTCG'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_QTTEDI', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_VLPNRF', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_VLPNRT', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CYY', 'CYY_CDCETR', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CYZ', 'CYY_CDCL'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ0', 'CZ0_IDFE'  , 'X3_F3'     , '' } )
aAdd( aSX3, { 'CZ0', 'CZ0_IDFE'  , 'X3_PICTURE', '9999999999' } )
aAdd( aSX3, { 'CZ0', 'CZ0_IDFE'  , 'X3_VALID'  , '' } )
aAdd( aSX3, { 'CZ0', 'CZ0_IDFE'  , 'X3_VISUAL' , 'V' } )
aAdd( aSX3, { 'CZ0', 'CZ0_IDFE'  , 'X3_TRIGGER', 'F' } )
aAdd( aSX3, { 'CZ0', 'CZ0_IDFE'  , 'X3_ORDEM'  , '03' } )
aAdd( aSX3, { 'CZ0', 'CZ0_NRSQRP', 'X3_ORDEM'  , '02' } )
aAdd( aSX3, { 'CZ0', 'CZ0_CDFE'  , 'X3_VISUAL' , 'A' } )
aAdd( aSX3, { 'CZ0', 'CZ0_CDFE'  , 'X3_ORDEM'  , '04' } )
aAdd( aSX3, { 'CZ0', 'CZ0_CDFE'  , 'X3_TRIGGER', 'S' } )
aAdd( aSX3, { 'CZ0', 'CZ0_CDFE'  , 'X3_VALID'  , 'ExistCpo("CYH","2"+M->CZ0_CDFE,1)' } )
aAdd( aSX3, { 'CZ0', 'CZ0_CDFE'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ0', 'CZ0_CDFE'  , 'X3_F3'     , 'CYC001' } )
aAdd( aSX3, { 'CZ0', 'CZ0_DSFE'  , 'X3_ORDEM'  , '05' } )
aAdd( aSX3, { 'CZ0', 'CZ0_QTTEUN', 'X3_ORDEM'  , '06' } ) 
aAdd( aSX3, { 'CZ0', 'CZ0_DSFE'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ0', 'CZ0_DSFE'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ0', 'CZ0_QTTEUN', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ1', 'CZ1_CDGR'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ1', 'CZ1_CDOE'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ1', 'CZ1_CDOE'  , 'X3_TRIGGER', 'S' } )
aAdd( aSX3, { 'CZ1', 'CZ1_IDRCGR', 'X3_PICTURE', '9999999999' } )
aAdd( aSX3, { 'CZ1', 'CZ1_IDRCOE', 'X3_PICTURE', '9999999999' } )
aAdd( aSX3, { 'CZ1', 'CZ1_DSOE'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ1', 'CZ1_DSOE'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ1', 'CZ1_DSGR'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ1', 'CZ1_DSGR'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ2', 'CZ2_CDMQ'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ2', 'CZ2_CDMQ'  , 'X3_VISUAL' , 'V' } )
aAdd( aSX3, { 'CZ2', 'CZ2_DSMQ'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ2', 'CZ2_DSMQ'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ2', 'CZ2_NRSQSP', 'X3_RELACAO', 'SFCA102NR(xFilial("CZ2"),M->CZ2_CDMQ)' } )
aAdd( aSX3, { 'CZ2', 'CZ2_NRSQSP', 'X3_VISUAL' , 'V' } )
aAdd( aSX3, { 'CZ2', 'CZ2_NRORMN', 'X3_VISUAL' , 'V' } )
aAdd( aSX3, { 'CZ2', 'CZ2_CDSP'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ2', 'CZ2_CDSP'  , 'X3_VISUAL' , 'V' } )
aAdd( aSX3, { 'CZ2', 'CZ2_DSSP'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ2', 'CZ2_DSSP'  , 'X3_RESERV' , Chr(150) + Chr(128) } ) 
aAdd( aSX3, { 'CZ2', 'CZ2_DTBGPL', 'X3_WHEN'   , 'M->CZ2_TPSTSP=="1"' } )
aAdd( aSX3, { 'CZ2', 'CZ2_HRBGPL', 'X3_WHEN'   , 'M->CZ2_TPSTSP=="1"' } )
aAdd( aSX3, { 'CZ2', 'CZ2_HCBGPL', 'X3_WHEN'   , 'M->CZ2_TPSTSP=="1"' } )
aAdd( aSX3, { 'CZ2', 'CZ2_DTEDPL', 'X3_WHEN'   , 'M->CZ2_TPSTSP=="1"' } )
aAdd( aSX3, { 'CZ2', 'CZ2_HREDPL', 'X3_WHEN'   , 'M->CZ2_TPSTSP=="1"' } )
aAdd( aSX3, { 'CZ2', 'CZ2_HCEDPL', 'X3_WHEN'   , 'M->CZ2_TPSTSP=="1"' } )
aAdd( aSX3, { 'CZ2', 'CZ2_QTTEMQ', 'X3_RESERV' , Chr(150) + Chr(128) } ) 
aAdd( aSX3, { 'CZ2', 'CZ2_QTTEEX', 'X3_RESERV' , Chr(150) + Chr(128) } ) 
aAdd( aSX3, { 'CZ2', 'CZ2_CDTN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ2', 'CZ2_DSTN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ2', 'CZ2_DSTN'  , 'X3_RESERV' , Chr(150) + Chr(128) } ) 
aAdd( aSX3, { 'CZ2', 'CZ2_LGMN'  , 'X3_VISUAL' , 'V' } )
aAdd( aSX3, { 'CZ2', 'CZ2_NMUSRP', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ2', 'CZ2_NMUSRP', 'X3_RESERV' , Chr(148) + Chr(128) } )
aAdd( aSX3, { 'CZ3', 'CZ3_DSAC'  , 'X3_TAMANHO', 60 } )
aAdd( aSX3, { 'CZ3', 'CZ3_DSAC'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ3', 'CZ3_DSAC'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ3', 'CZ3_CDUN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ3', 'CZ3_DSUN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ3', 'CZ3_DSUN'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ3', 'CZ3_CDGR'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ3', 'CZ3_DSGR'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ3', 'CZ3_DSGR'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ3', 'CZ3_CDFA'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ3', 'CZ3_DSFA'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ3', 'CZ3_DSFA'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ3', 'CZ3_DSDP'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ3', 'CZ3_DSDP'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ3', 'CZ3_QTLOMU', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ3', 'CZ3_QTLOEC', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ3', 'CZ3_QTLOMI', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ3', 'CZ3_VLPSLQ', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ3', 'CZ3_VLPSBR', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ3', 'CZ3_DSES'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ3', 'CZ3_DSES'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ3', 'CZ3_CDFACM', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ3', 'CZ3_DSFACM', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ3', 'CZ3_DSFACM', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ3', 'CZ3_VLPPM' , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ3', 'CZ3_VLACRF', 'X3_RESERV' , Chr(134) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_CDES'  , 'X3_TAMANHO', 5 } )
aAdd( aSX3, { 'CZ4', 'CZ4_CDES'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ4', 'CZ4_CDES'  , 'X3_RESERV' , Chr(134) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_CDARPO', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ4', 'CZ4_CDCETR', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ4', 'CZ4_CDMQ'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ4', 'CZ4_CDTN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ4', 'CZ4_NRMH'  , 'X3_PICTURE', '99' } )
aAdd( aSX3, { 'CZ4', 'CZ4_NRWK'  , 'X3_PICTURE', '99' } )
aAdd( aSX3, { 'CZ4', 'CZ4_CDUNVM', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTRPRY', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTRFPL', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLRFPL', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLRFRY', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLPNRF', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTRTPL', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLRTPL', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTRFRY', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLRTRY', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLPNRT', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_NRSP'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTSPPL', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTSPRY', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTSPAI', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTPL'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTPLAI', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTSPTT', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLPL'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLAI'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_NRTTRP', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTSUPA', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTATPA', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTSURY', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTATRY', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTTEUT', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTTEEX', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLQL'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTRPPL', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLQLRY', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLEF'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTVMPL', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTVMEV', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTVMRY', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLDIPL', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLDIRY', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLUT'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTTELZ', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTTESP', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLSP'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLOEE' , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLTEEP', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTME'  , 'X3_RESERV' , Chr(149) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTMIX' , 'X3_RESERV' , Chr(149) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTRTRY', 'X3_RESERV' , Chr(149) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTSQ'  , 'X3_RESERV' , Chr(149) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTTEME', 'X3_RESERV' , Chr(149) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLBTSM', 'X3_RESERV' , Chr(149) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLBTSS', 'X3_RESERV' , Chr(149) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLBTSV', 'X3_RESERV' , Chr(149) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLNEE' , 'X3_RESERV' , Chr(149) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLTK'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTVM'  , 'X3_RESERV' , Chr(149) + Chr(192) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLBTS' , 'X3_RESERV' , Chr(150) + Chr(150) } )
aAdd( aSX3, { 'CZ4', 'CZ4_IDMEPO', 'X3_PICTURE', '9999999999' } )
aAdd( aSX3, { 'CZ4', 'CZ4_NRSPPL', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_NRSPRY', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTPLRY', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTRP'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTSPEF', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTSPSU', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTTERP', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_QTTESU', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLLZ'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLSPEX', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ4', 'CZ4_VLSPUT', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ5', 'CZ5_NRSQ'  , 'X3_PICTURE', '99999' } )
aAdd( aSX3, { 'CZ5', 'CZ5_CDES'  , 'X3_RESERV' , Chr(134) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_CDARPO', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_DSARPO', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_DSARPO', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_CDMQ'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_DSMQ'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_DSMQ'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_CDCETR', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_DSCETR', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_DSCETR', 'X3_RESERV' , Chr(149) + Chr(128) } )
aAdd( aSX3, { 'CZ5', 'CZ5_CDFA'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_DSFA'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_DSFA'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_CDGE'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_DSGE'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_DSGE'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_DSAC'  , 'X3_TAMANHO', 60 } )
aAdd( aSX3, { 'CZ5', 'CZ5_DSAC'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_DSAC'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_CDAT'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_NRORPO', 'X3_PICTURE', '' } )
aAdd( aSX3, { 'CZ5', 'CZ5_IDATQO', 'X3_PICTURE', '99999' } )
aAdd( aSX3, { 'CZ5', 'CZ5_NRSQRP', 'X3_PICTURE', '99999999999999999999' } )
aAdd( aSX3, { 'CZ5', 'CZ5_CDOE'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_NMOE'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_NMOE'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_CDGR'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_DSGR'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_DSGR'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_CDTN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_DSTN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_DSTN'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_NRTN'  , 'X3_PICTURE', '99999' } )
aAdd( aSX3, { 'CZ5', 'CZ5_NRTN'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_CDSP'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_DSSP'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_DSSP'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_QTAP'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_QTRP'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_QTRT'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_QTRF'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_HRTEAT', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_HRTEEX', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_VLSPUT', 'X3_RESERV' , Chr(148) + Chr(128) } )
aAdd( aSX3, { 'CZ5', 'CZ5_HRTESP', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_VLSPEX', 'X3_RESERV' , Chr(148) + Chr(128) } )
aAdd( aSX3, { 'CZ5', 'CZ5_HRMOD' , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_NRBGCN', 'X3_RESERV' , Chr(149) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_NREDCN', 'X3_RESERV' , Chr(149) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_NREDCN', 'X3_PICTURE', '@E 999,999,999.9999' } )
aAdd( aSX3, { 'CZ5', 'CZ5_HRSUPA', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_HRSUAT', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_HRSU'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_VLQL'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_VLQLRY', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_VLEF'  , 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_CDUNVM', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_QTVMMQ', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_QTTEDI', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_QTVMAT', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_NRCNAT', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_QTRPEV', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_QTSPPL', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_QTSPPU', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_QTSPRY', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_QTSPRU', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_QTSPEF', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_QTSPAI', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_CDFEPO', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_DSFEPO', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_DSFEPO', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ5', 'CZ5_QTRPPL', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ5', 'CZ5_NRSQME', 'X3_PICTURE', '99999' } )
aAdd( aSX3, { 'CZ5', 'CZ5_QTTEUT', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_QTDIVM', 'X3_RESERV' , Chr(149) + Chr(128) } )
aAdd( aSX3, { 'CZ5', 'CZ5_NRORMN', 'X3_PICTURE', '99999999999999999999' } )
aAdd( aSX3, { 'CZ5', 'CZ5_NRSS'  , 'X3_PICTURE', '99999999999999999999' } )
aAdd( aSX3, { 'CZ5', 'CZ5_QTTEPL', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_QTTEEX', 'X3_RESERV' , Chr(150) + Chr(192) } )
aAdd( aSX3, { 'CZ5', 'CZ5_CDUN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_NRRP'  , 'X3_PICTURE', '9999999999' } )
aAdd( aSX3, { 'CZ5', 'CZ5_CDUNNG', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_IDAT'  , 'X3_PICTURE', '9999999999' } )
aAdd( aSX3, { 'CZ5', 'CZ5_CDRF'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_DSRF'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_DSRF'  , 'X3_RESERV' , Chr(148) + Chr(128) } )
aAdd( aSX3, { 'CZ5', 'CZ5_CDRT'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_CDRE'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_DSAT'  , 'X3_RESERV' , Chr(148) + Chr(128) } )
aAdd( aSX3, { 'CZ5', 'CZ5_IDSPTT', 'X3_TAMANHO', 10 } )
aAdd( aSX3, { 'CZ5', 'CZ5_IDSPTT', 'X3_PICTURE', '9999999999' } )
aAdd( aSX3, { 'CZ5', 'CZ5_NMUSRP', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ5', 'CZ5_NMUSRP', 'X3_RESERV' , Chr(149) + Chr(128) } )
aAdd( aSX3, { 'CZ5', 'CZ5_IDMEPO', 'X3_PICTURE', '9999999999' } )
aAdd( aSX3, { 'CZ6', 'CZ6_CDMQ'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ6', 'CZ6_CDGROE', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ6', 'CZ6_CDOE'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ6', 'CZ6_CDSP'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ6', 'CZ6_CDTN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ6', 'CZ6_NRTN'  , 'X3_PICTURE', '99999' } )
aAdd( aSX3, { 'CZ6', 'CZ6_QTTEUT', 'X3_RESERV' , Chr(148) + Chr(192) } )
aAdd( aSX3, { 'CZ6', 'CZ6_QTTEEX', 'X3_RESERV' , Chr(148) + Chr(192) } )
aAdd( aSX3, { 'CZ7', 'CZ7_IDSPTT', 'X3_PICTURE', '9999999999' } )
aAdd( aSX3, { 'CZ7', 'CZ7_CDARPO', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ7', 'CZ7_DSARPO', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ7', 'CZ7_DSARPO', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ7', 'CZ7_CDCETR', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ7', 'CZ7_DSCETR', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ7', 'CZ7_DSCETR', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ7', 'CZ7_CDSP'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ7', 'CZ7_DSSP'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ7', 'CZ7_DSSP'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ7', 'CZ7_DSSPNV', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ7', 'CZ7_DSSPNV', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZ7', 'CZ7_DSSPNV', 'X3_ORDEM'  , '17' } )
aAdd( aSX3, { 'CZ8', 'CZ8_CDIN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ8', 'CZ8_DSIN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ8', 'CZ8_DSIN'  , 'X3_RESERV' , Chr(148) + Chr(128) } )
aAdd( aSX3, { 'CZ8', 'CZ8_IDMEPO', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZ8', 'CZ8_NRSQME', 'X3_PICTURE', '99999' } )
aAdd( aSX3, { 'CZ8', 'CZ8_VLIN'  , 'X3_RESERV' , Chr(148) + Chr(128) } )
aAdd( aSX3, { 'CZP', 'CZP_NRSQRP', 'X3_PICTURE', '99999999999999999999' } )
aAdd( aSX3, { 'CZP', 'CZP_DSMT'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZP', 'CZP_DSMT'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZP', 'CZP_CDRE'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZP', 'CZP_QTRPPO', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZP', 'CZP_QTRP'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZP', 'CZP_CDUN'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZP', 'CZP_DSACPI', 'X3_TAMANHO', 60 } )
aAdd( aSX3, { 'CZP', 'CZP_DSACPI', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZP', 'CZP_DSACPI', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZP', 'CZP_CDLC'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZP', 'CZP_CDLO'  , 'X3_PICTURE', '@!' } )
if lGrupo
	aAdd( aSX3, { 'CZP', 'CZP_CDLO'  , 'X3_GRPSXG' , '068' } )
Endif
aAdd( aSX3, { 'CZP', 'CZP_CDLO'  , 'X3_TAMANHO', 40 } )
aAdd( aSX3, { 'CZP', 'CZP_CDAT'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZP', 'CZP_CDRT'  , 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZP', 'CZP_CDES'  , 'X3_RELACAO', 'POSICIONE("CYQ",1,XFILIAL("CYQ")+FWFLDGET("CYV_NRORPO"),"CYQ_CDES")' } )
aAdd( aSX3, { 'CZP', 'CZP_QTMT'  , 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZP', 'CZP_CDTBMT', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZW', 'CZW_CDCETR', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZW', 'CZW_DSCETR', 'X3_PICTURE', '@!' } )
aAdd( aSX3, { 'CZW', 'CZW_DSCETR', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZW', 'CZW_QTTEGF', 'X3_RESERV' , Chr(150) + Chr(128) } )
aAdd( aSX3, { 'CZW', 'CZW_HRTEGF', 'X3_RESERV' , Chr(150) + Chr(128) } )

aAdd( aCriaSX3, { ;
	'CYB'																	, ; //X3_ARQUIVO
	'44'																	, ; //X3_ORDEM
	'CYB_DTBGVD'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Inํcio Valid'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	'Valid Start'															, ; //X3_TITENG
	'Inํcio Validade'														, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	'Validity Start'														, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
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
	'S'																		} ) //X3_PYME
	
aAdd( aCriaSX3, { ;
	'CYB'																	, ; //X3_ARQUIVO
	'45'																	, ; //X3_ORDEM
	'CYB_DTEDVD'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Fim Valid'																, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	'Valid End'																, ; //X3_TITENG
	'Fim Validade'															, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	'Validity End'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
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
	'S'																		} ) //X3_PYME
	
aAdd( aCriaSX3, { ;
	'CZ5'																	, ; //X3_ARQUIVO
	'A6'																	, ; //X3_ORDEM
	'CZ5_CDLIPO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Linha Prod'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Linha Produ็ใo'														, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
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
	
aAdd( aCriaSX3, { ;
	'CZ5'																	, ; //X3_ARQUIVO
	'A7'																	, ; //X3_ORDEM
	'CZ5_CDUSPL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Planejador'															, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Usuแrio Planejador'													, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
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
	
aAdd( aCriaSX3, { ;
	'CZ5'																	, ; //X3_ARQUIVO
	'A8'																	, ; //X3_ORDEM
	'CZ5_CDDP'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Dep๓sito'																, ; //X3_TITULO
	''																		, ; //X3_TITSPA
	''																		, ; //X3_TITENG
	'Dep๓sito'																, ; //X3_DESCRIC
	''																		, ; //X3_DESCSPA
	''																		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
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
	'R'																		, ; //X3_CONTEXT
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

//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSX3 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 )
cAliasAtu := ""

For nI := 1 To Len( aSX3 )
	SX3->( dbSetOrder( 2 ) )
                          
	// Valida se a tabela existe
	If !( aSX3[nI][1] $ cAlias )
		cAlias += aSX3[nI][1] + "/"
		aAdd( aArqUpd, aSX3[nI][1] )
	EndIf
    
	// Cria o campo caso nใo exista
	If SX3->( dbSeek( PadR( aSX3[nI][2], nTamSeek ) ) )
		
		// Valida se estแ diferente da tabela atualmente
		If PadR( StrTran( AllToChar( SX3->( FieldGet( FieldPos( aSX3[nI][3] ) ) ) ), " ", "" ), 250 ) <> ;
		   PadR( StrTran( AllToChar( aSX3[nI][4] )           , " ", "" ), 250 )

			cMsg := "O campo " + aSX3[nI][2] + " estแ com o " + SX3->( FieldName( FieldPos( aSX3[nI][3] ) ) ) + ;
			" com o conte๚do" + CRLF + "[" + RTrim( AllToChar( SX3->( FieldGet( FieldPos( aSX3[nI][3] ) ) ) ) ) + "]" + CRLF + ;
			"que serแ substituido pelo NOVO conte๚do" + CRLF + "[" + RTrim( AllToChar( aSX3[nI][4] ) ) + "]" + CRLF + ;
			"Deseja substituir ? "

			If lTodosSim
				nOpcA := 1
			ElseIf  lTodosNao
				nOpcA := 2
			Else
				nOpcA := Aviso( "ATUALIZAวรO DE DICIONมRIOS E TABELAS", cMsg, { "Sim", "Nใo", "Sim p/Todos", "Nใo p/Todos" }, 3, "Diferen็a de conte๚do - SX3" )
				lTodosSim := ( nOpcA == 3 )
				lTodosNao := ( nOpcA == 4 )
				If lTodosSim
					nOpcA := 1
					lTodosSim := MsgNoYes( "Foi selecionada a op็ใo de REALIZAR TODAS altera็๕es no SX3 e NรO MOSTRAR mais a tela de aviso." + CRLF + "Confirma a a็ใo [Sim p/Todos] ?" )
				EndIf

				If lTodosNao
					nOpcA := 2
					lTodosNao := MsgNoYes( "Foi selecionada a op็ใo de NรO REALIZAR nenhuma altera็ใo no SX3 que esteja diferente da base e NรO MOSTRAR mais a tela de aviso." + CRLF + "Confirma esta a็ใo [Nใo p/Todos]?" )
				EndIf
			EndIf

			If nOpcA == 1
				cTexto += "Alterado o campo " + aSX3[nI][2] + CRLF
				cTexto += "   " + PadR( SX3->( FieldName( FieldPos( aSX3[nI][3] ) ) ), 10 ) + " de ["
				cTexto += AllToChar( SX3->( FieldGet( FieldPos( aSX3[nI][3] ) ) ) ) + "]" + CRLF
				cTexto += "            para [" + AllToChar( aSX3[nI][4] )          + "]" + CRLF + CRLF
		
				RecLock( "SX3", .F. )
				FieldPut( FieldPos( aSX3[nI][3] ), aSX3[nI][4] )
				dbCommit()
				MsUnLock()
			EndIf
		EndIf
	EndIf
	
	oProcess:IncRegua2( "Atualizando Campos de Tabelas (SX3)..." )

Next nI

For nI := 1 To Len( aCriaSX3 )
	if !SX3->( dbSeek( PadR( aCriaSX3[nI][3], nTamSeek ) ) )
		RecLock( "SX3", .T. )
		For nJ := 1 To Len( aCriaSX3[nI] )
			FieldPut( FieldPos( aEstrut[nJ] ), aCriaSX3[nI][nJ] )			
		Next nJ
		dbCommit()
		MsUnLock()
		cTexto += "Criado o campo " + aCriaSX3[nI][3] + CRLF
    Endif
Next nI

cTexto += CRLF + "Final da Atualizacao" + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSIX บ Autor ณ TOTVS Protheus     บ Data ณ  20/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SIX - Indices       ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSIX   - Gerado por COMPADIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
			 
aAdd( aSIX, { ;
	'CYX'																	, ; //INDICE
	'B'																		, ; //ORDEM
	'CYX_FILIAL+CYX_NRORMN'													, ; //CHAVE
	'Ordem Manut'															, ; //DESCRICAO
	'Orden Mant.'															, ; //DESCSPA
	'Maint Ord'																, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ
	
aAdd( aSIX, { ;
	'CYX'																	, ; //INDICE
	'C'																		, ; //ORDEM
	'CYX_FILIAL+CYX_NRSS'													, ; //CHAVE
	'Nr Solicitac'															, ; //DESCRICAO
	'Nr Solicitud'															, ; //DESCSPA
	'Srv. Number'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ	

aAdd( aSIX, { ;
	'CZ2'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'CZ2_FILIAL+CZ2_NRORMN'													, ; //CHAVE
	'Ordem Manut'															, ; //DESCRICAO
	'Orden Mant'															, ; //DESCSPA
	'Maint. Order'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'CZ2'																	, ; //INDICE
	'5'																		, ; //ORDEM
	'CZ2_FILIAL+CZ2_TPSTSP'													, ; //CHAVE
	'Estado'																, ; //DESCRICAO
	'Estado'																, ; //DESCSPA
	'State'																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ
			 

//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( "SIX" )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt    := .F.
	lDelInd := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		cTexto += "อndice criado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF
	Else
		lAlt := .T.
		aAdd( aArqUpd, aSIX[nI][1] )
		If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "") == ;
		    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
			cTexto += "Chave do ํndice alterado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF
			lDelInd := .T. // Se for alteracao precisa apagar o indice do banco
		Else
			cTexto += "Indice alterado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF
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

	oProcess:IncRegua2( "Atualizando ํndices..." )

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX6 บ Autor ณ TOTVS Protheus     บ Data ณ  20/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX6 - Parโmetros    ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX6   - Gerado por COMPADIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX6( cTexto )
Local aEstrut   := {}
Local aSX6      := {}
Local cAlias    := ""
Local lContinua := .T.
Local lReclock  := .T.
Local nI        := 0
Local nJ        := 0
Local nTamFil   := Len( SX6->X6_FIL )
Local nTamVar   := Len( SX6->X6_VAR )

cTexto  += "Inicio da Atualizacao" + " SX6" + CRLF + CRLF

aEstrut := { "X6_FIL"    , "X6_VAR"  , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , "X6_DSCSPA1",;
             "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI" , "X6_PYME" , "X6_VALID"}

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_SFCCDCL'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Calendแrio Gen้rico SFC'												, ; //X6_DESCRIC
	'Calendario SFC'														, ; //X6_DSCSPA
	'SFC Calendar'															, ; //X6_DSCENG
	'Necessario informar um Calendario existente no'						, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	'M๓dulo SIGASFC - Chใo de Fแbrica'										, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	''																		, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		, ; //X6_PYME
	''																		} ) //X6_VALID

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_SFCCDTN'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Modelo Turno SFC'														, ; //X6_DESCRIC
	'Modelo Turno SFC'														, ; //X6_DSCSPA
	'SFC Shift Model'														, ; //X6_DSCENG
	'Necessario informar um Modelo Turno existente no'						, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	'M๓dulo SIGASFC - Chใo de Fแbrica'										, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	''																		, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		, ; //X6_PYME
	''																		} ) //X6_VALID
	
aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_SFCEDRP'															, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	'Indica se fecha automaticamente split/opera็ใo'						, ; //X6_DESCRIC
	'Indica si fecha automaticamente split/operacion'						, ; //X6_DSCSPA
	'Indicates if automaticaly closes split/operation'						, ; //X6_DSCENG
	'quando quantidade reportada na opera็ใo seja maior'					, ; //X6_DESC1
	'cuando cant reportada en la operac. sea mayor'							, ; //X6_DSCSPA1
	'when reported amount in operation is higher than'						, ; //X6_DSCENG1
	'ou igual a previsa. Nใo - Mantem abertos.'								, ; //X6_DESC2
	'o igual a la prevista. No - Mantiene abiertos.'						, ; //X6_DSCSPA2
	'or equal to the planned. No - Keep open.'								, ; //X6_DSCENG2
	'F'																		, ; //X6_CONTEUD
	'F'																		, ; //X6_CONTSPA
	'F'																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		, ; //X6_PYME
	''																		} ) //X6_VALID
	
aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_SFCMNHI'															, ; //X6_VAR
	'N'																		, ; //X6_TIPO
	'Indica qual hora de inํcio serแ proposta para Para'					, ; //X6_DESCRIC
	'Indica la hora de inicio propuesta para Para'							, ; //X6_DSCSPA
	'Indicates start time to be proposed for'								, ; //X6_DSCENG
	'da Programada (1-Inํcio do Turno da Mแquina, 2-Hor'					, ; //X6_DESC1
	'da Programada (1-Inicio del Turno de Maquina, 2-Ho'					, ; //X6_DSCSPA1
	'Programmed Stop (1-Machine Start Shift, 2-'							, ; //X6_DSCENG1
	'a de Aloca็ใo, 3=Hora Informada'										, ; //X6_DESC2
	'a de Asignacion, 3=Hora Informada'										, ; //X6_DSCSPA2
	'Allocation Time, 3=Indicated Time)'									, ; //X6_DSCENG2
	'1'																		, ; //X6_CONTEUD
	'1'																		, ; //X6_CONTSPA
	'1'																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		, ; //X6_PYME
	''																		} ) //X6_VALID
	
aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_SFCMTSP'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'C๓digo do motivo de parada padrใo para integra็ใo'						, ; //X6_DESCRIC
	'Codigo del motivo de parada estandar para integ.'						, ; //X6_DSCSPA
	'Reason code for standard stop for integration'							, ; //X6_DSCENG
	'da manuten็ใo (SIGAMNT) com o Chใo de Fแbrica (SIG'					, ; //X6_DESC1
	'de Mantenim (SIGAMNT) con el Piso de Fabrica (SIG'						, ; //X6_DSCSPA1
	'of Maintenance (SIGAMNT) with Shop Floor (SIG'							, ; //X6_DSCENG1
	'ASFC)'																	, ; //X6_DESC2
	'ASFC)'																	, ; //X6_DSCSPA2
	'ASFC)'																	, ; //X6_DSCENG2
	''																		, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		, ; //X6_PYME
	'SFCXVLDSP()'															} ) //X6_VALID	
	
aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_SFCQTAP'															, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	'Saldo a ser apontado serแ de quantidade Aprovada.'						, ; //X6_DESCRIC
	'Saldo que se apuntara sera de la cant. Aprobada'						, ; //X6_DSCSPA
	'Balance to be annotated id the approved amount.'						, ; //X6_DSCENG
	'Se "Nใo" o saldo a ser apontado serแ de quantidade'					, ; //X6_DESC1
	'Si "No" el saldo que se apuntara sera de cant'							, ; //X6_DSCSPA1
	'If "No", balance to be annotated is the amount'						, ; //X6_DSCENG1
	'Reportada.'															, ; //X6_DESC2
	'Reportada.'															, ; //X6_DSCSPA2
	'Reported.'																, ; //X6_DSCENG2
	'T'																		, ; //X6_CONTEUD
	'T'																		, ; //X6_CONTSPA
	'T'																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		, ; //X6_PYME
	''																		} ) //X6_VALID		

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_SFCTPRE'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Selecionar o tipo de relogio a ser utilizado.'							, ; //X6_DESCRIC
	'Seleccionar el tipo de reloj que se utilizara.'						, ; //X6_DSCSPA
	'Selects the type of clock to be used.'									, ; //X6_DSCENG
	'1=Horแrio;2=Centesimal'												, ; //X6_DESC1
	'1=Horario;2=Centesimal'												, ; //X6_DSCSPA1
	'1=Time; 2=Centesimal'													, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'1'																		, ; //X6_CONTEUD
	'1'																		, ; //X6_CONTSPA
	'1'																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		, ; //X6_PYME
	''																		} ) //X6_VALID

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_SFRQMB'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Tipo de Movimento a ser utilizado pelo m๓dulo Chใo'					, ; //X6_DESCRIC
	'Tipo Movimiento que se utilizara en el modulo Piso'					, ; //X6_DSCSPA
	'Type of movement used by factory-floor'								, ; //X6_DSCENG
	'de Fแbrica ao fazer requisi็๕es e apontamentos de'						, ; //X6_DESC1
	'de Fabrica al hacer solicitudes y apuntes de'							, ; //X6_DSCSPA1
	'while requiring labour force'											, ; //X6_DSCENG1
	'mใo de obra.'															, ; //X6_DESC2
	'mano de obra.'															, ; //X6_DSCSPA2
	'annotations.'															, ; //X6_DSCENG2
	''																		, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		, ; //X6_PYME
	''																		} ) //X6_VALID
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

	If !( aSX6[nI][1] $ cAlias )
		cAlias += aSX6[nI][1] + "/"
	EndIf

	RecLock( "SX6", lReclock )
	For nJ := 1 To Len( aSX6[nI] )
		if lReclock .OR. (!lReclock .AND. (aEstrut[nJ] != "X6_CONTEUD" .AND. aEstrut[nJ] != "X6_CONTSPA" .AND. "X6_CONTENG" != aEstrut[nJ]))
		
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX6[nI][nJ] )
			EndIf
		Endif
	Next nJ
	
	dbCommit()
	MsUnLock()

	oProcess:IncRegua2( "Atualizando Arquivos (SX6)..." )

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX7 บ Autor ณ TOTVS Protheus     บ Data ณ  20/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX7 - Gatilhos      ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX7   - Gerado por COMPADIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX7( cTexto )
Local aEstrut   := {}
Local aSX7      := {}
Local aSX7del   := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )

cTexto  += "Inicio da Atualizacao" + " SX7" + CRLF + CRLF

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }

//
// Campo CYB_CDCETR
//
aAdd( aSX7, { ;
	'CYB_CDCETR'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("CYI",1,xFilial("CYI")+M->CYB_CDCETR,"CYI_DSCETR")'			, ; //X7_REGRA
	'CYB_DSCETR'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'CYB_CDCETR'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'POSICIONE("CYI",1,XFILIAL("CYI")+M->CYB_CDCETR, "CYI_CDARPO")'			, ; //X7_REGRA
	'CYB_CDARPO'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC
	
aAdd( aSX7, { ;
	'CYB_CDCETR'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'POSICIONE("CYI",1,XFILIAL("CYI")+M->CYB_CDCETR, "CYI_TPPC")'			, ; //X7_REGRA
	'CYB_TPPC'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC	
	
aAdd( aSX7, { ;
	'CYB_CDCETR'															, ; //X7_CAMPO
	'004'																	, ; //X7_SEQUENC
	'POSICIONE("CYI",1,XFILIAL("CYI")+M->CYB_CDCETR, "CYI_TPMOD")'			, ; //X7_REGRA
	'CYB_TPMOD'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC		
	
aAdd( aSX7, { ;
	'CYV_DTBGSU'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SFCA314DIS()'															, ; //X7_REGRA
	'CYV_DTBGSU'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC			
	
aAdd( aSX7, { ;
	'CYB_DTEDSU'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SFCA314DFS()'															, ; //X7_REGRA
	'CYV_DTEDSU'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC			
	
aAdd( aSX7, { ;
	'CYV_HRBGSU'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SFCA314DIS()'															, ; //X7_REGRA
	'CYV_DTBGSU'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC			
	
aAdd( aSX7, { ;
	'CYV_HREDSU'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SFCA314DFS()'															, ; //X7_REGRA
	'CYV_DTEDSU'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC			
	
aAdd( aSX7, { ;
	'CYV_DTRPBG'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SFCA314DRB()'															, ; //X7_REGRA
	'CYV_DTRPBG'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC			
	
aAdd( aSX7, { ;
	'CYV_DTRPED'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SFCA314DRE()'															, ; //X7_REGRA
	'CYV_DTRPED'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC				
	
aAdd( aSX7, { ;
	'CYV_HRRPBG'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SFCA314DRB()'															, ; //X7_REGRA
	'CYV_DTRPBG'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC				
	
aAdd( aSX7, { ;
	'CYV_HRRPED'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SFCA314DRE()'															, ; //X7_REGRA
	'CYV_DTRPED'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC
	
aAdd( aSX7, { ;
	'CYV_QTATRP'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SFCA314QTR()'															, ; //X7_REGRA
	'CYV_QTATRP'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC				
	
aAdd( aSX7, { ;
	'CYX_DTBGSP'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SFCA311CalculaTempos()'												, ; //X7_REGRA
	'CYX_HRTEEX'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC			
	
aAdd( aSX7, { ;
	'CYX_HRBGSP'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SFCA311CalculaTempos()'												, ; //X7_REGRA
	'CYX_HRTEEX'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC				
	
aAdd( aSX7, { ;
	'CYX_HCBGSP'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SFCA311CalculaTempos()'												, ; //X7_REGRA
	'CYX_HRTEEX'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC				
	
aAdd( aSX7, { ;
	'CYX_HREDSP'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SFCA311CalculaTempos()'												, ; //X7_REGRA
	'CYX_HRTEEX'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC				
	
aAdd( aSX7, { ;
	'CYX_HCEDSP'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SFCA311CalculaTempos()'												, ; //X7_REGRA
	'CYX_HRTEEX'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC					
	
aAdd( aSX7, { ;
	'CZ0_CDFE'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SFCA314CFE(M->CZ0_CDFE)'												, ; //X7_REGRA
	'CZ0_CDFE'												   				, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC		

aAdd( aSX7, { ;
	'CZ0_CDFE'																, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'POSICIONE("CYH",1,XFILIAL("CYH")+"2"+M->CZ0_CDFE,"CYH_IDRC")'			, ; //X7_REGRA
	'CZ0_IDFE'												   				, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC		

aAdd( aSX7, { ;
	'CZ0_CDFE'																, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	'POSICIONE("CYH",1,XFILIAL("CYH")+"2"+M->CZ0_CDFE,"CYH_NMRC")'			, ; //X7_REGRA
	'CZ0_DSFE'												   				, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC
	
aAdd( aSX7, { ;
	'CZ1_CDOE'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'POSICIONE("CYH",1,XFILIAL("CYH")+"1"+M->CZ1_CDOE,"CYH_NMRC")'		    , ; //X7_REGRA 
	'CZ1_DSOE'												   				, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC				

aAdd( aSX7, { ;
	'CZ1_CDOE'																, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'POSICIONE("CYH",1,XFILIAL("CYH")+"1"+M->CZ1_CDOE,"CYH_IDRC")'		, ; //X7_REGRA
	'CZ1_IDRCOE'												   				, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC
	
//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSX7 ) )

dbSelectArea( "SX7" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX7 )

	If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ) )

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			cTexto += "Foi incluํdo o gatilho " + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF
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

Next nI

// Eliminando registros
aAdd( aSX7del, { ;
	'CZ0_IDFE'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	''																		, ; //X7_REGRA
	''														   				, ; //X7_CDOMIN
	''																		, ; //X7_TIPO
	''																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC		

aAdd( aSX7del, { ;
	'CZ0_IDFE'																, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	''																		, ; //X7_REGRA
	''														   				, ; //X7_CDOMIN
	''																		, ; //X7_TIPO
	''																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC		

aAdd( aSX7del, { ;
	'CZ0_IDFE'																, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	''																		, ; //X7_REGRA
	''														   				, ; //X7_CDOMIN
	''																		, ; //X7_TIPO
	''																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	''																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC		
	
For nI := 1 To Len(aSX7del)

	if SX7->( dbSeek( PadR( aSX7del[nI][1], nTamSeek ) + aSX7del[nI][2] ) )
		DBRLock()
        DBDelete()   
        DBUnlock()
	Endif
	
Next nI

cTexto += CRLF + "Final da Atualizacao" + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSXA บ Autor ณ TOTVS Protheus     บ Data ณ  20/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SXA - Pastas        ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSXA   - Gerado por COMPADIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSXA( cTexto )
Local aEstrut   := {}
Local aSXA      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0

cTexto  += "Inicio da Atualizacao" + " SXA" + CRLF + CRLF

aEstrut := { "XA_ALIAS", "XA_ORDEM", "XA_DESCRIC", "XA_DESCSPA", "XA_DESCENG", "XA_PROPRI" }

//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSXA ) )

dbSelectArea( "SXA" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXA )

	If !SXA->( dbSeek( aSXA[nI][1] + aSXA[nI][2] ) )

		If !( aSXA[nI][1] $ cAlias )
			cAlias += aSXA[nI][1] + "/"
		EndIf

		RecLock( "SXA", .T. )
		For nJ := 1 To Len( aSXA[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSXA[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()

		cTexto += "Foi incluํda a pasta " + aSXA[nI][1] + "/" + aSXA[nI][2]  + CRLF

		oProcess:IncRegua2( "Atualizando Arquivos (SXA)..." )

	EndIf

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SXA" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSXB บ Autor ณ TOTVS Protheus     บ Data ณ  20/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SXB - Consultas Pad ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSXB   - Gerado por COMPADIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSXB( cTexto )
Local aEstrut   := {}
Local aSXB      := {}
Local aSXBdel   := {}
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
// Consulta CYB001
//
aAdd( aSXBdel, { ;
	'CYB001'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CYB_DSMQ'																} ) //XB_CONTEM

//
// Consulta CYB002
//
aAdd( aSXBdel, { ;
	'CYB002'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CYB_DSMQ'																} ) //XB_CONTEM
	
//
// Consulta CYc001
//
aAdd( aSXB, { ;
	'CYC001'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CYC->CYC_CDMQ == _MaqSFC310 .AND. CYC->CYC_TPRC == "2"'				} ) //XB_CONTEM	

aAdd( aSXB, { ;
	'CYC001'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CYC_CDRC'																} ) //XB_CONTEM		

//
// Consulta CYH004
//
aAdd( aSXB, { ;
	'CYH004'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Equipes da มrea'														, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CYH'																	} ) //XB_CONTEM	
	
aAdd( aSXB, { ;
	'CYH004'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'C๓digo'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CYH_CDRC'																} ) //XB_CONTEM		

aAdd( aSXB, { ;
	'CYH004'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SFCA317FIL(2)'																	} ) //XB_CONTEM	
	
//
// Consulta CYH005
//
aAdd( aSXB, { ;
	'CYH005'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Operadores da มrea'													, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CYH'																	} ) //XB_CONTEM	
	
aAdd( aSXB, { ;
	'CYH005'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'C๓digo'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		} ) //XB_CONTEM	
	
aAdd( aSXB, { ;
	'CYH005'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		} ) //XB_CONTEM	
	
aAdd( aSXB, { ;
	'CYH005'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'C๓digo'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CYH_CDRC'																} ) //XB_CONTEM	
	
aAdd( aSXB, { ;
	'CYH005'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descri็ใo'																, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CYH_NMRC'																} ) //XB_CONTEM	
	
aAdd( aSXB, { ;
	'CYH005'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'C๓digo'																	, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CYH_CDRC'																} ) //XB_CONTEM	
	
aAdd( aSXB, { ;
	'CYH005'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SFCA317FIL(1)'															} ) //XB_CONTEM	
	
//
// Consulta CYM001
//
aAdd( aSXBdel, { ;
	'CYM001'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CYM_DSTN'																} ) //XB_CONTEM

//
// Consulta CYN001
//
aAdd( aSXBdel, { ;
	'CYN001'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CYN->CYN_DSSP'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CYN001'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CYN->CYN_LGSU == .T.'													} ) //XB_CONTEM

//
// Consulta CYN002
//
aAdd( aSXBdel, { ;
	'CYN002'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CYN_DSSP'																} ) //XB_CONTEM

//
// Consulta CYN003
//
aAdd( aSXBdel, { ;
	'CYN003'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CYN_DSSP'																} ) //XB_CONTEM

//
// Consulta CYO001
//
aAdd( aSXBdel, { ;
	'CYO001'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CYO->CYO_DSRF'															} ) //XB_CONTEM

//
// Consulta CYQ001
//
aAdd( aSXBdel, { ;
	'CYQ001'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CYQ_CDAC'																} ) //XB_CONTEM

aAdd( aSXBdel, { ;
	'CYQ001'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CYQ_DSAC'																} ) //XB_CONTEM
	
//
// Consulta CYU001
//	
aAdd( aSXB, { ;
	'CYU001'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Meta Mแquina'															, ; //XB_DESCRI
	'Meta Maquina'															, ; //XB_DESCSPA
	'Machine Target'														, ; //XB_DESCENG
	'CYU'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CYU001'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Meta'																	, ; //XB_DESCRI
	'Meta'																	, ; //XB_DESCSPA
	'Target'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM	
	
aAdd( aSXB, { ;
	'CYU001'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Meta'																	, ; //XB_DESCRI
	'Meta'																	, ; //XB_DESCSPA
	'Target'																, ; //XB_DESCENG
	'CYU_CDMEPO'															} ) //XB_CONTEM		
	
aAdd( aSXB, { ;
	'CYU001'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descri็ใo Meta'														, ; //XB_DESCRI
	'Descripcion Meta'														, ; //XB_DESCSPA
	'Target Description'													, ; //XB_DESCENG
	'CYU_DSME'																} ) //XB_CONTEM			
	
aAdd( aSXB, { ;
	'CYU001'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Tipo da Meta'															, ; //XB_DESCRI
	'Tipo de Meta'															, ; //XB_DESCSPA
	'Target Type'															, ; //XB_DESCENG
	'CYU_TPME'																} ) //XB_CONTEM				
	
aAdd( aSXB, { ;
	'CYU001'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''						  												, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CYU->CYU_CDMEPO'														} ) //XB_CONTEM				
	
//
// Consulta CYY001
//
aAdd( aSXB, { ;
	'CYY001'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CYY->CYY_CDMQ == MV_PAR01 .OR. Empty(CYY->CYY_CDMQ)'					} ) //XB_CONTEM
	
aAdd( aSXB, { ;
	'CYY001'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Centro Trab.'															, ; //XB_DESCRI
	'Centro Trab.'															, ; //XB_DESCSPA
	'Labor Center'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM	
	
aAdd( aSXB, { ;
	'CYY001'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Ordem Produ็ใo'														, ; //XB_DESCRI
	'Orden Produccion'														, ; //XB_DESCSPA
	'Production Order'														, ; //XB_DESCENG
	'CYY_NRORPO'															} ) //XB_CONTEM	
	
aAdd( aSXB, { ;
	'CYY001'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Opera็ใo'																, ; //XB_DESCRI
	'Operacion'																, ; //XB_DESCSPA
	'Operation'																, ; //XB_DESCENG
	'CYY_IDAT'																} ) //XB_CONTEM	
	
aAdd( aSXB, { ;
	'CYY001'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Split'																	, ; //XB_DESCRI
	'Split'																	, ; //XB_DESCSPA
	'Split'																	, ; //XB_DESCENG
	'CYY_IDATQO'															} ) //XB_CONTEM		

//
// Consulta CZ3001
//
aAdd( aSXBdel, { ;
	'CZ3001'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'CZ3_DSAC'																} ) //XB_CONTEM

//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSXB ) )

dbSelectArea( "SXB" )
dbSetOrder( 1 )

// Eliminando alguns registros desnecessแrios
For nI := 1 To Len( aSXBdel )
	If !Empty( aSXBdel[nI][1] )
		if SXB->( dbSeek( PadR( aSXBdel[nI][1], Len( SXB->XB_ALIAS ) ) + aSXBdel[nI][2] + aSXBdel[nI][3] + aSXBdel[nI][4] ) )
			DBRLock()
         	DBDelete()   
            DBUnlock()
		Endif
	Endif
Next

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

				//
				// Se o campo estiver diferente da estrutura
				//
				If aEstrut[nJ] == SXB->( FieldName( nJ ) ) .AND. ;
					!StrTran( AllToChar( SXB->( FieldGet( nJ ) ) ), " ", "" ) == ;
					 StrTran( AllToChar( aSXB[nI][nJ]            ), " ", "" )

					cMsg := "A consulta padrao " + aSXB[nI][1] + " estแ com o " + SXB->( FieldName( nJ ) ) + ;
					" com o conte๚do" + CRLF + ;
					"[" + RTrim( AllToChar( SXB->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;
					", e este ้ diferente do conte๚do" + CRLF + ;
					"[" + RTrim( AllToChar( aSXB[nI][nJ] ) ) + "]" + CRLF +;
					"Deseja substituir ? "

					If      lTodosSim
						nOpcA := 1
					ElseIf  lTodosNao
						nOpcA := 2
					Else
						nOpcA := Aviso( "ATUALIZAวรO DE DICIONมRIOS E TABELAS", cMsg, { "Sim", "Nใo", "Sim p/Todos", "Nใo p/Todos" }, 3, "Diferen็a de conte๚do - SXB" )
						lTodosSim := ( nOpcA == 3 )
						lTodosNao := ( nOpcA == 4 )

						If lTodosSim
							nOpcA := 1
							lTodosSim := MsgNoYes( "Foi selecionada a op็ใo de REALIZAR TODAS altera็๕es no SXB e NรO MOSTRAR mais a tela de aviso." + CRLF + "Confirma a a็ใo [Sim p/Todos] ?" )
						EndIf

						If lTodosNao
							nOpcA := 2
							lTodosNao := MsgNoYes( "Foi selecionada a op็ใo de NรO REALIZAR nenhuma altera็ใo no SXB que esteja diferente da base e NรO MOSTRAR mais a tela de aviso." + CRLF + "Confirma esta a็ใo [Nใo p/Todos]?" )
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

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX1 บ Autor ณ TOTVS Protheus     บ Data ณ  20/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX1 - Perguntas     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX1   - Gerado por COMPADIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
// Perguntas SFCA008
//
aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Ordem De ?'															, ; //X1_PERGUNT
	'ฟDe Orden ?'															, ; //X1_PERSPA
	'Order From ?'															, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	20																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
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
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Ordem At้ ?'															, ; //X1_PERGUNT
	'ฟA Orden ?'															, ; //X1_PERSPA
	'Order TO ?'															, ; //X1_PERENG
	'MV_CH2'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	20																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'99999999999999999999'													, ; //X1_CNT01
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
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'Estabelecimento De ?'													, ; //X1_PERGUNT
	'ฟDe Establecimiento ?'													, ; //X1_PERSPA
	'Establishment From ?'													, ; //X1_PERENG
	'MV_CH3'																		, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	5																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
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
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'Estabelecimento At้ ?'													, ; //X1_PERGUNT
	'ฟA Establecimiento ?'													, ; //X1_PERSPA
	'Establishment To ?'													, ; //X1_PERENG
	'MV_CH4'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	5																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'ZZZZZ'																	, ; //X1_CNT01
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
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'05'																	, ; //X1_ORDEM
	'Linha De ?'															, ; //X1_PERGUNT
	'ฟDe Linea ?'															, ; //X1_PERSPA
	'Line From ?'															, ; //X1_PERENG
	'MV_CH5'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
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
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'999'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'06'																	, ; //X1_ORDEM
	'Linha At้ ?'															, ; //X1_PERGUNT
	'ฟA Linea ?'															, ; //X1_PERSPA
	'Line To ?'																, ; //X1_PERENG
	'MV_CH6'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'999'																	, ; //X1_CNT01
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
	'999'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'07'																	, ; //X1_ORDEM
	'Dep๓sito De ?'															, ; //X1_PERGUNT
	'ฟDe Deposito ?'														, ; //X1_PERSPA
	'Deposit From ?'														, ; //X1_PERENG
	'MV_CH7'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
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
	''																		, ; //X1_PYME
	'024'																	, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'08'																	, ; //X1_ORDEM
	'Dep๓sito At้ ?'														, ; //X1_PERGUNT
	'ฟA Deposito ?'															, ; //X1_PERSPA
	'Deposit To ?'															, ; //X1_PERENG
	'MV_CH8'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'ZZZ'																	, ; //X1_CNT01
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
	'024'																	, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'09'																	, ; //X1_ORDEM
	'Planejador De ?'														, ; //X1_PERGUNT
	'ฟDe Planificador ?'													, ; //X1_PERSPA
	'Planner From ?'														, ; //X1_PERENG
	'MV_CH9'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	12																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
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
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'10'																	, ; //X1_ORDEM
	'Planejador At้ ?'														, ; //X1_PERGUNT
	'ฟA Planificador ?'														, ; //X1_PERSPA
	'Planner To ?'															, ; //X1_PERENG
	'MV_CHA'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	12																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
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
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'11'																	, ; //X1_ORDEM
	'Item De ?'																, ; //X1_PERGUNT
	'ฟDe Item ?'															, ; //X1_PERSPA
	'From Item ?'															, ; //X1_PERENG
	'MV_CHB'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	20																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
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
	''																		, ; //X1_PYME
	'030'																	, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'12'																	, ; //X1_ORDEM
	'Item At้ ?'															, ; //X1_PERGUNT
	'ฟA Item ?'																, ; //X1_PERSPA
	'To Item ?'																, ; //X1_PERENG
	'MV_CHC'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	20																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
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
	''																		, ; //X1_PYME
	'030'																	, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'13'																	, ; //X1_ORDEM
	'Familia De ?'															, ; //X1_PERGUNT
	'ฟDe Familia ?'															, ; //X1_PERSPA
	'Family From ?'															, ; //X1_PERENG
	'MV_CHD'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	10																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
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
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'14'																	, ; //X1_ORDEM
	'Familia At้ ?'															, ; //X1_PERGUNT
	'ฟA Familia ?'															, ; //X1_PERSPA
	'Family To ?'															, ; //X1_PERENG
	'MV_CHE'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	10																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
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
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'15'																	, ; //X1_ORDEM
	'Grupo Estoque De ?'													, ; //X1_PERGUNT
	'ฟDe Grupo stock ?'														, ; //X1_PERSPA
	'Stock Group From ?'													, ; //X1_PERENG
	'MV_CHF'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	10																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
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
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'16'																	, ; //X1_ORDEM
	'Grupo Estoque At้ ?'													, ; //X1_PERGUNT
	'ฟA Grupo Stock ?'														, ; //X1_PERSPA
	'Stock Group To ?'														, ; //X1_PERENG
	'MV_CHG'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	10																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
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
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'17'																	, ; //X1_ORDEM
	'Unidade Neg๓cio De ?'													, ; //X1_PERGUNT
	'ฟDe Unidad Negocio ?'													, ; //X1_PERSPA
	'Business Unit From ?'													, ; //X1_PERENG
	'MV_CHH'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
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
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'18'																	, ; //X1_ORDEM
	'Unidade Neg๓cio At้ ?'													, ; //X1_PERGUNT
	'ฟA Unidad Negocio ?'													, ; //X1_PERSPA
	'Business Unit To ?'													, ; //X1_PERENG
	'MV_CHI'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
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
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'19'																	, ; //X1_ORDEM
	'Data De ?'																, ; //X1_PERGUNT
	'ฟDe Fecha ?'															, ; //X1_PERSPA
	'From Date ?'															, ; //X1_PERENG
	'MV_CHJ'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																	, ; //X1_CNT01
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
	'SFCA008'																, ; //X1_GRUPO
	'20'																	, ; //X1_ORDEM
	'Data At้ ?'															, ; //X1_PERGUNT
	'ฟA Fecha ?'															, ; //X1_PERSPA
	'To Date ?'																, ; //X1_PERENG
	'MV_CHJ'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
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
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'21'																	, ; //X1_ORDEM
	'Nใo Iniciada ?'														, ; //X1_PERGUNT
	'ฟNo Iniciada ?'														, ; //X1_PERSPA
	'Not Started ?'															, ; //X1_PERENG
	'MV_CHL'																		, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'S'																		, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	'N'																		, ; //X1_VAR02
	'Nใo'																	, ; //X1_DEF02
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
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'22'																	, ; //X1_ORDEM
	'Separada ?'															, ; //X1_PERGUNT
	'ฟSeparada ?'															, ; //X1_PERSPA
	'Separated ?'															, ; //X1_PERENG
	'MV_CHM'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'S'																		, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	'N'																		, ; //X1_VAR02
	'Nใo'																	, ; //X1_DEF02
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
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'23'																	, ; //X1_ORDEM
	'Terminada ?'															, ; //X1_PERGUNT
	'ฟFinalizada ?'															, ; //X1_PERSPA
	'Concluded ?'															, ; //X1_PERENG
	'MV_CHN'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'S'																		, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	'N'																		, ; //X1_VAR02
	'Nใo'																	, ; //X1_DEF02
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
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'24'																	, ; //X1_ORDEM
	'Iniciada ?'															, ; //X1_PERGUNT
	'ฟIniciada ?'															, ; //X1_PERSPA
	'Started ?'																, ; //X1_PERENG
	'MV_CHO'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'S'																		, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	'N'																		, ; //X1_VAR02
	'Nใo'																	, ; //X1_DEF02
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
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'25'																	, ; //X1_ORDEM
	'Liberada ?'															, ; //X1_PERGUNT
	'ฟLiberada ?'															, ; //X1_PERSPA
	'Approved ?'															, ; //X1_PERENG
	'MV_CHP'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'S'																		, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	'N'																		, ; //X1_VAR02
	'Nใo'																	, ; //X1_DEF02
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
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'26'																	, ; //X1_ORDEM
	'Finalizada ?'															, ; //X1_PERGUNT
	'ฟFinalizada ?'															, ; //X1_PERSPA
	'Concluded ?'															, ; //X1_PERENG
	'MV_CHQ'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'S'																		, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	'N'																		, ; //X1_VAR02
	'Nใo'																	, ; //X1_DEF02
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
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'27'																	, ; //X1_ORDEM
	'Alocada ?'																, ; //X1_PERGUNT
	'ฟAsignada ?'															, ; //X1_PERSPA
	'Allocated ?'															, ; //X1_PERENG
	'MV_CHR'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'S'																		, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	'N'																		, ; //X1_VAR02
	'Nใo'																	, ; //X1_DEF02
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
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'28'																	, ; //X1_ORDEM
	'Requisitada ?'															, ; //X1_PERGUNT
	'ฟRequisitada ?'														, ; //X1_PERSPA
	'Required ?'															, ; //X1_PERENG
	'MV_CHS'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'S'																		, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	'N'																		, ; //X1_VAR02
	'Nใo'																	, ; //X1_DEF02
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
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'29'																	, ; //X1_ORDEM
	'Interna ?'																, ; //X1_PERGUNT
	'ฟInterna ?'															, ; //X1_PERSPA
	'Internal ?'															, ; //X1_PERENG
	'MV_CHT'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'S'																		, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	'N'																		, ; //X1_VAR02
	'Nใo'																	, ; //X1_DEF02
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
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'30'																	, ; //X1_ORDEM
	'Interna/Externa ?'														, ; //X1_PERGUNT
	'ฟInterna/Externa ?'													, ; //X1_PERSPA
	'Internal/External ?'													, ; //X1_PERENG
	'MV_CHU'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'S'																		, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	'N'																		, ; //X1_VAR02
	'Nใo'																	, ; //X1_DEF02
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
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'31'																	, ; //X1_ORDEM
	'Externa ?'																, ; //X1_PERGUNT
	'ฟExterna ?'															, ; //X1_PERSPA
	'External ?'															, ; //X1_PERENG
	'MV_CHV'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'S'																		, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	'N'																		, ; //X1_VAR02
	'Nใo'																	, ; //X1_DEF02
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
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'32'																	, ; //X1_ORDEM
	'Ferramenta ?'															, ; //X1_PERGUNT
	'ฟHerramienta ?'														, ; //X1_PERSPA
	'Tool ?'																, ; //X1_PERENG
	'MV_CHW'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'S'																		, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	'N'																		, ; //X1_VAR02
	'Nใo'																	, ; //X1_DEF02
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
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'33'																	, ; //X1_ORDEM
	'Manuten็ใo ?'															, ; //X1_PERGUNT
	'ฟMantenimiento ?'														, ; //X1_PERSPA
	'Maintenance ?'															, ; //X1_PERENG
	'MV_CHX'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'S'																		, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	'N'																		, ; //X1_VAR02
	'Nใo'																	, ; //X1_DEF02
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
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'34'																	, ; //X1_ORDEM
	'Conserto ?'															, ; //X1_PERGUNT
	'ฟReparacion ?'															, ; //X1_PERSPA
	'Repair ?'																, ; //X1_PERENG
	'MV_CHY'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'S'																		, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	'N'																		, ; //X1_VAR02
	'Nใo'																	, ; //X1_DEF02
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
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'35'																	, ; //X1_ORDEM
	'Retrabalho ?'															, ; //X1_PERGUNT
	'ฟRetrabajo ?'															, ; //X1_PERSPA
	'Rework ?'																, ; //X1_PERENG
	'MV_CHZ'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'S'																		, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	'N'																		, ; //X1_VAR02
	'Nใo'																	, ; //X1_DEF02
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
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'36'																	, ; //X1_ORDEM
	'Reaproveitamento ?'													, ; //X1_PERGUNT
	'ฟReaprovechamiento ?'													, ; //X1_PERSPA
	'Reuse ?'																, ; //X1_PERENG
	'MV_CH['																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'S'																		, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	'N'																		, ; //X1_VAR02
	'Nใo'																	, ; //X1_DEF02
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
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'37'																	, ; //X1_ORDEM
	'Ativo Fixo ?'															, ; //X1_PERGUNT
	'ฟActivo Fijo ?'														, ; //X1_PERSPA
	'Fixed Asset ?'															, ; //X1_PERENG
	'MV_CH\'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'S'																		, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	'N'																		, ; //X1_VAR02
	'Nใo'																	, ; //X1_DEF02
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
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008'																, ; //X1_GRUPO
	'38'																	, ; //X1_ORDEM
	'Remover existentes ?'													, ; //X1_PERGUNT
	'ฟEliminar existentes ?'												, ; //X1_PERSPA
	'Remove existing ?'														, ; //X1_PERENG
	'MV_CH]'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'S'																		, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	'N'																		, ; //X1_VAR02
	'Nใo'																	, ; //X1_DEF02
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
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

//
// Perguntas SFCA008PCP
//
aAdd( aSX1, { ;
	'SFCA008PCP'															, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Ordem De ?'															, ; //X1_PERGUNT
	'ฟDe Orden ?'															, ; //X1_PERSPA
	'Order From ?'															, ; //X1_PERENG
	''																		, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	20																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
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
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008PCP'															, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Ordem At้ ?'															, ; //X1_PERGUNT
	'ฟA Orden ?'															, ; //X1_PERSPA
	'Order TO ?'															, ; //X1_PERENG
	''																		, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	20																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'99999999999999999999'																		, ; //X1_CNT01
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
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008PCP'															, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'Armaz้m De ?'															, ; //X1_PERGUNT
	'ฟDe almacen ?'															, ; //X1_PERSPA
	'Warehouse From ?'														, ; //X1_PERENG
	''																		, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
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
	''																		, ; //X1_PYME
	'024'																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008PCP'															, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'Armaz้m At้ ?'															, ; //X1_PERGUNT
	'ฟA Almacen ?'															, ; //X1_PERSPA
	'Warehouse To ?'														, ; //X1_PERENG
	''																		, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'ZZZ'																		, ; //X1_CNT01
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
	'024'																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008PCP'															, ; //X1_GRUPO
	'05'																	, ; //X1_ORDEM
	'Produto De ?'															, ; //X1_PERGUNT
	'ฟDe Producto ?'														, ; //X1_PERSPA
	'From Product ?'														, ; //X1_PERENG
	''																		, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	15																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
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
	''																		, ; //X1_PYME
	'030'																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008PCP'															, ; //X1_GRUPO
	'06'																	, ; //X1_ORDEM
	'Produto At้ ?'															, ; //X1_PERGUNT
	'ฟA Producto ?'															, ; //X1_PERSPA
	'To Product ?'															, ; //X1_PERENG
	''																		, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	15																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'ZZZZZZZZZZZZZZZ'																		, ; //X1_CNT01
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
	'030'																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL
	
aAdd( aSX1, { ;
	'SFCA008PCP'															, ; //X1_GRUPO
	'07'																	, ; //X1_ORDEM
	'Tipo De ?'																, ; //X1_PERGUNT
	'ฟDe Tipo ?'															, ; //X1_PERSPA
	'Type From ?'															, ; //X1_PERENG
	''																		, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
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
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008PCP'															, ; //X1_GRUPO
	'08'																	, ; //X1_ORDEM
	'Tipo At้ ?'															, ; //X1_PERGUNT
	'ฟA Tipo ?'																, ; //X1_PERSPA
	'Type To ?'																, ; //X1_PERENG
	''																		, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'ZZ'																		, ; //X1_CNT01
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
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008PCP'															, ; //X1_GRUPO
	'09'																	, ; //X1_ORDEM
	'Grupo De ?'															, ; //X1_PERGUNT
	'ฟDe Grupo ?'															, ; //X1_PERSPA
	'Group From ?'															, ; //X1_PERENG
	''																		, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	4																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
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
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA008PCP'															, ; //X1_GRUPO
	'10'																	, ; //X1_ORDEM
	'Grupo At้ ?'															, ; //X1_PERGUNT
	'ฟA Grupo ?'															, ; //X1_PERSPA
	'Group To ?'															, ; //X1_PERENG
	''																		, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	4																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'ZZZZ'																		, ; //X1_CNT01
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
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL	
	
aAdd( aSX1, { ;
	'SFCA008PCP'															, ; //X1_GRUPO
	'11'																	, ; //X1_ORDEM
	'Data De ?'																, ; //X1_PERGUNT
	'ฟDe Fecha ?'															, ; //X1_PERSPA
	'Date From ?'															, ; //X1_PERENG
	''																		, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'01/01/2000'																		, ; //X1_CNT01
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
	'SFCA008PCP'															, ; //X1_GRUPO
	'12'																	, ; //X1_ORDEM
	'Data At้ ?'															, ; //X1_PERGUNT
	'ฟA Fecha ?'															, ; //X1_PERSPA
	'Date To ?'																, ; //X1_PERENG
	''																		, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'31/12/2999'																		, ; //X1_CNT01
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
	'SFCA008PCP'															, ; //X1_GRUPO
	'13'																	, ; //X1_ORDEM
	'Nใo Iniciada ?'														, ; //X1_PERGUNT
	'ฟNo Iniciada ?'														, ; //X1_PERSPA
	'Not Started ?'															, ; //X1_PERENG
	''																		, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'S'																		, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	'N'																		, ; //X1_VAR02
	'Nใo'																	, ; //X1_DEF02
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
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL	
	
aAdd( aSX1, { ;
	'SFCA008PCP'															, ; //X1_GRUPO
	'14'																	, ; //X1_ORDEM
	'Iniciada ?'															, ; //X1_PERGUNT
	'ฟIniciada ?'															, ; //X1_PERSPA
	'Started ?'																, ; //X1_PERENG
	''																		, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'S'																		, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	'N'																		, ; //X1_VAR02
	'Nใo'																	, ; //X1_DEF02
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
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL	
	
aAdd( aSX1, { ;
	'SFCA008PCP'															, ; //X1_GRUPO
	'15'																	, ; //X1_ORDEM
	'Finalizada ?'															, ; //X1_PERGUNT
	'ฟFinalizada ?'															, ; //X1_PERSPA
	'Finished ?'															, ; //X1_PERENG
	''																		, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'S'																		, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	'N'																		, ; //X1_VAR02
	'Nใo'																	, ; //X1_DEF02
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
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL	
	
aAdd( aSX1, { ;
	'SFCA008PCP'															, ; //X1_GRUPO
	'16'																	, ; //X1_ORDEM
	'Remover Existentes ?'													, ; //X1_PERGUNT
	'ฟRemover Existentes ?'													, ; //X1_PERSPA
	'Remove Existing ?'														, ; //X1_PERENG
	''																		, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'S'																		, ; //X1_VAR01
	'Sim'																	, ; //X1_DEF01
	'Si'																	, ; //X1_DEFSPA1
	'Yes'																	, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	'N'																		, ; //X1_VAR02
	'Nใo'																	, ; //X1_DEF02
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
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL	

//
// Perguntas SFCA510
//	
aAdd( aSX1, { ;
	'SFCA510'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Meta ?'																, ; //X1_PERGUNT
	'ฟMeta ?'																, ; //X1_PERSPA
	'Target ?'																, ; //X1_PERENG
	''																		, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	25																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	''																		, ; //X1_GSC
	'NaoVazio() .And. ExistCpo("CYU")'										, ; //X1_VALID
	''																		, ; //X1_VAR01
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
	'CYU001'																, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'SFCA510'																, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Data Refer๊ncia ?'														, ; //X1_PERGUNT
	'ฟFecha Referencia ?'													, ; //X1_PERSPA
	'Reference Date ?'														, ; //X1_PERENG
	''																		, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	''																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'Date()'																, ; //X1_CNT01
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
	'SFCA510'																, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'Hora Refer๊ncia ?'														, ; //X1_PERGUNT
	'ฟHora Referencia ?'													, ; //X1_PERSPA
	'Reference Time ?'														, ; //X1_PERENG
	''																		, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	10																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	''																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'Time()'																, ; //X1_CNT01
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
	'99:99:99'																, ; //X1_PICTURE
	''																		} ) //X1_IDFIL		
	
aAdd( aSX1, { ;
	'SFCA510'																, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'Estabelecimento De ?'													, ; //X1_PERGUNT
	'ฟDe Establecimiento ?'													, ; //X1_PERSPA
	'Establishment From ?'													, ; //X1_PERENG
	''																		, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	5																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	''																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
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
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL
	
aAdd( aSX1, { ;
	'SFCA510'																, ; //X1_GRUPO
	'05'																	, ; //X1_ORDEM
	'Estabelecimento At้ ?'													, ; //X1_PERGUNT
	'ฟDe Establecimiento ?'													, ; //X1_PERSPA
	'Establishment To ?'													, ; //X1_PERENG
	''																		, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	5																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	''																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'ZZZZZ'																	, ; //X1_CNT01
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
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL				
	
aAdd( aSX1, { ;
	'SFCA510'																, ; //X1_GRUPO
	'06'																	, ; //X1_ORDEM
	'มrea de Produ็ใo De ?'													, ; //X1_PERGUNT
	'ฟDe Area de Produccion ?'												, ; //X1_PERSPA
	'Production Area From ?'												, ; //X1_PERENG
	''																		, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	10																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	''																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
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
	'CYA001'																, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL
	
aAdd( aSX1, { ;
	'SFCA510'																, ; //X1_GRUPO
	'07'																	, ; //X1_ORDEM
	'มrea de Produ็ใo At้ ?'												, ; //X1_PERGUNT
	'ฟA Area de Produccion ?'												, ; //X1_PERSPA
	'Production Area To ?'													, ; //X1_PERENG
	''																		, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	10																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	''																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'ZZZZZZZZZZ'															, ; //X1_CNT01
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
	'CYA001'																, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL
	
aAdd( aSX1, { ;
	'SFCA510'																, ; //X1_GRUPO
	'08'																	, ; //X1_ORDEM
	'Centro de Trabalho de ?'												, ; //X1_PERGUNT
	'ฟDe Centro de Trabajo ?'												, ; //X1_PERSPA
	'Work Center From ?'													, ; //X1_PERENG
	''																		, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	10																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	''																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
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
	'CYI001'																, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL
	
aAdd( aSX1, { ;
	'SFCA510'																, ; //X1_GRUPO
	'09'																	, ; //X1_ORDEM
	'Centro de Trabalho at้ ?'												, ; //X1_PERGUNT
	'ฟA Centro de Trabajo ?'												, ; //X1_PERSPA
	'Work Center To ?'														, ; //X1_PERENG
	''																		, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	10																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	''																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'ZZZZZZZZZZ'															, ; //X1_CNT01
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
	'CYI001'																, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL
	
aAdd( aSX1, { ;
	'SFCA510'																, ; //X1_GRUPO
	'10'																	, ; //X1_ORDEM
	'Mแquina de ?'																, ; //X1_PERGUNT
	'ฟDe Mแquina ?'															, ; //X1_PERSPA
	'Machine From ?'														, ; //X1_PERENG
	''																		, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	20																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	''																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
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
	'CYB001'																, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL											
	
aAdd( aSX1, { ;
	'SFCA510'																, ; //X1_GRUPO
	'11'																	, ; //X1_ORDEM
	'Mแquina At้ ?'																, ; //X1_PERGUNT
	'A Mแquina ?'															, ; //X1_PERSPA
	'Machine To ?'															, ; //X1_PERENG
	''																		, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	20																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	''																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'ZZZZZZZZZZZZZZZZZZZZ'													, ; //X1_CNT01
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
	'CYB001'																, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL	
	
//
// Perguntas SFCA310
//
aAdd( aSX1, { ;
	'SFCA310'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Mแquina ?'																, ; //X1_PERGUNT
	'ฟMaquina ?'															, ; //X1_PERSPA
	'Machine ?'																, ; //X1_PERENG
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	20																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'NaoVazio() .AND. ExistCpo("CYB")'										, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''		        														, ; //X1_CNT01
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
	'CYB001'																, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	'"mv_par01"'															, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL
	
aAdd( aSX1, { ;
	'SFCC510'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	'Meta ?'																, ; //X1_PERGUNT
	'ฟMeta ?'																, ; //X1_PERSPA
	'Target ?'																, ; //X1_PERENG
	''																	, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	25																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'NaoVazio() .AND. ExistCpo("CYU")'										, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''		        														, ; //X1_CNT01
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
	'CYU001'																, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL	
	
aAdd( aSX1, { ;
	'SFCC510'																, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	'Data Refer๊ncia ?'														, ; //X1_PERGUNT
	'ฟFecha Referencia ?'													, ; //X1_PERSPA
	'Reference Date ?'														, ; //X1_PERENG
	''																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'DATE()'        														, ; //X1_CNT01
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
	'SFCC510'																, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	'Hora Refer๊ncia ?'														, ; //X1_PERGUNT
	'ฟHora Referencia ?'													, ; //X1_PERSPA
	'Reference Time ?'														, ; //X1_PERENG
	''																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	10																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'TIME()'        														, ; //X1_CNT01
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
	'99:99:99'																, ; //X1_PICTURE
	''																		} ) //X1_IDFIL			
	
aAdd( aSX1, { ;
	'SFCC510'																, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	'Estabelecimento de ?'													, ; //X1_PERGUNT
	'ฟDe Establecimiento ?'													, ; //X1_PERSPA
	'Establishment from ?'													, ; //X1_PERENG
	''																	, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	5																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''		        														, ; //X1_CNT01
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
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL
	
aAdd( aSX1, { ;
	'SFCC510'																, ; //X1_GRUPO
	'05'																	, ; //X1_ORDEM
	'Estabelecimento at้ ?'													, ; //X1_PERGUNT
	'ฟA Establecimiento ?'													, ; //X1_PERSPA
	'Establishment to ?'													, ; //X1_PERENG
	''																	, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	5																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'ZZZZZ'	        														, ; //X1_CNT01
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
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL
	
aAdd( aSX1, { ;
	'SFCC510'																, ; //X1_GRUPO
	'06'																	, ; //X1_ORDEM
	'มrea de Produ็ใo de ?'													, ; //X1_PERGUNT
	'ฟDe Area de Produccion ?'												, ; //X1_PERSPA
	'Production Area From ?'												, ; //X1_PERENG
	''																	, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	10																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''		        														, ; //X1_CNT01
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
	'CYA001'																, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL	
	
aAdd( aSX1, { ;
	'SFCC510'																, ; //X1_GRUPO
	'07'																	, ; //X1_ORDEM
	'มrea de Produ็ใo at้ ?'												, ; //X1_PERGUNT
	'ฟA Area de Produccion ?'												, ; //X1_PERSPA
	'Production Area To ?'													, ; //X1_PERENG
	''																	, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	10																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'ZZZZZZZZZZ'      														, ; //X1_CNT01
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
	'CYA001'																, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL
	
aAdd( aSX1, { ;
	'SFCC510'																, ; //X1_GRUPO
	'08'																	, ; //X1_ORDEM
	'Centro de Trabalho de ?'												, ; //X1_PERGUNT
	'ฟDe Centro de Trabajo ?'												, ; //X1_PERSPA
	'Work Center From ?'													, ; //X1_PERENG
	''																	, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	10																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''			       														, ; //X1_CNT01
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
	'CYI001'																, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL
	
aAdd( aSX1, { ;
	'SFCC510'																, ; //X1_GRUPO
	'09'																	, ; //X1_ORDEM
	'Centro de Trabalho at้ ?'												, ; //X1_PERGUNT
	'ฟA Centro de Trabajo ?'												, ; //X1_PERSPA
	'Work Center To ?'														, ; //X1_PERENG
	''																	, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	10																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'ZZZZZZZZZZ'       														, ; //X1_CNT01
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
	'CYI001'																, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL
	
aAdd( aSX1, { ;
	'SFCC510'																, ; //X1_GRUPO
	'10'																	, ; //X1_ORDEM
	'Mแquina de ?'															, ; //X1_PERGUNT
	'ฟDe Maquina ?'															, ; //X1_PERSPA
	'Machine From ?'														, ; //X1_PERENG
	''																	, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	20																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'' 			      														, ; //X1_CNT01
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
	'CYB001'																, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL				
	
aAdd( aSX1, { ;
	'SFCC510'																, ; //X1_GRUPO
	'11'																	, ; //X1_ORDEM
	'Mแquina At้ ?'															, ; //X1_PERGUNT
	'ฟA Maquina ?'															, ; //X1_PERSPA
	'Machine To ?'															, ; //X1_PERENG
	''																	, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	20																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	''																		, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	'ZZZZZZZZZZZZZZZZZZZZ' 													, ; //X1_CNT01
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
	'CYB001'																, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	'@!'																	, ; //X1_PICTURE
	''																		} ) //X1_IDFIL	

//
// Atualizando dicionแrio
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

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX9 บ Autor ณ TOTVS Protheus     บ Data ณ  20/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX9 - Relacionament ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX9   - Gerado por COMPADIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
// Atualizando dicionแrio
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

		cTexto += "Foi incluํdo o relacionamento " + aSX9[nI][1] + "/" + aSX9[nI][3] + CRLF

		oProcess:IncRegua2( "Atualizando Arquivos (SX9)..." )

	EndIf

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SX9" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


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
ฑฑบ Programa ณ MyOpenSM0บ Autor ณ TOTVS Protheus     บ Data ณ  20/09/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento abertura do SM0 modo exclusivo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ MyOpenSM0  - Gerado por COMPADIC / Upd. V.4.10.6 EFS       ณฑฑ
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
