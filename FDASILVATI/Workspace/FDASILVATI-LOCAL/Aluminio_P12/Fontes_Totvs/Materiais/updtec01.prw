#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDTEC01.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ UPDFST   บ Autor ณ TOTVS Protheus     บ Data ณ  12/03/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ UPDFST     - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function UpdTec01( cEmpAmb, cFilAmb )

Local   aSay      := {}
Local   aButton   := {}
Local   aMarcadas := {}
Local   cTitulo   := STR0001  //"ATUALIZAวรO DE DICIONมRIOS E TABELAS"
Local   cDesc1    := STR0002  //"Esta rotina tem como fun็ใo fazer  a atualiza็ใo  dos dicionแrios do Sistema ( SX?/SIX )"
Local   cDesc2    := STR0003  //"Este processo deve ser executado em modo EXCLUSIVO, ou seja nใo podem haver outros"
Local   cDesc3    := STR0004  //"usuแrios  ou  jobs utilizando  o sistema.  ษ extremamente recomendav้l  que  se  fa็a um"
Local   cDesc4    := STR0005  //"BACKUP  dos DICIONมRIOS  e da  BASE DE DADOS antes desta atualiza็ใo, para que caso "
Local   cDesc5    := STR0006  //"ocorra eventuais falhas, esse backup seja ser restaurado."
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
		If lAuto .OR. MsgNoYes( STR0007, cTitulo )  //"Confirma a atualiza็ใo dos dicionแrios ?"
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) },STR0008, STR0009, .F. )   //"Atualizando"   //"Aguarde, atualizando ..."
			oProcess:Activate()
			
			If lAuto
				If lOk
					MsgStop( STR0010, "UPDTEC01" )      // "Atualiza็ใo Realizada."
					dbCloseAll()
				Else
					MsgStop( STR0011, "UPDTEC01" ) // "Atualiza็ใo nใo Realizada."
					dbCloseAll()
				EndIf
			Else
				If lOk
					Final( STR0012 )     //"Atualiza็ใo Concluํda."
				Else
					Final( STR0011 )   // "Atualiza็ใo nใo Realizada."
				EndIf
			EndIf
			
		Else
			MsgStop( STR0011, "UPDTEC01" ) //"Atualiza็ใo nใo Realizada."
			
		EndIf
		
	Else
		MsgStop( STR0011, "UPDTEC01" ) //"Atualiza็ใo nใo Realizada."
		
	EndIf
	
EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ TOTVS Protheus     บ Data ณ  12/03/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da grava็ใo dos arquivos           ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSTProc    - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ณฑฑ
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
Local   cMask     := STR0014 + "(*.TXT)|*.txt|"  // "Arquivos Texto"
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
				MsgStop( STR0015 + aRecnoSM0[nI][2] + STR0016) // "Atualiza็ใo da empresa "   //" nใo efetuada."
				Exit
			EndIf
			
			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )
			
			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )
			
			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.
			
			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += STR0017 + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF      //"Empresa : "
			
			oProcess:SetRegua1( 8 )
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX3         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			FSAtuSX3( @cTexto )
			AtuSIX()
			
			oProcess:IncRegua1( STR0018 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )  //"Dicionแrio de dados"
			oProcess:IncRegua2( STR0019 )             //"Atualizando campos/ํndices"
			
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
					// "Ocorreu um erro desconhecido durante a atualiza็ใo da tabela : "  ". Verifique a integridade do dicionแrio e da tabela.""ATENวรO"
					MsgStop( STR0020+ aArqUpd[nX] +STR0021 , STR0022)
					cTexto += STR0020 + aArqUpd[nX] + CRLF        //"Ocorreu um erro desconhecido durante a atualiza็ใo da tabela : "
				EndIf
				
				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf
				
			Next nX
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX6         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0023 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )    //"Dicionแrio de parโmetros"
			FSAtuSX6( @cTexto )
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX7         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0024 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )   //"Dicionแrio de gatilhos"
			FSAtuSX7( @cTexto )
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SXB         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0025 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )   //"Dicionแrio de consultas padrใo"
			FSAtuSXB( @cTexto )
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza os helps                 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0026 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )      //"Helps de Campo"
			FSAtuHlp( @cTexto )
			FSAtuHlpX1( @cTexto )
			
			RpcClearEnv()
			
		Next nI
		
		If MyOpenSm0(.T.)
			
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += STR0027 + CRLF         //"LOG DA ATUALIZACAO DOS DICIONมRIOS"
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF
			cAux += STR0028+ CRLF              // " Dados Ambiente"
			cAux += " --------------------"  + CRLF
			cAux += STR0029 + cEmpAnt + "/" + cFilAnt  + CRLF    //Empresa / Filial...:
			cAux += STR0030 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF  //Nome Empresa.......:
			cAux += STR0031 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF  //Nome Filial........: "
			cAux += " DataBase...........: " + DtoC( dDataBase )  + CRLF
			cAux += STR0032 + DtoC( Date() )  + " / " + Time()  + CRLF       //" Data / Hora Inicio.:
			cAux += " Environment........: " + GetEnvServer()  + CRLF
			cAux += " StartPath..........: " + GetSrvProfString( "StartPath", "" )  + CRLF
			cAux += " RootPath...........: " + GetSrvProfString( "RootPath" , "" )  + CRLF
			cAux += STR0033 + GetVersao(.T.)  + CRLF                      //" Versao.............:
			cAux += STR0034 + __cUserId + " " +  cUserName + CRLF      //" Usuario TOTVS .....: "
			cAux += " Computer Name......: " + GetComputerName() + CRLF
			
			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				cAux += " "  + CRLF
				cAux += STR0035  + CRLF     //" Dados Thread"
				cAux += " --------------------"  + CRLF
				cAux += STR0036 + aInfo[nPos][1] + CRLF    //" Usuario da Rede....: "
				cAux += STR0037+ aInfo[nPos][2] + CRLF  //" Estacao............: "
				cAux += STR0038 + aInfo[nPos][5] + CRLF   //" Programa Inicial...: "
				cAux += " Environment........: " + aInfo[nPos][6] + CRLF
				cAux += STR0039 + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) )  + CRLF //" Conexao............: "
			EndIf
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF
			
			cTexto := cAux + cTexto + CRLF
			
			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += STR0040 + DtoC( Date() ) + " / " + Time()  + CRLF      //" Data / Hora Final.: "
			cTexto += Replicate( "-", 128 ) + CRLF
			
			cFileLog := MemoWrite( CriaTrab( , .F. ) + ".log", cTexto )
			
			Define Font oFont Name "Mono AS" Size 5, 12
			
			Define MsDialog oDlg Title STR0041 From 3, 0 to 340, 417 Pixel      //"Atualizacao concluida."
			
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
ฑฑบ Programa ณ FSAtuSX3 บ Autor ณ TOTVS Protheus     บ Data ณ  12/03/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX3 - Campos        ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX3   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ณฑฑ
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
// Tabela AAA
//
aAdd( aSX3, { ;
'AAA'																	, ; //X3_ARQUIVO
'06'																	, ; //X3_ORDEM
'AAA_STATUS'															, ; //X3_CAMPO
'C'																		, ; //X3_TIPO
1																		, ; //X3_TAMANHO
0																		, ; //X3_DECIMAL
'Situa็ใo'																, ; //X3_TITULO
'Situacion'																, ; //X3_TITSPA
'Status'																, ; //X3_TITENG
'Situa็ใo do Grupo'														, ; //X3_DESCRIC
'Situacion del grupo'													, ; //X3_DESCSPA
'Contract Status'														, ; //X3_DESCENG
'@!'																	, ; //X3_PICTURE
'Pertence("12") .AND. At230GpAtv()'										, ; //X3_VALID
Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
'"1"'																	, ; //X3_RELACAO
''																		, ; //X3_F3
1																		, ; //X3_NIVEL
Chr(135) + Chr(128)														, ; //X3_RESERV
''																		, ; //X3_CHECK
''																		, ; //X3_TRIGGER
''																		, ; //X3_PROPRI
''																		, ; //X3_BROWSE
'A'																		, ; //X3_VISUAL
'R'																		, ; //X3_CONTEXT
''																		, ; //X3_OBRIGAT
''																		, ; //X3_VLDUSER
'1=Ativo;2=Cancelado'													, ; //X3_CBOX
'1=Activo;2=Anulado'													, ; //X3_CBOXSPA
'1=Active;2=Cancelled'													, ; //X3_CBOXENG
''																		, ; //X3_PICTVAR
''																		, ; //X3_WHEN
''																		, ; //X3_INIBRW
''																		, ; //X3_GRPSXG
''																		, ; //X3_FOLDER
'S'																		} ) //X3_PYME

