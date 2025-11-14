#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDDESC.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ UPDDESC  บ Autor ณ TOTVS Protheus     บ Data ณ  10/05/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ UPDDESC    - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function UPDDESC()

Local   aSay      := {}			//aSay
Local   aButton   := {}    		//aButton
Local   aMarcadas := {}    		//aMarcadas
Local   cTitulo   := STR0001 	//"ATUALIZACAO DE DICIONมRIOS E TABELAS"
Local   cDesc1    := STR0002 	//"Esta rotina tem como fun็ใo fazer  a atualiza็ใo  dos dicionแrios do Sistema ( SX?/SIX )"
Local   cDesc2    := STR0003 	//"Este processo deve ser executado em modo EXCLUSIVO, ou seja nใo podem haver outros"
Local   cDesc3    := STR0004 	//"usuแrios  ou  jobs utilizando  o sistema.  ษ extremamente recomendav้l  que  se  fa็a um"
Local   cDesc4    := STR0005 	//"BACKUP  dos DICIONมRIOS  e da  BASE DE DADOS antes desta atualiza็ใo, para que caso "
Local   cDesc5    := STR0006 	//"ocorra eventuais falhas, esse backup seja ser restaurado."
Local   cDesc6    := ""        	//cDesc6
Local   cDesc7    := ""         //cDesc7
Local   lOk       := .F.       	//lOk

Private oMainWnd  := NIL       	//oMainWnd
Private oProcess  := NIL        //oProcess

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
			MsgStop( STR0011, "UPDDESC" ) //"Atualiza็ใo nใo Realizada."

		EndIf

	Else
		MsgStop( STR0011, "UPDDESC" ) //"Atualiza็ใo nใo Realizada."

	EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ TOTVS Protheus     บ Data ณ  10/05/11   บฑฑ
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
Local   aInfo     := {}			// aInfo
Local   aRecnoSM0 := {}			// aRecnoSM0
Local   cAux      := ""			// cAux
Local   cFile     := ""			// cFile
Local   cFileLog  := ""			// cFileLog
Local   cMask     := STR0012 + "(*.TXT)|*.txt|" //"Arquivos Texto"
Local   cTCBuild  := "TCGetBuild"		// cTCBuild
Local   cTexto    := ""			// cTexto
Local   cTopBuild := ""			// cTopBuild
Local   lOpen     := .F.		// lOpen
Local   lRet      := .T.		// lRet
Local   nI        := 0			// nI
Local   nPos      := 0			// nPos
Local   nRecno    := 0			// nRecno
Local   nX        := 0			// nX
Local   oDlg      := NIL		// oDlg
Local   oFont     := NIL		// oFont
Local   oMemo     := NIL		// oMemo

Private aArqUpd   := {}        	// aArqUpd

Default lEnd 		:= .F.		// lEnd
Default aMarcadas 	:= {}		// aMarcadas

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
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += STR0015 + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF //"Empresa : "

			oProcess:SetRegua1( 8 )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX2         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0016 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionแrio de arquivos - "
			FSAtuSX2( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX3         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			FSAtuSX3( @cTexto )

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
			//ณAtualiza o dicionแrio SXA         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0026 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionแrio de pastas - "
			FSAtuSXA( @cTexto )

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
			//ณAtualiza o dicionแrio SX9         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0029 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionแrio de relacionamentos - "
			FSAtuSX9( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX1         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0030 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionแrio de perguntas - "
			FSAtuSX1( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza os helps                 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0031 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Helps de Campo - "
			FSAtuHlp( @cTexto )
			FSAtuHlpX1( @cTexto )

			RpcClearEnv()

		Next nI

		If MyOpenSm0(.T.)

			cAux += Replicate( "-", 128 ) + CRLF
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += STR0032 + CRLF //"LOG DA ATUALIZACAO DOS DICIONมRIOS"
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF
			cAux += STR0033 + CRLF //" Dados Ambiente"
			cAux += " --------------------"  + CRLF
			cAux += STR0034 + cEmpAnt + "/" + cFilAnt  + CRLF //" Empresa / Filial...: "
			cAux += STR0035 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF //" Nome Empresa.......: "
			cAux += STR0036 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF //" Nome Filial........: "
			cAux += STR0037 + DtoC( dDataBase )  + CRLF //" DataBase...........: "
			cAux += STR0038 + DtoC( Date() )  + " / " + Time()  + CRLF //" Data / Hora Inicio.: "
			cAux += STR0039 + GetEnvServer()  + CRLF //" Environment........: "
			cAux += STR0040 + GetSrvProfString( "StartPath", "" )  + CRLF //" StartPath..........: "
			cAux += STR0041 + GetSrvProfString( "RootPath" , "" )  + CRLF //" RootPath...........: "
			cAux += STR0042 + GetVersao(.T.)  + CRLF //" Versao.............: "
			cAux += STR0043 + __cUserId + " " +  cUserName + CRLF //" Usuario TOTVS .....: "
			cAux += STR0044 + GetComputerName() + CRLF //" Computer Name......: "

			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				cAux += " "  + CRLF
				cAux += STR0045 + CRLF //" Dados Thread"
				cAux += " --------------------"  + CRLF
				cAux += STR0046 + aInfo[nPos][1] + CRLF //" Usuario da Rede....: "
				cAux += STR0047 + aInfo[nPos][2] + CRLF //" Estacao............: "
				cAux += STR0048 + aInfo[nPos][5] + CRLF //" Programa Inicial...: "
				cAux += STR0039 + aInfo[nPos][6] + CRLF //" Environment........: "
				cAux += STR0049 + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) )  + CRLF //" Conexao............: "
			EndIf
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF

			cTexto := cAux + cTexto + CRLF

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += STR0050 + DtoC( Date() ) + " / " + Time()  + CRLF //" Data / Hora Final.: "
			cTexto += Replicate( "-", 128 ) + CRLF

			cFileLog := MemoWrite( CriaTrab( , .F. ) + ".log", cTexto )

			Define Font oFont Name "Mono AS" Size 5, 12

			Define MsDialog oDlg Title STR0051 From 3, 0 to 340, 417 Pixel //"Atualizacao concluida."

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
ฑฑบ Programa ณ FSAtuSX2 บ Autor ณ TOTVS Protheus     บ Data ณ  10/05/11   บฑฑ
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

Local aEstrut   := {} 			// aEstrut			
Local aSX2      := {} 			// aSX2
Local cAlias    := "" 			// cAlias
Local cEmpr     := "" 			// cEmpr
Local cPath     := "" 			// cPath
Local nI        := 0 			// nI
Local nJ        := 0 			// nJ

Default cTexto := ""			// cTexto

cTexto  += STR0055 + " SX2" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "X2_CHAVE"  , "X2_PATH"   	, "X2_ARQUIVO"	,"X2_NOME"  , "X2_NOMESPA"	, "X2_NOMEENG"	, 	;
             "X2_DELET"  , "X2_MODO"   	, "X2_MODOUN"	,"X2_MODOEMP", "X2_TTS"    , "X2_ROTINA"	,	;
             "X2_PYME"   , "X2_UNICO"  	, "X2_MODULO" 	}

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela MB2
//
aAdd( aSX2, { ;
	'MB2'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MB2'+cEmpr																, ; //X2_ARQUIVO
	STR0203																	, ; //X2_NOME		"Range - regra de desconto" //'Range – regra de desconto'
	STR0203																	, ; //X2_NOMESPA	"Range - regra de desconto" //'Range – regra de desconto'
	STR0203																	, ; //X2_NOMEENG	"Range - regra de desconto" //'Range – regra de desconto'
	0																		, ; //X2_DELET
	"C"																		, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
	"C"																		, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
	"C"																		, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'MB2_FILIAL+MB2_CODREG+MB2_REFGRD'										, ; //X2_UNICO
	0																		} ) //X2_MODULO

//
// Tabela MB3
//
aAdd( aSX2, { ;
	'MB3'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MB3'+cEmpr																, ; //X2_ARQUIVO
	STR0204																	, ; //X2_NOME		'EMP E FILIAIS - REGRA DESCONTO' 	 //'EMP E FILIAIS - REGRA DESCONTO'
	STR0204																	, ; //X2_NOMESPA	'EMP E FILIAIS - REGRA DESCONTO' //'EMP E FILIAIS - REGRA DESCONTO'
	STR0204																	, ; //X2_NOMEENG 	'EMP E FILIAIS - REGRA DESCONTO' //'EMP E FILIAIS - REGRA DESCONTO'
	0																		, ; //X2_DELET
	"C"																		, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
	"C"																		, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
	"C"																		, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'MB3_FILIAL+MB3_CODREG+MB3_CODEMP+MB3_CODFIL'							, ; //X2_UNICO
	0																		} ) //X2_MODULO

//
// Tabela MB4
//
aAdd( aSX2, { ;
	'MB4'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MB4'+cEmpr																, ; //X2_ARQUIVO
	STR0205																	, ; //X2_NOME		'FORMAS DE PAGTO REGRA DESCONTO' //'FORMAS DE PAGTO REGRA DESCONTO'
	STR0205																	, ; //X2_NOMESPA	'FORMAS DE PAGTO REGRA DESCONTO' //'FORMAS DE PAGTO REGRA DESCONTO'
	STR0205																	, ; //X2_NOMEENG	'FORMAS DE PAGTO REGRA DESCONTO' //'FORMAS DE PAGTO REGRA DESCONTO'
	0																		, ; //X2_DELET
	"C"																		, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
	"C"																		, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
	"C"																		, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'MB4_FILIAL+MB4_CODREG+MB4_CODFRM'										, ; //X2_UNICO
	0																		} ) //X2_MODULO

//
// Tabela MB5
//
aAdd( aSX2, { ;
	'MB5'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MB5'+cEmpr																, ; //X2_ARQUIVO
	STR0206																	, ; //X2_NOME		'CONDICAO DE PGTO REGRA DESCONT' //'CONDICAO DE PGTO REGRA DESCONT'
	STR0206																	, ; //X2_NOMESPA	'CONDICAO DE PGTO REGRA DESCONT' //'CONDICAO DE PGTO REGRA DESCONT'
	STR0206																	, ; //X2_NOMEENG	'CONDICAO DE PGTO REGRA DESCONT' //'CONDICAO DE PGTO REGRA DESCONT'
	0																		, ; //X2_DELET
	"C"																		, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
	"C"																		, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
	"C"																		, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'MB5_FILIAL+MB5_CODREG+MB5_CODPG'										, ; //X2_UNICO
	0																		} ) //X2_MODULO

//
// Tabela MB6
//
aAdd( aSX2, { ;
	'MB6'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MB6'+cEmpr																, ; //X2_ARQUIVO
	STR0207																	, ; //X2_NOME 		'ADM FINAN REGRA DESCONTO' //'ADM FINAN REGRA DESCONTO'
	STR0207																	, ; //X2_NOMESPA	'ADM FINAN REGRA DESCONTO' //'ADM FINAN REGRA DESCONTO'
	STR0207																	, ; //X2_NOMEENG	'ADM FINAN REGRA DESCONTO' //'ADM FINAN REGRA DESCONTO'
	0																		, ; //X2_DELET
	"C"																		, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
	"C"																		, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
	"C"																		, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'MB6_FILIAL+MB6_CODREG+MB6_ADMFIN'										, ; //X2_UNICO
	0																		} ) //X2_MODULO

//
// Tabela MB7
//
aAdd( aSX2, { ;
	'MB7'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MB7'+cEmpr																, ; //X2_ARQUIVO
	STR0208																	, ; //X2_NOME		'DIAS DA SEMANA REGRA DESCONTO' //'DIAS DA SEMANA REGRA DESCONTO'
	STR0208																	, ; //X2_NOMESPA	'DIAS DA SEMANA REGRA DESCONTO' //'DIAS DA SEMANA REGRA DESCONTO'
	STR0208																	, ; //X2_NOMEENG	'DIAS DA SEMANA REGRA DESCONTO' //'DIAS DA SEMANA REGRA DESCONTO'
	0																		, ; //X2_DELET
	"C"																		, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
	"C"																		, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
	"C"																		, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'MB7_FILIAL+MB7_CODREG'													, ; //X2_UNICO
	0																		} ) //X2_MODULO

