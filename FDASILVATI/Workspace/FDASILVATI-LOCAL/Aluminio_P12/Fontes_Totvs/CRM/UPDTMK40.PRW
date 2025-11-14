#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'UPDTMK27.CH'
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณUPDTMK40  บ Autor ณ Microsiga          บ Data ณ  30/08/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณUPDTMK40  - Gerado por EXPORDIC / Upd. V.3.10 EFS           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function UPDTMK40()

Local   aSay     := {}
Local   aButton  := {}
Local   aMarcadas:= {}
Local   cTitulo  := STR0001
Local   cDesc1   := STR0002
Local   cDesc2   := STR0003
Local   cDesc3   := STR0004
Local   cDesc4   := STR0005
Local   cDesc5   := STR0006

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
		If  ApMsgNoYes( STR0007, cTitulo )
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, STR0008, STR0009, .F. )
			oProcess:Activate()

			If lOk
				Final( STR0010)
			Else
				Final(STR0011 )
			EndIf

		Else
			Final( STR0011 )

		EndIf

	Else
		Final( STR0011 )

	EndIf

EndIf

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ Microsiga          บ Data ณ  30/08/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da grava็ใo dos arquivos           ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSTProc  - Gerado por EXPORDIC / Upd. V.3.10 EFS           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSTProc( lEnd, aMarcadas )
Local   aInfo     := {}
Local   aRecnoSM0 := {}
Local   cAux      := ''
Local   cFile     := ''
Local   cFileLog  := ''
Local   cMask     := STR0012 + '(*.TXT)|*.txt|'
Local   cTCBuild  := 'TCGetBuild'
Local   cTexto    := ''
Local   cTopBuild := ''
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