//
// Tabela AAH
//
aAdd( aSX3, { ;
'AAH'																	, ; //X3_ARQUIVO
'31'																	, ; //X3_ORDEM
'AAH_STATUS'															, ; //X3_CAMPO
'C'																		, ; //X3_TIPO
1																		, ; //X3_TAMANHO
0																		, ; //X3_DECIMAL
'Situa็ใo'																, ; //X3_TITULO
'Situacion'																, ; //X3_TITSPA
'Status'																, ; //X3_TITENG
'Situa็ใo do Contrato'													, ; //X3_DESCRIC
'Situacion del contrato'												, ; //X3_DESCSPA
'Contract Status'														, ; //X3_DESCENG
'@!'																	, ; //X3_PICTURE
'Pertence("12") .AND. At200AtCrt()'										, ; //X3_VALID
Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
'"1"'																	, ; //X3_RELACAO
''																		, ; //X3_F3
1																		, ; //X3_NIVEL
Chr(135) + Chr(128)														, ; //X3_RESERV
''																		, ; //X3_CHECK
''																		, ; //X3_TRIGGER
''																		, ; //X3_PROPRI
''																		, ; //X3_BROWSE
'A'																		, ; //X3_VISUAL
'R'																		, ; //X3_CONTEXT
''																		, ; //X3_OBRIGAT
''																		, ; //X3_VLDUSER
'1=Ativo;2=Cancelado'													, ; //X3_CBOX
'1=Activo;2=Anulado'													, ; //X3_CBOXSPA
'1=Active;2=Cancelled'													, ; //X3_CBOXENG
''																		, ; //X3_PICTVAR
''																		, ; //X3_WHEN
''																		, ; //X3_INIBRW
''																		, ; //X3_GRPSXG
''																		, ; //X3_FOLDER
'S'																		} ) //X3_PYME


aAdd( aSX3, { ;
'AAH'																	, ; //X3_ARQUIVO
'21'																	, ; //X3_ORDEM
'AAH_CODGRP'															, ; //X3_CAMPO
'C'																		, ; //X3_TIPO
6																		, ; //X3_TAMANHO
0																		, ; //X3_DECIMAL
'Cobertura'																, ; //X3_TITULO
'Cobertura'																, ; //X3_TITSPA
'Coverage'																, ; //X3_TITENG
'Grupo de Cobertura'													, ; //X3_DESCRIC
'Grupo de Cobertura'													, ; //X3_DESCSPA
'Coverage Group'														, ; //X3_DESCENG
'@!'																	, ; //X3_PICTURE
'( ( Vazio() .Or. ExistCpo( "AAA" ) ) .AND. At200GpCan() )'				, ; //X3_VALID
Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
''																		, ; //X3_RELACAO
'AAA'																	, ; //X3_F3
1																		, ; //X3_NIVEL
Chr(130) + Chr(128)														, ; //X3_RESERV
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
''																		, ; //X3_GRPSXG
''																		, ; //X3_FOLDER
'S'																		} ) //X3_PYME

//
// Tabela AAM
//
aAdd( aSX3, { ;
'AAM'																	, ; //X3_ARQUIVO
'10'																	, ; //X3_ORDEM
'AAM_STATUS'															, ; //X3_CAMPO
'C'																		, ; //X3_TIPO
1																		, ; //X3_TAMANHO
0																		, ; //X3_DECIMAL
'Situa็ใo'																, ; //X3_TITULO
'Situacion'																, ; //X3_TITSPA
'Status'																, ; //X3_TITENG
'Situa็ใo do Contrato'													, ; //X3_DESCRIC
'Situacion'																, ; //X3_DESCSPA
'Contract Status'														, ; //X3_DESCENG
'@!'																	, ; //X3_PICTURE
'Pertence("1234") .AND. At250AtCrt()'									, ; //X3_VALID
Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
'"1"'																	, ; //X3_RELACAO
''																		, ; //X3_F3
1																		, ; //X3_NIVEL
Chr(135) + Chr(128)														, ; //X3_RESERV
''																		, ; //X3_CHECK
''																		, ; //X3_TRIGGER
''																		, ; //X3_PROPRI
'N'																		, ; //X3_BROWSE
'A'																		, ; //X3_VISUAL
'R'																		, ; //X3_CONTEXT
''																		, ; //X3_OBRIGAT
''																		, ; //X3_VLDUSER
'1=Ativo;2=Suspenso;3=Encerrado;4=Cancelado'							, ; //X3_CBOX
'1=Activo;2=Suspendido;3=Cerrado;4=Anulado'								, ; //X3_CBOXSPA
'1=Active;2=Suspended;3=Closed;4=Cancelled'								, ; //X3_CBOXENG
''																		, ; //X3_PICTVAR
''																		, ; //X3_WHEN
''																		, ; //X3_INIBRW
''																		, ; //X3_GRPSXG
'1'																		, ; //X3_FOLDER
'S'																		} ) //X3_PYME

