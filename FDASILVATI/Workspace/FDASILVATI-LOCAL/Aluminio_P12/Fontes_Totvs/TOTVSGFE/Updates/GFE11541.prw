#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ GFE11541 บ Autor ณ TOTVS Protheus     บ Data ณ  23/06/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ GFE11541   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function GFE11541( cEmpAmb, cFilAmb )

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
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando GFE11541", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

		If lAuto
			If lOk
				dbCloseAll()
			Else
				Final("Atualiza็ใo nใo Realizada.")
			EndIf
		Else
			If lOk
				Final( "Atualiza็ใo Concluํda." )
			Else
				Final( "Atualiza็ใo nใo Realizada." )
			EndIf
		EndIf

		Else
			MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11541" )

		EndIf

	Else
		MsgStop( "Atualiza็ใo nใo Realizada.", "GFE11541" )

	EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ TOTVS Protheus     บ Data ณ  23/06/2012 บฑฑ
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
			
			If !lMan .And. !GFEUMANCAD("U_GFE11541", @cTexto)
            	RpcClearEnv()
            	Final(cTexto)
			EndIf
			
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
			//ณAtualiza o dicionแrio SX2         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Dicionแrio de arquivos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX2( @cTexto )
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SXA         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Dicionแrio de pastas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXA( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX7         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Dicionแrio de gatilhos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX7( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza os helps                 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( "Helps de Campo" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuHlp( @cTexto )

			GFEUMANATU("U_GFE11541")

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
ฑฑบ Programa ณ FSAtuSX2 บ Autor ณ TOTVS Protheus     บ Data ณ  23/06/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX2 - Arquivos      ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX2   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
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
If !Empty(cPath)
	cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
EndIf
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela GW7
//
aAdd( aSX2, {'GW7',cPath,'GW7'+cEmpr,'Rateio Contแbil Fatura','Prorrateo contable factura','Account Prorate Invoice',0,'E','','','S','GW7_FILIAL+GW7_EMIFAT+GW7_SERFAT+GW7_NRFAT+DTOS(GW7_DTEMIS)+GW7_SEQ','E','E',78} )
//
// Tabela GW8
//
aAdd( aSX2, {'GW8',cPath,'GW8'+cEmpr,'ITENS DO DOCUMENTO DE CARGA','ITEMS DE DOCUMENTO DE CARGA','CARGO DOCUMENT ITEMS',0,'E','','','S','GW8_FILIAL+GW8_CDTPDC+GW8_EMISDC+GW8_SERDC+GW8_NRDC+GW8_SEQ','E','E',78} )
//
// Tabela GW9
//
aAdd( aSX2, {'GW9',cPath,'GW9'+cEmpr,'Rateio Contแbil Contrato','Prorrateo contable contrato','Account Prorate Contract',0,'E','','','S','GW9_FILIAL+GW9_NRCONT+GW9_SEQ','E','E',78} )
//
// Tabela GWA
//
aAdd( aSX2, {'GWA',cPath,'GWA'+cEmpr,'MOVIMENTO CONTABIL','MOVIMIENTO CONTABLE','ACCOUNTING MOVEMENT',0,'E','','','S','GWA_FILIAL+GWA_TPDOC+GWA_CDESP+GWA_CDEMIT+GWA_SERIE+GWA_NRDOC+DTOS(GWA_DTEMIS)+GWA_CDTRAN+GWA_SEQ','E','E',78} )
//
// Tabela GWK
//
aAdd( aSX2, {'GWK',cPath,'GWK'+cEmpr,'RATEIO CONTABIL PRE-FATURA','PRORRATEO CONTABLE FACTURA PRE','ACCOUNT PRORATE PRE-INVOICE',0,'E','','','S','GWK_FILIAL+GWK_NRPF+GWK_SEQ','E','E',78} )
//
// Tabela GWM
//
aAdd( aSX2, {'GWM',cPath,'GWM'+cEmpr,'RATEIO CONTABIL DE FRETE','PROR. CONTAB. DE FLETE','FREIGHT ACCOUNTING APPORTIONME',0,'E','','','S','GWM_FILIAL+GWM_TPDOC+GWM_CDESP+GWM_CDTRP+GWM_SERDOC+GWM_NRDOC+DTOS(GWM_DTEMIS)+GWM_CDTPDC+GWM_EMISDC+GWM_SERDC+GWM_NRDC+GWM_GRPCTB+GWM_SEQGW8','E','E',78} )
//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( "SX2" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	oProcess:IncRegua2( "Atualizando Arquivos (SX2)..." )

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + "/"
			cTexto += "Foi incluํda a tabela " + aSX2[nI][1] + CRLF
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
			
			RecLock( "SX2", .F. )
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
			
			TcInternal( 60, RetSqlName( aSX2[nI][1] ) + "|" + RetSqlName( aSX2[nI][1] ) + "_UNQ" )
			cTexto += "Foi alterada chave unica da tabela " + aSX2[nI][1] + CRLF
			
		EndIf

	EndIf

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX3 บ Autor ณ TOTVS Protheus     บ Data ณ  23/06/2012 บฑฑ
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
Local nI        := 0
Local nJ        := 0
Local nPosArq   := 0
Local nPosCpo   := 0
Local nPosOrd   := 0
Local nPosSXG   := 0
Local nPosTam   := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )

cTexto  += "Inicio da Atualizacao" + " SX3" + CRLF + CRLF

aEstrut := { "X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", ;
             "X3_TITULO" , "X3_TITSPA" , "X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", ;
             "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  , ;
             "X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" , ;
             "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", ;
             "X3_PICTVAR", "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"   }

//
// Tabela GW7
//
aAdd( aSX3, {'GW7','01','GW7_FILIAL','C',2,0,'FILIAL','FILIAL','BRANCH','FILIAL DO SISTEMA','FILIAL DEL SISTEMA','SYSTEM BRANCH','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(135) + Chr(192),'','','','','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GW7','02','GW7_EMIFAT','C',14,0,'Emissor','Emisor','Issuer','Emissor da fatura','Emisor de la Factura','Invoice Issuer','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(135) + Chr(192),'','','','','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW7','03','GW7_SERFAT','C',5,0,'Serie','Serie','Series','Serie da Fatura','Serie de la Factura','Invoice Series','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(135) + Chr(192),'','','','','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW7','04','GW7_NRFAT','C',16,0,'Nr Fatura','Num Factura','Invoice No.','Numero da fatura','N๚mero de la Factura','Invoice Number','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(135) + Chr(192),'','','','','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW7','05','GW7_DTEMIS','D',8,0,'Dt Emissao','Fch.Emisi๓n','Issue Date','Data de emissใo','Fecha de Emisi๓n','Issue Date','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(134) + Chr(192),'','','','','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW7','06','GW7_SEQ','C',5,0,'Sequ๊ncia','Secuencia','Sequence','Sequ๊ncia','Secuencia','Sequence','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(135) + Chr(192),'','','','','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW7','07','GW7_CTACTB','C',20,0,'Cta Contแbil','Cta Contable','Ledger Acct.','Conta Contแbil','Cuenta Contable','Ledger Account','@!','Exispo("GUE")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GUE',1,	Chr(149) + Chr(192),'','','','S','A','R','','','','','','','','','056','','S'} )
aAdd( aSX3, {'GW7','08','GW7_VLMOV','N',12,2,'Valor Movto','Valor Movto','Mov.Value','Valor do movimento','del Movimiento','Movement Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(149) + Chr(192),'','','','','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW7','09','GW7_CCUSTO','C',20,0,'Centro Custo','Centro Costo','Cost Center','Centro de Custo','Centro de Costo','Cost Center','@!','Vazio() .OR. ExistCpo("GUH")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GUH',1,	Chr(150) + Chr(192),'','','','','','','','','','','','','','','057','','S'} )
aAdd( aSX3, {'GW7','10','GW7_LANCTO','C',1,0,'Lancto','Asiento','Entry','Lan็amento','Asiento','Entry','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(135) + Chr(192),'','','','','','','','','1=DB;2=CR','1=DB;2=CR','1=DB;2=CR','','','','','','S'} )
aAdd( aSX3, {'GW7','11','GW7_TRANS','C',1,0,'Tp Trans','Tp Trans','','Tipo Transa็ใo','Tipo Transacci๓n','','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(135) + Chr(192),'','','','','','','','','1=Frete;2=ICMS;3=PIS;4=Cofins;5=ISS;6=INSS;7=INSS EMPRESA;8= SEST SENAT;9=IRRF;10=Pedแgio','1=Flete;2=ICMS;3=PIS;4=Cofins;5=ISS;6=INSS;7=INSS EMPRESA;8= SEST SENAT;9=IRRF;10=Peaje','','','','','','','S'} )
aAdd( aSX3, {'GW7','12','GW7_UNINEG','C',3,0,'Unid Negocio','Unid Negocio','Unid Negocio','Unidade de Negocio','Unidade de Negocio','Unidade de Negocio','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','','N','A','R','','','','','','','','','','',''} )
//
// Tabela GW8
//
aAdd( aSX3, {'GW8','01','GW8_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal de Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GW8','02','GW8_CDTPDC','C',5,0,'Tipo Docto','Tipo Docto','Doc. Type','Tipo de documento','Tipo de documento','Tp of Document','@!','ExistCpo("GV5",M->GW8_CDTPDC)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GV5',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','03','GW8_EMISDC','C',14,0,'Emissor','Emisor','Issuer','Emissor do Documento','Emisor del Documento','Document Issuer','@!','ExistCpo("GU3",M->GW8_EMISDC)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','052','','S'} )
aAdd( aSX3, {'GW8','04','GW8_SERDC','C',5,0,'Serie','Serie','Series','Serie do documento','Serie del documento','Document Series','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','01',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','05','GW8_NRDC','C',16,0,'Numero Docto','Numero Docto','Doc Nmb','Numero do documento','Numero del documento','Document Number','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','06','GW8_SEQ','C',5,0,'Sequencia','Secuencia','Sequence','Sequencia','Secuencia','Sequence','99999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(151) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','07','GW8_ITEM','C',16,0,'Item','Item','Item','Item','Item','Item','@!','NAOVAZIO().AND.TEXTO()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(151) + Chr(192),'','S','','S','A','R','','','','','','','','','055','','S'} )
aAdd( aSX3, {'GW8','08','GW8_DSITEM','C',50,0,'Descricao','Descripcion','Description','Descricao do item','Descripcion del item','Item Description','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','09','GW8_CDCLFR','C',4,0,'Clas Frete','Clas Flete','Freight Clas','Classificacao de frete','Clasificacion de flete','Freight Classification','@!','NAOVAZIO().and.GFEExistC(' + DUPLAS  + 'GUB' + DUPLAS  + ',,,' + DUPLAS  + 'GUB->GUB_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GUB',1,	Chr(147) + Chr(192),'','S','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','10','GW8_DSCLFR','C',50,0,'Desc Clas','Desc Clas','Class. Desc.','Descricao classificacao','Descripcion clasificacion','Classif. Description','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GUB",1,XFILIAL("GUB")+GW8->GW8_CDCLFR,"GUB_DSCLFR"),"")','',1,	Chr(154) + Chr(192),'','','','S','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','11','GW8_QTDE','N',13,5,'Quantidade','Cantidad','Amount','Quantidade do item','Cantidad del item','Item Amount','@E 9,999,999.99999','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'0','',1,	Chr(154) + Chr(192),'','','','S','A','R','','','','','','','','0','','','S'} )
aAdd( aSX3, {'GW8','12','GW8_VALOR','N',11,2,'Valor','Valor','Value','Valor do item','Valor del item','Item Value','@E 99,999,999.99','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'0','',1,	Chr(154) + Chr(192),'','','','S','A','R','','','','','','','','0','','','S'} )
aAdd( aSX3, {'GW8','13','GW8_VOLUME','N',11,5,'Volume (m3)','Volumen (m3)','Volume (m3)','Volume em m3','Volumen en m3','Volume in m3','@E 99,999.99999','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'0','',1,	Chr(154) + Chr(192),'','','','S','A','R','','','','','','','','0','','','S'} )
aAdd( aSX3, {'GW8','14','GW8_PESOR','N',13,5,'Peso Real','Peso Real','ActualWeight','Peso Real','Peso Real','Actual Weight','@E 9,999,999.99999','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'0','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','','0','','','S'} )
aAdd( aSX3, {'GW8','15','GW8_PESOC','N',13,5,'Peso Cubado','Peso Cubicad','Cubic Weight','Peso Cubado','Peso Cubicado','Cubic Weight','@E 9,999,999.99999','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'0','',1,	Chr(154) + Chr(192),'','','','S','A','R','','','','','','','','0','','','S'} )
aAdd( aSX3, {'GW8','16','GW8_QTDALT','N',13,5,'Qtd/Peso Alt','Qtd/Peso Alt','Qtd/Peso Alt','Quantidade ou Peso Altern','Quantidade ou Peso Altern','Quantidade ou Peso Altern','@E 9,999,999.99999','Positivo()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'0','',1,	Chr(154) + Chr(192),'','','','N','A','R','','','','','','','','0','','','S'} )
aAdd( aSX3, {'GW8','17','GW8_INFO1','C',16,0,'Info Ctb 1','Info Ctb 1','Acc.Info 1','Informacao Contabil 1','Informacion Contable 1','Accounting Inform.1','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','18','GW8_INFO2','C',16,0,'Info Ctb 2','Info Ctb 2','Acc.Info 2','Informacao Contabil 2','Informacion Contable 2','Accounting Inform.2','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','19','GW8_INFO3','C',16,0,'Info Ctb 3','Info Ctb 3','Acc.Info 3','Informacao Contabil 3','Informacion Contable 3','Accounting Inform.3','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','20','GW8_INFO4','C',16,0,'Info Ctb 4','Info Ctb 4','Acc.Info 4','Informacao Contabil 4','Informacion Contable 4','Accounting Inform.4','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','21','GW8_INFO5','C',16,0,'Info Ctb 5','Info Ctb 5','Acc.Info 5','Informacao Contabil 5','Informacion Contable 5','Accounting Inform.5','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(146) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','22','GW8_UNINEG','C',3,0,'Unid Negocio','Unid Negocio','Unid Negocio','Unidade de Negocio','Unidade de Negocio','Unidade de Negocio','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'GW8','23','GW8_RATEIO','C',1,0,'Rateio Ctb','Prorrateo Ct','Acc. Apport.','Considerar no Rateio Ctbl','Considerar en Prorrat Ctb','Consider in Acc. Apport.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'1','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','1','','','S'} )
aAdd( aSX3, {'GW8','24','GW8_TPITEM','C',4,0,'Tipo Item','Tipo Item','Item Type','Tipo Item Tributacao','Tipo Item Tributacion','Taxation Item Type','@!','GFEExistC(' + DUPLAS  + 'GUQ' + DUPLAS  + ',,,' + DUPLAS  + 'GUQ->GUQ_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GUQ',1,	Chr(150) + Chr(192),'','S','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','25','GW8_DSTPIT','C',50,0,'Desc Tp Item','Desc Tp Item','Tp Item Desc','Descricao Tipo Item','Descripcion Tipo Item','Type of Item Description','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GUQ",1,XFILIAL("GUQ")+GW8->GW8_TPITEM,"GUQ_DSTPIT"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW8','26','GW8_TRIBP','C',1,0,'Trib PIS','Trib PIS','PIS Tax','Frete tributado de PIS','Flete tributado de PIS','PIS taxed freight','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'"1"','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','"1"','','','S'} )
aAdd( aSX3, {'GW8','27','GW8_TRIBC','C',1,0,'Trib COFINS','Trib COFINS','COFINS Tax','Frete tributado de COFINS','Flete tributado de COFINS','CONFINS taxed freight','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'"1"','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','"1"','','','S'} )

//
// Tabela GW9
//
aAdd( aSX3, {'GW9','01','GW9_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do sistema','Sucursal del Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GW9','02','GW9_NRCONT','C',8,0,'Nr Contrato','Nr Contrato','Contract No.','Nr Contrato com Autonomo','NumContrato c/Autonomo','Aut.Contract No.','99999999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(135) + Chr(192),'','','','','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW9','03','GW9_SEQ','C',5,0,'Sequencia','Secuencia','Sequence','Sequencia','Secuencia','sequence','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(135) + Chr(192),'','','','','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW9','04','GW9_CTACTB','C',20,0,'Cta Contแbil','Cta Contable','Ledger Acct.','Conta Contแbil','Cuenta Contable','Ledger Account','@!','ExistCpo("GUE")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GUE',1,	Chr(151) + Chr(192),'','','','S','A','R','','','','','','','','','056','','S'} )
aAdd( aSX3, {'GW9','05','GW9_CCUSTO','C',20,0,'Centro Custo','Centro Costo','Cost Center','Centro de Custo','Centro de Costo','Cost Center','@!','Vazio() .OR. ExistCpo("GUH")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GUH',1,	Chr(134) + Chr(192),'','','','','','','','','','','','','','','057','','S'} )
aAdd( aSX3, {'GW9','06','GW9_VLMOV','N',12,2,'Valor Movto','Valor Movto','Mov.Value','Valor do movimento','Valor del Movimiento','Movement Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(151) + Chr(192),'','','','','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'GW9','07','GW9_LANCTO','C',1,0,'Lancto','Asiento','Entry','Lan็amento','Asiento','Entry','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(135) + Chr(192),'','','','','','','','','1=DB;2=CR','1=DB;2=CR','1=DB;2=CR','','','','','','S'} )
aAdd( aSX3, {'GW9','08','GW9_TRANS','C',1,0,'Tp Trans','Tp Trans','','Tiporansa็ใo','Tipo Transacci๓n','','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(135) + Chr(192),'','','','','','','','','1=Frete;2=ICMS;3=PIS;4=Cofins;5=ISS;6=INSS;7=INSS EMPRESA;8= SEST SENAT;9=IRRF;10=Pedแgio','1=Flete;2=ICMS;3=PIS;4=Cofins;5=ISS;6=INSS;7=INSS EMPRESA;8= SEST SENAT;9=IRRF;10=Peaje','','','','','','','S'} )
aAdd( aSX3, {'GW9','09','GW9_UNINEG','C',3,0,'Unid Negocio','Unid Negocio','Unid Negocio','Unidade de Negocio','Unidade de Negocio','Unidade de Negocio','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','','N','A','R','','','','','','','','','','',''} )
//
// Tabela GWA
//
aAdd( aSX3, {'GWA','01','GWA_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal de Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GWA','02','GWA_TPDOC','C',1,0,'Tipo Docto','Tipo Docto','Doc. Type','Tipo de Documento','Tipo de Documento','Tp Document','','Pertence("123")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','1=Calculo Frete;2=CTRC/NFS;3=Contrato Autonomo','1=Calculo Flete;2=CTRC/NFS;3=Contrato Autonomo','1=Freight Calculation;2=CTRC/NFS;3=Freelancer Contract','','inclui','','','','S'} )
aAdd( aSX3, {'GWA','03','GWA_CDESP','C',5,0,'Especie DF','Especie DF','Specie DF','Especie Docto Frete','Especie Docto Flete','Freight Document Kind','@!','Vazio() .OR. GFEExistC(' + DUPLAS  + 'GVT' + DUPLAS  + ',,,' + DUPLAS  + 'GVT->GVT_SIT==' + SIMPLES + '1' + SIMPLES + '' + DUPLAS  + ')',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GVTFRT',1,	Chr(147) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWA','04','GWA_CDEMIT','C',14,0,'Emissor','Emisor','Issuer','Codigo do emissor','Codigo del emisor','Issuer Cd','@!','ExistCpo("GU3")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3TRP',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','inclui','','052','','S'} )
aAdd( aSX3, {'GWA','05','GWA_NMEMIT','C',80,0,'Nome','Nombre','Name','Nome do emissor','Nombre del emisor','Issuer Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+GWA->GWA_CDEMIT,"GU3_NMEMIT"),"")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','','059','','S'} )
aAdd( aSX3, {'GWA','06','GWA_SERIE','C',5,0,'Serie','Serie','Series','Serie','Serie','Series','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','inclui','','','','S'} )
aAdd( aSX3, {'GWA','07','GWA_NRDOC','C',16,0,'Nr. Docto','Nr. Docto','Doc Number','Numero do Documento','Numero de Documento','Document Number','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','inclui','','','','S'} )
aAdd( aSX3, {'GWA','08','GWA_DTEMIS','D',8,0,'Data Emissao','Fecha Emis.','Issue Date','Data de Emissao','Fecha de Emision','Issue Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','inclui','','','','S'} )
aAdd( aSX3, {'GWA','09','GWA_CDTRAN','C',10,0,'Transacao','Transaccion','Transaction','Transacao','Transaccion','Transaction','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','inclui','','','','S'} )
aAdd( aSX3, {'GWA','10','GWA_SEQ','C',3,0,'Sequencia','Secuencia','Sequence','Sequencia','Secuencia','Sequence','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','inclui','','','','S'} )
aAdd( aSX3, {'GWA','11','GWA_TPMOV','C',1,0,'Tipo Movto','Tipo Movto','Mov. Type','Tipo de Movimento','Tipo de Movimiento','Type of Transaction','','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','1=Realizacao;2=Provisao','1=Realizacion;2=Provision','1=Accomplishm.;2=Provision','','','','','','S'} )
aAdd( aSX3, {'GWA','12','GWA_DTMOV','D',8,0,'Data Movto.','Fecha Movto.','Date Movto.','Data do Movimento','Fecha de Movimiento','Transact Dt','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWA','13','GWA_CTACRE','C',20,0,'Conta Cred.','Cuenta Cred','Credit Acc','Conta Credito','Cuenta Credito','Credit Account','@!','ExistCpo("GUE")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','GUE',1,	Chr(151) + Chr(192),'','','','S','A','R','','','','','','','','','056','','S'} )
aAdd( aSX3, {'GWA','14','GWA_DSCTCR','C',50,0,'Descricao','Descripcion','Description','Descricao da Conta','Descripcion de Cuenta','Account Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'IF(!INCLUI,POSICIONE("GUE",1,XFILIAL("GUE")+GWA->GWA_CTACRE,"GUE_TITULO")," ")','',1,	Chr(158) + Chr(192),'','','','N','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWA','15','GWA_CCCRE','C',20,0,'C C Cta Cred','C C Cta Cred','Cred.Acc.CC','Centro Custo Cta Cr้dito','Centro Costo Cta Cr้dito','Cred.Account Cost Center','@!','Vazio() .OR. ExistCpo("GUH")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','GUH',1,	Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','057','','S'} )
aAdd( aSX3, {'GWA','16','GWA_DSCCCR','C',60,0,'Descricao CC','Descripcion','CC Desc.','Descricao Centro Custo','Descrpcion Centro Costo','Cost Center Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'IF(!INCLUI,POSICIONE("GUH",1,XFILIAL("GUH")+GWA->GWA_CCCRE,"GUH_DESC")," ")','',1,	Chr(132) + Chr(128),'','','','N','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWA','17','GWA_CTADEB','C',20,0,'Conta Deb.','Cuenta Deb.','Debt Account','Conta Debito','Cuenta Debito','Debit Account','@!','ExistCpo("GUE")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GUE',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','','','056','','S'} )
aAdd( aSX3, {'GWA','18','GWA_DSCTDB','C',50,0,'Descricao','Descripcion','Description','Descricao da Conta','Descripcion de Cuenta','Account Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GUE",1,XFILIAL("GUE")+GWA->GWA_CTADEB,"GUE_TITULO")," ")','',1,	Chr(154) + Chr(192),'','','','N','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWA','19','GWA_CCDEB','C',20,0,'C C Cta Debi','C C Cta Debi','Deb.Acc.CC','Centro Custo Cta D้bito','Centro Costo Cta D้bito','Debit Account Cost Center','@!','Vazio() .OR. ExistCpo("GUH")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GUH',1,	Chr(132) + Chr(128),'','','','N','A','R','','','','','','','','','057','','S'} )
aAdd( aSX3, {'GWA','20','GWA_DSCCDE','C',60,0,'Descricao CC','Descripcion','CC Desc.','Descricao Centro de Custo','Descripci๓n Centro Costo','Cost Center Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GUH",1,XFILIAL("GUH")+GWA->GWA_CCDEB,"GUH_DESC")," ")','',1,	Chr(132) + Chr(128),'','','','N','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWA','21','GWA_VLMOV','N',12,2,'Valor Movto','Valor Movto','Mov. Value','Valor do Movimento','Valor del Movimiento','Transaction Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(155) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWA','22','GWA_DSHIST','C',250,0,'Historico','Historial','History','Historico','Historial','History','','Texto()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWA','23','GWA_DEMONS','C',1,0,'Demonstr?','ฟDemostra?','Statement?','Listou no demonstrativo?','ฟListo en demostrativo?','Listed statement?','','Pertence("12")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'"2"','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','1=Sim;2=Nao','1=Si;2=No','1=Yes;2=No','','','','','','S'} )
aAdd( aSX3, {'GWA','24','GWA_SITCTB','C',1,0,'Sit Contabil','Sit Contable','Account.Stat','Sit Integracao Contabil','Sit Integracion Contable','Accounting Integration St','','Pertence("1234")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'"1"','',1,	Chr(150) + Chr(192),'','','','S','V','R','','','1=Nao Enviado;2=Pendente;3=Rejeitado;4=Atualizado','1=No Enviado;2=Pendiente;3=Rechazado;4=Actualizado','1=Not Sent;2=Pending;3=Rejected;4=Updated','','','','','','S'} )
aAdd( aSX3, {'GWA','25','GWA_CODLOT','C',12,0,'Cod Lot','Cod Lot','Lot Code','Codigo Lote Integracao','Codigo Lote Integracion','Integration Lot Code','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWA','26','GWA_UNINEG','C',3,0,'Unid Negocio','Unid Negocio','Unid Negocio','Unidade de Negocio','Unidade de Negocio','Unidade de Negocio','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','','N','A','R','','','','','','','','','','',''} )
//
// Tabela GWK
//
aAdd( aSX3, {'GWK','01','GWK_FILIAL','C',2,0,'FILIAL','FILIAL','BRANCH','FILIAL DO SISTEMA','FILIAL DEL SISTEMA','SYSTEM BRANCH','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(132) + Chr(128),'','','','','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GWK','02','GWK_NRPF','C',8,0,'Pr้-fatura','Factur.Previ','Pre Invoice','N๚mero da pr้-fatura','N๚mero de factura previa','Pre Invoice Number','99999999','ExistChav("GWJ")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(135) + Chr(192),'','','','','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWK','03','GWK_SEQ','C',5,0,'Sequ๊ncia','Secuencia','Sequence','Sequ๊ncia','Secuencia','Sequence','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(135) + Chr(192),'','','','','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWK','04','GWK_CTACTB','C',20,0,'Cta Contแbil','Cta Contable','Ledger Acct.','Conta Contแbil','Cuenta Contable','Ledger Account','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(135) + Chr(192),'','','','','','','','','','','','','','','056','','S'} )
aAdd( aSX3, {'GWK','05','GWK_CCUSTO','C',20,0,'Centro Custo','Centro Costo','Cost Center','Centro de Custo','Centro de Costo','Cost Center','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(134) + Chr(192),'','','','','','','','','','','','','','','057','','S'} )
aAdd( aSX3, {'GWK','06','GWK_VLMOV','N',12,2,'Valor Movto','Valor Movto','Mov.Value','Valor do Movimento','Valor del Movimiento','Movement Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','','','','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWK','07','GWK_LANCTO','C',1,0,'Lancto','Asiento','Entry','Lan็amento','Asiento','Entry','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(135) + Chr(192),'','','','','','','','','1=DB;2=CR','1=DB;2=CR','1=DB;2=CR','','','','','','S'} )
aAdd( aSX3, {'GWK','08','GWK_TRANS','C',1,0,'Tp Trans','Tp Trans','Tp.Trans.','Tipo Transa็ใo','Tipo Transacci๓n','Type of Transaction','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(135) + Chr(192),'','','','','','','','','1=Frete;2=ICMS;3=PIS;4=Cofins;5=ISS;6=INSS;7=INSS EMPRESA;8= SEST SENAT;9=IRRF;10=Pedแgio','1=Flete;2=ICMS;3=PIS;4=Cofins;5=ISS;6=INSS;7=INSS EMPRESA;8= SEST SENAT;9=IRRF;10=Peaje','1=Freight;2=ICMS;3=PIS;4=COFINS;5=ISS;6=INSS;7=COMPANY INSS;8= SEST SENAT;9=IRRF;10=Toll','','','','','','S'} )
aAdd( aSX3, {'GWK','09','GWK_UNINEG','C',3,0,'Unid Negocio','Unid Negocio','Unid Negocio','Unidade de Negocio','Unidade de Negocio','Unidade de Negocio','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','','N','A','R','','','','','','','','','','',''} )
//
// Tabela GWM
//
aAdd( aSX3, {'GWM','01','GWM_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal de Sistema','System Branch','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(128) + Chr(128),'','','','N','','','','','','','','','','','033','','S'} )
aAdd( aSX3, {'GWM','02','GWM_TPDOC','C',1,0,'Tipo Docto','Tipo Docto','Doc. Type','Tipo de documento','Tipo de documento','Tp Document','','Pertence("123")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','1=Calculo Frete;2=CTRC/NFS;3=Contrato Autonomo','1=Calculo Flete;2=CTRC/NFS;3=Contrato Autonomo','1=Freight Calc;2=CTRC/NFS;3=Autonomous Agreem.','','inclui','','','','S'} )
aAdd( aSX3, {'GWM','03','GWM_CDESP','C',5,0,'Especie DF','Especie DF','Specie DF','Especie do Docto Frete','Especie del Docto Flete','Freight Document Kind','@!','ExistCpo("GVT")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GVTFRT',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','INCLUI','','','','S'} )
aAdd( aSX3, {'GWM','04','GWM_CDTRP','C',14,0,'Transp.','Transp.','Carrier','Transportador','Transportador','Carrier','@!','ExistCpo("GU3")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3TRP',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','inclui','','052','','S'} )
aAdd( aSX3, {'GWM','05','GWM_DSTRP','C',80,0,'Nome','Nombre','Name','Nome do transportador.','Nombre del transportador','Carrier name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+GWM->GWM_CDTRP,"GU3_NMEMIT"),"")','',1,	Chr(158) + Chr(192),'','','','N','V','V','','','','','','','','','059','','S'} )
aAdd( aSX3, {'GWM','06','GWM_SERDOC','C',5,0,'Serie Docto','Serie Docto','Doc. Series','Serie do documento','Serie del documento','Document Series','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(151) + Chr(192),'','','','S','A','R','','','','','','','inclui','','','','S'} )
aAdd( aSX3, {'GWM','07','GWM_NRDOC','C',16,0,'Nr Docto','Nr Docto','Doc Nmb','Numero do documento','Numero del documento','Document Number','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(147) + Chr(192),'','','','S','A','R','','','','','','','inclui','','','','S'} )
aAdd( aSX3, {'GWM','08','GWM_DTEMIS','D',8,0,'Data Emissao','Fecha Emis.','Issue Date','Data de Emissao','Fecha de Emision','Issue Date','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','09','GWM_CDTPDC','C',5,0,'Tipo DC','Tipo DC','LD Type','Tipo Docto Carga','Tipo Docto Carga','Load Doc Type','@!','ExistCpo("GV5",M->GWM_CDTPDC)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GV5',1,	Chr(151) + Chr(192),'','','','S','A','R','','','','','','','inclui','','','','S'} )
aAdd( aSX3, {'GWM','10','GWM_DSTPDC','C',50,0,'Descricao','Descripcion','Description','Descricao Tipo DC','Descripcion Tipo DC','DC Type Description','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GV5",1,XFILIAL("GV5")+GWM->GWM_CDTPDC,"GV5_DSTPDC")," ")','',1,	Chr(158) + Chr(192),'','','','N','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','11','GWM_EMISDC','C',14,0,'Emissor DC','Emisor DC','Issuer DC','Emissor Docto. Carga','Emisor Docto. Carga','Cargo Doc Issuer','@!','ExistCpo("GU3")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GU3GUC',1,	Chr(151) + Chr(192),'','','','S','A','R','','','','','','','inclui','','052','','S'} )
aAdd( aSX3, {'GWM','12','GWM_NMEMIT','C',80,0,'Nome','Nombre','Name','Nome do emissor','Nombre del emisor','Issuer Name','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GU3",1,XFILIAL("GU3")+GWM->GWM_EMISDC,"GU3_NMEMIT"),"")','',1,	Chr(158) + Chr(192),'','','','N','V','V','','','','','','','','','059','','S'} )
aAdd( aSX3, {'GWM','13','GWM_SERDC','C',5,0,'Serie DC','Serie DC','C.D.Series','Serie Documento Carga','Serie Documento Carga','Cargo Document Series','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(151) + Chr(192),'','','','S','A','R','','','','','','','inclui','','','','S'} )
aAdd( aSX3, {'GWM','14','GWM_NRDC','C',16,0,'Nr DC','Nr DC','DC Nm','Nr. Documento Carga','Nr. Documento Carga','Cargo Document No.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(151) + Chr(192),'','','','S','A','R','','','','','','','inclui','','','','S'} )
aAdd( aSX3, {'GWM','15','GWM_SEQGW8','C',5,0,'Sequencia','Secuencia','Sequence','Sequencia','Secuencia','Sequence','99999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(151) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','16','GWM_ITEM','C',16,0,'Item','Item','Item','Item','Item','Item','@!','NAOVAZIO().AND.TEXTO()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(151) + Chr(192),'','S','','S','A','R','','','','','','','','','055','','S'} )
aAdd( aSX3, {'GWM','17','GWM_UNINEG','C',3,0,'Unid Negocio','Unid Negocio','Unid Negocio','Unidade de Negocio','Unidade de Negocio','Unidade de Negocio','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'GWM','18','GWM_GRPCTB','C',140,0,'Grupo Ctbl','Grupo Ctbl','Acc. Group','Grupo Contabil','Grupo Contable','Accounting Group','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','N','V','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','19','GWM_GRP1','C',20,0,'Grupo 1','Grupo 1','Group 1','Grupo contabil 1','Grupo contable 1','Accounting group 1','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','inclui','','','','S'} )
aAdd( aSX3, {'GWM','20','GWM_GRP2','C',20,0,'Grupo 2','Grupo 2','Group 2','Grupo contabil 2','Grupo contable 2','Accounting group 2','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','inclui','','','','S'} )
aAdd( aSX3, {'GWM','21','GWM_GRP3','C',20,0,'Grupo 3','Grupo 3','Group 3','Grupo contabil 3','Grupo contable 3','Accounting group 3','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','inclui','','','','S'} )
aAdd( aSX3, {'GWM','22','GWM_GRP4','C',20,0,'Grupo 4','Grupo 4','Group 4','Grupo contabil 4','Grupo contable 4','Accounting group 4','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','inclui','','','','S'} )
aAdd( aSX3, {'GWM','23','GWM_GRP5','C',20,0,'Grupo 5','Grupo 5','Group 5','Grupo contabil 5','Grupo contable 5','Accounting group 5','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','inclui','','','','S'} )
aAdd( aSX3, {'GWM','24','GWM_GRP6','C',20,0,'Grupo 6','Grupo 6','Group 6','Grupo contabil 6','Grupo contable 6','Accounting group 6','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','inclui','','','','S'} )
aAdd( aSX3, {'GWM','25','GWM_GRP7','C',20,0,'Grupo 7','Grupo 7','Group 7','Grupo contabil 7','Grupo contable 7','Accounting group 7','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','inclui','','','','S'} )
aAdd( aSX3, {'GWM','26','GWM_CTINAU','C',20,0,'INSS Aut','INSS Aut','Aut INSS','Conta INSS Autonomo','Cuenta INSS Autonomo','INSS Freelancer Account','@!','ExistCpo("GUE")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','GUE',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','056','','S'} )
aAdd( aSX3, {'GWM','27','GWM_DSCTIA','C',50,0,'Descricao','Descripcion','Description','Descricao da Conta','Descripcion de Cuenta','Account Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'IF(!INCLUI,POSICIONE("GUE",1,XFILIAL("GUE")+GWM->GWM_CTINAU,"GUE_TITULO")," ")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','28','GWM_CCINAU','C',20,0,'C C INSS Aut','C C INSS Aut','Aut.INSS CC','Centro Custo INSS Autonom','Centro Costo INSS Autonom','Aut.INSS CC','@!','Vazio() .OR. ExistCpo("GUH")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','GUH',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','057','','S'} )
aAdd( aSX3, {'GWM','29','GWM_DSCCIA','C',60,0,'Descricao CC','Descrip.CC','CC Descrip.','Descricao Centro Custo','Descripci๓n Centro Costo','Cost Center Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'IF(!INCLUI,POSICIONE("GUH",1,XFILIAL("GUH")+GWM->GWM_CCINAU,"GUH_DESC")," ")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','30','GWM_CTINEM','C',20,0,'INSS Embarc','INSS Embarc','Ship.INSS','Conta INSS Embarcador','Cuenta INSS Embarcador','Ship.INSS Account','@!','ExistCpo("GU3")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','GUE',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','056','','S'} )
aAdd( aSX3, {'GWM','31','GWM_DSCTIE','C',50,0,'Desc Conta','Descr.Cuenta','Acct.Desc.','Descricao da Conta','Descripci๓n de la Cuenta','Account Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'IF(!INCLUI,POSICIONE("GUE",1,XFILIAL("GUE")+GWM->GWM_CTINEM,"GUE_TITULO")," ")','',1,	Chr(158) + Chr(192),'','','','S','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','32','GWM_CCINEM','C',20,0,'CC INSS Emb','CC INSS Emb','Ship.INSS CC','Centro Custo INSS Embarc','Centro Costo INSS Embarc','Ship.INSS CC','@!','Vazio() .OR. ExistCpo("GUH")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','GUH',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','057','','S'} )
aAdd( aSX3, {'GWM','33','GWM_DSCCIE','C',60,0,'Desc CCusto','Descrip.CC','CC Descrip.','Descricao Centro Custo','Descripci๓n Centro Costo','Cost Center Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'IF(!INCLUI,POSICIONE("GUH",1,XFILIAL("GUH")+GWM->GWM_CCINEM,"GUH_DESC")," ")','',1,	Chr(150) + Chr(192),'','','','S','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','34','GWM_CTIRRF','C',20,0,'IRRF','IRRF','IRRF','Conta IRRF','Cuenta IRRF','IRRF Account','@!','ExistCpo("GUE")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','GUE',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','056','','S'} )
aAdd( aSX3, {'GWM','35','GWM_DSCTIR','C',50,0,'Descricao','Descripcion','Description','Descricao da Conta','Descripcion de Cuenta','Account Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'IF(!INCLUI,POSICIONE("GUE",1,XFILIAL("GUE")+GWM->GWM_CTIRRF,"GUE_TITULO")," ")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','36','GWM_CCIRRF','C',20,0,'C C IRRF','C C IRRF','IRRF CC','Centro Custo IRRF','Centro Costo IRRF','IRRF Cost Center','@!','Vazio() .OR. ExistCpo("GUH")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','GUH',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','057','','S'} )
aAdd( aSX3, {'GWM','37','GWM_DSCCIR','C',60,0,'Descricao CC','Descripcion','CC Descrip.','Descricao Centro Custo','Descrpcion Centro Costo','Cost Center Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'IF(!INCLUI,POSICIONE("GUH",1,XFILIAL("GUH")+GWM->GWM_CCIRRF,"GUH_DESC")," ")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','38','GWM_CTSEST','C',20,0,'SEST/SENAT','SEST/SENAT','SEST/SENAT','Conta SEST/SENAT','Cuenta SEST/SENAT','SEST/SENAT Account','@!','ExistCpo("GUE")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','GUE',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','056','','S'} )
aAdd( aSX3, {'GWM','39','GWM_DSCTSE','C',50,0,'Descricao','Descripcion','Description','Descricao da Conta','Descripcion de Cuenta','Account Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'IF(!INCLUI,POSICIONE("GUE",1,XFILIAL("GUE")+GWM->GWM_CTSEST,"GUE_TITULO")," ")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','40','GWM_CCSEST','C',20,0,'C C SEST','C C SEST','SEST CC','Centro Custo SEST','Centro Costo SEST','SEST Cost Center','@!','Vazio() .OR. ExistCpo("GUH")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','GUH',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','057','','S'} )
aAdd( aSX3, {'GWM','41','GWM_DSCCSE','C',60,0,'Descricao CC','Descripcion','CC Descrip.','Descricao Centro Custo','Descrpcion Centro Costo','Cost Center Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'IF(!INCLUI,POSICIONE("GUH",1,XFILIAL("GUH")+GWM->GWM_CCSEST,"GUH_DESC")," ")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','42','GWM_CTISS','C',20,0,'ISS','ISS','ISS','Conta ISS','Cuenta ISS','ISS Account','@!','ExistCpo("GUE")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','GUE',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','056','','S'} )
aAdd( aSX3, {'GWM','43','GWM_DSCTIS','C',50,0,'Descricao','Descripcion','Description','Descricao da Conta','Descripcion de Cuenta','Account Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'IF(!INCLUI,POSICIONE("GUE",1,XFILIAL("GUE")+GWM->GWM_CTISS,"GUE_TITULO")," ")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','44','GWM_CCISS','C',20,0,'C C ISS','C C ISS','ISS CC','Centro Custo ISS','Centro Costo ISS','ISS Cost Center','@!','Vazio() .OR. ExistCpo("GUH")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','GUH',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','057','','S'} )
aAdd( aSX3, {'GWM','45','GWM_DSCCIS','C',60,0,'Descricao CC','Descripcion','CC Descrip.','Descricao Centro Custo','Descrpcion Centro Costo','Cost Center Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'IF(!INCLUI,POSICIONE("GUH",1,XFILIAL("GUH")+GWM->GWM_CCISS,"GUH_DESC")," ")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','46','GWM_CTICMS','C',20,0,'ICMS','ICMS','ICMS','Conta ICMS','Cuenta ICMS','ICMS Account','@!','ExistCpo("GU3")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','GUE',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','056','','S'} )
aAdd( aSX3, {'GWM','47','GWM_DSCTIC','C',50,0,'Descricao','Descripcion','Description','Descricao da Conta','Descripcion de Cuenta','Account Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'IF(!INCLUI,POSICIONE("GUE",1,XFILIAL("GUE")+GWM->GWM_CTICMS,"GUE_TITULO")," ")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','48','GWM_CCICMS','C',20,0,'C C ICMS','C C ICMS','ICMS CC','Centro Custo ICMS','Centro Costo ICMS','ICMS Cost Center','@!','Vazio() .OR. ExistCpo("GUH")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','GUH',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','057','','S'} )
aAdd( aSX3, {'GWM','49','GWM_DSCCIC','C',60,0,'Descricao CC','Descripcion','CC Descrip.','Descricao Centro Custo','Descrpcion Centro Costo','Cost Center Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'IF(!INCLUI,POSICIONE("GUH",1,XFILIAL("GUH")+GWM->GWM_CCICMS,"GUH_DESC")," ")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','50','GWM_CTPIS','C',20,0,'PIS','PIS','PIS','Conta PIS','Cuenta PIS','PIS Account','@!','ExistCpo("GU3")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','GUE',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','056','','S'} )
aAdd( aSX3, {'GWM','51','GWM_DSCTPI','C',50,0,'Descricao','Descripcion','Description','Descricao da Conta','Descripcion de Cuenta','Account Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'IF(!INCLUI,POSICIONE("GUE",1,XFILIAL("GUE")+GWM->GWM_CTPIS,"GUE_TITULO")," ")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','52','GWM_CCPIS','C',20,0,'C C PIS','C C PIS','PIS CC','Centro Custo PIS','Centro Costo PIS','PIS Cost Center','@!','Vazio() .OR. ExistCpo("GUH")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','GUH',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','057','','S'} )
aAdd( aSX3, {'GWM','53','GWM_DSCCPI','C',60,0,'Descricao CC','Descripcion','CC Descrip.','Descricao Centro Custo','Descrpcion Centro Costo','Cost Center Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'IF(!INCLUI,POSICIONE("GUH",1,XFILIAL("GUH")+GWM->GWM_CCPIS,"GUH_DESC")," ")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','54','GWM_CTCOFI','C',20,0,'COFINS','COFINS','COFINS','Conta COFINS','Cuenta COFINS','COFINS Account','@!','ExistCpo("GU3")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','GUE',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','056','','S'} )
aAdd( aSX3, {'GWM','55','GWM_DSCTCO','C',50,0,'Descricao','Descripcion','Description','Descricao da Conta','Descripcion de Cuenta','Account Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'IF(!INCLUI,POSICIONE("GUE",1,XFILIAL("GUE")+GWM->GWM_CTCOFI,"GUE_TITULO")," ")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','56','GWM_CCCOFI','C',20,0,'C C COFI','C C COFI','COFINS CC','Centro Custo COFI','Centro Costo COFINS','COFINS Cost Center','@!','Vazio() .OR. ExistCpo("GUH")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','GUH',1,	Chr(150) + Chr(192),'','','','N','A','R','','','','','','','','','057','','S'} )
aAdd( aSX3, {'GWM','57','GWM_DSCCCO','C',60,0,'Descricao CC','Descripcion','CC Descrip.','Descricao Centro Custo','Descrpcion Centro Costo','Cost Center Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'IF(!INCLUI,POSICIONE("GUH",1,XFILIAL("GUH")+GWM->GWM_CCCOFI,"GUH_DESC")," ")','',1,	Chr(150) + Chr(192),'','','','N','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','58','GWM_CTFRET','C',20,0,'Fretes','Fletes','Freights','Conta Frete','Cuenta Flete','Freight Account','@!','ExistCpo("GU3")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GUE',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','056','','S'} )
aAdd( aSX3, {'GWM','59','GWM_DSCTFR','C',50,0,'Descricao','Descripcion','Description','Descricao da Conta','Descripcion de Cuenta','Account Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GUE",1,XFILIAL("GUE")+GWM->GWM_CTFRET,"GUE_TITULO")," ")','',1,	Chr(150) + Chr(192),'','','','S','V','V','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','60','GWM_CCFRET','C',20,0,'C C Frete','C C Flete','Freg.CC','Centro Custo Frete','Centro Costo Flete','Freight Cost Center','@!','Vazio() .OR. ExistCpo("GUH")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','GUH',1,	Chr(150) + Chr(192),'','','','S','A','R','','','','','','','','','057','','S'} )
aAdd( aSX3, {'GWM','61','GWM_DSCCFR','C',60,0,'Descricao CC','Descrip.CC','CC Descrip.','Descricao Centro Custo','Descripci๓n Centro Costo','Cost Center Desc.','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("GUH",1,XFILIAL("GUH")+GWM->GWM_CCFRET,"GUH_DESC")," ")','',1,	Chr(150) + Chr(192),'','','','S','V','V','','','','','','','','','','','S'} )

aAdd( aSX3, {'GWM','62','GWM_VLINAU','N',12,2,'Pes INSS Aut','Pes INSS Aut','Pes INSS Aut','Valor de INSS Autonomo','Valor de INSS Autonomo','INSS Freelancer Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','63','GWM_VLINEM','N',12,2,'Pes INSS Emb','Pes INSS Emb','Pes INSS Emb','Valor de INSS Embarcador','Valor de INSS Embarcador','Ship.INSS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','64','GWM_VLIRRF','N',12,2,'Pes IRRF','Pes IRRF','Pes IRRF','Valor de IRRF','Valor de IRRF','IRRF Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','65','GWM_VLSEST','N',12,2,'Pes SEST','Pes SEST','Pes SEST','Valor de SEST/SENAT','Valor de SEST/SENAT','SEST/SENAT Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','66','GWM_VLISS' ,'N',12,2,'Pes ISS','Pes ISS','Pes ISS','Valor de ISS','Valor de ISS','ISS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','67','GWM_VLICMS','N',12,2,'Pes ICMS','Pes ICMS','Pes ICMS','Valor de ICMS','Valor de ICMS','ICMS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','68','GWM_VLPIS' ,'N',12,2,'Pes PIS','Pes PIS','Pes PIS','Valor de PIS','Valor de PIS','PIS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','69','GWM_VLCOFI','N',12,2,'Pes COFINS','Pes COFINS','Pes COFINS','Valor de COFINS','Valor de COFINS','COFINS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','70','GWM_VLFRET','N',12,2,'Pes Frete','Pes Frete','Pes Frete','Valor de Frete','Valor de Flete','Freight Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )

aAdd( aSX3, {'GWM','71','GWM_VLINA1','N',12,2,'Val INSS Aut','Val INSS Aut','Val INSS Aut','Valor de INSS Autonomo','Valor de INSS Autonomo','INSS Freelancer Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','72','GWM_VLINE1','N',12,2,'Val INSS Emb','Val INSS Emb','Val INSS Emb','Valor de INSS Embarcador','Valor de INSS Embarcador','Ship.INSS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','73','GWM_VLIRR1','N',12,2,'Val IRRF','Val IRRF','Val IRRF','Valor de IRRF','Valor de IRRF','IRRF Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','74','GWM_VLSES1','N',12,2,'Val SEST','Val SEST','Val SEST','Valor de SEST/SENAT','Valor de SEST/SENAT','SEST/SENAT Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','75','GWM_VLISS1','N',12,2,'Val ISS','Val ISS','Val ISS','Valor de ISS','Valor de ISS','ISS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','76','GWM_VLICM1','N',12,2,'Val ICMS','Val ICMS','Val ICMS','Valor de ICMS','Valor de ICMS','ICMS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','77','GWM_VLPIS1','N',12,2,'Val PIS','Val PIS','Val PIS','Valor de PIS','Valor de PIS','PIS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','78','GWM_VLCOF1','N',12,2,'Val COFINS','Val COFINS','Val COFINS','Valor de COFINS','Valor de COFINS','COFINS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','79','GWM_VLFRE1','N',12,2,'Val Frete','Val Frete','Val Frete','Valor de Frete','Valor de Flete','Freight Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )

aAdd( aSX3, {'GWM','80','GWM_VLINA2','N',12,2,'Qtd INSS Aut','Qtd INSS Aut','Qtd INSS Aut','Valor de INSS Autonomo','Valor de INSS Autonomo','INSS Freelancer Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','81','GWM_VLINE2','N',12,2,'Qtd INSS Emb','Qtd INSS Emb','Qtd INSS Emb','Valor de INSS Embarcador','Valor de INSS Embarcador','Ship.INSS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','82','GWM_VLIRR2','N',12,2,'Qtd IRRF','Qtd IRRF','Qtd IRRF','Valor de IRRF','Valor de IRRF','IRRF Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','83','GWM_VLSES2','N',12,2,'Qtd SEST','Qtd SEST','Qtd SEST','Valor de SEST/SENAT','Valor de SEST/SENAT','SEST/SENAT Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','84','GWM_VLISS2','N',12,2,'Qtd ISS','Qtd ISS','Qtd ISS','Valor de ISS','Valor de ISS','ISS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','85','GWM_VLICM2','N',12,2,'Qtd ICMS','Qtd ICMS','Qtd ICMS','Valor de ICMS','Valor de ICMS','ICMS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','86','GWM_VLPIS2','N',12,2,'Qtd PIS','Qtd PIS','Qtd PIS','Valor de PIS','Valor de PIS','PIS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','87','GWM_VLCOF2','N',12,2,'Qtd COFINS','Qtd COFINS','Qtd COFINS','Valor de COFINS','Valor de COFINS','COFINS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','88','GWM_VLFRE2','N',12,2,'Qtd Frete','Qtd Frete','Qtd Frete','Valor de Frete','Valor de Flete','Freight Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )

aAdd( aSX3, {'GWM','89','GWM_VLINA3','N',12,2,'Vol INSS Aut','Vol INSS Aut','Vol INSS Aut','Valor de INSS Autonomo','Valor de INSS Autonomo','INSS Freelancer Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','90','GWM_VLINE3','N',12,2,'Vol INSS Emb','Vol INSS Emb','Vol INSS Emb','Valor de INSS Embarcador','Valor de INSS Embarcador','Ship.INSS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','91','GWM_VLIRR3','N',12,2,'Vol IRRF','Vol IRRF','Vol IRRF','Valor de IRRF','Valor de IRRF','IRRF Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','92','GWM_VLSES3','N',12,2,'Vol SEST','Vol SEST','Vol SEST','Valor de SEST/SENAT','Valor de SEST/SENAT','SEST/SENAT Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','93','GWM_VLISS3','N',12,2,'Vol ISS','Vol ISS','Vol ISS','Valor de ISS','Valor de ISS','ISS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','94','GWM_VLICM3','N',12,2,'Vol ICMS','Vol ICMS','Vol ICMS','Valor de ICMS','Valor de ICMS','ICMS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','95','GWM_VLPIS3','N',12,2,'Vol PIS','Vol PIS','Vol PIS','Valor de PIS','Valor de PIS','PIS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','96','GWM_VLCOF3','N',12,2,'Vol COFINS','Vol COFINS','Vol COFINS','Valor de COFINS','Valor de COFINS','COFINS Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )
aAdd( aSX3, {'GWM','97','GWM_VLFRE3','N',12,2,'Vol Frete','Vol Frete','Vol Frete','Valor de Frete','Valor de Flete','Freight Value','@E 999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )

aAdd( aSX3, {'GWM','98','GWM_PCRAT','N',9,5,'% Rateio','% Prorrateo','% Apport.','Percentual de Rateio','Porcentaje de Prorrateo','Apportionment Perc.','@E 999.99999','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',1,	Chr(158) + Chr(192),'','','','S','A','R','','','','','','','','','','','S'} )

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

		RecLock( "SX3", .T. )
		For nJ := 1 To Len( aSX3[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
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
						
			cTexto += "Alterado o campo " + aSX3[nI][nPosCpo] + CRLF
			cTexto += "   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + " de [" + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF
			cTexto += "            para [" + AllToChar( aSX3[nI][nJ] )          + "]" + CRLF + CRLF

			RecLock( "SX3", .F. )
				FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
				dbCommit()
			MsUnLock()
			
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
ฑฑบ Programa ณ FSAtuSX7 บ Autor ณ TOTVS Protheus     บ Data ณ  04/07/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX7 - Gatilhos      ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX7   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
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
// Campo GW3_BASIMP
//
aAdd( aSX7, {'GW3_BASIMP','001','GFEA065VIM()','GW3_VLIMP','P','','',0,'','S',''} )
aAdd( aSX7, {'GW3_BASIMP','002','GFEA065IMP()','GW3_IMPRET','P','','',0,'','S',''} )
//
// Campo GW3_CDCONS
//
aAdd( aSX7, {'GW3_CDCONS','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GW3_CDCONS,"GU3_NMEMIT")','GW3_NMCONS','P','N','',0,'','S',''} )
//
// Campo GW3_CDDEST
//
aAdd( aSX7, {'GW3_CDDEST','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GW3_CDDEST,"GU3_NMEMIT")','GW3_NMDEST','P','N','',0,'','S',''} )
//
// Campo GW3_CDESP
//
aAdd( aSX7, {'GW3_CDESP','001','GFEA65GTRB()','GW3_TRBIMP','P','N','',0,'','S',''} )
//
// Campo GW3_CDREM
//
aAdd( aSX7, {'GW3_CDREM','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GW3_CDREM,"GU3_NMEMIT")','GW3_NMREM','P','N','',0,'','S',''} )
//
// Campo GW3_EMISDF
//
aAdd( aSX7, {'GW3_EMISDF','001','POSICIONE("GU3",1,XFILIAL("GU3")+M->GW3_EMISDF,"GU3_NMEMIT")','GW3_NMEMIS','P','N','',0,'','S',''} )
//
// Campo GW3_PCIMP
//
aAdd( aSX7, {'GW3_PCIMP','001','GFEA065VIM()','GW3_VLIMP','P','','',0,'','S',''} )
//
// Campo GW3_PCRET
//
aAdd( aSX7, {'GW3_PCRET','001','GFEA065IMP()','GW3_BASIMP','P','','',0,'','S',''} )
//
// Campo GW3_TRBIMP
//
aAdd( aSX7, {'GW3_TRBIMP','001','GFEA065ISE()','GW3_PCIMP','P','','',0,'','S',''} )
aAdd( aSX7, {'GW3_TRBIMP','002','GFEA065VIM()','GW3_VLIMP','P','','',0,'','S',''} )
aAdd( aSX7, {'GW3_TRBIMP','003','GFEA065PRE()','GW3_PCRET','P','','',0,'','S',''} )
aAdd( aSX7, {'GW3_TRBIMP','004','GFEA065IMP()','GW3_IMPRET','P','','',0,'','S',''} )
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
		For nJ := 1 To Len( aSX7[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX7[nI][nJ] )
			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

	EndIf
	oProcess:IncRegua2( "Atualizando Arquivos (SX7)..." )

Next nI

cTexto += CRLF + "Final da Atualizacao" + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSXA บ Autor ณ TOTVS Protheus     บ Data ณ  04/07/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SXA - Pastas        ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSXA   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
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
// Tabela GW3
//
aAdd( aSXA, {'GW3','1','Principal','Principal','Main','S'} )
aAdd( aSXA, {'GW3','2','Auditoria','Auditoria','Audit','S'} )
aAdd( aSXA, {'GW3','3','Cobran็a','Cobro','Collection','S'} )
aAdd( aSXA, {'GW3','4','Outros','Outros','Outros','S'} )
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
ฑฑบ Programa ณ FSAtuSIX บ Autor ณ TOTVS Protheus     บ Data ณ  23/06/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SIX - Indices       ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSIX   - Gerado por EXPORDIC / Upd. V.4.10.6 EFS       ณฑฑ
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

//
// Tabela GW7
//
aAdd( aSIX, {'GW7','1','GW7_FILIAL+GW7_EMIFAT+GW7_SERFAT+GW7_NRFAT+DTOS(GW7_DTEMIS)+GW7_SEQ','Emissor + Serie + Nr Fatura + Dt Emissao + Sequ๊ncia','Emisor + Serie + Num Factura + Fch.Emisi๓n + Secuencia','Issuer + Series + Invoice No. + Issue Date + Sequence','S','','','S'} )
aAdd( aSIX, {'GW7','2','GW7_FILIAL+GW7_EMIFAT+GW7_SERFAT+GW7_NRFAT+DTOS(GW7_DTEMIS)+GW7_CTACTB+GW7_CCUSTO+GW7_LANCTO+GW7_TRANS+GW7_UNINEG','Emissor + Serie + Nr Fatura + Dt Emissao + Cta Contแbil + Centro Custo','Emisor + Serie + Num Factura + Fch.Emisi๓n + Cta Contable + Centro Cos','Issuer + Series + Invoice No. + Issue Date + Ledger Acct. + Cost Cente','S','','','S'} )
//
// Tabela GW8
//
aAdd( aSIX, {'GW8','1','GW8_FILIAL+GW8_CDTPDC+GW8_EMISDC+GW8_SERDC+GW8_NRDC+GW8_ITEM','Tipo Docto + Emissor + Serie + Numero Docto + Item','Tipo Docto + Emisor + Serie + Numero Docto + Item','Doc. Type + Issuer + Series + Doc Nmb + Item','S','','PK','S'} )
aAdd( aSIX, {'GW8','2','GW8_FILIAL+GW8_CDTPDC+GW8_EMISDC+GW8_SERDC+GW8_NRDC+GW8_SEQ','Tipo Docto + Emissor + Serie + Numero Docto + Sequencia','Tipo Docto + Emisor + Serie + Numero Docto + Secuencia','Doc. Type + Issuer + Series + Doc Nmb + Sequence','S','','SEQUENCIA','S'} )
//
// Tabela GW9
//
aAdd( aSIX, {'GW9','1','GW9_FILIAL+GW9_NRCONT+GW9_SEQ','Nr Contrato + Sequencia','Nr Contrato + Secuencia','Contract No. + Sequence','S','','','S'} )
aAdd( aSIX, {'GW9','2','GW9_FILIAL+GW9_NRCONT+GW9_CTACTB+GW9_CCUSTO+GW9_LANCTO+GW9_TRANS+GW9_UNINEG','Nr Contrato + Cta Contแbil + Centro Custo + Lancto + Tp Trans','Nr Contrato + Cta Contable + Centro Costo + Asiento + Tp Trans','Contract No. + Ledger Acct. + Cost Center + Entry +','S','','','S'} )
//
// Tabela GWA
//
aAdd( aSIX, {'GWA','1','GWA_FILIAL+GWA_TPDOC+GWA_CDESP+GWA_CDEMIT+GWA_SERIE+GWA_NRDOC+DTOS(GWA_DTEMIS)+GWA_CDTRAN+GWA_SEQ','Tipo Docto + Especie DF + Emissor + Serie + Nr. Docto + Data Emissao +','Tipo Docto + Especie DF + Emisor + Serie + Nr. Docto + Fecha Emis. + T','Doc. Type + Specie DF + Issuer + Series + Doc Number + Issue Date + Tr','S','','','S'} )
aAdd( aSIX, {'GWA','2','GWA_FILIAL+GWA_TPDOC+GWA_CDESP+GWA_CDEMIT+GWA_SERIE+GWA_NRDOC+DTOS(GWA_DTEMIS)+GWA_CDTRAN+GWA_CTACRE+GWA_CTADEB+GWA_SITCTB','Tipo Docto + Especie DF + Emissor + Serie + Nr. Docto + Data Emissao +','Tipo Docto + Especie DF + Emisor + Serie + Nr. Docto + Fecha Emis. + T','Doc. Type + Specie DF + Issuer + Series + Doc Number + Issue Date + Tr','S','','','S'} )
aAdd( aSIX, {'GWA','3','GWA_FILIAL+GWA_TPDOC+GWA_NRDOC','Tipo Docto + Nr. Docto','Tipo Docto + Nr. Docto','Doc. Type + Doc Number','S','','','S'} )
aAdd( aSIX, {'GWA','4','GWA_FILIAL+GWA_CODLOT+DTOS(GWA_DTMOV)','Cod Lot + Data Movto.','Cod Lot + Fecha Movto.','Lot Code + Date Movto.','S','','CODLOTE','S'} )
aAdd( aSIX, {'GWA','5','GWA_FILIAL+DTOS(GWA_DTMOV)','Data Movto.','Fecha Movto.','Date Movto.','S','','DTMOVTO','S'} )
aAdd( aSIX, {'GWA','6','GWA_FILIAL+GWA_TPDOC+GWA_CDESP+GWA_CDEMIT+GWA_SERIE+GWA_NRDOC+DTOS(GWA_DTEMIS)+GWA_CDTRAN+GWA_CTACRE+GWA_CCCRE+GWA_CTADEB+GWA_CCDEB+GWA_SITCTB+GWA_UNINEG','Tipo Docto + Especie DF + Emissor + Serie + Nr. Docto + Data Emissao +','Tipo Docto + Especie DF + Emisor + Serie + Nr. Docto + Fecha Emis. + T','Doc. Type + Specie DF + Issuer + Series + Doc Number + Issue Date + Tr','S','','','S'} )
//
// Tabela GWK
//
aAdd( aSIX, {'GWK','1','GWK_FILIAL+GWK_NRPF+GWK_SEQ','Pr้-fatura + Sequ๊ncia','Factur.Previ + Secuencia','Pre Invoice + Sequence','S','','','S'} )
aAdd( aSIX, {'GWK','2','GWK_FILIAL+GWK_NRPF+GWK_CTACTB+GWK_CCUSTO+GWK_LANCTO+GWK_TRANS+GWK_UNINEG','Pr้-fatura + Cta Contแbil + Centro Custo + Lancto + Tp Trans','Factur.Previ + Cta Contable + Centro Costo + Asiento + Tp Trans','Pre Invoice + Ledger Acct. + Cost Center + Entry + Tp.Trans.','S','','','S'} )
//
// Tabela GWM
//
aAdd( aSIX, {'GWM','1','GWM_FILIAL+GWM_TPDOC+GWM_CDESP+GWM_CDTRP+GWM_SERDOC+GWM_NRDOC+GWM_DTEMIS+GWM_CDTPDC+GWM_EMISDC+GWM_SERDC+GWM_NRDC+GWM_SEQGW8','Tipo Docto + Especie DF + Transp. + Serie Docto + Nr Docto + Data Emis','Tipo Docto + Especie DF + Transp. + Serie Docto + Nr Docto + Fecha Emi','Doc. Type + Specie DF + Carrier + Doc. Series + Doc Nmb + Issue Date +','S','','','S'} )
aAdd( aSIX, {'GWM','2','GWM_FILIAL+GWM_CDTPDC+GWM_EMISDC+GWM_SERDC+GWM_NRDC','Tipo DC + Emissor DC + Serie DC + Nr DC','Tipo DC + Emisor DC + Serie DC + Nr DC','LD Type + Issuer DC + C.D.Series + DC Nm','S','','','S'} )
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
ฑฑบ Programa ณ FSAtuHlp บ Autor ณ TOTVS Protheus     บ Data ณ  23/06/2012 บฑฑ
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
// Helps Tabela GW7
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW7_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW7_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Emissor da Fatura' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW7_EMIFAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW7_EMIFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Serie da fatura.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW7_SERFAT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW7_SERFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Numero da fatura.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW7_NRFAT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW7_NRFAT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de emissใo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW7_DTEMIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW7_DTEMIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sequ๊ncia' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW7_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW7_SEQ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a conta contแbil' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW7_CTACTB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW7_CTACTB" + CRLF

//
// Helps Tabela GW8
//
aHlpPor := {}
aAdd( aHlpPor, 'C๓digo que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuแria do sistema.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW8_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o tipo do documento de cargas' )
aAdd( aHlpPor, 'do item' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW8_CDTPDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_CDTPDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do emitente emissor do documento' )
aAdd( aHlpPor, 'de carga do item' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW8_EMISDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_EMISDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'S้rie do documento de carga do item' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW8_SERDC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_SERDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero do documento de carga do item' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW8_NRDC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_NRDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero sequencial que numera o item no' )
aAdd( aHlpPor, 'documento de carga' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW8_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_SEQ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o c๓digo ou a nomenclatura que' )
aAdd( aHlpPor, 'identifica o item do documento de carga' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW8_ITEM  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_ITEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a descri็ao do item do' )
aAdd( aHlpPor, 'documento de carga' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW8_DSITEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_DSITEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o c๓digo da classifica็ao de' )
aAdd( aHlpPor, 'frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW8_CDCLFR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_CDCLFR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ao da classifica็ao de frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW8_DSCLFR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_DSCLFR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar a quantidade do item' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW8_QTDE  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_QTDE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do item para cแlculo de ad' )
aAdd( aHlpPor, 'valorem, quando houver' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW8_VALOR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_VALOR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o volume total ocupado pelos' )
aAdd( aHlpPor, 'itens em metros c๚bicos' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW8_VOLUME", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_VOLUME" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o peso real do item da carga' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW8_PESOR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_PESOR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o peso cubado do item da carga' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW8_PESOC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_PESOC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Dado agrupador para contabiliza็ใo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW8_INFO1 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_INFO1" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Dado agrupador para contabiliza็ใo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW8_INFO2 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_INFO2" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Dado agrupador para contabiliza็ใo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW8_INFO3 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_INFO3" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Dado agrupador para contabiliza็ใo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW8_INFO4 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_INFO4" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Dado agrupador para contabiliza็ใo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW8_INFO5 ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_INFO5" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o item deve fazer parte do' )
aAdd( aHlpPor, 'rateio contแbil do valor de frete' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW8_RATEIO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_RATEIO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar o c๓digo do tipo de item quando' )
aAdd( aHlpPor, 'houver tributa็ใo especํfica de ICMS' )
aAdd( aHlpPor, 'para o frete do item' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW8_TPITEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_TPITEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo do Tipo do Item.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW8_DSTPIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_DSTPIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o frete do item ้ tributado' )
aAdd( aHlpPor, 'de PIS' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW8_TRIBP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_TRIBP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informar se o frete do item ้ tributado' )
aAdd( aHlpPor, 'de COFINS' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW8_TRIBC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW8_TRIBC" + CRLF

//
// Helps Tabela GW9
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial do sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW9_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW9_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero do contrato' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW9_NRCONT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW9_NRCONT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sequ๊ncia' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGW9_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GW9_SEQ" + CRLF

//
// Helps Tabela GWA
//
aHlpPor := {}
aAdd( aHlpPor, 'C๓digo que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuแria do sistema.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWA_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do documento associado ao movimento' )
aAdd( aHlpPor, 'contแbil.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWA_TPDOC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_TPDOC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Especie do documento de frete, quando' )
aAdd( aHlpPor, 'movimento contแbil for relacionado a' )
aAdd( aHlpPor, 'este tipo de documento.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWA_CDESP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_CDESP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do emissor do documento associado' )
aAdd( aHlpPor, 'ao movimento contแbil.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWA_CDEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_CDEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do emissor do documento.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWA_NMEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_NMEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'S้rie do documento associado ao' )
aAdd( aHlpPor, 'movimento contแbil.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWA_SERIE ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_SERIE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero do documento associado ao' )
aAdd( aHlpPor, 'movimento contแbil.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWA_NRDOC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_NRDOC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de emissใo do documento associado' )
aAdd( aHlpPor, 'ao movimento contแbil.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWA_DTEMIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_DTEMIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Identificador da transa็ใo เ qual se' )
aAdd( aHlpPor, 'relaciona o movimento contแbil.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWA_CDTRAN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_CDTRAN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Seqü๊ncia do movimento contแbil.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWA_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_SEQ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o movimento ้ relativo เ' )
aAdd( aHlpPor, 'provisใo ou realiza็ใo do frete.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWA_TPMOV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_TPMOV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de refer๊ncia do movimento' )
aAdd( aHlpPor, 'contแbil.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWA_DTMOV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_DTMOV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contแbil de cr้dito do valor do' )
aAdd( aHlpPor, 'movimento.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWA_CTACRE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_CTACRE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo da conta contแbil.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWA_DSCTCR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_DSCTCR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contแbil de d้bito do valor do' )
aAdd( aHlpPor, 'movimento.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWA_CTADEB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_CTADEB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo da conta contแbil.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWA_DSCTDB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_DSCTDB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do movimento contแbil.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWA_VLMOV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_VLMOV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo breve do movimento contแbil,' )
aAdd( aHlpPor, 'sua finalidade, sua origem, etc.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWA_DSHIST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_DSHIST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Indica se o movimento contแbil foi' )
aAdd( aHlpPor, 'listado no demonstrativo contแbil.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWA_DEMONS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_DEMONS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Situa็ใo de Integra็ใo do Movimento' )
aAdd( aHlpPor, 'Contแbil.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWA_SITCTB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_SITCTB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Apresenta o c๓digo do Lote de' )
aAdd( aHlpPor, 'Integra็ใo.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWA_CODLOT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWA_CODLOT" + CRLF

//
// Helps Tabela GWK
//
aHlpPor := {}
aAdd( aHlpPor, 'Filial do Sistema' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWK_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWK_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero da pr้-fatura.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWK_NRPF  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWK_NRPF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Sequ๊ncia' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWK_SEQ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWK_SEQ" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta Contแbil' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWK_CTACTB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWK_CTACTB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Valor do Movimento' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWK_VLMOV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWK_VLMOV" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o tipo do lan็amento' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWK_LANCTO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWK_LANCTO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe o tipo da transa็ใo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWK_TRANS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWK_TRANS" + CRLF

//
// Helps Tabela GWM
//
aHlpPor := {}
aAdd( aHlpPor, 'C๓digo que identifica a filial da' )
aAdd( aHlpPor, 'empresa usuแria do sistema.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_FILIAL" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do documento de frete associado ao' )
aAdd( aHlpPor, 'rateio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_TPDOC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_TPDOC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo da especie do documento de frete' )
aAdd( aHlpPor, 'relacionado ao movimento de rateio' )
aAdd( aHlpPor, 'contแbil.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_CDESP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_CDESP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do transportador emissor do' )
aAdd( aHlpPor, 'documento de frete associado ao rateio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_CDTRP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_CDTRP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do transportador.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_DSTRP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_DSTRP" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'S้rie do documento de frete ao qual estแ' )
aAdd( aHlpPor, 'associado o rateio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_SERDOC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_SERDOC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero do documento de frete associado' )
aAdd( aHlpPor, 'ao rateio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_NRDOC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_NRDOC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Data de emissใo do documento de frete' )
aAdd( aHlpPor, 'associado ao rateio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_DTEMIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_DTEMIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Tipo do documento de carga' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_CDTPDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_CDTPDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo do tipo de documento de carga.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_DSTPDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_DSTPDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do emissor do documento de carga.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_EMISDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_EMISDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Nome do emissor do documento de carga.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_NMEMIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_NMEMIT" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'S้rie do documento de carga ao qual estแ' )
aAdd( aHlpPor, 'associado o rateio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_SERDC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_SERDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'N๚mero do documento de carga associado' )
aAdd( aHlpPor, 'ao rateio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_NRDC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_NRDC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe a Unidade de Neg๓cio do Item.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_UNINEG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_UNINEG" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Campo com a concatena็ใo dos campos' )
aAdd( aHlpPor, 'Grupo 1 a Grupo 7.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_GRPCTB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_GRPCTB" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe um identificador (c๓digo, chave,' )
aAdd( aHlpPor, 'n๚mero) que esteja relacionado ao grupo' )
aAdd( aHlpPor, 'contแbil. Este grupo ้ do tipo informado' )
aAdd( aHlpPor, 'no parโmetro MV_TPGRP1.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_GRP1  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_GRP1" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe um identificador (c๓digo, chave,' )
aAdd( aHlpPor, 'n๚mero) que esteja relacionado ao grupo' )
aAdd( aHlpPor, 'contแbil. Este grupo ้ do tipo informado' )
aAdd( aHlpPor, 'no parโmetro MV_TPGRP2.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_GRP2  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_GRP2" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe um identificador (c๓digo, chave,' )
aAdd( aHlpPor, 'n๚mero) que esteja relacionado ao grupo' )
aAdd( aHlpPor, 'contแbil. Este grupo ้ do tipo informado' )
aAdd( aHlpPor, 'no parโmetro MV_TPGRP3.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_GRP3  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_GRP3" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe um identificador (c๓digo, chave,' )
aAdd( aHlpPor, 'n๚mero) que esteja relacionado ao grupo' )
aAdd( aHlpPor, 'contแbil. Este grupo ้ do tipo informado' )
aAdd( aHlpPor, 'no parโmetro MV_TPGRP4.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_GRP4  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_GRP4" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe um identificador (c๓digo, chave,' )
aAdd( aHlpPor, 'n๚mero) que esteja relacionado ao grupo' )
aAdd( aHlpPor, 'contแbil. Este grupo ้ do tipo informado' )
aAdd( aHlpPor, 'no parโmetro MV_TPGRP5.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_GRP5  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_GRP5" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe um identificador (c๓digo, chave,' )
aAdd( aHlpPor, 'n๚mero) que esteja relacionado ao grupo' )
aAdd( aHlpPor, 'contแbil. Este grupo ้ do tipo informado' )
aAdd( aHlpPor, 'no parโmetro MV_TPGRP6.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_GRP6  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_GRP6" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Informe um identificador (c๓digo, chave,' )
aAdd( aHlpPor, 'n๚mero) que esteja relacionado ao grupo' )
aAdd( aHlpPor, 'contแbil. Este grupo ้ do tipo informado' )
aAdd( aHlpPor, 'no parโmetro MV_TPGRP7.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_GRP7  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_GRP7" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contแbil para lan็amento do valor' )
aAdd( aHlpPor, 'de INSS Aut๔nomo a recolher.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_CTINAU", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_CTINAU" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo da conta contแbil.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_DSCTIA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_DSCTIA" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contแbil para lan็amento do valor' )
aAdd( aHlpPor, 'de INSS empresa a recolher.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_CTINEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_CTINEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo da conta contแbil.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_DSCTIE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_DSCTIE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contแbil para lan็amento do valor' )
aAdd( aHlpPor, 'de IRRF a recolher.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_CTIRRF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_CTIRRF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo da conta contแbil.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_DSCTIR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_DSCTIR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contแbil para lan็amento do valor' )
aAdd( aHlpPor, 'de SEST/SENAT a recolher.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_CTSEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_CTSEST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo da conta contแbil.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_DSCTSE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_DSCTSE" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contแbil para lan็amento do valor' )
aAdd( aHlpPor, 'de ISS a recolher.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_CTISS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_CTISS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo da conta contแbil.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_DSCTIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_DSCTIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contแbil para lan็amento do valor' )
aAdd( aHlpPor, 'de ICMS a recolher.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_CTICMS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_CTICMS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo da conta contแbil.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_DSCTIC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_DSCTIC" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contแbil para lan็amento do valor' )
aAdd( aHlpPor, 'de PIS a recolher.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_CTPIS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_CTPIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo da conta contแbil.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_DSCTPI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_DSCTPI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contแbil para lan็amento do valor' )
aAdd( aHlpPor, 'de COFINS a recolher.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_CTCOFI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_CTCOFI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo da conta contแbil.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_DSCTCO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_DSCTCO" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Conta contแbil para lan็amento do valor' )
aAdd( aHlpPor, 'de frete a pagar.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_CTFRET", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_CTFRET" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo da conta contแbil.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_DSCTFR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_DSCTFR" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Parcela do valor de INSS Aut๔nomo' )
aAdd( aHlpPor, 'correspondente ao rateio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_VLINAU", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_VLINAU" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Parcela do valor de INSS Empresa' )
aAdd( aHlpPor, 'correspondente ao rateio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_VLINEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_VLINEM" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Parcela do valor de IRRF correspondente' )
aAdd( aHlpPor, 'ao rateio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_VLIRRF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_VLIRRF" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Parcela do valor de SEST/SENAT' )
aAdd( aHlpPor, 'correspondente ao rateio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_VLSEST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_VLSEST" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Parcela do valor de ISS correspondente' )
aAdd( aHlpPor, 'ao rateio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_VLISS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_VLISS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Parcela do valor de ICMS correspondente' )
aAdd( aHlpPor, 'ao rateio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_VLICMS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_VLICMS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Parcela do valor de COFINS' )
aAdd( aHlpPor, 'correspondente ao rateio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_VLPIS ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_VLPIS" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Parcela do valor de COFINS' )
aAdd( aHlpPor, 'correspondente ao rateio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_VLCOFI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_VLCOFI" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Parcela do valor de frete correspondente' )
aAdd( aHlpPor, 'ao rateio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_VLFRET", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_VLFRET" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Percentual de rateio.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PGWM_PCRAT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "GWM_PCRAT" + CRLF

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
ฑฑบ Programa ณ MyOpenSM0บ Autor ณ TOTVS Protheus     บ Data ณ  23/06/2012 บฑฑ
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