If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea( 'SM0' )
	dbGoTop()

	While !SM0->( EOF() )
		// So adiciona no aRecnoSM0 se a empresa for diferente
		If aScan( aRecnoSM0, { |x| x[2] == SM0->M0_CODIGO } ) == 0 ;
		   .AND. aScan( aMarcadas, { |x| x[1] == SM0->M0_CODIGO } ) > 0
			aAdd( aRecnoSM0, { Recno(), SM0->M0_CODIGO } )
		EndIf
		SM0->( dbSkip() )
	End

	If lOpen

		For nI := 1 To Len( aRecnoSM0 )

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 2 )
			RpcSetEnv( SM0->M0_CODIGO, FWGETCODFILIAL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			cTexto += Replicate( '-', 128 ) + CRLF
			cTexto += STR0013 + SM0->M0_CODIGO + '/' + SM0->M0_NOME + CRLF + CRLF

			oProcess:SetRegua1( 8 )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX2         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0014 + ' - ' + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' )
			FSAtuSX2( @cTexto )
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX3         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			FSAtuSX3( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SIX         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0015 + ' - ' + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' )
			FSAtuSIX( @cTexto )

			oProcess:IncRegua1( STR0016 + ' - ' + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' )
			oProcess:IncRegua2( STR0017)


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
					ApMsgStop( STR0018 + aArqUpd[nX] + STR0019, STR0020 )
					cTexto += STR0021 + aArqUpd[nX] + CRLF
				EndIf

				If cTopBuild >= '20090811' .AND. TcInternal( 89 ) == 'CLOB_SUPPORTED'
					TcInternal( 25, 'OFF' )
				EndIf

			Next nX

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX6         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0022 + ' - ' + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' )
			FSAtuSX6( @cTexto )
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX7         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( 'Dicionแrio de gatilhos - ' + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' )
			FSAtuSX7( @cTexto )     

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SXB         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( 'Dicionแrio de consultas padrใo - ' + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' )
			FSAtuSXB( @cTexto )
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza os helps                 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0028 + ' - ' + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' )
			FSAtuHlp( @cTexto )

			RpcClearEnv()

			If !( lOpen := MyOpenSm0Ex() )
				Exit
			EndIf

		Next nI

		If lOpen

			cAux += Replicate( '-', 128 ) + CRLF
			cAux += Replicate( ' ', 128 ) + CRLF
			cAux += STR0029 + CRLF
			cAux += Replicate( ' ', 128 ) + CRLF
			cAux += Replicate( '-', 128 ) + CRLF
			cAux += CRLF
			cAux += STR0030				     + CRLF
			cAux += ' --------------------'  + CRLF
			cAux += STR0031 + cEmpAnt + '/' + cFilAnt  + CRLF
			cAux += STR0032 + Capital( AllTrim( GetAdvFVal( 'SM0', 'M0_NOMECOM', cEmpAnt + cFilAnt, 1, '' ) ) ) + CRLF
			cAux += STR0033 + Capital( AllTrim( GetAdvFVal( 'SM0', 'M0_FILIAL' , cEmpAnt + cFilAnt, 1, '' ) ) ) + CRLF
			cAux += ' DataBase...........: ' + DtoC( dDataBase )  + CRLF
			cAux += STR0034 + DtoC( Date() ) + ' / ' + Time()  + CRLF
			cAux += ' Environment........: ' + GetEnvServer()  + CRLF
			cAux += ' StartPath..........: ' + GetSrvProfString( 'StartPath', '' )  + CRLF
			cAux += ' RootPath...........: ' + GetSrvProfString( 'RootPath', '' )  + CRLF
			cAux += STR0035 + GetVersao(.T.)  + CRLF
			cAux += STR0037 + __cUserId + ' ' +  cUserName + CRLF
			cAux += ' Computer Name......: ' + GetComputerName()  + CRLF

			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				cAux += ' '  + CRLF
				cAux += STR0038 + CRLF
				cAux += ' --------------------'  + CRLF
				cAux += STR0039 + aInfo[nPos][1] + CRLF
				cAux += STR0040 + aInfo[nPos][2] + CRLF
				cAux += STR0041 + aInfo[nPos][5] + CRLF
				cAux += ' Environment........: ' + aInfo[nPos][6] + CRLF
				cAux += STR0042 + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), '' ), Chr( 10 ), '' ) )  + CRLF
			EndIf
			cAux += Replicate( '-', 128 ) + CRLF
			cAux += CRLF

			cTexto := cAux + cTexto

			cFileLog := MemoWrite( CriaTrab( , .F. ) + '.log', cTexto )

			Define Font oFont Name 'Mono AS' Size 5, 12

			Define MsDialog oDlg Title STR0010 From 3, 0 to 340, 417 Pixel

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
ฑฑบ Programa ณ FSAtuSX2 บ Autor ณ Microsiga          บ Data ณ  06/07/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX2 - Arquivos      ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX2 - Gerado por EXPORDIC / Upd. V.3.10 EFS           ณฑฑ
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

cTexto  += STR0043 + CRLF + CRLF

aEstrut := { 'X2_CHAVE', 'X2_PATH', 'X2_ARQUIVO', 'X2_NOME', 'X2_NOMESPA', 'X2_NOMEENG', 'X2_DELET', ;
             'X2_MODO' , 'X2_TTS' , 'X2_ROTINA' , 'X2_PYME', 'X2_UNICO'  , 'X2_MODULO' }

dbSelectArea( 'SX2' )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela AGM
//
aAdd( aSX2, {'AGM',cPath,'AGM'+cEmpr,'REQUISITOS DAS HABILIDADES','REQUISITOS DAS HABILIDADES','REQUISITOS DAS HABILIDADES',0,'C','','','','AGM_FILIAL+AGM_COD',0} )
//
// Tabela AGN
//
aAdd( aSX2, {'AGN',cPath,'AGN'+cEmpr,'DEFINICAO DAS HABILIDADES','DEFINICAO DAS HABILIDADES','DEFINICAO DAS HABILIDADES',0,'C','','','','AGN_FILIAL+AGN_COD',0} )
//
// Tabela AGO
//
aAdd( aSX2, {'AGO',cPath,'AGO'+cEmpr,'ITENS DA DEFINICAO DE HABILID.','ITENS DA DEFINICAO DE HABILID.','ITENS DA DEFINICAO DE HABILID.',0,'C','','','','AGO_FILIAL+AGO_COD+AGO_ITEM',0} )
//
// Tabela AGQ
//
aAdd( aSX2, {'AGQ',cPath,'AGQ'+cEmpr,'AMARRACAO OPERADOR X HABILIDAD','AMARRACAO OPERADOR X HABILIDAD','AMARRACAO OPERADOR X HABILIDAD',0,'E','','','','',0} )


//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( 'SX2' )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	oProcess:IncRegua2( STR0045)

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + '/'
			cTexto += STR0044 + aSX2[nI][1] + CRLF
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

	EndIf

Next nI

cTexto += CRLF + STR0046 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return aClone( aSX2 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX3 บ Autor ณ Microsiga          บ Data ณ  30/08/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX3 - Campos        ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX3 - Gerado por EXPORDIC / Upd. V.3.10 EFS           ณฑฑ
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
Local nI        := 0
Local nJ        := 0
Local nPosArq   := 0
Local nPosCpo   := 0
Local nPosOrd   := 0
Local nPosSXG   := 0
Local nPosTam   := 0
Local nSeqAtu   := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )

cTexto  += STR0047 + CRLF + CRLF

aEstrut := { 'X3_ARQUIVO', 'X3_ORDEM'  , 'X3_CAMPO'  , 'X3_TIPO'   , 'X3_TAMANHO', 'X3_DECIMAL', ;
             'X3_TITULO' , 'X3_TITSPA' , 'X3_TITENG' , 'X3_DESCRIC', 'X3_DESCSPA', 'X3_DESCENG', ;
             'X3_PICTURE', 'X3_VALID'  , 'X3_USADO'  , 'X3_RELACAO', 'X3_F3'     , 'X3_NIVEL'  , ;
             'X3_RESERV' , 'X3_CHECK'  , 'X3_TRIGGER', 'X3_PROPRI' , 'X3_BROWSE' , 'X3_VISUAL' , ;
             'X3_CONTEXT', 'X3_OBRIGAT', 'X3_VLDUSER', 'X3_CBOX'   , 'X3_CBOXSPA', 'X3_CBOXENG', ;
             'X3_PICTVAR', 'X3_WHEN'   , 'X3_INIBRW' , 'X3_GRPSXG' , 'X3_FOLDER' , 'X3_PYME'   }

//
// Tabela SU0
//
aAdd( aSX3, {'SU0','46','U0_TPALOC','C',1,0,'Tp. Alocacao','Tp. Alocacao','Tp. Alocacao','Tipo de Alocacao','Tipo de Alocacao','Tipo de Alocacao','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','N','A','R','','','1=Sem Alocacao;2=Menor Num. Chamados;3=Operador fixo;4=Rodizio de Operadores'/*;5=Por habilidade'*/,'1=Sem Alocacao;2=Menor Num. Chamados;3=Operador fixo;4=Rodizio de Operadores'/*;5=Por habilidade'*/,'1=Sem Alocacao;2=Menor Num. Chamados;3=Operador fixo;4=Rodizio de Operadores'/*;5=Por habilidade'*/,'','','','','8',''} )
aAdd( aSX3, {'SU0','47','U0_OPALOC','C',6,0,'Oper. Fixo','Oper. Fixo','Oper. Fixo','Operador Fixo','Operador Fixo','Operador Fixo','@!','Vazio() .OR. Tk510VldUser(M->U0_CODIGO,M->U0_OPALOC)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','TMK015',0,	Chr(254) + Chr(192),'','','S','N','A','R','','','','','','','M->U0_TPALOC=="3"','','','8',''} )
aAdd( aSX3, {'SU0','48','U0_USAHAB','C',1,0,'Habilidade','Habilidade','Habilidade','Utiliza habilidade na sele็ใo','Utiliza habilidade na sele็ใo','Utiliza habilidade na sele็ใo','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"2"','',0,	Chr(254) + Chr(192),'','','S','N','A','R','','','1=Sim;2=Nใo','1=Sim;2=Nใo','1=Sim;2=Nใo','','M->U0_TPALOC$"2/4"','','','8',''} )
aAdd( aSX3, {'SU0','49','U0_AUTOSEL','C',1,0,'Tp.Selecao','Tp.Selecao','Tp.Selecao','Tipo de selecao','Tipo de selecao','Tipo de selecao','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"1"','',0,	Chr(254) + Chr(192),'','','S','N','A','R','','','1=Automatica;2=Semi-Automatica','1=Automatica;2=Semi-Automatica','1=Automatica;2=Semi-Automatica','','M->U0_TPALOC$"2/4"','','','8',''} )
//
// Tabela SU7
//
aAdd( aSX3, {'SU7','31','U7_DTRODZ','D',8,0,'Data Rodizio','Data Rodizio','Data Rodizio','Data Rodizio','Data Rodizio','Data Rodizio','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',0,	Chr(254) + Chr(192),'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'SU7','32','U7_HRRODZ','C',6,0,'Hora Rodizio','Hora Rodizio','Hora Rodizio','Hora Rodizio','Hora Rodizio','Hora Rodizio','@R 99:99:99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',0,	Chr(254) + Chr(192),'','','S','N','V','R','','','','','','','','','','',''} )

//
// Tabela AGM
//
aAdd( aSX3, {'AGM','01','AGM_FILIAL','C',FWGETTAMFILIAL,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal','Branch of the System','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(192),'','','S','N','V','R','','','','','','','','','033','',''} )
aAdd( aSX3, {'AGM','04','AGM_COD','C',3,0,'Codigo','Codigo','Codigo','Codigo do item','Codigo do item','Codigo do item','','ExistChav("AGM")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GETSXENUM("AGM","AGM_COD")','',0,	Chr(254) + Chr(192),'','','S','S','V','R','€','','','','','','','','','',''} )
aAdd( aSX3, {'AGM','05','AGM_DESCRI','C',40,0,'Descricao','Descricao','Descricao','Descricao do item','Descricao do item','Descricao do item','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','S','A','R','€','','','','','','','','','',''} )
aAdd( aSX3, {'AGM','06','AGM_CAMPO','C',10,0,'Campo Habil.','Campo Habil.','Campo Habil.','Campo origem da habilid.','Campo origem da habilid.','Campo origem da habilid.','@!','Existchav("AGM",M->AGM_CAMPO,3) .AND. ("ADE" $ M->AGM_CAMPO) .AND. EXISTCPO("SX3",M->AGM_CAMPO,2)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','AGMSX3',0,	Chr(254) + Chr(192),'','S','S','N','A','R','€','','','','','','','','','',''} )
aAdd( aSX3, {'AGM','07','AGM_CPODES','C',25,0,'Descricao','Descricao','Descricao','Descricao do campo','Descricao do campo','Descricao do campo','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IF(!INCLUI,POSICIONE("SX3",2,AGM->AGM_CAMPO,"X3TITULO()"),"")','',0,	Chr(254) + Chr(192),'','','S','N','V','V','','','','','','','','','','',''} )
aAdd( aSX3, {'AGM','08','AGM_PESO','C',3,0,'Peso','Peso','Peso','Peso para este item','Peso para este item','Peso para este item','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',0,	Chr(254) + Chr(192),'','','S','N','V','R','','','','','','','','','','',''} )

//
// Tabela AGN
//
aAdd( aSX3, {'AGN','01','AGN_FILIAL','C',FWGETTAMFILIAL,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal','Branch of the System','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(192),'','','S','N','','','','','','','','','','','033','',''} )
aAdd( aSX3, {'AGN','02','AGN_COD','C',3,0,'Codigo','Codigo','Codigo','Codigo da definicao','Codigo da definicao','Codigo da definicao','','EXISTCHAV("AGN")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GETSXENUM("AGN","AGN_COD")','',0,	Chr(254) + Chr(192),'','','S','S','V','R','€','','','','','','','','','',''} )
aAdd( aSX3, {'AGN','03','AGN_DESC','C',30,0,'Descricao','Descricao','Descricao','Descricao da definicao','Descricao da definicao','Descricao da definicao','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','S','A','R','€','','','','','','','','','',''} )
aAdd( aSX3, {'AGN','04','AGN_HABILI','C',6,0,'Habilidade','Habilidade','Habilidade','Codigo da habilidade','Codigo da habilidade','Codigo da habilidade','','ExistCpo("RBG") .AND. ExistChav("AGN",M->AGN_HABILI,2)',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','RBG',0,	Chr(254) + Chr(192),'','S','S','S','A','R','€','','','','','','','','','',''} )
aAdd( aSX3, {'AGN','05','AGN_DSCHAB','C',60,0,'Dsc.Habil.','Dsc.Habil.','Dsc.Habil.','Descricao da habilidade','Descricao da habilidade','Descricao da habilidade','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'IIF(INCLUI,"",POSICIONE("RBG",1,XFILIAL("RBG")+AGN->AGN_HABILI,"RBG_DESC"))','',0,	Chr(254) + Chr(192),'','','S','S','V','V','','','','','','','','Posicione("RBG",1,xFilial("RBG")+AGN->AGN_HABILI,"RBG_DESC")','','',''} )
//
// Tabela AGO
//
aAdd( aSX3, {'AGO','01','AGO_FILIAL','C',FWGETTAMFILIAL,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal','Branch of the System','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(192),'','','S','N','','','','','','','','','','','033','',''} )
aAdd( aSX3, {'AGO','02','AGO_COD','C',3,0,'Codigo','Codigo','Codigo','Codigo da definicao','Codigo da definicao','Codigo da definicao','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',0,	Chr(254) + Chr(192),'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'AGO','03','AGO_ITEM','C',2,0,'Item','Item','Item','Item da definicao','Item da definicao','Item da definicao','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','N','V','R','€','','','','','','','','','',''} )
aAdd( aSX3, {'AGO','04','AGO_ITHAB','C',3,0,'It.Habil.','It.Habil.','It.Habil.','Item da habilidade','Item da habilidade','Item da habilidade','','ExistCpo("AGM")',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','AGM',0,	Chr(254) + Chr(192),'','S','S','N','A','R','€','','','','','','','','','',''} )
aAdd( aSX3, {'AGO','05','AGO_DSCITE','C',30,0,'Descricao','Descricao','Descricao','Descricao do item','Descricao do item','Descricao do item','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','U','N','V','V','','','','','','','','POSICIONE("AGN",1,XFILIAL("AGN")+AGO->AGO_ITHAB,"AGN_DESC")','','',''} )
aAdd( aSX3, {'AGO','06','AGO_FAIXDE','C',30,0,'Faixa de','Faixa de','Faixa de','Faixa inicial','Faixa inicial','Faixa inicial','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','N','A','R','€','','','','','','','','','',''} )
aAdd( aSX3, {'AGO','07','AGO_FAIXAT','C',30,0,'Faixa ate','Faixa ate','Faixa ate','Faixa final','Faixa final','Faixa final','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','N','A','R','€','','','','','','','','','',''} )

//
// Tabela AGQ
//
aAdd( aSX3, {'AGQ','01','AGQ_FILIAL','C',FWGETTAMFILIAL,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal','Branch of the System','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(192),'','','U','N','','','','','','','','','','','033','',''} )
aAdd( aSX3, {'AGQ','02','AGQ_OPERAD','C',6,0,'Operador','Operador','Operador','Codigo do operador','Codigo do operador','Codigo do operador','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',0,	Chr(254) + Chr(192),'','','U','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'AGQ','03','AGQ_HABILI','C',6,0,'Habilidade','Habilidade','Habilidade','Codigo da habilidade','Codigo da habilidade','Codigo da habilidade','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',0,	Chr(254) + Chr(192),'','','U','N','A','R','','','','','','','','','','',''} )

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

		cTexto += STR0048 + aSX3[nI][nPosCpo] + CRLF

	EndIf

	oProcess:IncRegua2( STR0058 )

Next nI

cTexto += CRLF + STR0059 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return aClone( aSX3 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSIX บ Autor ณ Microsiga          บ Data ณ  30/08/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SIX - Indices       ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSIX - Gerado por EXPORDIC / Upd. V.3.10 EFS           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSIX( cTexto )
Local aEstrut   := {}
Local aSIX      := {}
Local aOld		:= {}
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0
Local nOld		:= 0

cTexto  += STR0060 + CRLF + CRLF

aEstrut := { 'INDICE' , 'ORDEM' , 'CHAVE', 'DESCRICAO', 'DESCSPA'  , ;
             'DESCENG', 'PROPRI', 'F3'   , 'NICKNAME' , 'SHOWPESQ' }

//
// Tabela SU7
//
aAdd( aSIX, {'SU7','5','U7_FILIAL+DTOS(U7_DTRODZ)+U7_HRRODZ','Data Rodizio+Hora Rodizio','Data Rodizio+Hora Rodizio','Hora Rodizio','S','','','N'} )

//
// Tabela AGM
//
aAdd( aSIX, {'AGM','1','AGM_FILIAL+AGM_COD','Codigo','Codigo','Codigo','S','','','S'} )
aAdd( aSIX, {'AGM','2','AGM_FILIAL+AGM_PESO','Peso','Peso','Peso','S','','','S'} )
aAdd( aSIX, {'AGM','3','AGM_FILIAL+AGM_CAMPO','Campo','Campo','Campo','S','','','N'} )
aAdd( aSIX, {'AGM','4','AGM_FILIAL+AGM_DESCRI','Descricao','Descricao','Descricao','S','','','S'} )
//
// Tabela AGN
//
aAdd( aSIX, {'AGN','1','AGN_FILIAL+AGN_COD','Codigo','Codigo','Codigo','S','','','S'} )
aAdd( aSIX, {'AGN','2','AGN_FILIAL+AGN_HABILI','Habilidade','Habilidade','Habilidade','S','','','S'} )
//
// Tabela AGO
//
aAdd( aSIX, {'AGO','1','AGO_FILIAL+AGO_COD+AGO_ITEM','Codigo+Item','Codigo+Item','Codigo+Item','S','','','S'} )

//
// Tabela AGQ
//
aAdd( aSIX, {'AGQ','1','AGQ_FILIAL+AGQ_OPERAD+AGQ_HABILI','Operador+Habilidade','Operador+Habilidade','Operador+Habilidade','S','','','N'} )
aAdd( aSIX, {'AGQ','2','AGQ_FILIAL+AGQ_HABILI+AGQ_OPERAD','Habilidade+Operador','Habilidade+Operador','Habilidade+Operador','S','','','N'} )

//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( 'SIX' )
SIX->( dbSetOrder( 1 ) )

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	
For nI := 1 To Len(aSIX) 
	If !Empty(aSIX[nI,1])
		If MsSeek(aSIX[nI,1]+aSIX[nI,2])
			If SIX->PROPRI<>"S"
				aOld := {}
				While !Eof() .And. SIX->INDICE==aSIX[nI,1]				
					aadd(aOld,SIX->(RecNo()))						
					dbSelectArea("SIX")
					dbSkip()
				EndDo
				For nOld := 1 To Len(aOld)
					SIX->(MsGoto(aOld[nOld]))
					TcInternal(60,RetSqlName(aSix[nI,1]) + "|" + RetSqlName(aSix[nI,1]) + SIX->ORDEM) //Exclui sem precisar baixar o TOP
					RecLock("SIX")
					SIX->ORDEM := Soma1(SIX->ORDEM,Len(SIX->ORDEM))
					MsUnLock()
				Next nOld
		   EndIf
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		Else
			lDelInd := .F.
	    EndIf
		If !MsSeek(aSIX[nI,1]+aSIX[nI,2])
			RecLock("SIX",.T.)
		Else
			RecLock("SIX",.F.)
		EndIf		
		If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[nI,3]))
			aAdd(aArqUpd,aSIX[nI,1])
			lSix := .T.
			For nJ:=1 To Len(aSIX[nI])
				If FieldPos(aEstrut[nJ])>0
					FieldPut(FieldPos(aEstrut[nJ]),aSIX[nI,nJ])
				EndIf
			Next nJ
			dbCommit()        
			MsUnLock()
			cTexto  += (aSix[nI][1] + " - " + aSix[nI][3] + Chr(13) + Chr(10))
			If lDelInd
				#IFDEF TOP
					TcInternal(60,RetSqlName(aSix[nI,1]) + "|" + RetSqlName(aSix[nI,1]) + aSix[nI,2]) //Exclui sem precisar baixar o TOP
				#ELSE
					cDelInd += aSix[nI,1]+"/"
				#ENDIF
			Endif	
		EndIf
	EndIf
	
	oProcess:IncRegua2( STR0076 )
	
Next nI

cTexto += CRLF + STR0077 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return aClone( aSIX )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX6 บ Autor ณ Microsiga          บ Data ณ  30/08/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX6 - Parโmetros    ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX6 - Gerado por EXPORDIC / Upd. V.3.10 EFS           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX6( cTexto )
Local aEstrut   := {}
Local aSX6      := {}
Local cAlias    := ''
Local lContinua := .T.
Local lReclock  := .T.
Local nI        := 0
Local nJ        := 0
Local nTamFil   := Len( SX6->X6_FIL )
Local nTamVar   := Len( SX6->X6_VAR )

cTexto  += STR0078 + CRLF + CRLF

aEstrut := { 'X6_FIL'    , 'X6_VAR'  , 'X6_TIPO'   , 'X6_DESCRIC', 'X6_DSCSPA' , 'X6_DSCENG' , 'X6_DESC1'  , 'X6_DSCSPA1',;
             'X6_DSCENG1', 'X6_DESC2', 'X6_DSCSPA2', 'X6_DSCENG2', 'X6_CONTEUD', 'X6_CONTSPA', 'X6_CONTENG', 'X6_PROPRI' , 'X6_PYME' }

aAdd( aSX6, {'  ','MV_TMKALOC','C','Tipo de Alocacao automatica de operadores: 1=Sem a','Tipo de Alocacao automatica de operadores: 1=Sem a','Tipo de Alocacao automatica de operadores: 1=Sem a','locacao;2=Menor num. de chamados;3=Operador fixo;4','locacao;2=Menor num. de chamados;3=Operador fixo;4','locacao;2=Menor num. de chamados;3=Operador fixo;4','=Rodizio de Operadores'/*;5=Por habilidade'*/,'=Rodizio de Operadores'/*;5=Por habilidade'*/,'=Rodizio de Operadores'/*;5=Por habilidade'*/,'','','','S',''} )
//aAdd( aSX6, {'  ','MV_TMKMHAB','C','Habilita a utiliza็ใo de m๚ltiplas habilidades ','Habilita a utiliza็ใo de m๚ltiplas habilidades ','Habilita a utiliza็ใo de m๚ltiplas habilidades ','elo operador.','elo operador.','elo operador.','','','','','','','S',''} )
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

				cTexto += 'Foi alterado o parโmetro ' + aSX6[nI][1] + aSX6[nI][2] + ' de [' + ;
				AllTrim( SX6->X6_CONTEUD ) + ']' + ' para [' + AllTrim( aSX6[nI][13] ) + ']' + CRLF
	Else
		cTexto += 'Foi incluํdo o parโmetro ' + aSX6[nI][1] + aSX6[nI][2] + ' Conte๚do [' + AllTrim( aSX6[nI][13] ) + ']'+ CRLF

	EndIf

	If lContinua

		If !( aSX6[nI][1] $ cAlias )
			cAlias += aSX6[nI][1] + '/'
		EndIf

		RecLock( 'SX6', .T. )
		For nJ := 1 To Len( aSX6[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX6[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()

		oProcess:IncRegua2( STR0079)

	EndIf

Next nI

cTexto += CRLF + STR0079 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return aClone( aSX6 )  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX7 บ Autor ณ Microsiga          บ Data ณ  18/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX7 - Gatilhos      ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX7 - Gerado por EXPORDIC / Upd. V.3.10 EFS           ณฑฑ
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

cTexto  += 'Inicio da Atualizacao do SX7' + CRLF + CRLF

aEstrut := { 'X7_CAMPO', 'X7_SEQUENC', 'X7_REGRA', 'X7_CDOMIN', 'X7_TIPO', 'X7_SEEK', ;
             'X7_ALIAS', 'X7_ORDEM'  , 'X7_CHAVE', 'X7_PROPRI', 'X7_CONDIC' }

//
// Campo AGM_CAMPO
//
aAdd( aSX7, {'AGM_CAMPO','001','POSICIONE("SX3",2,M->AGM_CAMPO,"X3TITULO()")','AGM_CPODES','P','N','',0,'','S',''} ) 
//
// Campo AGM_CODHAB
//
//aAdd( aSX7, {'AGM_CODHAB','001','TABELA("A4",M->AGM_CODHAB)','AGM_DSCHAB','P','N','',0,'','S',''} )
//
// Campo AGN_HABILI
//
aAdd( aSX7, {'AGN_HABILI','001','Posicione("RBG",1,xFilial("RBG")+M->AGN_HABILI,"RBG_DESC")','AGN_DSCHAB','P','N','',0,'','S',''} )
//
// Campo AGO_ITHAB
//
aAdd( aSX7, {'AGO_ITHAB','001','POSICIONE("AGM",1,XFILIAL("AGM")+M->AGO_ITHAB,"AGM_DESCRI")','AGO_DSCITE','P','N','',0,'','S',''} )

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
			cTexto += 'Foi incluํdo o gatilho ' + aSX7[nI][1] + '/' + aSX7[nI][2] + CRLF
		EndIf

		RecLock( 'SX7', .T. )
	Else

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + '/'
			cTexto += 'Foi alterado o gatilho ' + aSX7[nI][1] + '/' + aSX7[nI][2] + CRLF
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

	oProcess:IncRegua2( 'Atualizando Arquivos (SX7)...')

Next nI

cTexto += CRLF + 'Final da Atualizacao do SX7' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return aClone( aSX7 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSXB บ Autor ณ Microsiga          บ Data ณ  14/07/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SXB - Consultas Pad ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSXB - Gerado por EXPORDIC / Upd. V.3.10 EFS           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSXB( cTexto )
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ''
Local nI        := 0
Local nJ        := 0

cTexto  += STR0101 + CRLF + CRLF

aEstrut := { 'XB_ALIAS',  'XB_TIPO'   , 'XB_SEQ'    , 'XB_COLUNA' , ;
             'XB_DESCRI', 'XB_DESCSPA', 'XB_DESCENG', 'XB_CONTEM' }

//
// Consulta AGI
//
aAdd( aSXB, {'AGMSX3','1','01','RE','Campos dos chamados','Campos dos chamados','Campos dos chamados','SX3'} )
aAdd( aSXB, {'AGMSX3','2','01','01','','','','Tk040LsCpo({"ADE"})'} )
aAdd( aSXB, {'AGMSX3','5','01','','','','','&(ReadVar())'} )    

//
// Consulta AGM
//
aAdd( aSXB, {'AGM','1','01','DB','Itens de habilidade','Itens de habilidade','Itens de habilidade','AGM'} )
aAdd( aSXB, {'AGM','2','01','01','Codigo','Codigo','Codigo',''} )
aAdd( aSXB, {'AGM','2','02','04','Descricao','Descricao','Descricao',''} )
aAdd( aSXB, {'AGM','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'} )
aAdd( aSXB, {'AGM','4','01','01','Codigo','Codigo','Codigo','AGM_COD'} )
aAdd( aSXB, {'AGM','4','01','02','Descricao','Descricao','Descricao','AGM_DESCRI'} )
aAdd( aSXB, {'AGM','4','01','03','Campo Habil.','Campo Habil.','Campo Habil.','AGM_CAMPO'} )
aAdd( aSXB, {'AGM','4','02','01','Descricao','Descricao','Descricao','AGM_DESCRI'} )
aAdd( aSXB, {'AGM','4','02','02','Codigo','Codigo','Codigo','AGM_COD'} )
aAdd( aSXB, {'AGM','4','02','03','Campo Habil.','Campo Habil.','Campo Habil.','AGM_CAMPO'} )
aAdd( aSXB, {'AGM','5','01','','','','','AGM->AGM_COD'} )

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
				cTexto += STR0102 + aSXB[nI][1] + CRLF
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

				RecLock( 'SXB', .F. )
				FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
				dbCommit()
				MsUnLock()

				If !( aSXB[nI][1] $ cAlias )
					cAlias += aSXB[nI][1] + '/'
					cTexto += STR0109 + aSXB[nI][1] + CRLF
				EndIf

			Next

		EndIf

	EndIf

	oProcess:IncRegua2( STR0110 )

Next nI

cTexto += CRLF + STR0094 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return aClone( aSXB )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuHlp บ Autor ณ Microsiga          บ Data ณ  30/08/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao dos Helps de Campos    ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuHlp - Gerado por EXPORDIC / Upd. V.3.10 EFS           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuHlp( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto += STR0095 + CRLF + CRLF

oProcess:IncRegua2(  STR0095)

//
// Helps Tabela SU0
//
aHlpPor := {}
aAdd( aHlpPor, 'Informar o tipo de aloca็ใo automแtica:' )
aAdd( aHlpPor, '1=Sem Aloca็ใo' )
aAdd( aHlpPor, '2=Menor num. de chamados' )
aAdd( aHlpPor, '3=Operador fixo' )
aAdd( aHlpPor, '4=Rodํzio de Operadores' )
//aAdd( aHlpPor, '5=Por habilidade' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PU0_TPALOC ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Atualizado o Help do campo U0_TPALOC ' + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Operador Fixo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PU0_OPALOC ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Atualizado o Help do campo U0_OPALOC ' + CRLF  

aHlpPor := {}
aAdd( aHlpPor, 'Indica se deve ser considerada a habili-' )
aAdd( aHlpPor, 'dade do operador na distribui็ใo de ' )
aAdd( aHlpPor, 'chamados (somente para as op็๕es rodํzio' )
aAdd( aHlpPor, 'e menor nบ de chamados).' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PU0_USAHAB ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Atualizado o Help do campo U0_USAHAB ' + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Automแtica – Seleciona o operador sem ' )
aAdd( aHlpPor, 'interven็ใo do usuแrio;Semi-automแtica ' )
aAdd( aHlpPor, '– Apresenta uma lista com os operadores' )
aAdd( aHlpPor, ' ordenados pela adequa็ใo เ regra uti-' )
aAdd( aHlpPor, 'lizada no grupo.'						 )

aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PU0_AUTOSEL', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Atualizado o Help do campo U0_AUTOSEL' + CRLF

//
// Helps Tabela SU7
//
aHlpPor := {}
aAdd( aHlpPor, 'Data do rodizio entre os operadores do' )
aAdd( aHlpPor, 'mesmo grupo de atendimento' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PU7_DTRODZ ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Atualizado o Help do campo U7_DTRODZ ' + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Hora Rodizio' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PU7_HRRODZ ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Atualizado o Help do campo U7_HRRODZ ' + CRLF    

//
// Helps Tabela AGM
//
aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do item que comp๕e uma habilidade' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PAGM_COD   ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Atualizado o Help do campo AGM_COD   ' + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo do item que comp๕e uma' )
aAdd( aHlpPor, 'habilidade' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PAGM_DESCRI', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Atualizado o Help do campo AGM_DESCRI' + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Campo do atendimento (cabe็alho ou item)' )
aAdd( aHlpPor, 'que serแ utilizado ao avaliar a' )
aAdd( aHlpPor, 'habilidade' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PAGM_CAMPO ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Atualizado o Help do campo AGM_CAMPO ' + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descricao do campo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PAGM_CPODES', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Atualizado o Help do campo AGM_CPODES' + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Peso para este item' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PAGM_PESO  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Atualizado o Help do campo AGM_PESO  ' + CRLF  

//
// Helps Tabela AGN
//
aHlpPor := {}
aAdd( aHlpPor, 'Codigo da defin็ใo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PAGN_COD   ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Atualizado o Help do campo AGN_COD   ' + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descricao da defini็ใo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PAGN_DESC  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Atualizado o Help do campo AGN_DESC  ' + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo da habilidade' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PAGN_HABILI', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Atualizado o Help do campo AGN_HABILI' + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo da habilidade' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PAGN_DSCHAB', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Atualizado o Help do campo AGN_DSCHAB' + CRLF

//
// Helps Tabela AGO
//
aHlpPor := {}
aAdd( aHlpPor, 'Codigo da definicao' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PAGO_COD   ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Atualizado o Help do campo AGO_COD   ' + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Item da defini็ใo' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PAGO_ITEM  ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Atualizado o Help do campo AGO_ITEM  ' + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo do item de habilidade exigido' )
aAdd( aHlpPor, 'para compor a habilidade atual' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PAGO_ITHAB ', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Atualizado o Help do campo AGO_ITHAB ' + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Descri็ใo do item' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PAGO_DSCITE', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Atualizado o Help do campo AGO_DSCITE' + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Faixa inicial do item atual para que a' )
aAdd( aHlpPor, 'habilidade atual seja requisitada.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PAGO_FAIXDE', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Atualizado o Help do campo AGO_FAIXDE' + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Faixa final do item atual para que a' )
aAdd( aHlpPor, 'habilidade atual seja requisitada.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PAGO_FAIXAT', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Atualizado o Help do campo AGO_FAIXAT' + CRLF
                                                         
//
// Helps Tabela AGQ
//
aHlpPor := {}
aAdd( aHlpPor, 'Codigo do operador' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PAGQ_OPERAD', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Atualizado o Help do campo AGQ_OPERAD' + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'C๓digo da habilidade' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PAGQ_HABILI', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Atualizado o Help do campo AGQ_HABILI' + CRLF

cTexto += CRLF + STR0098 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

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

Local   aMarcadas  := {}


If !MyOpenSm0Ex()
	ApMsgStop( 'Nใo foi possํvel abrir SM0 exclusivo.' )
	Return aRet
EndIf

dbSelectArea( 'SM0' )
aSalvSM0 := SM0->( GetArea() )
dbSetOrder( 1 )
dbGoTop()

While !SM0->( EOF() )

	If aScan( aVetor, {|x| x[2] == SM0->M0_CODIGO} ) == 0
		aAdd(  aVetor, { .T. , SM0->M0_CODIGO, SM0->M0_CODFIL, SM0->M0_NOME, SM0->M0_FILIAL } )
	EndIf

	dbSkip()
End

RestArea( aSalvSM0 )

RetSelecao( @aRet, aVetor )

RestArea( aSalvAmb )
dbSelectArea( 'SM0' )
dbCloseArea()

Return  aRet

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
ฑฑบ Programa ณ MyOpenSM บ Autor ณ Microsiga          บ Data ณ  06/07/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento abertura do SM0 modo exclusivo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ MyOpenSM - Gerado por EXPORDIC / Upd. V.3.10 EFS           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MyOpenSM0Ex()

Local lOpen := .F.
Local nLoop := 0

For nLoop := 1 To 20
	dbUseArea( .T., , 'SIGAMAT.EMP', 'SM0', .F., .F. )

	If !Empty( Select( 'SM0' ) )
		lOpen := .T.
		dbSetIndex( 'SIGAMAT.IND' )
		Exit
	EndIf

	Sleep( 500 )

Next nLoop

If !lOpen
	ApMsgStop( STR0099 + STR0100, STR0020 )
EndIf

Return lOpen