//
// Tabela AB6
//
aAdd( aSX3, { ;
'AB6'																	, ; //X3_ARQUIVO
'29'																	, ; //X3_ORDEM
'AB6_TPCONT'															, ; //X3_CAMPO
'C'																		, ; //X3_TIPO
1																		, ; //X3_TAMANHO
0																		, ; //X3_DECIMAL
'Tp.Contrato'															, ; //X3_TITULO
'Tp.Contrato'															, ; //X3_TITSPA
'Tp.Contract'															, ; //X3_TITENG
'Tipo do Contrato'														, ; //X3_DESCRIC
'Tipo de contrato'														, ; //X3_DESCSPA
'Type of Contract'														, ; //X3_DESCENG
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
'S'																		, ; //X3_TRIGGER
''																		, ; //X3_PROPRI
'N'																		, ; //X3_BROWSE
'A'																		, ; //X3_VISUAL
'R'																		, ; //X3_CONTEXT
''																		, ; //X3_OBRIGAT
''																		, ; //X3_VLDUSER
'1=Manuten็ใo;2=Servi็os'												, ; //X3_CBOX
'1=Mantenimiento;2=Servicios'											, ; //X3_CBOXSPA
'1=Maintenance;2=Services'												, ; //X3_CBOXENG
''																		, ; //X3_PICTVAR
'At450WTpCt()'															, ; //X3_WHEN
''																		, ; //X3_INIBRW
''																		, ; //X3_GRPSXG
''																		, ; //X3_FOLDER
'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
'AB6'																	, ; //X3_ARQUIVO
'30'																	, ; //X3_ORDEM
'AB6_CONTRT'															, ; //X3_CAMPO
'C'																		, ; //X3_TIPO
15																		, ; //X3_TAMANHO
0																		, ; //X3_DECIMAL
'Nr. Contrato'															, ; //X3_TITULO
'Nr. Contrato'															, ; //X3_TITSPA
'Contract No.'															, ; //X3_TITENG
'N๚mero do Contrato'													, ; //X3_DESCRIC
'Numero de contrato'													, ; //X3_DESCSPA
'Contract Number'														, ; //X3_DESCENG
'@!'																	, ; //X3_PICTURE
'At450VCtrt()'															, ; //X3_VALID
Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
''																		, ; //X3_RELACAO
'F3CTRT'																, ; //X3_F3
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
'At450WCtrt()'															, ; //X3_WHEN
''																		, ; //X3_INIBRW
''																		, ; //X3_GRPSXG
''																		, ; //X3_FOLDER
'S'																		} ) //X3_PYME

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
				cTexto += STR0042 + aSX3[nI][nPosCpo] + STR0043+"["         //"O tamanho do campo "   //" nao atualizado e foi mantido em ["
				cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF
				cTexto += STR0044+ " [" + SX3->X3_GRPSXG + "]" + CRLF + CRLF      //"   por pertencer ao grupo de campos"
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
					cTexto +=  STR0042 + aSX3[nI][nPosCpo] + STR0043 + "["
					cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]"+ CRLF
					cTexto +=  STR0044+ " [" + SX3->X3_GRPSXG + "]" + CRLF + CRLF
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
				
				cMsg := STR0045 + aSX3[nI][nPosCpo] + STR0046 + SX3->( FieldName( nJ ) ) + ;
				STR0047 + CRLF + ;
				"[" + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;
				STR0048 + CRLF + ;
				"[" + RTrim( AllToChar( aSX3[nI][nJ] ) ) + "]" + CRLF + ;
				STR0049
				
				If      lTodosSim
					nOpcA := 1
				ElseIf  lTodosNao
					nOpcA := 2
				Else
					nOpcA := Aviso(STR0050, cMsg, {STR0051,STR0052, STR0053, STR0054}, 3, STR0055)
					lTodosSim := ( nOpcA == 3 )
					lTodosNao := ( nOpcA == 4 )
					
					If lTodosSim
						nOpcA := 1
						lTodosSim := MsgNoYes( STR0056 + CRLF + STR0057 )
					EndIf
					
					If lTodosNao
						nOpcA := 2
						lTodosNao := MsgNoYes( STR0058 + CRLF + STR0059 )
					EndIf
					
				EndIf
				
				If nOpcA == 1
					cTexto += STR0060 + aSX3[nI][nPosCpo] + CRLF    //"Alterado o campo "
					cTexto += "   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + STR0061+" [" + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF
					cTexto += STR0062+" [" + AllToChar( aSX3[nI][nJ] )          + "]" + CRLF + CRLF
					
					RecLock( "SX3", .F. )
					FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
					dbCommit()
					MsUnLock()
				EndIf
				
			EndIf
			
		Next
		
	EndIf
	
	oProcess:IncRegua2( STR0063 )        //"Atualizando Campos de Tabelas (SX3)..."
	
Next nI

cTexto += CRLF + STR0064 + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF        //"Final da Atualizacao"

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    |AtuSIX()	  	 บAutor  ณMICROSIGA           บ Data ณ  11/08/10   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza Indice(SIX) 						           	   	  	   บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AtuSIX()
Local alSix      := {}		//Array que armazenara os ํndices
Local alEstrut   := {}		//Array com a estrutura da tabela SiX
Local alArqUpd	 := {}
Local nlI        := 0 		//Contador para laco
Local nlJ        := 0 		//Contador para laco
Local clAlias    := ''		//Alias para tabelas
Local llDelInd	 := .F.
Local llSix      := .F.   	//Verifica se houve atualizacao

alEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3",;
"NICKNAME","SHOWPESQ"}

aAdd(alSix,{ "AAM"														,;  	//INDICE
"4"						   							,;  	//ORDEM
"AAM_FILIAL+AAM_CODCLI+AAM_LOJA+AAM_CONTRT"		,;		//CHAVE
"Cliente + Loja + No.Contrato"                      ,;  	//DESCRICAO //"Filial + Situa + Status"
"Cliente + Tienda + Nro.Contrato"                    ,; 		//DESCSPA //"Filial + Situa + Status"
"Customer + Unit + Contract No."						,; 		//DESCENG //"Filial + Situa + Status"
"S"															,; 		//PROPRI
""															,;  	//F3
""															,;  	//NICKNAME
"S"																}) 	//SHOWPESQ

