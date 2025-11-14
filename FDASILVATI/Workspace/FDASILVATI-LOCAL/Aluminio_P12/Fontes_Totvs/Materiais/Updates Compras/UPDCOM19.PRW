#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'UPDCOM19.CH'
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ UPDCOM19		º Autor ³ Microsiga          º Data ³  19/04/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de update dos dicionários para compatibilização.     	  ³±±
±±º          ³ Cria Tabelas, Indices e Campos responsáveis pelo funcionamento º±±
±±º          ³ da rotina de importação de Schemas XML de NFe.				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDCOM19   - Gerado por EXPORDIC / Upd. V.4.01 EFS             ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDCOM19()

Local   aSay     := {}
Local   aButton  := {}
Local   aMarcadas:= {}
Local   cTitulo  := STR0001 //'ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS'
Local   cDesc1   := STR0002 //'Esta rotina tem como função criar Tabelas, Índices e Campos responsáveis pelo'
Local   cDesc2   := STR0003 //'funcionamento da rotina de importação de Schemas XML de Nota Fiscal Eletrônica.'
Local   cDesc3   := STR0004 //'Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros'
Local   cDesc4   := STR0005 //'usuários  ou  jobs utilizando  o sistema.  É extremamente recomendavél  que  se  faça um'
Local   cDesc5   := STR0006 //'BACKUP  dos DICIONÁRIOS  e da  BASE DE DADOS antes desta atualização, para que caso '
Local   cDesc6   := STR0007 //'ocorra eventuais falhas, esse backup seja ser restaurado.'
Local   cDesc7   := ''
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
aAdd( aSay, cDesc6 )
aAdd( aSay, cDesc7 )

// Botoes Tela Inicial
aAdd(  aButton, {  1, .T., { || lOk := .T., FechaBatch() } } )
aAdd(  aButton, {  2, .T., { || lOk := .F., FechaBatch() } } )

FormBatch(  cTitulo,  aSay,  aButton )       


If lOk
	aMarcadas := EscEmpresa()

	If !Empty( aMarcadas )
		If  ApMsgNoYes( STR0008, cTitulo ) //'Confirma a atualização dos dicionários ?'
			oProcess := MsNewProcess():New( { | lEnd | lOk := UPDProc( @lEnd, aMarcadas ) }, STR0009, STR0010, .F. ) //'Atualizando'###'Aguarde, atualizando ...'
			oProcess:Activate()

			If lOk
				Final( STR0011 ) //'Atualização Concluída.'
			Else
				Final( STR0012 ) //'Atualização não Realizada.'
			EndIf

		Else
			Final( STR0012 ) //'Atualização não Realizada.'

		EndIf

	Else
		Final( STR0012 ) //'Atualização não Realizada.'

	EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ UPDProc	  º Autor ³ Microsiga          º Data ³  19/04/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravação dos arquivos          	³±±
±±º          ³                                                           	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDTProc - Gerado por EXPORDIC / Upd. V.4.01 EFS           	³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UPDProc( lEnd, aMarcadas )
Local   aInfo     := {}
Local   aRecnoSM0 := {}
Local   cAux      := ''
Local   cFile     := ''
Local   cFileLog  := ''
Local   cMask     := STR0013 //'Arquivos Texto (*.TXT)|*.txt|'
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

			RpcSetType(3) //-- Nao consome licensas
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			cTexto += Replicate( '-', 128 ) + CRLF
			cTexto += STR0014 + SM0->M0_CODIGO + '/' + SM0->M0_NOME + CRLF + CRLF //'Empresa : '

			oProcess:SetRegua1( 8 )
                                        
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX1         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( STR0013 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //'Dicionário de arquivos - '
			UPDAtuSX1( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX2         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( STR0015 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //'Dicionário de arquivos - '
			UPDAtuSX2( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX3         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			UPDAtuSX3( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX5         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			UPDAtuSX5( @cTexto, SM0->M0_CODIGO)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX6         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			UPDAtuSX6( @cTexto )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX9         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			UPDAtuSX9( @cTexto )
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SIX         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( STR0016 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //'Dicionário de índices - '
			UPDAtuSIX( @cTexto )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza Help         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			UPDAtuHelp( @cTexto )

			oProcess:IncRegua1( STR0017 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //'Dicionário de dados - '
			oProcess:IncRegua2( STR0018) //'Atualizando campos/índices'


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
					ApMsgStop( STR0019 + aArqUpd[nX] + STR0020, STR0021 ) //'Ocorreu um erro desconhecido durante a atualização da tabela : '###'. Verifique a integridade do dicionário e da tabela.'###'ATENÇÃO'
					cTexto += STR0022 + aArqUpd[nX] + CRLF //'Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : '
				EndIf

				If cTopBuild >= '20090811' .AND. TcInternal( 89 ) == 'CLOB_SUPPORTED'
					TcInternal( 25, 'OFF' )
				EndIf

			Next nX

			RpcClearEnv()

			If !( lOpen := MyOpenSm0Ex() )
				Exit
			EndIf

		Next nI

		If lOpen

			cAux += Replicate( '-', 128 ) + CRLF
			cAux += Replicate( ' ', 128 ) + CRLF
			cAux += STR0061 + CRLF
			cAux += Replicate( ' ', 128 ) + CRLF
			cAux += Replicate( '-', 128 ) + CRLF
			cAux += CRLF
			cAux += ' Dados Ambiente'        + CRLF
			cAux += ' --------------------'  + CRLF
			cAux += ' Empresa / Filial...: ' + cEmpAnt + '/' + cFilAnt  + CRLF
			cAux += ' Nome Empresa.......: ' + Capital( AllTrim( GetAdvFVal( 'SM0', 'M0_NOMECOM', cEmpAnt + cFilAnt, 1, '' ) ) ) + CRLF
			cAux += ' Nome Filial........: ' + Capital( AllTrim( GetAdvFVal( 'SM0', 'M0_FILIAL' , cEmpAnt + cFilAnt, 1, '' ) ) ) + CRLF
			cAux += ' DataBase...........: ' + DtoC( dDataBase )  + CRLF
			cAux += ' Data / Hora........: ' + DtoC( Date() ) + ' / ' + Time()  + CRLF
			cAux += ' Environment........: ' + GetEnvServer()  + CRLF
			cAux += ' StartPath..........: ' + GetSrvProfString( 'StartPath', '' )  + CRLF
			cAux += ' RootPath...........: ' + GetSrvProfString( 'RootPath', '' )  + CRLF
			cAux += ' Versao.............: ' + GetVersao(.T.)  + CRLF
			cAux += ' Usuario Microsiga..: ' + __cUserId + ' ' +  cUserName + CRLF
			cAux += ' Computer Name......: ' + GetComputerName()  + CRLF

			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				cAux += ' '  + CRLF
				cAux += ' Dados Thread' + CRLF
				cAux += ' --------------------'  + CRLF
				cAux += ' Usuario da Rede....: ' + aInfo[nPos][1] + CRLF
				cAux += ' Estacao............: ' + aInfo[nPos][2] + CRLF
				cAux += ' Programa Inicial...: ' + aInfo[nPos][5] + CRLF
				cAux += ' Environment........: ' + aInfo[nPos][6] + CRLF
				cAux += ' Conexao............: ' + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), '' ), Chr( 10 ), '' ) )  + CRLF
			EndIf
			cAux += Replicate( '-', 128 ) + CRLF
			cAux += CRLF

			cTexto := cAux + cTexto

			cFileLog := MemoWrite( CriaTrab( , .F. ) + '.log', cTexto )

			Define Font oFont Name 'Mono AS' Size 5, 12

			Define MsDialog oDlg Title STR0062 From 3, 0 to 340, 417 Pixel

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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ UPDAtuSX2  º Autor ³ Microsiga          º Data ³  19/04/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX2 - Arquivos      	³±±
±±º          ³                                                            	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDAtuSX2 - Gerado por EXPORDIC / Upd. V.4.01 EFS           	³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UPDAtuSX2( cTexto )
Local aEstrut   := {}
Local aSX2      := {}
Local cAlias    := ''
Local cEmpr     := ''
Local cPath     := ''
Local nI        := 0
Local nJ        := 0

cTexto  += STR0063 + CRLF + CRLF

aEstrut := { 'X2_CHAVE', 'X2_PATH', 'X2_ARQUIVO', 'X2_NOME', 'X2_NOMESPA', 'X2_NOMEENG', 'X2_DELET', ;
             'X2_MODO' , 'X2_MODOUN','X2_MODOEMP','X2_TTS' , 'X2_ROTINA' , 'X2_PYME', 'X2_UNICO'  , 'X2_MODULO' }

dbSelectArea( 'SX2' )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela SDS
//
aAdd( aSX2, { ;
	'SDS'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'SDS'+cEmpr																, ; //X2_ARQUIVO
	'Cabeçalho importação XML NF-e'											, ; //X2_NOME
	'Encabezado importacion XML NF-e'										, ; //X2_NOMESPA
	'Header import XML NF-e'												, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	'E'																		, ; //X2_MODOUN
	'E'																		, ; //X2_MODOEM
	'N'																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'DS_FILIAL+DS_CHAVENF'													, ; //X2_UNICO
	0																		} ) //X2_MODULO
//
// Tabela SDT
//    

aAdd( aSX2, { ;
	'SDT'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'SDT'+cEmpr																, ; //X2_ARQUIVO
	'Itens importação XML NF-e'												, ; //X2_NOME
	'Itenes de importacion XML NF-e'										, ; //X2_NOMESPA
	'Items import XML NF-e'													, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	'E'																		, ; //X2_MODOUN
	'E'																		, ; //X2_MODOEM
	'N'																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'DT_FILIAL+DT_DOC+DT_SERIE+DT_FORNEC+DT_LOJA+DT_ITEM'					, ; //X2_UNICO
	0																		} ) //X2_MODULO																	} ) //X2_MODULO

//
// Tabela SGU
//    
aAdd( aSX2, { ;
	'SGU'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'SGU'+cEmpr																, ; //X2_ARQUIVO
	'Preferencias de importacao'											, ; //X2_NOME
	'Preferencias de importacion'											, ; //X2_NOMESPA
	'Import preferences'													, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	'C'																		, ; //X2_MODOUN
	'C'																		, ; //X2_MODOEM
	'N'																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'GU_FILIAL+GU_CNPJ+GU_TIPONF+GU_FORCLI+GU_LOJAFC+GU_CNPJFC'				, ; //X2_UNICO
	0																		} ) //X2_MODULO

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( 'SX2' )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	oProcess:IncRegua2( STR0023) //'Atualizando Arquivos (SX2)...'

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + '/'
			cTexto += STR0024 + aSX2[nI][1] + CRLF //'Foi incluída a tabela '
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
	
		#IFDEF TOP
		If  !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), ' ', '' ) == StrTran( Upper( AllTrim( aSX2[nI][12]  ) ), ' ', '' ) )
			If MSFILE( RetSqlName( aSX2[nI][1] ),RetSqlName( aSX2[nI][1] ) + '_UNQ'  )
				TcInternal( 60, RetSqlName( aSX2[nI][1] ) + '|' + RetSqlName( aSX2[nI][1] ) + '_UNQ' )
				cTexto += STR0025 + aSX2[nI][1] + CRLF //'Foi alterada chave unica da tabela '
			Else
				cTexto += STR0026 + aSX2[nI][1] + CRLF //'Foi criada   chave unica da tabela '
			EndIf
		EndIf
		#ELSE
			If MSFILE( aSX2[nI][1] + cEmpr ,aSX2[nI][1] + cEmpr + '_UNQ'  )
				cTexto += STR0025 + aSX2[nI][1] + CRLF //'Foi alterada chave unica da tabela '
			Else
				cTexto += STR0026 + aSX2[nI][1] + CRLF //'Foi criada   chave unica da tabela '
			EndIf
		#ENDIF
	EndIf
	 	 
Next nI

cTexto += CRLF + STR0027 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da Atualizacao do SX2'

Return aClone( aSX2 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³  UPDAtuSX3 º Autor ³ Microsiga          º Data ³  19/04/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX3 - Campos        	³±±
±±º          ³                                                           	º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDAtuSX3 - Gerado por EXPORDIC / Upd. V.4.01 EFS          	³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UPDAtuSX3( cTexto )
Local aEstrut   := {}
Local aSX3      := {}
Local aHlpPor	:= {}
Local cAlias    := ''
Local cAliasAtu := ''
Local cMsg      := ''
Local cSeqAtu   := ''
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
Local cIniBrw	  := ''

cTexto  += STR0028 + CRLF + CRLF //'Inicio da Atualizacao do SX3'

aEstrut := { 'X3_ARQUIVO', 'X3_ORDEM'  , 'X3_CAMPO'  , 'X3_TIPO'   , 'X3_TAMANHO', 'X3_DECIMAL', ;
             'X3_TITULO' , 'X3_TITSPA' , 'X3_TITENG' , 'X3_DESCRIC', 'X3_DESCSPA', 'X3_DESCENG', ;
             'X3_PICTURE', 'X3_VALID'  , 'X3_USADO'  , 'X3_RELACAO', 'X3_F3'     , 'X3_NIVEL'  , ;
             'X3_RESERV' , 'X3_CHECK'  , 'X3_TRIGGER', 'X3_PROPRI' , 'X3_BROWSE' , 'X3_VISUAL' , ;
             'X3_CONTEXT', 'X3_OBRIGAT', 'X3_VLDUSER', 'X3_CBOX'   , 'X3_CBOXSPA', 'X3_CBOXENG', ;
             'X3_PICTVAR', 'X3_WHEN'   , 'X3_INIBRW' , 'X3_GRPSXG' , 'X3_FOLDER' , 'X3_PYME'   }

//
// Tabela SDS
//
aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DS_FILIAL'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWSizeFilial()															, ; //X3_TAMANHO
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
	'S'																		} ) //X3_PYME
	
	PutHelp("PDS_FILIAL",;
		{"Filial do Sistema."},;
		{"Sucursal del sistema."},;
		{"System Branch."},;
		.T.) 

aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DS_TIPO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo da Nota'															, ; //X3_TITULO
	'Tipo Factura'															, ; //X3_TITSPA
	'Invoice Type'															, ; //X3_TITENG
	'Tipo da Nota'															, ; //X3_DESCRIC
	'Tipo Factura'															, ; //X3_DESCSPA
	'Invoice Type'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("NODBCT")'													, ; //X3_VALID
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
	'S'																		, ; //X3_OBRIGAT
	'', 																	; //X3_VLDUSER
	'N=Normal;O=Bonificação;D=Devolução;B=Beneficiamento;C=Compl. Preço;T=Transporte', ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME
	
	PutSX1Help("PDS_TIPO",;
		{"Tipo da nota."},;
		{"Tipo de factura."},;
		{"Type of Invoice."},;
		.T.)  
		
aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DS_DOC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("D1_DOC")[1]														, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Numero'																, ; //X3_TITULO
	'Num. de Doc.'															, ; //X3_TITSPA
	'Invoice'																, ; //X3_TITENG
	'Numero do documento'													, ; //X3_DESCRIC
	'Numero de documento'													, ; //X3_DESCSPA
	'Invoice Number'														, ; //X3_DESCENG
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
	'018'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME
	
	PutSX1Help("PDS_DOC",;
		{"Número do documento."},;
		{"Numero del documento."},;
		{"Document number."},;
		.T.)
		
aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DS_SERIE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("D1_SERIE")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Serie'																	, ; //X3_TITULO
	'Serie'																	, ; //X3_TITSPA
	'Series'																, ; //X3_TITENG
	'Serie do Documento'													, ; //X3_DESCRIC
	'Serie del Documento'													, ; //X3_DESCSPA
	'Document Series'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(130) + Chr(192)														, ; //X3_RESERV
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
	
	PutSX1Help("PDS_SERIE",;
		{"Série do documento."},;
		{"Serie del documento."},;
		{"Document Series."},;
		.T.)
		
aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DS_FORNEC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A2_COD")[2]														, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Forn/Cliente'															, ; //X3_TITULO
	'Prov/Cliente'															, ; //X3_TITSPA
	'Sup/Cust'																, ; //X3_TITENG
	'Código do Forn/Cliente'												, ; //X3_DESCRIC
	'Codigo de Prov/Cliente'												, ; //X3_DESCSPA
	'Supplier/Customer Code'												, ; //X3_DESCENG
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
	'001'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

	PutSX1Help("PDS_FORNEC",;
		{"Código identificador do fornecedor"," ou cliente."},;
		{"Código de identificación del proveedor", " o cliente."},;
		{"SIdentification code of supplier"," or client."},;
		.T.)

aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DS_LOJA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A2_LOJA")[2]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Loja'																	, ; //X3_TITULO
	'Tienda'																, ; //X3_TITSPA
	'Unit'																	, ; //X3_TITENG
	'Loja do Forn/Cliente'													, ; //X3_DESCRIC
	'Tienda de Prov/Cliente'												, ; //X3_DESCSPA
	'Supplier/Customer Store'												, ; //X3_DESCENG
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
	'002'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME
	
	PutSX1Help("PDS_LOJA",;
		{"Loja do Fornecedor/Cliente."},;
		{"Tienda del Proveedor/Cliente."},;
		{"Customer/Supplier Unit."},;
		.T.)
		
aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DS_NOMEFOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A2_NOME")[1] 													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome'																	, ; //X3_TITULO
	'Nombre'																, ; //X3_TITSPA
	'Name'																	, ; //X3_TITENG
	'Nome Fornecedor/Cliente'												, ; //X3_DESCRIC
	'Nome Proveedor/Cliente'												, ; //X3_DESCSPA
	'Nome Customer/Supplier' 												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'If(FindFunction("NOMEFORIni"),NOMEFORIni(),A140IBusFC(SDS->DS_TIPO))'	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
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
	'NOMEFORIni()'															, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME	
	
	PutSX1Help("PDS_NOMEFOR",;
		{"Nome do fornecedor/cliente."},;
		{"Nombre del proveedor/cliente."},;
		{"Supplier/Customer name."},;
		.T.)
		
aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DS_CNPJ'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'CNPJ For/Cli'															, ; //X3_TITULO
	'CNPJ Pro/Cli'															, ; //X3_TITSPA
	'CNPJ Cus/Sup'															, ; //X3_TITENG
	'CNPJ Fornecedor/Cliente'												, ; //X3_DESCRIC
	'CNPJ Proveedor/Cliente'												, ; //X3_DESCSPA
	'CNPJ Customer/Supplier'												, ; //X3_DESCENG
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
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	'A140IPict()'															, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

	PutSX1Help("PDS_CNPJ",;
		{"CNPJ do Fornecedor/Cliente."},;
		{"CNPJ del Proveedor/Cliente."},;
		{"Supplier/Customer CNPJ (Legal Entity Registration Number)."},;
		.T.)				
		
aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DS_ESPECI'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Espec.Docum.'															, ; //X3_TITULO
	'Especie Doc.'															, ; //X3_TITSPA
	'Document Ty.'															, ; //X3_TITENG
	'Espécie do Documento'													, ; //X3_DESCRIC
	'Especie del Documento'													, ; //X3_DESCSPA
	'Type of Document'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'42'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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

	PutSX1Help("PDS_ESPECI",;
		{"Especie do Documento."},;
		{"Especie del Documento."},;
		{"Document Series."},;
		.T.)  
		
aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DS_EMISSA'																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'DT Emissao'															, ; //X3_TITULO
	'Fch Emision'															, ; //X3_TITSPA
	'Issue Date'															, ; //X3_TITENG
	'Data de Emissao da NF'													, ; //X3_DESCRIC
	'Fecha de Emision Factura'												, ; //X3_DESCSPA
	'Invoice Issue Date'													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'ddatabase'																, ; //X3_RELACAO
	''																		, ; //X3_F3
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

	PutSX1Help("PDS_EMISSA",;
		{"Data de Emissão da NF."},;
		{"Fecha de Emision de la Factura."},;
		{"Invoice Issue Date."},;
		.T.)  
		
aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'DS_FORMUL'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Form. Prop.'															, ; //X3_TITULO
	'Form. Propio'															, ; //X3_TITSPA
	'Proper Form'															, ; //X3_TITENG
	'Formulario Proprio'													, ; //X3_DESCRIC
	'Planilla Propia'														, ; //X3_DESCSPA
	'Proper Form'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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

	PutSX1Help("PDS_FORMUL",;
		{"Fomulário próprio."},;
		{"Fomulario propio."},;
		{"Own Form."},;
		.T.)
		
aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'DS_EST'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Estado'																, ; //X3_TITULO
	'Estado'																, ; //X3_TITSPA
	'State'																	, ; //X3_TITENG
	'Estado de emissao da NF'												, ; //X3_DESCRIC
	'Estado Emisor Factura'													, ; //X3_DESCSPA
	'State of Invoice Issue'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(146) + Chr(192)														, ; //X3_RESERV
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
	'010'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

	PutSX1Help("PDS_EST",;
		{"Estado de emissao da NF."},;
		{"Estado de emision de la Factura."},;
		{"Invoice Issue State."},;
		.T.)	
				
aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'DS_STATUS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Status'																, ; //X3_TITULO
	'Status'																, ; //X3_TITSPA
	'Status'																, ; //X3_TITENG
	'Status do Registro'													, ; //X3_DESCRIC
	'Status do Registro'													, ; //X3_DESCSPA
	'Status do Registro'													, ; //X3_DESCENG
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

	PutSX1Help("PDS_STATUS",;
		{"Status do registro."},;
		{"Estatus del registro."},;
		{"Registration status."},;
		.T.)
		
aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'DS_ARQUIVO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	80																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Arquivo'																, ; //X3_TITULO
	'Arquivo'																, ; //X3_TITSPA
	'File'																	, ; //X3_TITENG
	'Nome do Arquivo XML'													, ; //X3_DESCRIC
	'Nome do Arquivo XML'													, ; //X3_DESCSPA
	'Nome do Arquivo XML'													, ; //X3_DESCENG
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
	
	PutSX1Help("PDS_ARQUIVO",;
		{"Nome do Arquivo XML."},;
		{"Nombre del Archivo XML."},;
		{"Name of XML File."},;
		.T.)

aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'DS_USERIMP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	25																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Usuario'																, ; //X3_TITULO
	'Usuario'																, ; //X3_TITSPA
	'User'																	, ; //X3_TITENG
	'Usuario na importacao'													, ; //X3_DESCRIC
	'Usuario na importacao'													, ; //X3_DESCSPA
	'Usuario na importacao'													, ; //X3_DESCENG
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
	
	PutSX1Help("PDS_USERIMP",;
		{"Usuário responsável pela importação da ","Nota Fiscal Eletrônica"},;
		{"Usuario responsable de la importacion ","del archivo."},;
		{"User responsible for file import."},;
		.T.)

aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'DS_DATAIMP'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Import.'															, ; //X3_TITULO
	'Data Import.'															, ; //X3_TITSPA
	'Data Import.'															, ; //X3_TITENG
	'Data importacao do XML'												, ; //X3_DESCRIC
	'Data importacao do XML'												, ; //X3_DESCSPA
	'Data importacao do XML'												, ; //X3_DESCENG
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
	
	PutSX1Help("PDS_DATAIMP",;
		{"Data importacao do XML."},;
		{"Fecha importacion del XML."},;
		{"XML import date."},;
		.T.)
		
aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'DS_HORAIMP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hora Import.'															, ; //X3_TITULO
	'Hora Import.'															, ; //X3_TITSPA
	'Hour Import.'															, ; //X3_TITENG
	'Hora importacao XML'													, ; //X3_DESCRIC
	'Hora importacao XML'													, ; //X3_DESCSPA
	'Hora importacao XML'													, ; //X3_DESCENG
	'99:99'																	, ; //X3_PICTURE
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

	PutSX1Help("PDS_HORAIMP",;
		{"Hora importação do XML."},;
		{"Hora importacion del XML."},;
		{"XML import time."},;
		.T.)
		
aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'DS_USERPRE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	25																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Usuario'																, ; //X3_TITULO
	'User'																	, ; //X3_TITSPA
	'User'																	, ; //X3_TITENG
	'Usuário res. Ger. Pre-NF'												, ; //X3_DESCRIC
	'Usuário res. Ger. Pre-NF'												, ; //X3_DESCSPA
	'Usuário res. Ger. pré-NF'												, ; //X3_DESCENG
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
	
	PutSX1Help("PDS_USERPRE",;
		{"Usuário responsável pela geração da ","pré-nota."},;
		{"Usuario  genero factura previa."},;
		{"User has generated pre-invoice."},;
		.T.)
		
aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'DS_DATAPRE'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Data Pre NF'															, ; //X3_TITULO
	'Data Pre NF'															, ; //X3_TITSPA
	'Data Pre NF'															, ; //X3_TITENG
	'Data de geracao de Pre-NF'												, ; //X3_DESCRIC
	'Data de geracao de Pre-NF'												, ; //X3_DESCSPA
	'Data de geracao de Pre-NF'												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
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
	
	PutSX1Help("PDS_DATAPRE",;
		{"Data de geração da Pré-Nota de Entrada"},;
		{"Fecha de generacion de Factura Previa."},;
		{"Pre-invoice generation date."},;
		.T.)

aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'DS_HORAPRE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hora Pre NF'															, ; //X3_TITULO
	'Hora Pre NF'															, ; //X3_TITSPA
	'Hora Pre NF'															, ; //X3_TITENG
	'Hora de geração da Pre-NF'												, ; //X3_DESCRIC
	'Hora de geração da Pre-NF'												, ; //X3_DESCSPA
	'Hora de geração da Pre-NF'												, ; //X3_DESCENG
	'99:99'																	, ; //X3_PICTURE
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
	
	PutSX1Help("PDS_HORAPRE",;
		{"Hora de geração da Pré-Nota de Entrada"},;
		{"Hora generacion Factura Previa."},;
		{"Pre-invoice generation time."},;
		.T.)
		
aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'DS_CHAVENF'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	44																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Chave Acess.'															, ; //X3_TITULO
	'Chave Acess.'															, ; //X3_TITSPA
	'Chave Acess.'															, ; //X3_TITENG
	'Chave de Acesso da NF'													, ; //X3_DESCRIC
	'Chave de Acesso da NF'													, ; //X3_DESCSPA
	'Chave de Acesso da NF'													, ; //X3_DESCENG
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
	
	PutSX1Help("PDS_CHAVENF",;
		{"Chave de acesso da Nota Fiscal ","Eletrônica"},;
		{"Clave de Acceso de la Factura."},;
		{"Invoice Access Key."},;
		.T.)

aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'22'																	, ; //X3_ORDEM
	'DS_VERSAO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Versao da Nf'															, ; //X3_TITULO
	'Versao da Nf'															, ; //X3_TITSPA
	'Versao da Nf'															, ; //X3_TITENG
	'Versao Layout da NFe'													, ; //X3_DESCRIC
	'Versao Layout da NFe'													, ; //X3_DESCSPA
	'Versao Layout da NFe'													, ; //X3_DESCENG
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

	PutSX1Help("PDS_VERSAO",;
		{"Versao Layout da NFe."},;
		{"Version Layout de la e-Fact."},;
		{"layout Version of the NFe."},;
		.T.)

aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'DS_FRETE'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vlr.Frete'																, ; //X3_TITULO
	'Valor Flete'															, ; //X3_TITSPA
	'Freight Val.'															, ; //X3_TITENG
	'Valor do frete'														, ; //X3_DESCRIC
	'Valor del Flete'														, ; //X3_DESCSPA
	'Freight Value'															, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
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
	
	PutSX1Help("PDS_FRETE",;	    
		{"Valor  do frete da nota fiscal"," do fornecedor."},;
		{"Valor del flete de la factura"," del proveedor."},;
		{"Freight Value of the ","supplier's invoice."},;
		.T.)
		
aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'24'																	, ; //X3_ORDEM
	'DS_SEGURO'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vlr.Seguro'															, ; //X3_TITULO
	'Seguro'																, ; //X3_TITSPA
	'Insurance'																, ; //X3_TITENG
	'Valor do Seguro'														, ; //X3_DESCRIC
	'Valor del Seguro'														, ; //X3_DESCSPA
	'Insurance Value'														, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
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
	
	PutSX1Help("PDS_SEGURO",;	    
		{"Valor do seguro do ","documento de entrada."},;
		{"Valor del seguro del ","documento de entrada."},;
		{"Inflow document ","security value."},;
		.T.)

aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'25'																	, ; //X3_ORDEM
	'DS_DESPESA'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vlr.Despesas'															, ; //X3_TITULO
	'Valor Gastos'															, ; //X3_TITSPA
	'Expen.Am.'																, ; //X3_TITENG
	'Valor das despesas'													, ; //X3_DESCRIC
	'Valor de los Gastos'													, ; //X3_DESCSPA
	'Expense Amount'														, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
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
	
	PutSX1Help("PDS_DESPESA",;	    
		{"Valor das despesas adicionais ","da  nota fiscal do fornecedor."},;		  
		{"Valor de los gastos adicionales ","de la factura del proveedor."},;
		{"Value of additional expenses ","of supplierinvoice  "},;
		.T.)

aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'26'																	, ; //X3_ORDEM
	'DS_DESCONT'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Descontos'																, ; //X3_TITULO
	'Descuentos'															, ; //X3_TITSPA
	'Discounts'																, ; //X3_TITENG
	'Descontos da nota fiscal'												, ; //X3_DESCRIC
	'Descuentos de la Factura'												, ; //X3_DESCSPA
	'Invoice Discounts'														, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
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
	
	PutSX1Help("PDS_DESCONT",;	    
		{"Descontos da nota fiscal."},;		  
		{"Descuento de la factura."},;
		{"Invoice discounts."},;
		.T.)


aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'27'																	, ; //X3_ORDEM
	'DS_TRANSP'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Transp.'																, ; //X3_TITULO
	'Transp.'																, ; //X3_TITSPA
	'Carrier'																, ; //X3_TITENG
	'Codigo da Transportadora'												, ; //X3_DESCRIC
	'Cod. de la Transportadora'												, ; //X3_DESCSPA
	'Carrier Code'															, ; //X3_DESCENG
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
	
	PutSX1Help("PDS_TRANSP",;
		{"Código de identificação ","da transportadora."},;
		{"Código de identificación ","de la transportadora."},;
		{"Carrier identification code."},;
		.T.)   

aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'28'																	, ; //X3_ORDEM
	'DS_PLACA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Placa'																	, ; //X3_TITULO
	'Matricula'																, ; //X3_TITSPA
	'LicensePlate'															, ; //X3_TITENG
	'Placa Veiculo'															, ; //X3_DESCRIC
	'Matricula del Vehiculo'												, ; //X3_DESCSPA
	'Vehicle License Plate'													, ; //X3_DESCENG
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
	
	PutSX1Help("PDS_PLACA",;
		{"Placa do Veículo."},;
		{"Matricula del Vehiculo."},;
		{"Vehicle's license plate."},;
		.T.)   

aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'29'																	, ; //X3_ORDEM
	'DS_PLIQUI'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	11																		, ; //X3_TAMANHO
	4																		, ; //X3_DECIMAL
	'Peso Liquido'															, ; //X3_TITULO
	'Peso Neto'																, ; //X3_TITSPA
	'Net Weight'															, ; //X3_TITENG
	'Peso Liquido da N.F.'													, ; //X3_DESCRIC
	'Peso Neto de la Fact.'													, ; //X3_DESCSPA
	'NF Net Weight'															, ; //X3_DESCENG
	'@E 999,999.9999'														, ; //X3_PICTURE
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
	
	PutSX1Help("PDS_PLIQUI",;	    
		{"Peso líquido da mercadoria ","impresso na nota fiscal."},;
		{"Peso neto de la mercadería ","impreso en la factura."},;
		{"Net weight of goods ","printed in the invoice."},;
		.T.)				

aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'30'																	, ; //X3_ORDEM
	'DS_PBRUTO'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	11																		, ; //X3_TAMANHO
	4																		, ; //X3_DECIMAL
	'Peso Bruto'															, ; //X3_TITULO
	'Peso Bruto'															, ; //X3_TITSPA
	'Gross Weight'															, ; //X3_TITENG
	'Peso Bruto da N.F.'													, ; //X3_DESCRIC
	'Peso Bruto Factura'													, ; //X3_DESCSPA
	'Inv. Gross Weight'														, ; //X3_DESCENG
	'@E 999,999.9999'														, ; //X3_PICTURE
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
	
	PutSX1Help("PDS_PBRUTO",;	    
		{"Peso bruto da mercadoria"," impresso na nota fiscal."},;
		{"Peso bruto de la mercadería"," impreso en la factura."},;
		{"Goods gross weight ","printed in the invoice"},;
		.T.)

aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'31'																	, ; //X3_ORDEM
	'DS_ESPECI1'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Especie 1'																, ; //X3_TITULO
	'Especie 1'																, ; //X3_TITSPA
	'Species 1'																, ; //X3_TITENG
	'Especie 1'																, ; //X3_DESCRIC
	'Especie 1'																, ; //X3_DESCSPA
	'Species 1'																, ; //X3_DESCENG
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
	
	PutSX1Help("PDS_ESPECI1",;	    
		{"Espécie ou volume de embalagem 1."," Ex.: caixas."},;
		{"Especie o volumen de embalaje 1."," Ej.: cajas."},;
		{"Type or volume of package 1.","Ex.: boxes. "},;
		.T.)		

aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'32'																	, ; //X3_ORDEM
	'DS_ESPECI2'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Especie 2'																, ; //X3_TITULO
	'Especie 2'																, ; //X3_TITSPA
	'Species 2'																, ; //X3_TITENG
	'Especie 2'																, ; //X3_DESCRIC
	'Especie 2'																, ; //X3_DESCSPA
	'Species 2'																, ; //X3_DESCENG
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
	
	PutSX1Help("PDS_ESPECI2",;	    
		{"Espécie ou volume de embalagem 2."," Ex.: caixas."},;
		{"Especie o volumen de embalaje 2."," Ej.: cajas."},;
		{"Type or volume of package 2.","Ex.: boxes. "},;
		.T.)
		
aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'33'																	, ; //X3_ORDEM
	'DS_ESPECI3'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Especie 3'																, ; //X3_TITULO
	'Especie 3'																, ; //X3_TITSPA
	'Species 3'																, ; //X3_TITENG
	'Especie 3'																, ; //X3_DESCRIC
	'Especie 3'																, ; //X3_DESCSPA
	'Species 3'																, ; //X3_DESCENG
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
	
	PutSX1Help("PDS_ESPECI3",;	    
		{"Espécie ou volume de embalagem 3."," Ex.: caixas."},;
		{"Especie o volumen de embalaje 3."," Ej.: cajas."},;
		{"Type or volume of package 3.","Ex.: boxes. "},;
		.T.)
		
aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'34'																	, ; //X3_ORDEM
	'DS_ESPECI4'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Especie 4'																, ; //X3_TITULO
	'Especie 4'																, ; //X3_TITSPA
	'Species 4'																, ; //X3_TITENG
	'Especie 4'																, ; //X3_DESCRIC
	'Especie 4'																, ; //X3_DESCSPA
	'Species 4'																, ; //X3_DESCENG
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
	
	PutSX1Help("PDS_ESPECI4",;	    
		{"Espécie ou volume de embalagem 4."," Ex.: caixas."},;
		{"Especie o volumen de embalaje 4."," Ej.: cajas."},;
		{"Type or volume of package 4.","Ex.: boxes. "},;
		.T.)
			
aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'35'																	, ; //X3_ORDEM
	'DS_VOLUME1'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Volume 1'																, ; //X3_TITULO
	'Volumen 1'																, ; //X3_TITSPA
	'Volume 1'																, ; //X3_TITENG
	'Volume 1'																, ; //X3_DESCRIC
	'Volumen 1'																, ; //X3_DESCSPA
	'Volume 1'																, ; //X3_DESCENG
	'@E 999999'																, ; //X3_PICTURE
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
	
	PutSX1Help("PDS_VOLUME1",;	    
		{"Quantidade de volume na espécie 1."},;
		{"Cantidad de volumen en la especie 1."},;
		{"Volume amount in type 1."},;
		.T.)  

aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'36'																	, ; //X3_ORDEM
	'DS_VOLUME2'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Volume 2'																, ; //X3_TITULO
	'Volumen 2'																, ; //X3_TITSPA
	'Volume 2'																, ; //X3_TITENG
	'Volume 2'																, ; //X3_DESCRIC
	'Volumen 2'																, ; //X3_DESCSPA
	'Volume 2'																, ; //X3_DESCENG
	'@E 999999'																, ; //X3_PICTURE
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
	
	PutSX1Help("PDS_VOLUME2",;	    
		{"Quantidade de volume na espécie 2."},;
		{"Cantidad de volumen en la especie 2."},;
		{"Volume amount in type 2."},;
		.T.)

aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'37'																	, ; //X3_ORDEM
	'DS_VOLUME3'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Volume 3'																, ; //X3_TITULO
	'Volumen 3'																, ; //X3_TITSPA
	'Volume 3'																, ; //X3_TITENG
	'Volume 3'																, ; //X3_DESCRIC
	'Volumen 3'																, ; //X3_DESCSPA
	'Volume 3'																, ; //X3_DESCENG
	'@E 999999'																, ; //X3_PICTURE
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
	
	PutSX1Help("PDS_VOLUME3",;	    
		{"Quantidade de volume na espécie 3."},;
		{"Cantidad de volumen en la especie 3."},;
		{"Volume amount in type 3."},;
		.T.)

aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'38'																	, ; //X3_ORDEM
	'DS_VOLUME4'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Volume 4'																, ; //X3_TITULO
	'Volumen 4'																, ; //X3_TITSPA
	'Volume 4'																, ; //X3_TITENG
	'Volume 4'																, ; //X3_DESCRIC
	'Volumen 4'																, ; //X3_DESCSPA
	'Volume 4'																, ; //X3_DESCENG
	'@E 999999'																, ; //X3_PICTURE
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
	
	PutSX1Help("PDS_VOLUME4",;	    
		{"Quantidade de volume na espécie 4."},;
		{"Cantidad de volumen en la especie 4."},;
		{"Volume amount in type 4."},;
		.T.)
												
aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'39'																	, ; //X3_ORDEM
	'DS_TPFRETE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo de fret'															, ; //X3_TITULO
	'Tipo Flete'															, ; //X3_TITSPA
	'Tp.Freight'															, ; //X3_TITENG
	'Indica tipo de frete'													, ; //X3_DESCRIC
	'Indica el tipo de flete'												, ; //X3_DESCSPA
	'Ind.Type of Freight'													, ; //X3_DESCENG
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
	
	PutSX1Help("PDS_TPFRETE",;	    
		{"Indica tipo de frete."},;
		{"Indica tipo de flete."},;
		{"Indicates freight type."},;
		.T.)		

aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'40'																	, ; //X3_ORDEM
	'DS_VALMERC'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vlr. Mercad.'															, ; //X3_TITULO
	'Vlr. Mercad.'															, ; //X3_TITSPA
	'Goods Value '															, ; //X3_TITENG
	'Valor da Mercadoria'													, ; //X3_DESCRIC
	'Valor de la Mercaderia'												, ; //X3_DESCSPA
	'Goods Value'															, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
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
	
	PutSX1Help("PDS_VALMERC",;	    
		{"Valor da mercadoria da nota fiscal."},;
		{"Valor de la mercadería de la factura."},;
		{"Invoice value of goods."},;
		.T.)

aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'41'																	, ; //X3_ORDEM
	'DS_DOCLOG'																, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	80																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Log'																	, ; //X3_TITULO
	'Log'																	, ; //X3_TITSPA
	'Log'																	, ; //X3_TITENG
	'Log. da Ocorrencia'													, ; //X3_DESCRIC
	'Log. de la Ocurrencia'													, ; //X3_DESCSPA
	'Occurrence Log'														, ; //X3_DESCENG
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
	
	PutSX1Help("PDS_DOCLOG",;	    
		{"Detalhes da ocorrência para geração"," da Pré-Nota ou Doc. Entrada."},;
		{"Detalles de la ocurrencia para generación"," de Pré-Nota ou Doc. Entrada."},;
		{"Event details for generation"," of pre-note or document input."},;          
		.T.)
		
aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'42'																	, ; //X3_ORDEM
	'DS_OK'																	, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Ok'																	, ; //X3_TITULO
	'Ok'																	, ; //X3_TITSPA
	'Ok'																	, ; //X3_TITENG
	'Ok'																	, ; //X3_DESCRIC
	'Ok'																	, ; //X3_DESCSPA
	'Ok'																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME
	
	PutSX1Help("PDS_OK",;	    
		{"Flag utilizada para marcar/desmarcar os ","documentos importados para geração de docto."},;
		{"Flag utilizada para marcar/desmarcar los ","documentos importados para generación de documento."},;
		{"Flag used to check/uncheck the documents ","imported into docto generation"},;
		.T.)

//DS_BASEICM		
aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'43'																	, ; //X3_ORDEM
	'DS_BASEICM'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Base p/ ICMS'														, ; //X3_TITULO
	'Base p/ ICMS'														, ; //X3_TITSPA
	'ICMS T.Base'															, ; //X3_TITENG
	'Base de calculo para ICMS'											, ; //X3_DESCRIC
	'Base de calculo para ICMS'											, ; //X3_DESCSPA
	'ICMS Tax Base'														, ; //X3_DESCENG
	'@E 999,999,999.99'													, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) 						, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME
	
	PutSX1Help("PDS_BASEICM",;	    
		{"Base de cálculo para o ICMS."},;
		{"Base de cálculo para el IVA-CMS."},;
		{"Calculation base for VAT."},;
		.T.)

//DS_VALICM		
aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'44'																	, ; //X3_ORDEM
	'DS_VALICM'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Valor ICMS'															, ; //X3_TITULO
	'Valor ICMS'															, ; //X3_TITSPA
	'ICMS Value'															, ; //X3_TITENG
	'Valor do ICMS'														, ; //X3_DESCRIC
	'Valor del ICMS'														, ; //X3_DESCSPA
	'ICMS Value'															, ; //X3_DESCENG
	'@E 999,999,999.99'													, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) 						, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME
	
	PutSX1Help("PDS_VALICM",;	    
		{"Valor do ICMS da nota fiscal."},;
		{"Valor del IVA-CMS de la factura."},;
		{"Invoice VAT value."},;
		.T.)		

//DS_CODNFE		
aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'45'																	, ; //X3_ORDEM
	'DS_CODNFE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Cd.Ver. NF-e'														, ; //X3_TITULO
	'Cd.Ver. F E'															, ; //X3_TITSPA
	'NF-e ChkCode'														, ; //X3_TITENG
	'Codigo verificacao NF-e'											, ; //X3_DESCRIC
	'Codigo verificacion Fac E'											, ; //X3_DESCSPA
	'NF-e check code'														, ; //X3_DESCENG
	'@!'																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(158) + Chr(128)													, ; //X3_RESERV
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME
	
	PutSX1Help("PDS_CODNFE",;	    
		{"Código de verificação da Nota Fiscal","Eletrônica. O código de verificação","indica a autenticidade da Nota Fiscal","eletrônica emitida pela prefeitura."},;
		{"Codigo de la verificacion de la factura","electronica. El codigo de verificacion","indica la autenticidad de la factura","electronica emitida por la alcandia."},;
		{"Checking code of Electronic Invoice.","It indicates the Invoice generated by","the Local Government is original."},;
		.T.)
		
//DS_NUMRPS		
aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'46'																	, ; //X3_ORDEM
	'DS_NUMRPS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Num. RPS'																, ; //X3_TITULO
	'Nº RPS '																, ; //X3_TITSPA
	'RPS number'															, ; //X3_TITENG
	'Numero do RPS'														, ; //X3_DESCRIC
	'Numero de RPS'														, ; //X3_DESCSPA
	'RPS number'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(158) + Chr(128)													, ; //X3_RESERV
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME
	
	PutSX1Help("PDS_NUMRPS",;	    
		{"Número do RPS emitido na entrada para a","Nota Fiscal Eletrônica. Este número será","utilizado para controle e impressão do","relatório de Crédito de IPTU."},;
		{"Numero del RPS emitido en la entrada","para esta Factura Electronica. Este","numero se utilizara solamente para","control e impresion del informe de","Credito de IPTU."},;
		{"Number of the RPS issued in the inflow","for this Electronic Invoice. This number","will only be used for control and","printing of the IPTU credit report."},;
		.T.)
		
//DS_HORNFE		
aAdd( aSX3, { ;
	'SDS'																	, ; //X3_ARQUIVO
	'47'																	, ; //X3_ORDEM
	'DS_HORNFE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Hora NF-e'															, ; //X3_TITULO
	'Hora eFact'															, ; //X3_TITSPA
	'NF-e Time'															, ; //X3_TITENG
	'Hora da emissao da NF-e'											, ; //X3_DESCRIC
	'Hora emision eFact'													, ; //X3_DESCSPA
	'NF-e Issue Time'														, ; //X3_DESCENG
	'@R 99:99:99 '														, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) 			, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(158) + Chr(128)													, ; //X3_RESERV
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
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME
	
	PutSX1Help("PDS_HORNFE",;	    
		{"Hora em que a Nota Fiscal Eletrônica foi","emitida pela prefeitura."},;
		{"Hora en que la alcaldia emitira la","factura electronica."},;
		{"Time when Electronic Invoice was generated","by Local Government."},;
		.T.)	
			
//
// Tabela SDT
//
aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'DT_FILIAL'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWSizeFilial()															, ; //X3_TAMANHO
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
	'S'																		} ) //X3_PYME
	
	PutSX1Help("PDT_FILIAL",;
		{"Filial do Sistema."},;
		{"Sucursal del sistema."},;
		{"System Branch."},;
		.T.)

aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'DT_ITEM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item NF'																, ; //X3_TITULO
	'Item Factura'															, ; //X3_TITSPA
	'NF Item'																, ; //X3_TITENG
	'Item da Nota Fiscal'													, ; //X3_DESCRIC
	'Item de la Factura'													, ; //X3_DESCSPA
	'Item of Invoice'														, ; //X3_DESCENG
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
	
	PutSX1Help("PDT_ITEM",;
		{"Item da Nota Fiscal."},;
		{"Item de la Factura."},;
		{"Tax Invoice Item."},;
		.T.)

aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'DT_COD'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("B1_COD")[1]														, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Produto'																, ; //X3_TITULO
	'Producto'																, ; //X3_TITSPA
	'Product'																, ; //X3_TITENG
	'Codigo do Produto'														, ; //X3_DESCRIC
	'Codigo del Producto'													, ; //X3_DESCSPA
	'Code of Product'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SB1'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(129) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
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
	'030'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

	PutSX1Help("PDT_COD",;
		{"Codigo do Produto."},;
		{"Codigo del Producto."},;
		{"Product Code."},;
		.T.)
		
aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'DT_DESC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("B1_DESC")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc. Prod.'															, ; //X3_TITULO
	'Desc. Prod.'															, ; //X3_TITSPA
	'Desc. Prod.'															, ; //X3_TITENG
	'Descricao do Produto'													, ; //X3_DESCRIC
	'Descricao do Produto'													, ; //X3_DESCSPA
	'Descricao do Produto'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'POSICIONE("SB1",1,(XFILIAL("SDT")+SDT->DT_COD),"B1_DESC")'				, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'V'																		, ; //X3_CONTEXT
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
	
	PutSX1Help("PDT_DESC",;
		{"Descrição do produto."},;
		{"Descripcion del producto."},;
		{"Product description."},;
		.T.)

aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'DT_PRODFOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A5_CODPRF")[1]														, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Prd. For/Cli'															, ; //X3_TITULO
	'Prd. For/Cli'															, ; //X3_TITSPA
	'Prd. For/Cli'															, ; //X3_TITENG
	'Cod. Prod. do Forn/Cli'												, ; //X3_DESCRIC
	'Cod. Prod. do Forn/Cli'												, ; //X3_DESCSPA
	'Cod. Prod. do Forn/Cli'												, ; //X3_DESCENG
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
	'S'																		} ) //X3_PYME
	
	PutSX1Help("PDT_PRODFOR",;
		{"Codigo do Produto do Fornecedor/Cliente."},;
		{"Codigo del Producto del Proveedor/Cliente."},;
		{"Supplier/Customer Product Code."},;
		.T.)

aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'DT_DESCFOR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("B1_DESC")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Desc For/Cli'															, ; //X3_TITULO
	'Desc For/Cli'															, ; //X3_TITSPA
	'Desc For/Cli'															, ; //X3_TITENG
	'Desc. Produto Forn/Cli'												, ; //X3_DESCRIC
	'Desc. Produto Forn/Cli'												, ; //X3_DESCSPA
	'Desc. Produto Forn/Cli'												, ; //X3_DESCENG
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
	'S'																		} ) //X3_PYME
	
	PutSX1Help("PDT_DESCFOR",;
		{"Descrição do Produto Fornecedor/Cliente."},;
		{"Codigo del Producto Proveedor/Cliente."},;
		{"Description of the Supplier/Custome Product."},;
		.T.)

aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'DT_FORNEC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A2_COD")[1]														, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Forn/Cliente'															, ; //X3_TITULO
	'Provee/Clien'															, ; //X3_TITSPA
	'Suppl/Custom'															, ; //X3_TITENG
	'Codigo do Forn/Cliente'												, ; //X3_DESCRIC
	'Codigo de Proveed/Cliente'												, ; //X3_DESCSPA
	'Supplier/Customer´s Code'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(144) + Chr(192)														, ; //X3_RESERV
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
	'001'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME

	PutSX1Help("PDT_FORNEC",;
		{"Codigo do Fornecedor/Cliente."},;
		{"Codigo del Proveedor/Cliente."},;
		{"Supplier/Client Code ."},;
		.T.)	

aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'DT_LOJA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("A2_LOJA")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Loja'																	, ; //X3_TITULO
	'Tienda'																, ; //X3_TITSPA
	'Unit'																	, ; //X3_TITENG
	'Loja do Forn/Cliente'													, ; //X3_DESCRIC
	'Tienda de Provee/Cliente'												, ; //X3_DESCSPA
	'Supplier/Customer Unit'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'002'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME
	
	PutSX1Help("PDT_LOJA",;
		{"Loja do Fornecedor/Cliente."},;
		{"Tienda del Proveedor/Cliente."},;
		{"Customer/Supplier Unit ."},;
		.T.)

aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'DT_DOC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("D1_DOC")[1]														, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Documento'																, ; //X3_TITULO
	'Documento'																, ; //X3_TITSPA
	'Document'																, ; //X3_TITENG
	'Numero do Documento/Nota'												, ; //X3_DESCRIC
	'Num. del Doc/Factura'													, ; //X3_DESCSPA
	'Document/Invoice Number'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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
	'018'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME
	
	PutSX1Help("PDT_DOC",;
		{"Numero do Documento/Nota."},;
		{"Numero do Documento/Factura."},;
		{"Tax Invoice/Document Number."},;
		.T.)

aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'DT_SERIE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("D1_SERIE")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Serie'																	, ; //X3_TITULO
	'Serie'																	, ; //X3_TITSPA
	'Series'																, ; //X3_TITENG
	'Serie da Nota Fiscal'													, ; //X3_DESCRIC
	'Serie de la Factura'													, ; //X3_DESCSPA
	'Invoice Series'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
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

	PutSX1Help("PDT_SERIE",;
		{"Serie da Nota Fiscal."},;
		{"Serie de la Factura."},;
		{"Invoice Series."},;
		.T.)
		
aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'DT_CNPJ'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'CNPJ For/Cli'															, ; //X3_TITULO
	'CNPJ For/Cli'															, ; //X3_TITSPA
	'CNPJ For/Cli'															, ; //X3_TITENG
	'CNPJ For/Cli'															, ; //X3_DESCRIC
	'CNPJ For/Cli'															, ; //X3_DESCSPA
	'CNPJ For/Cli'															, ; //X3_DESCENG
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
	
	PutSX1Help("PDT_CNPJ",;
		{"CNPJ do Fornecedor/Cliente."},;
		{"CNPJ del Proveedor/Cliente."},;
		{"Supplier/Customer CNPJ (Legal Entity Registration Number)."},;
		.T.)	

aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'DT_QUANT'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	11																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Quantidade'															, ; //X3_TITULO
	'Cantidad'																, ; //X3_TITSPA
	'Quantity'																, ; //X3_TITENG
	'Quantidade do Produto'													, ; //X3_DESCRIC
	'Cantidad del Producto'													, ; //X3_DESCSPA
	'Product Quantity'														, ; //X3_DESCENG
	'@E 99999999.99'														, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(158) + Chr(128)														, ; //X3_RESERV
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
	'S'																		} ) //X3_PYME
	
	PutSX1Help("PDT_QUANT",;
		{"Quantidade do Produto."},;
		{"Cantidad del Producto."},;
		{"Product Amount."},;
		.T.)

aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'DT_VUNIT'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vlr.Unitario'															, ; //X3_TITULO
	'Valor Unit.'															, ; //X3_TITSPA
	'Unit Value'															, ; //X3_TITENG
	'Valor Unitario'														, ; //X3_DESCRIC
	'Valor Unitario'														, ; //X3_DESCSPA
	'Unit Value'															, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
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
	
	PutSX1Help("PDT_VUNIT",;
		{"Valor unitário do item."},;
		{"Valor unitario del item."},;
		{"Item unit value."},;
		.T.)
		
aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'DT_TOTAL'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vlr.Total'																, ; //X3_TITULO
	'Valor Total'															, ; //X3_TITSPA
	'Grand Total'															, ; //X3_TITENG
	'Valor Total'															, ; //X3_DESCRIC
	'Valor Total'															, ; //X3_DESCSPA
	'Grand Total'															, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
	'Positivo()'															, ; //X3_VALID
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
	
	PutSX1Help("PDT_TOTAL",;
		{"Valor Total."},;
		{"Valor Total."},;
		{"Total Value."},;
		.T.)

aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'DT_PEDIDO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Num. Pedido'															, ; //X3_TITULO
	'Num. Pedido'															, ; //X3_TITSPA
	'Num. Pedido'															, ; //X3_TITENG
	'Numero do Pedido Compra'												, ; //X3_DESCRIC
	'Numero do Pedido Compra'												, ; //X3_DESCSPA
	'Numero do Pedido Compra'												, ; //X3_DESCENG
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
	
	PutSX1Help("PDT_PEDIDO",;
		{"Número do pedido de compra."},;
		{"Numero del pedido de compra."},;
		{"Number of the purchase order."},;
		.T.)
		
aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'DT_ITEMPC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Item PC'																, ; //X3_TITULO
	'Item PC'																, ; //X3_TITSPA
	'Item PC'																, ; //X3_TITENG
	'Item Pedido de Compra'													, ; //X3_DESCRIC
	'Item Pedido de Compra'													, ; //X3_DESCSPA
	'Item Pedido de Compra'	 												, ; //X3_DESCENG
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

	PutSX1Help("PDT_ITEMPC",;
		{"Item do pedido de compra."},;
		{"Item del pedido de compra."},;
		{"Number of the purchase order."},;
		.T.)

aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'DT_NFORI'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("D1_NFORI")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Docto. Orig.'															, ; //X3_TITULO
	'Fact. Orig.'															, ; //X3_TITSPA
	'Original Inv'															, ; //X3_TITENG
	'Documento Original'													, ; //X3_DESCRIC
	'Factura Original'														, ; //X3_DESCSPA
	'Original Document'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'NaoVazio().And. IIF(FindFunction("NFORIValid"),NFORIValid(),A140IValNF())',; //X3_VALID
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
	'018'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME
	
	PutSX1Help("PDT_NFORI",;
		{"Nota fiscal original quando ","entrada de devolução de vendas."},;
		{"Factura original ","en la devolución de ventas."},;
		{"Original invoice ","when input return sales."},;
		.T.)
		
aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'DT_SERIORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("D1_SERIORI")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Serie Orig.'															, ; //X3_TITULO
	'Serie Orig.'															, ; //X3_TITSPA
	'Series'																, ; //X3_TITENG
	'Serie do Doc. Original'												, ; //X3_DESCRIC
	'Serie del Documento'													, ; //X3_DESCSPA
	'Orig. Doc. Series'														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'IIF(FindFunction("NFORIValid"),NFORIValid(),A140IValNF())'				, ; //X3_VALID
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
	
	PutSX1Help("PDT_SERIORI",;
		{"Série da nota fiscal original quando ","entrada de uma devolução de vendas."},;
		{"Serie de la factura original ","en la entrada de una devolución de ventas."},;
		{"Series of original invoice ","when entering a return of sales."},;
		.T.)

aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'DT_ITEMORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	TamSX3("D1_ITEMORI")[1]													, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'It.Doc Orig.'															, ; //X3_TITULO
	'Item Doc Ori'															, ; //X3_TITSPA
	'Item'																	, ; //X3_TITENG
	'Item do Docto. de Origem'												, ; //X3_DESCRIC
	'Item Documento de Origem'												, ; //X3_DESCSPA
	'Item of Origin Document'   											, ; //X3_DESCENG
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
	
	PutSX1Help("PDT_ITEMORI",;
		{"Item da Nota Fiscal Original quando ","entrada de uma devolução de vendas."},;
		{"Ötem de la factura original en la ","entrada de una devolución de vendas."},;
		{"Item of original invoice ","when entering a return of sales."},;
		.T.)		


aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'DT_VALFRE'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vlr.Frete'																, ; //X3_TITULO
	'Valor Flete'															, ; //X3_TITSPA
	'Freight Val.'															, ; //X3_TITENG
	'Valor do frete'														, ; //X3_DESCRIC
	'Valor del Flete'														, ; //X3_DESCSPA
	'Freight Value'															, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(158) + Chr(128)														, ; //X3_RESERV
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
	'S'																		} ) //X3_PYME
	
	PutSX1Help("PDT_VALFRE",;	    
		{"Valor  do frete."},;
		{"Valor del flete."},;
		{"Freight Value."},;
		.T.)
		
aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'DT_SEGURO'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vlr.Seguro'															, ; //X3_TITULO
	'Seguro'																, ; //X3_TITSPA
	'Insurance'																, ; //X3_TITENG
	'Vlr.Seguro'															, ; //X3_DESCRIC
	'Valor del Seguro'														, ; //X3_DESCSPA
	'Insurance Value'														, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(158) + Chr(128)														, ; //X3_RESERV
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
	'S'																		} ) //X3_PYME	
	
	PutSX1Help("PDT_SEGURO",;	    
		{"Valor do seguro."},;
		{"Valor del seguro."},;
		{"Inflow document."},;
		.T.)

aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'22'																	, ; //X3_ORDEM
	'DT_DESPESA'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Vlr.Despesas'															, ; //X3_TITULO
	'Valor Gastos'															, ; //X3_TITSPA
	'Expen.Am.'																, ; //X3_TITENG
	'Valor das despesas'													, ; //X3_DESCRIC
	'Valor de los Gastos'													, ; //X3_DESCSPA
	'Expense Amount'														, ; //X3_DESCENG
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(158) + Chr(128)														, ; //X3_RESERV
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
	'S'																		} ) //X3_PYME
	
	PutSX1Help("PDT_DESPESA",;	    
		{"Valor das despesas."},;		  
		{"Valor de los gastos."},;
		{"Expenses Value."},;
		.T.)

aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'DT_VALDESC'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Desconto'																, ; //X3_TITULO
	'Descuento'																, ; //X3_TITSPA
	'Discount'														   		, ; //X3_TITENG
	'Valor do Desconto no Item'										   		, ; //X3_DESCRIC
	'Valor del Descuento Item'												, ; //X3_DESCSPA
	'Item Discount Value'													, ; //X3_DESCENG
	'@E 99,999,999,999.99'										   			, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(158) + Chr(128)														, ; //X3_RESERV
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
	'S'																		} ) //X3_PYME
	
	PutSX1Help("PDT_VALDESC",;	    
		{"Valor de Desconto do item."},;		  
		{"Valor de descuento del ítem."},;
		{"Discount Value of Item."},;
		.T.)
		
aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'24'																	, ; //X3_ORDEM
	'DT_PICM'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	'Aliq. ICMS'															, ; //X3_TITULO
	'Alic. ICMS'															, ; //X3_TITSPA
	'ICMS Percent'														, ; //X3_TITENG
	'Aliquota de ICMS'										   			, ; //X3_DESCRIC
	'Alicuota de ICMS'													, ; //X3_DESCSPA
	'ICMS Percentage'														, ; //X3_DESCENG
	'@E 99.99'										   						, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 			;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + 			;
	Chr(128) + Chr(128) + Chr(128) + Chr(128)							, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(158) + Chr(128)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	
	PutSX1Help("PDT_PICM",;	    
		{"Percentual de ICMS sobre o produto."},;		  
		{"Porcentaje de IVA-CMS sobre el producto."},;
		{"VAT percentage over the product."},;
		.T.)

aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'25'																	, ; //X3_ORDEM
	'DT_ORIGIN'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Reg.Original'															, ; //X3_TITULO
	'Reg.Original'															, ; //X3_TITSPA
	'Reg.Original'															, ; //X3_TITENG
	'Reg.Original'															, ; //X3_DESCRIC
	'Reg.Original'															, ; //X3_DESCSPA
	'Reg.Original'															, ; //X3_DESCENG
	'@!'																		, ; //X3_PICTURE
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
	'S'																		} ) //X3_PYME
	
	PutSX1Help("PDT_ORIGIN",;
		{"Registro Original."},;
		{"Registro Original."},;
		{"Registro Original."},;
		.T.)	
aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'26'																	, ; //X3_ORDEM
	'DT_CFOP'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Valida o CFOP'														, ; //X3_TITULO
	'Valida o CFOP'															, ; //X3_TITSPA
	'Valid. CFOP'															, ; //X3_TITENG
	'Valida o CFOP Ret.Ben'												, ; //X3_DESCRIC
	'Valida o CFOP Ret.Ben'													, ; //X3_DESCSPA
	'Validates CFOP Ret.Ben'												, ; //X3_DESCENG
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
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME
	
	PutSX1Help("PDT_CFOP",;
		{"Valida se o CFOP do XML é de Ret de Benef"},;
		{"Valida el CFOPs del XML es el proceso de vuelta."},;
		{"Validates the XML is CFOPs Return Processing."},;
		.T.)
		
//Campo DT_FCICOD		
aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'27'																	, ; //X3_ORDEM
	'DT_FCICOD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	36																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Codigo FCI'															, ; //X3_TITULO
	'Codigo FCI'															, ; //X3_TITSPA
	'Codigo FCI'															, ; //X3_TITENG
	'Codigo FCI'															, ; //X3_DESCRIC
	'Codigo FCI'															, ; //X3_DESCSPA
	'Codigo FCI'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	"þÀ"																	, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	
	PutSX1Help("PDT_FCICOD",;
		{"Código do FCI"},;
		{"Codigo do FCI"},;
		{"Code FCI"},;
		.T.)

aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'28'																	, ; //X3_ORDEM
	'DT_LOTE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Lote'																	, ; //X3_TITULO
	'Lote'																	, ; //X3_TITSPA
	'Lote'																	, ; //X3_TITENG
	'Numero do Lote'														, ; //X3_DESCRIC
	'Numero do Lote'														, ; //X3_DESCSPA
	'Numero do Lote'														, ; //X3_DESCENG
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
	'068'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME
	
	PutSX1Help("PDT_LOTE",;
		{"Numero do Lote."},;
		{"Numero do Lote."},;
		{"Numero do Lote."},;
		.T.)