//
// Tabela MB8
//
aAdd( aSX2, { ;
	'MB8'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MB8'+cEmpr																, ; //X2_ARQUIVO
	STR0209																	, ; //X2_NOME		'CATEGORIA/PRODUTO REGRA DESC ' //'CATEGORIA/PRODUTO REGRA DESC '
	STR0209																	, ; //X2_NOMESPA	'CATEGORIA/PRODUTO REGRA DESC ' //'CATEGORIA/PRODUTO REGRA DESC'
	STR0209																	, ; //X2_NOMEENG 	'CATEGORIA/PRODUTO REGRA DESC ' //'CATEGORIA/PRODUTO REGRA DESC'
	0																		, ; //X2_DELET
	"C"																		, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
	"C"																		, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
	"C"																		, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'MB8_FILIAL+MB8_CODREG+MB8_REFGRD'										, ; //X2_UNICO
	0																		} ) //X2_MODULO

//
// Tabela MEI
//
aAdd( aSX2, { ;
	'MEI'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MEI'+cEmpr																, ; //X2_ARQUIVO
	STR0211																	, ; //X2_NOME 		'Cabe็alho regra de desconto' //'Cabe็alho regra de desconto'
	STR0211																	, ; //X2_NOMESPA	'Cabe็alho regra de desconto' //'Cabe็alho regra de desconto'
	STR0211																	, ; //X2_NOMEENG 	'Cabe็alho regra de desconto' //'Cabe็alho regra de desconto'
	0																		, ; //X2_DELET
	"C"																		, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
	"C"																		, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
	"C"																		, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'MEI_FILIAL+MEI_CODREG'													, ; //X2_UNICO
	0																		} ) //X2_MODULO

//
// Tabela MEJ
//
aAdd( aSX2, { ;
	'MEJ'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MEJ'+cEmpr																, ; //X2_ARQUIVO
	STR0212																	, ; //X2_NOME		'Prioridades da  regra de desconto' //'Prioridades da  regra de desconto'
	STR0212																	, ; //X2_NOMESPA	'Prioridades da  regra de desconto' //'Prioridades da  regra de desconto'
	STR0212																	, ; //X2_NOMEENG 	'Prioridades da  regra de desconto' //'Prioridades da  regra de desconto'
	0																		, ; //X2_DELET
	"C"																		, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
	"C"																		, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
	"C"																		, ;	//X2_MODO - (C)Compartilhado ou (E)Exclusivo
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'MEJ_FILIAL+MEJ_CODREG'													, ; //X2_UNICO
	0																		} ) //X2_MODULO

//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( "SX2" )
dbSetOrder( 1 ) // SX2

For nI := 1 To Len( aSX2 )

	oProcess:IncRegua2( STR0056 ) //"Atualizando Arquivos (SX2)..."

	If !SX2->( MsSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + "/"
			cTexto += STR0057 + aSX2[nI][1] + CRLF //"Foi incluํda a tabela "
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
					cTexto += STR0058 + aSX2[nI][1] + CRLF //"Foi alterada chave unica da tabela "
		   		Else
					cTexto += STR0059 + aSX2[nI][1] + CRLF //"Foi criada   chave unica da tabela "
				EndIf
			EndIf
        
		#ELSE
             
        	If  !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), " ", "" ) == StrTran( Upper( AllTrim( aSX2[nI][12]  ) ), " ", "" ) )
				If MSFILE( aSX2[nI][1] , aSX2[nI][1] + "_UNQ"  )
			   		TcInternal( 60, aSX2[nI][1] + "|" + aSX2[nI][1] + "_UNQ" )
					cTexto += STR0058 + aSX2[nI][1] + CRLF //"Foi alterada chave unica da tabela "
		   		Else
					cTexto += STR0059 + aSX2[nI][1] + CRLF //"Foi criada   chave unica da tabela "
				EndIf
			EndIf
   
		#ENDIF   

		SX2->( MsSeek( aSX2[nI][1] ) )
		If !(PadR(AllTrim(SX2->X2_UNICO),250) == PadR(AllTrim(aSX2[nI][14]),250))
			cTexto += STR0058 + aSX2[nI][1] + CRLF //"Foi alterada chave unica da tabela "
			RecLock("SX2",.F.)
			REPLACE SX2->X2_UNICO WITH aSX2[nI][14]
			MsUnlock()
		Endif              

	EndIf

Next nI

cTexto += CRLF + STR0060 + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSX2 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX3 บ Autor ณ TOTVS Protheus     บ Data ณ  10/05/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX3 - Campos        ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX3   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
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

cTexto  += STR0055 + " SX3" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", ;
             "X3_TITULO" , "X3_TITSPA" , "X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", ;
             "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  , ;
             "X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" , ;
             "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", ;
             "X3_PICTVAR", "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"   }

//
// Tabela MB2
//
aAdd( aSX3, { ;
	'MB2'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MB2_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWSIZEFILIAL() 															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0213																	, ; //X3_TITULO		//"Filial"
	STR0213															 		, ; //X3_TITSPA		//"Filial"
	STR0213															 		, ; //X3_TITENG		//"Filial"
	STR0265												   					, ; //X3_DESCRIC   	//"Filial do sistema"
	STR0265													 				, ; //X3_DESCSPA	//"Filial do sistema"
	STR0265												  					, ; //X3_DESCENG 	//"Filial do sistema"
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
	'MB2'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MB2_CODREG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0214																	, ; //X3_TITULO		'Cod Regra' //'Cod Regra'
	STR0214																	, ; //X3_TITSPA		'Cod Regra' //'Cod Regra'
	STR0214																	, ; //X3_TITENG		'Cod Regra' //'Cod Regra'
	STR0215																	, ; //X3_DESCRIC	'Cod Regra de desconto' //'Cod Regra de desconto'
	STR0215																	, ; //X3_DESCSPA 	'Cod Regra de desconto' //'Cod Regra de desconto'
	STR0215																	, ; //X3_DESCENG	'Cod Regra de desconto' //'Cod Regra de desconto'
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
	'MB2'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MB2_REFGRD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0216																	, ; //X3_TITULO		'Ref.Grade' //'Ref.Grade'
	STR0216																	, ; //X3_TITSPA		'Ref.Grade' //'Ref.Grade'
	STR0216																	, ; //X3_TITENG		'Ref.Grade' //'Ref.Grade'
	STR0217																	, ; //X3_DESCRIC	'Referencia da Grade.' //'Referencia da Grade.'
	STR0217																	, ; //X3_DESCSPA	'Referencia da Grade.' //'Referencia da Grade.'
	STR0217																	, ; //X3_DESCENG	'Referencia da Grade.' //'Referencia da Grade.'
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
	'MB2'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MB2_VLRINI'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0218																	, ; //X3_TITULO		'Vl Inicial' //'Vl Inicial'
	STR0218																	, ; //X3_TITSPA 	'Vl Inicial' //'Vl Inicial'
	STR0218																	, ; //X3_TITENG		'Vl Inicial' //'Vl Inicial'
	STR0219																	, ; //X3_DESCRIC 	'Vl Inicial da faixa' //'Vl Inicial da faixa'
	STR0219																	, ; //X3_DESCSPA	'Vl Inicial da faixa' //'Vl Inicial da faixa'
	STR0219																	, ; //X3_DESCENG  	'Vl Inicial da faixa' //'Vl Inicial da faixa'
	'@E 999,999.99'															, ; //X3_PICTURE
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
	'MB2'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MB2_VLRFIM'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0220																	, ; //X3_TITULO 		'Vl Final' //'Vl Final'
	STR0220																	, ; //X3_TITSPA			'Vl Final' //'Vl Final'
	STR0220																	, ; //X3_TITENG			'Vl Final' //'Vl Final'
	STR0221																	, ; //X3_DESCRIC		'Vl Final da faixa'	 //'Vl Final da faixa'
	STR0221																	, ; //X3_DESCSPA		'Vl Final da faixa'	 //'Vl Final da faixa'
	STR0221																	, ; //X3_DESCENG		'Vl Final da faixa'	 //'Vl Final da faixa'
	'@E 999,999.99'															, ; //X3_PICTURE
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
	'MB2'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MB2_PDESC'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0222																	, ; //X3_TITULO 		'Perc Descont' 	//'Perc Descont'
	STR0222																	, ; //X3_TITSPA 		'Perc Descont' 	//'Perc Descont'
	STR0222																	, ; //X3_TITENG			'Perc Descont' 	//'Perc Descont'
	STR0223																	, ; //X3_DESCRIC		'Perc Desconto' //'Perc Desconto'
	STR0223																	, ; //X3_DESCSPA 		'Perc Desconto' //'Perc Desconto'
	STR0223																	, ; //X3_DESCENG  		'Perc Desconto' //'Perc Desconto'
	'@E 99.99'																, ; //X3_PICTURE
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
	'MB2'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MB2_VLRFX'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	7																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0224																	, ; //X3_TITULO //'Vl Fix Desc'
	STR0224																	, ; //X3_TITSPA //'Vl Fix Desc'
	STR0224																	, ; //X3_TITENG //'Vl Fix Desc'
	STR0225																	, ; //X3_DESCRIC //'Valor fixo Desconto'
	STR0225																	, ; //X3_DESCSPA //'Valor fixo Desconto'
	STR0225																	, ; //X3_DESCENG //'Valor fixo Desconto'
	'@E 9,999.99'															, ; //X3_PICTURE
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
	'S'																		} ) //X3_PYME