dbSelectArea("SIX")
SIX->(DbSetOrder(1))

For nlI := 1 To Len(alSix)
	If !Empty(alSix[nlI,1])
		If !MsSeek(alSix[nlI,1]+alSix[nlI,2])
			RecLock("SIX",.T.)
			llDelInd := .F.
		Else
			RecLock("SIX",.F.)
			llDelInd := .T.
		EndIf
		
		If UPPER(AllTrim(CHAVE)) = UPPER(Alltrim(alSix[nlI,3])) .OR. Empty(AllTrim(CHAVE))
			If aScan(alArqUpd, alSix[nlI,1]) == 0
				aAdd(alArqUpd,alSix[nlI,1])
			EndIf
			
			llSix := .T.
			If !(alSix[nlI,1]$clAlias)
				clAlias += alSix[nlI,1]+"/"
			EndIf
			For nlJ:=1 To Len(alSix[nlI])
				If FieldPos(alEstrut[nlJ])>0
					FieldPut(FieldPos(alEstrut[nlJ]),alSix[nlI,nlJ])
				EndIf
			Next j
			MsUnLock()
		EndIf
	EndIf
Next nlI

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX6 บ Autor ณ TOTVS Protheus     บ Data ณ  12/03/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX6 - Parโmetros    ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX6   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ณฑฑ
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
'MV_OSXCTRT'															, ; //X6_VAR
'L'																		, ; //X6_TIPO
'Define se a ordem de servi็o aberta manualmente'						, ; //X6_DESCRIC
'Define si la orden de servicio abierta manualmente'					, ; //X6_DSCSPA
'Define whether manually opened service order'							, ; //X6_DSCENG
'serแ amarrada ao contrato, onde .T. habilita'							, ; //X6_DESC1
'se vinculara al contrato, en que .T. habilita'							, ; //X6_DSCSPA1
'is associated to contract, T. enables binding'							, ; //X6_DSCENG1
'a amarra็ใo e .F. mant้m o legado.'									, ; //X6_DESC2
'el vinculo y .F. mantienen el legado.'									, ; //X6_DSCSPA2
'and F. keeps legacy.'													, ; //X6_DSCENG2
'.F.'																	, ; //X6_CONTEUD
'.F.'																	, ; //X6_CONTSPA
'.F.'																	, ; //X6_CONTENG
'S'																		, ; //X6_PROPRI
'S'																		} ) //X6_PYME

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
		cTexto += STR0065 + aSX6[nI][1] + aSX6[nI][2] + STR0066+" [" + AllTrim( aSX6[nI][13] ) + "]"+ CRLF     //"Foi incluํdo o parโmetro "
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
	
	oProcess:IncRegua2( STR0067 )      // "Atualizando Arquivos (SX6)..."
	
Next nI

