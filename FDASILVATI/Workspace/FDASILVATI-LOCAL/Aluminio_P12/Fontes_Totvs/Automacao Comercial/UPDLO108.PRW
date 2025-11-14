#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDLO104.CH"

#DEFINE X3_USADO_EMUSO 		"€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO 	"€€€€€€€€€€€€€€€"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ UPDLO108 บ Autor ณ TOTVS Protheus     บ Data ณ  07/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ UPDLO108   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function UPDLO108()

Local   aSay      := {}
Local   aButton   := {}
Local   aMarcadas := {}
Local   cTitulo   := STR0001 //"ATUALIZAวรO DE DICIONมRIOS E TABELAS"
Local   cDesc1    := STR0002 //"Esta rotina tem como fun็ใo fazer  a atualiza็ใo  dos dicionแrios do Sistema ( SX?/SIX )"
Local   cDesc2    := STR0003 // "para a nova funcionalidade do SIGALOJA/SIGAFRT: Garantia Estendida."
Local   cDesc3    := STR0004 //"Este processo deve ser executado em modo EXCLUSIVO, ou seja nใo podem haver outros"
Local   cDesc4    := STR0005 //"usuแrios  ou  jobs utilizando  o sistema.  ษ extremamente recomendav้l  que  se  fa็a um"
Local   cDesc5    := STR0006 //"BACKUP  dos DICIONมRIOS  e da  BASE DE DADOS antes desta atualiza็ใo. "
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
		If  MsgNoYes( STR0007, cTitulo ) //"Confirma a atualiza็ใo dos dicionแrios ?"
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, STR0008, STR0009, .F. ) //"Atualizando"###"Aguarde, atualizando ..."
			oProcess:Activate()

			If lOk
				Final( STR0010 ) //"Atualiza็ใo Concluํda."
			Else
				Final( STR0011 ) //"Atualiza็ใo nใo Realizada."
			EndIf

		Else
			MsgStop( STR0011, "UPDLO108" ) //"Atualiza็ใo nใo Realizada."

		EndIf

	Else
		MsgStop( STR0011, "UPDLO108" ) //"Atualiza็ใo nใo Realizada."

	EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ TOTVS Protheus     บ Data ณ  07/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da grava็ใo dos arquivos           ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSTProc    - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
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
				MsgStop( STR0013 + aRecnoSM0[nI][2] + STR0014 ) //"Atualiza็ใo da empresa "###" nใo efetuada."
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL,,,'FRT' )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += STR0015 + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF //"Empresa : "

			oProcess:SetRegua1( 8 )


			aSXA := {}

			aAdd( aSXA, { ;
				'SB1'																	, ; //XA_ALIAS
				'8'																		, ; //XA_ORDEM      // tem que ser o ultimo + 1
				STR0166																, ; //XA_DESCRIC
				STR0166																, ; //XA_DESCSPA
				STR0166																, ; //XA_DESCENG
				'S'																		,; //XA_PROPRI
				'8'} )  //cOrdem anterior



			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SXA         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0026 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionแrio de pastas - "
			FSAtuSXA( @cTexto, @aSXA )


			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX2         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0016 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionแrio de arquivos - "
			FSAtuSX2( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX3         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			FSAtuSX3( @cTexto, aSXA )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SIX         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0017 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionแrio de ํndices - "
			FSAtuSIX( @cTexto )

			oProcess:IncRegua1( STR0018 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionแrio de dados - "
			oProcess:IncRegua2( STR0019 ) //"Atualizando campos/ํndices"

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
					MsgStop( STR0020 + aArqUpd[nX] + STR0021, STR0022 ) //"Ocorreu um erro desconhecido durante a atualiza็ใo da tabela : "###". Verifique a integridade do dicionแrio e da tabela."###"ATENวรO"
					cTexto += STR0023 + aArqUpd[nX] + CRLF //"Ocorreu um erro desconhecido durante a atualiza็ใo da estrutura da tabela : "
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX6         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0024 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionแrio de parโmetros - "
			FSAtuSX6( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX7         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0025 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionแrio de gatilhos - "
			FSAtuSX7( @cTexto )


			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SXB         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0027 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionแrio de consultas padrใo - "
			FSAtuSXB( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX5         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0028 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionแrio de tabelas sistema - "
			FSAtuSX5( @cTexto )


			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza os helps                 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0029 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Helps de Campo - "
			FSAtuHlp( @cTexto )

			RpcClearEnv()

		Next nI

		If MyOpenSm0(.T.)

			cAux += Replicate( "-", 128 ) + CRLF
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += STR0030 + CRLF //"LOG DA ATUALIZACAO DOS DICIONมRIOS"
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF
			cAux += STR0031 + CRLF //" Dados Ambiente"
			cAux += " --------------------"  + CRLF
			cAux += STR0032 + cEmpAnt + "/" + cFilAnt  + CRLF //" Empresa / Filial...: "
			cAux += STR0033 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF //" Nome Empresa.......: "
			cAux += STR0034 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF //" Nome Filial........: "
			cAux += STR0035 + DtoC( Date() )  + " / " + Time()  + CRLF //" Data / Hora Inicio.: "
			cAux += STR0036 + GetEnvServer()  + CRLF //" Environment........: "
			cAux += STR0037 + GetSrvProfString( "StartPath", "" )  + CRLF //" StartPath..........: "
			cAux += STR0038 + GetSrvProfString( "RootPath" , "" )  + CRLF //" RootPath...........: "
			cAux += STR0039 + GetVersao(.T.)  + CRLF //" Versao.............: "
			cAux += STR0040 + __cUserId + " " +  cUserName + CRLF //" Usuario TOTVS .....: "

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
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX2 บ Autor ณ TOTVS Protheus     บ Data ณ  07/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX2 - Arquivos      ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX2   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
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


cTexto  += STR0043 + " SX2" + chr(13)+chr(10) + CRLF //"Inicio da Atualizacao"

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"  , "X2_NOMESPA", "X2_NOMEENG", ;
             "X2_DELET"  , "X2_MODO"   , "X2_TTS"    , "X2_ROTINA", "X2_PYME"   , "X2_UNICO"  , ;
             "X2_MODULO" }

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela MBF
//
aAdd( aSX2, { ;
	'MBF'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MBF'+cEmpr																, ; //X2_ARQUIVO
	STR0044																	, ; //X2_NOME   //'Garantia por Faixa de Pre็o'
	STR0044																	, ; //X2_NOMESPA   //'Garantia por Faixa de Preco'
	STR0044																	, ; //X2_NOMEENG   //'Garantia por Faixa de Preco'
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'MBF_FILIAL + MBF_PRDGAR + MBF_PRODPR + MBF_GRUPO'						, ; //X2_UNICO
	0																		} ) //X2_MODULO

//
// Tabela MBJ
//
aAdd( aSX2, { ;
	'MBJ'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MBJ'+cEmpr																, ; //X2_ARQUIVO
	STR0202																	, ; //X2_NOME
	STR0202																	, ; //X2_NOMESPA
	STR0202																	, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'MBJ_FILIAL+MBJ_DOC+MBJ_ITEM+MBJ_PROD+DTOS(MBJ_DATA)'					, ; //X2_UNICO
	0																		} ) //X2_MODULO

//
// Tabela MBL
//
aAdd( aSX2, { ;
	'MBL'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MBL'+cEmpr																, ; //X2_ARQUIVO
	STR0045																	, ; //X2_NOME "Itens Garantia por Faixa"
	STR0045																	, ; //X2_NOMESPA "Itens Garantia por Faixa"
	STR0045																	, ; //X2_NOMEENG "Itens Garantia por Faixa" 
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'MBL_FILIAL+MBL_NUM+MBL_ITEM+MBL_CODIGO'									, ; //X2_UNICO
	0																		} ) //X2_MODULO

//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( "SX2" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	oProcess:IncRegua2( STR0046 ) //"Atualizando Arquivos (SX2)..."

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + "/"
			cTexto += STR0047 + aSX2[nI][1] + CRLF //"Foi incluํda a tabela "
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
	
	// Alteramos o nome da Tabela MBM, pois antes ela era usada para a primeira Integracao Protheus x SIAC
	If Upper( AllTrim(SX2->X2_NOME) ) == "ITENS DO ORCAMENTO (LOG SIAC)"
		RecLock( "SX2", .F. )
		Replace SX2->X2_NOME with aSX2[nI][4]
		Replace SX2->X2_NOMESPA with aSX2[nI][5]
		Replace SX2->X2_NOMEENG with aSX2[nI][6]		
		MsUnlock()
	EndIf
		

		#IFDEF TOP  		
			If  !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), " ", "" ) == StrTran( Upper( AllTrim( aSX2[nI][12]  ) ), " ", "" ) )
				RecLock( "SX2", .F. )
				SX2->X2_UNICO := aSX2[nI][12]
				MsUnlock()
	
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
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX3 บ Autor ณ TOTVS Protheus     บ Data ณ  07/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX3 - Campos        ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX3   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX3( cTexto, aSXA )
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
Local nPosVld	 := 0 
Local nPosSXA	  := 0 
Local nPosFolder	:= 0
Local cValiddes		:= ""    // Armazena x3_valid do campo LR_DESC
Local cValidVal		:= ""	// Armazena x3_valid do campo LR_VALDESC
                           
DbSelectArea("SX3")            
SX3->( DbSetOrder(1) )
If SX3->( DbSeek("SLR") )
	While SX3->( !Eof() ) .AND. SX3->X3_ARQUIVO == "SLR"
		
		If Upper(AllTrim(SX3->X3_CAMPO)) == "LR_DESC"

			If !Empty(SX3->X3_VALID) .And. !("LjNDesGE" $ SX3->X3_VALID)
				cValiddes := '(!FindFunction("LjNDesGE").OR.LjNDesGE()).AND.' + SX3->X3_VALID
			Else
				cValiddes := '(!FindFunction("LjNDesGE").OR.LjNDesGE()) .AND. Positivo() .AND. Lj7VlItem( 3 )'
	        EndIf
	  	EndIf
	  	      
	   	If Upper(AllTrim(SX3->X3_CAMPO)) == "LR_VALDESC"

		 	If !Empty(SX3->X3_VALID) .AND. !("LjNDesGE" $ SX3->X3_VALID) .And. !("Lj7VlItem( 3 )" $ SX3->X3_VALID)
				cValidVal := '(!FindFunction("LjNDesGE").OR.LjNDesGE()).AND.' + SX3->X3_VALID
			Else
				cValidVal := '(!FindFunction("LjNDesGE").OR.LjNDesGE()).AND. Positivo() .AND. Lj7VlItem( 4 )'
			EndIf
 		EndIf
 		
 		SX3->( DbSkip() )
 		
	EndDo  			
EndIf