//
// Tabela MB3
//
aAdd( aSX3, { ;
	'MB3'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MB3_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWSIZEFILIAL() 															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0213																	, ; //X3_TITULO		//"Filial"
	STR0213															 		, ; //X3_TITSPA		//"Filial"
	STR0213															 		, ; //X3_TITENG		//"Filial"
	STR0265												   					, ; //X3_DESCRIC   	//"Filial do sistema"
	STR0265													 				, ; //X3_DESCSPA	//"Filial do sistema"
	STR0265												  					, ; //X3_DESCENG 	//"Filial do sistema"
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
	'MB3'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MB3_CODREG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0214																	, ; //X3_TITULO //'cod Regra'
	STR0214																	, ; //X3_TITSPA //'cod Regra'
	STR0214																	, ; //X3_TITENG //'cod Regra'
	STR0226																	, ; //X3_DESCRIC //'Codigo regra desconto'
	STR0226																	, ; //X3_DESCSPA //'Codigo regra desconto'
	STR0226																	, ; //X3_DESCENG //'Codigo regra desconto'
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
	'MB3'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MB3_CODEMP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0227																	, ; //X3_TITULO //'Cod Empresa'
	STR0227																	, ; //X3_TITSPA //'Cod Empresa'
	STR0227																	, ; //X3_TITENG //'Cod Empresa'
	STR0228																	, ; //X3_DESCRIC //'Codigo da Empresa'
	STR0228																	, ; //X3_DESCSPA //'Codigo da Empresa'
	STR0228																	, ; //X3_DESCENG //'Codigo da Empresa'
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
	'MB3'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MB3_CODFIL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWSIZEFILIAL()															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0229																	, ; //X3_TITULO //'Filial Regra'
	STR0229																	, ; //X3_TITSPA //'Filial Regra'
	STR0229																	, ; //X3_TITENG //'Filial Regra'
	STR0230																	, ; //X3_DESCRIC //'Codigo da Filial da Regra'
	STR0230																	, ; //X3_DESCSPA //'Codigo da Filial da Regra'
	STR0230																	, ; //X3_DESCENG //'Codigo da Filial da Regra'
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
// Tabela MB4
//
aAdd( aSX3, { ;
	'MB4'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MB4_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWSIZEFILIAL() 															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0213																	, ; //X3_TITULO		//"Filial"
	STR0213															 		, ; //X3_TITSPA		//"Filial"
	STR0213															 		, ; //X3_TITENG		//"Filial"
	STR0265												   					, ; //X3_DESCRIC   	//"Filial do sistema"
	STR0265													 				, ; //X3_DESCSPA	//"Filial do sistema"
	STR0265												  					, ; //X3_DESCENG 	//"Filial do sistema"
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
	'MB4'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MB4_CODREG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0214																	, ; //X3_TITULO //'Cod Regra'
	STR0214																	, ; //X3_TITSPA //'Cod Regra'
	STR0214																	, ; //X3_TITENG //'Cod Regra'
	STR0215																	, ; //X3_DESCRIC //'Cod Regra de desconto'
	STR0215																	, ; //X3_DESCSPA //'Cod Regra de desconto'
	STR0215																	, ; //X3_DESCENG //'Cod Regra de desconto'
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
	'MB4'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MB4_CODFRM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0227																	, ; //X3_TITULO //'Cod Empresa'
	STR0227																	, ; //X3_TITSPA //'Cod Empresa'
	STR0227																	, ; //X3_TITENG //'Cod Empresa'
	STR0228																	, ; //X3_DESCRIC //'Codigo da empresa'
	STR0228																	, ; //X3_DESCSPA //'Codigo da empresa'
	STR0228																	, ; //X3_DESCENG //'Codigo da empresa'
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
	'MB4'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MB4_PROPOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0231																	, ; //X3_TITULO //'Proporcional'
	STR0231																	, ; //X3_TITSPA //'Proporcional'
	STR0231																	, ; //X3_TITENG //'Proporcional'
	STR0231																	, ; //X3_DESCRIC //'Proporcional'
	STR0231																	, ; //X3_DESCSPA //'Proporcional'
	STR0231																	, ; //X3_DESCENG //'Proporcional'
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
// Tabela MB5
//
aAdd( aSX3, { ;
	'MB5'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MB5_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWSIZEFILIAL() 															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0213																	, ; //X3_TITULO		//"Filial"
	STR0213															 		, ; //X3_TITSPA		//"Filial"
	STR0213															 		, ; //X3_TITENG		//"Filial"
	STR0265												   					, ; //X3_DESCRIC   	//"Filial do sistema"
	STR0265													 				, ; //X3_DESCSPA	//"Filial do sistema"
	STR0265												  					, ; //X3_DESCENG 	//"Filial do sistema"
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
	'MB5'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MB5_CODREG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0214																	, ; //X3_TITULO //'Cod Regra'
	STR0214																	, ; //X3_TITSPA //'Cod Regra'
	STR0214																	, ; //X3_TITENG //'Cod Regra'
	STR0215																	, ; //X3_DESCRIC //'Cod Regra de Desconto'
	STR0215																	, ; //X3_DESCSPA //'Cod Regra de Desconto'
	STR0215																	, ; //X3_DESCENG //'Cod Regra de Desconto'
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
	'MB5'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MB5_CODPG'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0232																	, ; //X3_TITULO //'Cond Pagto'
	STR0232																	, ; //X3_TITSPA //'Cond Pagto'
	STR0232																	, ; //X3_TITENG //'Cond Pagto'
	STR0233																	, ; //X3_DESCRIC //'Codigo cond pagto'
	STR0233																	, ; //X3_DESCSPA //'Codigo cond pagto'
	STR0233																	, ; //X3_DESCENG //'Codigo cond pagto'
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
	'MB5'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MB5_CODFRM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0350																	, ; //X3_TITULO //'Forma Pgto'
	STR0350																	, ; //X3_TITSPA //'Forma Pgto'
	STR0350																	, ; //X3_TITENG //'Forma Pgto'
	STR0351																	, ; //X3_DESCRIC //'Forma de Pagamento'
	STR0351																	, ; //X3_DESCSPA //'Forma de Pagamento'
	STR0351																	, ; //X3_DESCENG //'Forma de Pagamento'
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
// Tabela MB6
//
aAdd( aSX3, { ;
	'MB6'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MB6_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWSIZEFILIAL() 															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0213																	, ; //X3_TITULO		//"Filial"
	STR0213															 		, ; //X3_TITSPA		//"Filial"
	STR0213															 		, ; //X3_TITENG		//"Filial"
	STR0265												   					, ; //X3_DESCRIC   	//"Filial do sistema"
	STR0265													 				, ; //X3_DESCSPA	//"Filial do sistema"
	STR0265												  					, ; //X3_DESCENG 	//"Filial do sistema"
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
	'MB6'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MB6_CODREG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0214																	, ; //X3_TITULO //'Cod Regra'
	STR0214																	, ; //X3_TITSPA //'Cod Regra'
	STR0214																	, ; //X3_TITENG //'Cod Regra'
	STR0215																	, ; //X3_DESCRIC //'Cod Regra de Desconto'
	STR0215																	, ; //X3_DESCSPA //'Cod Regra de Desconto'
	STR0215																	, ; //X3_DESCENG //'Cod Regra de Desconto'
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
	'MB6'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MB6_ADMFIN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0234																	, ; //X3_TITULO //'Administradora'
	STR0234																	, ; //X3_TITSPA //'Administradora'
	STR0234																	, ; //X3_TITENG //'Administradora'
	STR0235																	, ; //X3_DESCRIC //'Administradora financeira'
	STR0235																	, ; //X3_DESCSPA //'Administradora financeira'
	STR0235																	, ; //X3_DESCENG //'Administradora financeira'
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
// Tabela MB7
//
aAdd( aSX3, { ;
	'MB7'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MB7_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWSIZEFILIAL() 															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0213																	, ; //X3_TITULO		//"Filial"
	STR0213															 		, ; //X3_TITSPA		//"Filial"
	STR0213															 		, ; //X3_TITENG		//"Filial"
	STR0265												   					, ; //X3_DESCRIC   	//"Filial do sistema"
	STR0265													 				, ; //X3_DESCSPA	//"Filial do sistema"
	STR0265												  					, ; //X3_DESCENG 	//"Filial do sistema"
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
	'MB7'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MB7_CODREG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0214																	, ; //X3_TITULO //'Cod Regra'
	STR0214																	, ; //X3_TITSPA //'Cod Regra'
	STR0214																	, ; //X3_TITENG //'Cod Regra'
	STR0236																	, ; //X3_DESCRIC //'Codigo da Regra'
	STR0236																	, ; //X3_DESCSPA //'Codigo da Regra'
	STR0236																	, ; //X3_DESCENG //'Codigo da Regra'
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
	'MB7'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MB7_HRDOMI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0237																	, ; //X3_TITULO //'Dom Hr Inici'
	STR0237																	, ; //X3_TITSPA //'Dom Hr Inici'
	STR0237																	, ; //X3_TITENG //'Dom Hr Inici'
	STR0238																	, ; //X3_DESCRIC //'Domingo hora de inicio'
	STR0238																	, ; //X3_DESCSPA //'Domingo hora de inicio'
	STR0238																	, ; //X3_DESCENG //'Domingo hora de inicio'
	'99:99'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"00:00"'																, ; //X3_RELACAO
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
	'MB7'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MB7_HRDOMF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0239																	, ; //X3_TITULO //'Dom Hr Fim'
	STR0239																	, ; //X3_TITSPA //'Dom Hr Fim'
	STR0239																	, ; //X3_TITENG //'Dom Hr Fim'
	STR0240																	, ; //X3_DESCRIC //'Domingo hora fim'
	STR0240																	, ; //X3_DESCSPA //'Domingo hora fim'
	STR0240																	, ; //X3_DESCENG //'Domingo hora fim'
	'99:99'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"00:00"'																, ; //X3_RELACAO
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
	'MB7'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MB7_HRSEGI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0241																	, ; //X3_TITULO //'Seg Hr Inic'
	STR0241																	, ; //X3_TITSPA //'Seg Hr Inic'
	STR0241																	, ; //X3_TITENG //'Seg Hr Inic'
	STR0242																	, ; //X3_DESCRIC //'Segunda hora inicio'
	STR0242																	, ; //X3_DESCSPA //'Segunda hora inicio'
	STR0242																	, ; //X3_DESCENG //'Segunda hora inicio'
	'99:99'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"00:00"'																, ; //X3_RELACAO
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
	'MB7'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MB7_HRSEGF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0243																	, ; //X3_TITULO //'Seg Hr Fim'
	STR0243																	, ; //X3_TITSPA //'Seg Hr Fim'
	STR0243																	, ; //X3_TITENG //'Seg Hr Fim'
	STR0244																	, ; //X3_DESCRIC //'Segunda hora fim'
	STR0244																	, ; //X3_DESCSPA //'Segunda hora fim'
	STR0244																	, ; //X3_DESCENG //'Segunda hora fim'
	'99:99'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"00:00"'																, ; //X3_RELACAO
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
	'MB7'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MB7_HRTERI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0245																	, ; //X3_TITULO //'Terc Hr Inic'
	STR0245																	, ; //X3_TITSPA //'Terc Hr Inic'
	STR0245																	, ; //X3_TITENG //'Terc Hr Inic'
	STR0246																	, ; //X3_DESCRIC //'Terca hora inicio'
	STR0246																	, ; //X3_DESCSPA //'Terca hora inicio'
	STR0246																	, ; //X3_DESCENG //'Terca hora inicio'
	'99:99'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"00:00"'																, ; //X3_RELACAO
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
	'MB7'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'MB7_HRTERF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0247																	, ; //X3_TITULO //'Terc Hr Fim'
	STR0247																	, ; //X3_TITSPA //'Terc Hr Fim'
	STR0247																	, ; //X3_TITENG //'Terc Hr Fim'
	STR0248																	, ; //X3_DESCRIC //'Terca Hora fim'
	STR0248																	, ; //X3_DESCSPA //'Terca Hora fim'
	STR0248																	, ; //X3_DESCENG //'Terca Hora fim'
	'99:99'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"00:00"'																, ; //X3_RELACAO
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
	'MB7'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'MB7_HRQUAI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0249																	, ; //X3_TITULO //'Qua Hr Inic'
	STR0249																	, ; //X3_TITSPA //'Qua Hr Inic'
	STR0249																	, ; //X3_TITENG //'Qua Hr Inic'
	STR0250																	, ; //X3_DESCRIC //'Quarta hora inicio'
	STR0250																	, ; //X3_DESCSPA //'Quarta hora inicio'
	STR0250																	, ; //X3_DESCENG //'Quarta hora inicio'
	'99:99'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"00:00"'																, ; //X3_RELACAO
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
	'MB7'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'MB7_HRQUAF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0251																	, ; //X3_TITULO //'Qua Hr Fim'
	STR0251																	, ; //X3_TITSPA //'Qua Hr Fim'
	STR0251																	, ; //X3_TITENG //'Qua Hr Fim'
	STR0252																	, ; //X3_DESCRIC //'Quarta hora fim'
	STR0252																	, ; //X3_DESCSPA //'Quarta hora fim'
	STR0252																	, ; //X3_DESCENG //'Quarta hora fim'
	'99:99'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"00:00"'																, ; //X3_RELACAO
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
	'MB7'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'MB7_HRQUII'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0253																	, ; //X3_TITULO //'Quin Hr Inic'
	STR0253																	, ; //X3_TITSPA //'Quin Hr Inic'
	STR0253																	, ; //X3_TITENG //'Quin Hr Inic'
	STR0254																	, ; //X3_DESCRIC //'Quinta hora Inicio'
	STR0254																	, ; //X3_DESCSPA //'Quinta hora Inicio'
	STR0254																	, ; //X3_DESCENG //'Quinta hora Inicio'
	'99:99'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"00:00"'																, ; //X3_RELACAO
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
	'MB7'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'MB7_HRQUIF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0255																	, ; //X3_TITULO //'Qui Hr Fim'
	STR0255																	, ; //X3_TITSPA //'Qui Hr Fim'
	STR0255																	, ; //X3_TITENG //'Qui Hr Fim'
	STR0256																	, ; //X3_DESCRIC //'Qui Hora fim'
	STR0256																	, ; //X3_DESCSPA //'Qui Hora fim'
	STR0256																	, ; //X3_DESCENG //'Qui Hora fim'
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
	'MB7'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'MB7_HRSEXI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0257																	, ; //X3_TITULO //'Sex Hr Inic'
	STR0257																	, ; //X3_TITSPA //'Sex Hr Inic'
	STR0257																	, ; //X3_TITENG //'Sex Hr Inic'
	STR0258																	, ; //X3_DESCRIC //'Sexta Hora inicio'
	STR0258																	, ; //X3_DESCSPA //'Sexta Hora inicio'
	STR0258																	, ; //X3_DESCENG //'Sexta Hora inicio'
	'99:99'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"00:00"'																, ; //X3_RELACAO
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
	'MB7'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'MB7_HRSEXF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0259																	, ; //X3_TITULO //'Sex Hr Fim'
	STR0259																	, ; //X3_TITSPA //'Sex Hr Fim'
	STR0259																	, ; //X3_TITENG //'Sex Hr Fim'
	STR0260																	, ; //X3_DESCRIC //'Sexta hora fim'
	STR0260																	, ; //X3_DESCSPA //'Sexta hora fim'
	STR0260																	, ; //X3_DESCENG //'Sexta hora fim'
	'99:99'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"00:00"'																, ; //X3_RELACAO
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
	'MB7'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'MB7_HRSABI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0261																	, ; //X3_TITULO //'Sab Hr Inici'
	STR0261																	, ; //X3_TITSPA //'Sab Hr Inici'
	STR0261																	, ; //X3_TITENG //'Sab Hr Inici'
	STR0262																	, ; //X3_DESCRIC //'Sabado hora inicio'
	STR0262																	, ; //X3_DESCSPA //'Sabado hora inicio'
	STR0262																	, ; //X3_DESCENG //'Sabado hora inicio'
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
	'MB7'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'MB7_HRSABF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0263																	, ; //X3_TITULO //'Sab Hr Fim'
	STR0263																	, ; //X3_TITSPA //'Sab Hr Fim'
	STR0263																	, ; //X3_TITENG //'Sab Hr Fim'
	STR0264																	, ; //X3_DESCRIC //'Sabado hora fim'
	STR0264																	, ; //X3_DESCSPA //'Sabado hora fim'
	STR0264																	, ; //X3_DESCENG //'Sabado hora fim'
	'99:99'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"00:00"'																, ; //X3_RELACAO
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

//----------------------------------------------------------------------------------------------------------
// Tabela MB8
//
aAdd( aSX3, { ;
	'MB8'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MB8_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWSIZEFILIAL()															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0213																	, ; //X3_TITULO		//"Filial"
	STR0213															 		, ; //X3_TITSPA		//"Filial"
	STR0213															 		, ; //X3_TITENG		//"Filial"
	STR0265												   					, ; //X3_DESCRIC   	//"Filial do sistema"
	STR0265													 				, ; //X3_DESCSPA	//"Filial do sistema"
	STR0265												  					, ; //X3_DESCENG 	//"Filial do sistema"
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
	'MB8'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MB8_CODREG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0214																	, ; //X3_TITULO //'Cod Regra'
	STR0214																	, ; //X3_TITSPA //'Cod Regra'
	STR0214																	, ; //X3_TITENG //'Cod Regra'
	STR0266																	, ; //X3_DESCRIC //'Codigo da regra de descon'
	STR0266																	, ; //X3_DESCSPA //'Codigo da regra de descon'
	STR0266																	, ; //X3_DESCENG //'Codigo da regra de descon'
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
	'U'																		, ; //X3_PROPRI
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
	'MB8'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MB8_REFGRD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0216																	, ; //X3_TITULO //'Ref.Grade'
	STR0216																	, ; //X3_TITSPA //'Ref.Grade'
	STR0216																	, ; //X3_TITENG //'Ref.Grade'
	STR0217																	, ; //X3_DESCRIC //'Referencia da Grade.'
	STR0217																	, ; //X3_DESCSPA //'Referencia da Grade.'
	STR0217																	, ; //X3_DESCENG //'Referencia da Grade.'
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
	'MB8'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MB8_CODPRO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0267																	, ; //X3_TITULO //'Produto'
	STR0267																	, ; //X3_TITSPA //'Produto'
	STR0267																	, ; //X3_TITENG //'Produto'
	STR0268																	, ; //X3_DESCRIC //'Codigo de produto'
	STR0268																	, ; //X3_DESCSPA //'Codigo de produto'
	STR0268																	, ; //X3_DESCENG //'Codigo de produto'
	'@!'																	, ; //X3_PICTURE
	'Vazio().Or.ExistCpo("SB1")'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SB1'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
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
	'MB8'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MB8_DESPRO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0269																	, ; //X3_TITULO //'Desc Prod'
	STR0269																	, ; //X3_TITSPA //'Desc Prod'
	STR0269																	, ; //X3_TITENG //'Desc Prod'
	STR0270																	, ; //X3_DESCRIC //'Descricao Produto'
	STR0270																	, ; //X3_DESCSPA //'Descricao Produto'
	STR0270																	, ; //X3_DESCENG //'Descricao Produto'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'IF(!INCLUI,POSICIONE("SB1",1,XFILIAL("SB1")+MB8->MB8_CODPRO,"B1_DESC"),"")', ; //X3_RELACAO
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
	'Posicione("SB1",1,xFilial("SB1")+MB8->MB8_CODPRO,"B1_DESC")'			, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MB8'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MB8_CATEGO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0271																	, ; //X3_TITULO //'Categoria'
	STR0271																	, ; //X3_TITSPA //'Categoria'
	STR0271																	, ; //X3_TITENG //'Categoria'
	STR0272																	, ; //X3_DESCRIC //'Codigo da categoria'
	STR0272																	, ; //X3_DESCSPA //'Codigo da categoria'
	STR0272																	, ; //X3_DESCENG //'Codigo da categoria'
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("ACU")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'ACU'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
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
	'MB8'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MB8_DESCPR'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0273																	, ; //X3_TITULO //'Percentual'
	STR0273																	, ; //X3_TITSPA //'Percentual'
	STR0273																	, ; //X3_TITENG //'Percentual'
	STR0274																	, ; //X3_DESCRIC //'Percentual de desconto'
	STR0274																	, ; //X3_DESCSPA //'Percentual de desconto'
	STR0274																	, ; //X3_DESCENG //'Percentual de desconto'
	'@E 99.99'																, ; //X3_PICTURE
	'POSITIVO()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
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
	'MB8'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'MB8_DESCVL'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	7																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0275																	, ; //X3_TITULO //'Val.Desc'
	STR0275																	, ; //X3_TITSPA //'Val.Desc'
	STR0275																	, ; //X3_TITENG //'Val.Desc'
	STR0276																	, ; //X3_DESCRIC //'Valor do desconto'
	STR0276																	, ; //X3_DESCSPA //'Valor do desconto'
	STR0276																	, ; //X3_DESCENG //'Valor do desconto'
	'@E 9,999.99'															, ; //X3_PICTURE
	'POSITIVO()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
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
	'MB8'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'MB8_GRUPO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0277																	, ; //X3_TITULO //'Grupo'
	STR0277																	, ; //X3_TITSPA //'Grupo'
	STR0277																	, ; //X3_TITENG //'Grupo'
	STR0278																	, ; //X3_DESCRIC //'Codigo grupo de produto'
	STR0278																	, ; //X3_DESCSPA //'Codigo grupo de produto'
	STR0278																	, ; //X3_DESCENG //'Codigo grupo de produto'
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("SBM")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SBM'																	, ; //X3_F3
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
// Tabela MEI
//
aAdd( aSX3, { ;
	'MEI'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MEI_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWSIZEFILIAL()															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0213																	, ; //X3_TITULO		//"Filial"
	STR0213															 		, ; //X3_TITSPA		//"Filial"
	STR0213															 		, ; //X3_TITENG		//"Filial"
	STR0265												   					, ; //X3_DESCRIC   	//"Filial do sistema"
	STR0265													 				, ; //X3_DESCSPA	//"Filial do sistema"
	STR0265												  					, ; //X3_DESCENG 	//"Filial do sistema"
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
	'MEI'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MEI_CODREG'															, ; //X3_CAMPO	
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0279																	, ; //X3_TITULO //'Cod. Regra'
	STR0279														   			, ; //X3_TITSPA
	STR0279															   		, ; //X3_TITENG
	STR0236																	, ; //X3_DESCRIC //'Codigo da Regra'
	STR0236											   						, ; //X3_DESCSPA
	STR0236															   		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistChav("MEI")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)					, ; //X3_USADO
	'GETSX8NUM("MEI","MEI_CODREG")'											, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(131) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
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
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEI'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MEI_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0280																	, ; //X3_TITULO //'Descricao'
	STR0280													 				, ; //X3_TITSPA
	STR0280																	, ; //X3_TITENG
	STR0280																	, ; //X3_DESCRIC //'Descricao'
	STR0280																	, ; //X3_DESCSPA
	STR0280														  			, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Texto()'																, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(155) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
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
	'MEI'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MEI_CODCLI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0281																	, ; //X3_TITULO //'Cliente'
	STR0281																	, ; //X3_TITSPA
	STR0281																	, ; //X3_TITENG
	STR0282																	, ; //X3_DESCRIC //'Codigo do Cliente'
	STR0282																	, ; //X3_DESCSPA
	STR0282													   				, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio().Or.ExistCpo("SA1",M->MEI_CODCLI+RTRIM(M->MEI_LOJA),,,,!EMPTY(M->MEI_LOJA))', ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SA1'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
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
	'MEI'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MEI_LOJA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0283																	, ; //X3_TITULO //'Loja'
	STR0283															  		, ; //X3_TITSPA
	STR0283																	, ; //X3_TITENG
	STR0284																	, ; //X3_DESCRIC //'Loja do Cliente'
	STR0284																	, ; //X3_DESCSPA
	STR0284																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio().Or.ExistCpo("SA1",M->MEI_CODCLI+M->MEI_LOJA)'					, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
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
	'MEI'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MEI_NOME'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0285																	, ; //X3_TITULO //'Nome'
	STR0285														   			, ; //X3_TITSPA
	STR0285																	, ; //X3_TITENG
	STR0285																	, ; //X3_DESCRIC //'Nome'
	STR0285															   		, ; //X3_DESCSPA
	STR0285																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'IF(!INCLUI,Posicione("SA1",1,xFilial("SA1")+MEI->MEI_CODCLI+MEI->MEI_LOJA,"A1_NOME"),"")', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(154) + Chr(192)														, ; //X3_RESERV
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
	'Posicione("SA1",1,xFilial("SA1")+MEI->MEI_CODCLI+MEI->MEI_LOJA,"A1_NOME")'	, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEI'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MEI_CODTAB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0286																	, ; //X3_TITULO //'Tabela Prec.'
	STR0286																	, ; //X3_TITSPA
	STR0286														 			, ; //X3_TITENG
	STR0287																	, ; //X3_DESCRIC //'Tabela de Precos'
	STR0287													   				, ; //X3_DESCSPA
	STR0287														 			, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio().Or.ExistCpo("DA0")'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DA0'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEI'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'MEI_CONDPG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0288																	, ; //X3_TITULO //'Cond.Pagto'
	STR0288															   		, ; //X3_TITSPA
	STR0288																	, ; //X3_TITENG
	STR0289																	, ; //X3_DESCRIC //'Condi็ใo de pagamento'
	STR0289													  				, ; //X3_DESCSPA
	STR0289														 			, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio().Or.ExistCpo("SE4")'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SE4'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEI'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'MEI_FORMPG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0290																	, ; //X3_TITULO //'Form.Pagto'
	STR0290														  			, ; //X3_TITSPA
	STR0290														  			, ; //X3_TITENG
	STR0291																	, ; //X3_DESCRIC //'Forma de Pagamento'
	STR0291														  			, ; //X3_DESCSPA
	STR0291														 			, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio().Or.ExistCpo("SX5","24"+M->MEI_FORMPG)'							, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'24'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEI'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'MEI_FAIXA'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0292																	, ; //X3_TITULO //'Faixa de Vlr'
	STR0292													  				, ; //X3_TITSPA
	STR0292														  			, ; //X3_TITENG
	STR0293																	, ; //X3_DESCRIC //'Valor do Documento'
	STR0293											  			 			, ; //X3_DESCSPA
	STR0293																	, ; //X3_DESCENG
	'@e 999,999,999.99'														, ; //X3_PICTURE
	'Positivo()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(154) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEI'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'MEI_MOEDA'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0294																	, ; //X3_TITULO //'Moeda'
	STR0294																	, ; //X3_TITSPA
	STR0294																	, ; //X3_TITENG
	STR0295																	, ; //X3_DESCRIC //'Moeda do Valor do Doc.'
	STR0295													  				, ; //X3_DESCSPA
	STR0295												  					, ; //X3_DESCENG
	'99'																	, ; //X3_PICTURE
	'Positivo()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(131) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEI'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'MEI_PERDES'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0296																	, ; //X3_TITULO //'% Desconto'
	STR0296														 			, ; //X3_TITSPA
	STR0296																	, ; //X3_TITENG
	STR0296																	, ; //X3_DESCRIC //'% Desconto'
	STR0296														  			, ; //X3_DESCSPA
	STR0296														   			, ; //X3_DESCENG
	'@e 999.99'																, ; //X3_PICTURE
	'Positivo()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(154) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEI'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'MEI_CFAIXA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0297																	, ; //X3_TITULO //'Faixa'
	STR0297															   		, ; //X3_TITSPA
	STR0297																	, ; //X3_TITENG
	STR0298																	, ; //X3_DESCRIC //'Faixa de Valor'
	STR0298												   					, ; //X3_DESCSPA
	STR0298																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEI'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'MEI_TPHORA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0299																	, ; //X3_TITULO //'Tipo horario'
	STR0299																	, ; //X3_TITSPA //'Tipo horario'
	STR0299															   		, ; //X3_TITENG
	STR0299																	, ; //X3_DESCRIC //'Tipo horario'
	STR0299																	, ; //X3_DESCSPA //'Tipo horario'
	STR0299															   		, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(131) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0300																	, ; //X3_CBOX //'1=Unico;2=Recorrente'
	STR0300																	, ; //X3_CBOXSPA
	STR0300																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEI'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'MEI_HORADE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0301																	, ; //X3_TITULO //'Hora Inicial'
	STR0301																	, ; //X3_TITSPA //'Hora Inicial'
	STR0301													   				, ; //X3_TITENG
	STR0301																	, ; //X3_DESCRIC //'Hora Inicial'
	STR0301																	, ; //X3_DESCSPA //'Hora Inicial'
	STR0301														  			, ; //X3_DESCENG
	'99:99'																	, ; //X3_PICTURE
	'AtVldHora(M->MEI_HORADE)'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"00:00"'																, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(131) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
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
	'MEI'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'MEI_HORATE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0302																	, ; //X3_TITULO //'Hora Final'
	STR0302																	, ; //X3_TITSPA //'Hora Final'
	STR0302																	, ; //X3_TITENG
	STR0302																	, ; //X3_DESCRIC //'Hora Final'
	STR0302																	, ; //X3_DESCSPA //'Hora Final'
	STR0302														  			, ; //X3_DESCENG
	'99:99'																	, ; //X3_PICTURE
	'AtVldHora(M->MEI_HORATE)'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"23:59"'																, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(131) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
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
	'MEI'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'MEI_DATDE'																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0303																	, ; //X3_TITULO //'Data Inicial'
	STR0303														   			, ; //X3_TITSPA
	STR0303																	, ; //X3_TITENG
	STR0303																	, ; //X3_DESCRIC //'Data Inicial'
	STR0303													   				, ; //X3_DESCSPA
	STR0303														   			, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'DDATABASE'																, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(131) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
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
	'MEI'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'MEI_DATATE'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0304																	, ; //X3_TITULO //'Data Final'
	STR0304															 		, ; //X3_TITSPA
	STR0304															  		, ; //X3_TITENG
	STR0304																	, ; //X3_DESCRIC //'Data Final'
	STR0304															   		, ; //X3_DESCSPA
	STR0304															  		, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'DDATABASE'																, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(131) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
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
	'MEI'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'MEI_GRPVEN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0305																	, ; //X3_TITULO //'Grp.Clientes'
	STR0305																	, ; //X3_TITSPA //'Grp.Clientes'
	STR0305														   			, ; //X3_TITENG
	STR0306																	, ; //X3_DESCRIC //'Grupo de Clientes'
	STR0306														    		, ; //X3_DESCSPA //'Grupo de Clientes'
	STR0306													   				, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Vazio() .Or. ExistCpo( "ACY" )'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'ACY'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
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
	'MEI'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'MEI_TPIMPD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0307																	, ; //X3_TITULO //'Tipo'
	STR0307																	, ; //X3_TITSPA //'Tipo'
	STR0307																	, ; //X3_TITENG //'Tipo'
	STR0308																	, ; //X3_DESCRIC //'Tipo Impressao Des'
	STR0308																	, ; //X3_DESCSPA //'Tipo Impressao Des'
	STR0308																	, ; //X3_DESCENG //'Tipo Impressao Des'
	'@!'																	, ; //X3_PICTURE
	'LJ3021VlTp() .AND. Pertence("IT")'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"I"'																	, ; //X3_RELACAO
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
	'LJ3021MdFolder()'														, ; //X3_VLDUSER
	'I=Item;T=Total'														, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEI'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'MEI_DESFUN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0309																	, ; //X3_TITULO //'Funcionario'
	STR0309																	, ; //X3_TITSPA //'Funcionario'
	STR0309																	, ; //X3_TITENG //'Funcionario'
	STR0310																	, ; //X3_DESCRIC //'Regra para o funcionario'
	STR0310																	, ; //X3_DESCSPA //'Regra para o funcionario'
	STR0310																	, ; //X3_DESCENG //'Regra para o funcionario'
	'@!'																	, ; //X3_PICTURE
	'Pertence("SNE")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"N"'																	, ; //X3_RELACAO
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
	STR0311																	, ; //X3_CBOX //'S=Sim;N=Nao;E=Exclusiva'
	STR0311																	, ; //X3_CBOXSPA //'S=Sim;N=Nao;E=Exclusiva'
	STR0311																	, ; //X3_CBOXENG //'S=Sim;N=Nao;E=Exclusiva'
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEI'																	, ; //X3_ARQUIVO
	'22'																	, ; //X3_ORDEM
	'MEI_PRDMOS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0312																	, ; //X3_TITULO //'Mostruario'
	STR0312																	, ; //X3_TITSPA //'Mostruario'
	STR0312																	, ; //X3_TITENG //'Mostruario'
	STR0313																	, ; //X3_DESCRIC //'Desconto mostruario'
	STR0313																	, ; //X3_DESCSPA //'Desconto mostruario'
	STR0313																	, ; //X3_DESCENG //'Desconto mostruario'
	'@!'																	, ; //X3_PICTURE
	'Pertence("SN")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"N"'																	, ; //X3_RELACAO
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
	STR0314																	, ; //X3_CBOX //'S=SIm;N=Nao'
	STR0314																	, ; //X3_CBOXSPA //'S=SIm;N=Nao'
	STR0314																	, ; //X3_CBOXENG //'S=SIm;N=Nao'
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEI'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'MEI_PRDSLD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0315																	, ; //X3_TITULO //'Saldao'
	STR0315																	, ; //X3_TITSPA //'Saldao'
	STR0315																	, ; //X3_TITENG //'Saldao'
	STR0316																	, ; //X3_DESCRIC //'Desconto no Saldao'
	STR0316																	, ; //X3_DESCSPA //'Desconto no Saldao'
	STR0316																	, ; //X3_DESCENG //'Desconto no Saldao'
	'@!'																	, ; //X3_PICTURE
	'Pertence("SN")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"N"'																	, ; //X3_RELACAO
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
	STR0314																	, ; //X3_CBOX 		//'S=Sim;N=Nao'
	STR0314																	, ; //X3_CBOXSPA 	//'S=Sim;N=Nao'
	STR0314																	, ; //X3_CBOXENG 	//'S=Sim;N=Nao'
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEI'																	, ; //X3_ARQUIVO
	'24'																	, ; //X3_ORDEM
	'MEI_ACUMUL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0317																	, ; //X3_TITULO //'Acumulativa'
	STR0317																	, ; //X3_TITSPA //'Acumulativa'
	STR0317																	, ; //X3_TITENG //'Acumulativa'
	STR0318																	, ; //X3_DESCRIC //'Acumula com outro regra'
	STR0318																	, ; //X3_DESCSPA //'Acumula com outro regra'
	STR0318																	, ; //X3_DESCENG //'Acumula com outro regra'
	'@!'																	, ; //X3_PICTURE
	'Pertence("SN")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"N"'																	, ; //X3_RELACAO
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
	STR0314																	, ; //X3_CBOX //'S=SIm;N=Nao'
	STR0314																	, ; //X3_CBOXSPA //'S=SIm;N=Nao'
	STR0314																	, ; //X3_CBOXENG //'S=SIm;N=Nao'
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEI'																	, ; //X3_ARQUIVO
	'25'																	, ; //X3_ORDEM
	'MEI_ATIVA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0319																	, ; //X3_TITULO //'Ativo'
	STR0319																	, ; //X3_TITSPA //'Ativo'
	STR0319																	, ; //X3_TITENG //'Ativo'
	STR0320																	, ; //X3_DESCRIC //'Regra Ativa , 1=SIM e 2=NAO'
	STR0320																	, ; //X3_DESCSPA //'Regra Ativa , 1=SIM e 2=NAO'
	STR0320																	, ; //X3_DESCENG //'Regra Ativa , 1=SIM e 2=NAO'
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0321																	, ; //X3_CBOX //'1=SIm;2=Nao'
	STR0321																	, ; //X3_CBOXSPA //'1=SIm;2=Nao'
	STR0321																	, ; //X3_CBOXENG //'1=SIm;2=Nao'
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
	
	
//
// Tabela MEJ
//
aAdd( aSX3, { ;
	'MEJ'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MEJ_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWSIZEFILIAL()															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0213																	, ; //X3_TITULO		//"Filial"
	STR0213															 		, ; //X3_TITSPA		//"Filial"
	STR0213															 		, ; //X3_TITENG		//"Filial"
	STR0265												   					, ; //X3_DESCRIC   	//"Filial do sistema"
	STR0265													 				, ; //X3_DESCSPA	//"Filial do sistema"
	STR0265												  					, ; //X3_DESCENG 	//"Filial do sistema"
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
	'MEJ'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MEJ_PRINUM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0322																	, ; //X3_TITULO //'Num. Priorid'
	STR0322																	, ; //X3_TITSPA //'Num. Priorid'
	STR0322																	, ; //X3_TITENG //'Num. Priorid'
	STR0323																	, ; //X3_DESCRIC //'Numero de prioridade'
	STR0323																	, ; //X3_DESCSPA //'Numero de prioridade'
	STR0323																	, ; //X3_DESCENG //'Numero de prioridade'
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
	'MEJ'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MEJ_CODREG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0324																	, ; //X3_TITULO //'Cod.Regra'
	STR0324																	, ; //X3_TITSPA //'Cod.Regra'
	STR0324																	, ; //X3_TITENG //'Cod.Regra'
	STR0236																	, ; //X3_DESCRIC //'Codigo da Regra'
	STR0236																	, ; //X3_DESCSPA //'Codigo da Regra'
	STR0236																	, ; //X3_DESCENG //'Codigo da Regra'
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
	'S'																		, ; //X3_TRIGGER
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
	'MEJ'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MEJ_DESC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0325																	, ; //X3_TITULO //'Desc Regra'
	STR0325																	, ; //X3_TITSPA //'Desc Regra'
	STR0325																	, ; //X3_TITENG //'Desc Regra'
	STR0325																	, ; //X3_DESCRIC //'Desc Regra'
	STR0325																	, ; //X3_DESCSPA //'Desc Regra'
	STR0325																	, ; //X3_DESCENG //'Desc Regra'
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'Posicione("MEI",1,xFilial("MEI")+MEJ->MEJ_CODREG,"MEI_DESCRI")'		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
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
	'Posicione("MEI",1,xFilial("MEI")+MEJ->MEJ_CODREG,"MEI_DESCRI")'		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEJ'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MEJ_DATEDE'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0326																	, ; //X3_TITULO //'Data Inicio'
	STR0326																	, ; //X3_TITSPA //'Data Inicio'
	STR0326																	, ; //X3_TITENG //'Data Inicio'
	STR0326																	, ; //X3_DESCRIC //'Data Inicio'
	STR0326																	, ; //X3_DESCSPA //'Data Inicio'
	STR0326																	, ; //X3_DESCENG //'Data Inicio'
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
	'MEJ'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MEJ_DATATE'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0327																	, ; //X3_TITULO //'Data Fim'
	STR0327																	, ; //X3_TITSPA //'Data Fim'
	STR0327																	, ; //X3_TITENG //'Data Fim'
	STR0327																	, ; //X3_DESCRIC //'Data Fim'
	STR0327																	, ; //X3_DESCSPA //'Data Fim'
	STR0327																	, ; //X3_DESCENG //'Data Fim'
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
	'MEJ'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MEJ_ACUMUL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0328																	, ; //X3_TITULO //'Acumula'
	STR0328																	, ; //X3_TITSPA //'Acumula'
	STR0328																	, ; //X3_TITENG //'Acumula'
	STR0328																	, ; //X3_DESCRIC //'Acumula'
	STR0328																	, ; //X3_DESCSPA //'Acumula'
	STR0328																	, ; //X3_DESCENG //'Acumula'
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
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	'Pertence("SN")'														, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

////// SA1



cOrdem := 'Z1'

SX3->(DbSetOrder(1))

If             SX3->(DbSeek('SA1'))

   While SX3->(!Eof() .And. SX3->X3_ARQUIVO=='SA1')

                cOrdem:=SX3->X3_ORDEM

                SX3->(DbSkip())

   EndDo

   cOrdem := Soma1(cOrdem,Len(SX3->X3_ORDEM))

EndIf

aAdd( aSX3, { ;
	'SA1'																	, ; //X3_ARQUIVO
	 cOrdem																	, ; //X3_ORDEM
	'A1_CLIFUN'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0329																	, ; //X3_TITULO //'Funcionแrio'
	STR0329																	, ; //X3_TITSPA //'Funcionแrio'
	STR0329																	, ; //X3_TITENG //'Funcionแrio'
	STR0330																	, ; //X3_DESCRIC //'Cliente funcionแrio'
	STR0330																	, ; //X3_DESCSPA //'Cliente funcionแrio'
	STR0330																	, ; //X3_DESCENG //'Cliente funcionแrio'
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'																		, ; //X3_VALID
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
	''																		, ; //X3_VLDUSER
	STR0321																	, ; //X3_CBOX 		//'1=SIm;2=Nao'
	STR0321																	, ; //X3_CBOXSPA //'1=SIm;2=Nao'
	STR0321																	, ; //X3_CBOXENG //'1=SIm;2=Nao'
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

	
cOrdem := 'Z1'

SX3->(DbSetOrder(1))

If             SX3->(DbSeek('SA1'))

   While SX3->(!Eof() .And. SX3->X3_ARQUIVO=='SA1')

                cOrdem:=SX3->X3_ORDEM

                SX3->(DbSkip())

   EndDo

   cOrdem := Soma1(cOrdem,Len(SX3->X3_ORDEM))

EndIf	
	
aAdd( aSX3, { ;
	'SA1'																, ; //X3_ARQUIVO
	 cOrdem																, ; //X3_ORDEM
	'A1_MATFUN'															, ; //X3_CAMPO
	'C'																	, ; //X3_TIPO
	6																	, ; //X3_TAMANHO
	0																	, ; //X3_DECIMAL
	STR0331																, ; //X3_TITULO //'Matrํcula'
	STR0331																, ; //X3_TITSPA //'Matrํcula'
	STR0331																, ; //X3_TITENG //'Matrํcula'
	STR0332																, ; //X3_DESCRIC //'Matrํcula do usuแrio'
	STR0332																, ; //X3_DESCSPA //'Matrํcula do usuแrio'
	STR0332																, ; //X3_DESCENG //'Matrํcula do usuแrio'
	'@!'												 				, ; //X3_PICTURE
	'Vazio() .OR. ExistCpo("SRA")'										, ; //X3_VALID   
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SRA'																	, ; //X3_F3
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
	'M->A1_CLIFUN="1"'														, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
	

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
				cTexto += STR0061 + aSX3[nI][nPosCpo] + STR0062 //"O tamanho do campo "###" nao atualizado e foi mantido em ["
				cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF
				cTexto += STR0063 + SX3->X3_GRPSXG + "]" + CRLF + CRLF //"   por pertencer ao grupo de campos ["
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

		cTexto += STR0064 + aSX3[nI][nPosCpo] + CRLF //"Criado o campo "

	Else

		//
		// Verifica se o campo faz parte de um grupo e ajsuta tamanho
		//
		If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG]
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( SX3->X3_GRPSXG ) )
				If aSX3[nI][nPosTam] <> SXG->XG_SIZE
					aSX3[nI][nPosTam] := SXG->XG_SIZE
					cTexto +=  STR0061 + aSX3[nI][nPosCpo] + STR0062 //"O tamanho do campo "###" nao atualizado e foi mantido em ["
					cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]"+ CRLF
					cTexto +=  STR0063 + SX3->X3_GRPSXG + "]" + CRLF + CRLF //"   por pertencer ao grupo de campos ["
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
				(AllTrim( SX3->( FieldName( nJ ) ) ) <> "X3_ORDEM" .OR. AllTrim( aSX3[1][1]) == "MB2" )				

				cMsg := STR0065 + aSX3[nI][nPosCpo] + STR0066 + SX3->( FieldName( nJ ) ) + ; //"O campo "###" estแ com o "
				STR0067 + CRLF + ; //" com o conte๚do"
				"[" + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;
				STR0068 + CRLF + ; //"que serแ substituido pelo NOVO conte๚do"
				"[" + RTrim( AllToChar( aSX3[nI][nJ] ) ) + "]" + CRLF + ;
				STR0069 //"Deseja substituir ? "

				If      lTodosSim
					nOpcA := 1
				ElseIf  lTodosNao
					nOpcA := 2
				Else
					nOpcA := Aviso( STR0001, cMsg, { STR0070, STR0071, STR0072, STR0073 }, 3, STR0074 ) //"ATUALIZAวรO DE DICIONมRIOS E TABELAS"###"Sim"###"Nใo"###"Sim p/Todos"###"Nใo p/Todos"###"Diferen็a de conte๚do - SX3"
					lTodosSim := ( nOpcA == 3 )
					lTodosNao := ( nOpcA == 4 )

					If lTodosSim
						nOpcA := 1
						lTodosSim := MsgNoYes( STR0075 + CRLF + STR0076 ) //"Foi selecionada a op็ใo de REALIZAR TODAS altera็๕es no SX3 e NรO MOSTRAR mais a tela de aviso."###"Confirma a a็ใo [Sim p/Todos] ?"
					EndIf

					If lTodosNao
						nOpcA := 2
						lTodosNao := MsgNoYes( STR0077 + CRLF + STR0078 ) //"Foi selecionada a op็ใo de NรO REALIZAR nenhuma altera็ใo no SX3 que esteja diferente da base e NรO MOSTRAR mais a tela de aviso."###"Confirma esta a็ใo [Nใo p/Todos]?"
					EndIf

				EndIf

				If nOpcA == 1
					cTexto += STR0079 + aSX3[nI][nPosCpo] + CRLF //"Alterado o campo "
					cTexto += "   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + STR0080 + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF //" de ["
					cTexto += STR0081 + AllToChar( aSX3[nI][nJ] )          + "]" + CRLF + CRLF //"            para ["

					RecLock( "SX3", .F. )
					FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
					dbCommit()
					MsUnLock()

				EndIf

			EndIf

		Next

	EndIf

	oProcess:IncRegua2( STR0082 ) //"Atualizando Campos de Tabelas (SX3)..."

Next nI

cTexto += CRLF + STR0060 + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSX3 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSIX บ Autor ณ TOTVS Protheus     บ Data ณ  10/05/11   บฑฑ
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

cTexto  += STR0055 + " SIX" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }

//
// Tabela MB2
//
aAdd( aSIX, { ;
	'MB2'																	, ; //INDICE
	'1'																		, ; //ORDEM   
	'MB2_FILIAL+MB2_CODREG+MB2_REFGRD'										, ; //CHAVE
	'MB2_FILIAL+MB2_CODREG+MB2_REFGRD'										, ; //DESCRICAO
	'MB2_FILIAL+MB2_CODREG+MB2_REFGRD'										, ; //DESCSPA
	'MB2_FILIAL+MB2_CODREG+MB2_REFGRD'										, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela MB3
//
aAdd( aSIX, { ;
	'MB3'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MB3_FILIAL+MB3_CODREG+MB3_CODEMP+MB3_CODFIL'							, ; //CHAVE
	STR0333																	, ; //DESCRICAO //'Filial+Cod Regra+Cod Empresa+Filial da regra'
	STR0333																	, ; //DESCSPA //'Filial+Cod Regra+Cod Empresa+Filial da regra'
	STR0333																	, ; //DESCENG //'Filial+Cod Regra+Cod Empresa+Filial da regra'
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela MB4  -- 
//

aAdd( aSIX, { ;
	'MB4'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MB4_FILIAL+MB4_CODREG+MB4_CODFRM'										, ; //CHAVE
	'MB4_FILIAL+MB4_CODREG+MB4_CODFRM'										, ; //DESCRICAO
	'MB4_FILIAL+MB4_CODREG+MB4_CODFRM'										, ; //DESCSPA
	'MB4_FILIAL+MB4_CODREG+MB4_CODFRM'										, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MB4'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'MB4_FILIAL+MB4_CODREG+MB4_PROPOR'										, ; //CHAVE
	STR0335																	, ; //DESCRICAO //'Filial + C๓digo da regra + Proporcional'
	STR0335																	, ; //DESCSPA //'Filial + C๓digo da regra + Proporcional'
	STR0335																	, ; //DESCENG //'Filial + C๓digo da regra + Proporcional'
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ
	
	
	
//
// Tabela MB5
//
aAdd( aSIX, { ;
	'MB5'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MB5_FILIAL+MB5_CODREG+MB5_CODPG'										, ; //CHAVE
	STR0335																	, ; //DESCRICAO //'Filial + C๓digo da regra + Condi็ใo de pagamento'
	STR0335																	, ; //DESCSPA //'Filial + C๓digo da regra + Condi็ใo de pagamento'
	STR0335																	, ; //DESCENG //'Filial + C๓digo da regra + Condi็ใo de pagamento'
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MB5'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'MB5_FILIAL+MB5_CODREG+MB5_CODFRM'										, ; //CHAVE
	STR0352																	, ; //DESCRICAO //"Filial + Codigo da Regra + Forma de Pagamento"                                                                                                                                                                                                                                                                                                                                                                                                                                                                     
	STR0352																	, ; //DESCSPA //"Filial + Codigo da Regra + Forma de Pagamento"'
	STR0352																	, ; //DESCENG //"Filial + Codigo da Regra + Forma de Pagamento"
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela MB6
//
aAdd( aSIX, { ;
	'MB6'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MB6_FILIAL+MB6_CODREG+MB6_ADMFIN'										, ; //CHAVE
	STR0336																	, ; //DESCRICAO //'Filial + C๓digo da regra + C๓digo administradora'
	STR0336																	, ; //DESCSPA //'Filial + C๓digo da regra + C๓digo administradora'
	STR0336																	, ; //DESCENG //'Filial + C๓digo da regra + C๓digo administradora'
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela MB7
//
aAdd( aSIX, { ;
	'MB7'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MB7_FILIAL+MB7_CODREG'													, ; //CHAVE
	STR0337																	, ; //DESCRICAO //'Filial + C๓digo da regra.'
	STR0337																	, ; //DESCSPA //'Filial + C๓digo da regra.'
	STR0337																	, ; //DESCENG //'Filial + C๓digo da regra.'
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela MB8
//
aAdd( aSIX, { ;
	'MB8'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MB8_FILIAL+MB8_CODREG+MB8_REFGRD'										, ; //CHAVE
	'MB8_FILIAL+MB8_CODREG+MB8_REFGRD'										, ; //DESCRICAO
	'MB8_FILIAL+MB8_CODREG+MB8_REFGRD'										, ; //DESCSPA
	'MB8_FILIAL+MB8_CODREG+MB8_REFGRD'										, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MB8'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'MB8_FILIAL+MB8_CODPRO'													, ; //CHAVE
	'MB8_FILIAL+MB8_CODPRO'													, ; //DESCRICAO
	'MB8_FILIAL+MB8_CODPRO'													, ; //DESCSPA
	'MB8_FILIAL+MB8_CODPRO'													, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MB8'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'MB8_FILIAL+MB8_CATEGO'													, ; //CHAVE
	'MB8_FILIAL+MB8_CATEGO'													, ; //DESCRICAO
	'MB8_FILIAL+MB8_CATEGO'													, ; //DESCSPA
	'MB8_FILIAL+MB8_CATEGO'													, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela MEI
//
aAdd( aSIX, { ;
	'MEI'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MEI_FILIAL+MEI_CODREG'													, ; //CHAVE
	'MEI_FILIAL+MEI_CODREG'													, ; //DESCRICAO
	'MEI_FILIAL+MEI_CODREG'													, ; //DESCSPA
	'MEI_FILIAL+MEI_CODREG'													, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MEI'																		, ; //INDICE
	'2'																			, ; //ORDEM
	'MEI_FILIAL+MEI_CODTAB+MEI_CONDPG+MEI_FORMPG+MEI_CODCLI+MEI_LOJA+MEI_CFAIXA', ; //CHAVE
	'MEI_FILIAL+MEI_CODTAB+MEI_CONDPG+MEI_FORMPG+MEI_CODCLI+MEI_LOJA+MEI_CF'	, ; //DESCRICAO
	'MEI_FILIAL+MEI_CODTAB+MEI_CONDPG+MEI_FORMPG+MEI_CODCLI+MEI_LOJA+MEI_CF'	, ; //DESCSPA
	'MEI_FILIAL+MEI_CODTAB+MEI_CONDPG+MEI_FORMPG+MEI_CODCLI+MEI_LOJA+MEI_CF'	, ; //DESCENG
	'U'																			, ; //PROPRI
	''																			, ; //F3
	''																			, ; //NICKNAME
	'S'																			} ) //SHOWPESQ


aAdd( aSIX, { ;
	'MEI'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'MEI_FILIAL+MEI_TPIMPD', ; //CHAVE
	'MEI_FILIAL+MEI_TPIMPD'	, ; //DESCRICAO
	'MEI_FILIAL+MEI_TPIMPD'	, ; //DESCSPA
	'MEI_FILIAL+MEI_TPIMPD'	, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ


//
// Tabela MEJ
//
aAdd( aSIX, { ;
	'MEJ'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MEJ_FILIAL+MEJ_PRINUM+MEJ_CODREG'										, ; //CHAVE
	'MEJ_FILIAL+MEJ_PRINUM+MEJ_CODREG'										, ; //DESCRICAO
	'MEJ_FILIAL+MEJ_PRINUM+MEJ_CODREG'										, ; //DESCSPA
	'MEJ_FILIAL+MEJ_PRINUM+MEJ_CODREG'										, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MEJ'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'MEJ_FILIAL+MEJ_CODREG'													, ; //CHAVE
	'MEJ_FILIAL+MEJ_CODREG'													, ; //DESCRICAO
	'MEJ_FILIAL+MEJ_CODREG'													, ; //DESCSPA
	'MEJ_FILIAL+MEJ_CODREG'													, ; //DESCENG
	'U'																		, ; //PROPRI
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

	lAlt := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		RecLock( "SIX", .T. )
		lDelInd := .F.
		cTexto += STR0083 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF //"อndice criado "
	Else
		lAlt := .F.
		RecLock( "SIX", .F. )
	EndIf

	If lAlt
		lDelInd := .T. // Se for alteracao precisa apagar o indice do banco
		cTexto += STR0084 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF //"อndice alterado "
	EndIf

	For nJ := 1 To Len( aSIX[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
		EndIf
	Next nJ

	If lDelInd
							
		#IFDEF TOP
	        TcInternal( 60, RetSqlName( aSIX[nI][1] ) + "|" + RetSqlName( aSIX[nI][1] ) + aSIX[nI][2] ) // Exclui sem precisar baixar o TOP
		#ELSE
             	TcInternal( 60, aSIX[nI][1] + "|" + aSIX[nI][1] + aSIX[nI][2] ) // Exclui sem precisar baixar o TOP
		#ENDIF   
		
	EndIf

	dbCommit()
	MsUnLock()

	oProcess:IncRegua2( STR0085 ) //"Atualizando ํndices..."

Next nI

cTexto += CRLF + STR0060 + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSIX )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX6 บ Autor ณ TOTVS Protheus     บ Data ณ  10/05/11   บฑฑ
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
Local aEstru	:= {}
Local aSX6      := {}
Local cAlias    := ""
Local cMsg      := ""
Local lContinua := .T.
Local lReclock  := .T.
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nX        := 0
Local nOpcA     := 0
Local nTamFil   := Len( SX6->X6_FIL )
Local nTamVar   := Len( SX6->X6_VAR )  
Local cRet		:= ""  

cTexto  += STR0055 + " SX6" + CRLF + CRLF //"Inicio da Atualizacao"

aEstru := { "X6_FIL"    , "X6_VAR"  , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , "X6_DSCSPA1",;
             "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI" , "X6_PYME" }

			 
///		   X6_FIL,X6_VAR	,X6_TIPO,X6_DESCRIC		,X6_DSCSPA		,X6_DSCENG		,X6_DESC1		,X6_DSCSPA1		,X6_DSCENG1		,X6_DESC2		,X6_DSCSPA2		,X6_DSCENG2 ,X6_CONTEUD	,X6_CONTSPA	,X6_CONTENG	,X6_PROPRI	,X6_PYME
aAdd(aSX6,{ Space(FWSIZEFILIAL()),"MV_LJRGDES","L"	, STR0338,STR0338,STR0338,""				,""				,""				,""				,""				,""				,".F."		,".F."		,".F."		,"S"		,"S"}) //"Habilita novo modelo de regra de desconto"

ProcRegua(Len(aSX6))
dbSelectArea("SX6")
SX6->(dbSetOrder(1))
For nI := 1 to Len(aSX6)
	IncProc()
	If !SX6->(dbSeek(aSX6[nI][1] + PadR(aSX6[nI][2],Len(SX6->X6_VAR))))
		cRet += STR0339 + aSX6[nI][2] + CRLF //"- Inclusใo do parโmetro : " //"- Inclusใo do parโmetro : "
		RecLock("SX6",.T.)
		For nX := 1 to Len(aEstru)
			If SX6->(FieldPos(aEstru[nx])) > 0
				SX6->&(aEstru[nX]) := aSX6[nI][nX]
			Endif
		Next nX
		dbCommit()
		MsUnlock()
	Endif 	

Next nI				 
			 
cTexto += CRLF + STR0060 + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSX6 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX7 บ Autor ณ TOTVS Protheus     บ Data ณ  10/05/11   บฑฑ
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

cTexto  += STR0055 + " SX7" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }

			 
			 
//
// Campo MB2_PDESC
//
aAdd( aSX7, { ;
	'MB2_PDESC'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'0'																		, ; //X7_REGRA
	'MB2_VLRFX'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	'!EMPTY(MB2_PDESC)'													} ) //X7_CONDIC

//
// Campo MB2_VLRFX
//
aAdd( aSX7, { ;
	'MB2_VLRFX'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'0'																		, ; //X7_REGRA
	'MB2_PDESC'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	'!EMPTY(MB2_VLRFX)'													} ) //X7_CONDIC
			 
			 			
//
// Campo MB8_CATEGO
//
aAdd( aSX7, { ;
	'MB8_CATEGO'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SPACE(LEN(SB1->B1_COD))'												, ; //X7_REGRA
	'MB8_CODPRO'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'MB8_CATEGO'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'""'																	, ; //X7_REGRA
	'MB8_DESPRO'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	'!EMPTY(M->MB8_CATEGO)'													} ) //X7_CONDIC

//
// Campo MB8_CODPRO
//
aAdd( aSX7, { ;
	'MB8_CODPRO'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SB1->B1_DESC'															, ; //X7_REGRA
	'MB8_DESPRO'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SB1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xfilial("SB1")+M->MB8_CODPRO'											, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'MB8_CODPRO'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'SPACE(LEN(ACV->ACV_CATEGO))'											, ; //X7_REGRA
	'MB8_CATEGO'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	'!EMPTY(M->MB8_CODPRO)'													} ) //X7_CONDIC

//
// Campo MB8_DESCPR
//
aAdd( aSX7, { ;
	'MB8_DESCPR'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'0'																		, ; //X7_REGRA
	'MB8_DESCVL'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	'!EMPTY(MB8_DESCPR)'													} ) //X7_CONDIC

//
// Campo MB8_DESCVL
//
aAdd( aSX7, { ;
	'MB8_DESCVL'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'0'																		, ; //X7_REGRA
	'MB8_DESCPR'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	'!EMPTY(MB8_DESCVL)'													} ) //X7_CONDIC

//
// Campo MEJ_CODREG
//
aAdd( aSX7, { ;
	'MEJ_CODREG'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'MEI->MEI_DESCRI'														, ; //X7_REGRA
	'MEJ_DESC'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'MEI'																	, ; //X7_ALIAS
	2																		, ; //X7_ORDEM
	'xfilial("MEI")+M->MEJ_CODREG'											, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

/// campo MEI_CODCLI    /// aqui novo.
///

aAdd( aSX7, { ;
	'MEI_CODCLI'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'M->MEI_NOME := SA1->A1_NOME'											, ; //X7_REGRA
	'MEI_NOME'		  														, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SA1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("SA1")+M->MEI_CODCLI+M->MEI_LOJA'								, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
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
			cTexto += STR0086 + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF //"Foi incluํdo o gatilho "
		EndIf

		RecLock( "SX7", .T. )
	Else

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			cTexto += STR0087 + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF //"Foi alterado o gatilho "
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

	oProcess:IncRegua2( STR0088 ) //"Atualizando Arquivos (SX7)..."

Next nI

cTexto += CRLF + STR0060 + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSX7 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSXA บ Autor ณ TOTVS Protheus     บ Data ณ  10/05/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SXA - Pastas        ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSXA   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSXA( cTexto )     

Local aEstrut   := {}      // aEstrut
Local aSXA      := {}      // aSXA

Default cTexto 	:= ""		// cTexto

cTexto  += STR0055 + " SXA" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "XA_ALIAS", "XA_ORDEM", "XA_DESCRIC", "XA_DESCSPA", "XA_DESCENG", "XA_PROPRI" }

cTexto += CRLF + STR0060 + " SXA" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSXA )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSXB บ Autor ณ TOTVS Protheus     บ Data ณ  10/05/11   บฑฑ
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

Local aEstrut   := {}       // aEstrut
Local aSXB      := {}       // aSXB

Default cTexto 	:= ""		// cTexto

cTexto  += STR0055 + " SXB" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "XB_ALIAS",  "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , ;
             "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }

cTexto += CRLF + STR0060 + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSXB )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX5 บ Autor ณ TOTVS Protheus     บ Data ณ  10/05/11   บฑฑ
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

Local aEstrut   := {}		// aEstrut
Local aSX5      := {}		// aSX5
Local cAlias    := ""		// cAlias
Local nI        := 0		// nI
Local nJ        := 0		// nJ

Default cTexto 	:= ""		// cTexto

cTexto  += "Inicio Atualizacao SX5" + CRLF + CRLF

aEstrut := { "X5_FILIAL", "X5_TABELA", "X5_CHAVE", "X5_DESCRI", "X5_DESCSPA", "X5_DESCENG" }

//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSX5 ) )

dbSelectArea( "SX5" )
SX5->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX5 )

	oProcess:IncRegua2( STR0110 ) //"Atualizando tabelas..."

	If !SX5->( dbSeek( aSX5[nI][1] + aSX5[nI][2] + aSX5[nI][3]) )
		cTexto += STR0111 + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + "/" + aSX5[nI][3] + CRLF //"Item da tabela criado. Tabela "
		RecLock( "SX5", .T. )
	Else
		cTexto += STR0112 + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + "/" + aSX5[nI][3] + CRLF //"Item da tabela alterado. Tabela "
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

cTexto += CRLF + STR0060 + " SX5" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSX5 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX1 บ Autor ณ TOTVS Protheus     บ Data ณ  10/05/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX1 - Perguntas     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX1   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX1( cTexto )     

Local aEstrut   := {} 		// aEstrut
Local aSX1      := {}      	// aSX1
Local aStruDic  := SX1->( dbStruct() )	// aStruDic
Local cAlias    := ""		// cAlias
Local nI        := 0 		// nI
Local nJ        := 0 		// nJ
Local nTam1     := Len( SX1->X1_GRUPO ) 	// nTam1
Local nTam2     := Len( SX1->X1_ORDEM ) 	// nTam2

Default cTexto 	:= ""		// cTexto

cTexto  += STR0131 + cAlias + CRLF + CRLF //"Inicio Atualizacao "

aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
             "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
             "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
             "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
             "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
             "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
             "X1_IDFIL"   }

//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSX1 ) )

dbSelectArea( "SX1" )
SX1->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX1 )

	oProcess:IncRegua2( STR0132 ) //"Atualizando perguntas..."

	If !SX1->( dbSeek( PadR( aSX1[nI][1], nTam1 ) + PadR( aSX1[nI][2], nTam2 ) ) )
		cTexto +=  STR0133  + aSX1[nI][1] + "/" + aSX1[nI][2] + CRLF //"Pergunta Criada. Grupo/Ordem "
		RecLock( "SX1", .T. )
	Else
		cTexto +=  STR0134 + aSX1[nI][1] + "/" + aSX1[nI][2] + CRLF //"Pergunta Alterada. Grupo/Ordem "
		RecLock( "SX1", .F. )
	EndIf

	For nJ := 1 To Len( aSX1[nI] )
		If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
			SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aSX1[nI][nJ] ) )
		EndIf
	Next nJ

	MsUnLock()

Next nI

cTexto += CRLF + STR0060 + " SX1" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSX1 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX9 บ Autor ณ TOTVS Protheus     บ Data ณ  10/05/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX9 - Relacionament ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX9   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX9( cTexto )      

Local aEstrut   := {}		// aEstrut
Local aSX9      := {} 		// aSX9 

Default cTexto 	:= ""		// cTexto

cTexto  += STR0055 + " SX9" + CRLF + CRLF //"Inicio da Atualizacao"

aEstrut := { "X9_DOM"   , "X9_IDENT"  , "X9_CDOM"   , "X9_EXPDOM", "X9_EXPCDOM" ,"X9_PROPRI", ;
             "X9_LIGDOM", "X9_LIGCDOM", "X9_CONDSQL", "X9_USEFIL", "X9_ENABLE" }

cTexto += CRLF + STR0060 + " SX9" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSX9 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuHlp บ Autor ณ TOTVS Protheus     บ Data ณ  21/05/11   บฑฑ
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

Local aHlpPor   := {} 		// aHlpPor
Local aHlpEng   := {} 		// aHlpEng
Local aHlpSpa   := {} 		// aHlpSpa
 
Default cTexto 	:= ""		// cTexto

cTexto  += STR0055 + " " + STR0137 + CRLF + CRLF //"Inicio da Atualizacao"###"Helps de Campos"


oProcess:IncRegua2( STR0115 ) //"Atualizando Helps de Campos ..."

//
// Helps Tabela MB2
//
aHlpPor := {}
aAdd( aHlpPor, STR0139 ) //"Filial do Sistema"
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB2_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0140 ) //"Codigo Regra de desconto"
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB2_CODREG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0141 ) //"Valor inicial da faixa para desconto."
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB2_VLRINI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF // "Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0142 ) //'Vl Final da faixa para desconto.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB2_VLRFIM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0143 )   //'Percentual Desconto'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB2_PDESC ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0144 )  //'Valor fixo Desconto'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB2_VLRFX ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

//
// Helps Tabela MB3
//
aHlpPor := {}
aAdd( aHlpPor, STR0139 )   //'Filial do Sistema'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB3_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0140 ) //'Codigo regra desconto'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB3_CODREG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0145 ) //'Codigo da Empresa'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB3_CODEMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0146 )   //'Codigo da Filial da Regra'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB3_CODFIL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

//
// Helps Tabela MB4
//
aHlpPor := {}
aAdd( aHlpPor, STR0139 ) //'Filial do Sistema'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB4_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0147 )  //'Cod Regra de desconto'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB4_CODREG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0145 )  //'Codigo da empresa'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB4_CODFRM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0148 )//'Proporcional entre as formas de'
aAdd( aHlpPor, STR0149 ) //'pagamento.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB4_PROPOR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

//
// Helps Tabela MB5
//
aHlpPor := {}
aAdd( aHlpPor, STR0139 )  //'Filial do Sistema'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB5_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0140 ) //'Codigo Regra de Desconto'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB5_CODREG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0150 ) //'Codigo da condi็ใo de pagamento'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB5_CODPG ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF // "Atualizado o Help do campo "

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}
aAdd( aHlpPor, STR0348 ) //"Forma de pagamento utilizada na condi็ใo de pagamento " 
aAdd( aHlpPor, STR0349 ) //"selecionada na tabela MB4 ( Formas de Pgto"
aAdd( aHlpPor, STR0353 ) //" da Regra desconto Varejo)"

PutHelp( "PMB5_CODFRM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

//
// Helps Tabela MB6
//
aHlpPor := {}
aAdd( aHlpPor, STR0139 ) //'Filial do Sistema'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB6_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF // "Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0147 ) //'Cod Regra de Desconto'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB6_CODREG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0151 ) //'Cdigo da administradora financeira'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB6_ADMFIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

//
// Helps Tabela MB7
//
aHlpPor := {}
aAdd( aHlpPor, STR0139 )    //'Filial do Sistema'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB7_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0152 )  //'Codigo da Regra'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB7_CODREG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0153 )  //'Domingo hora de inicio'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB7_HRDOMI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0154 ) //'Domingo hora fim'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB7_HRDOMF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0155 ) //'Segunda hora inicio'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB7_HRSEGI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0156 )  //'Segunda hora fim'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB7_HRSEGF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0157 )   //'Terca hora inicio'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB7_HRTERI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0158 ) //'Terca Hora fim'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB7_HRTERF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0159 )   //'Quarta hora inicio'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB7_HRQUAI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0160 )  //'Quarta hora fim'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB7_HRQUAF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0161 )  //'Quinta hora Inicio'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB7_HRQUII", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0162 )  //'Qui Hora fim'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB7_HRQUIF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0163 ) //'Sexta Hora inicio'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB7_HRSEXI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0164 )//'Sexta hora fim'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB7_HRSEXF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0165 )  //'Sabado hora inicio'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB7_HRSABI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0166 ) //'Sabado hora fim'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB7_HRSABF", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

//
// Helps Tabela MB8
//
aHlpPor := {}
aAdd( aHlpPor, STR0139 )//'Filial do Sistema'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB8_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0167 )  //'Codigo da regra de desconto.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB8_CODREG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0168 )  //'Referencia da Grade.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB8_REFGRD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0169 )  //'Codigo de produto'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB8_CODPRO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0170 )  //'Descricao Produto'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB8_DESPRO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0171 ) //'Codigo da categoria'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB8_CATEGO", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0172 )  //'Percentual de desconto'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB8_DESCPR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0173 )   //Valor do desconto'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB8_DESCVL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0174 )  //'Codig grupo de produto'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMB8_GRUPO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

//
// Helps Tabela MEI
//
aHlpPor := {}
aAdd( aHlpPor, STR0139 )  //'Filial do Sistema'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEI_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0152 ) //'Codigo da Regra'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEI_CODREG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0175 )  //'Descri็ใo da regra de desconto.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEI_DESCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0176 ) //'Codigo do Cliente'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEI_CODCLI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0177 )   //'Loja do Cliente'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEI_LOJA  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0178 ) //'Nome'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEI_NOME  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0179 )  //'Tabela de Precos'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEI_CODTAB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0180 )  //'Condicao de pagamento'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEI_CONDPG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0181 )  //'Forma de Pagamento'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEI_FORMPG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0182 )  //'Valor do Documento'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEI_FAIXA ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0183 ) //'Moeda do Valor do Doc.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEI_MOEDA ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0184 ) //'% Desconto'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEI_PERDES", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0185 )  //'Faixa de Valor'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEI_CFAIXA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0186 )  //'Tipo horario'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEI_TPHORA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0187 ) //'Hora Inicial'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEI_HORADE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0188 )   //'Hora Final'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEI_HORATE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0189 )   //'Data Inicial'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEI_DATDE ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0190 )  //'Data Final'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEI_DATATE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0191 )//'Grp.Clientes'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEI_GRPVEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0192 )    //'Tipo Impressao Des'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEI_TPIMPD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0193 )//'Regra para o funcionario'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEI_DESFUN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0194 )  //'Descontro mostruario'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEI_PRDMOS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0195 )  //'Des Saldao'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEI_PRDSLD", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0196 ) //'Se acumula com outro desconto.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEI_ACUMUL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0197 )   //'Se regra esta 1=Ativa ou 2=Nใo Ativa'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEI_ATIVA", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "



//
// Helps Tabela MEJ
//
aHlpPor := {}
aAdd( aHlpPor, STR0139 )  //'Filial do Sistema'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEJ_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0198 )  //'Numero de prioridade'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEJ_PRINUM", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0152 )  //'Codigo da Regra'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEJ_CODREG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0175 )  //'Descri็ao da regra de desconto.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEJ_DESC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0199 )   //'Data Inicio'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEJ_DATEDE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0200 )     //'Data Fim'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEJ_DATATE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0201 ) //'Se acumula esta regra com outra, (S)im'
aAdd( aHlpPor, STR0202 )  //'ou (N)ใo.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMEJ_ACUMUL", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0116 + CRLF //"Atualizado o Help do campo "

cTexto += CRLF + STR0060 + " " + STR0137 + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"###"Helps de Campos"

Return {}


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuHlpXบ Autor ณ TOTVS Protheus     บ Data ณ  21/05/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao dos Helps de Perguntas ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuHlpX1 - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuHlpX1( cTexto )

Default cTexto := "" 		// cTexto

cTexto  += STR0055 + " " + STR0138 + CRLF + CRLF //"Inicio da Atualizacao"###"Helps de Perguntas"

cTexto += CRLF + STR0060 + " " + STR0138 + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"###"Helps de Perguntas"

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
Local   aSalvAmb := GetArea()	// aSalvAmb
Local   aSalvSM0 := {}			// aSalvSM0
Local   aRet     := {}			// aRet
Local   aVetor   := {}			// aVetor
Local   oDlg     := NIL			// oDlg
Local   oChkMar  := NIL			// oChkMar
Local   oLbx     := NIL			// oLbx
Local   oMascEmp := NIL			// oMascEmp
Local   oMascFil := NIL			// oMascFil
Local   oButMarc := NIL			// oButMarc
Local   oButDMar := NIL			// oButDMar
Local   oButInv  := NIL			// oButInv
Local   oSay     := NIL			// oSay
Local   oOk      := LoadBitmap( GetResources(), "LBOK" )	// oOk
Local   oNo      := LoadBitmap( GetResources(), "LBNO" )	// oNo
Local   lChk     := .F.			// lChk
Local   lOk      := .F.			// lOk
Local   lTeveMarc:= .F.			// lTeveMarc
Local   cVar     := ""			// cVar
Local   cNomEmp  := ""			// cNomEmp
Local   cMascEmp := "??"		// cMascEmp
Local   cMascFil := "??"		// cMascFil

Local   aMarcadas  := {} 		// aMarcadas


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

oDlg:cToolTip := STR0117 //"Tela para M๚ltiplas Sele็๕es de Empresas/Filiais"

oDlg:cTitle   := STR0118 //"Selecione a(s) Empresa(s) para Atualiza็ใo"

@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", STR0119 Size 178, 095 Of oDlg Pixel //"Empresa"
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt STR0120   Message  Size 40, 007 Pixel Of oDlg; //"Todos"###"Marca / Desmarca Todos"
on Click MarcaTodos( lChk, @aVetor, oLbx )

@ 123, 10 Button oButInv Prompt STR0122  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Inverter"
Message STR0123 Of oDlg //"Inverter Sele็ใo"

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt STR0119 Size  40, 08 Of oDlg Pixel //"Empresa"
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), cMascFil := StrTran( cMascFil, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message STR0124  Of oDlg //"Mแscara Empresa ( ?? )"
@ 123, 50 Button oButMarc Prompt STR0125    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Marcar"
Message STR0126    Of oDlg //"Marcar usando mแscara ( ?? )"
@ 123, 80 Button oButDMar Prompt STR0127 Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Desmarcar"
Message STR0128 Of oDlg //"Desmarcar usando mแscara ( ?? )"

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop STR0129  Enable Of oDlg //"Confirma a Sele็ใo"
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop STR0130 Enable Of oDlg //"Abandona a Sele็ใo"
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

Local  nI := 0          // Contador

Default lMarca := .F.	// lMarca
Default aVetor := {}	// aVetor
Default oLbx := Nil		// lMoLbxarca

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

Local  nI := 0          // Contador

Default aVetor := {}	// aVetor
Default oLbx := Nil		// lMoLbxarca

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

Local  nI    	:= 0	// nI

Default aRet	:= {}	// aVetor
Default aVetor 	:= {}	// aVetor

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

Local cPos1 := SubStr( cMascEmp, 1, 1 )		// cPos1
Local cPos2 := SubStr( cMascEmp, 2, 1 )		// cPos2
Local nPos  := oLbx:nAt                    	// nPos
Local nZ    := 0                           	// nZ

Default oLbx		:= Nil		// oLbx	
Default aVetor  	:= {} 		// aVetor
Default cMascEmp 	:= ""   	// cMascEmp
Default lMarDes     := .F. 		// lMarDes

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

Local lTTrue := .T.				// TTrue
Local nI     := 0				// Contador

Default aVetor  	:= {} 		// Vetor
Default lChk     	:= .F. 		// Chk
Default oChkMar		:= Nil		// ChkMar	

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
ฑฑบ Programa ณ MyOpenSM0บ Autor ณ TOTVS Protheus     บ Data ณ  10/05/11   บฑฑ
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

Local lOpen := .F.				// lOpen
Local nLoop := 0				// nLoop

Default lShared    	:= .F. 		// Chk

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
	MsgStop( STR0052 + ; //"Nใo foi possํvel a abertura da tabela "
	IIf( lShared, STR0053, STR0054 ), STR0022 ) //"de empresas (SM0)."###"de empresas (SM0) de forma exclusiva."###"ATENวรO"
EndIf

Return lOpen

