#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDTEC02.CH"
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ UPDTEC02 บ Autor ณ TOTVS Protheus     บ Data ณ  01/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ UPDTEC02   - Gerado por EXPORDIC / Upd. V.4.5.2 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function UpdTec02()              

Local   aSay     := {}
Local   aButton  := {}
Local   aMarcadas:= {}
Local   cTitulo  := STR0001 	// "ATUALIZAวรO DE DICIONมRIOS E TABELAS"
Local   cDesc1   := STR0002		// "Esta rotina tem como fun็ใo fazer  a atualiza็ใo  dos dicionแrios do Sistema ( SX?/SIX )"
Local   cDesc2   := STR0003		// "Este processo deve ser executado em modo EXCLUSIVO, ou seja nใo podem haver outros "
Local   cDesc3   := STR0004		// "usuแrios  ou  jobs utilizando  o sistema.  ษ extremamente recomendav้l  que  se  fa็a um "
Local   cDesc4   := STR0005		// "BACKUP  dos DICIONมRIOS  e da  BASE DE DADOS antes desta atualiza็ใo, para que caso "
Local   cDesc5   := STR0006		// "ocorra eventuais falhas, esse backup seja ser restaurado."
Local   cDesc6   := ""
Local   cDesc7   := ""
Local   lOk      := .F.

Private oMainWnd  := NIL
Private oProcess  := NIL