cTexto  += STR0051 + " SX3" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", ;
             "X3_TITULO" , "X3_TITSPA" , "X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", ;
             "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  , ;
             "X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" , ;
             "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", ;
             "X3_PICTVAR", "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"  }


//
// Tabela SLR
//             ATUALIZAR SOMENTE O VALID
aAdd( aSX3, { ;
	'SLR'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'LR_PRODUTO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0194																	, ; //X3_TITULO
	STR0194																	, ; //X3_TITSPA
	STR0194																	, ; //X3_TITENG
	STR0059																	, ; //X3_DESCRIC
	STR0059																	, ; //X3_DESCSPA
	STR0059																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'IIF(IsInCallStack("FATA701"),FTVDProd(.T.),Lj7Prod(.T.,,.T.))'			, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(32)						, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SL2'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(135) + Chr(128)														, ; //X3_RESERV
	'S'																		, ; //X3_CHECK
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
	
	//ATUALIZAR SOMENTE O VALID LR_DESC
aAdd( aSX3, { ;
	'SLR'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'LR_DESC'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	7																		, ; //X3_TAMANHO
	4																		, ; //X3_DECIMAL
	STR0247																	, ; //X3_TITULO
	STR0247																	, ; //X3_TITSPA
	STR0247																	, ; //X3_TITENG
	STR0248																	, ; //X3_DESCRIC
	STR0248																	, ; //X3_DESCSPA
	STR0248																	, ; //X3_DESCENG
	'@E 99.99'																, ; //X3_PICTURE
	cValiddes																, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(32)						, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	''																		, ; //X3_RESERV
	'S'																		, ; //X3_CHECK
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

//ATUALIZAR SOMENTE O VALID LR_VALDESC

aAdd( aSX3, { ;
	'SLR'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'LR_VALDESC'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	16																		, ; //X3_TAMANHO
	4																		, ; //X3_DECIMAL
	STR0249																	, ; //X3_TITULO
	STR0249																	, ; //X3_TITSPA
	STR0249																	, ; //X3_TITENG
	STR0250																	, ; //X3_DESCRIC
	STR0250																	, ; //X3_DESCSPA
	STR0250																	, ; //X3_DESCENG
	'@E 999,999,999.99'														, ; //X3_PICTURE
	cValidVal																, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(32)						, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	''																		, ; //X3_RESERV
	'S'																		, ; //X3_CHECK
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SLR'																	, ; //X3_ARQUIVO
	'36'																	, ; //X3_ORDEM
	'LR_NSERIE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0203																	, ; //X3_TITULO
	STR0203																	, ; //X3_TITSPA
	STR0203																	, ; //X3_TITENG
	STR0213																	, ; //X3_DESCRIC
	STR0213																	, ; //X3_DESCSPA
	STR0213																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Lj7Serial() .And. Lj7Vl2Serie()'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'BF1'																	, ; //X3_F3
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME


aAdd( aSX3, { ;
	'SLR'																	, ; //X3_ARQUIVO
	'ZZ'																	, ; //X3_ORDEM
	'LR_QTDEDEV'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	11																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	"Qtd. Devolv."															, ; //X3_TITULO
	"Qtd. Devolv."															, ; //X3_TITSPA
	"Qtd. Devolv."															, ; //X3_TITENG
	"Qtd. Devolvido"  														, ; //X3_DESCRIC
	"Qtd. Devolvido" 														, ; //X3_DESCSPA
	"Qtd. Devolvido" 														, ; //X3_DESCENG
	'@E 99,999,999,999'														, ; //X3_PICTURE
	''      																, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(32)						, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	''																		, ; //X3_RESERV
	'S'																		, ; //X3_CHECK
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
	'S'																		} ) //X3_PYME

//
// Tabela MBF
//
aAdd( aSX3, { ;
	'MBF'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MBF_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWSizeFilial()																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0235																	, ; //X3_TITULO
	STR0235																	, ; //X3_TITSPA
	STR0235																	, ; //X3_TITENG
	STR0236																	, ; //X3_DESCRIC
	STR0236																	, ; //X3_DESCSPA
	STR0236																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_NAOUSADO														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MBF'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MBF_PRDGAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0052																	, ; //X3_TITULO 'Prod. Garan.'
	STR0052																	, ; //X3_TITSPA 'Prod. Garan.'
	STR0052																	, ; //X3_TITENG 'Prod. Garan.'
	STR0053																	, ; //X3_DESCRIC "Produto Garantia"
	STR0053																	, ; //X3_DESCSPA "Produto Garantia"
	STR0053																	, ; //X3_DESCENG "Produto Garantia"
	'@!'																	, ; //X3_PICTURE
	'Lj980VlPro(1)'															, ; //X3_VALID
	X3_USADO_EMUSO					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SB1GEL'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''						, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'Lj980Ed()'																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'030'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MBF'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MBF_DESGAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0054																	, ; //X3_TITULO "Desc Gar"
	STR0054																	, ; //X3_TITSPA "Desc Gar"
	STR0054																	, ; //X3_TITENG "Desc Gar"
	STR0055																	, ; //X3_DESCRIC "Descricao Prod. Garantia"
	STR0055																	, ; //X3_DESCSPA "Descricao Prod. Garantia"
	STR0055																	, ; //X3_DESCENG "Descricao Prod. Garantia"
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	"€€€€€€€€€€€€€€"														, ; //X3_USADO
	'IF(!EMPTY(M->MBF_PRDGAR), Posicione("SB1",  1,  xFilial("SB1") + MBF->MBF_PRDGAR, "B1_DESC"),"")', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	"—€"																	, ; //X3_RESERV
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
	'Posicione("SB1",  1,  xFilial("SB1") + MBF->MBF_PRDGAR, "B1_DESC")'	, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MBF'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MBF_PRODPR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0056																	, ; //X3_TITULO "Produto"
	STR0056																	, ; //X3_TITSPA  "Produto"
	STR0056																	, ; //X3_TITENG "Produto"
	STR0057																	, ; //X3_DESCRIC  "Codigo do Produto"
	STR0057																	, ; //X3_DESCSPA  "Codigo do Produto"
	STR0057																	, ; //X3_DESCENG "Codigo do Produto" 
	'@!'																	, ; //X3_PICTURE
	'Lj980VlPro(2)'															, ; //X3_VALID
	X3_USADO_EMUSO					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SB1NGL'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'R'																		, ; //X3_VISUAL
	'A'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''					, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'Lj980Ed()'																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'030'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MBF'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MBF_DESPRD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0058																	, ; //X3_TITULO "Descr Prod"
	STR0058																	, ; //X3_TITSPA "Descr Prod"
	STR0058																	, ; //X3_TITENG "Descr Prod"
	STR0059																	, ; //X3_DESCRIC  "Descricao do Produto"
	STR0059																	, ; //X3_DESCSPA "Descricao do Produto"
	STR0059																	, ; //X3_DESCENG "Descricao do Produto"
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO					, ; //X3_USADO
	'IF(!EMPTY(M->MBF_PRODPR), Posicione("SB1",  1,  xFilial("SB1") + MBF->MBF_PRODPR, "B1_DESC"),"")', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'Posicione("SB1",  1,  xFilial("SB1") + MBF->MBF_PRODPR, "B1_DESC")'	, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MBF'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MBF_GRUPO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0060																	, ; //X3_TITULO "Grupo Prod"
	STR0060																	, ; //X3_TITSPA "Grupo Prod"
	STR0060																	, ; //X3_TITENG "Grupo Prod"
	STR0061																	, ; //X3_DESCRIC "Grupo do Produto"
	STR0061																	, ; //X3_DESCSPA "Grupo do Produto"
	STR0061																	, ; //X3_DESCENG "Grupo do Produto"
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("SBM",M->MBF_GRUPO) .AND. ExistChav("MBF",M->MBF_PRDGAR+M->MBF_PRODPR + M->MBF_GRUPO)'			, ; //X3_VALID
	X3_USADO_EMUSO					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SBM'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'Lj980Ed()'																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MBF'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MBF_DESGR'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0062																	, ; //X3_TITULO  "Desc Grupo"
	STR0062																	, ; //X3_TITSPA
	STR0062																	, ; //X3_TITENG
	STR0063																	, ; //X3_DESCRIC  "Descricao do Grupo"
	STR0063																	, ; //X3_DESCSPA "Descricao do Grupo"
	STR0063																	, ; //X3_DESCENG "Descricao do Grupo"
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO					, ; //X3_USADO
	'IF(!EMPTY(M->MBF_GRUPO),Posicione("SBM",  1,  xFilial("SBM") + MBF->MBF_GRUPO, "BM_DESC"),"")', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'Posicione("SBM",  1,  xFilial("SBM") + MBF->MBF_GRUPO, "BM_DESC")'		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
aAdd( aSX3, { ;
	'MBF'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'MBF_CODIGO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0064																	, ; //X3_TITULO  "Codigo"
	STR0064																	, ; //X3_TITSPA "Codigo"
	STR0064																	, ; //X3_TITENG "Codigo"
	STR0065																	, ; //X3_DESCRIC  "Codigo da Faixa"
	STR0065																	, ; //X3_DESCSPA  "Codigo da Faixa"
	STR0065																	, ; //X3_DESCENG  "Codigo da Faixa"
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO				, ; //X3_USADO
	'GETSX8NUM("MBF","MBF_CODIGO")'											, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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





//
// Tabela MBJ
//
aAdd( aSX3, { ;
	'MBJ'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MBJ_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWSizeFilial()															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0235																	, ; //X3_TITULO
	STR0235																	, ; //X3_TITSPA
	STR0235																	, ; //X3_TITENG
	STR0236																	, ; //X3_DESCRIC
	STR0236																	, ; //X3_DESCSPA
	STR0236																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_NAOUSADO														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MBJ'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MBJ_PROD'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0194																	, ; //X3_TITULO
	STR0194																	, ; //X3_TITSPA
	STR0194																	, ; //X3_TITENG
	STR0251																	, ; //X3_DESCRIC
	STR0251																	, ; //X3_DESCSPA
	STR0251																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'030'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MBJ'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MBJ_DATA'																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0214																	, ; //X3_TITULO
	STR0214																	, ; //X3_TITSPA
	STR0214																	, ; //X3_TITENG
	STR0215																	, ; //X3_DESCRIC
	STR0215																	, ; //X3_DESCSPA
	STR0215																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO															, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MBJ'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MBJ_DOC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3("E1_NUM")[1]														, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0216																	, ; //X3_TITULO
	STR0216																	, ; //X3_TITSPA
	STR0216																	, ; //X3_TITENG
	STR0217																	, ; //X3_DESCRIC
	STR0217																	, ; //X3_DESCSPA
	STR0217																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'018'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MBJ'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MBJ_SERIE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3("E1_SERIE")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0218																	, ; //X3_TITULO
	STR0218																	, ; //X3_TITSPA
	STR0218																	, ; //X3_TITENG
	STR0140																	, ; //X3_DESCRIC
	STR0140																	, ; //X3_DESCSPA
	STR0140																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO															, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MBJ'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MBJ_TIPO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0219																	, ; //X3_TITULO
	STR0219																	, ; //X3_TITSPA
	STR0219																	, ; //X3_TITENG
	STR0220																	, ; //X3_DESCRIC
	STR0220																	, ; //X3_DESCSPA
	STR0220																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MBJ'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MBJ_VALUNI'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	7																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0221																	, ; //X3_TITULO
	STR0221																	, ; //X3_TITSPA
	STR0221																	, ; //X3_TITENG
	STR0222																	, ; //X3_DESCRIC
	STR0222																	, ; //X3_DESCSPA
	STR0222																	, ; //X3_DESCENG
	'@E 9999.99'															, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO															, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MBJ'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'MBJ_VALTOT'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	7																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0223																	, ; //X3_TITULO
	STR0223																	, ; //X3_TITSPA
	STR0223																	, ; //X3_TITENG
	STR0224																	, ; //X3_DESCRIC
	STR0224																	, ; //X3_DESCSPA
	STR0224																	, ; //X3_DESCENG
	'@E 9999.99'															, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO															, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MBJ'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'MBJ_GARANT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0052																	, ; //X3_TITULO
	STR0052																	, ; //X3_TITSPA
	STR0052																	, ; //X3_TITENG
	STR0053																	, ; //X3_DESCRIC
	STR0053																	, ; //X3_DESCSPA
	STR0053																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO															, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'030'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MBJ'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'MBJ_NUMTIT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3("E1_NUM")[1]														, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0225																	, ; //X3_TITULO
	STR0225																	, ; //X3_TITSPA
	STR0225																	, ; //X3_TITENG
	STR0226																	, ; //X3_DESCRIC
	STR0226																	, ; //X3_DESCSPA
	STR0226																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO															, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'018'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MBJ'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'MBJ_SERTIT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("E1_SERIE")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0227																	, ; //X3_TITULO
	STR0227																	, ; //X3_TITSPA
	STR0227																	, ; //X3_TITENG
	STR0228																	, ; //X3_DESCRIC
	STR0228																	, ; //X3_DESCSPA
	STR0228																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MBJ'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'MBJ_ADMIN'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TAMSX3("AE_COD")[1]														, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0229																	, ; //X3_TITULO
	STR0229																	, ; //X3_TITSPA
	STR0229																	, ; //X3_TITENG
	STR0230																	, ; //X3_DESCRIC
	STR0230																	, ; //X3_DESCSPA
	STR0230																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO															, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MBJ'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'MBJ_NSERIE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("L2_NSERIE")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0231																	, ; //X3_TITULO
	STR0231																	, ; //X3_TITSPA
	STR0231																	, ; //X3_TITENG
	STR0232																	, ; //X3_DESCRIC
	STR0232																	, ; //X3_DESCSPA
	STR0232																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO															, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MBJ'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'MBJ_ITEM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0233																	, ; //X3_TITULO
	STR0233																	, ; //X3_TITSPA
	STR0233																	, ; //X3_TITENG
	STR0234																	, ; //X3_DESCRIC
	STR0234																	, ; //X3_DESCSPA
	STR0234																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO															, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME
//
// Tabela MBL
//
aAdd( aSX3, { ;
	'MBL'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MBL_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWSizeFilial()															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0235																	, ; //X3_TITULO
	STR0235																	, ; //X3_TITSPA
	STR0235																	, ; //X3_TITENG
	STR0236																	, ; //X3_DESCRIC
	STR0236																	, ; //X3_DESCSPA
	STR0236																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_NAOUSADO														, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MBL'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MBL_CODIGO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0064																	, ; //X3_TITULO 'Codigo'
	STR0064																	, ; //X3_TITSPA   'Codigo'
	STR0064																	, ; //X3_TITENG 'Codigo'
	STR0065																	, ; //X3_DESCRIC 'Codigo da Faixa'
	STR0065																	, ; //X3_DESCSPA 'Codigo da Faixa'
	STR0065																	, ; //X3_DESCENG 'Codigo da Faixa'
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO					, ; //X3_USADO
	"IF(EMPTY(M->MBL_CODIGO), M->MBF_CODIGO, '')"							, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
	'MBL'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MBL_ITEM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0066																	, ; //X3_TITULO "Item"
	STR0066																	, ; //X3_TITSPA "Item"
	STR0066																	, ; //X3_TITENG "Item"
	STR0067																	, ; //X3_DESCRIC  "Item da Faixa"
	STR0067																	, ; //X3_DESCSPA "Item da Faixa"
	STR0067																	, ; //X3_DESCENG "Item da Faixa"
	'99999'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO															, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'MBL'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MBL_VLINI'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0068																	, ; //X3_TITULO  "Faixa de"
	STR0068																	, ; //X3_TITSPA "Faixa de"
	STR0068																	, ; //X3_TITENG "Faixa de"
	STR0068																	, ; //X3_DESCRIC "Faixa de"
	STR0068																	, ; //X3_DESCSPA "Faixa de"
	STR0068																	, ; //X3_DESCENG "Faixa de"
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
	'Positivo() .AND. LJ980IT()'											, ; //X3_VALID
	X3_USADO_EMUSO					, ; //X3_USADO
	'LJ980IVLIN()'															, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'MBL'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MBL_VLFIM'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0069																	, ; //X3_TITULO "Faixa Ate"
	STR0069																	, ; //X3_TITSPA "Faixa Ate"
	STR0069																	, ; //X3_TITENG  "Faixa Ate"
	STR0069																	, ; //X3_DESCRIC "Faixa Ate"
	STR0069																	, ; //X3_DESCSPA "Faixa Ate"
	STR0069																	, ; //X3_DESCENG "Faixa Ate"
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
	'Positivo() .AND. LJ980IT()'											, ; //X3_VALID
	X3_USADO_EMUSO															, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'MBL'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MBL_VALOR'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0070																	, ; //X3_TITULO "Valor Garan."
	STR0070																	, ; //X3_TITSPA "Valor Garan."
	STR0070														   			, ; //X3_TITENG "Valor Garan."
	STR0071																	, ; //X3_DESCRIC   "Valor Garanta Estendida"
	STR0071																	, ; //X3_DESCSPA "Valor Garanta Estendida"
	STR0071																	, ; //X3_DESCENG "Valor Garanta Estendida"
	'@E 99,999,999,999.99'													, ; //X3_PICTURE "Valor Garanta Estendida"
	'Positivo()'															, ; //X3_VALID
	X3_USADO_EMUSO															, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'MBL'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MBL_NUM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	"No Orcamento"															, ; //X3_TITULO "Valor Garan."
	"No Orcamento"															, ; //X3_TITSPA "Valor Garan."
	"No Orcamento"															, ; //X3_TITENG "Valor Garan."
	"Numero do Orcamento"													, ; //X3_DESCRIC   "Valor Garanta Estendida"
	"Numero do Orcamento"													, ; //X3_DESCSPA "Valor Garanta Estendida"
	"Numero do Orcamento"													, ; //X3_DESCENG "Valor Garanta Estendida"
	'@!'																	, ; //X3_PICTURE "Valor Garanta Estendida"
	''																		, ; //X3_VALID
	X3_USADO_EMUSO					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'MBL'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MBL_PRODUT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	"Produto "																, ; //X3_TITULO "Valor Garan."
	"Produto"																, ; //X3_TITSPA "Valor Garan."
	"Produto"																, ; //X3_TITENG "Valor Garan."
	"Codigo do Produto"														, ; //X3_DESCRIC   "Valor Garanta Estendida"
	"Codigo do Produto"														, ; //X3_DESCSPA "Valor Garanta Estendida"
	"Codigo do Produto"														, ; //X3_DESCENG "Valor Garanta Estendida"
	'@!'																	, ; //X3_PICTURE "Valor Garanta Estendida"
	'Lj980VlPro()'																		, ; //X3_VALID
	X3_USADO_EMUSO					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
// Tabela SAE
//
aAdd( aSX3, { ;
	'SAE'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'AE_SEGURAD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0237																	, ; //X3_TITULO
	STR0237																	, ; //X3_TITSPA
	STR0237														   			, ; //X3_TITENG
	STR0238												   					, ; //X3_DESCRIC
	STR0238												   					, ; //X3_DESCSPA
	STR0238													   				, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Pertence ("12")'														, ; //X3_VALID
	X3_USADO_EMUSO															, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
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
	'N'																		} ) //X3_PYME

//
// Tabela SB0
//
aAdd( aSX3, { ;
	'SB0'																	, ; //X3_ARQUIVO
	'31'																	, ; //X3_ORDEM
	'B0_DIASGAR'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0072														   			, ; //X3_TITULO "Dias Garanti"
	STR0072														   			, ; //X3_TITSPA "Dias Garanti"
	STR0072														  			, ; //X3_TITENG "Dias Garanti"
	STR0073											   						, ; //X3_DESCRIC   "Dias de Garantia Estendid"
	STR0073																	, ; //X3_DESCSPA "Dias de Garantia Estendid"
	STR0073											   						, ; //X3_DESCENG "Dias de Garantia Estendid"
	'@E 99,999'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO						, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(32) + Chr(32)														, ; //X3_RESERV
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
			'SB0'															, ; //X3_ARQUIVO
			'32'															, ; //X3_ORDEM
			'B0_CODINTG'													, ; //X3_CAMPO
			'C'																, ; //X3_TIPO
			20																, ; //X3_TAMANHO
			0																, ; //X3_DECIMAL
			STR0239															, ; //X3_TITULO C๓d. Segurad
			STR0239						  									, ; //X3_TITSPA C๓d. Segurad
			STR0239						 									, ; //X3_TITENG C๓d. Segurad      C๓digo interno da seguradora para os produtos elegํveis a Garantia Estendida
			STR0240 		  												, ; //X3_DESCRIC C๓d. Segurad  C๓digo interno da seguradora para os produtos elegํveis a Garantia Estendida
			STR0240															, ; //X3_DESCSPA C๓d. Segurad   "Dias de Garantia Estendid"
			STR0240 				   										, ; //X3_DESCENG C๓d. Segurad   "Dias de Garantia Estendid"
			'@!'															, ; //X3_PICTURE
			' '																, ; //X3_VALID
			X3_USADO_EMUSO		  											, ; //X3_USADO
			' '																, ; //X3_RELACAO
			' '																, ; //X3_F3
			1																, ; //X3_NIVEL
			Chr(32) + Chr(32)												, ; //X3_RESERV
			' '																, ; //X3_CHECK
			' '																, ; //X3_TRIGGER
			'S'																, ; //X3_PROPRI
			'S'																, ; //X3_BROWSE
			'A'																, ; //X3_VISUAL
			'R'																, ; //X3_CONTEXT
			' '																, ; //X3_OBRIGAT
			' '																, ; //X3_VLDUSER
			' '																, ; //X3_CBOX
			' '																, ; //X3_CBOXSPA
			' '																, ; //X3_CBOXENG
			' '																, ; //X3_PICTVAR
			' '																, ; //X3_WHEN
			' '																, ; //X3_INIBRW
			' '																, ; //X3_GRPSXG
			' '																, ; //X3_FOLDER
			' '																} ) //X3_PYME

//
// Tabela SB1
//
aAdd( aSX3, { ;
	'SB1'																	, ; //X3_ARQUIVO
	'M4'																	, ; //X3_ORDEM
	'B1_ADMIN'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3("AE_COD")[1]														, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0241																	, ; //X3_TITULO
	STR0241																	, ; //X3_TITSPA
	STR0241																	, ; //X3_TITENG
	STR0242																	, ; //X3_DESCRIC
	STR0242																	, ; //X3_DESCSPA
	STR0242																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO				   											, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'PGA'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(198) + Chr(128)														, ; //X3_RESERV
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
	'M->B1_TIPO == SuperGetMV("MV_LJTPGAR", ,"GE")'							, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'8'																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB1'																	, ; //X3_ARQUIVO
	'N2'																	, ; //X3_ORDEM
	'B1_GARANT'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0243																	, ; //X3_TITULO
	STR0243																	, ; //X3_TITSPA
	STR0243																	, ; //X3_TITENG
	STR0244											   						, ; //X3_DESCRIC
	STR0244															 		, ; //X3_DESCSPA
	STR0244											 						, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	X3_USADO_EMUSO				   											, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(199) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Nใo'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes; 2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'M->B1_TIPO <> SuperGetMV("MV_LJTPGAR", ,"GE")'							, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'8'																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

//
// Tabela SBI
//
aAdd( aSX3, { ;
	'SBI'																	, ; //X3_ARQUIVO
	'49'																	, ; //X3_ORDEM
	'BI_GARANT'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0245																	, ; //X3_TITULO
	STR0245														   			, ; //X3_TITSPA
	STR0245																	, ; //X3_TITENG
	STR0246											   						, ; //X3_DESCRIC
	STR0246											   						, ; //X3_DESCSPA
	STR0246													   				, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Pertence ("12")'														, ; //X3_VALID
	X3_USADO_EMUSO				   											, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SBI'																	, ; //X3_ARQUIVO
	'51'																	, ; //X3_ORDEM
	'BI_ADMIN'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSx3("AE_COD")[1]														, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0241																	, ; //X3_TITULO
	STR0241														   			, ; //X3_TITSPA
	STR0241															   		, ; //X3_TITENG
	STR0242																	, ; //X3_DESCRIC
	STR0242																	, ; //X3_DESCSPA
	STR0242													   				, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO															, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SBI'																	, ; //X3_ARQUIVO
	'ZZ'																	, ; //X3_ORDEM
	'BI_DIASGAR'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0072														   			, ; //X3_TITULO   'Dias Garanti'
	STR0072														   			, ; //X3_TITSPA 'Dias Garanti'
	STR0072														   			, ; //X3_TITENG 'Dias Garanti'
	STR0073																	, ; //X3_DESCRIC  "Dias de Garantia Estendid"
	STR0073																	, ; //X3_DESCSPA "Dias de Garantia Estendid"
	STR0073																	, ; //X3_DESCENG "Dias de Garantia Estendid"
	'@E 99,999'																, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO					   										, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(32) + Chr(32)														, ; //X3_RESERV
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
// Tabela SL2
//


aAdd( aSX3, { ;
	'SL2'																	, ; //X3_ARQUIVO
	'93'																	, ; //X3_ORDEM
	'L2_GARANT'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0252															  		, ; //X3_TITULO
	STR0252															  		, ; //X3_TITSPA
	STR0252															   		, ; //X3_TITENG
	STR0166												   					, ; //X3_DESCRIC
	STR0166																	, ; //X3_DESCSPA
	STR0166													   				, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	X3_USADO_EMUSO					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(128) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'030'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SL2'																	, ; //X3_ARQUIVO
	'ZZ'																	, ; //X3_ORDEM
	'L2_VLGAPRO'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0074																	, ; //X3_TITULO "Vld Produto"
	STR0074														  			, ; //X3_TITSPA "Vld Produto"
	STR0074														  			, ; //X3_TITENG "Vld Produto"
	STR0075										   							, ; //X3_DESCRIC   "Validade Garantia Estendi"
	STR0075											  						, ; //X3_DESCSPA  "Validade Garantia Estendi"
	STR0075																	, ; //X3_DESCENG "Validade Garantia Estendi"
		"@E 99999"				   											, ;	//X3_PICTURE
		""																	, ;	//X3_VALID
		"€€€€€€€€€€€€€€ "													, ;	//X3_USADO
		""																	, ;	//X3_RELACAO
		""																	, ;	//X3_F3
		1																	, ;	//X3_NIVEL
		""				   	   												, ;	//X3_RESERV
		""																	, ;	//X3_CHECK
		""																	, ; //X3_TRIGGER
		"S"																	, ; //X3_PROPRI
		"S"																	, ; //X3_BROWSE
		"A"																	, ;	//X3_VISUAL
		"R"																	, ; //X3_CONTEXT
		""																	, ; //X3_OBRIGAT
		""																	, ;	//X3_VLDUSER
		""																	, ; //X3_CBOX
		""																	, ; //X3_CBOXSPA
		""																	, ;	//X3_CBOXENG
		""																	, ; //X3_PICTVAR
		""																	, ;	//X3_WHEN
		""																	, ; //X3_INIBRW
		""																	, ; //X3_GRPSXG
		""																	, ; //X3_FOLDER
		""																	} )	//X3_PYME    

		
aAdd( aSX3, { ;
	'SL2'																	, ; 	//X3_ARQUIVO
	'ZZ'																	, ; 	//X3_ORDEM
	'L2_ITEMGAR'															, ; 	//X3_CAMPO
	'C'																		, ; 	//X3_TIPO
	2																		, ; 	//X3_TAMANHO
	0																		, ; 	//X3_DECIMAL
	STR0262																	, ; 	//X3_TITULO "Item Gar Est"
	STR0262																	, ;	 	//X3_TITSPA "Item Gar Est"
	STR0262																	, ; 	//X3_TITENG "Item Gar Est"
	STR0263																	, ; 	//X3_DESCRIC   "Item Garantia Estendida"
	STR0263																	, ; 	//X3_DESCSPA  "Item Garantia Estendida"
	STR0263																	, ; 	//X3_DESCENG "Item Garantia Estendida"
		""																	, ;		//X3_PICTURE
		""																	, ;		//X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		""																	, ;	//X3_RELACAO
		""																	, ;	//X3_F3
		1																	, ;	//X3_NIVEL
		""				   	   												, ;	//X3_RESERV
		""																	, ;	//X3_CHECK
		""																	, ; //X3_TRIGGER
		'S'																	, ;	//X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
		""																	, ;	//X3_OBRIGAT
		""																	, ;	//X3_VLDUSER
		""																	, ;	//X3_CBOX
		""																	, ;	//X3_CBOXSPA
		""																	, ;	//X3_CBOXENG
		""																	, ;	//X3_PICTVAR
		""																	, ;	//X3_WHEN
		""																	, ;	//X3_INIBRW
		""																	, ;	//X3_GRPSXG
		""																	, ;	//X3_FOLDER
		""																	} )	//X3_PYME  
											
aAdd( aSX3, { ;											
	'SL2'																	, ;	//X3_ARQUIVO
	'ZZ'																	, ;	//X3_ORDEM
	'L2_GARDEV'																, ;	//X3_CAMPO
	'D'																		, ;	//X3_TIPO
	8																		, ;	//X3_TAMANHO
	0																		, ;	//X3_DECIMAL
	STR0266																	, ;	//X3_TITULO "Data Dev Gar"
	STR0266																	, ; //X3_TITSPA "Data Dev Gar"
	STR0266																	, ;	//X3_TITENG "Data Dev Gar"
	STR0267																	, ;	//X3_DESCRIC  "Data Devolucao Garantia"
	STR0267																	, ;	//X3_DESCSPA  "Data Devolucao Garantia"
	STR0267																	, ;	//X3_DESCENG  "Data Devolucao Garantia"
		""																	, ;	//X3_PICTURE
		""																	, ;	//X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		""																	, ;	//X3_RELACAO
		""																	, ;	//X3_F3
		1																	, ;	//X3_NIVEL
		""				   	   												, ;	//X3_RESERV
		""																	, ;	//X3_CHECK
		""																	, ; //X3_TRIGGER
		'S'																	, ;	//X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
		""																	, ; //X3_OBRIGAT
		""																	, ;	//X3_VLDUSER
		""																	, ; //X3_CBOX
		""																	, ; //X3_CBOXSPA
		""																	, ;	//X3_CBOXENG
		""																	, ; //X3_PICTVAR
		""																	, ;	//X3_WHEN
		""																	, ; //X3_INIBRW
		""																	, ; //X3_GRPSXG
		""																	, ; //X3_FOLDER
		""																	} )	//X3_PYME 		

aAdd( aSX3, { ;
	'SL2'																	, ; //X3_ARQUIVO
	'ZZ'																	, ; //X3_ORDEM
	'L2_QTDEDEV'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	11																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	"Qtd. Devolv."															, ; //X3_TITULO
	"Qtd. Devolv."															, ; //X3_TITSPA
	"Qtd. Devolv."															, ; //X3_TITENG
	"Qtd. Devolvido" 														, ; //X3_DESCRIC
	"Qtd. Devolvido" 														, ; //X3_DESCSPA
	"Qtd. Devolvido" 														, ; //X3_DESCENG
	'@E 99,999,999,999'														, ; //X3_PICTURE
	''      																, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(32)						, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	''																		, ; //X3_RESERV
	'S'																		, ; //X3_CHECK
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
	'S'																		} ) //X3_PYME



//
// Tabela SLR
// 



aAdd( aSX3, { ;
	'SLR'																	, ; //X3_ARQUIVO
	'77'																	, ; //X3_ORDEM
	'LR_GARANT'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0252																	, ; //X3_TITULO
	STR0252																	, ; //X3_TITSPA
	STR0252																	, ; //X3_TITENG
	STR0253																	, ; //X3_DESCRIC
	STR0253																	, ; //X3_DESCSPA
	STR0253																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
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
	'ZZ'																	, ; //X3_ORDEM
	'LR_VLGAPRO'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0074																	, ; //X3_TITULO   'Vld Produto'
	STR0074																	, ; //X3_TITSPA 'Vld Produto'
	STR0074																	, ; //X3_TITENG 'Vld Produto'
	STR0075																	, ; //X3_DESCRIC 'Validade Garantia Estendi'
	STR0075																	, ; //X3_DESCSPA  'Validade Garantia Estendi'
	STR0075																	, ; //X3_DESCENG 'Validade Garantia Estendi'
		"@E 99999"															, ;	//X3_PICTURE
		""																	, ;	//X3_VALID
		"€€€€€€€€€€€€€€ "													, ;	//X3_USADO
		""																	, ;	//X3_RELACAO
		""																	, ;	//X3_F3
		1																	, ;	//X3_NIVEL
		""				   	   												, ;	//X3_RESERV
		""																	, ;	//X3_CHECK
		""																	, ; //X3_TRIGGER
		"S"																	, ; //X3_PROPRI
		"S"																	, ; //X3_BROWSE
		"A"																	, ;	//X3_VISUAL
		"R"																	, ; //X3_CONTEXT
		""																	, ; //X3_OBRIGAT
		""																	, ;	//X3_VLDUSER
		""																	, ; //X3_CBOX
		""																	, ; //X3_CBOXSPA
		""																	, ;	//X3_CBOXENG
		""																	, ; //X3_PICTVAR
		""																	, ;	//X3_WHEN
		""																	, ; //X3_INIBRW
		""																	, ; //X3_GRPSXG
		""																	, ; //X3_FOLDER
		""																	} )	//X3_PYME    

aAdd( aSX3, { ;
	'SLR'																	, ; //X3_ARQUIVO
	'ZZ'																	, ; //X3_ORDEM
	'LR_ITEMGAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0262																	, ; //X3_TITULO "Item Gar Est"
	STR0262																	, ;	//X3_TITSPA "Item Gar Est"
	STR0262																	, ; //X3_TITENG "Item Gar Est"
	STR0263																	, ; //X3_DESCRIC   "Item Garantia Estendida"
	STR0263																	, ; //X3_DESCSPA  "Item Garantia Estendida"
	STR0263																	, ; //X3_DESCENG "Item Garantia Estendida"
		""																	, ;	//X3_PICTURE
		""																	, ;	//X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		""																	, ;	//X3_RELACAO
		""																	, ;	//X3_F3
		1																	, ;	//X3_NIVEL
		""				   	   												, ;	//X3_RESERV
		""																	, ;	//X3_CHECK
		""																	, ; //X3_TRIGGER
		'S'																	, ;	//X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
		""																	, ; //X3_OBRIGAT
		""																	, ;	//X3_VLDUSER
		""																	, ; //X3_CBOX
		""																	, ; //X3_CBOXSPA
		""																	, ;	//X3_CBOXENG
		""																	, ; //X3_PICTVAR
		""																	, ;	//X3_WHEN
		""																	, ; //X3_INIBRW
		""																	, ; //X3_GRPSXG
		""																	, ; //X3_FOLDER
		""																	} )	//X3_PYME    

aAdd( aSX3, { ;                                                               
	'SLR'																	, ; //X3_ARQUIVO
	'ZZ'																	, ; //X3_ORDEM
	'LR_GARDEV'																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0266																	, ; //X3_TITULO "Data Dev Gar"
	STR0266																	, ; //X3_TITSPA "Data Dev Gar"
	STR0266																	, ; //X3_TITENG "Data Dev Gar"
	STR0267																	, ; //X3_DESCRIC  "Data Devolucao Garantia"
	STR0267																	, ; //X3_DESCSPA  "Data Devolucao Garantia"
	STR0267																	, ; //X3_DESCENG  "Data Devolucao Garantia"
		""																	, ;	//X3_PICTURE
		""																	, ;	//X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 					;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 					;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		""																	, ;	//X3_RELACAO
		""																	, ;	//X3_F3
		1																	, ;	//X3_NIVEL
		""				   	   												, ;	//X3_RESERV
		""																	, ;	//X3_CHECK
		""																	, ; //X3_TRIGGER
		'S'																	, ;	//X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
		""																	, ; //X3_OBRIGAT
		""																	, ;	//X3_VLDUSER
		""																	, ; //X3_CBOX
		""																	, ; //X3_CBOXSPA
		""																	, ;	//X3_CBOXENG
		""																	, ; //X3_PICTVAR
		""																	, ;	//X3_WHEN
		""																	, ; //X3_INIBRW
		""																	, ; //X3_GRPSXG
		""																	, ; //X3_FOLDER
		""																	} )	//X3_PYME 		

//
// Tabela SC6
// 		
aAdd( aSX3, { ;
	'SC6'																	, ; //X3_ARQUIVO
	'ZZ'																	, ; //X3_ORDEM
	'C6_ITEMGAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0262																	, ; //X3_TITULO "Item Gar Est"
	STR0262																	, ; //X3_TITSPA "Item Gar Est"
	STR0262																	, ; //X3_TITENG "Item Gar Est"
	STR0263																	, ; //X3_DESCRIC   "Item Garantia Estendida"
	STR0263																	, ; //X3_DESCSPA  "Item Garantia Estendida"
	STR0263																	, ; //X3_DESCENG "Item Garantia Estendida"
		""																	, ; //X3_PICTURE
		""																	, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		""																	, ;	//X3_RELACAO
		""																	, ;	//X3_F3
		1																	, ;	//X3_NIVEL
		""				   	   												, ;	//X3_RESERV
		""																	, ;	//X3_CHECK
		""																	, ; //X3_TRIGGER
		'S'																	, ;	//X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
		""																	, ; //X3_OBRIGAT
		""																	, ;	//X3_VLDUSER
		""																	, ; //X3_CBOX
		""																	, ; //X3_CBOXSPA
		""																	, ;	//X3_CBOXENG
		""																	, ; //X3_PICTVAR
		""																	, ;	//X3_WHEN
		""																	, ; //X3_INIBRW
		""																	, ; //X3_GRPSXG
		""																	, ; //X3_FOLDER
		""																	} )	//X3_PYME   
													
aAdd( aSX3, { ;											
	'SC6'																	, ; //X3_ARQUIVO
	'ZZ'																	, ; //X3_ORDEM
	'C6_ORCGAR'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0264																	, ; //X3_TITULO "Orca Gar Est"
	STR0264																	, ;	//X3_TITSPA "Orca Gar Est"
	STR0264																	, ; //X3_TITENG "Orca Gar Est"
	STR0265																	, ; //X3_DESCRIC  "Orcamento Garantia Estend"
	STR0265																	, ; //X3_DESCSPA  "Orcamento Garantia Estend"
	STR0265																	, ; //X3_DESCENG  "Orcamento Garantia Estend"
		"@!"																, ;	//X3_PICTURE
		""																	, ;	//X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		""																	, ;	//X3_RELACAO
		""																	, ;	//X3_F3
		1																	, ;	//X3_NIVEL
		""				   	   												, ;	//X3_RESERV
		""																	, ;	//X3_CHECK
		""																	, ; //X3_TRIGGER
		'S'																	, ;	//X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
		""																	, ; //X3_OBRIGAT
		""																	, ;	//X3_VLDUSER
		""																	, ; //X3_CBOX
		""																	, ; //X3_CBOXSPA
		""																	, ;	//X3_CBOXENG
		""																	, ; //X3_PICTVAR
		""																	, ;	//X3_WHEN
		""																	, ; //X3_INIBRW
		""																	, ; //X3_GRPSXG
		""																	, ; //X3_FOLDER
		""																	} )	//X3_PYME  

		
//
// Tabela SD2
// 		
aAdd( aSX3, { ;
	'SD2'																	, ; //X3_ARQUIVO
	'ZZ'																	, ; //X3_ORDEM
	'D2_ITEMGAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0262																	, ; //X3_TITULO "Item Gar Est"
	STR0262																	, ;	//X3_TITSPA "Item Gar Est"
	STR0262																	, ; //X3_TITENG "Item Gar Est"
	STR0263																	, ; //X3_DESCRIC   "Item Garantia Estendida"
	STR0263																	, ; //X3_DESCSPA  "Item Garantia Estendida"
	STR0263																	, ; //X3_DESCENG "Item Garantia Estendida"
		""																	, ;	//X3_PICTURE
		""																	, ;	//X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		""																	, ;	//X3_RELACAO
		""																	, ;	//X3_F3
		1																	, ;	//X3_NIVEL
		""				   	   												, ;	//X3_RESERV
		""																	, ;	//X3_CHECK
		""																	, ; //X3_TRIGGER
		'S'																	, ;	//X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
		""																	, ; //X3_OBRIGAT
		""																	, ;	//X3_VLDUSER
		""																	, ; //X3_CBOX
		""																	, ; //X3_CBOXSPA
		""																	, ;	//X3_CBOXENG
		""																	, ; //X3_PICTVAR
		""																	, ;	//X3_WHEN
		""																	, ; //X3_INIBRW
		""																	, ; //X3_GRPSXG
		""																	, ; //X3_FOLDER
		""																	} )	//X3_PYME
		
aAdd( aSX3, { ;
	'SD2'																	, ; //X3_ARQUIVO
	'ZZ'																	, ; //X3_ORDEM
	'D2_ORCGAR'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0264																	, ; //X3_TITULO "Orca Gar Est"
	STR0264																	, ;	//X3_TITSPA "Orca Gar Est"
	STR0264																	, ; //X3_TITENG "Orca Gar Est"
	STR0265																	, ; //X3_DESCRIC  "Orcamento Garantia Estend"
	STR0265																	, ; //X3_DESCSPA  "Orcamento Garantia Estend"
	STR0265																	, ; //X3_DESCENG  "Orcamento Garantia Estend"
		"@!"																,;	//X3_PICTURE
		""																	,;	//X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		""																	, ;	//X3_RELACAO
		""																	, ;	//X3_F3
		1																	, ;	//X3_NIVEL
		""				   	   												, ;	//X3_RESERV
		""																	, ;	//X3_CHECK
		""																	, ; //X3_TRIGGER
		'S'																	, ;	//X3_PROPRI
		'N'																	, ; //X3_BROWSE
		'A'																	, ; //X3_VISUAL
		'R'																	, ; //X3_CONTEXT
		""																	, ; //X3_OBRIGAT
		""																	, ;	//X3_VLDUSER
		""																	, ; //X3_CBOX
		""																	, ; //X3_CBOXSPA
		""																	, ;	//X3_CBOXENG
		""																	, ; //X3_PICTVAR
		""																	, ;	//X3_WHEN
		""																	, ; //X3_INIBRW
		""																	, ; //X3_GRPSXG
		""																	, ; //X3_FOLDER
		""																	} )	//X3_PYME
		
//
// Atualizando dicionแrio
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

	Else

		//
		// Verifica se o campo faz parte de um grupo e ajsuta tamanho
		//
		If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG]
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( SX3->X3_GRPSXG ) )
				If aSX3[nI][nPosTam] <> SXG->XG_SIZE
					aSX3[nI][nPosTam] := SXG->XG_SIZE
					cTexto +=  STR0080 + aSX3[nI][nPosCpo] + STR0081 //"O tamanho do campo "###" nao atualizado e foi mantido em ["
					cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]"+ CRLF
					cTexto +=  STR0082 + SX3->X3_GRPSXG + "]" + CRLF + CRLF //"   por pertencer ao grupo de campos ["
				EndIf
			EndIf
		EndIf

		//
		// Verifica todos os campos
		//
		
		If AllTrim(aSX3[nI,nPosCpo]) $ "L2_PRODUTO$LR_PRODUTO$LR_NSERIE$L2_NSERIE$LR_DESC$LR_VALDESC"
		
				cTexto += STR0083 + aSX3[nI][nPosCpo] + CRLF //"Alterado o campo "
				cTexto += "   " + PadR( SX3->( FieldName( nPosVld ) ), 10 ) + STR0084 + AllToChar( SX3->( FieldGet( nPosVld ) ) ) + "]" + CRLF //" de ["
				cTexto += STR0085 + AllToChar( aSX3[nI][nPosVld] )          + "]" + CRLF + CRLF //"            para ["
	           RecLock( "SX3", .F. )
				FieldPut( FieldPos( aEstrut[nPosVld] ), aSX3[nI][nPosVld] )
				dbCommit()
				MsUnLock()
						
		Else
		  

			For nJ := 1 To Len( aSX3[nI] )
	
				If nJ <> nPosOrd
					cTexto += STR0083 + aSX3[nI][nPosCpo] + CRLF //"Alterado o campo "
					cTexto += "   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + STR0084 + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF //" de ["
					cTexto += STR0085 + AllToChar( aSX3[nI][nJ] )          + "]" + CRLF + CRLF //"            para ["
		
					RecLock( "SX3", .F. )
					FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
					dbCommit()
					MsUnLock() 
				EndIf
	
			Next
			
		EndIf

	EndIf

	oProcess:IncRegua2( STR0086 ) //"Atualizando Campos de Tabelas (SX3)..."

Next nI

cTexto += CRLF + STR0087 + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSX3 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSIX บ Autor ณ TOTVS Protheus     บ Data ณ  07/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SIX - Indices       ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSIX   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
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

cTexto  += STR0088 + " SIX" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }

//
// Tabela MBF
//
aAdd( aSIX, { ;
	'MBF'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MBF_FILIAL + MBF_PRDGAR + MBF_PRODPR + MBF_GRUPO'						, ; //CHAVE
	STR0089									, ; //DESCRICAO  "Produto Garantia + Produto + Grupo"
	STR0089							, ; //DESCSPA "Produto Garantia + Produto + Grupo"
	STR0089												, ; //DESCENG  "Produto Garantia + Produto + Grupo"
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MBF'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'MBF_FILIAL +  MBF_PRDGAR + MBF_PRODPR + MBF_GRUPO  + MBF_CODIGO'		, ; //CHAVE
	STR0090							, ; //DESCRICAO  "Produto Garantia + Produto + Grupo + Codigo"
	STR0090							, ; //DESCSPA   "Produto Garantia + Produto + Grupo + Codigo"
	STR0090					, ; //DESCENG  "Produto Garantia + Produto + Grupo + Codigo"
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MBF'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'MBF_FILIAL + MBF_CODIGO'												, ; //CHAVE
	STR0065											, ; //DESCRICAO  "Codigo da Faixa"
	STR0065														, ; //DESCSPA
	STR0065						, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MBF'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'MBF_FILIAL + MBF_PRODPR + MBF_GRUPO '												, ; //CHAVE
	STR0188											, ; //DESCRICAO  'Produto + Grupo'
	STR0188														, ; //DESCSPA
	STR0188						, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'		} )


aAdd( aSIX, { ;
	'MBF'																	, ; //INDICE
	'5'																		, ; //ORDEM
	'MBF_FILIAL + MBF_GRUPO + MBF_PRODPR  '												, ; //CHAVE
	STR0192											, ; //DESCRICAO  'Produto + Grupo'
	STR0192														, ; //DESCSPA"Grupo + Produto"
	STR0192						, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'		} )



//
// Tabela MBJ
//
aAdd( aSIX, { ;
	'MBJ'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MBJ_FILIAL+MBJ_PROD+DTOS(MBJ_DATA)'									, ; //CHAVE
	STR0254														, ; //DESCRICAO
	STR0254														, ; //DESCSPA
	STR0254														, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MBJ'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'MBJ_FILIAL+DTOS(MBJ_DATA)+MBJ_PROD'									, ; //CHAVE
	STR0255														, ; //DESCRICAO
	STR0255														, ; //DESCSPA
	STR0255														, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MBJ'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'MBJ_FILIAL+MBJ_TIPO+DTOS(MBJ_DATA)'									, ; //CHAVE
	STR0256															, ; //DESCRICAO
	STR0256														, ; //DESCSPA
	STR0256															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MBJ'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'MBJ_FILIAL + MBJ_DOC + MBJ_PROD + DTOS(MBJ_DATA)'						, ; //CHAVE
	STR0257																, ; //DESCRICAO
	STR0257																, ; //DESCSPA
	STR0257																, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela MBL
//
aAdd( aSIX, { ;
	'MBL'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MBL_FILIAL+MBL_CODIGO+MBL_ITEM'										, ; //CHAVE
	STR0091															, ; //DESCRICAO  "Codigo da Faixa +Item"
	STR0091															, ; //DESCSPA  "Codigo da Faixa +Item"
	STR0091															, ; //DESCENG "Codigo da Faixa +Item"
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ




//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( "SIX" )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		RecLock( "SIX", .T. )
		lDelInd := .F.
		cTexto += STR0092 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF //"อndice criado "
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
			cTexto += STR0093 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF //"อndice alterado "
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

	oProcess:IncRegua2( STR0094 ) //"Atualizando ํndices..."

Next nI

cTexto += CRLF + STR0095 + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSIX )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX6 บ Autor ณ TOTVS Protheus     บ Data ณ  07/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX6 - Parโmetros    ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX6   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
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
Local cCpoNaoAlt:= "X6_CONTEUD|X6_CONTSPA|X6_CONTENG"

cTexto  += STR0096 + " SX6" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "X6_FIL"    , "X6_VAR"  , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , "X6_DSCSPA1",;
             "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI" , "X6_PYME" }

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJIMPGF'															, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	STR0196																, ; //X6_DESCRIC
	STR0196																, ; //X6_DSCSPA
	STR0196																, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'.T.'																	, ; //X6_CONTEUD
	'.T.'																	, ; //X6_CONTSPA
	'.T.'																	, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		} ) //X6_PYME   
	
	aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJGARFP'															, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	STR0258																, ; //X6_DESCRIC
	STR0258																, ; //X6_DSCSPA
	STR0258																, ; //X6_DSCENG
	STR0259																		, ; //X6_DESC1
	STR0259																		, ; //X6_DSCSPA1
	STR0259																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'.F.'																	, ; //X6_CONTEUD
	'.F.'																	, ; //X6_CONTSPA
	'.F.'																	, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_NATGE'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0195																, ; //X6_DESCRIC
	STR0195																, ; //X6_DSCSPA
	STR0195																, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'DEV/GE'																, ; //X6_CONTEUD
	'DEV/GE'																, ; //X6_CONTSPA
	'DEV/GE'																, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJTISE1'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0197																, ; //X6_DESCRIC
	STR0197																, ; //X6_DSCSPA
	STR0197																, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''												   						, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'DP'																	, ; //X6_CONTEUD
	'DP'																	, ; //X6_CONTSPA
	'DP'																	, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJTPGAR'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0198																, ; //X6_DESCRIC
	STR0198																, ; //X6_DSCSPA
	STR0198																, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'GE'																	, ; //X6_CONTEUD
	'GE'																	, ; //X6_CONTSPA
	'GE'																	, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_RELGART'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0199																, ; //X6_DESCRIC
	STR0199																, ; //X6_DSCSPA
	STR0199																, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'U_LOJR600A'															, ; //X6_CONTEUD
	'U_LOJR600A'															, ; //X6_CONTSPA
	'U_LOJR600A'															, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		} ) //X6_PYME
// - Parametro para habilitar o numero de serie.
aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJSERGE'															, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	STR0200																, ; //X6_DESCRIC
	STR0200		  														, ; //X6_DSCSPA
	STR0200	  															, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'.T.'																	, ; //X6_CONTEUD
	'.T.'																	, ; //X6_CONTSPA
	'.T.'																	, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		} ) //X6_PYME	

//Parametro pra habilitar  liberacao da quantidade de garantia
aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJLIBGE'															, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	"Libera quantidade da garantia estendida"								, ; //X6_DESCRIC 
	"Libera quantidade da garantia estendida"								, ; //X6_DSCSPA
	"Libera quantidade da garantia estendida"								, ; //X6_DSCENG
	" "																		, ; //X6_DESC1
	" "																		, ; //X6_DSCSPA1
	" "																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'.F.'																	, ; //X6_CONTEUD
	'.F.'																	, ; //X6_CONTSPA
	'.F.'																	, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJDESGE'															, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	STR0201																, ; //X6_DESCRIC
	STR0201		  														, ; //X6_DSCSPA
	STR0201	  															, ; //X6_DSCENG
	STR0253																	, ; //X6_DESC1
	STR0253																	, ; //X6_DSCSPA1
	STR0253																	, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'.T.'																	, ; //X6_CONTEUD
	'.T.'																	, ; //X6_CONTSPA
	'.T.'																	, ; //X6_CONTENG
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
		cTexto += STR0097 + aSX6[nI][1] + aSX6[nI][2] + STR0098 + AllTrim( aSX6[nI][13] ) + "]"+ CRLF //"Foi incluํdo o parโmetro "###" Conte๚do ["
	Else
		lContinua := .T.
		lReclock  := .F.
		cTexto += STR0099 + aSX6[nI][1] + aSX6[nI][2] + STR0100 + ; //"Foi alterado o parโmetro "###" de ["
		AllTrim( SX6->X6_CONTEUD ) + "]" + STR0108 + AllTrim( aSX6[nI][13] ) + "]" + CRLF //" para ["
	EndIf

	If lContinua
		If !( aSX6[nI][1] $ cAlias )
			cAlias += aSX6[nI][1] + "/"
		EndIf

		RecLock( "SX6", lReclock )
		For nJ := 1 To Len( aSX6[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				If !(aEstrut[nJ] $ cCpoNaoAlt .AND. !lRecLock)  // nao altera o conteudo dos campos  quando rodar update varias vezes  		 
					FieldPut( FieldPos( aEstrut[nJ] ), aSX6[nI][nJ] )
				EndIf	
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
	EndIf

	oProcess:IncRegua2( STR0101 ) //"Atualizando Arquivos (SX6)..."

Next nI

cTexto += CRLF + STR0087 + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSX6 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX7 บ Autor ณ TOTVS Protheus     บ Data ณ  07/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX7 - Gatilhos      ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX7   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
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

cTexto  += STR0088 + " SX7" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }

//
// Campo MBF_GRUPO
//
aAdd( aSX7, { ;
	'MBF_GRUPO'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("SBM",1, xFilial("SBM") + M->MBF_GRUPO, "BM_DESC")'			, ; //X7_REGRA
	'MBF_DESGR'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo MBF_PRDGAR
//
aAdd( aSX7, { ;
	'MBF_PRDGAR'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("SB1",1, xFilial("SB1") + M->MBF_PRDGAR, "B1_DESC")'			, ; //X7_REGRA
	'MBF_DESGAR'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo MBF_PRODPR
//
aAdd( aSX7, { ;
	'MBF_PRODPR'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("SB1",1, xFilial("SB1") + M->MBF_PRODPR, "B1_DESC")'			, ; //X7_REGRA
	'MBF_DESPRD'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

/*aAdd( aSX7, { ;
	'MBF_PRODPR'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'SB1->B1_GRUPO'															, ; //X7_REGRA
	'MBF_GRUPO'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'EMPTY(MBF_GRUPO)'														} ) //X7_CONDIC
*/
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
			cTexto += STR0102 + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF //"Foi incluํdo o gatilho "
		EndIf

		RecLock( "SX7", .T. )
	Else

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			cTexto += STR0103 + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF //"Foi alterado o gatilho "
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

	oProcess:IncRegua2( STR0104 ) //"Atualizando Arquivos (SX7)..."

Next nI

cTexto += CRLF + STR0087 + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSX7 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSXA บ Autor ณ TOTVS Protheus     บ Data ณ  07/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SXA - Pastas        ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSXA   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSXA( cTexto, aSXA )
Local aEstrut   := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local cSeqAtu	  := "" //Soma atual
Local lInclui   := .T.

cTexto  += STR0088 + " SXA" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "XA_ALIAS",  "XA_ORDEM", "XA_DESCRIC", "XA_DESCSPA", "XA_DESCENG", "XA_PROPRI" }

//
// Tabela SB1
//



//
// Atualizando dicionแrio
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
	
		cTexto += STR0105 + aSXA[nI][1] + "/" + aSXA[nI][2]  + CRLF //"Foi incluํda a pasta "

	EndIf
	oProcess:IncRegua2( STR0106 ) //"Atualizando Arquivos (SXA)..."

	//EndIf

Next nI

cTexto += CRLF + STR0095 + " SXA" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSXA )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSXB บ Autor ณ TOTVS Protheus     บ Data ณ  07/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SXB - Consultas Pad ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSXB   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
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

cTexto  += STR0088 + " SXB" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "XB_ALIAS",  "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , ;
             "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }

//
// Consulta SBF1
//
aAdd( aSXB, { ;
	'SBF1'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	STR0203																, ; //XB_DESCRI
	STR0203																, ; //XB_DESCSPA
	STR0203																, ; //XB_DESCENG
	'SBF'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SBF1'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	STR0204																, ; //XB_DESCRI
	STR0204																, ; //XB_DESCSPA
	STR0204																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SBF1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0194																, ; //XB_DESCRI
	STR0194																, ; //XB_DESCSPA
	STR0194																, ; //XB_DESCENG
	'BF_PRODUTO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SBF1'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0203																, ; //XB_DESCRI
	STR0203																, ; //XB_DESCSPA
	STR0203																, ; //XB_DESCENG
	'BF_NUMSERI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SBF1'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SBF->BF_NUMSERI'														} ) //XB_CONTEM


//
// Consulta PGA
//
aAdd( aSXB, { ;
	'PGA'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	STR0205																, ; //XB_DESCRI
	STR0205																, ; //XB_DESCSPA
	STR0205																, ; //XB_DESCENG
	'SAE'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PGA'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0206																, ; //XB_DESCRI
	STR0206															, ; //XB_DESCSPA
	STR0206															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PGA'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0117																, ; //XB_DESCRI
	STR0117																, ; //XB_DESCSPA
	STR0117																, ; //XB_DESCENG
	'AE_FILIAL'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PGA'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0207																, ; //XB_DESCRI
	STR0207																, ; //XB_DESCSPA
	STR0207																	, ; //XB_DESCENG
	'AE_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PGA'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	STR0208																, ; //XB_DESCRI
	STR0208																, ; //XB_DESCSPA
	STR0208																, ; //XB_DESCENG
	'AE_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PGA'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SAE->AE_COD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'PGA'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SAE->AE_SEGURAD = "1"'													} ) //XB_CONTEM

//
// Consulta SB1GEL
//
aAdd( aSXB, { ;
	'SB1GEL'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	STR0107														, ; //XB_DESCRI 'Produtos Garantia'
	STR0107														, ; //XB_DESCSPA  'Produtos Garantia'
	STR0107														, ; //XB_DESCENG 'Produtos Garantia'
	'SB1'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1GEL'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0207																, ; //XB_DESCRI
	STR0207																, ; //XB_DESCSPA
	STR0207																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1GEL'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	STR0209																, ; //XB_DESCRI
	STR0209																, ; //XB_DESCSPA
	STR0209																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1GEL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0207																, ; //XB_DESCRI
	STR0207																, ; //XB_DESCSPA
	STR0207																, ; //XB_DESCENG
	'B1_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1GEL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0210																, ; //XB_DESCRI
	STR0210																, ; //XB_DESCSPA
	STR0210																, ; //XB_DESCENG
	'B1_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1GEL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	STR0211																	, ; //XB_DESCRI
	STR0211																	, ; //XB_DESCSPA
	STR0211															, ; //XB_DESCENG
	'B1_GRUPO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1GEL'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SB1->B1_COD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1GEL'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SB1->B1_TIPO == SuperGetMv("MV_LJTPGAR",,"GE")'						} ) //XB_CONTEM

//
// Consulta SB1NGL
//
aAdd( aSXB, { ;
	'SB1NGL'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	STR0108													, ; //XB_DESCRI  'Produtos nao Garan'
	STR0108													, ; //XB_DESCSPA  'Produtos nao Garan'
	STR0108													, ; //XB_DESCENG "Produtos nao Garan"
	'SB1'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1NGL'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0207																, ; //XB_DESCRI
	STR0207																, ; //XB_DESCSPA
	STR0207																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1NGL'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	STR0209														, ; //XB_DESCRI
	STR0209														, ; //XB_DESCSPA
	STR0209													, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1NGL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0207																, ; //XB_DESCRI
	STR0207																, ; //XB_DESCSPA
	STR0207																, ; //XB_DESCENG
	'B1_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1NGL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0210																, ; //XB_DESCRI
	STR0210																, ; //XB_DESCSPA
	STR0210																, ; //XB_DESCENG
	'B1_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1NGL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	STR0211																	, ; //XB_DESCRI
	STR0211																	, ; //XB_DESCSPA
	STR0211															, ; //XB_DESCENG
	'B1_GRUPO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1NGL'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SB1->B1_COD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1NGL'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SB1->B1_TIPO <> SuperGetMv("MV_LJTPGAR",,"GE") .AND. SB1->B1_GARANT == "1"'						} ) //XB_CONTEM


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
				cTexto += STR0109 + aSXB[nI][1] + CRLF //"Foi incluํda a consulta padrใo "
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
					cTexto += STR0110 + aSXB[nI][1] + CRLF //"Foi Alterada a consulta padrao "
				EndIf

			Next

		EndIf

	EndIf

	oProcess:IncRegua2( STR0111 ) //"Atualizando Consultas Padroes (SXB)..."

Next nI

cTexto += CRLF + STR0087 + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSXB )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX5 บ Autor ณ TOTVS Protheus     บ Data ณ  07/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX5 - Indices       ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX5   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX5( cTexto )
Local aEstrut   := {}
Local aSX5      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0

cTexto  += STR0112 + CRLF + CRLF //"Inicio Atualizacao SX5"

aEstrut := { "X5_FILIAL", "X5_TABELA", "X5_CHAVE", "X5_DESCRI", "X5_DESCSPA", "X5_DESCENG" }

//
// Tabela 02
//

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'02'																	, ; //X5_TABELA
	'GE'																	, ; //X5_CHAVE
	STR0212																, ; //X5_DESCRI
	STR0212															, ; //X5_DESCSPA
	STR0212														} ) //X5_DESCENG


//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSX5 ) )

dbSelectArea( "SX5" )
SX5->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX5 )

	oProcess:IncRegua2( STR0113 ) //"Atualizando tabelas..."

	If !SX5->( dbSeek( aSX5[nI][1] + aSX5[nI][2] + aSX5[nI][3]) )
		cTexto += STR0114 + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + "/" + aSX5[nI][3] + CRLF //"Item da tabela criado. Tabela "
		RecLock( "SX5", .T. )
	Else
		cTexto += STR0115 + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + "/" + aSX5[nI][3] + CRLF //"Item da tabela alterado. Tabela "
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

cTexto += CRLF + STR0095 + " SX5" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSX5 )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuHlp บ Autor ณ TOTVS Protheus     บ Data ณ  07/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao dos Helps de Campos    ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuHlp   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuHlp( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto  += STR0096 + " " + STR0119 + CRLF + CRLF //"Inicio da Atualizacao"###"Helps de Campos"


oProcess:IncRegua2( STR0118 ) //"Atualizando Helps de Campos ..."

//
// Helps Tabela MBF
//      

aHlpPor := {}
aAdd( aHlpPor, STR0117 )  //"C๓digo da Filial"
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBF_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PMBF_FILIAL" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0120 ) //"Informar o c๓digo de produto do tipo"
aAdd( aHlpPor, STR0121)   //"garantia" 
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBF_PRDGAR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PMBF_PRDGAR" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0122 ) //"Exibi็ใo da descri็ใo do produto do tipo"
aAdd( aHlpPor, STR0121 ) //"garantia" 
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBF_DESGAR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PMBF_DESGAR"  + CRLF //"Atualizado o Help do campo "


aHlpPor := {}
aAdd( aHlpPor, STR0123 ) //"Informar o c๓digo do produto para o qual"
aAdd( aHlpPor, STR0124 )  //"a faixa ้ vแlida"
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBF_PRODPR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PMBF_PRODPR" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0125 ) //"Exibe a descri็ใo do produto associado a "
aAdd( aHlpPor, STR0126 ) //"faixa de pre็o"
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBF_DESPRD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PMBF_DESPRD" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0127  ) //"Informar o grupo do produto para o qual "
aAdd( aHlpPor, STR0128 )  //"a faixa ้ vแlida"
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBF_GRUPO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PMBF_GRUPO " + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0129 )//"Informe a descri็ใo do grupo associado เ "
aAdd( aHlpPor, STR0130  )  //"faixa de pre็o "
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBF_DESGR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PMBF_DESGR " + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0131 )  //"Informar o codigo da faixa de pre็o"
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBF_CODIGO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PMBF_CODIGO " + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0117 )  //'C๓digo da Filial'
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBL_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PMBL_FILIAL" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0131 )   //'Informar o codigo da faixa de pre็o'
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBL_CODIGO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PMBL_CODIGO " + CRLF //"Atualizado o Help do campo "


aHlpPor := {}
aAdd( aHlpPor, STR0132 ) //Informar o item da faixa
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBL_ITEM  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PMBL_ITEM  " + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0133 )  //"Informar a faixa inicial para o valor da "
aAdd( aHlpPor, STR0135 )  //"garantia estendida"
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBL_VLINI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 +  "PMBL_VLINI " + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0134 ) //"Informar a faixa final para o valor da"
aAdd( aHlpPor, STR0135 )  //"garantia estendida"
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBL_VLFIM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PMBL_VLFIM " + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor,STR0136 )  // "Informar o valor da garantia estendida"
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBL_VALOR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PMBL_VALOR " + CRLF //"Atualizado o Help do campo "

//
// Helps Tabela MBJ
//
aHlpPor := {}
aAdd( aHlpPor, STR0117 )  //'C๓digo da Filial'
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBJ_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PMBJ_FILIAL" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0137 )    //"Produto da venda com sinistro"
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBJ_PROD  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PMBJ_PROD  " + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0138 )    //"Data da ocorr๊ncia do sinistro"
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBJ_DATA  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PMBJ_DATA  " + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0139)  //"Numero do documento, cupom fiscal" 
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBJ_DOC   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PMBJ_DOC   "+ CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0140 ) //"S้rie da nota fiscal"
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBJ_SERIE ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PMBJ_SERIE " + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor,  STR0141)        //"Tipo do produto de sinistro"
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBJ_TIPO  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PMBJ_TIPO  " + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0142 )  //"Valor unitแrio do produto sinistrado"
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBJ_VALUNI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PMBJ_VALUNI" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0143 )  //"Valor total de produto sinistrado"
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBJ_VALTOT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PMBJ_VALTOT"+ CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0144) //"Produto de Garantia amarrado ao produto" 
aAdd( aHlpPor, STR0145) //"de venda" 
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBJ_GARANT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PMBJ_GARANT"+ CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0146 ) //"Numero do Titulo Gerado na SE1 quando ้"
aAdd( aHlpPor, STR0147 ) //"realizada uma devolu็ใo de produto que"
aAdd( aHlpPor, STR0148 ) //"cont้m garantia."
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBJ_NUMTIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PMBJ_NUMTIT" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0149 )  //"N๚mero de s้rie da Tabela SE1 que ้"
aAdd( aHlpPor, STR0150 )  //"gravada quando existir troca de uma"
aAdd( aHlpPor, STR0151 ) //"produto com garantia estendida."
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBJ_SERTIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PMBJ_SERTIT" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0152 )//"Admnistradora financeira que serแ gerado"
aAdd( aHlpPor, STR0153 )//"o titulo de contas a receber na troca do"
aAdd( aHlpPor, STR0154 )//"produto com garantia estendida"
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBJ_ADMIN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PMBJ_ADMIN " + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0155 ) //"N๚mero de s้rie do produto que foi"
aAdd( aHlpPor, STR0156 ) //"realizado a troca"
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBJ_NSERIE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PMBJ_NSERIE" + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0157 )  //"Item da Tabela MBJ Sinistros X"
aAdd( aHlpPor, STR0158 )  //"Seguradoras."
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PMBJ_ITEM  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PMBJ_ITEM  " + CRLF //"Atualizado o Help do campo "

//
// Helps Tabela SAE
//
aHlpPor := {}
aAdd( aHlpPor, STR0189 ) //"Flag que define se a"
aAdd( aHlpPor, STR0190 ) //"administradora ้ seguradora,"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       
aAdd( aHlpPor, STR0191 ) //"default 2-nใo"
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PAE_SEGURAD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PAE_SEGURAD" + CRLF //"Atualizado o Help do campo "

//
// Helps Tabela SB0
//
//
// Helps Tabela SB1
//
aHlpPor := {}
aAdd( aHlpPor, STR0161 ) //"Qual administradora serแ responsแvel"
aAdd( aHlpPor, STR0162 ) //"pelo tipo de garantia."
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PB1_ADMIN  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PB1_ADMIN  " + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0163 ) //"Flag que define se o produto cont้m"
aAdd( aHlpPor, STR0164 ) //"garantia estendida ou nใo."
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PB1_GARANT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PB1_GARANT " + CRLF //"Atualizado o Help do campo "

//
// Helps Tabela SBI
//
aHlpPor := {}
aAdd( aHlpPor,  STR0163)   //"Flag que define se os produtos contem'
aAdd( aHlpPor, STR0164 )  //"garantia estendida ou nใo'
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PBI_GARANT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PBI_GARANT " + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0161 )   //'Qual administradora serแ responsแvel por'
aAdd( aHlpPor, STR0162 )  //'esse tipo de garantia'
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PBI_ADMIN  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PBI_ADMIN  " + CRLF //"Atualizado o Help do campo " 

aHlpPor := {}
aAdd( aHlpPor, STR0185 )   //"Informa os dias de Garantia Estendida do " 
aAdd( aHlpPor, STR0194 )   //"Produto "
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PBI_DIASGAR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PBI_DIASGAR " + CRLF //"Atualizado o Help do campo " 


PutHelp( "PB0_DIASGAR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PB0_DIASGAR " + CRLF //"Atualizado o Help do campo " 


//B0_DIASGAR
// 
//BI_DIASGAR


//
// Helps Tabela SL2/SLR/SC6/SD2
//
aHlpPor := {}
aAdd( aHlpPor, STR0165) //"Amarra o produto de venda ao produto de" 
aAdd( aHlpPor, STR0166 ) //"garantia estendida"
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)

PutHelp( "PL2_GARANT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PL2_GARANT " + CRLF //"Atualizado o Help do campo "


PutHelp( "PLR_GARANT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PLR_GARANT " + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0186) //"Grava Validade da Garantia Estendida" 
aAdd( aHlpPor, STR0187 ) //"cadastrada no Produto no momento"      
aAdd( aHlpPor, STR0193 ) //" da venda"
aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)   

PutHelp( "PLR_VLGAPRO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PLR_VLGAPRO " + CRLF //"Atualizado o Help do campo "


PutHelp( "PL2_VLGAPRO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PL2_VLGAPRO " + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0268) //"Grava o numero do Item Garantia" 
aAdd( aHlpPor, STR0269 ) //"correspondente da tabela SL2"      

aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)   

PutHelp( "PLR_ITEMGAR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PLR_ITEMGAR " + CRLF //"Atualizado o Help do campo "

PutHelp( "PL2_ITEMGAR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PL2_ITEMGAR " + CRLF //"Atualizado o Help do campo "

PutHelp( "PC6_ITEMGAR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PC6_ITEMGAR " + CRLF //"Atualizado o Help do campo "

PutHelp( "PD2_ITEMGAR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PD2_ITEMGAR " + CRLF //"Atualizado o Help do campo "


aHlpPor := {}
aAdd( aHlpPor, STR0270) //"Grava o Orcamento Garantia" 
aAdd( aHlpPor, STR0271 ) //"correspondente da tabela SL1"      

aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)   

PutHelp( "PC6_ORCGAR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PC6_ORCGAR " + CRLF //"Atualizado o Help do campo "

PutHelp( "PD2_ORCGAR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PD2_ORCGAR " + CRLF //"Atualizado o Help do campo "


aHlpPor := {}
aAdd( aHlpPor, STR0272) //"Grava a Data de Devolu็ใo da" 
aAdd( aHlpPor, STR0253 ) //"Garantia Estendida"      

aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)   

PutHelp( "PL2_GARDEV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PL2_GARDEV " + CRLF //"Atualizado o Help do campo "

PutHelp( "PLR_GARDEV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PLR_GARDEV " + CRLF //"Atualizado o Help do campo "

//*************************************************************************

aHlpPor := {}
aAdd( aHlpPor, "Quantidade devolvida do produto Garantia") //"Quantidade Devolvida da Garantia" 

aHlpEng := aClone(aHlpPor)
aHlpSpa := aClone(aHlpPor)   

PutHelp( "PL2_QTDEDEV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PL2_QTDEDEV " + CRLF //"Atualizado o Help do campo "

PutHelp( "PLR_QTDEDEV ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + "PLR_QTDEDEV " + CRLF //"Atualizado o Help do campo "


cTexto += CRLF + STR0095 + " " + STR0167 + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"###"Helps de Campos"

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

oDlg:cToolTip := STR0168 //"Tela para M๚ltiplas Sele็๕es de Empresas/Filiais"

oDlg:cTitle   := STR0169//"Selecione a(s) Empresa(s) para Atualiza็ใo"

@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", STR0170 Size 178, 095 Of oDlg Pixel //"Empresa"
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt STR0171   Message  Size 40, 007 Pixel Of oDlg; //"Todos"###"Marca / Desmarca Todos"
on Click MarcaTodos( lChk, @aVetor, oLbx )

@ 123, 10 Button oButInv Prompt STR0172  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Inverter"
Message STR0173 Of oDlg //"Inverter Sele็ใo"

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt STR0170 Size  40, 08 Of oDlg Pixel //"Empresa"
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), cMascFil := StrTran( cMascFil, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message STR0174  Of oDlg //"Mแscara Empresa ( ?? )"
@ 123, 50 Button oButMarc Prompt STR0175    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Marcar"
Message STR0176    Of oDlg //"Marcar usando mแscara ( ?? )"
@ 123, 80 Button oButDMar Prompt STR0177 Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Desmarcar"
Message STR0178 Of oDlg //"Desmarcar usando mแscara ( ?? )"

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop STR0179  Enable Of oDlg //"Confirma a Sele็ใo"
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop STR0180 Enable Of oDlg //"Abandona a Sele็ใo"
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
ฑฑบ Programa ณ MyOpenSM0บ Autor ณ TOTVS Protheus     บ Data ณ  07/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento abertura do SM0 modo exclusivo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ MyOpenSM0  - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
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
	MsgStop( STR0181 + ; //"Nใo foi possํvel a abertura da tabela "
	IIf( lShared, STR0182, STR0183 ), STR0184 ) //"de empresas (SM0)."###"de empresas (SM0) de forma exclusiva."###"ATENวรO"
EndIf

Return lOpen     
//