cTexto += CRLF + STR0068 + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF   //"Final da Atualizacao"

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX7 บ Autor ณ TOTVS Protheus     บ Data ณ  12/03/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX7 - Gatilhos      ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX7   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
// Campo AB6_TPCONT
//
aAdd( aSX7, { ;
'AB6_TPCONT'															, ; //X7_CAMPO
'001'																	, ; //X7_SEQUENC
'M->AB6_CONTRT := ""'													, ; //X7_REGRA
'AB6_CONTRT'															, ; //X7_CDOMIN
'P'																		, ; //X7_TIPO
'N'																		, ; //X7_SEEK
''																		, ; //X7_ALIAS
0																		, ; //X7_ORDEM
''																		, ; //X7_CHAVE
'S'																		, ; //X7_PROPRI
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
			cTexto += STR0069 + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF       // "Foi incluํdo o gatilho "
		EndIf
		
		RecLock( "SX7", .T. )
		For nJ := 1 To Len( aSX7[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX7[nI][nJ] )
			EndIf
		Next nJ
		
		dbCommit()
		MsUnLock()
		
	EndIf
	oProcess:IncRegua2( STR0070 )   //"Atualizando Arquivos (SX7)..."
	
Next nI

cTexto += CRLF + STR0071 + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF      //Final da Atualizacao"

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSXB บ Autor ณ TOTVS Protheus     บ Data ณ  12/03/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SXB - Consultas Pad ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSXB   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
// Consulta AAA
//
aAdd( aSXB, { ;
'AAA'																	, ; //XB_ALIAS
'1'																		, ; //XB_TIPO
'01'																	, ; //XB_SEQ
'DB'																	, ; //XB_COLUNA
'Grupo de Cobertura'													, ; //XB_DESCRI
'Grupo de Cobertura'													, ; //XB_DESCSPA
'Coverage Group'														, ; //XB_DESCENG
'AAA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
'AAA'																	, ; //XB_ALIAS
'2'																		, ; //XB_TIPO
'01'																	, ; //XB_SEQ
'01'																	, ; //XB_COLUNA
'C๓digo'																, ; //XB_DESCRI
'Codigo'																, ; //XB_DESCSPA
'Code'																	, ; //XB_DESCENG
''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
'AAA'																	, ; //XB_ALIAS
'4'																		, ; //XB_TIPO
'01'																	, ; //XB_SEQ
'01'																	, ; //XB_COLUNA
'C๓digo'																, ; //XB_DESCRI
'Codigo'																, ; //XB_DESCSPA
'Code'																	, ; //XB_DESCENG
'AAA_CODGRP'															} ) //XB_CONTEM

aAdd( aSXB, { ;
'AAA'																	, ; //XB_ALIAS
'4'																		, ; //XB_TIPO
'01'																	, ; //XB_SEQ
'02'																	, ; //XB_COLUNA
'Descri็ใo'																, ; //XB_DESCRI
'Descripcion'															, ; //XB_DESCSPA
'Description'															, ; //XB_DESCENG
'AAA_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
'AAA'																	, ; //XB_ALIAS
'5'																		, ; //XB_TIPO
'01'																	, ; //XB_SEQ
''																		, ; //XB_COLUNA
''																		, ; //XB_DESCRI
''																		, ; //XB_DESCSPA
''																		, ; //XB_DESCENG
'AAA->AAA_CODGRP'														} ) //XB_CONTEM

aAdd( aSXB, { ;
'AAA'																	, ; //XB_ALIAS
'6'																		, ; //XB_TIPO
'01'																	, ; //XB_SEQ
''																		, ; //XB_COLUNA
''																		, ; //XB_DESCRI
''																		, ; //XB_DESCSPA
''																		, ; //XB_DESCENG
'AAA->AAA_STATUS == "1"'												} ) //XB_CONTEM

//
// Consulta AAM
//
aAdd( aSXB, { ;
'AAM'																	, ; //XB_ALIAS
'1'																		, ; //XB_TIPO
'01'																	, ; //XB_SEQ
'DB'																	, ; //XB_COLUNA
'Contrato de Servico'													, ; //XB_DESCRI
'Contrato de Servicio'													, ; //XB_DESCSPA
'Service Contract'														, ; //XB_DESCENG
'AAM'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
'AAM'																	, ; //XB_ALIAS
'2'																		, ; //XB_TIPO
'01'																	, ; //XB_SEQ
'01'																	, ; //XB_COLUNA
'Numero'																, ; //XB_DESCRI
'Numero'																, ; //XB_DESCSPA
'Number'																, ; //XB_DESCENG
''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
'AAM'																	, ; //XB_ALIAS
'4'																		, ; //XB_TIPO
'01'																	, ; //XB_SEQ
'01'																	, ; //XB_COLUNA
'Numero'																, ; //XB_DESCRI
'Numero'																, ; //XB_DESCSPA
'Number'																, ; //XB_DESCENG
'AAM->AAM_CONTRT'														} ) //XB_CONTEM

aAdd( aSXB, { ;
'AAM'																	, ; //XB_ALIAS
'4'																		, ; //XB_TIPO
'01'																	, ; //XB_SEQ
'02'																	, ; //XB_COLUNA
'Cliente'																, ; //XB_DESCRI
'Cliente'																, ; //XB_DESCSPA
'Customer'																, ; //XB_DESCENG
'AAM->AAM_CODCLI'														} ) //XB_CONTEM

aAdd( aSXB, { ;
'AAM'																	, ; //XB_ALIAS
'4'																		, ; //XB_TIPO
'01'																	, ; //XB_SEQ
'03'																	, ; //XB_COLUNA
'Loja'																	, ; //XB_DESCRI
'Tienda'																, ; //XB_DESCSPA
'Unit'																	, ; //XB_DESCENG
'AAM->AAM_LOJA'															} ) //XB_CONTEM

aAdd( aSXB, { ;
'AAM'																	, ; //XB_ALIAS
'5'																		, ; //XB_TIPO
'01'																	, ; //XB_SEQ
''																		, ; //XB_COLUNA
''																		, ; //XB_DESCRI
''																		, ; //XB_DESCSPA
''																		, ; //XB_DESCENG
'AAM->AAM_CONTRT'														} ) //XB_CONTEM

//
// Consulta AB6
//
aAdd( aSXB, { ;
'AB6'																	, ; //XB_ALIAS
'1'																		, ; //XB_TIPO
'01'																	, ; //XB_SEQ
'DB'																	, ; //XB_COLUNA
'O.S.'																	, ; //XB_DESCRI
'O.S.'																	, ; //XB_DESCSPA
'S.O.'																	, ; //XB_DESCENG
'AB6'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
'AB6'																	, ; //XB_ALIAS
'2'																		, ; //XB_TIPO
'01'																	, ; //XB_SEQ
'01'																	, ; //XB_COLUNA
'Numero'																, ; //XB_DESCRI
'Numero'																, ; //XB_DESCSPA
'Number'																, ; //XB_DESCENG
''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
'AB6'																	, ; //XB_ALIAS
'2'																		, ; //XB_TIPO
'02'																	, ; //XB_SEQ
'02'																	, ; //XB_COLUNA
'Cliente'																, ; //XB_DESCRI
'Cliente'																, ; //XB_DESCSPA
'Customer'																, ; //XB_DESCENG
''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
'AB6'																	, ; //XB_ALIAS
'2'																		, ; //XB_TIPO
'03'																	, ; //XB_SEQ
'03'																	, ; //XB_COLUNA
'Emissao'																, ; //XB_DESCRI
'Emision'																, ; //XB_DESCSPA
'Issue'																	, ; //XB_DESCENG
''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
'AB6'																	, ; //XB_ALIAS
'4'																		, ; //XB_TIPO
'01'																	, ; //XB_SEQ
'01'																	, ; //XB_COLUNA
'Numero'																, ; //XB_DESCRI
'Numero'																, ; //XB_DESCSPA
'Number'																, ; //XB_DESCENG
'AB6_NUMOS'																} ) //XB_CONTEM

aAdd( aSXB, { ;
'AB6'																	, ; //XB_ALIAS
'4'																		, ; //XB_TIPO
'01'																	, ; //XB_SEQ
'02'																	, ; //XB_COLUNA
'Emissao'																, ; //XB_DESCRI
'Emision'																, ; //XB_DESCSPA
'Issue'																	, ; //XB_DESCENG
'AB6_EMISSA'															} ) //XB_CONTEM

aAdd( aSXB, { ;
'AB6'																	, ; //XB_ALIAS
'4'																		, ; //XB_TIPO
'01'																	, ; //XB_SEQ
'03'																	, ; //XB_COLUNA
'ClienteLoja'															, ; //XB_DESCRI
'ClienteTienda'															, ; //XB_DESCSPA
'CustomerStores'														, ; //XB_DESCENG
'AB6_CODCLI+"-"+AB6_LOJA'												} ) //XB_CONTEM

aAdd( aSXB, { ;
'AB6'																	, ; //XB_ALIAS
'4'																		, ; //XB_TIPO
'02'																	, ; //XB_SEQ
'01'																	, ; //XB_COLUNA
'ClienteLoja'															, ; //XB_DESCRI
'Cliente+Tienda'														, ; //XB_DESCSPA
'Customer+Unit'															, ; //XB_DESCENG
'AB6_CODCLI+"-"+AB6_LOJA'												} ) //XB_CONTEM

aAdd( aSXB, { ;
'AB6'																	, ; //XB_ALIAS
'4'																		, ; //XB_TIPO
'02'																	, ; //XB_SEQ
'02'																	, ; //XB_COLUNA
'Emissao'																, ; //XB_DESCRI
'Emision'																, ; //XB_DESCSPA
'Issue'																	, ; //XB_DESCENG
'AB6_EMISSA'															} ) //XB_CONTEM

aAdd( aSXB, { ;
'AB6'																	, ; //XB_ALIAS
'4'																		, ; //XB_TIPO
'02'																	, ; //XB_SEQ
'03'																	, ; //XB_COLUNA
'Numero'																, ; //XB_DESCRI
'Numero'																, ; //XB_DESCSPA
'Number'																, ; //XB_DESCENG
'AB6_NUMOS'																} ) //XB_CONTEM

aAdd( aSXB, { ;
'AB6'																	, ; //XB_ALIAS
'4'																		, ; //XB_TIPO
'02'																	, ; //XB_SEQ
'04'																	, ; //XB_COLUNA
'ClienteLoja'															, ; //XB_DESCRI
'ClienteTienda'															, ; //XB_DESCSPA
'CustomerStore'															, ; //XB_DESCENG
'AB6_CODCLI+"-"+AB6_LOJA'												} ) //XB_CONTEM

aAdd( aSXB, { ;
'AB6'																	, ; //XB_ALIAS
'4'																		, ; //XB_TIPO
'02'																	, ; //XB_SEQ
'05'																	, ; //XB_COLUNA
'Emissao'																, ; //XB_DESCRI
'Emision'																, ; //XB_DESCSPA
'Issue'																	, ; //XB_DESCENG
'AB6_EMISSA'															} ) //XB_CONTEM

aAdd( aSXB, { ;
'AB6'																	, ; //XB_ALIAS
'4'																		, ; //XB_TIPO
'02'																	, ; //XB_SEQ
'06'																	, ; //XB_COLUNA
'Numero'																, ; //XB_DESCRI
'Numero'																, ; //XB_DESCSPA
'Number'																, ; //XB_DESCENG
'AB6_NUMOS'																} ) //XB_CONTEM

aAdd( aSXB, { ;
'AB6'																	, ; //XB_ALIAS
'4'																		, ; //XB_TIPO
'03'																	, ; //XB_SEQ
'01'																	, ; //XB_COLUNA
'Emissao'																, ; //XB_DESCRI
'Emision'																, ; //XB_DESCSPA
'Issue'																	, ; //XB_DESCENG
'AB6_EMISSA'															} ) //XB_CONTEM

aAdd( aSXB, { ;
'AB6'																	, ; //XB_ALIAS
'4'																		, ; //XB_TIPO
'03'																	, ; //XB_SEQ
'02'																	, ; //XB_COLUNA
'Numero'																, ; //XB_DESCRI
'Numero'																, ; //XB_DESCSPA
'Number'																, ; //XB_DESCENG
'AB6_NUMOS'																} ) //XB_CONTEM

aAdd( aSXB, { ;
'AB6'																	, ; //XB_ALIAS
'4'																		, ; //XB_TIPO
'03'																	, ; //XB_SEQ
'03'																	, ; //XB_COLUNA
'ClienteLoja'															, ; //XB_DESCRI
'Cliente+Tienda'														, ; //XB_DESCSPA
'Customer+Unit'															, ; //XB_DESCENG
'AB6_CODCLI+"-"+AB6_LOJA'												} ) //XB_CONTEM

aAdd( aSXB, { ;
'AB6'																	, ; //XB_ALIAS
'4'																		, ; //XB_TIPO
'03'																	, ; //XB_SEQ
'07'																	, ; //XB_COLUNA
'Emissao'																, ; //XB_DESCRI
'Emision'																, ; //XB_DESCSPA
'Issue'																	, ; //XB_DESCENG
'AB6_EMISSA'															} ) //XB_CONTEM

aAdd( aSXB, { ;
'AB6'																	, ; //XB_ALIAS
'4'																		, ; //XB_TIPO
'03'																	, ; //XB_SEQ
'08'																	, ; //XB_COLUNA
'Numero'																, ; //XB_DESCRI
'Numero'																, ; //XB_DESCSPA
'Number'																, ; //XB_DESCENG
'AB6_NUMOS'																} ) //XB_CONTEM

aAdd( aSXB, { ;
'AB6'																	, ; //XB_ALIAS
'4'																		, ; //XB_TIPO
'03'																	, ; //XB_SEQ
'09'																	, ; //XB_COLUNA
'ClienteLoja'															, ; //XB_DESCRI
'ClienteTienda'															, ; //XB_DESCSPA
'CustomerStore'															, ; //XB_DESCENG
'AB6_CODCLI+"-"+AB6_LOJA'												} ) //XB_CONTEM

aAdd( aSXB, { ;
'AB6'																	, ; //XB_ALIAS
'5'																		, ; //XB_TIPO
'01'																	, ; //XB_SEQ
''																		, ; //XB_COLUNA
''																		, ; //XB_DESCRI
''																		, ; //XB_DESCSPA
''																		, ; //XB_DESCENG
'AB6->AB6_NUMOS'														} ) //XB_CONTEM

aAdd( aSXB, { ;
'AB6'																	, ; //XB_ALIAS
'6'																		, ; //XB_TIPO
'01'																	, ; //XB_SEQ
''																		, ; //XB_COLUNA
''																		, ; //XB_DESCRI
''																		, ; //XB_DESCSPA
''																		, ; //XB_DESCENG
"AB6_STATUS <> 'E'"														} ) //XB_CONTEM

//
// Consulta F3CTRT
//
aAdd( aSXB, { ;
'F3CTRT'																, ; //XB_ALIAS
'1'																		, ; //XB_TIPO
'01'																	, ; //XB_SEQ
'RE'																	, ; //XB_COLUNA
'Contrt. Manut./Serv.'													, ; //XB_DESCRI
'Contr. Manten./Serv.'													, ; //XB_DESCSPA
'Contr. Mainten/Servi'													, ; //XB_DESCENG
'AAH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
'F3CTRT'																, ; //XB_ALIAS
'2'																		, ; //XB_TIPO
'01'																	, ; //XB_SEQ
'01'																	, ; //XB_COLUNA
''																		, ; //XB_DESCRI
''																		, ; //XB_DESCSPA
''																		, ; //XB_DESCENG
'At450F3Ctr()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
'F3CTRT'																, ; //XB_ALIAS
'5'																		, ; //XB_TIPO
'01'																	, ; //XB_SEQ
''																		, ; //XB_COLUNA
''																		, ; //XB_DESCRI
''																		, ; //XB_DESCSPA
''																		, ; //XB_DESCENG
'&(ReadVar())'															} ) //XB_CONTEM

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
				cTexto += STR0072 + aSXB[nI][1] + CRLF           // "Foi incluํda a consulta padrใo "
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
					
					cMsg := STR0073 + aSXB[nI][1] + STR0074 + SXB->( FieldName( nJ ) ) + ;
					STR0075 + CRLF + ;
					"[" + RTrim( AllToChar( SXB->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;
					STR0076 + CRLF + ;
					"[" + RTrim( AllToChar( aSXB[nI][nJ] ) ) + "]" + CRLF +;
					STR0077
					
					If      lTodosSim
						nOpcA := 1
					ElseIf  lTodosNao
						nOpcA := 2
					Else
						nOpcA := Aviso( STR0078, cMsg, {STR0079,STR0080, STR0081, STR0082,}, 3, STR0083,)
						lTodosSim := ( nOpcA == 3 )
						lTodosNao := ( nOpcA == 4 )
						
						If lTodosSim
							nOpcA := 1
							lTodosSim := MsgNoYes( STR0084+ CRLF + STR0085)
						EndIf
						
						If lTodosNao
							nOpcA := 2
							lTodosNao := MsgNoYes( STR0086 + CRLF + STR0087)
						EndIf
						
					EndIf
					
					If nOpcA == 1
						RecLock( "SXB", .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
						dbCommit()
						MsUnLock()
						
						If !( aSXB[nI][1] $ cAlias )
							cAlias += aSXB[nI][1] + "/"
							cTexto += STR0088 + aSXB[nI][1] + CRLF
						EndIf
						
					EndIf
					
				EndIf
				
			Next
			
		EndIf
		
	EndIf
	
	oProcess:IncRegua2( STR0089 )            //"Atualizando Consultas Padroes (SXB)..."
	
Next nI

cTexto += CRLF + STR0090 + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuHlp บ Autor ณ TOTVS Protheus     บ Data ณ  12/03/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao dos Helps de Campos    ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuHlp   - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuHlp( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto  += STR0091 + " " + STR0092 + CRLF + CRLF


oProcess:IncRegua2( STR0093 )

//
// Helps Tabela AAA
//
aHlpPor := {}
aAdd( aHlpPor, STR0094)      // "Indica a situa็ใo do grupo de cobertura"
aAdd( aHlpPor, STR0095)      // "(1-Ativo ou 2-Cancelado)."
aHlpEng := {}
aAdd( aHlpEng, STR0094)      // "Indica a situa็ใo do grupo de cobertura"
aAdd( aHlpEng, STR0095)      // "(1-Ativo ou 2-Cancelado)."
aHlpSpa := {}
aAdd( aHlpSpa, STR0094)      // "Indica a situa็ใo do grupo de cobertura"
aAdd( aHlpSpa, STR0095)      // "(1-Ativo ou 2-Cancelado)."

PutHelp( "PAAA_STATUS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0118 + "AAA_STATUS" + CRLF

//
// Helps Tabela AAH
//
aHlpPor := {}
aAdd( aHlpPor, STR0096)  // "Indica a situa็ใo do contrato (1-Ativo"
aAdd( aHlpPor, STR0097)  // "ou 2-Cancelado)."
aHlpEng := {}
aAdd( aHlpEng, STR0096)  // "Indica a situa็ใo do contrato (1-Ativo"
aAdd( aHlpEng, STR0097)  // "ou 2-Cancelado)."
aHlpSpa := {}
aAdd( aHlpSpa, STR0096)  // "Indica a situa็ใo do contrato (1-Ativo"
aAdd( aHlpSpa, STR0097)  // "ou 2-Cancelado)."

PutHelp( "PAAH_STATUS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0118+ "AAH_STATUS" + CRLF

//
// Helps Tabela AAM
//
aHlpPor := {}
aAdd( aHlpPor, STR0098 )   //"Indica a situa็ใo do contrato (1-Ativo,"
aAdd( aHlpPor, STR0099)   //"2-Suspenso, 3-Encerrado ,4-Cancelado)."
aHlpEng := {}
aAdd( aHlpEng, STR0098 )   //"Indica a situa็ใo do contrato (1-Ativo,"
aAdd( aHlpEng, STR0099)   //"2-Suspenso, 3-Encerrado ,4-Cancelado)."
aHlpSpa := {}
aAdd( aHlpSpa, STR0098 )   //"Indica a situa็ใo do contrato (1-Ativo,"
aAdd( aHlpSpa, STR0099)   //"2-Suspenso, 3-Encerrado ,4-Cancelado)."

PutHelp( "PAAM_STATUS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0118 + "AAM_STATUS" + CRLF

//
// Helps Tabela AB6
//
aHlpPor := {}
aAdd( aHlpPor, STR0100 )     //"Tipo do contrato de manuten็ใo ou"
aAdd( aHlpPor, STR0101)      //"servi็o associado a esta O/S."
aHlpEng := {}
aAdd( aHlpEng, STR0100 )     //"Tipo do contrato de manuten็ใo ou"
aAdd( aHlpEng, STR0101)      //"servi็o associado a esta O/S."
aHlpSpa := {}
aAdd( aHlpSpa, STR0100 )     //"Tipo do contrato de manuten็ใo ou"
aAdd( aHlpSpa, STR0101)      //"servi็o associado a esta O/S."

PutHelp( "PAB6_TPCONT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0118 + "AB6_TPCONT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, STR0102)  //"N๚mero do contrato de manuten็ใo ou"
aAdd( aHlpPor, STR0103)  // "servi็o associado a esta O/S."
aHlpEng := {}
aAdd( aHlpEng, STR0102)  //"N๚mero do contrato de manuten็ใo ou"
aAdd( aHlpEng, STR0103)  // "servi็o associado a esta O/S."
aHlpSpa := {}
aAdd( aHlpSpa, STR0102)  //"N๚mero do contrato de manuten็ใo ou"
aAdd( aHlpSpa, STR0103)  // "servi็o associado a esta O/S."

PutHelp( "PAB6_CONTRT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0118 + "AB6_CONTRT" + CRLF

//
// Helps CONTRCAN
//
aHlpPor := {}
aAdd( aHlpPor, STR0104)     //"Nใo serแ possํvel ativar um contrato"
aAdd( aHlpPor, STR0105)     //"cancelado."
aHlpEng := {}
aAdd( aHlpEng, STR0104)     //"Nใo serแ possํvel ativar um contrato"
aAdd( aHlpEng, STR0105)     //"cancelado."
aHlpSpa := {}
aAdd( aHlpSpa, STR0104)     //"Nใo serแ possํvel ativar um contrato"
aAdd( aHlpSpa, STR0105)     //"cancelado."

PutHelp( "PCONTRCAN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0118 + "CONTRCAN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, STR0106 )     //"Inclua um novo contrato."
aHlpEng := {}
aAdd( aHlpEng, STR0106 )     //"Inclua um novo contrato."
aHlpSpa := {}
aAdd( aHlpSpa, STR0106 )     //"Inclua um novo contrato."

PutHelp( "SCONTRCAN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0118 + "CONTRCAN" + CRLF



//
// Helps STSCONTR
//
aHlpPor := {}
aAdd( aHlpPor, STR0107)   //"Nใo serแ possํvel alterar o status "
aAdd( aHlpPor, STR0141)   //"de um contrato cancelado."
aHlpEng := {}
aAdd( aHlpEng, STR0107)   //"Nใo serแ possํvel alterar o status "
aAdd( aHlpEng, STR0141)   //"de um contrato cancelado."
aHlpSpa := {}
aAdd( aHlpSpa, STR0107)   //"Nใo serแ possํvel alterar o status "
aAdd( aHlpSpa, STR0141)   //"de um contrato cancelado."

PutHelp( "PSTSCONTR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0118 + "CONTRCAN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, STR0106 )          //"Inclua um novo contrato."
aHlpEng := {}
aAdd( aHlpEng, STR0106 )          //"Inclua um novo contrato."
aHlpSpa := {}
aAdd( aHlpEng, STR0106 )          //"Inclua um novo contrato."

PutHelp( "SSTSCONTR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0118 + "STSCONTR" + CRLF


//
// Helps GPOCANC
//
aHlpPor := {}
aAdd( aHlpPor, STR0108 )    //"O grupo de cobertura selecionado estแ"
aAdd( aHlpPor, STR0109 )    //"cancelado."
aHlpEng := {}
aAdd( aHlpEng, STR0108 )    //"O grupo de cobertura selecionado estแ"
aAdd( aHlpEng, STR0109 )    //"cancelado."
aHlpSpa := {}
aAdd( aHlpEng, STR0108 )    //"O grupo de cobertura selecionado estแ"
aAdd( aHlpEng, STR0109 )    //"cancelado."

PutHelp( "PGPOCANC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0118 + "GPOCANC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, STR0110)     //"Selecione um grupo de cobertura"
aAdd( aHlpPor, STR0111)     //"ativo."
aHlpEng := {}
aAdd( aHlpEng, STR0110)     //"Selecione um grupo de cobertura"
aAdd( aHlpEng, STR0111)     //"ativo."
aHlpSpa := {}
aAdd( aHlpSpa, STR0110)     //"Selecione um grupo de cobertura"
aAdd( aHlpSpa, STR0111)     //"ativo."

PutHelp( "SGPOCANC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0118 + "GPOCANC" + CRLF

//
// Helps GPCOBCAN
//
aHlpPor := {}
aAdd( aHlpPor, STR0112 )           //"Nใo serแ possํvel ativar um grupo"
aAdd( aHlpPor, STR0113 )           //"de cobertura cancelado."
aHlpEng := {}
aAdd( aHlpEng, STR0112 )           //"Nใo serแ possํvel ativar um grupo"
aAdd( aHlpEng, STR0113 )           //"de cobertura cancelado."
aHlpSpa := {}
aAdd( aHlpSpa, STR0112 )           //"Nใo serแ possํvel ativar um grupo"
aAdd( aHlpSpa, STR0113 )           //"de cobertura cancelado."

PutHelp( "PGPCOBCAN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0118 + "GPOCANC" + CRLF

aHlpPor := {}
aAdd( aHlpPor,STR0114)   //"Inclua um novo grupo de cobertura."
aHlpEng := {}
aAdd( aHlpEng,STR0114)   //"Inclua um novo grupo de cobertura."
aHlpSpa := {}
aAdd( aHlpSpa,STR0114)   //"Inclua um novo grupo de cobertura."

PutHelp( "SGPCOBCAN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0118+ "GPCOBCAN" + CRLF

//
// Helps STSGPCOB
//
aHlpPor := {}
aAdd( aHlpPor, STR0115  )  //"Nใo serแ possํvel alterar o status"
aAdd( aHlpPor, STR0116 )   //"de um grupo de cobertura cancelado."
aHlpEng := {}
aAdd( aHlpEng, STR0115  )  //"Nใo serแ possํvel alterar o status"
aAdd( aHlpEng, STR0116 )   //"de um grupo de cobertura cancelado."
aHlpSpa := {}
aAdd( aHlpSpa, STR0115  )  //"Nใo serแ possํvel alterar o status"
aAdd( aHlpSpa, STR0116 )   //"de um grupo de cobertura cancelado."

PutHelp( "PSTSGPCOB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0118 + "GPOCANC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, STR0117)
aHlpEng := {}
aAdd( aHlpEng , STR0117)
aHlpSpa := {}
aAdd( aHlpSpa, STR0117)

PutHelp( "SSTSGPCOB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0118 + "GPCOBCAN" + CRLF

cTexto += CRLF + STR0119 + " " +STR0120 + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return {}


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuHlpXบ Autor ณ TOTVS Protheus     บ Data ณ  12/03/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao dos Helps de Perguntas ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuHlpX1 - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuHlpX1( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto  += STR0121 + " " + STR0122 + CRLF + CRLF


oProcess:IncRegua2( STR0123 )

//
// Helps Perguntas
//
cTexto += CRLF + STR0119+ " " + STR0120+ CRLF + Replicate( "-", 128 ) + CRLF + CRLF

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

oDlg:cToolTip := STR0124 //"Tela para M๚ltiplas Sele็๕es de Empresas/Filiais"

oDlg:cTitle   := STR0125 //"Selecione a(s) Empresa(s) para Atualiza็ใo"

@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", STR0126 Size 178, 095 Of oDlg Pixel    //"Empresa"
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt STR0127   Message  Size 40, 007 Pixel Of oDlg;     //"Todos"
on Click MarcaTodos( lChk, @aVetor, oLbx )

@ 123, 10 Button oButInv Prompt STR0128  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message STR0129 Of oDlg

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt STR0126 Size  40, 08 Of oDlg Pixel
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), cMascFil := StrTran( cMascFil, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message STR0130  Of oDlg
@ 123, 50 Button oButMarc Prompt STR0131   Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message STR0132   Of oDlg
@ 123, 80 Button oButDMar Prompt STR0133 Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message STR0134 Of oDlg

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop STR0135  Enable Of oDlg
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop STR0136 Enable Of oDlg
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
ฑฑบ Programa ณ MyOpenSM0บ Autor ณ TOTVS Protheus     บ Data ณ  12/03/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento abertura do SM0 modo exclusivo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ MyOpenSM0  - Gerado por EXPORDIC / Upd. V.4.10.4 EFS       ณฑฑ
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
	MsgStop( STR0137 + ;
	IIf( lShared, STR0138, STR0139 ), STR0140 )
EndIf

Return lOpen


/////////////////////////////////////////////////////////////////////////////