#IFDEF TOP
    TCInternal( 5, '*OFF' ) // Desliga Refresh no Lock do Top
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
		If  MsgNoYes(STR0007,cTitulo ) //"Confirma a atualiza็ใo dos dicionแrios ?"
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) },STR0008,STR0009, .F. )   //"Atualizando"#"Aguarde, atualizando ..."
			oProcess:Activate()

			If lOk
				Final(STR0010) // "Atualiza็ใo Concluํda." 
			Else
				Final(STR0011) // "Atualiza็ใo nใo Realizada."
			EndIf

		Else
			MsgStop(STR0011,"UpdTec02")    //"Atualiza็ใo nใo Realizada."

		EndIf

	Else
		MsgStop(STR0011,"UpdTec02")      // "Atualiza็ใo nใo Realizada."

	EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ TOTVS Protheus     บ Data ณ  01/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da grava็ใo dos arquivos           ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSTProc    - Gerado por EXPORDIC / Upd. V.4.5.2 EFS        ณฑฑ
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
Local   cMask     := STR0012		// "Arquivos Texto (*.TXT)|*.txt|"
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

	dbSelectArea("SM0")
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
				MsgStop(STR0013 + aRecnoSM0[nI][2] + STR0014 )     // "Atualiza็ใo da empresa "#" nใo efetuada." 
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			cTexto += Replicate( '-', 128 ) + CRLF
			cTexto += STR0015 + SM0->M0_CODIGO + '/' + SM0->M0_NOME + CRLF + CRLF   //"Empresa : "

			oProcess:SetRegua1( 8 )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX2         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1(STR0016 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' )  // "Dicionแrio de arquivos - "
			FSAtuSX2( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX3         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			FSAtuSX3( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SIX         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1(STR0017 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' )  	// "Dicionแrio de ํndices - "
			FSAtuSIX( @cTexto )

			oProcess:IncRegua1(STR0018 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' )       	// "Dicionแrio de dados - "
			oProcess:IncRegua2(STR0019)         										   		// "Atualizando campos/ํndices"

			// Alteracao fisica dos arquivos
			__SetX31Mode( .F. )

			If FindFunction(cTCBuild)
				cTopBuild := &cTCBuild.()
			EndIf

			For nX := 1 To Len( aArqUpd )

				If cTopBuild >= '20090811' .AND. TcInternal( 89 ) == 'CLOB_SUPPORTED'
					If ( ( aArqUpd[nX] >= 'NQ ' .AND. aArqUpd[nX] <= 'NZZ' ) .OR. ( aArqUpd[nX] >= 'O0 ' .AND. aArqUpd[nX] <= 'NZZ' ) ) .AND.;
						!aArqUpd[nX] $ 'NQD,NQF,NQP,NQT'
						TcInternal( 25, 'CLOB' )
					EndIf
				EndIf

				If Select( aArqUpd[nX] ) > 0
					dbSelectArea( aArqUpd[nX] )
					dbCloseArea()
				EndIf

				X31UpdTable( aArqUpd[nX] )

				If __GetX31Error()
					Alert( __GetX31Trace() )
					// "Ocorreu um erro desconhecido durante a atualiza็ใo da tabela : "#". Verifique a integridade do dicionแrio e da tabela.#"#"ATENวรO"
					MsgStop(STR0020 + aArqUpd[nX] + STR0021, STR0022 )
					// "Ocorreu um erro desconhecido durante a atualiza็ใo da estrutura da tabela : "
					cTexto += STR0020 + aArqUpd[nX] + CRLF
				EndIf

				If cTopBuild >= '20090811' .AND. TcInternal( 89 ) == 'CLOB_SUPPORTED'
					TcInternal( 25, 'OFF' )
				EndIf

			Next nX

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX6         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1(STR0023 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) 	// "Dicionแrio de parโmetros - "
			FSAtuSX6( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX7         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1(STR0024 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' )   	//"Dicionแrio de gatilhos - "
			FSAtuSX7( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SXA         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1(STR0025 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' )   	// "Dicionแrio de pastas - "
			FSAtuSXA( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SXB         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1(STR0026 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' )   // "Dicionแrio de consultas padrใo - "
			FSAtuSXB( @cTexto )  

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza os helps                 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1(STR0027 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' )   // "Helps de Campo - "
			FSAtuHlp( @cTexto )
						
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SXB         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1(STR0028 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) // "Adiciona os campos padr๕es na pasta Cadastrais "
			FSAA1DCpos( @cTexto )

			RpcClearEnv()

		Next nI

		If MyOpenSm0(.T.)

			cAux += Replicate( '-', 128 ) + CRLF
			cAux += Replicate( ' ', 128 ) + CRLF
			cAux += STR0029 + CRLF  																						// "LOG DA ATUALIZACAO DOS DICIONมRIOS"
			cAux += Replicate( ' ', 128 ) + CRLF
			cAux += Replicate( '-', 128 ) + CRLF
			cAux += CRLF
			cAux += STR0030        + CRLF    																				// " Dados Ambiente"
			cAux += " --------------------"  + CRLF                                                                       	// " --------------------"
			cAux += STR0031 + cEmpAnt + '/' + cFilAnt  + CRLF     			   												// " Empresa / Filial...: "
			cAux += STR0032 + Capital( AllTrim( GetAdvFVal( 'SM0', 'M0_NOMECOM', cEmpAnt + cFilAnt, 1, '' ) ) ) + CRLF 	// " Nome Empresa.......: "
			cAux += STR0033 + Capital( AllTrim( GetAdvFVal( 'SM0', 'M0_FILIAL' , cEmpAnt + cFilAnt, 1, '' ) ) ) + CRLF   	// " Nome Filial........: "
			cAux += STR0034 + DtoC( dDataBase )  + CRLF             		   												// " DataBase...........: "
			cAux += STR0035 + DtoC( Date() ) + ' / ' + Time()  + CRLF    													// " Data / Hora Inicio.: " 
			cAux += STR0036 + GetEnvServer()  + CRLF    																	// " Environment........: "
			cAux += STR0037 + GetSrvProfString( 'StartPath', '' )  + CRLF  													// " StartPath..........: "
			cAux += STR0038 + GetSrvProfString( 'RootPath', '' )  + CRLF     												// " RootPath...........: "
			cAux += STR0039 + GetVersao(.T.)  + CRLF                       												// " Versao.............: " 
			cAux += STR0040 + __cUserId + ' ' +  cUserName + CRLF      		   												// " Usuario TOTVS    ..: "
			cAux += STR0041 + GetComputerName()  + CRLF                														// " Computer Name......: "

			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				cAux += ' '  + CRLF
				cAux += STR0042  + CRLF         																			 // " Dados Thread"
				cAux += " --------------------"  + CRLF																		 // " --------------------"
				cAux += STR0043 + aInfo[nPos][1] + CRLF 												   					 // " Usuario da Rede....: "
				cAux += STR0044 + aInfo[nPos][2] + CRLF      												 				 // " Estacao............: "
				cAux += STR0045 + aInfo[nPos][5] + CRLF      												    			 // " Programa Inicial...: "
				cAux += STR0046 + aInfo[nPos][6] + CRLF       											 					 // " Environment........: "
				cAux += STR0047 + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), '' ), Chr( 10 ), '' ) )  + CRLF	 // " Conexใo............: "
			EndIf
			cAux += Replicate( '-', 128 ) + CRLF
			cAux += CRLF

			cTexto := cAux + cTexto + CRLF

			cTexto += Replicate( '-', 128 ) + CRLF
			cTexto += STR0048 + DtoC( Date() ) + ' / ' + Time()  + CRLF  													 // " Data / Hora Final.: " 
			cTexto += Replicate( '-', 128 ) + CRLF

			cFileLog := MemoWrite( CriaTrab( , .F. ) + '.log', cTexto )

			Define Font oFont Name 'Mono AS' Size 5, 12

			Define MsDialog oDlg Title STR0049 From 3, 0 to 340, 417 Pixel              									// "Atualizacao concluida."

			@ 5, 5 Get oMemo Var cTexto Memo Size 200, 145 Of oDlg Pixel
			oMemo:bRClicked := { || AllwaysTrue() }
			oMemo:oFont     := oFont

			Define SButton From 153, 175 Type  1 Action oDlg:End() Enable Of oDlg Pixel // Apaga
			Define SButton From 153, 145 Type 13 Action ( cFile := cGetFile( cMask, '' ), If( cFile == '', .T., ;
			MemoWrite( cFile, cTexto ) ) ) Enable Of oDlg Pixel // Salva e Apaga //'Salvar Como...'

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
ฑฑบ Programa ณ FSAtuSX2 บ Autor ณ TOTVS Protheus     บ Data ณ  01/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX2 - Arquivos      ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX2   - Gerado por EXPORDIC / Upd. V.4.5.2 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX2( cTexto )
Local aEstrut   := {}
Local aSX2      := {}
Local cAlias    := ''
Local cEmpr     := ''
Local cPath     := ''
Local nI        := 0
Local nJ        := 0

cTexto  += STR0050 + CRLF + CRLF       // "Inicio da Atualizacao do SX2"

aEstrut := { 'X2_CHAVE', 'X2_PATH', 'X2_ARQUIVO', 'X2_NOME', 'X2_NOMESPA', 'X2_NOMEENG', 'X2_DELET', ;
             'X2_MODO' , 'X2_TTS' , 'X2_ROTINA' , 'X2_PYME', 'X2_UNICO'  , 'X2_MODULO' }

dbSelectArea( 'SX2' )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela AAT
//
aAdd( aSX2, { ;
	'AAT'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'AAT'+cEmpr																, ; //X2_ARQUIVO
	'Vistoria T้cnica Cabe็alho'											, ; //X2_NOME
	'Inspeccion Tecnica Encabezado'											, ; //X2_NOMESPA
	'Technical Inspection Header'											, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'AAT_FILIAL+AAT_CODVIS'													, ; //X2_UNICO
	28																		} ) //X2_MODULO

//
// Tabela AAU
//
aAdd( aSX2, { ;
	'AAU'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'AAU'+cEmpr																, ; //X2_ARQUIVO
	'Vistoria T้cnica Itens'												, ; //X2_NOME
	'Inspeccion Tecnica Items'												, ; //X2_NOMESPA
	'Technical Inspection Items'											, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'AAU_FILIAL+AAU_CODVIS+AAU_FOLDER+AAU_ITEM'								, ; //X2_UNICO
	28																		} ) //X2_MODULO

//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( 'SX2' )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	oProcess:IncRegua2(STR0051)      // "Atualizando Arquivos (SX2)..."

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + '/'
			cTexto += STR0052 + aSX2[nI][1] + CRLF   // "Foi incluํda a tabela "
		EndIf

		RecLock( 'SX2', .T. )
		For nJ := 1 To Len( aSX2[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				If AllTrim( aEstrut[nJ] ) == 'X2_ARQUIVO'
					FieldPut( FieldPos( aEstrut[nJ] ), SubStr( aSX2[nI][nJ], 1, 3 ) + cEmpAnt +  '0' )
				Else
					FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )
				EndIf
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()

	Else

		If  !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), ' ', '' ) == StrTran( Upper( AllTrim( aSX2[nI][12]  ) ), ' ', '' ) )
			If MSFILE( RetSqlName( aSX2[nI][1] ),RetSqlName( aSX2[nI][1] ) + '_UNQ'  )
				TcInternal( 60, RetSqlName( aSX2[nI][1] ) + '|' + RetSqlName( aSX2[nI][1] ) + '_UNQ' )
				cTexto += STR0053 + aSX2[nI][1] + CRLF    	// "Foi alterada chave unica da tabela "
			Else
				cTexto += STR0054 + aSX2[nI][1] + CRLF		// "Foi criada chave unica da tabela "
			EndIf
		EndIf

	EndIf

Next nI

cTexto += CRLF + STR0055 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF   // "Final da Atualizacao do SX2"

Return aClone( aSX2 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX3 บ Autor ณ TOTVS Protheus     บ Data ณ  01/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX3 - Campos        ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX3   - Gerado por EXPORDIC / Upd. V.4.5.2 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX3( cTexto )
Local aEstrut   := {}
Local aSX3      := {}
Local cAlias    := ''
Local cAliasAtu := ''
Local cMsg      := ''
Local cSeqAtu   := ''
Local lTodosNao := .F.
Local lTodosSim := .T.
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

cTexto  += STR0056 + CRLF + CRLF      // "Inicio da Atualizacao do SX3"

aEstrut := { 'X3_ARQUIVO', 'X3_ORDEM'  , 'X3_CAMPO'  , 'X3_TIPO'   , 'X3_TAMANHO', 'X3_DECIMAL', ;
             'X3_TITULO' , 'X3_TITSPA' , 'X3_TITENG' , 'X3_DESCRIC', 'X3_DESCSPA', 'X3_DESCENG', ;
             'X3_PICTURE', 'X3_VALID'  , 'X3_USADO'  , 'X3_RELACAO', 'X3_F3'     , 'X3_NIVEL'  , ;
             'X3_RESERV' , 'X3_CHECK'  , 'X3_TRIGGER', 'X3_PROPRI' , 'X3_BROWSE' , 'X3_VISUAL' , ;
             'X3_CONTEXT', 'X3_OBRIGAT', 'X3_VLDUSER', 'X3_CBOX'   , 'X3_CBOXSPA', 'X3_CBOXENG', ;
             'X3_PICTVAR', 'X3_WHEN'   , 'X3_INIBRW' , 'X3_GRPSXG' , 'X3_FOLDER' , 'X3_PYME'   }

//
// Tabela AA1
//
aAdd( aSX3, { ;
	'AA1'																	, ; //X3_ARQUIVO
	'40'																	, ; //X3_ORDEM
	'AA1_VISTOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vistoriador?'															, ; //X3_TITULO
	'Inspector'																, ; //X3_TITSPA
	'Surveyor?'																, ; //X3_TITENG
	'Vistoriador?'															, ; //X3_DESCRIC
	'Inspector'																, ; //X3_DESCSPA
	'Surveyor'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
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
	'1=Sim;2=Nใo'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AA1'																	, ; //X3_ARQUIVO
	'41'																	, ; //X3_ORDEM
	'AA1_VISVLR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vis.Valores'															, ; //X3_TITULO
	'Vis.Valores'															, ; //X3_TITSPA
	'View Values'															, ; //X3_TITENG
	'Visualizar Valores'													, ; //X3_DESCRIC
	'Visualizar Valores'													, ; //X3_DESCSPA
	'View Values'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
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
	'1=Sim;2=Nใo'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AA1'																	, ; //X3_ARQUIVO
	'42'																	, ; //X3_ORDEM
	'AA1_VISPRO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vis.Proposta'															, ; //X3_TITULO
	'Vis.Proposta'															, ; //X3_TITSPA
	'ViewProposal'															, ; //X3_TITENG
	'Visualizar Proposta'													, ; //X3_DESCRIC
	'Visualizar Propuesta'													, ; //X3_DESCSPA
	'View Proposal'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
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
	'1=Sim;2=Nใo'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AA1'																	, ; //X3_ARQUIVO
	'43'																	, ; //X3_ORDEM
	'AA1_IMPPRO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Imp.Proposta'															, ; //X3_TITULO
	'Imp.Propuest'															, ; //X3_TITSPA
	'Imp.Proposal'															, ; //X3_TITENG
	'Importar Proposta'														, ; //X3_DESCRIC
	'Importar Propouesta'													, ; //X3_DESCSPA
	'Import Proposal'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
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
	'1=Sim;2=Nใo'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AA1'																	, ; //X3_ARQUIVO
	'44'																	, ; //X3_ORDEM
	'AA1_CATEGO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Categoria'																, ; //X3_TITULO
	'Categoria'																, ; //X3_TITSPA
	'Category'																, ; //X3_TITENG
	'Categoria de Produtos'													, ; //X3_DESCRIC
	'Categoria de Productos'												, ; //X3_DESCSPA
	'Product Category'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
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
	'1=Sim;2=Nใo'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AA1'																	, ; //X3_ARQUIVO
	'45'																	, ; //X3_ORDEM
	'AA1_ALTVIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Alt.Vist.Res'															, ; //X3_TITULO
	'Alt.Insp.Re'															, ; //X3_TITSPA
	'EditResp.Ins'															, ; //X3_TITENG
	'Altera Vist. Responsแvel'												, ; //X3_DESCRIC
	'Modifica Insp Responsable'												, ; //X3_DESCSPA
	'Edit Inspection Respons.'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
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
	'1=Sim;2=Nใo'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AA1'																	, ; //X3_ARQUIVO
	'46'																	, ; //X3_ORDEM
	'AA1_FTVIST'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filtrar Vist'															, ; //X3_TITULO
	'Filtrar Insp'															, ; //X3_TITSPA
	'Filter Insp.'															, ; //X3_TITENG
	'Filtrar Vistoria por Vist'												, ; //X3_DESCRIC
	'Filtrar Inspeccion por In'												, ; //X3_DESCSPA
	'Filter Inspection per Sur'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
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
	'1=Sim;2=Nใo'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AA1'																	, ; //X3_ARQUIVO
	'47'																	, ; //X3_ORDEM
	'AA1_CRMSIM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Simulador'																, ; //X3_TITULO
	'Simulador'																, ; //X3_TITSPA
	'Simulator'																, ; //X3_TITENG
	'CRM Simulador'															, ; //X3_DESCRIC
	'CRM Simulador'															, ; //X3_DESCSPA
	'CRM Simulator'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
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
	'1=Sim;2=Nใo'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

//
// Tabela AAT
//
aAdd( aSX3, { ;
	'AAT'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'AAT_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAT'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'AAT_CODVIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vistoria'																, ; //X3_TITULO
	'Inspeccion'															, ; //X3_TITSPA
	'Inspection'															, ; //X3_TITENG
	'C๓digo da Vist. T้cnica'												, ; //X3_DESCRIC
	'Codigo da Vist. Tecnica'												, ; //X3_DESCSPA
	'Technical Insp. Code'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'GETSXENUM("AAT","AAT_CODVIS")'											, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	'AAT'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'AAT_OPORTU'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Oportunidade'															, ; //X3_TITULO
	'Oportunidad'															, ; //X3_TITSPA
	'Opportunity'															, ; //X3_TITENG
	'Oportunidade de Venda'													, ; //X3_DESCRIC
	'Oportunidad de Venta'													, ; //X3_DESCSPA
	'Sale Opportunity'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("AD1") .AND. At270VdOpo()'									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'AD1AAT'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAT'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'AAT_OREVIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Rev. Oport.'															, ; //X3_TITULO
	'Rev. Oport.'															, ; //X3_TITSPA
	'Opport. Rev.'															, ; //X3_TITENG
	'Revisใo da Oportunidade'												, ; //X3_DESCRIC
	'Revision de la Oportunida'												, ; //X3_DESCSPA
	'Opportunity Review'													, ; //X3_DESCENG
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
	'AAT'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'AAT_ENTIDA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Entidade'																, ; //X3_TITULO
	'Ente'																	, ; //X3_TITSPA
	'Entity'																, ; //X3_TITENG
	'Entidade'																, ; //X3_DESCRIC
	'Ente'																	, ; //X3_DESCSPA
	'Entity'																, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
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
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Cliente;2=Prospect'													, ; //X3_CBOX
	'1=Cliente;2=Prospect'													, ; //X3_CBOXSPA
	'1=Client;2=Prospect'													, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAT'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'AAT_CODENT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'C๓digo'																, ; //X3_TITULO
	'Codigo'																, ; //X3_TITSPA
	'Code'																	, ; //X3_TITENG
	'C๓digo da Entidade'													, ; //X3_DESCRIC
	'Codigo del Ente'														, ; //X3_DESCSPA
	'Entity Code'															, ; //X3_DESCENG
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
	'001'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAT'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'AAT_LOJENT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Loja'																	, ; //X3_TITULO
	'Tienda'																, ; //X3_TITSPA
	'Store'																	, ; //X3_TITENG
	'Loja da Entidade'														, ; //X3_DESCRIC
	'Tienda del Ente'														, ; //X3_DESCSPA
	'Entity Store'															, ; //X3_DESCENG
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
	'002'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAT'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'AAT_NOMENT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome'																	, ; //X3_TITULO
	'Nombre'																, ; //X3_TITSPA
	'Name'																	, ; //X3_TITENG
	'Nome da Entidade'														, ; //X3_DESCRIC
	'Nombre del Ente'														, ; //X3_DESCSPA
	'Entity Name'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'At270RNEnt()'															, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'At270RNBrw("AAT_NOMENT")'												, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAT'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'AAT_VEND'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vendedor'																, ; //X3_TITULO
	'Vendedor'																, ; //X3_TITSPA
	'Seller'																, ; //X3_TITENG
	'C๓digo do Vendedor'													, ; //X3_DESCRIC
	'Codigo del Vendedor'													, ; //X3_DESCSPA
	'Seller Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("SA3")'														, ; //X3_VALID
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAT'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'AAT_NOMVEN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome'																	, ; //X3_TITULO
	'Nombre'																, ; //X3_TITSPA
	'Name'																	, ; //X3_TITENG
	'Nome do Vendedor'														, ; //X3_DESCRIC
	'Nombre del Vendedor'													, ; //X3_DESCSPA
	'Seller Name'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'IIF(!INCLUI,ALLTRIM(POSICIONE("SA3",1,XFILIAL("SA3")+M->AAT_VEND,"A3_NOME") ),"")', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAT'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'AAT_PROPOS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'No. Proposta'															, ; //X3_TITULO
	'Nบ Propuesta'															, ; //X3_TITSPA
	'Proposal Nr'															, ; //X3_TITENG
	'N๚mero da Proposta'													, ; //X3_DESCRIC
	'Numero de la Propuesta'												, ; //X3_DESCSPA
	'Proposal Number'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("ADY") .AND. At270VdPro()'									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'ADYAAT'																, ; //X3_F3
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
	'AAT'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'AAT_PREVIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Rev.Proposta'															, ; //X3_TITULO
	'Rev.Propuest'															, ; //X3_TITSPA
	'Proposta Rev'															, ; //X3_TITENG
	'Revisใo da Proposta'													, ; //X3_DESCRIC
	'Revision de la Propuesta'												, ; //X3_DESCSPA
	'Proposal Review'														, ; //X3_DESCENG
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAT'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'AAT_EMISSA'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Emissใo'																, ; //X3_TITULO
	'Emision'																, ; //X3_TITSPA
	'Issue'																	, ; //X3_TITENG
	'Data de Emissใo'														, ; //X3_DESCRIC
	'Fecha de Emision'														, ; //X3_DESCSPA
	'Issue Date'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'dDataBase'																, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	'AAT'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'AAT_VISTOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vistoriador'															, ; //X3_TITULO
	'Inspector'																, ; //X3_TITSPA
	'Surveyor'																, ; //X3_TITENG
	'C๓digo do Vistoriador'													, ; //X3_DESCRIC
	'Codigo del Inspector'													, ; //X3_DESCSPA
	'Surveyor Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("AA1")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'IIF(INCLUI,AT270RVIST(),"")'											, ; //X3_RELACAO
	'AA1AAT'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAT'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'AAT_NOMVIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome'																	, ; //X3_TITULO
	'Nombre'																, ; //X3_TITSPA
	'Name'																	, ; //X3_TITENG
	'Nome do Vistoriador'													, ; //X3_DESCRIC
	'Nombre del Inspector'													, ; //X3_DESCSPA
	'Surveyor Name'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'IIF(!EMPTY(M->AAT_VISTOR),ALLTRIM( POSICIONE("AA1",1,XFILIAL("AA1")+M->AAT_VISTOR,"AA1_NOMTEC") ) ,"")', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'At270RNBrw ("AAT_NOMVIS")'												, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAT'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'AAT_TABELA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tabela Pre็o'															, ; //X3_TITULO
	'Lista Precio'															, ; //X3_TITSPA
	'Price Table'															, ; //X3_TITENG
	'Tabela de Pre็o'														, ; //X3_DESCRIC
	'Lista de Precio'														, ; //X3_DESCSPA
	'Price Table'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("DA0")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'DA0'																	, ; //X3_F3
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAT'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'AAT_DTINI'																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Inicial'															, ; //X3_TITULO
	'Fecha Inicia'															, ; //X3_TITSPA
	'Start Date'															, ; //X3_TITENG
	'Data Inicial'															, ; //X3_DESCRIC
	'Fecha Inicial'															, ; //X3_DESCSPA
	'Start Date'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'At270VdDHr()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAT'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'AAT_HRINI'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hora Inicial'															, ; //X3_TITULO
	'Hora Inicial'															, ; //X3_TITSPA
	'Start Time'															, ; //X3_TITENG
	'Hora Inicial'															, ; //X3_DESCRIC
	'Hora Inicial'															, ; //X3_DESCSPA
	'Start Time'															, ; //X3_DESCENG
	'99:99'																	, ; //X3_PICTURE
	'AtVldHora(FwFldGet("AAT_HRINI")) .AND. At270VdDHr()'					, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAT'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'AAT_DTFIM'																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Final'															, ; //X3_TITULO
	'Fecha Final'															, ; //X3_TITSPA
	'Final Date'															, ; //X3_TITENG
	'Data Final'															, ; //X3_DESCRIC
	'Fecha Final'															, ; //X3_DESCSPA
	'Final Date'															, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'At270VdDHr()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAT'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'AAT_HRFIM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hora Final'															, ; //X3_TITULO
	'Hora Final'															, ; //X3_TITSPA
	'FInal Time'															, ; //X3_TITENG
	'Hora Final'															, ; //X3_DESCRIC
	'Hora Final'															, ; //X3_DESCSPA
	'Final Time'															, ; //X3_DESCENG
	'99:99'																	, ; //X3_PICTURE
	'AtVldHora(FwFldGet("AAT_HRFIM")) .AND. At270VdDHr()'					, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAT'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'AAT_STATUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Situa็ใo'																, ; //X3_TITULO
	'Situacion'																, ; //X3_TITSPA
	'Status'																, ; //X3_TITENG
	'Situa็ใo da Vistoria'													, ; //X3_DESCRIC
	'Situacion de Inspeccion'												, ; //X3_DESCSPA
	'Inspection Status'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("1234") .AND. At270VdSts()'									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Aberto;2=Agendado;3=Concluido;4=Cancelado'							, ; //X3_CBOX
	'1=Pendiente;2=Agendado;3=Concluido;4=Cancelado'						, ; //X3_CBOXSPA
	'1=Open;2=Scheduled;3=Concluded;4=Cancelled'							, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAT'																	, ; //X3_ARQUIVO
	'22'																	, ; //X3_ORDEM
	'AAT_OBSVIS'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Observa็๕es'															, ; //X3_TITULO
	'Observac.'																, ; //X3_TITSPA
	'Notes'																	, ; //X3_TITENG
	'Observa็๕es da Vistoria'												, ; //X3_DESCRIC
	'Observaciones inspeccion'												, ; //X3_DESCSPA
	'Inspection Notes'														, ; //X3_DESCENG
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

//
// Tabela AAU
//
aAdd( aSX3, { ;
	'AAU'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'AAU_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAU'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'AAU_ITEM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item'																	, ; //X3_TITULO
	'Item'																	, ; //X3_TITSPA
	'Item'																	, ; //X3_TITENG
	'Item'																	, ; //X3_DESCRIC
	'Item'																	, ; //X3_DESCSPA
	'Item'																	, ; //X3_DESCENG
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAU'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'AAU_PRODUT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Produto'																, ; //X3_TITULO
	'Producto'																, ; //X3_TITSPA
	'Product'																, ; //X3_TITENG
	'C๓digo do Produto'														, ; //X3_DESCRIC
	'Codigo del Producto'													, ; //X3_DESCSPA
	'Product Code'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SB1'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	'030'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAU'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'AAU_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Descri็ใo'																, ; //X3_TITULO
	'Descripcion'															, ; //X3_TITSPA
	'Description'															, ; //X3_TITENG
	'Descri็ใo do Produto'													, ; //X3_DESCRIC
	'Descripcion del Producto'												, ; //X3_DESCSPA
	'Product Description'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'IIF(!INCLUI,POSICIONE("SB1",1,XFILIAL("SB1")+AAU->AAU_PRODUT,"B1_DESC"),"")', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAU'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'AAU_UM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Unidade'																, ; //X3_TITULO
	'Unidad'																, ; //X3_TITSPA
	'Unit'																	, ; //X3_TITENG
	'Unidade de Medida Pri.'												, ; //X3_DESCRIC
	'Unidad de Medida Pri.'													, ; //X3_DESCSPA
	'Measurement Unit Pri.'													, ; //X3_DESCENG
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAU'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'AAU_MOEDA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Moeda'																	, ; //X3_TITULO
	'Moneda'																, ; //X3_TITSPA
	'Currency'																, ; //X3_TITENG
	'Moeda'																	, ; //X3_DESCRIC
	'Moneda'																, ; //X3_DESCSPA
	'Currency'																, ; //X3_DESCENG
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
	'AAU'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'AAU_QTDVEN'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	11																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Quantidade'															, ; //X3_TITULO
	'Cantidad'																, ; //X3_TITSPA
	'Amount'																, ; //X3_TITENG
	'Quantidade'															, ; //X3_DESCRIC
	'Cantidad'																, ; //X3_DESCSPA
	'Amount'																, ; //X3_DESCENG
	'@E 99,999,999.99'														, ; //X3_PICTURE
	'Positivo() .AND. !Vazio()'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(133) + Chr(128)														, ; //X3_RESERV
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAU'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'AAU_PRCVEN'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Prc Unitario'															, ; //X3_TITULO
	'Prc Unitario'															, ; //X3_TITSPA
	'Unit Price'															, ; //X3_TITENG
	'Pre็o Unitแrio Lํquido'												, ; //X3_DESCRIC
	'Precio Unitario Neto'													, ; //X3_DESCSPA
	'Net Unit Price'														, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
	'Positivo()'															, ; //X3_VALID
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
	'AAU'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'AAU_PRCTAB'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Prc Tabela'															, ; //X3_TITULO
	'Prc Lista'																, ; //X3_TITSPA
	'Table Price'															, ; //X3_TITENG
	'Pre็o da Tabela'														, ; //X3_DESCRIC
	'Precio da Lista'														, ; //X3_DESCSPA
	'Table Price'															, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
	'Positivo()'															, ; //X3_VALID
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAU'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'AAU_VLRTOT'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vlr. Total'															, ; //X3_TITULO
	'Vlr. Total'															, ; //X3_TITSPA
	'Total Vl.'																, ; //X3_TITENG
	'Valor Total'															, ; //X3_DESCRIC
	'Valor Total'															, ; //X3_DESCSPA
	'Total Value'															, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
	'Positivo()'															, ; //X3_VALID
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAU'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'AAU_TPPROD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tp. Produto'															, ; //X3_TITULO
	'Tp. Producto'															, ; //X3_TITSPA
	'Product Tp'															, ; //X3_TITENG
	'Tipo do Produto'														, ; //X3_DESCRIC
	'Tipo de Producto'														, ; //X3_DESCSPA
	'Product Type'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("123")'														, ; //X3_VALID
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
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Material Operacional;2=Mensal;3=Demanda'								, ; //X3_CBOX
	'1=Material Operacional;2=Mensual;3=Demanda'							, ; //X3_CBOXSPA
	'1=Operating Material;2=Monthly;3=Demand'								, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAU'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'AAU_OBSPRD'															, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Obs. Produto'															, ; //X3_TITULO
	'Obs. Produc.'															, ; //X3_TITSPA
	'Prod Notes'															, ; //X3_TITENG
	'Observa็๕es do Produto'												, ; //X3_DESCRIC
	'Observaciones del produc.'												, ; //X3_DESCSPA
	'Product Notes'															, ; //X3_DESCENG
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
	'AAU'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'AAU_PMS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Projeto PMS'															, ; //X3_TITULO
	'Proyecto PMS'															, ; //X3_TITSPA
	'PMS Project'															, ; //X3_TITENG
	'Projeto PMS'															, ; //X3_DESCRIC
	'Proyecto PMS'															, ; //X3_DESCSPA
	'PMS Project'															, ; //X3_DESCENG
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAU'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'AAU_ITPAI'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item Pai'																, ; //X3_TITULO
	'Item Princip'															, ; //X3_TITSPA
	'Father Item'															, ; //X3_TITENG
	'Item Pai'																, ; //X3_DESCRIC
	'Item Principal'														, ; //X3_DESCSPA
	'Father Item'															, ; //X3_DESCENG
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAU'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'AAU_ITPROP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item Prop'																, ; //X3_TITULO
	'Item Prop'																, ; //X3_TITSPA
	'Prop Item'																, ; //X3_TITENG
	'Item da Proposta'														, ; //X3_DESCRIC
	'Item de la Propuesta'													, ; //X3_DESCSPA
	'Proposal Item'															, ; //X3_DESCENG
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
	''																		, ; //X3_BROWSE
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
	'AAU'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'AAU_CODVIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vistoria'																, ; //X3_TITULO
	'Inspeccion'															, ; //X3_TITSPA
	'Inspection'															, ; //X3_TITENG
	'C๓digo da Vist. T้cnica'												, ; //X3_DESCRIC
	'Codigo de Insp Tecnica'												, ; //X3_DESCSPA
	'Technical Insp. Code'													, ; //X3_DESCENG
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AAU'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'AAU_FOLDER'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Folder'																, ; //X3_TITULO
	'Carpeta'																, ; //X3_TITSPA
	'Folder'																, ; //X3_TITENG
	'Folder'																, ; //X3_DESCRIC
	'Carpeta'																, ; //X3_DESCSPA
	'Folder'																, ; //X3_DESCENG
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
	'N'																		} ) //X3_PYME

//
// Tabela AD1
//
aAdd( aSX3, { ;
	'AD1'																	, ; //X3_ARQUIVO
	'30'																	, ; //X3_ORDEM
	'AD1_STATUS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Status'																, ; //X3_TITULO
	'Estatus'																, ; //X3_TITSPA
	'Status'																, ; //X3_TITENG
	'Status da Oportunidade'												, ; //X3_DESCRIC
	'Estatus de la Oportunidad'												, ; //X3_DESCSPA
	'Opportunity Status'													, ; //X3_DESCENG
	'@9'																	, ; //X3_PICTURE
	'A300VdVis() .AND. A300VProp(M->AD1_STATUS,M->AD1_NROPOR)'				, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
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
	'1=Aberto;2=Perdido;3=Suspenso;9=Encerrado'								, ; //X3_CBOX
	'1=Pendiente;2=Perdida;3=Suspensa;9=Finalizada'							, ; //X3_CBOXSPA
	'1=Open;2=Lost;3=Suspended;9=Finished'									, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'Ft320Stat()'															, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME


aAdd( aSX3, { ;
	'AD1'																	, ; //X3_ARQUIVO
	'51'																	, ; //X3_ORDEM
	'AD1_VISTEC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vist.T้cnica'															, ; //X3_TITULO
	'Insp Tecnica'															, ; //X3_TITSPA
	'Tech. Inspec'															, ; //X3_TITENG
	'Vistoria T้cnica?'														, ; //X3_DESCRIC
	'Inspeccion Tecnica'													, ; //X3_DESCSPA
	'Technical Inspection?'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Nใo'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AD1'																	, ; //X3_ARQUIVO
	'52'																	, ; //X3_ORDEM
	'AD1_CODVIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vistoria T้c'															, ; //X3_TITULO
	'Inspec Tec'															, ; //X3_TITSPA
	'Tech. Inspec'															, ; //X3_TITENG
	'C๓digo da Vist. T้cnica'												, ; //X3_DESCRIC
	'Codigo Inspecc. Tacnica'												, ; //X3_DESCSPA
	'Technical Inspection Code'												, ; //X3_DESCENG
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
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'AD1'																	, ; //X3_ARQUIVO
	'53'																	, ; //X3_ORDEM
	'AD1_SITVIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Sit.Vist.T้c'															, ; //X3_TITULO
	'Sit.Insp.Te'															, ; //X3_TITSPA
	'Tec Insp Sta'															, ; //X3_TITENG
	'Situa็ใo Vistoria T้c'													, ; //X3_DESCRIC
	'Situacion Inspc Tec'													, ; //X3_DESCSPA
	'Tec Inspection Status'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"4"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Em Aberto;2=Agendado;3=Concluida;4=Nenhuma'							, ; //X3_CBOX
	'1=Pendiente;2=Agendado;3=Concluida;4=Ninguna'							, ; //X3_CBOXSPA
	'1=Open; 2=Scheduled; 3= Concluded; None'								, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

//
// Tabela ADY
//
aAdd( aSX3, { ;
	'ADY'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'ADY_VISTEC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vist.T้cnica'															, ; //X3_TITULO
	'Insp. Tecnic'															, ; //X3_TITSPA
	'Tech. Inspec'															, ; //X3_TITENG
	'Vistoria T้cnica?'														, ; //X3_DESCRIC
	'Inspeccion Tecnica'													, ; //X3_DESCSPA
	'Technical Inspection?'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Sim;2=Nใo'															, ; //X3_CBOX
	'1=Si;2=No'																, ; //X3_CBOXSPA
	'1=Yes;2=No'															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

aAdd( aSX3, { ;
	'ADY'																	, ; //X3_ARQUIVO
	'22'																	, ; //X3_ORDEM
	'ADY_CODVIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Vistoria T้c'															, ; //X3_TITULO
	'Inspec Tec'															, ; //X3_TITSPA
	'Tech. Inspec'															, ; //X3_TITENG
	'C๓digo da Vist. T้cnica'												, ; //X3_DESCRIC
	'Codigo de la Inspc Tecnic'												, ; //X3_DESCSPA
	'Technical Inspection Code'												, ; //X3_DESCENG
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
	'ADY'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'ADY_SITVIS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Sit.Vist.T้c'															, ; //X3_TITULO
	'Sit. Inspc T'															, ; //X3_TITSPA
	'Tec Insp Sta'															, ; //X3_TITENG
	'Situa็ใo Vistoria T้c.'												, ; //X3_DESCRIC
	'Situacion Insp Tecnica'												, ; //X3_DESCSPA
	'Tec Inspection Status'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"4"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	'1=Em Aberto;2=Agendado;3=Concluida;4=Nenhuma'							, ; //X3_CBOX
	'1=Pendiente;2=Agendado;3=Concluida;4=Ninguna'							, ; //X3_CBOXSPA
	'1=Open; 2=Scheduled; 3= Concluded; None'								, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		} ) //X3_PYME

//
// Atualizando dicionแrio
//

nPosArq := aScan( aEstrut, { |x| AllTrim( x ) == 'X3_ARQUIVO' } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x ) == 'X3_ORDEM'   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x ) == 'X3_CAMPO'   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x ) == 'X3_TAMANHO' } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x ) == 'X3_GRPSXG'  } )

aSort( aSX3,,, { |x,y| x[nPosArq]+x[nPosOrd]+x[nPosCpo] < y[nPosArq]+y[nPosOrd]+y[nPosCpo] } )

oProcess:SetRegua2( Len( aSX3 ) )

dbSelectArea( 'SX3' )           
dbSetOrder( 2 )
cAliasAtu := ''

For nI := 1 To Len( aSX3 )

	//
	// Verifica se o campo faz parte de um grupo e ajsuta tamanho
	//
	If !Empty( aSX3[nI][nPosSXG] )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX3[nI][nPosSXG] ) )
			If aSX3[nI][nPosTam] <> SXG->XG_SIZE
				aSX3[nI][nPosTam] := SXG->XG_SIZE  
				//"O tamanho do campo "#" nao atualizado e foi mantido em ["#"   por pertencer ao grupo de campos ["
				cTexto += STR0057 + aSX3[nI][nPosCpo] + STR0058
				cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + ']'+ CRLF
				cTexto += STR0059 + SX3->X3_GRPSXG + ']' + CRLF + CRLF
			EndIf
		EndIf
	EndIf

	SX3->( dbSetOrder( 2 ) )

	If !( aSX3[nI][nPosArq] $ cAlias )
		cAlias += aSX3[nI][nPosArq] + '/'
		aAdd( aArqUpd, aSX3[nI][nPosArq] )
	EndIf

	If !SX3->( dbSeek( PadR( aSX3[nI][nPosCpo], nTamSeek ) ) )

		//
		// Busca ultima ocorrencia do alias
		//
		If ( aSX3[nI][nPosArq] <> cAliasAtu )
			cSeqAtu   := '00'
			cAliasAtu := aSX3[nI][nPosArq]

			dbSetOrder( 1 )
			SX3->( dbSeek( cAliasAtu + 'ZZ', .T. ) )
			dbSkip( -1 )

			If ( SX3->X3_ARQUIVO == cAliasAtu )
				cSeqAtu := SX3->X3_ORDEM
			EndIf

			nSeqAtu := Val( RetAsc( cSeqAtu, 3, .F. ) )
		EndIf

		nSeqAtu++
		cSeqAtu := RetAsc( Str( nSeqAtu ), 2, .T. )

		RecLock( 'SX3', .T. )
		For nJ := 1 To Len( aSX3[nI] )
			If     nJ == 2    // Ordem
				FieldPut( FieldPos( aEstrut[nJ] ), cSeqAtu )

			ElseIf FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )

			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

		cTexto += STR0060 + aSX3[nI][nPosCpo] + CRLF    // "Criado o campo "

	Else

		//
		// Verifica se o campo faz parte de um grupo e ajsuta tamanho
		//
		If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG]
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( SX3->X3_GRPSXG ) )
				If aSX3[nI][nPosTam] <> SXG->XG_SIZE
					aSX3[nI][nPosTam] := SXG->XG_SIZE
					cTexto += STR0057 + aSX3[nI][nPosCpo] + STR0058
					cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + ']'+ CRLF
					cTexto += STR0059 + SX3->X3_GRPSXG + ']' + CRLF + CRLF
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
				PadR( StrTran( AllToChar( SX3->( FieldGet( nJ ) ) ), ' ', '' ), 250 ) <> ;
				PadR( StrTran( AllToChar( aSX3[nI][nJ] )           , ' ', '' ), 250 ) .AND. ;
				AllTrim( SX3->( FieldName( nJ ) ) ) <> 'X3_ORDEM'
                //"O campo "#" estแ com o "#" com o conte๚do"#"que serแ substituido pelo NOVO conte๚do"#"Deseja substituir ? "
				cMsg := STR0061 + aSX3[nI][nPosCpo] + STR0062 + SX3->( FieldName( nJ ) ) + ;
				STR0063 + CRLF + ;
				'[' + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) ) + ']' + CRLF + ;
				STR0064 + CRLF + ;
				'[' + RTrim( AllToChar( aSX3[nI][nJ] ) ) + ']' + CRLF + ;
				STR0065

				If	lTodosSim
					nOpcA := 1
				ElseIf  lTodosNao
					nOpcA := 2
				Else 
					//"ATUALIZAวรO DE DICIONมRIOS E TABELAS"#"Sim"#"Nใo"#"Sim p/Todos"#"Nใo p/Todos"#"Diferen็a de conte๚do - SX3"
					nOpcA := Aviso(STR0066, cMsg, { STR0067, STR0068, STR0069, STR0070 }, 3,STR0071 )
					lTodosSim := ( nOpcA == 3 )
					lTodosNao := ( nOpcA == 4 )

					If lTodosSim
						nOpcA := 1 
						//"Foi selecionada a op็ใo de REALIZAR TODAS altera็๕es no SX3 e NรO MOSTRAR mais a tela de aviso."#"Confirma a a็ใo [Sim p/Todos] ?"
						lTodosSim := MsgNoYes( STR0072 + CRLF + STR0073 )
					EndIf

					If lTodosNao
						nOpcA := 2
						// "Foi selecionada a op็ใo de NรO REALIZAR nenhuma altera็ใo no SX3 que esteja diferente da base e NรO MOSTRAR mais a tela de aviso."#"Confirma esta a็ใo [Nใo p/Todos]?"
						lTodosNao := MsgNoYes(STR0074 + CRLF + STR0075 )
					EndIf

				EndIf

				If nOpcA == 1  
				    //"Alterado o campo "#" de ["#"            para ["
					cTexto += STR0076 + aSX3[nI][nPosCpo] + CRLF
					cTexto += '   ' + PadR( SX3->( FieldName( nJ ) ), 10 ) + STR0077 + AllToChar( SX3->( FieldGet( nJ ) ) ) + ']' + CRLF
					cTexto += STR0078 + AllToChar( aSX3[nI][nJ] )          + ']' + CRLF + CRLF

					RecLock( 'SX3', .F. )
					FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
					dbCommit()
					MsUnLock()

				EndIf

			EndIf

		Next

	EndIf

	oProcess:IncRegua2(STR0079)    // "Atualizando Campos de Tabelas (SX3)..."

Next nI

cTexto += CRLF + STR0080 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF     // "Final da Atualizacao do SX3"

Return aClone( aSX3 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSIX บ Autor ณ TOTVS Protheus     บ Data ณ  01/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SIX - Indices       ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSIX   - Gerado por EXPORDIC / Upd. V.4.5.2 EFS        ณฑฑ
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

cTexto  += STR0081 + CRLF + CRLF   // "Inicio da Atualizacao do SIX"

aEstrut := { 'INDICE' , 'ORDEM' , 'CHAVE', 'DESCRICAO', 'DESCSPA'  , ;
             'DESCENG', 'PROPRI', 'F3'   , 'NICKNAME' , 'SHOWPESQ' }

//
// Tabela AAT
//
aAdd( aSIX, { ;
	'AAT'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'AAT_FILIAL+AAT_CODVIS'													, ; //CHAVE
	'Vistoria'																, ; //DESCRICAO
	'Inspeccion'															, ; //DESCSPA
	'Inspection'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'AAT'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'AAT_FILIAL+AAT_OPORTU+AAT_PROPOS'										, ; //CHAVE
	'Oportunidade + No. Proposta'											, ; //DESCRICAO
	'Oportunidad + Nบ Propuesta'											, ; //DESCSPA
	'Opportunity + Proposal Nr'												, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'AAT'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'AAT_FILIAL+AAT_VISTOR+AAT_STATUS'										, ; //CHAVE
	'Vistoriador + Situa็ใo'												, ; //DESCRICAO
	'Inspector + Situacion'													, ; //DESCSPA
	'Surveyor + Status'														, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela AAU
//
aAdd( aSIX, { ;
	'AAU'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'AAU_FILIAL+AAU_CODVIS+AAU_ITEM'										, ; //CHAVE
	'Vistoria + Item'														, ; //DESCRICAO
	'Inspeccion + Item'														, ; //DESCSPA
	'Inspection + Item'														, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'AAU'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'AAU_FILIAL+AAU_CODVIS+AAU_FOLDER+AAU_ITEM'								, ; //CHAVE
	'Vistoria + Folder + Item'												, ; //DESCRICAO
	'Inspeccion + Carpeta + Item'											, ; //DESCSPA
	'Inspection + Folder + Item'											, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ


//
// Tabela AF1
//
aAdd( aSIX, { ;
	'AF1'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'AF1_FILIAL+AF1_CODORC+AF1_TIPO'										, ; //CHAVE
	'Orcamento + Tipo Modelo'												, ; //DESCRICAO
	'Presupuesto + Tipo Modelo'												, ; //DESCSPA
	'Budget + Model Type'													, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( 'SIX' )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		RecLock( 'SIX', .T. )
		lDelInd := .F.
		cTexto += STR0082 + aSIX[nI][1] + '/' + aSIX[nI][2] + ' - ' + aSIX[nI][3] + CRLF    // "อndice criado "
	Else
		lAlt := .T.
		RecLock( 'SIX', .F. )
	EndIf

	If !StrTran( Upper( AllTrim( CHAVE )       ), ' ', '') == ;
	    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), ' ', '' )
		aAdd( aArqUpd, aSIX[nI][1] )

		If lAlt
			lDelInd := .T.  // Se for alteracao precisa apagar o indice do banco
			cTexto += STR0083 + aSIX[nI][1] + '/' + aSIX[nI][2] + ' - ' + aSIX[nI][3] + CRLF   // "อndice alterado "
		EndIf

		For nJ := 1 To Len( aSIX[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
			EndIf
		Next nJ

		If lDelInd
			TcInternal( 60, RetSqlName( aSIX[nI][1] ) + '|' + RetSqlName( aSIX[nI][1] ) + aSIX[nI][2] ) // Exclui sem precisar baixar o TOP
		EndIf

	EndIf

	dbCommit()
	MsUnLock()

	oProcess:IncRegua2(STR0084)     // "Atualizando ํndices..."

Next nI

cTexto += CRLF + STR0085 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF   // "Final da Atualizacao do SIX"

Return aClone( aSIX )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX6 บ Autor ณ TOTVS Protheus     บ Data ณ  01/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX6 - Parโmetros    ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX6   - Gerado por EXPORDIC / Upd. V.4.5.2 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX6( cTexto )
Local aEstrut   := {}
Local aSX6      := {}
Local cAlias    := ''
Local cMsg      := ''
Local lContinua := .T.
Local lReclock  := .T.
Local lTodosNao := .F.
Local lTodosSim := .T.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0
Local nTamFil   := Len( SX6->X6_FIL )
Local nTamVar   := Len( SX6->X6_VAR )

cTexto  += STR0086 + CRLF + CRLF    // "Inicio da Atualizacao do SX6"

aEstrut := { 'X6_FIL'    , 'X6_VAR'  , 'X6_TIPO'   , 'X6_DESCRIC', 'X6_DSCSPA' , 'X6_DSCENG' , 'X6_DESC1'  , 'X6_DSCSPA1',;
             'X6_DSCENG1', 'X6_DESC2', 'X6_DSCSPA2', 'X6_DSCENG2', 'X6_CONTEUD', 'X6_CONTSPA', 'X6_CONTENG', 'X6_PROPRI' , 'X6_PYME' }

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_HABACES'															, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	'Habilita a verifica็ใo de exist๊ncia de acess๓rios'					, ; //X6_DESCRIC
	'Habilita la verificacion de existencia de accesori'					, ; //X6_DSCSPA
	'Enables the checking of existence of accessories'						, ; //X6_DSCENG
	'para o produto selecionado na Proposta Comercial o'					, ; //X6_DESC1
	'para el producto seleccionado en la Prop Comercial'					, ; //X6_DSCSPA1
	'for the product selected in Commercial Proposal'						, ; //X6_DSCENG1
	'u na Vistoria T้cnica.'												, ; //X6_DESC2
	'o una Inspeccion Tecnica'												, ; //X6_DSCSPA2
	'or in Technical Inspection.'											, ; //X6_DSCENG2
	'.F.'																	, ; //X6_CONTEUD
	'.F.'																	, ; //X6_CONTSPA
	'.F.'																	, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_MULVIST'															, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	'Permite m๚ltipla Vistorias T้cnica para Oportunida'					, ; //X6_DESCRIC
	'Permite multiples Inspc Tecnicas para Oportunida'						, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	'de de Venda e Proposta Comercial.'										, ; //X6_DESC1
	'd de Venta y Propuesta Comercial.'										, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'.F.'																	, ; //X6_CONTEUD
	'.F.'																	, ; //X6_CONTSPA
	'.F.'																	, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'N'																		} ) //X6_PYME

//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSX6 ) )

dbSelectArea( 'SX6' )
dbSetOrder( 1 )

For nI := 1 To Len( aSX6 )
	lContinua := .T.
	lReclock  := .T.

	If SX6->( dbSeek( PadR( aSX6[nI][1], nTamFil ) + PadR( aSX6[nI][2], nTamVar ) ) )
		lReclock  := .F.

		If !StrTran( SX6->X6_CONTEUD, ' ', '' ) == StrTran( aSX6[nI][13], ' ', '' )
             
			// "O parโmetro "#" estแ com o conte๚do"#", que ้ serแ substituido pelo NOVO conte๚do "#"Deseja substituir ? "
			cMsg := STR0087 + aSX6[nI][2] + STR0088 + CRLF + ;
			'[' + RTrim( StrTran( SX6->X6_CONTEUD, ' ', '' ) ) + ']' + CRLF + ;
			STR0089 + CRLF + ;
			'[' + RTrim( StrTran( aSX6[nI][13]   , ' ', '' ) ) + ']' + CRLF + ;
			STR0090

			If	lTodosSim
				nOpcA := 1
			ElseIf  lTodosNao
				nOpcA := 2
			Else
				//"ATUALIZAวรO DE DICIONมRIOS E TABELAS"#"Sim", "Nใo", "Sim p/Todos", "Nใo p/Todos"#"Diferen็a de conte๚do - SX6" 
				nOpcA := Aviso(STR0091, cMsg, { STR0092, STR0093, STR0094,STR0095 }, 3,STR0096 )
				lTodosSim := ( nOpcA == 3 )
				lTodosNao := ( nOpcA == 4 )

				If lTodosSim
					nOpcA := 1
					// "Foi selecionada a op็ใo de REALIZAR TODAS altera็๕es no SX6 e NรO MOSTRAR mais a tela de aviso."#"Confirma a a็ใo [Sim p/Todos] ?"
					lTodosSim := MsgNoYes(STR0097 + CRLF + STR0098 )
				EndIf

				If lTodosNao
					nOpcA := 2 
					// "Foi selecionada a op็ใo de NรO REALIZAR nenhuma altera็ใo no SX6 que esteja diferente da base e NรO MOSTRAR mais a tela de aviso."#"Confirma esta a็ใo [Nใo p/Todos]?"
					lTodosNao := MsgNoYes(STR0099 + CRLF + STR0100 )
				EndIf

			EndIf

			lContinua := ( nOpcA == 1 )

			If lContinua
		   		// "Foi alterado o parโmetro "#" de ["#" para ["
				cTexto += STR0101 + aSX6[nI][1] + aSX6[nI][2] + STR0102 + ;
				AllTrim( SX6->X6_CONTEUD ) + ']' + STR0103 + AllTrim( aSX6[nI][13] ) + ']' + CRLF
			EndIf

		Else
			lContinua := .F.
		EndIf

	Else
		// "Foi incluํdo o parโmetro "#" Conte๚do ["
		cTexto += STR0104 + aSX6[nI][1] + aSX6[nI][2] + STR0105 + AllTrim( aSX6[nI][13] ) + ']'+ CRLF

	EndIf

	If lContinua

		If !( aSX6[nI][1] $ cAlias )
			cAlias += aSX6[nI][1] + '/'
		EndIf

		RecLock( 'SX6', lReclock )
		For nJ := 1 To Len( aSX6[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX6[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()

		oProcess:IncRegua2(STR0106)      // "Atualizando Arquivos (SX6)..."

	EndIf

Next nI

cTexto += CRLF + STR0107 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF  // "Final da Atualizacao do SX6"

Return aClone( aSX6 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX7 บ Autor ณ TOTVS Protheus     บ Data ณ  01/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX7 - Gatilhos      ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX7   - Gerado por EXPORDIC / Upd. V.4.5.2 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX7( cTexto )
Local aEstrut   := {}
Local aSX7      := {}
Local cAlias    := ''
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )

cTexto  += STR0108 + CRLF + CRLF    // "Inicio da Atualizacao do SX7"

aEstrut := { 'X7_CAMPO', 'X7_SEQUENC', 'X7_REGRA', 'X7_CDOMIN', 'X7_TIPO', 'X7_SEEK', ;
             'X7_ALIAS', 'X7_ORDEM'  , 'X7_CHAVE', 'X7_PROPRI', 'X7_CONDIC' }


//
// Campo AAT_OPORTU
//
aAdd( aSX7, { ;
	'AAT_OPORTU'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'AD1->AD1_REVISA'														, ; //X7_REGRA
	'AAT_OREVIS'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'AD1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("AD1")+M->AAT_OPORTU'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo AAT_OREVIS
//
aAdd( aSX7, { ;
	'AAT_OREVIS'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'At270Oport()'															, ; //X7_REGRA
	'AAT_ENTIDA'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo AAT_PROPOS
//
aAdd( aSX7, { ;
	'AAT_PROPOS'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'ADY->ADY_PREVIS'														, ; //X7_REGRA
	'AAT_PREVIS'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'ADY'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("AAT")+M->AAT_PROPOS'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo AAT_VISTOR
//
aAdd( aSX7, { ;
	'AAT_VISTOR'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'AA1->AA1_NOMTEC'														, ; //X7_REGRA
	'AAT_NOMVIS'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'AA1'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("AA1")+M->AAT_VISTOR'											, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSX7 ) )

dbSelectArea( 'SX7' )
dbSetOrder( 1 )

For nI := 1 To Len( aSX7 )

	If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ) )

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + '/'
			cTexto += STR0109 + aSX7[nI][1] + '/' + aSX7[nI][2] + CRLF      //"Foi incluํdo o gatilho "
		EndIf

		RecLock( 'SX7', .T. )
	Else

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + '/'
			cTexto += STR0110 + aSX7[nI][1] + '/' + aSX7[nI][2] + CRLF     // "Foi alterado o gatilho "
		EndIf

		RecLock( 'SX7', .F. )
	EndIf

	For nJ := 1 To Len( aSX7[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSX7[nI][nJ] )
		EndIf
	Next nJ

	dbCommit()
	MsUnLock()

	oProcess:IncRegua2(STR0111)               // "Atualizando Arquivos (SX7)..."

Next nI

cTexto += CRLF + STR0112 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF       // "Final da Atualizacao do SX7"

Return aClone( aSX7 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSXA บ Autor ณ TOTVS Protheus     บ Data ณ  01/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SXA - Pastas        ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSXA   - Gerado por EXPORDIC / Upd. V.4.5.2 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSXA( cTexto )
Local aEstrut   := {}
Local aSXA      := {}
Local cAlias    := ''
Local nI        := 0
Local nJ        := 0

cTexto  += STR0113 + CRLF + CRLF    // "Inicio da Atualizacao do SXA"

aEstrut := { 'XA_ALIAS', 'XA_ORDEM', 'XA_DESCRIC', 'XA_DESCSPA', 'XA_DESCENG', 'XA_PROPRI' }

//
// Tabela AA1
//
aAdd( aSXA, { ;
	'AA1'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	'Cadastrais'															, ; //XA_DESCRIC
	'De Registro'															, ; //XA_DESCSPA
	'Register'																, ; //XA_DESCENG
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'AA1'																	, ; //XA_ALIAS
	'2'																		, ; //XA_ORDEM
	'Perfil do Vistoriador'													, ; //XA_DESCRIC
	'Perfil del Inspector'													, ; //XA_DESCSPA
	'Surveyor Profile'														, ; //XA_DESCENG
	'S'																		} ) //XA_PROPRI

//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSXA ) )

dbSelectArea( 'SXA' )
dbSetOrder( 1 )

For nI := 1 To Len( aSXA )

	If !SXA->( dbSeek( aSXA[nI][1] + aSXA[nI][2] ) )

		If !( aSXA[nI][1] $ cAlias )
			cAlias += aSXA[nI][1] + '/'
		EndIf

		RecLock( 'SXA', .T. )
		For nJ := 1 To Len( aSXA[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSXA[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()

		cTexto += STR0114 + aSXA[nI][1] + '/' + aSXA[nI][2]  + CRLF        // "Foi incluํda a pasta "

		oProcess:IncRegua2(STR0115)             							 // "Atualizando Arquivos (SXA)..."

	EndIf

Next nI

cTexto += CRLF + STR0116 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF   // "Final da Atualizacao do SXA"

Return aClone( aSXA )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSXB บ Autor ณ TOTVS Protheus     บ Data ณ  01/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SXB - Consultas Pad ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSXB   - Gerado por EXPORDIC / Upd. V.4.5.2 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSXB( cTexto )
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ''
Local cMsg      := ''
Local lTodosNao := .F.
Local lTodosSim := .T.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0

cTexto  += STR0117 + CRLF + CRLF        // "Inicio da Atualizacao do SXB"

aEstrut := { 'XB_ALIAS',  'XB_TIPO'   , 'XB_SEQ'    , 'XB_COLUNA' , ;
             'XB_DESCRI', 'XB_DESCSPA', 'XB_DESCENG', 'XB_CONTEM' }


//
// Consulta AA1AAT
//
aAdd( aSXB, { ;
	'AA1AAT'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Atend. Vistoriador'													, ; //XB_DESCRI
	'Rep Inspector'															, ; //XB_DESCSPA
	'Attend. Surveyor'														, ; //XB_DESCENG
	'AA1'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AA1AAT'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Atendente'																, ; //XB_DESCRI
	'Representante'															, ; //XB_DESCSPA
	'Attendant'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AA1AAT'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Nome Atend.'															, ; //XB_DESCRI
	'Nombre Repres'															, ; //XB_DESCSPA
	'Attend. Name'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AA1AAT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Atendente'																, ; //XB_DESCRI
	'Representante'															, ; //XB_DESCSPA
	'Attendant'																, ; //XB_DESCENG
	'AA1_CODTEC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AA1AAT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome Atend.'															, ; //XB_DESCRI
	'Nombre Repres'															, ; //XB_DESCSPA
	'Attend. Name'															, ; //XB_DESCENG
	'AA1_NOMTEC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AA1AAT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Funcao'																, ; //XB_DESCRI
	'Funcion'																, ; //XB_DESCSPA
	'Role'																	, ; //XB_DESCENG
	'AA1_FUNCAO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AA1AAT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Regiao'																, ; //XB_DESCRI
	'Region'																, ; //XB_DESCSPA
	'Region'																, ; //XB_DESCENG
	'AA1_REGIAO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AA1AAT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Atendente'																, ; //XB_DESCRI
	'Representante'															, ; //XB_DESCSPA
	'Attendant'																, ; //XB_DESCENG
	'AA1_CODTEC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AA1AAT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Nome Atend.'															, ; //XB_DESCRI
	'Nombre Repres'															, ; //XB_DESCSPA
	'Attend. Name'															, ; //XB_DESCENG
	'AA1_NOMTEC'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AA1AAT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Funcao'																, ; //XB_DESCRI
	'Funcion'																, ; //XB_DESCSPA
	'Role'																	, ; //XB_DESCENG
	'AA1_FUNCAO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AA1AAT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Regiao'																, ; //XB_DESCRI
	'Region'																, ; //XB_DESCSPA
	'Region'																, ; //XB_DESCENG
	'AA1_REGIAO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AA1AAT'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'AA1->AA1_CODTEC'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AA1AAT'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'AA1->AA1_VISTOR == "1"'												} ) //XB_CONTEM


//
// Consulta AD1AAT
//
aAdd( aSXB, { ;
	'AD1AAT'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Oportunidade'															, ; //XB_DESCRI
	'Oportunidad'															, ; //XB_DESCSPA
	'Opportunity'															, ; //XB_DESCENG
	'AD1'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AD1AAT'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Oportunidade'															, ; //XB_DESCRI
	'Oportunidad'															, ; //XB_DESCSPA
	'Opportunity'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AD1AAT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Oportunidade'															, ; //XB_DESCRI
	'Oportunidad'															, ; //XB_DESCSPA
	'Opportunity'															, ; //XB_DESCENG
	'AD1_NROPOR'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AD1AAT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Revisao'																, ; //XB_DESCRI
	'Revision'																, ; //XB_DESCSPA
	'Review'																, ; //XB_DESCENG
	'AD1_REVISA'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AD1AAT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descripcion'															, ; //XB_DESCSPA
	'Description'															, ; //XB_DESCENG
	'AD1_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AD1AAT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Data'																	, ; //XB_DESCRI
	'Fecha'																	, ; //XB_DESCSPA
	'Date'																	, ; //XB_DESCENG
	'AD1_DATA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AD1AAT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Vendedor'																, ; //XB_DESCRI
	'Vendedor'																, ; //XB_DESCSPA
	'Sales Representative'													, ; //XB_DESCENG
	'AD1_VEND'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AD1AAT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Cliente'																, ; //XB_DESCRI
	'Cliente'																, ; //XB_DESCSPA
	'Customer'																, ; //XB_DESCENG
	'AD1_CODCLI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AD1AAT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Loja'																	, ; //XB_DESCRI
	'Tienda'																, ; //XB_DESCSPA
	'Store'																	, ; //XB_DESCENG
	'AD1_LOJCLI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AD1AAT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Prospect'																, ; //XB_DESCRI
	'Prospect'																, ; //XB_DESCSPA
	'Prospect'																, ; //XB_DESCENG
	'AD1_PROSPE'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AD1AAT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Loja Prosp.'															, ; //XB_DESCRI
	'Tienda Prosp.'															, ; //XB_DESCSPA
	'Prosp. Store'															, ; //XB_DESCENG
	'AD1_LOJPRO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AD1AAT'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'AD1->AD1_NROPOR'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AD1AAT'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'AD1->AD1_STATUS == "1"'												} ) //XB_CONTEM


//
// Consulta ADYAAT
//
aAdd( aSXB, { ;
	'ADYAAT'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Propostas por Oport.'													, ; //XB_DESCRI
	'Propuestas por Oport'													, ; //XB_DESCSPA
	'Proposals per Opport'													, ; //XB_DESCENG
	'ADY'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'ADYAAT'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Proposta No.'															, ; //XB_DESCRI
	'Propuesta No.'															, ; //XB_DESCSPA
	'Proposal No.'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'ADYAAT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Proposta No.'															, ; //XB_DESCRI
	'Propuesta No.'															, ; //XB_DESCSPA
	'Proposal No.'															, ; //XB_DESCENG
	'ADY_PROPOS'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'ADYAAT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Rev. Propost'															, ; //XB_DESCRI
	'Rev. Propuest'															, ; //XB_DESCSPA
	'Rev. Proposal'															, ; //XB_DESCENG
	'ADY_PREVIS'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'ADYAAT'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Data'																	, ; //XB_DESCRI
	'Fecha'																	, ; //XB_DESCSPA
	'Date'																	, ; //XB_DESCENG
	'ADY_DATA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'ADYAAT'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'ADY->ADY_PROPOS'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'ADYAAT'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'ADY->ADY_OPORTU == M->AAT_OPORTU'										} ) //XB_CONTEM


//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSXB ) )

dbSelectArea( 'SXB' )
dbSetOrder( 1 )

For nI := 1 To Len( aSXB )

	If !Empty( aSXB[nI][1] )

		If !SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )

			If !( aSXB[nI][1] $ cAlias )
				cAlias += aSXB[nI][1] + '/'
				cTexto += STR0118 + aSXB[nI][1] + CRLF    // "Foi incluํda a consulta padrใo "
			EndIf

			RecLock( 'SXB', .T. )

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
					!StrTran( AllToChar( SXB->( FieldGet( nJ ) ) ), ' ', '' ) == ;
					 StrTran( AllToChar( aSXB[nI][nJ]            ), ' ', '' )
      				// "A consulta padrao "#" estแ com o "#" com o conte๚do"#", e este ้ diferente do conte๚do"#"Deseja substituir ? "
					cMsg := STR0119 + aSXB[nI][1] + STR0120 + SXB->( FieldName( nJ ) ) + ;
					STR0121 + CRLF + ;
					'[' + RTrim( AllToChar( SXB->( FieldGet( nJ ) ) ) ) + ']' + CRLF + ;
					STR0122 + CRLF + ;
					'[' + RTrim( AllToChar( aSXB[nI][nJ] ) ) + ']' + CRLF +;
					STR0123

					If	lTodosSim
						nOpcA := 1
					ElseIf  lTodosNao
						nOpcA := 2
					Else
						// "ATUALIZAวรO DE DICIONมRIOS E TABELAS"#{ "Sim", "Nใo", "Sim p/Todos", "Nใo p/Todos" }#"Diferen็a de conte๚do - SXB"
						nOpcA := Aviso(STR0124,cMsg,{STR0125, STR0126, STR0127, STR0128 },3,STR0129)
						lTodosSim := ( nOpcA == 3 )
						lTodosNao := ( nOpcA == 4 )

						If lTodosSim
							nOpcA := 1
							// "Foi selecionada a op็ใo de REALIZAR TODAS altera็๕es no SXB e NรO MOSTRAR mais a tela de aviso."#"Confirma a a็ใo [Sim p/Todos] ?"
							lTodosSim := MsgNoYes(STR0130 + CRLF + STR0131 )
						EndIf

						If lTodosNao
							nOpcA := 2 
							//"Foi selecionada a op็ใo de NรO REALIZAR nenhuma altera็ใo no SXB que esteja diferente da base e NรO MOSTRAR mais a tela de aviso."#"Confirma esta a็ใo [Nใo p/Todos]?"
							lTodosNao := MsgNoYes(STR0132 + CRLF + STR0133)
						EndIf

					EndIf
                                     
					If nOpcA == 1
						RecLock( 'SXB', .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
						dbCommit()
						MsUnLock()

						If !( aSXB[nI][1] $ cAlias )
							cAlias += aSXB[nI][1] + '/'
							cTexto += STR0134 + aSXB[nI][1] + CRLF  //"Foi Alterada a consulta padrao "
						EndIf

					EndIf

				EndIf

			Next

		EndIf

	EndIf

	oProcess:IncRegua2(STR0135)     // "Atualizando Consultas Padroes (SXB)..." 

Next nI

cTexto += CRLF + STR0136 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF         // "Final da Atualizacao do SXB" 

Return aClone( aSXB )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuHlp บ Autor ณ TOTVS Protheus     บ Data ณ  01/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao dos Helps de Campos    ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuHlp   - Gerado por EXPORDIC / Upd. V.4.5.2 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuHlp( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto += STR0137 + CRLF + CRLF  // "Inicio da Atualizacao de Helps"


oProcess:IncRegua2(STR0138)       // "Atualizando os Helps..."

//
// Helps Tabela AA1
//
aHlpPor := {}
aAdd(aHlpPor,STR0139)		// "Indica se o atendente tem perfil de"
aAdd(aHlpPor,STR0140)      // "vistoriador para realizar a vistoria"
aAdd(aHlpPor,STR0141)      // "t้cnica." 
aHlpEng := {}  
aAdd(aHlpEng,STR0139)		// "Indica se o atendente tem perfil de"
aAdd(aHlpEng,STR0140)      // "vistoriador para realizar a vistoria"
aAdd(aHlpEng,STR0141)      // "t้cnica." 
aHlpSpa := {} 
aAdd(aHlpSpa,STR0139)		// "Indica se o atendente tem perfil de"
aAdd(aHlpSpa,STR0140)      // "vistoriador para realizar a vistoria"
aAdd(aHlpSpa,STR0141)      // "t้cnica." 

PutHelp( 'PAA1_VISTOR', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0142 + CRLF	// "Atualizado o Help do campo AA1_VISTOR" 

aHlpPor := {}
aAdd(aHlpPor,STR0143)		// "Permite  o vistoriador visualizar os"
aAdd(aHlpPor,STR0144)		// "campos de valores dos produtos e"
aAdd(aHlpPor,STR0145)		// "acess๓rios."
aHlpEng := {} 
aAdd(aHlpEng,STR0143)		// "Permite  o vistoriador visualizar os"
aAdd(aHlpEng,STR0144)		// "campos de valores dos produtos e"
aAdd(aHlpEng,STR0145)		// "acess๓rios."
aHlpSpa := {}
aAdd(aHlpSpa,STR0143)		// "Permite  o vistoriador visualizar os"
aAdd(aHlpSpa,STR0144)		// "campos de valores dos produtos e"
aAdd(aHlpSpa,STR0145)		// "acess๓rios."                                            

PutHelp( 'PAA1_VISVLR', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0146 + CRLF           // "Atualizado o Help do campo AA1_VISVLR" 

aHlpPor := {}
aAdd(aHlpPor,STR0147)   // "Permite o vistoriador visualizar a"
aAdd(aHlpPor,STR0148)   // "proposta comercial."
aHlpEng := {}
aAdd(aHlpEng,STR0147)   // "Permite o vistoriador visualizar a"
aAdd(aHlpEng,STR0148)   // "proposta comercial."
aHlpSpa := {}
aAdd(aHlpSpa,STR0147)   // "Permite o vistoriador visualizar a"
aAdd(aHlpSpa,STR0148)   // "proposta comercial."                                                

PutHelp( 'PAA1_VISPRO', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0149 + CRLF    // "Atualizado o Help do campo AA1_VISPRO"

aHlpPor := {}
aAdd(aHlpPor,STR0150)   // "Permite o Vistoriador importar a"
aAdd(aHlpPor,STR0151)	// "proposta comercial para vistoria"
aAdd(aHlpPor,STR0152)	// "t้cnica."
aHlpEng := {}
aAdd(aHlpEng,STR0150)   // "Permite o Vistoriador importar a"
aAdd(aHlpEng,STR0151)	// "proposta comercial para vistoria"
aAdd(aHlpEng,STR0152)	// "t้cnica."
aHlpSpa := {}                       
aAdd(aHlpSpa,STR0150)   // "Permite o Vistoriador importar a"
aAdd(aHlpSpa,STR0151)	// "proposta comercial para vistoria"
aAdd(aHlpSpa,STR0152)	// "t้cnica."

PutHelp( 'PAA1_IMPPRO', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0153 + CRLF   	// "Atualizado o Help do campo AA1_IMPPRO"

aHlpPor := {}
aAdd(aHlpPor,STR0154)  	// "Permite o vistoriador acessar a rotina"
aAdd(aHlpPor,STR0155)	// "de categoria de produtos."
aHlpEng := {} 
aAdd(aHlpEng,STR0154)  	// "Permite o vistoriador acessar a rotina"
aAdd(aHlpEng,STR0155)	// "de categoria de produtos."
aHlpSpa := {}                                            
aAdd(aHlpSpa,STR0154)  	// "Permite o vistoriador acessar a rotina"
aAdd(aHlpSpa,STR0155)	// "de categoria de produtos."

PutHelp( 'PAA1_CATEGO', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0156 + CRLF   // "Atualizado o Help do campo AA1_CATEGO"

aHlpPor := {}
aAdd(aHlpPor,STR0157)	// "Permite alterar o vistoriador" 
aAdd(aHlpPor,STR0158)	// "responsแvel pela vistoria t้cnica." 
aHlpEng := {} 
aAdd(aHlpEng,STR0157)	// "Permite alterar o vistoriador" 
aAdd(aHlpEng,STR0158)	// "responsแvel pela vistoria t้cnica." 
aHlpSpa := {}                                                  
aAdd(aHlpSpa,STR0157)	// "Permite alterar o vistoriador" 
aAdd(aHlpSpa,STR0158)	// "responsแvel pela vistoria t้cnica." 

PutHelp( 'PAA1_ALTVIS', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0159 + CRLF    // "Atualizado o Help do campo AA1_ALTVIS"

aHlpPor := {}
aAdd(aHlpPor,STR0160)	// "Permite o vistoriador acessar somente"
aAdd(aHlpPor,STR0161)  	// "suas vistorias (Sim) ou acessar todas as"
aAdd(aHlpPor,STR0162)	// "vistorias (Nใo)."
aHlpEng := {} 
aAdd(aHlpEng,STR0160)	// "Permite o vistoriador acessar somente"
aAdd(aHlpEng,STR0161)  	// "suas vistorias (Sim) ou acessar todas as"
aAdd(aHlpEng,STR0162)	// "vistorias (Nใo)."
aHlpSpa := {} 
aAdd(aHlpSpa,STR0160)	// "Permite o vistoriador acessar somente"
aAdd(aHlpSpa,STR0161)  	// "suas vistorias (Sim) ou acessar todas as"
aAdd(aHlpSpa,STR0162)	// "vistorias (Nใo)."

PutHelp( 'PAA1_FTVIST', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0163 + CRLF    // "Atualizado o Help do campo AA1_FTVIST"

aHlpPor := {}
aAdd(aHlpPor,STR0164)	// "Permite o vistoriador acessar a rotina"
aAdd(aHlpPor,STR0165)	// "CRM Simulador." 
aHlpEng := {}  
aAdd(aHlpEng,STR0164)	// "Permite o vistoriador acessar a rotina"
aAdd(aHlpEng,STR0165)	// "CRM Simulador." 
aHlpSpa := {}
aAdd(aHlpSpa,STR0164)	// "Permite o vistoriador acessar a rotina"
aAdd(aHlpSpa,STR0165)	// "CRM Simulador." 

PutHelp( 'PAA1_CRMSIM', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0166 + CRLF  // "Atualizado o Help do campo AA1_CRMSIM"

//
// Helps Tabela AAT
//
aHlpPor := {}
aAdd(aHlpPor,STR0167)	// "Filial do Sistema."
aHlpEng := {} 
aAdd(aHlpEng,STR0167)	// "Filial do Sistema."
aHlpSpa := {}                                 
aAdd(aHlpSpa,STR0167)	// "Filial do Sistema."

PutHelp( 'PAAT_FILIAL', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0168 + CRLF// "Atualizado o Help do campo AAT_FILIAL"

aHlpPor := {}
aAdd(aHlpPor,STR0169)    // "C๓digo da vistoria t้cnica."
aHlpEng := {} 
aAdd(aHlpEng,STR0169)    // "C๓digo da vistoria t้cnica."
aHlpSpa := {}                                           
aAdd(aHlpSpa,STR0169)    // "C๓digo da vistoria t้cnica."

PutHelp( 'PAAT_CODVIS', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0170 + CRLF   // "Atualizado o Help do campo AAT_CODVIS"

aHlpPor := {}
aAdd(aHlpPor,STR0171)  // "N๚mero da oportunidade de venda."
aHlpEng := {}  
aAdd(aHlpEng,STR0171)  // "N๚mero da oportunidade de venda."
aHlpSpa := {}                                              
aAdd(aHlpSpa,STR0171)  // "N๚mero da oportunidade de venda."

PutHelp( 'PAAT_OPORTU', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0172 + CRLF  // "Atualizado o Help do campo AAT_OPORTU"

aHlpPor := {}
aAdd(aHlpPor,STR0173)       // "N๚mero da revisใo da oportunidade de"
aAdd(aHlpPor,STR0174)       // "venda." 
aHlpEng := {}
aAdd(aHlpEng,STR0173)       // "N๚mero da revisใo da oportunidade de"
aAdd(aHlpEng,STR0174)       // "venda." 
aHlpSpa := {}                          
aAdd(aHlpSpa,STR0173)       // "N๚mero da revisใo da oportunidade de"
aAdd(aHlpSpa,STR0174)       // "venda." 

PutHelp( 'PAAT_OREVIS', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0175 + CRLF   // "Atualizado o Help do campo AAT_OREVIS"

aHlpPor := {}
aAdd(aHlpPor,STR0176)   // "Entidade que serแ realizada a vistoria"
aAdd(aHlpPor,STR0177)   // "t้cnica."
aHlpEng := {}  
aAdd(aHlpEng,STR0176)   // "Entidade que serแ realizada a vistoria"
aAdd(aHlpEng,STR0177)   // "t้cnica."
aHlpSpa := {}                        
aAdd(aHlpSpa,STR0176)   // "Entidade que serแ realizada a vistoria"
aAdd(aHlpSpa,STR0177)   // "t้cnica."

PutHelp( 'PAAT_ENTIDA', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0178 + CRLF   // "Atualizado o Help do campo AAT_ENTIDA" 

aHlpPor := {}
aAdd(aHlpPor,STR0179)  	// "C๓digo da entidade que serแ realizada a"
aAdd(aHlpPor,STR0180)	// "vistoria t้cnica."
aHlpEng := {}   
aAdd(aHlpEng,STR0179)  	// "C๓digo da entidade que serแ realizada a"
aAdd(aHlpEng,STR0180)	// "vistoria t้cnica."
aHlpSpa := {}                                    
aAdd(aHlpSpa,STR0179)  	// "C๓digo da entidade que serแ realizada a"
aAdd(aHlpSpa,STR0180)	// "vistoria t้cnica."

PutHelp( 'PAAT_CODENT', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0181 + CRLF 	// "Atualizado o Help do campo AAT_CODENT"

aHlpPor := {}
aAdd(aHlpPor,STR0182 )   // "Loja da entidade que serแ realizada a"
aAdd(aHlpPor,STR0183 )   // "vistoria t้cnica."
aHlpEng := {}  
aAdd(aHlpEng,STR0182 )   // "Loja da entidade que serแ realizada a"
aAdd(aHlpEng,STR0183 )   // "vistoria t้cnica."
aHlpSpa := {}                                  
aAdd(aHlpSpa,STR0182 )   // "Loja da entidade que serแ realizada a"
aAdd(aHlpSpa,STR0183 )   // "vistoria t้cnica."

PutHelp( 'PAAT_LOJENT', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0184 + CRLF     // "Atualizado o Help do campo AAT_LOJENT"

aHlpPor := {}
aAdd(aHlpPor,STR0185)   // "Nome da entidade."
aHlpEng := {}  
aAdd(aHlpEng,STR0185)   // "Nome da entidade."
aHlpSpa := {}                                 
aAdd(aHlpSpa,STR0185)   // "Nome da entidade."

PutHelp( 'PAAT_NOMENT', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0186 + CRLF   // "Atualizado o Help do campo AAT_NOMENT"

aHlpPor := {}
aAdd(aHlpPor,STR0187) 	// "C๓digo do vendedor responsแvel por"
aAdd(aHlpPor,STR0188) 	// "solicitar a vistoria t้cnica."
aHlpEng := {}  
aAdd(aHlpEng,STR0187) 	// "C๓digo do vendedor responsแvel por"
aAdd(aHlpEng,STR0188) 	// "solicitar a vistoria t้cnica."
aHlpSpa := {} 
aAdd(aHlpSpa,STR0187) 	// "C๓digo do vendedor responsแvel por"
aAdd(aHlpSpa,STR0188) 	// "solicitar a vistoria t้cnica."

PutHelp( 'PAAT_VEND  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0189 + CRLF// "Atualizado o Help do campo AAT_VEND"

aHlpPor := {}
aAdd(aHlpPor,STR0190)	// "Nome do vendedor responsแvel por"
aAdd(aHlpPor,STR0191)	// "solicitar a vistoria t้cnica."
aHlpEng := {}
aAdd(aHlpEng,STR0190)	// "Nome do vendedor responsแvel por"
aAdd(aHlpEng,STR0191)	// "solicitar a vistoria t้cnica."
aHlpSpa := {}                                            
aAdd(aHlpSpa,STR0190)	// "Nome do vendedor responsแvel por"
aAdd(aHlpSpa,STR0191)	// "solicitar a vistoria t้cnica."

PutHelp( 'PAAT_NOMVEN', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0192 + CRLF     // "Atualizado o Help do campo AAT_NOMVEN"

aHlpPor := {}
aAdd(aHlpPor,STR0193 )  // "N๚mero da proposta comercial."
aHlpEng := {}     
aAdd(aHlpEng,STR0193 )  // "N๚mero da proposta comercial."
aHlpSpa := {}                                             
aAdd(aHlpSpa,STR0193 )  // "N๚mero da proposta comercial."

PutHelp( 'PAAT_PROPOS', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0194 + CRLF   // "Atualizado o Help do campo AAT_PROPOS"

aHlpPor := {}
aAdd(aHlpPor,STR0195)    // "N๚mero da revisใo da proposta comercial."
aHlpEng := {}  
aAdd(aHlpEng,STR0195)    // "N๚mero da revisใo da proposta comercial."
aHlpSpa := {}                                                         
aAdd(aHlpSpa,STR0195)    // "N๚mero da revisใo da proposta comercial."

PutHelp( 'PAAT_PREVIS', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0196 + CRLF    // "Atualizado o Help do campo AAT_PREVIS"

aHlpPor := {}
aAdd(aHlpPor,STR0197)   // "Data de emissใo da vistoria t้cnica."
aHlpEng := {} 
aAdd(aHlpEng,STR0197)   // "Data de emissใo da vistoria t้cnica."
aHlpSpa := {}                                                    
aAdd(aHlpSpa,STR0197)   // "Data de emissใo da vistoria t้cnica."

PutHelp( 'PAAT_EMISSA', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0198 + CRLF      // "Atualizado o Help do campo AAT_EMISSA"

aHlpPor := {}
aAdd(aHlpPor,STR0199)	// "C๓digo do vistoriador responsแvel pela"
aAdd(aHlpPor,STR0200)	// "vistoria t้cnica no cliente ou prospect."
aHlpEng := {} 
aAdd(aHlpEng,STR0199)	// "C๓digo do vistoriador responsแvel pela"
aAdd(aHlpEng,STR0200)	// "vistoria t้cnica no cliente ou prospect."
aHlpSpa := {}                                                       
aAdd(aHlpSpa,STR0199)	// "C๓digo do vistoriador responsแvel pela"
aAdd(aHlpSpa,STR0200)	// "vistoria t้cnica no cliente ou prospect."

PutHelp( 'PAAT_VISTOR', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0201 + CRLF	// "Atualizado o Help do campo AAT_VISTOR"

aHlpPor := {}
aAdd(aHlpPor,STR0202)   // "Nome do vistoriador responsแvel pela"
aAdd(aHlpPor,STR0203)   // "vistoria t้cnica no cliente ou prospect."
aHlpEng := {} 
aAdd(aHlpEng,STR0202)   // "Nome do vistoriador responsแvel pela"
aAdd(aHlpEng,STR0203)   // "vistoria t้cnica no cliente ou prospect."
aHlpSpa := {}                                                       
aAdd(aHlpSpa,STR0202)   // "Nome do vistoriador responsแvel pela"
aAdd(aHlpSpa,STR0203)   // "vistoria t้cnica no cliente ou prospect."

PutHelp( 'PAAT_NOMVIS', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0204 + CRLF            // "Atualizado o Help do campo AAT_NOMVIS"

aHlpPor := {}
aAdd(aHlpPor,STR0205 )  // "Tabela de Pre็o considerada na proposta"
aAdd(aHlpPor,STR0206 )  // "comercial."
aHlpEng := {} 
aAdd(aHlpEng,STR0205 )  // "Tabela de Pre็o considerada na proposta"
aAdd(aHlpEng,STR0206 )  // "comercial."
aHlpSpa := {}                         
aAdd(aHlpSpa,STR0205 )  // "Tabela de Pre็o considerada na proposta"
aAdd(aHlpSpa,STR0206 )  // "comercial."

PutHelp( 'PAAT_TABELA', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0207 + CRLF  // "Atualizado o Help do campo AAT_TABELA"

aHlpPor := {}
aAdd(aHlpPor,STR0208 )  // "Data que serใo iniciados os trabalhos de"
aAdd(aHlpPor,STR0209 )  // "vistoria t้cnica."
aHlpEng := {} 
aAdd(aHlpEng,STR0208 )  // "Data que serใo iniciados os trabalhos de"
aAdd(aHlpEng,STR0209 )  // "vistoria t้cnica."
aHlpSpa := {}                                 
aAdd(aHlpSpa,STR0208 )  // "Data que serใo iniciados os trabalhos de"
aAdd(aHlpSpa,STR0209 )  // "vistoria t้cnica."

PutHelp( 'PAAT_DTINI ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0210 + CRLF        // "Atualizado o Help do campo AAT_DTINI"

aHlpPor := {}
aAdd(aHlpPor,STR0211)  // "Hora que serใo iniciados os trabalhos de"
aAdd(aHlpPor,STR0212)  // "vistoria t้cnica."
aHlpEng := {} 
aAdd(aHlpEng,STR0211)  // "Hora que serใo iniciados os trabalhos de"
aAdd(aHlpEng,STR0212)  // "vistoria t้cnica."
aHlpSpa := {}  
aAdd(aHlpSpa,STR0211)  // "Hora que serใo iniciados os trabalhos de"
aAdd(aHlpSpa,STR0212)  // "vistoria t้cnica."                     

PutHelp( 'PAAT_HRINI ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0213 + CRLF         // "Atualizado o Help do campo AAT_HRINI"

aHlpPor := {}
aAdd(aHlpPor,STR0214) 	// "Data que terminarใo os trabalhos de"
aAdd(aHlpPor,STR0215)	// "vistoria t้cnica."
aHlpEng := {}
aAdd(aHlpEng,STR0214) 	// "Data que terminarใo os trabalhos de"
aAdd(aHlpEng,STR0215)	// "vistoria t้cnica."
aHlpSpa := {}                                
aAdd(aHlpSpa,STR0214) 	// "Data que terminarใo os trabalhos de"
aAdd(aHlpSpa,STR0215)	// "vistoria t้cnica."

PutHelp( 'PAAT_DTFIM ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0216 + CRLF   // "Atualizado o Help do campo AAT_DTFIM"    

aHlpPor := {}
aAdd(aHlpPor,STR0217)   // "Hora que terminarใo os trabalhos de"
aAdd(aHlpPor,STR0218)   // "vistoria t้cnica."
aHlpEng := {}
aAdd(aHlpEng,STR0217)   // "Hora que terminarใo os trabalhos de"
aAdd(aHlpEng,STR0218)   // "vistoria t้cnica."
aHlpSpa := {}                                
aAdd(aHlpSpa,STR0217)   // "Hora que terminarใo os trabalhos de"
aAdd(aHlpSpa,STR0218)   // "vistoria t้cnica."

PutHelp( 'PAAT_HRFIM ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0219 + CRLF // "Atualizado o Help do campo AAT_HRFIM"

aHlpPor := {}
aAdd(aHlpPor,STR0220 )   // "Indica a situa็ใo da vistoria t้cnica"
aAdd(aHlpPor,STR0221 )   // "(1=Aberto, 2=Agendado, 3=Concluido," 
aAdd(aHlpPor,STR0222 )   // "4=Cancelado)."
aHlpEng := {} 
aAdd(aHlpEng,STR0220 )   // "Indica a situa็ใo da vistoria t้cnica"
aAdd(aHlpEng,STR0221 )   // "(1=Aberto, 2=Agendado, 3=Concluido," 
aAdd(aHlpEng,STR0222 )   // "4=Cancelado)."
aHlpSpa := {}                              
aAdd(aHlpSpa,STR0220 )   // "Indica a situa็ใo da vistoria t้cnica"
aAdd(aHlpSpa,STR0221 )   // "(1=Aberto, 2=Agendado, 3=Concluido," 
aAdd(aHlpSpa,STR0222 )   // "4=Cancelado)."

PutHelp( 'PAAT_STATUS', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0223 + CRLF     // "Atualizado o Help do campo AAT_STATUS"

aHlpPor := {}
aAdd(aHlpPor,STR0224)    // "Observa็๕es da vistoria t้cnica."
aHlpEng := {}   
aAdd(aHlpEng,STR0224)    // "Observa็๕es da vistoria t้cnica."
aHlpSpa := {}                                                 
aAdd(aHlpSpa,STR0224)    // "Observa็๕es da vistoria t้cnica."

PutHelp( 'PAAT_OBSVIS', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0225 + CRLF    // "Atualizado o Help do campo AAT_OBSVIS"

//
// Helps Tabela AAU
//
aHlpPor := {}
aAdd(aHlpPor,STR0226)   // "Filial do Sistema."
aHlpEng := {}   
aAdd(aHlpEng,STR0226)   // "Filial do Sistema."
aHlpSpa := {}                                 
aAdd(aHlpSpa,STR0226)   // "Filial do Sistema."

PutHelp( 'PAAU_FILIAL', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0227 + CRLF

aHlpPor := {}
aAdd(aHlpPor,STR0228)   // "Item." 
aHlpEng := {}
aAdd(aHlpEng,STR0228)   // "Item." 
aHlpSpa := {}                     
aAdd(aHlpSpa,STR0228)   // "Item." 

PutHelp( 'PAAU_ITEM  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0229 + CRLF

aHlpPor := {}
aAdd(aHlpPor,STR0230)    // "C๓digo do produto."
aHlpEng := {}  
aAdd(aHlpEng,STR0230)    // "C๓digo do produto."
aHlpSpa := {}                                   
aAdd(aHlpSpa,STR0230)    // "C๓digo do produto."

PutHelp( 'PAAU_PRODUT', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0231 + CRLF          // "Atualizado o Help do campo AAU_PRODUT"

aHlpPor := {}
aAdd(aHlpPor,STR0232)     // "Descri็ใo do produto."
aHlpEng := {}   
aAdd(aHlpEng,STR0232)     // "Descri็ใo do produto."
aHlpSpa := {}                                       
aAdd(aHlpSpa,STR0232)     // "Descri็ใo do produto."

PutHelp( 'PAAU_DESCRI', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0233 + CRLF       // "Atualizado o Help do campo AAU_DESCRI"

aHlpPor := {}
aAdd(aHlpPor,STR0234)     // "Unidade de medida primแria." 
aHlpEng := {} 
aAdd(aHlpEng,STR0234)     // "Unidade de medida primแria." 
aHlpSpa := {}
aAdd(aHlpSpa,STR0234)     // "Unidade de medida primแria." 


PutHelp( 'PAAU_UM    ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0235+ CRLF  // "Atualizado o Help do campo AAU_UM"

aHlpPor := {}
aAdd(aHlpPor,STR0236)    // "Moeda." 
aHlpEng := {} 
aAdd(aHlpEng,STR0236)    // "Moeda." 
aHlpSpa := {}                               
aAdd(aHlpSpa,STR0236)    // "Moeda." 

PutHelp( 'PAAU_MOEDA ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0237 + CRLF     // "Atualizado o Help do campo AAU_MOEDA"

aHlpPor := {}
aAdd(aHlpPor,STR0238)       // "Quantidade."
aHlpEng := {}
aAdd(aHlpEng,STR0238)       // "Quantidade."
aHlpSpa := {}                              
aAdd(aHlpSpa,STR0238)       // "Quantidade."

PutHelp( 'PAAU_QTDVEN', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0239 + CRLF     // "Atualizado o Help do campo AAU_QTDVEN"

aHlpPor := {}
aAdd(aHlpPor,STR0240)  // "Pre็o unitแrio lํquido."
aHlpEng := {} 
aAdd(aHlpEng,STR0240)  // "Pre็o unitแrio lํquido."
aHlpSpa := {}                                     
aAdd(aHlpSpa,STR0240)  // "Pre็o unitแrio lํquido."

PutHelp( 'PAAU_PRCVEN', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0241 + CRLF   // "Atualizado o Help do campo AAU_PRCVEN"

aHlpPor := {}
aAdd(aHlpPor,STR0242)     	// "Pre็o da Tabela."
aHlpEng := {} 
aAdd(aHlpEng,STR0242)  		// "Pre็o da Tabela."	
aHlpSpa := {}
aAdd(aHlpSpa,STR0242)		// "Pre็o da Tabela."

PutHelp( 'PAAU_PRCTAB', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0243 + CRLF   // "Atualizado o Help do campo AAU_PRCTAB" 

aHlpPor := {}
aAdd(aHlpPor,STR0244)     // "Valor total do item."
aHlpEng := {}       
aAdd(aHlpEng,STR0244)     // "Valor total do item."
aHlpSpa := {}                                      
aAdd(aHlpSpa,STR0244)     // "Valor total do item."

PutHelp( 'PAAU_VLRTOT', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0245 + CRLF      // "Atualizado o Help do campo AAU_VLRTOT"

aHlpPor := {}
aAdd(aHlpPor,STR0246)         // "Define se o produto serแ enviado ao"
aAdd(aHlpPor,STR0247)         // "cliente uma ๚nica vez (Material"
aAdd(aHlpPor,STR0248)         // "Operacional),periodicamente (Mensal), ou"
aAdd(aHlpPor,STR0249)         // "conforme a demanda do cliente (Demanda)."
aHlpEng := {}
aAdd(aHlpEng,STR0246)         // "Define se o produto serแ enviado ao"
aAdd(aHlpEng,STR0247)         // "cliente uma ๚nica vez (Material"
aAdd(aHlpEng,STR0248)         // "Operacional),periodicamente (Mensal), ou"
aAdd(aHlpEng,STR0249)         // "conforme a demanda do cliente (Demanda)."
aHlpSpa := {}                                                             
aAdd(aHlpSpa,STR0246)         // "Define se o produto serแ enviado ao"
aAdd(aHlpSpa,STR0247)         // "cliente uma ๚nica vez (Material"
aAdd(aHlpSpa,STR0248)         // "Operacional),periodicamente (Mensal), ou"
aAdd(aHlpSpa,STR0249)         // "conforme a demanda do cliente (Demanda)."

PutHelp( 'PAAU_TPPROD', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0250 + CRLF      // "Atualizado o Help do campo AAU_TPPROD"

aHlpPor := {}
aAdd(aHlpPor,STR0251)          // "Observa็๕es da escolha do produto."
aHlpEng := {}
aAdd(aHlpEng,STR0251)          // "Observa็๕es da escolha do produto."
aHlpSpa := {}                                                    
aAdd(aHlpSpa,STR0251)          // "Observa็๕es da escolha do produto."

PutHelp( 'PAAU_OBSPRD', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0252 + CRLF    // "Atualizado o Help do campo AAU_OBSPRD"

aHlpPor := {}
aAdd(aHlpPor,STR0253)       // "N๚mero do Projeto PMS."
aHlpEng := {} 
aAdd(aHlpEng,STR0253)       // "N๚mero do Projeto PMS."
aHlpSpa := {}                                         
aAdd(aHlpSpa,STR0253)       // "N๚mero do Projeto PMS."

PutHelp( 'PAAU_PMS   ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0254 + CRLF   // "Atualizado o Help do campo AAU_PMS" 

aHlpPor := {}
aAdd(aHlpPor,STR0255)      // "Item Pai."
aHlpEng := {} 
aAdd(aHlpEng,STR0255)      // "Item Pai."
aHlpSpa := {}                           
aAdd(aHlpSpa,STR0255)      // "Item Pai."

PutHelp( 'PAAU_ITPAI ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0256 + CRLF   // "Atualizado o Help do campo AAU_ITPAI"

aHlpPor := {}
aAdd(aHlpPor,STR0257)      // "Item da Proposta."
aHlpEng := {}    
aAdd(aHlpEng,STR0257)      // "Item da Proposta."
aHlpSpa := {}                                   
aAdd(aHlpSpa,STR0257)      // "Item da Proposta."

PutHelp( 'PAAU_ITPROP', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0258 + CRLF  // "Atualizado o Help do campo AAU_ITPROP"

aHlpPor := {}
aAdd(aHlpPor,STR0259)     // "C๓digo da vistoria t้cnica."
aHlpEng := {}
aAdd(aHlpEng,STR0259)     // "C๓digo da vistoria t้cnica."
aHlpSpa := {}                                                   
aAdd(aHlpSpa,STR0259)     // "C๓digo da vistoria t้cnica."

PutHelp( 'PAAU_CODVIS', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0260 + CRLF  // "Atualizado o Help do campo AAU_CODVIS"

aHlpPor := {}
aAdd(aHlpPor,STR0261)   // "Folder 1-Produto(s) ou 2-Acessorio(s)."
aHlpEng := {}     
aAdd(aHlpEng,STR0261)   // "Folder 1-Produto(s) ou 2-Acessorio(s)."
aHlpSpa := {}                                                     
aAdd(aHlpSpa,STR0261)   // "Folder 1-Produto(s) ou 2-Acessorio(s)."

PutHelp( 'PAAU_FOLDER', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0262 + CRLF  // "Atualizado o Help do campo AAU_FOLDER"

//
// Helps Tabela AD1
//
aHlpPor := {}
aAdd(aHlpPor,STR0263)   // "Define se hแ vistoria t้cnica para esta"
aAdd(aHlpPor,STR0264)   // "oportunidade de venda."
aHlpEng := {} 
aAdd(aHlpEng,STR0263)   // "Define se hแ vistoria t้cnica para esta"
aAdd(aHlpEng,STR0264)   // "oportunidade de venda."
aHlpSpa := {}                                      
aAdd(aHlpSpa,STR0263)   // "Define se hแ vistoria t้cnica para esta"
aAdd(aHlpSpa,STR0264)   // "oportunidade de venda."

PutHelp( 'PAD1_VISTEC', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0265 + CRLF        // "Atualizado o Help do campo AD1_VISTEC"

aHlpPor := {}
aAdd(aHlpPor,STR0266)  	// "C๓digo da vistoria t้cnica"
aHlpEng := {}
aAdd(aHlpEng,STR0266)  	// "C๓digo da vistoria t้cnica"
aHlpSpa := {}                                         
aAdd(aHlpSpa,STR0266)  	// "C๓digo da vistoria t้cnica"

PutHelp( 'PAD1_CODVIS', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0267 + CRLF   // "Atualizado o Help do campo AD1_CODVIS"

aHlpPor := {}
aAdd(aHlpPor,STR0268 )   // "Situa็ใo da vistoria t้cnica para esta"
aAdd(aHlpPor,STR0269 )   // "oportunidade de venda."
aHlpEng := {}
aAdd(aHlpEng,STR0268 )   // "Situa็ใo da vistoria t้cnica para esta"
aAdd(aHlpEng,STR0269 )   // "oportunidade de venda."
aHlpSpa := {}                                      
aAdd(aHlpSpa,STR0268 )   // "Situa็ใo da vistoria t้cnica para esta"
aAdd(aHlpSpa,STR0269 )   // "oportunidade de venda."

PutHelp( 'PAD1_SITVIS', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0270 + CRLF   // "Atualizado o Help do campo AD1_SITVIS"

//
// Helps Tabela ADY
//
aHlpPor := {}
aAdd(aHlpPor,STR0271 )   // "Define se hแ vistoria t้cnica para esta" 
aAdd(aHlpPor,STR0272 )   // "proposta comercial."
aHlpEng := {}
aAdd(aHlpEng,STR0271 )   // "Define se hแ vistoria t้cnica para esta" 
aAdd(aHlpEng,STR0272 )   // "proposta comercial."
aHlpSpa := {}                                   
aAdd(aHlpSpa,STR0271 )   // "Define se hแ vistoria t้cnica para esta" 
aAdd(aHlpSpa,STR0272 )   // "proposta comercial."

PutHelp( 'PADY_VISTEC', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0273 + CRLF   // "Atualizado o Help do campo ADY_VISTEC"

aHlpPor := {}
aAdd(aHlpPor,STR0274)     // "C๓digo da vistoria t้cnica."
aHlpEng := {}    
aAdd(aHlpEng,STR0274)     // "C๓digo da vistoria t้cnica."
aHlpSpa := {}                                             
aAdd(aHlpSpa,STR0274)     // "C๓digo da vistoria t้cnica."

PutHelp( 'PADY_CODVIS', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0275 + CRLF       // "Atualizado o Help do campo ADY_CODVIS"

aHlpPor := {}
aAdd(aHlpPor,STR0276) 	// "Situa็ใo da vistoria t้cnica para esta"
aAdd(aHlpPor,STR0277)	// "proposta comercial." 
aHlpEng := {}
aAdd(aHlpEng,STR0276) 	// "Situa็ใo da vistoria t้cnica para esta"
aAdd(aHlpEng,STR0277)	// "proposta comercial." 
aHlpSpa := {}                                   
aAdd(aHlpSpa,STR0276) 	// "Situa็ใo da vistoria t้cnica para esta"
aAdd(aHlpSpa,STR0277)	// "proposta comercial." 

PutHelp( 'PADY_SITVIS', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0278 + CRLF  // "Atualizado o Help do campo ADY_SITVIS"



//
// Helps AT020VUSR
//
aHlpPor := {}      
aAdd(aHlpPor,STR0279)	// "Este vistoriador nใo estแ relacionado"
aAdd(aHlpPor,STR0280) 	// "a um usuแrio do Sistema."
aHlpEng := {}  
aAdd(aHlpEng,STR0279)	// "Este vistoriador nใo estแ relacionado"
aAdd(aHlpEng,STR0280) 	// "a um usuแrio do Sistema."
aHlpSpa := {}                                       
aAdd(aHlpSpa,STR0279)	// "Este vistoriador nใo estแ relacionado"
aAdd(aHlpSpa,STR0280) 	// "a um usuแrio do Sistema."

PutHelp("PAT020VUSR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd(aHlpPor,STR0281)    // "Associe este vistoriador a um usuแrio"
aAdd(aHlpPor,STR0282)    // "do Sistema."
aHlpEng := {}
aAdd(aHlpEng,STR0281)    // "Associe este vistoriador a um usuแrio"
aAdd(aHlpEng,STR0282)    // "do Sistema."
aHlpSpa := {}
aAdd(aHlpSpa,STR0281)    // "Associe este vistoriador a um usuแrio"
aAdd(aHlpSpa,STR0282)    // "do Sistema."

PutHelp( "SAT020VUSR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0283 + "AT020VUSR" + CRLF


//
// Helps A300OPOAB
//
aHlpPor := {}     
aAdd(aHlpPor,STR0284)         // "Existe uma vistoria t้cnica em aberto"
aAdd(aHlpPor,STR0285)         // "para essa oportunidade de venda."
aHlpEng := {}
aAdd(aHlpEng,STR0284)         // "Existe uma vistoria t้cnica em aberto"
aAdd(aHlpEng,STR0285)         // "para essa oportunidade de venda."
aHlpSpa := {}
aAdd(aHlpSpa,STR0284)         // "Existe uma vistoria t้cnica em aberto"
aAdd(aHlpSpa,STR0285)         // "para essa oportunidade de venda."

PutHelp( "PA300OPOAB", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := {}
aAdd(aHlpPor,STR0286)      // "Verifique com vistoriador responsแvel"
aAdd(aHlpPor,STR0287)      // "por esta vistoria t้cnica a conclusใo" 
aAdd(aHlpPor,STR0288)      // "ou cancelamento da mesma."  
aHlpEng := {}
aAdd(aHlpEng,STR0286)      // "Verifique com vistoriador responsแvel"
aAdd(aHlpEng,STR0287)      // "por esta vistoria t้cnica a conclusใo" 
aAdd(aHlpEng,STR0288)      // "ou cancelamento da mesma."       
aHlpSpa := {}
aAdd(aHlpSpa,STR0286)      // "Verifique com vistoriador responsแvel"
aAdd(aHlpSpa,STR0287)      // "por esta vistoria t้cnica a conclusใo" 
aAdd(aHlpSpa,STR0288)      // "ou cancelamento da mesma."      

PutHelp( "SA300OPOAB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0283 + "A300OPOAB" + CRLF


//
// Helps A300OPOAG
//
aHlpPor := {}     
aAdd(aHlpPor,STR0289)      // "Existe uma vistoria t้cnica agendada"
aAdd(aHlpPor,STR0290)      // "para essa oportunidade de venda."
aHlpEng := {}
aAdd(aHlpEng,STR0289)      // "Existe uma vistoria t้cnica agendada"
aAdd(aHlpEng,STR0290)      // "para essa oportunidade de venda." 
aHlpSpa := {}
aAdd(aHlpSpa,STR0289)      // "Existe uma vistoria t้cnica agendada"
aAdd(aHlpSpa,STR0290)      // "para essa oportunidade de venda."

PutHelp( "PA300OPOAG", aHlpPor, aHlpEng, aHlpSpa, .T. )  

aHlpPor := {}
aAdd(aHlpPor,STR0291)      // "Verifique com vistoriador responsแvel"
aAdd(aHlpPor,STR0292)      // "por esta vistoria t้cnica a conclusใo"
aAdd(aHlpPor,STR0293)      // "ou cancelamento da mesma."
aHlpEng := {}
aAdd(aHlpEng,STR0291)      // "Verifique com vistoriador responsแvel"
aAdd(aHlpEng,STR0292)      // "por esta vistoria t้cnica a conclusใo"
aAdd(aHlpEng,STR0293)      // "ou cancelamento da mesma."       
aHlpSpa := {}
aAdd(aHlpSpa,STR0291)      // "Verifique com vistoriador responsแvel"
aAdd(aHlpSpa,STR0292)      // "por esta vistoria t้cnica a conclusใo"
aAdd(aHlpSpa,STR0293)      // "ou cancelamento da mesma."      

PutHelp( "SA300OPOAG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0283 + "A300OPOAG" + CRLF

//
// Helps AT290OPOAB
// 

aHlpPor := {}     
aAdd(aHlpPor,STR0294)   // "Existe uma vistoria t้cnica em aberto"
aAdd(aHlpPor,STR0295)   // "para essa oportunidade de venda."
aHlpEng := {}
aAdd(aHlpEng,STR0294)   // "Existe uma vistoria t้cnica em aberto"
aAdd(aHlpEng,STR0295)   // "para essa oportunidade de venda."
aHlpSpa := {}
aAdd(aHlpSpa,STR0294)   // "Existe uma vistoria t้cnica em aberto"
aAdd(aHlpSpa,STR0295)   // "para essa oportunidade de venda."  

PutHelp( "PAT290OPOAB", aHlpPor, aHlpEng, aHlpSpa, .T. )  

aHlpPor := {}
aAdd(aHlpPor,STR0296)    // "Verifique com vistoriador responsแvel"
aAdd(aHlpPor,STR0297)    // "por esta vistoria t้cnica a conclusใo"
aAdd(aHlpPor,STR0298)    // "ou cancelamento da mesma."
aHlpEng := {}
aAdd(aHlpEng,STR0296)    // "Verifique com vistoriador responsแvel"
aAdd(aHlpEng,STR0297)    // "por esta vistoria t้cnica a conclusใo"
aAdd(aHlpEng,STR0298)    // "ou cancelamento da mesma."     
aHlpSpa := {}
aAdd(aHlpSpa,STR0296)    // "Verifique com vistoriador responsแvel"
aAdd(aHlpSpa,STR0297)    // "por esta vistoria t้cnica a conclusใo"
aAdd(aHlpSpa,STR0298)    // "ou cancelamento da mesma."        

PutHelp( "SAT290OPOAB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0283 + "AT290OPOAB" + CRLF


//
// Helps AT290OPOAG
// 

aHlpPor := {} 
aAdd(aHlpPor,STR0299)   	// "Existe uma vistoria t้cnica agendada"
aAdd(aHlpPor,STR0300)      // "para essa oportunidade de venda."
aHlpEng := {}
aAdd(aHlpEng,STR0299)   	// "Existe uma vistoria t้cnica agendada"
aAdd(aHlpEng,STR0300)      // "para essa oportunidade de venda."
aHlpSpa := {}
aAdd(aHlpSpa,STR0299)   	// "Existe uma vistoria t้cnica agendada"
aAdd(aHlpSpa,STR0300)      // "para essa oportunidade de venda."

PutHelp( "PAT290OPOAG", aHlpPor, aHlpEng, aHlpSpa, .T. )  

aHlpPor := {}
aAdd(aHlpPor,STR0296)    // "Verifique com vistoriador responsแvel"
aAdd(aHlpPor,STR0297)    // "por esta vistoria t้cnica a conclusใo"
aAdd(aHlpPor,STR0298)    // "ou cancelamento da mesma."
aHlpEng := {}
aAdd(aHlpEng,STR0296)    // "Verifique com vistoriador responsแvel"
aAdd(aHlpEng,STR0297)    // "por esta vistoria t้cnica a conclusใo"
aAdd(aHlpEng,STR0298)    // "ou cancelamento da mesma."           
aHlpSpa := {}
aAdd(aHlpSpa,STR0296)    // "Verifique com vistoriador responsแvel"
aAdd(aHlpSpa,STR0297)    // "por esta vistoria t้cnica a conclusใo"
aAdd(aHlpSpa,STR0298)    // "ou cancelamento da mesma."        

PutHelp( "SAT290OPOAG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0283 + "AT290OPOAG" + CRLF   


//
// Helps AT290OPABR
// 

aHlpPor := {}  
aAdd(aHlpPor,STR0301)  	// "Solicita็ใo de vistoria t้cnica somente"
aAdd(aHlpPor,STR0302)   // "para oportunidade de venda em aberto."
aHlpEng := {}
aAdd(aHlpEng,STR0301)  	// "Solicita็ใo de vistoria t้cnica somente"
aAdd(aHlpEng,STR0302)   // "para oportunidade de venda em aberto."
aHlpSpa := {}
aAdd(aHlpSpa,STR0301)  	// "Solicita็ใo de vistoria t้cnica somente"
aAdd(aHlpSpa,STR0302)   // "para oportunidade de venda em aberto." 

PutHelp( "PAT290OPABR", aHlpPor, aHlpEng, aHlpSpa, .T. )  

aHlpPor := {}   
aAdd(aHlpPor,STR0303)	// "Selecione uma oportunidade em aberto"
aAdd(aHlpPor,STR0304)  	// "ou inclua uma nova oportunidade."
aHlpEng := {}
aAdd(aHlpEng,STR0303)	// "Selecione uma oportunidade em aberto"
aAdd(aHlpEng,STR0304)  	// "ou inclua uma nova oportunidade."        
aHlpSpa := {}
aAdd(aHlpSpa,STR0303)	// "Selecione uma oportunidade em aberto"
aAdd(aHlpSpa,STR0304)  	// "ou inclua uma nova oportunidade."        

PutHelp( "SAT290OPABR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0283 + "AT290OPABR" + CRLF

//
// Helps AT290PVIST
// 

aHlpPor := {}   
aAdd(aHlpPor,STR0305)   // "Nใo hแ atendente com perfil de"
aAdd(aHlpPor,STR0306)	 // "vistoriador."
aHlpEng := {}
aAdd(aHlpEng,STR0305)   // "Nใo hแ atendente com perfil de"
aAdd(aHlpEng,STR0306)	 // "vistoriador."
aHlpSpa := {}
aAdd(aHlpSpa,STR0305)   // "Nใo hแ atendente com perfil de"
aAdd(aHlpSpa,STR0306)	 // "vistoriador."

PutHelp( "PAT290PVIST", aHlpPor, aHlpEng, aHlpSpa, .T. )  

aHlpPor := {}   
aAdd(aHlpPor,STR0307) 	// "No cadastro de atendente defina pelo"
aAdd(aHlpPor,STR0308)	// "menos um atendente como vistoriador"
aAdd(aHlpPor,STR0309)	// "para acessar esta rotina."
aHlpEng := {}
aAdd(aHlpEng,STR0307) 	// "No cadastro de atendente defina pelo"
aAdd(aHlpEng,STR0308)	// "menos um atendente como vistoriador"
aAdd(aHlpEng,STR0309)	// "para acessar esta rotina."       
aHlpSpa := {}
aAdd(aHlpSpa,STR0307) 	// "No cadastro de atendente defina pelo"
aAdd(aHlpSpa,STR0308)	// "menos um atendente como vistoriador"
aAdd(aHlpSpa,STR0309)	// "para acessar esta rotina."       

PutHelp( "SAT290PVIST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0283 + "AT290PVIST" + CRLF 
     

//
// Helps AT290PRPAB
// 

aHlpPor := {}   
aAdd(aHlpPor,STR0310)  // "Existe uma vistoria t้cnica em aberto"
aAdd(aHlpPor,STR0311)  // "para essa proposta comercial."
aHlpEng := {}
aAdd(aHlpEng,STR0310)  // "Existe uma vistoria t้cnica em aberto"
aAdd(aHlpEng,STR0311)  // "para essa proposta comercial."  
aHlpSpa := {}
aAdd(aHlpSpa,STR0310)  // "Existe uma vistoria t้cnica em aberto"
aAdd(aHlpSpa,STR0311)  // "para essa proposta comercial."

PutHelp( "PAT290PRPAB", aHlpPor, aHlpEng, aHlpSpa, .T. )  

aHlpPor := {}    
aAdd(aHlpPor,STR0296)    // "Verifique com vistoriador responsแvel"
aAdd(aHlpPor,STR0297)    // "por esta vistoria t้cnica a conclusใo"
aAdd(aHlpPor,STR0298)    // "ou cancelamento da mesma."                                     
aHlpEng := {}
aAdd(aHlpEng,STR0296)    // "Verifique com vistoriador responsแvel"
aAdd(aHlpEng,STR0297)    // "por esta vistoria t้cnica a conclusใo"
aAdd(aHlpEng,STR0298)    // "ou cancelamento da mesma."     
aHlpSpa := {}
aAdd(aHlpSpa,STR0296)    // "Verifique com vistoriador responsแvel"
aAdd(aHlpSpa,STR0297)    // "por esta vistoria t้cnica a conclusใo"
aAdd(aHlpSpa,STR0298)    // "ou cancelamento da mesma."   

PutHelp( "SAT290PRPAB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0283 + "AT290PRPAB" + CRLF

//
// Helps AT290PRPAG
// 

aHlpPor := {}  
aAdd(aHlpPor,STR0312)   // "Existe uma vistoria t้cnica agendada"
aAdd(aHlpPor,STR0313)   // "para essa proposta comercial."
aHlpEng := {}
aAdd(aHlpEng,STR0312)   // "Existe uma vistoria t้cnica agendada"
aAdd(aHlpEng,STR0313)   // "para essa proposta comercial."
aHlpSpa := {}
aAdd(aHlpSpa,STR0312)   // "Existe uma vistoria t้cnica agendada"
aAdd(aHlpSpa,STR0313)   // "para essa proposta comercial."

PutHelp( "PAT290PRPAG", aHlpPor, aHlpEng, aHlpSpa, .T. )  

aHlpPor := {}    
aAdd(aHlpPor,STR0296)    // "Verifique com vistoriador responsแvel"
aAdd(aHlpPor,STR0297)    // "por esta vistoria t้cnica a conclusใo"
aAdd(aHlpPor,STR0298)    // "ou cancelamento da mesma."                                     
aHlpEng := {}
aAdd(aHlpEng,STR0296)    // "Verifique com vistoriador responsแvel"
aAdd(aHlpEng,STR0297)    // "por esta vistoria t้cnica a conclusใo"
aAdd(aHlpEng,STR0298)    // "ou cancelamento da mesma."     
aHlpSpa := {}
aAdd(aHlpSpa,STR0296)    // "Verifique com vistoriador responsแvel"
aAdd(aHlpSpa,STR0297)    // "por esta vistoria t้cnica a conclusใo"
aAdd(aHlpSpa,STR0298)    // "ou cancelamento da mesma."         

PutHelp( "SAT290PRPAG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0283 + "AT290PRPAG" + CRLF


//
// Helps PERFILVIST
// 

aHlpPor := {}  
aAdd(aHlpPor,STR0314)  // "Este atendente nใo tem perfil para"
aAdd(aHlpPor,STR0315)  // "realizar vistoria t้cnica."
aHlpEng := {}
aAdd(aHlpEng ,STR0314)  // "Este atendente nใo tem perfil para"
aAdd(aHlpEng ,STR0315)  // "realizar vistoria t้cnica."
aHlpSpa := {}
aAdd(aHlpSpa,STR0314)  // "Este atendente nใo tem perfil para"
aAdd(aHlpSpa,STR0315)  // "realizar vistoria t้cnica."

PutHelp( "PPERFILVIST", aHlpPor, aHlpEng, aHlpSpa, .T. )  

aHlpPor := {}   
aAdd(aHlpPor,STR0316)	// "Defina este atendente como vistoriador"
aAdd(aHlpPor,STR0317) 	// "no cadastro de atendentes para acessar" 
aAdd(aHlpPor,STR0318)   // "esta rotina."
aHlpEng := {}
aAdd(aHlpEng,STR0316)	// "Defina este atendente como vistoriador"
aAdd(aHlpEng,STR0317) 	// "no cadastro de atendentes para acessar" 
aAdd(aHlpEng,STR0318)   // "esta rotina."       
aHlpSpa := {}
aAdd(aHlpSpa,STR0316)	// "Defina este atendente como vistoriador"
aAdd(aHlpSpa,STR0317) 	// "no cadastro de atendentes para acessar" 
aAdd(aHlpSpa,STR0318)   // "esta rotina."  

PutHelp( "SPERFILVIST", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0283 + "PERFILVIST" + CRLF 


//
// Helps USRATEND
// 

aHlpPor := {}  
aAdd(aHlpPor,STR0319)      // "Este usuแrio nใo tem permissใo para" 
aAdd(aHlpPor,STR0320)      // "acessar a rotina de vistoria t้cnica." 
aHlpEng := {}
aAdd(aHlpEng,STR0319)      // "Este usuแrio nใo tem permissใo para" 
aAdd(aHlpEng,STR0320)      // "acessar a rotina de vistoria t้cnica." 
aHlpSpa := {}
aAdd(aHlpSpa,STR0319)      // "Este usuแrio nใo tem permissใo para" 
aAdd(aHlpSpa,STR0320)      // "acessar a rotina de vistoria t้cnica." 
PutHelp( "PUSRATEND", aHlpPor, aHlpEng, aHlpSpa, .T. )  

aHlpPor := {}   
aAdd(aHlpPor,STR0321) 		// "Cadastre ou altera um atendente e") 
aAdd(aHlpPor,STR0322) 		// "associe o mesmo a este usuแrio.")           		
aHlpEng := {}
aAdd(aHlpEng,STR0321) 		// "Cadastre ou altera um atendente e") 
aAdd(aHlpEng,STR0322) 		// "associe o mesmo a este usuแrio.")         
aHlpSpa := {}
aAdd(aHlpSpa,STR0321) 		// "Cadastre ou altera um atendente e") 
aAdd(aHlpSpa,STR0322) 		// "associe o mesmo a este usuแrio.")       

PutHelp( "SUSRATEND", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0283 + "USRATEND" + CRLF  

//
// Helps AT270PERAG
// 

aHlpPor := {}  
aAdd(aHlpPor,STR0323)  	// "O perํodo informado se encontra"
aAdd(aHlpPor,STR0324)   // "agendado em outra vistoria t้cnica."
aHlpEng := {}
aAdd(aHlpEng,STR0323)  	// "O perํodo informado se encontra"
aAdd(aHlpEng,STR0324)   // "agendado em outra vistoria t้cnica."  
aHlpSpa := {}
aAdd(aHlpSpa,STR0323)  	// "O perํodo informado se encontra"
aAdd(aHlpSpa,STR0324)   // "agendado em outra vistoria t้cnica."

PutHelp( "PAT270PERAG", aHlpPor, aHlpEng, aHlpSpa, .T. )  

aHlpPor := {}   
aAdd(aHlpPor,STR0325)  //"Alterar o perํodo informado."
aHlpEng := {}
aAdd(aHlpEng,STR0325)  //"Alterar o perํodo informado."       
aHlpSpa := {}
aAdd(aHlpSpa,STR0325)  //"Alterar o perํodo informado."       

PutHelp( "SAT270PERAG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0283 + "AT270PERAG" + CRLF 


//
// Helps AT270OPOAB
// 

aHlpPor := {}  
aAdd(aHlpPor,STR0326)	// "Jแ existe uma vistoria t้cnica em"        
aAdd(aHlpPor,STR0327)	// "aberto para esta oportunidade de"
aAdd(aHlpPor,STR0328)	// "venda."                     
aHlpEng := {}
aAdd(aHlpEng,STR0326)	// "Jแ existe uma vistoria t้cnica em"        
aAdd(aHlpEng,STR0327)	// "aberto para esta oportunidade de"
aAdd(aHlpEng,STR0328)	// "venda."    
aHlpSpa := {}
aAdd(aHlpSpa,STR0326)	// "Jแ existe uma vistoria t้cnica em"        
aAdd(aHlpSpa,STR0327)	// "aberto para esta oportunidade de"
aAdd(aHlpSpa,STR0328)	// "venda."    

PutHelp( "PAT270OPOAB", aHlpPor, aHlpEng, aHlpSpa, .T. )  

aHlpPor := {}   
aAdd(aHlpPor,STR0329)	  // "Selecione uma outra oportunidade ou"
aAdd(aHlpPor,STR0330)    // "cancele a vistoria aberta para esta"
aAdd(aHlpPor,STR0331)    // "oportunidade."   
aHlpEng := {}
aAdd(aHlpEng,STR0329)	  // "Selecione uma outra oportunidade ou"
aAdd(aHlpEng,STR0330)    // "cancele a vistoria aberta para esta"
aAdd(aHlpEng,STR0331)    // "oportunidade."         
aHlpSpa := {}
aAdd(aHlpSpa,STR0329)	  // "Selecione uma outra oportunidade ou"
aAdd(aHlpSpa,STR0330)    // "cancele a vistoria aberta para esta"
aAdd(aHlpSpa,STR0331)    // "oportunidade."   

PutHelp( "SAT270OPOAB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0283 + "AT270OPOAB" + CRLF


//
// Helps AT270OPOAG
// 

aHlpPor := {}     
aAdd(aHlpPor,STR0332)      // "Jแ existe uma vistoria t้cnica agendada"
aAdd(aHlpPor,STR0333)      // "para esta oportunidade de venda."
aHlpEng := {}
aAdd(aHlpEng,STR0332)      // "Jแ existe uma vistoria t้cnica agendada"
aAdd(aHlpEng,STR0333)      // "para esta oportunidade de venda." 
aHlpSpa := {}
aAdd(aHlpSpa,STR0332)      // "Jแ existe uma vistoria t้cnica agendada"
aAdd(aHlpSpa,STR0333)      // "para esta oportunidade de venda."

PutHelp( "PAT270OPOAG", aHlpPor, aHlpEng, aHlpSpa, .T. )  

aHlpPor := {}   

aAdd(aHlpPor,STR0334)    	// "Selecione uma outra oportunidade ou"
aAdd(aHlpPor,STR0335)   	// "cancele a vistoria agendada para esta"   
aAdd(aHlpPor,STR0336)  		// "oportunidade." 
aHlpEng := {}
aAdd(aHlpEng,STR0334)    	// "Selecione uma outra oportunidade ou"
aAdd(aHlpEng,STR0335)   	// "cancele a vistoria agendada para esta"   
aAdd(aHlpEng,STR0336)  		// "oportunidade."         
aHlpSpa := {}
aAdd(aHlpSpa,STR0334)    	// "Selecione uma outra oportunidade ou"
aAdd(aHlpSpa,STR0335)   	// "cancele a vistoria agendada para esta"   
aAdd(aHlpSpa,STR0336)  		// "oportunidade."        

PutHelp( "SAT270OPOAG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0283 + "AT270OPOAG" + CRLF    


//
// Helps AT270OPABR
// 

aHlpPor := {}     
aAdd(aHlpPor,STR0337)  	// "Solicita็ใo de vistoria t้cnica somente"
aAdd(aHlpPor,STR0338)   // "para oportunidade de venda em aberto."
aHlpEng := {}
aAdd(aHlpEng,STR0337)  	// "Solicita็ใo de vistoria t้cnica somente"
aAdd(aHlpEng,STR0338)   // "para oportunidade de venda em aberto." 
aHlpSpa := {}
aAdd(aHlpSpa,STR0337)  	// "Solicita็ใo de vistoria t้cnica somente"
aAdd(aHlpSpa,STR0338)   // "para oportunidade de venda em aberto."

PutHelp( "PAT270OPABR", aHlpPor, aHlpEng, aHlpSpa, .T. )  

aHlpPor := {}   
aAdd(aHlpPor,STR0339)	// "Selecione uma oportunidade em aberto"
aAdd(aHlpPor,STR0340)   // "ou inclua uma nova oportunidade."
aHlpEng := {}
aAdd(aHlpEng,STR0339)  	// "Selecione uma oportunidade em aberto"
aAdd(aHlpEng,STR0340)  	// "ou inclua uma nova oportunidade."  
aHlpSpa := {}
aAdd(aHlpSpa,STR0339)	// "Selecione uma oportunidade em aberto"
aAdd(aHlpSpa,STR0340)  	// "ou inclua uma nova oportunidade."    

PutHelp( "SAT270OPABR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0283 + "AT270OPABR" + CRLF    


//
// Helps AT270PRPAB
// 

aHlpPor := {}     
aAdd(aHlpPor,STR0341) 	// "Jแ existe uma vistoria t้cnica em"
aAdd(aHlpPor,STR0342)   // "aberto para esta proposta comercial."
aHlpEng := {}
aAdd(aHlpEng,STR0341) 	// "Jแ existe uma vistoria t้cnica em"
aAdd(aHlpEng,STR0342)   // "aberto para esta proposta comercial."
aHlpSpa := {}
aAdd(aHlpSpa,STR0341) 	// "Jแ existe uma vistoria t้cnica em"
aAdd(aHlpSpa,STR0342)   // "aberto para esta proposta comercial."

PutHelp( "PAT270PRPAB", aHlpPor, aHlpEng, aHlpSpa, .T. )  

aHlpPor := {}   
aAdd(aHlpPor,STR0343)    // "Selecione uma outra proposta ou cancele"
aAdd(aHlpPor,STR0344)    // "a vistoria t้cnica associado a esta"   
aAdd(aHlpPor,STR0345)    // "proposta."  
aHlpEng := {}
aAdd(aHlpEng,STR0343)    // "Selecione uma outra proposta ou cancele"
aAdd(aHlpEng,STR0344)    // "a vistoria t้cnica associado a esta"   
aAdd(aHlpEng,STR0345)    // "proposta."         
aHlpSpa := {}
aAdd(aHlpSpa,STR0343)    // "Selecione uma outra proposta ou cancele"
aAdd(aHlpSpa,STR0344)    // "a vistoria t้cnica associado a esta"   
aAdd(aHlpSpa,STR0345)    // "proposta."        

PutHelp( "SAT270PRPAB", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0283  + "AT270PRPAB" + CRLF 


//
// Helps AT270PRPAG
// 

aHlpPor := {}     
aAdd(aHlpPor,STR0346)   // "Jแ existe uma vistoria t้cnica agendada"
aAdd(aHlpPor,STR0347)   // "para esta proposta comercial."
aHlpEng := {}
aAdd(aHlpEng,STR0346)   // "Jแ existe uma vistoria t้cnica agendada"
aAdd(aHlpEng,STR0347)   // "para esta proposta comercial."
aHlpSpa := {}
aAdd(aHlpSpa,STR0346)   // "Jแ existe uma vistoria t้cnica agendada"
aAdd(aHlpSpa,STR0347)  // "para esta proposta comercial."

PutHelp( "PAT270PRPAG", aHlpPor, aHlpEng, aHlpSpa, .T. )  

aHlpPor := {}   
aAdd(aHlpPor,STR0348) // "Selecione uma outra proposta ou"
aAdd(aHlpPor,STR0349) // "cancele a vistoria t้cnica associado"     
aAdd(aHlpPor,STR0350) // "a esta proposta."
aHlpEng := {}
aAdd(aHlpEng,STR0348) // "Selecione uma outra proposta ou"
aAdd(aHlpEng,STR0349) // "cancele a vistoria t้cnica associado"     
aAdd(aHlpEng,STR0350) // "a esta proposta."        
aHlpSpa := {}
aAdd(aHlpSpa,STR0348) // "Selecione uma outra proposta ou"
aAdd(aHlpSpa,STR0349) // "cancele a vistoria t้cnica associado"     
aAdd(aHlpSpa,STR0350) // "a esta proposta."         

PutHelp( "SAT270PRPAG", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0283 + "AT270PRPAG" + CRLF 


//
// Helps OPORTREVIS
// 

aHlpPor := {}     
aAdd(aHlpPor,STR0351)            //"Oportunidade de venda nใo informado."
aHlpEng := {}
aAdd(aHlpEng,STR0351)            //"Oportunidade de venda nใo informado."  
aHlpSpa := {}
aAdd(aHlpSpa,STR0351)            //"Oportunidade de venda nใo informado."

PutHelp( "POPORTREVIS", aHlpPor, aHlpEng, aHlpSpa, .T. )  

aHlpPor := {}   
aAdd(aHlpPor,STR0352)   //"Informe a oportunidade de venda no"
aAdd(aHlpPor,STR0353) 	//"cabe็alho da vistoria t้cnica."
aHlpEng := {}
aAdd(aHlpEng,STR0352)   //"Informe a oportunidade de venda no"
aAdd(aHlpEng,STR0353) 	//"cabe็alho da vistoria t้cnica."       
aHlpSpa := {}
aAdd(aHlpSpa,STR0352)   //"Informe a oportunidade de venda no"
aAdd(aHlpSpa,STR0353) 	//"cabe็alho da vistoria t้cnica."  

PutHelp( "SOPORTREVIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0283 + "OPORTREVIS" + CRLF 


//
// Helps PROPREVIS
// 

aHlpPor := {}     
aAdd(aHlpPor,STR0354)   //"Proposta comercial nใo informado."
aHlpEng := {}
aAdd(aHlpEng,STR0354)   //"Proposta comercial nใo informado." 
aHlpSpa := {}
aAdd(aHlpSpa,STR0354)   //"Proposta comercial nใo informado."  

PutHelp( "PPROPREVIS", aHlpPor, aHlpEng, aHlpSpa, .T. )  

aHlpPor := {}   
aAdd(aHlpPor,STR0355)  	// "Informe a proposta comercial no"
aAdd(aHlpPor,STR0356)	// "cabe็alho da vistoria t้cnica." 
aHlpEng := {}
aAdd(aHlpEng,STR0355)  	// "Informe a proposta comercial no"
aAdd(aHlpEng,STR0356)	// "cabe็alho da vistoria t้cnica."        
aHlpSpa := {}
aAdd(aHlpSpa,STR0355)  	// "Informe a proposta comercial no"
aAdd(aHlpSpa,STR0356)	// "cabe็alho da vistoria t้cnica." 

PutHelp( "SPROPREVIS", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0283  + "PROPREVIS" + CRLF 


//
// Helps PROPNAOLOC
// 

aHlpPor := {}             
aAdd(aHlpPor,STR0357)    // "Proposta comercial nใo localizada para"
aAdd(aHlpPor,STR0358)    // "visualiza็ใo."
aHlpEng := {}
aAdd(aHlpEng,STR0357)    // "Proposta comercial nใo localizada para"
aAdd(aHlpEng,STR0358)    // "visualiza็ใo."   
aHlpSpa := {}
aAdd(aHlpSpa,STR0357)    // "Proposta comercial nใo localizada para"
aAdd(aHlpSpa,STR0358)    // "visualiza็ใo." 

PutHelp( "PPROPNAOLOC", aHlpPor, aHlpEng, aHlpSpa, .T. )  

aHlpPor := {}   
aAdd(aHlpPor,STR0359)   // "Cadastre uma proposta comercial para" 
aAdd(aHlpPor,STR0360)   // "esta oportunidade."
aHlpEng := {}
aAdd(aHlpEng,STR0359)   // "Cadastre uma proposta comercial para" 
aAdd(aHlpEng,STR0360)   // "esta oportunidade."       
aHlpSpa := {}
aAdd(aHlpSpa,STR0359)   // "Cadastre uma proposta comercial para" 
aAdd(aHlpSpa,STR0360)   // "esta oportunidade."        

PutHelp( "SPROPNAOLOC", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0283 + "PROPNAOLOC" + CRLF       


//
// Helps NOPRDACE
// 

aHlpPor := {}     
aAdd(aHlpPor,STR0361)    //"Nใo hแ produtos / acess๓rios cadastrados"
aAdd(aHlpPor,STR0362)    //"para esta proposta comercial."
aHlpEng := {}
aAdd(aHlpEng,STR0361)    //"Nใo hแ produtos / acess๓rios cadastrados"
aAdd(aHlpEng,STR0362)    //"para esta proposta comercial."
aHlpSpa := {}
aAdd(aHlpSpa,STR0361)    //"Nใo hแ produtos / acess๓rios cadastrados"
aAdd(aHlpSpa,STR0362)    //"para esta proposta comercial." 

PutHelp( "PNOPRDACE", aHlpPor, aHlpEng, aHlpSpa, .T. )  

aHlpPor := {}   
aAdd(aHlpPor,STR0363)    //"Informe os produtos / acess๓rios para"
aAdd(aHlpPor,STR0364)    //"esta proposta comercial na oportunidade" 
aAdd(aHlpPor,STR0365)    //"de venda."
aHlpEng := {}
aAdd(aHlpEng,STR0363)    //"Informe os produtos / acess๓rios para"
aAdd(aHlpEng,STR0364)    //"esta proposta comercial na oportunidade" 
aAdd(aHlpEng,STR0365)    //"de venda."        
aHlpSpa := {}
aAdd(aHlpSpa,STR0363)    //"Informe os produtos / acess๓rios para"
aAdd(aHlpSpa,STR0364)    //"esta proposta comercial na oportunidade" 
aAdd(aHlpSpa,STR0365)    //"de venda."        

PutHelp( "SNOPRDACE", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0283 + "NOPRDACE" + CRLF


//
// Helps AT270STSCON
// 

aHlpPor := {}          
aAdd(aHlpPor,STR0366)   // "Nใo serแ possivel alterar o status de"
aAdd(aHlpPor,STR0367)   // "vistoria t้cnica concluida."
aHlpEng := {}
aAdd(aHlpEng,STR0366)   // "Nใo serแ possivel alterar o status de"
aAdd(aHlpEng,STR0367)   // "vistoria t้cnica concluida."
aHlpSpa := {}
aAdd(aHlpSpa,STR0366)   // "Nใo serแ possivel alterar o status de"
aAdd(aHlpSpa,STR0367)   // "vistoria t้cnica concluida."

PutHelp( "PAT270STSCON", aHlpPor, aHlpEng, aHlpSpa, .T. )  

aHlpPor := {}   
aAdd(aHlpPor,STR0368)  //"Inclua uma nova vistoria."
aHlpEng := {}
aAdd(aHlpEng,STR0368)  //"Inclua uma nova vistoria."      
aHlpSpa := {}
aAdd(aHlpSpa,STR0368)  //"Inclua uma nova vistoria."       

PutHelp( "SAT270STSCON", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0283 + "AT270STSCON" + CRLF


//
// Helps AT270STSCAN
// 

aHlpPor := {}   
aAdd(aHlpPor,STR0369)  //"Nใo serแ possivel alterar o status de"
aAdd(aHlpPor,STR0370)  //"uma vistoria t้cnica cancelada."
aHlpEng := {}
aAdd(aHlpEng,STR0369)  //"Nใo serแ possivel alterar o status de"
aAdd(aHlpEng,STR0370)  //"uma vistoria t้cnica cancelada."
aHlpSpa := {}
aAdd(aHlpSpa,STR0369)  //"Nใo serแ possivel alterar o status de"
aAdd(aHlpSpa,STR0370)  //"uma vistoria t้cnica cancelada." 

PutHelp( "PAT270STSCAN", aHlpPor, aHlpEng, aHlpSpa, .T. )  

aHlpPor := {}   
aAdd(aHlpPor,STR0368)  //"Inclua uma nova vistoria."
aHlpEng := {}
aAdd(aHlpEng,STR0368)  //"Inclua uma nova vistoria."      
aHlpSpa := {}
aAdd(aHlpSpa,STR0368)  //"Inclua uma nova vistoria."          

PutHelp( "SAT270STSCAN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0283 + "AT270STSCAN" + CRLF

//
// Helps AT270VLDATAHR
// 

aHlpPor := {}   
aAdd(aHlpPor,STR0392)  //"Perํodo de agendamento invแlido."
aHlpEng := {}
aAdd(aHlpEng,STR0392)  //"Perํodo de agendamento invแlido."
aHlpSpa := {}  
aAdd(aHlpSpa,STR0392)  //"Perํodo de agendamento invแlido."

PutHelp( "PAT270VLDATAHR", aHlpPor, aHlpEng, aHlpSpa, .T. )  

aHlpPor := {}   
aAdd(aHlpPor,STR0393)  //"Informe outro perํodo."
aHlpEng := {}                                            
aAdd(aHlpEng,STR0393)  //"Informe outro perํodo."
aHlpSpa := {} 
aAdd(aHlpSpa,STR0393)  //"Informe outro perํodo."           

PutHelp( "SAT270VLDATAHR", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0283 + "AT270VLDATAHR" + CRLF


cTexto += CRLF + STR0371 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF     // "Final da Atualizacao dos Helps de Campos"

Return {}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบRotina    ณFSAA1DCposบAutor  ณ Vendas & CRM		 บ Data ณ  06/08/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Adiciona os campos padroes na pasta Cadastrais. 			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FSAA1DCpos( cTexto ) 

Local aArea 	:= GetArea() 
Local aAreaSX3  := SX3->(GetArea())  

DbSelectArea("SX3")
DbSetOrder(1)

DbSeek("AA1")

While !SX3->(Eof()) .AND. SX3->X3_ARQUIVO == "AA1"
    
	If Empty(SX3->X3_PROPRI) .AND. Empty(SX3->X3_FOLDER)
   		RecLock("SX3",.F.)
  		SX3->X3_FOLDER:= "1"
		SX3->( MsUnlock() )  
		// "O campo "#" foi adicionado na pasta Cadastrais com sucesso!!!"
   		cTexto += STR0372+Alltrim(SX3->X3_CAMPO)+STR0373+ CRLF
	EndIf 
   
	SX3->(DbSkip())
End

RestArea(aArea)
RestArea(aAreaSX3)

Return( .T. )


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
Local   oOk      := LoadBitmap( GetResources(), 'LBOK' )
Local   oNo      := LoadBitmap( GetResources(), 'LBNO' )
Local   lChk     := .F.
Local   lOk      := .F.
Local   lTeveMarc:= .F.
Local   cVar     := ''
Local   cNomEmp  := ''
Local   cMascEmp := '??'
Local   cMascFil := '??'

Local   aMarcadas  := {}


If !MyOpenSm0(.F.)
	Return aRet
EndIf


dbSelectArea( 'SM0' )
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

Define MSDialog  oDlg Title '' From 0, 0 To 270, 396 Pixel

oDlg:cToolTip := STR0374  	// "Tela para M๚ltiplas Sele็๕es de Empresas/Filiais"

oDlg:cTitle := STR0375 		// "Selecione a(s) Empresa(s) para Atualiza็ใo"

@ 10, 10 Listbox  oLbx Var  cVar Fields Header ' ', ' ', STR0376 Size 178, 095 Of oDlg Pixel       // "Empresa"
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt STR0377   Message STR0378 Size 40, 007 Pixel Of oDlg;    // "Todos"#"Marca / Desmarca Todos"
on Click MarcaTodos( lChk, @aVetor, oLbx )

@ 123, 10 Button oButInv Prompt STR0379 Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ;    // "&Inverter"
Message STR0380 Of oDlg    // "Inverter Sele็ใo"

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt STR0376 Size  40, 08 Of oDlg Pixel  // "Empresa" 
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture '@!'  Valid (  cMascEmp := StrTran( cMascEmp, ' ', '?' ), cMascFil := StrTran( cMascFil, ' ', '?' ), oMascEmp:Refresh(), .T. ) ;
Message STR0381  Of oDlg  // "Mแscara Empresa ( ?? )"
@ 123, 50 Button oButMarc Prompt STR0382 Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;  // "&Marcar" 
Message STR0383   Of oDlg    // "Marcar usando mแscara ( ?? )"
@ 123, 80 Button oButDMar Prompt STR0384 Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;  // "&Desmarcar"
Message STR0385 Of oDlg // "Desmarcar usando mแscara ( ?? )"

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop STR0386 Enable Of oDlg   // "Confirma a Sele็ใo"
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop STR0387 Enable Of oDlg    // "Abandona a Sele็ใo"
Activate MSDialog  oDlg Center

RestArea( aSalvAmb )
dbSelectArea( 'SM0' )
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
	If cPos1 == '?' .or. SubStr( aVetor[nZ][2], 1, 1 ) == cPos1
		If cPos2 == '?' .or. SubStr( aVetor[nZ][2], 2, 1 ) == cPos2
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
ฑฑบ Programa ณ MyOpenSM0บ Autor ณ TOTVS Protheus     บ Data ณ  01/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento abertura do SM0 modo exclusivo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ MyOpenSM0  - Gerado por EXPORDIC / Upd. V.4.5.2 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MyOpenSM0(lShared)

Local lOpen := .F.           
Local nLoop := 0                          

For nLoop := 1 To 20
	dbUseArea( .T., , 'SIGAMAT.EMP', 'SM0', lShared, .F. )

	If !Empty( Select( 'SM0' ) )
		lOpen := .T.
		dbSetIndex( 'SIGAMAT.IND' )
		Exit
	EndIf

	Sleep( 500 )

Next nLoop

If !lOpen
	MsgStop(STR0388 + ;          
	IIf( lShared, STR0389,STR0391 ), STR0390)       //"de empresas (SM0).', 'de empresas (SM0) de forma exclusiva.#"ATENวรO"
EndIf

Return lOpen