aAdd( aSX3, { ;
	'SDT'																	, ; //X3_ARQUIVO
	'29'																	, ; //X3_ORDEM
	'DT_DTVALID'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Valid. Lote'															, ; //X3_TITULO
	'Valid. Lote'															, ; //X3_TITSPA
	'Valid. Lote'															, ; //X3_TITENG
	'Validade do Lote'														, ; //X3_DESCRIC
	'Validade do Lote'														, ; //X3_DESCSPA
	'Validade do Lote'														, ; //X3_DESCENG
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
	''																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME
	
	PutSX1Help("PDT_DTVALID",;
		{"Validade do Lote."},;
		{"Validade do Lote."},;
		{"Validade do Lote."},;
		.T.)

If !SX3->(dbSeek("DT_LOCAL"))
	SX3->(dbSetOrder(1))
	SX3->(dbSeek("SDT"))
	SX3->(dbSkip(-1))
	cOrdem := Soma1(SX3->X3_ORDEM)
	aAdd( aSX3, { ;
		'SDT'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'DT_LOCAL'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		2																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Armazem'																, ; //X3_TITULO
		'Armazem'																, ; //X3_TITSPA
		'Armazem'																, ; //X3_TITENG
		'Armazem'																, ; //X3_DESCRIC
		'Armazem'																, ; //X3_DESCSPA
		'Armazem'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(254) + Chr(192)													, ; //X3_RESERV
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
		'S'																		} ) //X3_PYME
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tabela SA6 - Amarracao Prod, x Fornec.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SX3->(dbSeek("A5_TESBP"))
	SX3->(dbSetOrder(1))
	SX3->(dbSeek("SA6"))
	SX3->(dbSkip(-1))
	cOrdem := Soma1(SX3->X3_ORDEM)
	aAdd( aSX3, { ;
		'SA5'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'A5_TESBP'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'TE p/ Bonif.'															, ; //X3_TITULO
		'TE p/ Bonif.'															, ; //X3_TITSPA
		'TE for Bonus'															, ; //X3_TITENG
		'Tp.Entr. p/ Bonificação'												, ; //X3_DESCRIC
		'Tp.Entr. p/ Bonificación'												, ; //X3_DESCSPA
		'Inflow code for Bonus'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'MaAvalTes("E",M->A5_TESBP) .And. MT060VlNFe()'							, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SF4'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'M'																		, ; //X3_PROPRI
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
		'1'																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME		
		PutSX1Help("PA5_TESBP",;
			{"Tp.Entr. para Bonificação."},;
			{"Tp.Entr. para Bonificación."},;
			{"Inflow code for Bonus."},;
			.T.)
EndIf

If !SX3->(dbSeek("A5_UMNFE"))
	SX3->(dbSetOrder(1))
	SX3->(dbSeek("SA6"))
	SX3->(dbSkip(-1))
	cOrdem := Soma1(SX3->X3_ORDEM)
	aAdd( aSX3, { ;
		'SA5'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'A5_UMNFE'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'UM p/ NFe'																, ; //X3_TITULO
		'UM p/ NFe'																, ; //X3_TITSPA
		'UM p/ NFe'																, ; //X3_TITENG
		'Unidade de Medida p/ NFe'												, ; //X3_DESCRIC
		'Unidad de Medida p/ NFe'												, ; //X3_DESCSPA
		'Unit of Measure for NFe'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'"1"'																	, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'M'																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=1ª UM;2=2ª UM'														, ; //X3_CBOX
		'1=1ª UM;2=2ª UM'														, ; //X3_CBOXSPA
		'1=1ª UM;2=2ª UM'														, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		'1'																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
		PutSX1Help("PA5_UMNFE",;
			{"Unidade de Medida para NFe."},;
			{"Unidad de Medida para NFe."},;
			{"Unit of Measure for NFe."},;
			.T.)

EndIf	

If !SX3->(dbSeek("A7_UMNFE"))
	SX3->(dbSetOrder(1))
	SX3->(dbSeek("SA9"))
	SX3->(dbSkip(-1))
	cOrdem := Soma1(SX3->X3_ORDEM)
	aAdd( aSX3, { ;
		'SA7'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'A7_UMNFE'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'UM p/ NFe'																, ; //X3_TITULO
		'UM p/ NFe'																, ; //X3_TITSPA
		'UM p/ NFe'																, ; //X3_TITENG
		'Unidade de Medida p/ NFe'												, ; //X3_DESCRIC
		'Unidad de Medida p/ NFe'												, ; //X3_DESCSPA
		'Unit of Measure for NFe'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		'"1"'																	, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'M'																		, ; //X3_PROPRI
		'S'																		, ; //X3_BROWSE
		'A'																		, ; //X3_VISUAL
		'R'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=1ª UM;2=2ª UM'														, ; //X3_CBOX
		'1=1ª UM;2=2ª UM'														, ; //X3_CBOXSPA
		'1=1ª UM;2=2ª UM'														, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		'1'																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
		
		PutSX1Help("PA7_UMNFE",;
			{"Unidade de Medida para NFe."},;
			{"Unidad de Medida para NFe."},;
			{"Unit of Measure for NFe."},;
			.T.)
EndIf	
If !SX3->(dbSeek("A5_TESCP"))
	SX3->(dbSetOrder(1))
	SX3->(dbSeek("SA6"))
	SX3->(dbSkip(-1))
	cOrdem := Soma1(SX3->X3_ORDEM)
	aAdd( aSX3, { ;
		'SA5'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'A5_TESCP'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'TE p/ Compl.'															, ; //X3_TITULO
		'TE p/ Compl.'															, ; //X3_TITSPA
		'TE for Compl'															, ; //X3_TITENG
		'Tp.Entr. p/ Compl. Preço'												, ; //X3_DESCRIC
		'Tp.Entr. p/ Compl. Precio'												, ; //X3_DESCSPA
		'Inflow code price compl.'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'MaAvalTes("E",M->A5_TESCP)'											, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
		''																		, ; //X3_RELACAO
		'SF4'																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(254) + Chr(192)														, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		'M'																		, ; //X3_PROPRI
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
		'1'																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
		
		PutSX1Help("PA5_TESCP",;
			{"Tp.Entr. para Compl. Preço."},;
			{"Tp.Entr. para Compl. Precio."},;
			{"Inflow code for Price Compl."},;
			.T.)
EndIf
If !SX3->(dbSeek("C7_TPCOLAB"))
	SX3->(dbSetOrder(1))
	SX3->(dbSeek("SC8"))
	SX3->(dbSkip(-1))
	cOrdem := Soma1(SX3->X3_ORDEM)
	aAdd( aSX3, { ;
		'SC7'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'C7_TPCOLAB'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'TP Colab.'																, ; //X3_TITULO
		'TP Colab.'																, ; //X3_TITSPA
		'TP Colab.'																, ; //X3_TITENG
		'Tp. Mensagem Colaboracao'												, ; //X3_DESCRIC
		'Tipo mensaje colaboración'												, ; //X3_DESCSPA
		'Type Message Collaboration'											, ; //X3_DESCENG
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
		'M'																		, ; //X3_PROPRI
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
		'1'																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
		PutSX1Help("PC7_TPCOLAB",;
			{"Tipo de Mensagem para o"," TOTVS Colaboração."},;
			{"Tipo de mensaje a la ","colaboración TOTVS."},;
			{"Operation Type for ","Message Collaboration"},;
			.T.)

EndIf
If !SX3->(dbSeek("C7_IDTSS"))
	SX3->(dbSetOrder(1))
	SX3->(dbSeek("SC8"))
	SX3->(dbSkip(-1))
	cOrdem := Soma1(SX3->X3_ORDEM)
	aAdd( aSX3, { ;
		'SC7'																	, ; //X3_ARQUIVO
		cOrdem																	, ; //X3_ORDEM
		'C7_IDTSS'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		15																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'ID TSS'																, ; //X3_TITULO
		'ID TSS'																, ; //X3_TITSPA
		'ID TSS'																, ; //X3_TITENG
		'ID TSS Totvs Colaboração'												, ; //X3_DESCRIC
		'ID TSS Totvs Colaboração'												, ; //X3_DESCSPA
		'ID TSS Totvs Colaboração'												, ; //X3_DESCENG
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
		'M'																		, ; //X3_PROPRI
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
		'1'																		, ; //X3_FOLDER
		'S'																		} ) //X3_PYME
		PutSX1Help("PC7_IDTSS",;
			{"Número do ID TSS para o"," Totvs Colaboração."},;
			{"Número de identificación del TSS"," Totvs Colaboración."},;
			{"ID Number TSS Totvs Collaboration."},;
			.T.)

EndIf

//
// Campos Tabela SGU
//
aAdd( aSX3, { ;
	'SGU'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'GU_FILIAL'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWSizeFilial()															, ; //X3_TAMANHO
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
	PutSX1Help("PDT_FILIAL",;
		{"Filial do Sistema."},;
		{"Sucursal del sistema."},;
		{"System Branch."},;
		.T.)

aAdd( aSX3, { ;
	'SGU'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'GU_CNPJ'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'CNPJ'																	, ; //X3_TITULO
	'CNPJ Dest'																, ; //X3_TITSPA
	'CNPJ Dest'																, ; //X3_TITENG
	'CNPJ Destinatario'														, ; //X3_DESCRIC
	'CNPJ Destinatario'														, ; //X3_DESCSPA
	'CNPJ Destinatario'														, ; //X3_DESCENG
	'@R 99.999.999/9999-99'													, ; //X3_PICTURE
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
aHlpPor := {}
aAdd( aHlpPor, 'CNPJ do destinatario da nota' )
PutHelp( "PGU_CNPJ   ", aHlpPor, {}, {}, .T. )

aAdd( aSX3, { ;
	'SGU'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'GU_TIPONF'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Tipo NF'																, ; //X3_TITULO
	'Tipo NF'																, ; //X3_TITSPA
	'Tipo NF'																, ; //X3_TITENG
	'Tipo da Nota Fiscal'													, ; //X3_DESCRIC
	'Tipo da Nota Fiscal'													, ; //X3_DESCSPA
	'Tipo da Nota Fiscal'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'SGUTipoNf(M->GU_TIPONF)'												, ; //X3_VALID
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
	'N=Normal;T=CT-e;C=Complemento de preco;D=Devolucao;B=Beneficiamento;O=Bonificacao', ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
aHlpPor := {}
aAdd( aHlpPor, 'Tipo da Nota Fiscal' )
PutHelp( "PGU_TIPONF ", aHlpPor, {}, {}, .T. )

aAdd( aSX3, { ;
	'SGU'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'GU_FORCLI'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Forn/Cliente'															, ; //X3_TITULO
	'Forn/Cliente'															, ; //X3_TITSPA
	'Forn/Cliente'															, ; //X3_TITENG
	'Fornecedor / Cliente'													, ; //X3_DESCRIC
	'Fornecedor / Cliente'													, ; //X3_DESCSPA
	'Fornecedor / Cliente'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'!Vazio() .And. SGUIniLoj()'											, ; //X3_VALID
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
aHlpPor := {}
aAdd( aHlpPor, 'Código do Fornecedor / Cliente' )
PutHelp( "PGU_FORCLI ", aHlpPor, {}, {}, .T. )

aAdd( aSX3, { ;
	'SGU'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'GU_LOJAFC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Loja For/Cli'															, ; //X3_TITULO
	'Loja For/Cli'															, ; //X3_TITSPA
	'Loja For/Cli'															, ; //X3_TITENG
	'Loja Fornecedor / Cliente'												, ; //X3_DESCRIC
	'Loja Fornecedor / Cliente'												, ; //X3_DESCSPA
	'Loja Fornecedor / Cliente'												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'!Vazio() .And. SGUChkLoj()'											, ; //X3_VALID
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
aHlpPor := {}
aAdd( aHlpPor, 'Loja do Fornecedor / Cliente' )
PutHelp( "PGU_LOJAFC ", aHlpPor, {}, {}, .T. )

aAdd( aSX3, { ;
	'SGU'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'GU_NOMEFC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome For/Cli'															, ; //X3_TITULO
	'Nome For/Cli'															, ; //X3_TITSPA
	'Nome For/Cli'															, ; //X3_TITENG
	'Nome Fornecedor / Cliente'												, ; //X3_DESCRIC
	'Nome Fornecedor / Cliente'												, ; //X3_DESCSPA
	'Nome Fornecedor / Cliente'												, ; //X3_DESCENG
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
aHlpPor := {}
aAdd( aHlpPor, 'Nome do Fornecedor / Cliente' )
PutHelp( "PGU_NOMEFC ", aHlpPor, {}, {}, .T. )

aAdd( aSX3, { ;
	'SGU'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'GU_CNPJFC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'CNPJ For/Cli'															, ; //X3_TITULO
	'CNPJ For/Cli'															, ; //X3_TITSPA
	'CNPJ For/Cli'															, ; //X3_TITENG
	'CNPJ Forn/Cliente'														, ; //X3_DESCRIC
	'CNPJ Forn/Cliente'														, ; //X3_DESCSPA
	'CNPJ Forn/Cliente'														, ; //X3_DESCENG
	'@R 99.999.999/9999-99'													, ; //X3_PICTURE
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
aHlpPor := {}
aAdd( aHlpPor, 'CNPJ do Fornecedor/Cliente da nota' )
PutHelp( "PGU_CNPJFC   ", aHlpPor, {}, {}, .T. )

aAdd( aSX3, { ;
	'SGU'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'GU_FILDEST'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWSizeFilial()															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Filial Dest.'															, ; //X3_TITULO
	'Filial Dest.'															, ; //X3_TITSPA
	'Filial Dest.'															, ; //X3_TITENG
	'Filial Destinataria'													, ; //X3_DESCRIC
	'Filial Destinataria'													, ; //X3_DESCSPA
	'Filial Destinataria'													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'!Vazio() .And. SGUFilDest(M->GU_FILDEST)'								, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SM0_01'																, ; //X3_F3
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
aHlpPor := {}
aAdd( aHlpPor, 'Filial Destinatária da nota' )
PutHelp( "PGU_FILDEST", aHlpPor, {}, {}, .T. )

aAdd( aSX3, { ;
	'SGU'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'GU_NOMEFIL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Nome Filial'															, ; //X3_TITULO
	'Nome Filial'															, ; //X3_TITSPA
	'Nome Filial'															, ; //X3_TITENG
	'Nome da Filial Dest.'													, ; //X3_DESCRIC
	'Nome da Filial Dest.'													, ; //X3_DESCSPA
	'Nome da Filial Dest.'													, ; //X3_DESCENG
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
aHlpPor := {}
aAdd( aHlpPor, 'Nome da Filial Destinataria' )
PutHelp( "PGU_NOMEFIL", aHlpPor, {}, {}, .T. )

If SX3->(dbSeek("C8_DESCRI"))
	cIniBrw := 'POSICIONE("SB1",1,XFILIAL("SB1",SC8->C8_FILIAL)+SC8->C8_PRODUTO,"SB1->B1_DESC")'
	aAdd( aSX3, { ;
		'SC8'																	, ; //X3_ARQUIVO
		SX3->X3_ORDEM															, ; //X3_ORDEM
		SX3->X3_CAMPO															, ; //X3_CAMPO
		SX3->X3_TIPO															, ; //X3_TIPO
		SX3->X3_TAMANHO														, ; //X3_TAMANHO
		SX3->X3_DECIMAL														, ; //X3_DECIMAL
		SX3->X3_TITULO														, ; //X3_TITULO
		SX3->X3_TITSPA														, ; //X3_TITSPA
		SX3->X3_TITENG														, ; //X3_TITENG
		SX3->X3_DESCRIC														, ; //X3_DESCRIC
		SX3->X3_DESCSPA														, ; //X3_DESCSPA
		SX3->X3_DESCENG														, ; //X3_DESCENG
		SX3->X3_PICTURE														, ; //X3_PICTURE
		SX3->X3_VALID															, ; //X3_VALID
		SX3->X3_USADO															, ; //X3_USADO
		SX3->X3_RELACAO														, ; //X3_RELACAO
		SX3->X3_F3																, ; //X3_F3
		SX3->X3_NIVEL															, ; //X3_NIVEL
		SX3->X3_RESERV														, ; //X3_RESERV
		SX3->X3_CHECK															, ; //X3_CHECK
		SX3->X3_TRIGGER														, ; //X3_TRIGGER
		SX3->X3_PROPRI														, ; //X3_PROPRI
		SX3->X3_BROWSE														, ; //X3_BROWSE
		SX3->X3_VISUAL														, ; //X3_VISUAL
		SX3->X3_CONTEXT														, ; //X3_CONTEXT
		SX3->X3_OBRIGAT														, ; //X3_OBRIGAT
		SX3->X3_VLDUSER														, ; //X3_VLDUSER
		SX3->X3_CBOX															, ; //X3_CBOX
		SX3->X3_CBOXSPA														, ; //X3_CBOXSPA
		SX3->X3_CBOXENG														, ; //X3_CBOXENG
		SX3->X3_PICTVAR														, ; //X3_PICTVAR
		SX3->X3_WHEN															, ; //X3_WHEN
		cIniBrw																, ; //X3_INIBRW
		SX3->X3_GRPSXG														, ; //X3_GRPSXG
		SX3->X3_FOLDER														, ; //X3_FOLDER
		SX3->X3_PYME															} ) //X3_PYME
EndIf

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
				cTexto += STR0029 + aSX3[nI][nPosCpo] + STR0030 //'O tamanho do campo '###' nao atualizado e foi mantido em ['
				cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + ']'+ CRLF
				cTexto += STR0064 + '[' + SX3->X3_GRPSXG + ']' + CRLF + CRLF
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

		cTexto += STR0031 + aSX3[nI][nPosCpo] + CRLF //'Criado o campo '

	Else

		//
		// Verifica se o campo faz parte de um grupo e ajsuta tamanho
		//
		If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG]
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( SX3->X3_GRPSXG ) )
				If aSX3[nI][nPosTam] <> SXG->XG_SIZE
					aSX3[nI][nPosTam] := SXG->XG_SIZE
					cTexto += STR0029 + aSX3[nI][nPosCpo] + STR0065 + '[' //'O tamanho do campo '
					cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + ']'+ CRLF
					cTexto += STR0066 + '[' + SX3->X3_GRPSXG + ']' + CRLF + CRLF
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
				PadR( StrTran( AllToChar( aSX3[nI][nJ] )           , ' ', '' ), 250 ) /*.AND.*/ ;
				/*AllTrim( SX3->( FieldName( nJ ) ) ) <> 'X3_ORDEM'*/

				cMsg := STR0067 + aSX3[nI][nPosCpo] + STR0068 + SX3->( FieldName( nJ ) ) + ;
				STR0069 + CRLF + ;
				'[' + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) ) + ']' + CRLF + ;
				STR0070 + CRLF + ;
				'[' + RTrim( AllToChar( aSX3[nI][nJ] ) ) + ']' + CRLF + ;
				STR0032 //'Deseja substituir ? '

				If lTodosSim
					nOpcA := 1
				ElseIf  lTodosNao
					nOpcA := 2
				Else
					nOpcA := Aviso( STR0001, cMsg, { STR0033, STR0034, STR0035, STR0036 }, 3,STR0037 ) //'ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS'###'Sim'###'Não'###'Sim p/Todos'###'Não p/Todos'###'Diferença de conteúdo - SX3'
					lTodosSim := ( nOpcA == 3 )
					lTodosNao := ( nOpcA == 4 )

					If lTodosSim
						nOpcA := 1
						lTodosSim := ApMsgNoYes( STR0038 + CRLF + STR0039 ) //'Foi selecionada a opção de REALIZAR TODAS alterações no SX3 e NÃO MOSTRAR mais a tela de aviso.'###'Confirma a ação [Sim p/Todos] ?'
					EndIf

					If lTodosNao
						nOpcA := 2
						lTodosNao := ApMsgNoYes( STR0040 + CRLF + STR0041 ) //'Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SX3 que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso.'###'Confirma esta ação [Não p/Todos]?'
					EndIf

				EndIf

				If nOpcA == 1
					cTexto += STR0042 + aSX3[nI][nPosCpo] + CRLF //'Alterado o campo '
					cTexto += '   ' + PadR( SX3->( FieldName( nJ ) ), 10 ) + ' de [' + AllToChar( SX3->( FieldGet( nJ ) ) ) + ']' + CRLF
					cTexto += '            para [' + AllToChar( aSX3[nI][nJ] )          + ']' + CRLF + CRLF

					RecLock( 'SX3', .F. )
					FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
					dbCommit()
					MsUnLock()

				EndIf

			EndIf

		Next

	EndIf

	oProcess:IncRegua2( STR0043 ) //'Atualizando Campos de Tabelas (SX3)...'

Next nI

cTexto += CRLF + STR0044 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da Atualizacao do SX3'

Return aClone( aSX3 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ UPDAtuSIX 	º Autor ³ Microsiga          º Data ³  19/04/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SIX - Indices       	  ³±±
±±º          ³                                                            	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDAtuSIX - Gerado por EXPORDIC / Upd. V.4.01 EFS      		  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UPDAtuSIX( cTexto )
Local aEstrut   := {}
Local aSIX      := {}
Local aSIXUSer  := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local lNew		  := .F.
Local nI        := 0
Local nJ        := 0
Local i		  := 0
Local j		  := 0

cTexto  += STR0045 + CRLF + CRLF //'Inicio da Atualizacao do SIX'

aEstrut := { 'INDICE' , 'ORDEM' , 'CHAVE', 'DESCRICAO', 'DESCSPA'  , ;
             'DESCENG', 'PROPRI', 'F3'   , 'NICKNAME' , 'SHOWPESQ' }

//
// Tabela SDS
//
aAdd( aSIX, { ;
	'SDS'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DS_FILIAL+DS_DOC+DS_SERIE+DS_FORNEC+DS_LOJA'							, ; //CHAVE
	'Numero+Serie+Fornecedor+Loja'											, ; //DESCRICAO
	'Num. de Doc.+Serie+Proveedor+Tienda'									, ; //DESCSPA
	'Invoice+Serie+Suplier+Store'											, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SDS'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DS_FILIAL+DS_CHAVENF'													, ; //CHAVE
	'Chave Acess.'															, ; //DESCRICAO
	'Clave Acces.'															, ; //DESCSPA
	'Access Key'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela SDT
//
aAdd( aSIX, { ;
	'SDT'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'DT_FILIAL+DT_CNPJ+DT_FORNEC+DT_LOJA+DT_DOC+DT_SERIE'					, ; //CHAVE
	'CNPJ Fornece+Forn/Cliente+Loja+Documento+Serie'						, ; //DESCRICAO
	'CNPJ Fornece+Provee/Clien+Tienda+Documento+Serie'						, ; //DESCSPA
	'Suppl.CNPJ+Supp/Custm.+Unit+Document+Series'							, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SDT'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'DT_FILIAL+DT_FORNEC+DT_LOJA+DT_DOC+DT_SERIE+DT_PRODFOR'				, ; //CHAVE
	'Fornecedor+Loja+Documento+Serie+ProdutoFor'							, ; //DESCRICAO
	'Fornecedor+Tienda+Documento+Serie+ProdutoFor'							, ; //DESCSPA
	'Supp/Custm.+Unit+Document+Series+Suppl.Prod.'							, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SDT'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'DT_FILIAL+DT_FORNEC+DT_LOJA+DT_DOC+DT_SERIE+DT_COD'					, ; //CHAVE
	'Fornecedor+Loja+Documento+Serie+Prod.'									, ; //DESCRICAO
	'Fornecedor+Loja+Documento+Serie+Prod.'									, ; //DESCSPA
	'Supp/Custm.+Unit+Document+Series+Product'								, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SDT'																	, ; //INDICE	
	'4'																		, ; //ORDEM
	'DT_FILIAL+DT_PEDIDO+DT_ITEMPC'											, ; //CHAVE
	'Numero PC+Item'														, ; //DESCRICAO
	'Nr.PedCompra+Item'														, ; //DESCSPA
	'PO Number+Item'														, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela SGU
//
aAdd( aSIX, { ;
	'SGU'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'GU_FILIAL+GU_CNPJ+GU_TIPONF+GU_FORCLI+GU_LOJAFC+GU_CNPJFC'				, ; //CHAVE
	'Ordenacao Geral'														, ; //DESCRICAO
	'Ordenacao Geral'														, ; //DESCSPA
	'Ordenacao Geral'														, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'SGU'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'GU_FILIAL+GU_CNPJFC+GU_TIPONF'													, ; //CHAVE
	'Ordenacao por Forn/Cliente'											, ; //DESCRICAO
	'Ordenacao por Forn/Cliente'											, ; //DESCSPA
	'Ordenacao por Forn/Cliente'											, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela SD1
//

aAdd( aSIX, { ;
	'SD1'																	, ; //INDICE
	'E'																		, ; //ORDEM
	'D1_FILIAL+D1_NFORI+D1_SERIORI+D1_FORNECE+D1_LOJA'				, ; //CHAVE
	'NF Ori+Ser Ori+Fornecedor+Loja'									, ; //DESCRICAO
	'NF Ori+Ser Ori+Fornecedor+Loja'									, ; //DESCSPA
	'NF Ori+Ser Ori+Fornecedor+Loja'									, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ
//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( 'SIX' )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		RecLock( 'SIX', .T. )
		lDelInd := .F.
		cTexto += STR0071 + aSIX[nI][1] + '/' + aSIX[nI][2] + ' - ' + aSIX[nI][3] + CRLF
	Else
		lAlt := .T.
		
       If !Empty(SIX->NICKNAME) .And. AllTrim(SIX->PROPRI) == "U"
			Aadd(aSIXUser,{SIX->INDICE,Soma1(AllTrim(SIX->ORDEM),SIX->ORDEM),SIX->CHAVE,SIX->DESCRICAO,SIX->DESCSPA,SIX->DESCENG,SIX->PROPRI,SIX->F3,SIX->NICKNAME,SIX->SHOWPESQ})
   		EndIf

		RecLock( 'SIX', .F. )
	EndIf

	If !StrTran( Upper( AllTrim( CHAVE )       ), ' ', '') == ;
	    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), ' ', '' )
		aAdd( aArqUpd, aSIX[nI][1] )

		If lAlt
			lDelInd := .T.  // Se for alteracao precisa apagar o indice do banco
			cTexto += STR0071 + aSIX[nI][1] + '/' + aSIX[nI][2] + ' - ' + aSIX[nI][3] + CRLF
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

	oProcess:IncRegua2( STR0046 ) //'Atualizando índices...'

Next nI

// Recria indices do usuario
For i:= 1 To Len(aSIXUser)
    If !Empty(aSIXUser[i,1])
       If !SIX->(dbSeek(aSIXUser[i,1]+aSIXUser[i,2]))
       	lNew:= .T.
       Else
      		lNew:= .F.
       EndIf
       
       If lNew .Or. !(UPPER(AllTrim(SIX->CHAVE)) == UPPER(Alltrim(aSIXUser[i,3])))
           aAdd(aArqUpd,aSIXUser[i,1])
           
           RecLock("SIX",lNew)
           For j := 1 To Len(aSIXUser[i])
           	If FieldPos(aEstrut[j])>0
              	FieldPut(FieldPos(aEstrut[j]),aSIXUser[i,j])
              EndIf
           Next j
           dbCommit()
           MsUnLock()
       EndIf
    EndIf
Next i

cTexto += CRLF + STR0047 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da Atualizacao do SIX'

Return aClone( aSIX )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ UPDAtuSX6 	º Autor ³ Microsiga          º Data ³  02/06/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX6 - Parametros     	  ³±±
±±º          ³                                                            	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDAtuSX6 										      		  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function  UPDAtuSX6(cTexto)

cTexto  += STR0059 + CRLF + CRLF //'Inicio da Atualizacao do SX6'

oProcess:IncRegua2(STR0073) //'Atualizando parâmetros...'
oProcess:SetRegua2(1)

dbSelectArea("SX6")
dbSetOrder(1)
If !dbSeek(Space(FWSIZEFILIAL())+"MV_XMLCFPC")
	RecLock("SX6",.T.)
	Replace X6_VAR 		With "MV_XMLCFPC"
	Replace X6_TIPO 	With "C"
	Replace X6_DESCRIC  With "Identifica os CFOPs de venda que serão "
	Replace X6_DESC1 	With "tratados como bonificação na importação "
	Replace X6_DESC2 	With "dos XML de NFe. "
	Replace X6_DSCSPA   With "Identifica los CFOPs de venta que serán "
	Replace X6_DSCSPA1 	With "tratados como bonificación en la importación "
	Replace X6_DSCSPA2 	With "de los XML de Nfe. "
	Replace X6_DSCENG   With "Indicates the CFOPs of sales that will "
	Replace X6_DSCENG1 	With "be treated as bonus in NFe XML importation. "
	MsUnLock() 
	cTexto += STR0074 + "MV_XMLCFPC" + CRLF
EndIf
If !dbSeek(Space(FWSIZEFILIAL())+"MV_XMLCFBN")
	RecLock("SX6",.T.)
	Replace X6_VAR 		With "MV_XMLCFBN"
	Replace X6_TIPO 	With "C"
	Replace X6_DESCRIC  With "Identifica os CFOPs de venda que serão "
	Replace X6_DESC1 	With "tratados como beneficiamento na importação "
	Replace X6_DESC2 	With "dos XML de NFe. "
	Replace X6_DSCSPA   With "Identifica los CFOPs de venta que serán "
	Replace X6_DSCSPA1 	With "tratados como beneficiacion en la importación "
	Replace X6_DSCSPA2 	With "de los XML de Nfe. "
	Replace X6_DSCENG   With "Indicates the CFOPs of sales processing will "
	Replace X6_DSCENG1 	With "be treated as bonus in NFe XML importation. "
	MsUnLock() 
	cTexto += STR0074 + "MV_XMLCFBN" + CRLF
EndIf
If !dbSeek(Space(FWSIZEFILIAL())+"MV_XMLCFDV")
	RecLock("SX6",.T.)
	Replace X6_VAR 		With "MV_XMLCFDV"
	Replace X6_TIPO 	With "C"
	Replace X6_DESCRIC  With "Identifica os CFOPs de venda que serão "
	Replace X6_DESC1 	With "tratados como devolucao na importação "
	Replace X6_DESC2 	With "dos XML de NFe. "
	Replace X6_DSCSPA   With "Identifica los CFOPs de venta que serán "
	Replace X6_DSCSPA1 	With "tratados como devolucion en la importación "
	Replace X6_DSCSPA2 	With "de los XML de Nfe. "
	Replace X6_DSCENG   With "Indicates the CFOPs of sales processing will "
	Replace X6_DSCENG1 	With "be treated as bonus in NFe XML importation. "
	MsUnLock() 
	cTexto += STR0074 + "MV_XMLCFDV" + CRLF
EndIf
If !dbSeek(Space(FWSIZEFILIAL())+"MV_XMLTECT")
	RecLock("SX6",.T.)
	Replace X6_VAR 		With "MV_XMLTECT"
	Replace X6_TIPO 	With "C"      
	Replace X6_DESCRIC 	With "Identifica o tipo de entrada que deve ser "
  	Replace X6_DESC1 	With "utilizado para geração de documentos de "
	Replace X6_DESC2 	With "transporte via TOTVS Colaboração."
	Replace X6_DSCSPA   With "Identifica el tipo de entrada que debe "
	Replace X6_DSCSPA1 	With "utilizarse para la generación de documentos de "
	Replace X6_DSCSPA2 	With "transporte vía TOTVS Colaboración."
	Replace X6_DSCENG   With "Indicates the type of input that must be used to "
	Replace X6_DSCENG1 	With "generate documents via transport TOTVS"
	Replace X6_DSCENG2 	With "Collaboration."
	MsUnLock() 
	cTexto += STR0074 + "MV_XMLTECT" + CRLF
EndIf
If !dbSeek(Space(FWSIZEFILIAL())+"MV_XMLPFCT")
	RecLock("SX6",.T.)
	Replace X6_VAR 		With "MV_XMLPFCT"
	Replace X6_TIPO 	With "C"
	Replace X6_DESCRIC 	With "Identifica o código do produto de frete que "
  	Replace X6_DESC1 	With "será utilizado na geração de documentos de "
  	Replace X6_DESC2 	With "transporte via TOTVS Colaboração."  
	Replace X6_DSCSPA   With "Identifica el código del producto de flete que "
	Replace X6_DSCSPA1 	With "debe utilizarse para la generación de documentos "
	Replace X6_DSCSPA2 	With "de transporte vía TOTVS Colaboración."
	Replace X6_DSCENG   With "Identifies the product code of freight that will "
	Replace X6_DSCENG1 	With "be used to generate shipping documents in TOTVS "
	Replace X6_DSCENG2 	With "Collaboration."
	MsUnLock() 
	cTexto += STR0074 + "MV_XMLPFCT" + CRLF
EndIf
If !dbSeek(Space(FWSIZEFILIAL())+"MV_XMLCPCT")
	RecLock("SX6",.T.)
	Replace X6_VAR 		With "MV_XMLCPCT"
	Replace X6_TIPO 	With "C"
	Replace X6_DESCRIC 	With "Identifica o código da cond. de pagto que "
  	Replace X6_DESC1 	With "será utilizada na geração de documentos "
  	Replace X6_DESC2 	With "de transporte via TOTVS Colaboração."
	Replace X6_DSCSPA   With "Identifica el código de la condición de pago "
	Replace X6_DSCSPA1 	With "que debe utilizarse para la generación de documentos "
	Replace X6_DSCSPA2 	With "de transporte vía TOTVS Colaboración."
	Replace X6_DSCENG   With "Identifies the code for the condition of "
	Replace X6_DSCENG1 	With "payment that will be used to generate shipping "
	Replace X6_DSCENG2 	With "documents via TOTVS Collaboration."
	MsUnLock() 
	cTexto += STR0074 + "MV_XMLCPCT" + CRLF
EndIf
If !dbSeek(Space(FWSIZEFILIAL())+"MV_COMCOL1")
	RecLock("SX6",.T.)
	Replace X6_VAR 		With "MV_COMCOL1"
	Replace X6_TIPO 	With "N"
	Replace X6_DESCRIC 	With "Indica como será processada a geração "
  	Replace X6_DESC1 	With "de documentos do TOTVS Colaboração "
  	Replace X6_DESC2 	With "(0=Não Gera;1=A Classificar;2=Classificado)."  	  	    
	Replace X6_DSCSPA   With "Indica cómo se procesa para generar documentos "
	Replace X6_DSCSPA1 	With "Colaboración TOTVS (0=No Gera;1=A Clasificar; "
	Replace X6_DSCSPA2 	With "2=Clasificado)."
	Replace X6_DSCENG   With "Indicates how will be processed to generate "
	Replace X6_DSCENG1 	With "documents TOTVS Collaboration. (0=Not Generate;
	Replace X6_DSCENG2 	With "1=A Sort;2=classified)."
	MsUnLock() 
	cTexto += STR0074 + "MV_COMCOL1" + CRLF
EndIf
If !dbSeek(Space(FWSIZEFILIAL())+"MV_COMCOL2")
	RecLock("SX6",.T.)
	Replace X6_VAR 		With "MV_COMCOL2"
	Replace X6_TIPO 	With "C"
	Replace X6_DESCRIC 	With "Indica para quais documentos TOTVS Colab. será "
  	Replace X6_DESC1 	With "processada a geração automática.(N=Compra;D=Devol."
  	Replace X6_DESC2 	With ";C=Complemento;O=Bonificação;T=CTe;B=Beneficia)."  	 
	Replace X6_DSCSPA   With "Indica para cuáles documentos TOTVS Colab. será "
	Replace X6_DSCSPA1 	With "procesada la generación automática.(N=Compraventa"
	Replace X6_DSCSPA2 	With ";D=Devol.;C=Compl.;O=Bonificación;T=CTe;B=Beneficia)"
	Replace X6_DSCENG   With "Indicates to which documents TOTVS Colab. will be "
	Replace X6_DSCENG1 	With "processed automatically generated.(N=Buy;D=Devol.;"
	Replace X6_DSCENG2 	With "C=Complement;O=Bonus;T=CTe;B=Benefit)."
	Replace X6_CONTEUD 	With "N#D#C#O#T#B" 
	MsUnLock()
	cTexto += STR0074 + "MV_COMCOL2" + CRLF
EndIf
If !dbSeek(Space(FWSIZEFILIAL())+"MV_XMLCFND")
	RecLock("SX6",.T.)
	Replace X6_VAR 		With "MV_XMLCFND"
	Replace X6_TIPO 	With "C"
	Replace X6_DESCRIC  With "Indica os CFOPS de retorno de Beneficiamento."
	Replace X6_DESC1 	With "Caso o Parametro MV_PCNFE = .T."
	Replace X6_DESC2 	With ""
	Replace X6_DSCSPA   With "Indica CFOPs regresan Beneficio"
	Replace X6_DSCSPA1 	With "Si Parámetro = MV_PCNFE .T."
	Replace X6_DSCSPA2 	With " "
	Replace X6_DSCENG   With "Indicates CFOPs return Beneficiation."
	Replace X6_DSCENG1 	With "If Parameter = MV_PCNFE .T. "
	MsUnLock() 
	cTexto += STR0074 + "MV_XMLCFND" + CRLF
EndIf
If !dbSeek(Space(FWSIZEFILIAL())+"MV_XMLSOLU")
	RecLock("SX6",.T.)
	Replace X6_VAR 		With "MV_XMLSOLU"
	Replace X6_TIPO 	With "L"
	Replace X6_CONTEUD 	With ".F."
	Replace X6_DESCRIC  With "Habilita solucao de conflitos para notas no TOTVS "
	Replace X6_DESC1 	With "Colaboracao"
	Replace X6_DESC2 	With ""
	Replace X6_DSCSPA   With "Permite la solucion de conflictos para las notas"
	Replace X6_DSCSPA1 	With "en TOTVS Colaboracao"
	Replace X6_DSCSPA2 	With " "
	Replace X6_DSCENG   With "Enables solution of conflicts for notes"
	Replace X6_DSCENG1 	With "on TOTVS Colaboracao"
	MsUnLock() 
	cTexto += STR0074 + "MV_XMLSOLU" + CRLF
EndIf
If !dbSeek(Space(FWSIZEFILIAL())+"MV_XMLXPED")
	RecLock("SX6",.T.)
	Replace X6_VAR 		With "MV_XMLXPED"
	Replace X6_TIPO 	With "L"
	Replace X6_CONTEUD 	With ".F."
	Replace X6_DESCRIC  With "Mantem integridade da nota recebida via TOTVS"
	Replace X6_DESC1 	With "Colaboracao ao efetuar vinculo com pedido de"
	Replace X6_DESC2 	With "compras na classificacao da nota."
	MsUnLock() 
	cTexto += STR0074 + "MV_XMLSOLU" + CRLF
EndIf
If !dbSeek(Space(FWSIZEFILIAL())+"MV_CTECLAS")
	RecLock("SX6",.T.)
	Replace X6_VAR 		With "MV_CTECLAS"
	Replace X6_TIPO 	With "L"
	Replace X6_CONTEUD 	With ".F."
	Replace X6_DESCRIC  With "Define se o TOTVS Colaboracao deve gerar a nota de"
	Replace X6_DESC1 	With "CT-e ja classificada quando o sistema estiver "
	Replace X6_DESC2 	With "configurado para geracao automatica de notas."
	MsUnLock() 
	cTexto += STR0074 + "MV_CTECLAS" + CRLF
EndIf
If !dbSeek(Space(FWSIZEFILIAL())+"MV_ELREIC")
	RecLock("SX6",.T.)
	Replace X6_VAR 		With "MV_ELREIC"
	Replace X6_TIPO 		With "L"
	Replace X6_CONTEUD 	With ".T."
	Replace X6_DESCRIC  	With "Se T sera restringido pedidos do EIC, se F nao"
	Replace X6_DESC1 		With "sera restringido pedidos do EIC"
	MsUnLock() 
	cTexto += STR0074 + "MV_ELREIC" + CRLF
EndIf
cTexto += CRLF + STR0060 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da Atualizacao do SX6'

Return cTexto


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


If !MyOpenSm0Ex()
	ApMsgStop( STR0048 ) //'Não foi possível abrir SM0 exclusivo.'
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

oDlg:cToolTip := STR0049 //'Tela para Múltiplas Seleções de Empresas/Filiais'

oDlg:cTitle := STR0050 //'Selecione a(s) Empresa(s) para Atualização'

@ 10, 10 Listbox  oLbx Var  cVar Fields Header ' ', ' ', STR0051 Size 178, 095 Of oDlg Pixel //'Empresa'
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt STR0052   Message STR0053 Size 40, 007 Pixel Of oDlg; //'Todos'###'Marca / Desmarca Todos'
on Click MarcaTodos( lChk, @aVetor, oLbx )

@ 123, 10 Button oButInv Prompt STR0075  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message STR0054 Of oDlg //'Inverter Seleção'

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt STR0051 Size  40, 08 Of oDlg Pixel
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture '@!'  Valid (  cMascEmp := StrTran( cMascEmp, ' ', '?' ), cMascFil := StrTran( cMascFil, ' ', '?' ), oMascEmp:Refresh(), .T. ) ;
Message STR0076  Of oDlg
@ 123, 50 Button oButMarc Prompt STR0077 Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message STR0078  Of oDlg
@ 123, 80 Button oButDMar Prompt STR0079 Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message STR0080  Of oDlg

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop STR0055  Enable Of oDlg //'Confirma a Seleção'
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop STR0056 Enable Of oDlg //'Abandona a Seleção'
Activate MSDialog  oDlg Center

RestArea( aSalvAmb )
dbSelectArea( 'SM0' )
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
±±º Programa ³ MyOpenSM º Autor ³ Microsiga          º Data ³  19/04/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento abertura do SM0 modo exclusivo     ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ MyOpenSM - Gerado por EXPORDIC / Upd. V.4.01 EFS           ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
	ApMsgStop( STR0057 + ; //'Não foi possível a abertura da tabela '
		STR0058, STR0021 ) //'de empresas de forma exclusiva.'###'ATENÇÃO'
EndIf

Return lOpen

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UPDAtuSX1 ³ Autor ³ Rodrigo Toledo		³ Data ³15/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Adicionar pergunte e help                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDCOM19 		                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function UPDAtuSX1(cTexto)
Local cPerg    := ""

cTexto  += STR0081 + CRLF + CRLF //'Inicio da Atualizacao do SX1'

cPerg:="MTA140I"
If !SX1->(DbSeek(cPerg))
	aHelpPor := {"Informe o número do documento inicial."}                      
	aHelpEsp := {""}
	aHelpEng := {""}
	PutSx1(cPerg,"01","Da Nota Fiscal ?","¿De Factura ?","From invoice ?","mv_ch1","C",9,0,0,"G","","",,"S","mv_par01",,,,,,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)

	aHelpPor := {"Informe o número do documento final."}                      
	aHelpEsp := {""}
	aHelpEng := {""}	
	PutSx1( cPerg, "02", "Ate a Nota Fiscal ?", "¿A Factura ?", "To invoice ?", "mv_ch2" , "C", 9,0,0,"G","","",,"S","mv_par02",,,,"ZZZZZZZZZ",,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)
	
	aHelpPor := {"Informe a série do documento inicial."}                      
	aHelpEsp := {""}
	aHelpEng := {""}
	PutSx1( cPerg, "03", "Da Serie ?", "¿De Serie ?", "From Series ?", "mv_ch3", "C", 3,0,0,"G","","",,"S","mv_par03",,,,,,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)

	aHelpPor := {"Informe a série do documento final."}                      
	aHelpEsp := {""}
	aHelpEng := {""}	
	PutSx1( cPerg, "04", "Ate Serie ?", "¿A Serie ?", "To Series ?", "mv_ch4" , "C", 3,0,0,"G","","",,"S","mv_par04",,,,"ZZZ",,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)
	
	aHelpPor := {"Fornecedor inicial a ser considerado no","filtro dos arquivos importados."}
	aHelpEsp := {""}
	aHelpEng := {""}
	PutSx1( cPerg, "05", "Fornecedor De ?", "¿De Proveedor ?", "From supplier ?", "mv_ch5" , "C", 6,0,0,"G","","SA2","","S","mv_par05",,,,,,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)
	
	aHelpPor := {"Fornecedor final a ser considerado no ","filtro dos arquivos importados."}
	aHelpEsp := {""}
	aHelpEng := {""}
	PutSx1( cPerg, "06", "Fornecedor Ate ?", "¿A Proveedor ?", "To supplier ?", "mv_ch6" , "C", 6,0,0,"G","","SA2","","S","mv_par06",,,,"ZZZZZZ",,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)

	aHelpPor := {"Dt Emissão inicial a ser considerada ","no filtro dos arquivos importados."}
	aHelpEsp := {""}
	aHelpEng := {""}
	PutSx1( cPerg, "07", "Dt Emissao Inicial ?", "¿De Fecha Emision ?", "Initial Issue Date ?", "mv_ch7" , "D", 8,0,0,"G","","",,"S","mv_par07",,,,"20010101",,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)

	aHelpPor := {"Dt Emissão final a ser considerada ","no filtro dos arquivos importados."}
	aHelpEsp := {""}
	aHelpEng := {""}
	PutSx1( cPerg, "08", "Dt Emissao Final ?", "¿A Fecha Emision ?", "Final Issue Date ?", "mv_ch8" , "D", 8,0,0,"G","","",,"S","mv_par08",,,,"20490101",,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)

	aHelpPor := {"Dt Importacao inicial a ser considerada ","no filtro dos arquivos importados."}
	aHelpEsp := {""}
	aHelpEng := {""}
	PutSx1( cPerg, "09", "Dt Importacao Inicial ?", "¿De Fecha Importacion ?", "Initial Import Date ?", "mv_ch9" , "D", 8,0,0,"G","","",,"S","mv_par09",,,,"20010101",,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)

	aHelpPor := {"Dt Importacao final a ser considerada","no filtro dos arquivos importados."}
	aHelpEsp := {""}
	aHelpEng := {""}
	PutSx1( cPerg, "10", "Dt Importacao Final ?", "¿A Fecha Importacion ?", "Final Import Date ?", "mv_cha" , "D", 8,0,0,"G","","",,"S","mv_par10",,,,"20490101",,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)
	
	aHelpPor := {"Indica se exibe os arquivos que","já geraram documento."}
	aHelpEsp := {""}
	aHelpEng := {""}
	PutSx1( cPerg, "11", "Mostra Gerados ?", "Muestra Generados ?", "Show Generated ?", "mv_chb", "N", 1, 0, 2, "C", "","",,"S","mv_par11","Sim","Si","Yes",,"Nao","No","No",,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)
	
	cTexto += STR0082 + cPerg + CRLF 
EndIf                  

cPerg:="COM160"
If !SX1->(DbSeek(cPerg))
	aHelpPor := {"Fornecedor inicial a ser considerado no"," filtro do cadastro de autorização de entrega."}
	aHelpEsp := {"Proveedor original para ser considerado"," en el registro de entrega de ","autorización filtro."}
	aHelpEng := {"Original supplier to be considered in "," the master filter Aut. Delivery."}
	PutSx1(cPerg,"01","Fornecedor De ?","¿De Proveedor ?","Supplier From ?","mv_ch1","C",6,0,0,"G","","SA2","","S","mv_par01",,,,,,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)
	
	aHelpPor := {"Fornecedor final a ser considerado no"," filtro do cadastro de autorização de entrega."}
	aHelpEsp := {"Proveedor final a considerar en la ","entrega de Autorización registro filtro."}
	aHelpEng := {"End supplier to be considered in ","the register filter ","authorization of delivery."}
	PutSx1(cPerg,"02","Fornecedor Ate ?","¿A Proveedor ?","Supplier To ?","mv_ch2","C",6,0,0,"G","","SA2","","S","mv_par02",,,,,,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)

	aHelpPor := {"Data de entrega inicial a ser "," considerado no filtro do cadastro de"," autorização de entrega."}
	aHelpEsp := {"Fecha de entrega a considerar ","en el filtro inicial unió ","autorización de Entrega."}
	aHelpEng := {"Delivery date to be considered ","in the initial filter joined"," authorization delivery."}
	PutSx1(cPerg,"03","Data Entrega De ?","¿A Fecha Entrega ?","From Delivery Date ?","mv_ch3","D",8,0,0,"G","","","","S","mv_par03",,,,"20010101",,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)

	aHelpPor := {"Data de entrega final a ser "," considerado no filtro do cadastro de"," autorização de entrega."}
	aHelpEsp := {"Fecha de la entrega final a ","considerar en el registro de"," autorización filtro de Entrega."}
	aHelpEng := {"Final delivery date to be ","considered in the register filter"," authorization delivery."}
	PutSx1(cPerg,"04","Data Entrega Ate ?","¿A Fecha Entrega ?","To Delivery Date ?","mv_ch4","D",8,0,0,"G","","","","S","mv_par04",,,,"20490101",,,,,,,,,,,,,aHelpPor,aHelpEsp,aHelpEng)
		
	cTexto += STR0082 + cPerg + CRLF 
EndIf

cTexto += CRLF + STR0083 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UPDAtuHelp³ Autor ³ Rodrigo Toledo   		³ Data ³10/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Adicionar help para validação do codigo tipo de entrada no  ³±±
±±³			 ³cadastro de Prod x Fornec.  								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDCOM19 		                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function UPDAtuHelp(cTexto)
Local aHelpPor
Local aHelpSpa
Local aHelpEng

cTexto  += STR0084 + CRLF + CRLF //'Inicio da Atualizacao do Help'

aHelpPor :=	{"O Tipo de Entrada informado não pode gerar", " duplicata ou tratar poder de terceiros"," e/ou transferência entre filiais."	}
aHelpSpa :=	{"El tipo de entrada informado no puede generar", " duplicados o tratar la posesión de terceros"," y/o la transferencia entre sucursales."	}
aHelpEng :=	{"The informed Inflow Type can not ","generate trade note or treat possession"," of third parties and/or branches transfer."	}
PutHelp("PA060TEB",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor := {"Revise o cadastro deste tipo de entrada ","ou informe um novo código."}
aHelpSpa := {"Revisar el registro del tipo de entrada ","o entrar con un nuevo código."}
aHelpEng := {"Review the Inflow Type record ","or enter a new code."}
PutHelp("SA060TEB",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor :=	{"O dicionário de dados encontra-se","desatualizado e não permite a utilização"," desta rotina."}
aHelpSpa :=	{"El diccionario de datos se encuentra","desatualizado y no permite la utilización"," de esta rutina."}
aHelpEng :=	{"The dictionary data is outdated and","don't allow the use of this routine."}
PutHelp("PCOMXCOL_01",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor :=	{"Contate o administrador do sistema e","solicite a execução do compatibilizador","UPDCOM19."}
aHelpSpa :=	{"Contacte el administrador del sistema","y solicite la ejecución del","compatibilizador UPDCOM19."}
aHelpEng :=	{"Contact the system administrator and","request the implementation of","UPDCOM19 compatibilizer."}
PutHelp("SCOMXCOL_01",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor :=	{"Este ambiente não está licenciado para","uso de TOTVS Colaboração."}
aHelpSpa :=	{"Este ambiente no está licenciado para"," uso de TOTVS Colaboración."}
aHelpEng :=	{"This environment is not licensed to use","TOTVS Collaboration features."}
PutHelp("PCOMXCOL_02",aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor :=	{"Verifique se a licença de uso foi","aplicada neste ambiente."}
aHelpSpa :=	{"Verifique si la licencia de uso fue","aplicada en este ambiente."}
aHelpEng :=	{"Verify if the license were correctly","applied in this environment."}
PutHelp("SCOMXCOL_02",aHelpPor,aHelpEng,aHelpSpa,.F.)

cTexto  += STR0085 + CRLF + CRLF //'Fim da Atualizacao do Help'

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ UPDAtuSX5 	º Autor ³ Rodrigo Toledo     º Data ³  14/07/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX5 - Parametros     	  ³±±
±±º          ³                                                            	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDAtuSX5 										      		  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UPDAtuSX5(cTexto, cEmpresa)
Local aSX5   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
Local lSX5	 	:= .F.
Local nRecno    := SM0->(Recno())

cTexto  +=  STR0086 + CRLF + CRLF //'Inicio da Atualizacao do SX5'

aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"} 

DbSelectArea('SM0')
While !SM0->(EOF()) .And. SM0->M0_CODIGO == cEmpresa
	cFilAnt := SM0->M0_CODFIL
	aAdd(aSx5,{xFilial("SX5"),'E3','052','Aviso de inconsistências NF-e [TOTVS Colaboração]','Notificación de las inconsistencias de importación NF-e [TOTVS Colaboración]','Notice of NF-e importation inconsistencies [TOTVS Collaboration]'})
	aAdd(aSx5,{xFilial("SX5"),'E3','053','NF-e disponíveis [TOTVS Colaboração]','NF-e disponibles [TOTVS Colaboración]','NF-e available [TOTVS Collaboration]'})
	aAdd(aSx5,{xFilial("SX5"),'42','CTE','Conhecimento de Transporte Eletrônico','Conhecimento de Transporte Eletrônico','Conhecimento de Transporte Eletrônico'})
	SM0->(dbSkip())
End
SM0->(DbGoto(nRecno))

DbSelectArea("SX5")
DbSetOrder(1)
For i:= 1 To Len(aSX5)
	If !Empty(aSX5[i][2])
		If !dbSeek(aSX5[i,1]+aSX5[i,2]+aSX5[i,3])
			lSX5	:= .T.
			RecLock("SX5",.T.)

			For j:=1 To Len(aSX5[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX5[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			IncProc(STR0088) //"Atualizando Tabelas..."
		Else
			If dbSeek(aSX5[i,1]+aSX5[i,2]+aSX5[i,3]) .And. aSX5[i,3]=='052'
				RecLock("SX5",.F.)
				If !Empty(FieldName(FieldPos(aEstrut[4])))
						FieldPut(FieldPos(aEstrut[4]),aSX5[i,4])
				EndIf
				dbCommit()
				MsUnLock()
				IncProc(STR0088) //"Atualizando Tabelas..."
			EndIf
		EndIf
	EndIf
Next i

 cTexto += CRLF + STR0087 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da Atualizacao do SX5'

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ UPDAtuSX9 	º Autor ³ Rodrigo Toledo     º Data ³  13/10/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX9 - Relacionamentos	  ³±±
±±º          ³                                                            	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UPDAtuSX9 										      		  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UPDAtuSX9(cTexto)
Local 	aSX9   	  := {}
Local 	aEstrut	  := {}
Local 	nI		  := 0
Local 	nJ        := 0
Local   nIdentSC7 := 1

cTexto  +=  STR0089 + CRLF + CRLF //'Inicio da Atualização do SX9'

aEstrut := {"X9_DOM","X9_IDENT","X9_CDOM","X9_EXPDOM","X9_EXPCDOM","X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE","X9_VINFIL","X9_CHVFOR"}

DbSelectArea ("SX9")
SX9->(DbSetOrder (1))
SX9->(DbSeek("SC7"))
While !SX9->(EOF()) .And. SX9->X9_DOM == "SC7"
	nIdentSC7 := nIdentSC7 + 1
	SX9->(DbSkip())
End

aAdd(aSx9,{"SC7",STRZero(nIdentSC7,3),'SDT','C7_NUM+C7_ITEM','DT_PEDIDO+DT_ITEMPC','S','1','1','','S','S','2','2'})
aAdd(aSx9,{"SDS",'001','SDT','DS_DOC+DS_SERIE+DS_FORNEC+DS_LOJA','DT_DOC+DT_SERIE+DT_FORNEC+DT_LOJA','S','1','N','','S','S','2','2'})
aAdd(aSx9,{"SDS",'002','SF1','DS_DOC+DS_SERIE+DS_FORNEC+DS_LOJA','F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA','S','1','1','','S','S','2','2'})
aAdd(aSx9,{"SDT",'001','SD1','DT_DOC+DT_SERIE+DT_FORNEC+DT_LOJA+DT_COD+DT_ITEM','D1_DOC+D1_SERIE+D1_FORNEC+D1_LOJA+D1_COD+D1_ITEM','S','1','1','','S','S','2','2'})

SX9->(DbSetOrder (2))
For nI := 1 To Len (aSX9)
	If !SX9->(DbSeek (aSX9[nI][3]+aSX9[nI][1]))
		RecLock ("SX9", .T.)
		For nJ := 1 To Len (aSX9[nI])
			If (FieldPos (aEstrut[nJ])>0)
				FieldPut(FieldPos(aEstrut[nJ]), aSX9[nI][nJ])
			EndIf
		Next nJ
		dbCommit()
		MsUnLock ()
		IncProc(STR0088) //"Atualizando Tabelas..."
	EndIf
Next nI

cTexto += CRLF + STR0090 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da Atualizacao do SX9'

Return cTexto