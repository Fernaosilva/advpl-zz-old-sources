#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'GCP.CH' 

#define GCP_LAST_UPDATED "30/05/2011"
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ UpdGCP   ³ Autor ³ TOTVS ³ Data ³ 01/04/10 ³		 | 			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Executa as funcoes de atualizacao do ambiente SIGAGCP        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ UPDGCP    - PARA EXECUCAO PELA TELA DE ABERTURA DO REMOTE    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAGCP                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Main Function UpdGCP()
	UPDSIGAGCP()
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ UpdGCP   ³ Autor ³ TOTVS ³ Data ³ 01/04/10 ³		 | 			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Executa as funcoes de atualizacao do ambiente SIGAGCP        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ UPDGCP    - PARA EXECUCAO PELA TELA DE ABERTURA DO REMOTE    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAGCP                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function UPDGCP()
	UPDSIGAGCP()
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ UPDSIGAGCP   ºAutor  ³ Totvs              º Data ³  01/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de update dos dicionários para compatibilização     	  ³±±
±±º          ³                                                           	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ UpdGCP                                                    	  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function UPDSIGAGCP()

Local   aSay     := {}
Local   aButton  := {}
Local   aMarcadas:= {}
Local   cTitulo  := STR0001 //'ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS'
Local   cDesc1   := STR0002 //'Esta rotina tem como função fazer  a atualização  dos dicionários do Sistema ( SX?/SIX )'
Local   cDesc2   := STR0003 //'Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros'
Local   cDesc3   := STR0004 //'usuários  ou  jobs utilizando  o sistema.  É extremamente recomendável  que  se  faça um'
Local   cDesc4   := STR0005 //'BACKUP  dos DICIONÁRIOS  e da  BASE DE DADOS antes desta atualização, para que em caso '
Local   cDesc5   := STR0006 //'de eventuais falhas, o backup possa ser restaurado'
Local   cDesc6   := ''
Local   cDesc7   := ''
Local   lOk      := .F.

Private oMainWnd  := NIL
Private oProcess  := NIL

#IFDEF TOP
    TCInternal( 5, '*OFF' ) //Desliga Refresh no Lock do Top
#ELSE
	ApMsgAlert(STR0042,STR0043) //'A rotina está preparada para ser processada somente em ambientes TOPCONNECT/DBACCESS.'## 'UPDGCP - ATENCAO'    
	Return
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
		If  ApMsgNoYes( STR0007, cTitulo ) //'Confirma a atualização dos dicionários ?'
			oProcess := MsNewProcess():New( { | lEnd | lOk := GCPProc( @lEnd, aMarcadas ) }, STR0008, STR0009, .F. ) //'Atualizando'###'Aguarde, atualizando ...'
			oProcess:Activate()

			If lOk
				Final( STR0010 ) //'Atualização Concluída.'
			Else
				Final( STR0011 ) //'Atualização não Realizada.'
			EndIf

		Else
			Final( STR0011 ) //'Atualização não Realizada.'

		EndIf

	Else
		Final( STR0011 ) //'Atualização não Realizada.'

	EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ GCPProc  º Autor ³ Microsiga          º Data ³  19/05/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravação dos arquivos           ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ GCPProc                                                    ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GCPProc( lEnd, aMarcadas )
Local   cTexto    := ''
Local   cFile     := ''
Local   cFileLog  := ''
Local   cAux      := ''
Local   cMask     := STR0012 //'Arquivos Texto (*.TXT)|*.txt|'
Local   nRecno    := 0
Local   nI        := 0
Local   nX        := 0
Local   nPos      := 0
Local   aRecnoSM0 := {}
Local   aInfo     := {}
Local   lOpen     := .F.
Local   lRet      := .T.
Local   oDlg      := NIL
Local   oMemo     := NIL
Local   oFont     := NIL
Local   cTopBuild := ''
Local   cTCBuild  := 'TCGetBuild'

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

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			cTexto += Replicate( '-', 128 ) + CRLF
			cTexto += 'Empresa : ' + SM0->M0_CODIGO + '/' + SM0->M0_NOME + CRLF + CRLF

			oProcess:SetRegua1( 8 )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( STR0013 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) // "Dicionário de dados - "  
			GCPAtuSX2(@cTexto)
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( STR0015 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //"Analisando Dicionario de Dados..."
			GCPAtuSX3(@cTexto)
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( STR0016 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //"Atualizando helps de campos..."
			GCPAtuHlp(@cTexto)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os parametros.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( STR0017 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //"Analisando Tabelas..."
			GCPAtuSX5(@cTexto)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os parametros.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( STR0018 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //"Analisando Parametros..."
			GCPAtuSX6(@cTexto)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os gatilhos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( STR0019 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //"Analisando Gatilhos..."
			GCPAtuSX7(@cTexto)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//|Atualiza os Relacionamentos.  |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( "Analisando Relacionamentos..." + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //"Analisando Relacionamentos..."
			GCPAtuSX9(@cTexto)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os folder's de cadastro.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( STR0020 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //"Analisando Folder de Cadastro..."
			GCPAtuSXA(@cTexto)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza as consultas padroes.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( STR0021 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //"Analisando Consultas Padroes..."
			GCPAtuSXB(@cTexto)
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//|Atualiza os indices.          |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( STR0022 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //"Analisando Indices..."
			GCPAtuSIX(@cTexto)

			oProcess:IncRegua1( STR0013 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //'Dicionário de dados - '
			oProcess:IncRegua2( STR0023) //'Atualizando campos/índices'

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
					ApMsgStop( STR0024 + aArqUpd[nX] + STR0025, STR0026 ) //'Ocorreu um erro desconhecido durante a atualização da tabela : '###'. Verifique a integridade do dicionário e da tabela.'###'ATENÇÃO'
					cTexto += STR0027 + aArqUpd[nX] + CRLF //'Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : '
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
			cAux += STR0028 + CRLF //'LOG DA ATUALIZACAO DOS DICIONÁRIOS'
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
			cAux += ' Versao.............: ' + CRLF
			cAux += ' Modulo.............: ' + CRLF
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

			Define MsDialog oDlg Title STR0029 From 3, 0 to 340, 417 Pixel //'Atualizacao concluida.'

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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ GCPAtuSX2 ³ Autor ³ Eduardo Nunes Cirqueira ³ Data ³ 16/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Funcao de processamento da gravacao do SX2                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAGCP                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GCPAtuSX2(cTexto)
Local aEstrut   := {}
Local aSX2      := {}
Local cAlias    := ''
Local cEmpr     := ''
Local cPath     := ''
Local nI        := 0
Local nJ        := 0

cTexto  += STR0030 + CRLF + CRLF //'Inicio da Atualizacao do SX2'

aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_PYME","X2_UNICO","X2_MODOUN","X2_MODOEMP"}

// Tabela CO1
aAdd( aSX2, {'CO1',cPath,'CO1'+cEmpr,'Editais','Editais','Editais',0,'E','','','S','CO1_FILIAL+CO1_CODEDT+CO1_NUMPRO',"E","E"} )  

// Tabela CO2
aAdd( aSX2, {'CO2',cPath,'CO2'+cEmpr,'Produtos Edital','Produtos Edital','Produtos Edital',0,'E','','','S','',"E","E"} )

// Tabela CO3
aAdd( aSX2, {'CO3',cPath,'CO3'+cEmpr,'Participantes Edital','Participantes Edital','Participantes Edital',0,'E','','','S','',"E","E"} )

// Tabela CO4
aAdd( aSX2, {'CO4',cPath,'CO4'+cEmpr,'Areas','Areas','Areas',0,'C','','','S','CO4_FILIAL+CO4_CODARE',"C","C"} )

// Tabela CO5
aAdd( aSX2, {'CO5',cPath,'CO5'+cEmpr,'Aprovadores','Aprovadores','Aprovadores',0,'C','','','S','CO5_FILIAL+CO5_CODIGO',"C","C"} )

// Tabela CO6
aAdd( aSX2, {'CO6',cPath,'CO6'+cEmpr,'Participantes','Participantes','Participantes',0,'C','','','S','CO6_FILIAL+CO6_CODIGO',"C","C"} )

// Tabela CO7
aAdd( aSX2, {'CO7',cPath,'CO7'+cEmpr,'Historico de Licitacoes','Historico de Licitacoes','Historico de Licitacoes',0,'E','','','S','CO7_FILIAL+CO7_CODEDT+CO7_NUMPRO+CO7_SEQ+CO7_DTMOV+CO7_HRMOV',"E","E"} )

// Tabela CO8
aAdd( aSX2, {'CO8',cPath,'CO8'+cEmpr,'Modalidades x Tipo','Modalidades x Tipo','Modalidades x Tipo',0,'C','','','S','',"C","C"} )

// Tabela CO9
aAdd( aSX2, {'CO9',cPath,'CO9'+cEmpr,'Comissao Edital','Comissao Edital','Comissao Edital',0,'E','','','S','',"E","E"} )

// Tabela COC
aAdd( aSX2, {'COC',cPath,'COC'+cEmpr,'Consulta de preço','Consulta de preço','Consulta de preço',0,'E','','','S','',"E","E"} )

// Tabela CO0
aAdd( aSX2, {'CO0',cPath,'CO0'+cEmpr,'Regras de Licitações (Header)','Regras de Licitações (Header)','Regras de Licitações (Header)',0,'C','','','S','',"C","C"} )

// Tabela COD
aAdd( aSX2, {'COD',cPath,'COD'+cEmpr,'Regras de Licitações (Item)','Regras de Licitações (Item)','Regras de Licitações (Item)',0,'C','','','S','',"C","C"} )


dbSelectArea( 'SX2' )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( 'SX2' )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	oProcess:IncRegua2( 'Atualizando Arquivos (SX2)...')

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + '/'
			cTexto += 'Foi incluída a tabela ' + aSX2[nI][1] + CRLF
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
				cTexto += 'Foi alterada chave unica da tabela ' + aSX2[nI][1] + CRLF
			Else
				cTexto += 'Foi criada   chave unica da tabela ' + aSX2[nI][1] + CRLF
			EndIf
		EndIf

	EndIf

Next nI

cTexto += CRLF + 'Final da Atualizacao do SX2' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return aClone( aSX2 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ GCPAtuSX3 ³ Autor ³ Eduardo Nunes Cirqueira ³ Data ³ 16/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAGCP                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GCPAtuSX3(cTexto)
Local aEstrut   	:= {}
Local aSX3      	:= {}
Local aSX3Copia     := {}
Local cAlias    	:= ''
Local cAliasAtu 	:= ''
Local cMsg      	:= ''
Local cSeqAtu   	:= ''
Local lTodosNao 	:= .F.
Local lTodosSim 	:= .F.
Local nI        	:= 0
Local nJ        	:= 0
Local nOpcA     	:= 0
Local nPosArq   	:= 0
Local nPosCpo   	:= 0
Local nPosOrd   	:= 0
Local nPosSXG   	:= 0
Local nPosTam   	:= 0
Local nSeqAtu  	 	:= 0
Local nTamSeek  	:= Len( SX3->X3_CAMPO )
Local nTamFilial    := GCPTamSXG("033",2)
Local nTamProdut    := GCPTamSXG("030",2)
Local nTamCliFor    := GCPTamSXG("001",2)
Local nTamLoja      := GCPTamSXG("002",2)

cTexto  += 'Inicio da Atualizacao do SX3' + CRLF + CRLF

aEstrut := { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
             "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
             "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
             "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"	  }

// Campos do SX3 a terem copiados o X3_USADO e X3_RESERV
aSX3Copia := {	{"CT5_FILIAL"}, {"A1_NOME"}, {"CT5_HIST"}, {"CT1_DESC05"}, {"CTS_CTASUP"}, {"C1_PRECO"}  }

SX3->( DbSetOrder(2) )
For nI := 1 to Len( aSX3Copia )
	SX3->( DbSeek(aSX3Copia[nI,1]) )
	Aadd( aSX3Copia[nI], SX3->X3_USADO )
	Aadd( aSX3Copia[nI], SX3->X3_RESERV )
Next

//
// Tabela CO1
//               

aAdd( aSX3, {'CO1','01','CO1_FILIAL','C',nTamFilial,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal','Branch of the System','@!','',aSX3Copia[01][02],'','',1,	aSX3Copia[01][03],'','','S','N','','','','','','','','','','','033','',''} )
aAdd( aSX3, {'CO1','02','CO1_CODEDT','C',15,0,'Cod. Edital','Cod. Edital','Cod. Edital','Codigo do Edital','Codigo do Edital','Codigo do Edital','@!','NaoVazio() .And. ExistChav("CO1",M->CO1_CODEDT)',aSX3Copia[02][02],'','',0,	aSX3Copia[02][03],'','','S','S','A','R','€','','','','','','INCLUI','','','',''} )
aAdd( aSX3, {'CO1','03','CO1_NUMPRO','C',15,0,'Nr. Processo','Nr. Processo','Nr. Processo','Numero Processo','Numero Processo','Numero Processo','@!R XXXXXXXXXXX/XXXX','M->CO1_NUMPRO:= Replicate("0",15-Len(AllTrim(M->CO1_NUMPRO))) + M->CO1_NUMPRO',aSX3Copia[02][02],'','',0,	aSX3Copia[02][03],'','','S','S','A','R','€','NaoVazio() .And. ExistChav("CO1",M->CO1_CODEDT+M->CO1_NUMPRO)','','','','','INCLUI','','','',''} )
aAdd( aSX3, {'CO1','04','CO1_ETAPA','C',2,0,'Etapa Edital','Etapa Edital','Etapa Edital','Etapa Licitacao','Etapa Licitacao','Etapa Licitacao','@!','ExistCpo("SX5","LE"+M->CO1_ETAPA)',aSX3Copia[02][02],'"ED"','LE',0,	aSX3Copia[02][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','05','CO1_DESETA','C',30,0,'Desc. Etapa','Desc. Etapa','Desc. Etapa','Descricao da Etapa','Descricao da Etapa','Descricao da Etapa','@!','',aSX3Copia[03][02],'Tabela("LE",M->CO1_ETAPA,.F.)','',0,	aSX3Copia[03][03],'','','S','S','V','V','','','','','','','','Tabela("LE",CO1->CO1_ETAPA,.F.)','','',''} )
aAdd( aSX3, {'CO1','06','CO1_VERSAO','C',3,0,'Versao','Versao','Versao','Versao do Edital','Versao do Edital','Versao do Edital','999','',aSX3Copia[02][02],'"1"','',0,	aSX3Copia[02][03],'','','S','N','V','R','','','','','','','.F.','','','',''} )
aAdd( aSX3, {'CO1','07','CO1_DTABER','D',8,0,'Dt. Abertura','Dt. Abertura','Dt. Abertura','Data de Abertura','Data de Abertura','Data de Abertura','@D','',aSX3Copia[02][02],'','',0,	aSX3Copia[02][03],'','','S','S','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','08','CO1_HRABER','C',5,0,'Hr. Abertura','Hr. Abertura','Hr. Abertura','Hora da Abertura','Hora da Abertura','Hora da Abertura','@R 99:99','GCP02Hr()',aSX3Copia[02][02],'','',0,	aSX3Copia[02][03],'','','S','S','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','09','CO1_MODALI','C',2,0,'Modalidade','Modalidade','Modalidade','Modalidade','Modalidade','Modalidade','@!','ExistCpo("SX5","LF"+M->CO1_MODALID) .And. GCP02VldMod()',aSX3Copia[02][02],'','LF',0,	aSX3Copia[02][03],'','S','S','N','A','R','€','','','','','','INCLUI','','','',''} )
aAdd( aSX3, {'CO1','10','CO1_DESMOD','C',50,0,'Desc.Modalid','Desc.Modalid','Desc.Modalid','Descricao Modalidade','Descricao Modalidade','Descricao Modalidade','@!','',aSX3Copia[03][02],'Tabela("LF",M->CO1_MODALID,.F.)','',0,aSX3Copia[03][03],'','','S','S','V','V','','','','','','','','Tabela("LF",CO1->CO1_MODALID,.F.)','','',''} )
aAdd( aSX3, {'CO1','11','CO1_PRAZO','N',5,0,'Prazo Vigenc','Prazo Vigenc','Prazo Vigenc','Prazo Vigencia','Prazo Vigencia','Prazo Vigencia','@E 99,999','',aSX3Copia[02][02],'','',0,	aSX3Copia[02][03],'','','S','S','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','12','CO1_TPPRAZ','C',1,0,'Tipo Prazo','Tipo Prazo','Tipo Prazo','Tipo Prazo','Tipo Prazo','Tipo Prazo','@!','Pertence("12")',aSX3Copia[02][02],'"2"','',0,	aSX3Copia[02][03],'','','S','S','A','R','','','1=Dia;2=Mes','1=Dia;2=Mes','1=Dia;2=Mes','','','','','',''} )
aAdd( aSX3, {'CO1','13','CO1_DTPUBL','D',8,0,'Dt. Public.','Dt. Public.','Dt. Public.','Data Publicacao','Data Publicacao','Data Publicacao','@D','Vazio() .Or. (M->CO1_DTPUBL >= M->CO1_DTABER)',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','S','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','14','CO1_TPAPR1','C',1,0,'Tip. Aprov.1','Tip. Aprov.1','Tip. Aprov.1','Tipo Aprovador 1','Tipo Aprovador 1','Tipo Aprovador 1','@!','Pertence("12") .And. GCP02TF31()',aSX3Copia[03][02],'"1"','',0,	Chr(254) + Chr(65),'','S','S','S','A','R','','','1=Interno;2=Externo','1=Interno;2=Externo','1=Interno;2=Externo','','','','','',''} )
aAdd( aSX3, {'CO1','15','CO1_APROV1','C',6,0,'Aprovador 1','Aprovador 1','Aprovador 1','Aprovador 1','Aprovador 1','Aprovador 1','@!','Vazio() .Or. IIf(M->CO1_TPAPR1=="1",UsrExist(M->CO1_APROV1),ExistCpo("CO5",M->CO1_APROV1))',aSX3Copia[03][02],'','_CO5',0,	aSX3Copia[03][03],'','','S','S','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','16','CO1_TPAPR2','C',1,0,'Tip. Aprov.2','Tip. Aprov.2','Tip. Aprov.2','Tipo Aprovador 2','Tipo Aprovador 2','Tipo Aprovador 2','@!','Pertence("12") .And. GCP02TF31()',aSX3Copia[03][02],'"1"','',0,	Chr(254) + Chr(65),'','S','S','S','A','R','','','1=Interno;2=Externo','1=Interno;2=Externo','1=Interno;2=Externo','','','','','',''} )
aAdd( aSX3, {'CO1','17','CO1_APROV2','C',6,0,'Aprovador 2','Aprovador 2','Aprovador 2','Aprovador 2','Aprovador 2','Aprovador 2','@!','Vazio() .Or. IIf(M->CO1_TPAPR2=="1",UsrExist(M->CO1_APROV2),ExistCpo("CO5",M->CO1_APROV2))',aSX3Copia[03][02],'','_CO5',0,	aSX3Copia[03][03],'','','S','S','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','18','CO1_COMISS','C',1,0,'Comissao','Comissao','Comissao','Comissao','Comissao','Comissao','@!','Pertence("SN")',aSX3Copia[03][02],'"N"','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','S=Sim;N=Nao','S=Sim;N=Nao','S=Sim;N=Nao','','','','','',''} )
aAdd( aSX3, {'CO1','19','CO1_RD'    ,'C',1,0,'Reuniao Dir.','Reuniao Dir.','Reuniao Dir.','Reuniao Diretoria','Reuniao Diretoria'  ,'Reuniao Diretoria','@!','Pertence("SN")',aSX3Copia[03][02],'"N"','',0,	aSX3Copia[03][03],'','','S','N','A','R','','','S=Sim;N=Nao','S=Sim;N=Nao','S=Sim;N=Nao','','INCLUI','','','',''} )
aAdd( aSX3, {'CO1','20','CO1_TIPO','C',2,0,'Tipo Modalid','Tipo Modalid','Tipo Modalid','Tipo Modalidade','Tipo Licitacao','Tipo Licitacao','@!','ExistCpo("SX5","LG"+M->CO1_TIPO)',aSX3Copia[03][02],'','LG',0,	aSX3Copia[03][03],'','S','S','N','A','R','','','','','','','INCLUI','','','',''} )
aAdd( aSX3, {'CO1','21','CO1_DESTIP','C',25,0,'Descr.Tipo','Dessc.Tipo','Dessc.Tipo','Descricao Tipo','Descricao Tipo','Descricao Tipo','@!','GCP02VldTp()',aSX3Copia[03][02],'Tabela("LG",M->CO1_TIPO,.F.)','',0,	Chr(254) + Chr(65),'','','S','S','V','V','','','','','','','','Tabela("LG",CO1->CO1_TIPO,.F.)','','',''} )
aAdd( aSX3, {'CO1','22','CO1_PREQUA','C',1,0,'Pre-Qualif.','Pre-Qualif.','Pre-Qualif.','Pre-Qualificado','Pre-Qualificado','Pre-Qualificado','@!','Pertence("SN")',aSX3Copia[03][02],'"N"','',0,	aSX3Copia[03][03],'','','S','S','V','R','','','S=Sim;N=Nao','S=Sim;N=Nao','S=Sim;N=Nao','','','','','',''} )
aAdd( aSX3, {'CO1','23','CO1_PASSO','C',2,0,'Passo','Passo','Passo','Passo da aprovacao','Passo da aprovacao','Passo da aprovacao','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','24','CO1_CAUCAO','C',1,0,'Caucao/Part','Caucao/Part','Caucao/Part','Exige caucao participacao','Exige caucao participacao','Exige caucao participacao','@!','Pertence("SN")',aSX3Copia[03][02],'"N"','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','S=Sim;N=Nao','S=Sim;N=Nao','S=Sim;N=Nao','','','','','',''} )
aAdd( aSX3, {'CO1','25','CO1_CONTRA','C',1,0,'Caucao/Contr','Caucao/Contr','Caucao/Contr','Exige caucao p/ contrato','Exige caucao p/ contrato','Exige caucao p/ contrato','@!','Pertence("SN")',aSX3Copia[03][02],'"N"','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','S=Sim;N=Nao','S=Sim;N=Nao','S=Sim;N=Nao','','','','','',''} )
aAdd( aSX3, {'CO1','26','CO1_RUBRIC','C',1,0,'Rubrica','Rubrica','Rubrica','Rubrica do Juridico','Rubrica do Juridico','Rubrica do Juridico','@!','Pertence("SN")',aSX3Copia[03][02],'"N"','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','S=Sim;N=Nao','S=Sim;N=Nao','S=Sim;N=Nao','','','','','',''} )
aAdd( aSX3, {'CO1','27','CO1_DTCOMI','D',8,0,'Dt. Comissao','Dt. Comissao','Dt. Comissao','Data Indicacao Comissao','Data Indicacao Comissao','Data Indicacao Comissao','@D','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','28','CO1_DTRUBR','D',8,0,'Dt. Rubrica','Dt. Rubrica','Dt. Rubrica','Data da Rubrica','Data da Rubrica','Data da Rubrica','@D','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','29','CO1_DTAPRO','D',8,0,'Dt. Aprov.','Dt. Aprov.','Dt. Aprov.','Data da Aprovacao','Data da Aprovacao','Data da Aprovacao','@D','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','30','CO1_VLCAUC','N',14,2,'Vl. Cauc/Par','Vl. Cauc/Par','Vl. Cauc/Par','Valor caucao participacao','Valor caucao participacao','Valor caucao participacao','@E 99,999,999,999.99','Positivo()',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','31','CO1_VLCCON','N',14,2,'Vl. Cauc/Con','Vl. Cauc/Con','Vl. Cauc/Con','Valor caucao p/ contrato','Valor caucao p/ contrato','Valor caucao p/ contrato','@E 99,999,999,999.99','Positivo()',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','32','CO1_CC','C',9,0,'Centro Custo','Centro Custo','Centro Custo','Centro de custo','Centro de custo','Centro de custo','','',aSX3Copia[03][02],'','CTT',0,	aSX3Copia[03][03],'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','33','CO1_CLAVLR','C',9,0,'Classe Vlr','Classe Vlr','Classe Vlr','Classe de Valor','Classe de Valor','Classe de Valor','','ExistCpo("CTH")',aSX3Copia[03][02],'','CTH',0,	aSX3Copia[03][03],'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','34','CO1_ITEMCO','C',9,0,'Item Conta','Item Conta','Item Conta','Item Conta','Item Conta','Item Conta','','ExistCpo("CTD")',aSX3Copia[03][02],'','CTD',0,	aSX3Copia[03][03],'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','35','CO1_DIRET','C',3,0,'Diretoria','Diretoria','Diretoria','Diretoria','Diretoria','Diretoria','@!','ExistCpo("SX5","LJ"+M->CO1_DIRET)',aSX3Copia[03][02],'','LJ',0,	aSX3Copia[03][03],'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','36','CO1_DTEDIT','D', 8, 0, 'Dt. Edital'  , 'Dt. Edital'  , 'Dt. Edital'  , 'Dt. Abertura do Edital' , 'Dt. Abertura do Edital' , 'Dt. Abertura do Edital', '@D', ''       , aSX3Copia[03][02], '', '', 0				, aSX3Copia[03][03] , '', '', 'U', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', ''} )
aAdd( aSX3, {'CO1','37','CO1_HREDIT','C', 5, 0, 'Hr. Edital'  , 'Hr. Edital'  , 'Hr. Edital'  , 'Hr. Abertura do Edital' , 'Hr. Abertura do Edital' , 'Hr. Abertura do Edital', '@R 99:99', 'GCP02Hr()' , aSX3Copia[03][02], '', '', 0				, aSX3Copia[03][03] , '', '', 'U', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', ''} )
aAdd( aSX3, {'CO1','38','CO1_OBS1'  ,'M',10, 0, 'Observacao 1', 'Observacao 1', 'Observacao 1', 'Observacao 1'           , 'Observacao 1', 'Observacao 1', '', ''                              , aSX3Copia[03][02], 'MSMM(CO1_CODEDT)', '', 0, aSX3Copia[03][03] , '', '', 'U', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', ''} )
aAdd( aSX3, {'CO1','39','CO1_DTADJU','D', 8, 0, 'Dt. Adjudica', 'Dt. Adjudica', 'Dt. Adjudica', 'Data Adjudicacao'       , 'Data Adjudicacao', 'Data Adjudicacao', '@D', ''                    , aSX3Copia[03][02], '', '', 0				, aSX3Copia[03][03] , '', '', 'U', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', ''} )
aAdd( aSX3, {'CO1','40','CO1_VALREQ','C', 1, 0, 'Val Requisit', 'Val Requisit', 'Val Requisit', 'Validacao Requisitante' , 'Validacao Requisitante', 'Validacao Requisitante', '', ''          , aSX3Copia[03][02], '"N"', '', 0				, aSX3Copia[03][03] , '', '', 'U', 'N', 'V', 'R', '', '', 'S=Sim;N=Nao', '', '', '', '', '', '', '', ''} )
aAdd( aSX3, {'CO1','41','CO1_DVLREQ','D', 8, 0, 'Dt. Val. Req', 'Dt. Val. Req', 'Dt. Val. Req', 'Dt. Valid. Requisitante', 'Dt. Valid. Requisitante', 'Dt. Valid. Requisitante', '@D', ''      , aSX3Copia[03][02], '', '', 0				, aSX3Copia[03][03] , '', '', 'U', 'N', 'V', 'R', '', '', '', '', '', '', '', '', '', '', ''} )
aAdd( aSX3, {'CO1','42','CO1_DTRATI','D', 8, 0, 'Dt. Ratifico', 'Dt. Ratifico', 'Dt. Ratifico', 'Dt. Public. Ratifico'   , 'Dt. Public. Ratifico'   , 'Dt. Public. Ratifico'   , '@D', ''      , aSX3Copia[03][02], '', '', 0				, aSX3Copia[03][03] , '', '', 'U', 'N', 'V', 'R', '', '', '', '', '', '', '', '', '', '', ''} )
aAdd( aSX3, {'CO1','43','CO1_DTEXTR','D', 8, 0, 'Dt. Extrato' , 'Dt. Extrato' , 'Dt. Extrato' , 'Dt. Public. Extrato'    , 'Dt. Public. Extrato'    , 'Dt. Public. Extrato'    , '@D', ''      , aSX3Copia[03][02], '', '', 0				, aSX3Copia[03][03] , '', '', 'U', 'N', 'V', 'R', '', '', '', '', '', '', '', '', '', '', ''} )
aAdd( aSX3, {'CO1','44','CO1_DTATA' ,'D', 8, 0, 'Dt. Ata Reg' , 'Dt. Ata Reg' , 'Dt. Ata Reg' , 'Dt. Ata Registro Preço' , 'Dt. Ata Registro Preço' , 'Dt. Ata Registro Preço' , '@D', ''      , aSX3Copia[03][02], '', '', 0				, aSX3Copia[03][03] , '', '', 'U', 'N', 'V', 'R', '', '', '', '', '', '', '', '', '', '', ''} )
aAdd( aSX3, {'CO1','45','CO1_TECPRE','C',1,0,'Téc. e preço','Téc. e preço','Téc. e preço','Foi técnica de preço?','Foi técnica de preço?','Foi técnica de preço?','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )                             
aAdd( aSX3, {'CO1','46','CO1_ESPECI','C',1,0,'Especie Edital','Especie Edital','Especie Edital','Especie do Edital','Especie do Edital','Especie do Edital','@!','Pertence("123")',aSX3Copia[02][02],'"2"','',0,	aSX3Copia[02][03],'','','S','S','A','R','','','1=Obras e Servicos de Engenharia;2=Compras e Outros;3=Alienações de Bens','1=Obras e Servicos de Engenharia;2=Compras e Outros;3=Alienações de Bens','1=Obras e Servicos de Engenharia;2=Compras e Outros;3=Alienações de Bens','','','','','',''} )
aAdd( aSX3, {'CO1','47','CO1_REGRA','C',3,0,'Regra','Regra','Regra','Regra','Regra','Regra','@!','ExistCpo("CO0",M->CO1_REGRA)',aSX3Copia[02][02],'"001"','CO0',0,	aSX3Copia[02][03],'','S','S','N','A','R','€','','','','','','INCLUI','','','',''} )
aAdd( aSX3, {'CO1','48','CO1_DSCRGR','C',50,0,'Desc.Regra','Desc.Regra','Desc.Regra','Descricao Regra','Descricao Regra','Descricao Regra','@!','',aSX3Copia[03][02],'IF(INCLUI,"",POSICIONE( "CO0", 1, XFILIAL( "CO0" ) + CO1->CO1_REGRA, "CO0_DSCRGR"))','',0,aSX3Copia[03][03],'','','S','S','V','V','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','49','CO1_SRP','C',1,0,'Reg. de Preço','Reg. de Preço','Reg. de Preço','Sistema de Registro de Preço','Sistema de Registro de Preço','Sistema de Registro de Preço','@!','Pertence("12")',aSX3Copia[03][02],'"2"','',0,	aSX3Copia[03][03],'','','S','N','A','R','','','1=Sim;2=Nao','1=Sim;2=Nao','1=Sim;2=Nao','','','','','',''} )
aAdd( aSX3, {'CO1','50','CO1_QTDSRP','N',3,0,'Qtd dias SRP','Qtd dias SRP','Qtd dias SRP','Quantidade de dias do SRP','Quantidade de dias do SRP','Quantidade de dias do SRP','@E 999','ValDiaSRP()',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','S','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','51','CO1_DTSRP','D',8,0,'Dt. SRP','Dt. SRP','Dt. SRP','Data do Sistema de Registro de Preço','Data do Sistema de Registro de Preço','Data do Sistema de Registro de Preço','@D','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','52','CO1_BKPASS','C',2,0,'Bkp Passo','Bkp Passo','Bkp Passo','Backup do Passo da aprovacao','Backup do Passo da aprovacao','Backup do Passo da aprovacao','@!','',aSX3Copia[01][02],'','',0,	aSX3Copia[01][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','53','CO1_BKETAP','C',2,0,'Bkp Etapa Edital','Bkp Etapa Edital','Bkp Etapa Edital','Backup da Etapa da Licitacao','Backup da Etapa da Licitacao','Backup da Etapa da Licitacao','@!','',aSX3Copia[01][02],'','',0,	aSX3Copia[01][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','54','CO1_SRPAUT','C',1,0,'Prorrog. SRP','Prorrog. SRP','Prorrog. SRP','Prorroga SRP','Prorroga SRP','Prorroga SRP','@!','Pertence("12")',aSX3Copia[03][02],'"2"','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','1=Sim;2=Nao','1=Sim;2=Nao','1=Sim;2=Nao','','','','','',''} )
aAdd( aSX3, {'CO1','55','CO1_DTSRPA','D',8,0,'Dt. Prorrog. SRP','Dt. Prorrog. SRP','Dt. Prorrog. SRP','Data da Prorrogação do SRP','Data da Autorização do SRP','Data da Autorização do SRP','@D','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','56','CO1_AVAL','C',1,0,'Avaliacao','Avaliacao','Avaliacao','Avaliacao','Avaliacao','Avaliacao','@!','Pertence("123")',aSX3Copia[02][02],'"1"','',0,	aSX3Copia[02][03],'','','S','S','A','R','','','1=Por Item;2=Por Lote;3=Por Edital','1=Por Item;2=Por Lote;3=Por Edital','1=Por Item;2=Por Lote;3=Por Edital','','','','','',''} )
aAdd( aSX3, {'CO1','57','CO1_COPC','C',1,0,'Contrato/Ped','Contrato/Ped','Contrato/Ped','Contrato ou Pedido','Contrato ou Pedido','Contrato ou Pedido','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )                             
aAdd( aSX3, {'CO1','58','CO1_ENV'	,'C',1,0,'Envelope' ,'Envelope' ,'Envelope' ,'Envelope Documentacao','Envelope Documentacao','Envelope Documentacao','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"N"','',0 ,Chr(254) + Chr(192) ,'' ,'' ,'U' ,'N' ,'V' ,'R' ,'' ,'' ,'S=Sim;N=Nao' ,'S=Sim;N=Nao' ,'S=Sim;N=Nao' ,'' ,'' ,'' ,'' ,'' ,'' } )
aAdd( aSX3, {'CO1','59','CO1_DTENV'	,'D',8,0,'Data Envelop' ,'Data Envelop' ,'Data Envelop' ,'Data Envelope' ,'Data Envelope' ,'Data Envelope' ,'@D','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0 ,Chr(254) + Chr(192) ,'','','U','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','60','CO1_TEC'	,'C',1,0,'Prop Tecnica','Prop Tecnica','Prop Tecnica','Proposta Tecnica','Proposta Tecnica','Proposta Tecnica','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"N"','',0,Chr(254) + Chr(192) ,'','','U','N','V','R','','','S=Sim;N=Nao','S=Sim;N=Nao','S=Sim;N=Nao','','','','','',''} )
aAdd( aSX3, {'CO1','61','CO1_DTTEC'	,'D',8,0,'Data Tecnica','Data Tecnica','Data Tecnica','Data Proposta Tecnica','Data Proposta Tecnica','Data Proposta Tecnica','@D','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,Chr(254) + Chr(192),'','','U','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','62','CO1_COM'	,'C',1,0,'Prop Comer','Prop Comer','Prop Comer','Proposta Comercial','Proposta Comercial','Proposta Comercial','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'"N"','',0,Chr(254) + Chr(192),'','','U','N','V','R','','','S=Sim;N=Nao','S=Sim;N=Nao','S=Sim;N=Nao','','','','','',''} )
aAdd( aSX3, {'CO1','63','CO1_DTCOM'	,'D',8,0,'Dt Comercial','Dt Comercial','Dt Comercial','Data Proposta Comercial','Data Proposta Comercial','Data Proposta Comercial','@D','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,Chr(254) + Chr(192),'','','U','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','64','CO1_REMAN','L',1,0,'Remanescente','Remanescente','Remanescente','Edital Remanescente','Edital Remanescente','Edital Remanescente','','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'.F.','',0,Chr(254) + Chr(192),'','','U','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','65','CO1_OPANTE','C',2,0,'Opr Anterior','Opr Anterior','Opr Anterior','Operacao Anterior','Operacao Anterior','Operacao Anterior','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,Chr(254) + Chr(192),'','','U','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO1','66','CO1_REFORM','C',1,0,'Reforma?','Reforma?','Reforma?','Reforma de Edifício ou Equipamentos?','Reforma de Edifício ou Equipamentos?','Reforma de Edifício ou Equipamentos?','','Pertence("12")',aSX3Copia[02][02],'"2"','',0,	aSX3Copia[02][03],'','','S','S','A','R','','','1=Sim;2=Não','1=Si;2=No','1=Yes;2=No','','','','','',''} )
aAdd( aSX3, {'CO1','67','CO1_INVFAS','L',1,0,'Inv Fase','Inv Fase','Inv Fase','Inversao de Fase','Inversao de Fase','Inversao de Fase','','',aSX3Copia[01][02],'','',0,aSX3Copia[01][03],'','','S','N','V','R','','','','','','','','','','',''})
//
// Tabela CO2
//
aAdd( aSX3, {'CO2','01','CO2_FILIAL','C',nTamFilial,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal','Branch of the System','@!','',aSX3Copia[01][02],'','',1,aSX3Copia[01][03],'','','S','N','','','','','','','','','','','033','',''} )
aAdd( aSX3, {'CO2','02','CO2_CODEDT','C',15,0,'Cod. Edital','Cod. Edital','Cod. Edital','Codigo do Edital','Codigo do Edital','Codigo do Edital','@!','EXISTCPO("CO1",M->CO2_CODEDT)',aSX3Copia[02][02],'','',0,aSX3Copia[02][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO2','03','CO2_NUMPRO','C',15,0,'Num.Processo','Num.Processo','Num.Processo','Numero do Processo','Numero do Processo','Numero do Processo','@!','',aSX3Copia[02][02],'','',0,aSX3Copia[02][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO2','04','CO2_ITEM'	,'C',6,0,'Item','Item','Item','Item','Item','Item','@!','',aSX3Copia[02][02],'','',0,aSX3Copia[02][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO2','05','CO2_CODPRO','C',nTamProdut,0,'Cod.Produto','Cod.Produto','Cod.Produto','Codigo Produto','Codigo Produto','Codigo Produto','@!','ExistCpo("SB1") .And. GCP02VldPro()',aSX3Copia[02][02],'','SB1',0,aSX3Copia[02][03],'','S','S','N','A','R','€','','','','','','','','030','',''} )
aAdd( aSX3, {'CO2','06','CO2_QUANT'	,'N',12,2,'Quantidade','Quantidade','Quantidade','Quantidade','Quantidade','Quantidade','@E 999999999.99','Positivo()',aSX3Copia[02][02],'','',0,	aSX3Copia[02][03],'','','S','S','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO2','07','CO2_VLESTI','N',14,2,'Cons. Preço','Cons. Preço','Cons. Preço','Consulta de Preço','Consulta de Preço','Consulta de Preço','@E 99,999,999,999.99','Positivo()',aSX3Copia[02][02],'','',0,aSX3Copia[02][03],'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO2','08','CO2_DESCR'	,'C',200,0,'Descr.Produt','Descr.Produt','Descr.Produt','Descricao do Produto','Descricao do Produto','Descricao do Produto','@!','',aSX3Copia[02][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','V','','','','','','','','','','',''} )
aAdd( aSX3, {'CO2','09','CO2_UM'	,'C',2,0,'UM','UM','UM','Unidade de Medida','Unidade de Medida','Unidade de Medida','@!','',aSX3Copia[02][02],'IF(INCLUI,"",POSICIONE( "SB1", 1, XFILIAL( "SB1" ) + CO2->CO2_CODPRO, "B1_UM"))','',0,	aSX3Copia[02][03],'','','S','N','V','V','','','','','','','','','','',''} )
aAdd( aSX3, {'CO2','10','CO2_ORIGEM','C',12,0,'Origem','Origem','Origem','Origem','Origem','Origem','@!','',aSX3Copia[04][02],'','',0,	aSX3Copia[04][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO2','11','CO2_FRACAS','C',1,0,'Revogado','Revogado','Revogado','Produto Revogado','Produto Revogado','Produto Revogado','@!','GCP02VldRev()',aSX3Copia[03][02],'"N"','',0,aSX3Copia[03][03],'','','S','N','A','R','','','S=Sim;N=Nao','S=Sim;N=Nao','S=Sim;N=Nao','','','','','',''} )
aAdd( aSX3, {'CO2','12','CO2_NUMSC','C',6,0,'Numero da SC','Numero da SC','Numero da SC','Numero da SC','Num. da Soli. de Compras','Num. da Soli. de Compras','@!','',aSX3Copia[03][02],'','',0,aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO2','13','CO2_ITEMSC','C',4,0 ,'Item da SC','Item da SC','Item da SC','Item da SC','Item da Soli. de Compras','Item da Soli. de Compras','@!','',aSX3Copia[03][02],'','',0,aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO2','14','CO2_OBS'   ,'C',10,0,'Observacao','Observacao','Observacao','Observacao','Observacao'              ,'Observacao'              ,''  ,'',aSX3Copia[03][02],'','',0,aSX3Copia[03][03],'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO2','15','CO2_REMAN' ,'L',1,0,'Remanescente','Remanescente','Remanescente','Remanescente','Remanescente'     ,'Remanescente'            ,''  ,'',aSX3Copia[03][02],'.F.','',0,	aSX3Copia[03][03],'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO2','16','CO2_LOTE' ,'C',8,0,'Lote','Lote','Lote','Lote','Lote','Lote','@!'  ,'',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','A','R','','','','','','','M->CO1_AVAL=="2"','','','',''} )
//
// Tabela CO3
//
aAdd( aSX3, {'CO3','01','CO3_FILIAL','C',nTamFilial,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal','Branch of the System','@!','',aSX3Copia[01][02],'','',1,	aSX3Copia[01][03],'','','S','N','','','','','','','','','','','033','',''} )
aAdd( aSX3, {'CO3','02','CO3_CODEDT','C',15,0,'Cod. Edital','Cod. Edital','Cod. Edital','Codigo Edital','Codigo Edital','Codigo Edital','@!','EXISTCPO("CO1",M->CO2_CODEDT)',aSX3Copia[02][02],'','',0,	aSX3Copia[02][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO3','03','CO3_NUMPRO','C',15,0,'Nr. Processo','Nr. Processo','Nr. Processo','Numero Processo','Numero Processo','Numero Processo','@!','',aSX3Copia[02][02],'','',0,	aSX3Copia[02][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO3','04','CO3_TIPO','C',1,0,'Tipo','Tipo','Tipo','Tipo do Participante','Tipo do Participante','Tipo do Participante','@!','Pertence("12")',aSX3Copia[02][02],'"2"','',0,	aSX3Copia[02][03],'','S','S','N','A','R','','','1=Pre-Fornecedor;2=Fornecedor','1=Pre-Fornecedor;2=Fornecedor','1=Pre-Fornecedor;2=Fornecedor','','','','','',''} )
aAdd( aSX3, {'CO3','05','CO3_ITEM'	,'C',6,0,'Item','Item','Item','Item','Item','Item','@!','',aSX3Copia[02][02],'','',0,aSX3Copia[02][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO3','06','CO3_CODIGO','C',nTamCliFor,0,'Codigo','Codigo','Codigo','Codigo do Participante','Codigo do Participante','Codigo do Participante','@!','GCP02VldFor()',aSX3Copia[02][02],'','_CO6',0,	aSX3Copia[02][03],'','','S','N','A','R','','','','','','','','','001','',''} )
aAdd( aSX3, {'CO3','07','CO3_LOJA','C',nTamLoja,0,'Loja','Loja','Loja','Loja do Participante','Loja do Participante','Loja do Participante','@!','GCP02VldFor()',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','S','S','N','A','R','','','','','','','GC02LjPart()','','002','',''} )
aAdd( aSX3, {'CO3','08','CO3_NOME','C',40,0,'Nome','Nome','Nome','Nome do Participante','Nome do Participante','Nome do Participante','@!','',aSX3Copia[02][02],'If(!INCLUI,Posicione("SA2",1,xFilial("SA2")+CO3->CO3_CODIGO+CO3->CO3_LOJA,"A2_NOME"),"")','',0,	aSX3Copia[02][03],'','','S','N','V','V','','','','','','','','','','',''} )
aAdd( aSX3, {'CO3','09','CO3_VLUNIT','N',14,2,'Valor Unit.','Valor Unit.','Valor Unit.','Valor Unitario','Valor Unitario','Valor Unitario','@E 99,999,999,999.99','Positivo()',aSX3Copia[06][02],'','',0,	aSX3Copia[06][03],'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO3','10','CO3_PRZENT','D', 8, 0, 'Dt. Entrega', 'Dt. Entrega', 'Dt. Entrega', 'Prazo de Entrega', 'Prazo de Entrega', 'Prazo de Entrega', '','ValPrzEnt()', aSX3Copia[03][02], '', '', 0, aSX3Copia[03][03] , '', '', 'U', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', ''} )
aAdd( aSX3, {'CO3','11','CO3_CLASS','C',1,0,'Classific.','Classific.','Classific.','Classificacao','Classificacao','Classificacao','@!','Pertence("1X")',aSX3Copia[03][02],'"X"','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','1=Ganhador;X=Nao Classificado','1=Ganhador;X=Nao Classificado','1=Ganhador;X=Nao Classificado','','','','','',''} )
aAdd( aSX3, {'CO3','12','CO3_CODPRO','C',nTamProdut,0,'Produto','Produto','Produto','Produto','Produto','Produto','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','S','V','R','','','','','','','','','030','',''} )
aAdd( aSX3, {'CO3','13','CO3_CLAANT','C',1,0,'Class. Anter','Class. Anter','Class. Anter','Classificacao Anterior','Classificacao Anterior','Classificacao Anterior','@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,Chr(147) + Chr(128),'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO3','14','CO3_LOTE','C',8,0,'Lote','Lote','Lote','Numero do Lote','Numero do Lote','Numero do Lote','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO3','15','CO3_RANK','C',3,0,'Ranking','Ranking','Ranking','Classificação do Ranking','Classificação do Ranking','Classificação do Ranking','999','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO3','16','CO3_OBS' ,'M',10,0,'Justifica','Justifica','Justifica','Justifica o vencedor','Justifica o vencedor','Justifica o vencedor',''  ,'GCPJus()',aSX3Copia[03][02],'','',0,aSX3Copia[03][03],'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO3','17','CO3_REVOGA','C',1,0,'Revogado','Revogado','Revogado','Licitante Revogado','Licitante Revogado','Licitante Revogado','@!','Pertence("12")',aSX3Copia[03][02],'"2"','',0,aSX3Copia[03][03],'','','S','N','A','R','','','1=Sim;2=Nao','1=Sim;2=Nao','1=Sim;2=Nao','','','','','',''} )
aAdd( aSX3, {'CO3','18','CO3_LANCE','N',14,2,'Valor Lance','Valor Lance.','Valor Lance.','Valor Lance','Valor Lance','Valor Lance','@E 99,999,999,999.99','Positivo()',aSX3Copia[06][02],'','',0,	aSX3Copia[06][03],'','','S','N','V','R','','','','','','','','','','',''} )
//
// Tabela CO4
//   
aAdd( aSX3, {'CO4','01','CO4_FILIAL','C',nTamFilial,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal','Branch of the System','@!','',aSX3Copia[01][02],'','',1,	aSX3Copia[01][03],'','','S','N','','','','','','','','','','','033','',''} )
aAdd( aSX3, {'CO4','02','CO4_CODARE','C',9,0,'Cod. Area','Cod. Area','Cod. Area','Cod. Area','Cod. Area','Cod. Area','@!','(Vazio() .Or. ExistCpo("CTT")) .And. ExistChav("CO4")',aSX3Copia[02][02],'','CTT',0,	aSX3Copia[02][03],'','','S','S','A','R','€','','','','','','INCLUI','','','',''} )
aAdd( aSX3, {'CO4','03','CO4_DESCR','C',30,0,'Descr. Area','Descr. Area','Descr. Area','Descr. Area','Descr. Area','Descr. Area','@!','',aSX3Copia[02][02],'','',0,	aSX3Copia[02][03],'','','S','S','A','R','€','','','','','','','','','',''} )
aAdd( aSX3, {'CO4','04','CO4_USU1','C',6,0,'Reponsavel 1','Reponsavel 1','Reponsavel 1','Usuario Responsavel 1','Usuario Responsavel 1','Usuario Responsavel 1','@!','GCPA01VLRE()',aSX3Copia[02][02],'','USR',0,	aSX3Copia[02][03],'','S','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO4','05','CO4_NUSU1','C',15,0,'Nome Resp. 1','Nome Resp. 1','Nome Resp. 1','Nome Responsavel 1','Nome Responsavel 1','Nome Responsavel 1','@!','',aSX3Copia[03][02],'IIF(!INCLUI,UsrRetName(CO4->CO4_USU1),"")','',0,	aSX3Copia[03][03],'','','S','S','V','V','','','','','','','','UsrRetName(CO4->CO4_USU1)','','',''} )
aAdd( aSX3, {'CO4','06','CO4_USU2','C',6,0,'Reponsavel 2','Reponsavel 2','Reponsavel 2','Usuario Responsavel 2','Usuario Responsavel 2','Usuario Responsavel 2','@!','GCPA01VLRE()',aSX3Copia[03][02],'','USR',0,	aSX3Copia[03][03],'','S','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO4','07','CO4_NUSU2','C',15,0,'Nome Resp. 2','Nome Resp. 2','Nome Resp. 2','Nome Responsavel 2','Nome Responsavel 2','Nome Responsavel 2','@!','',aSX3Copia[03][02],'IIF(!INCLUI,UsrRetName(CO4->CO4_USU2),"")','',0,	aSX3Copia[03][03],'','','S','S','V','V','','','','','','','','UsrRetName(CO4->CO4_USU2)','','',''} )
aAdd( aSX3, {'CO4','08','CO4_ETAPAS','C',62,0,'Etapas','Etapas','Etapas','Etapas','Etapas','Etapas','@!','GCP01VLD()',aSX3Copia[02][02],'','_CO4',0,	aSX3Copia[02][03],'','','S','N','A','R','','','','','','','','','','',''} )
//
// Tabela CO5
//

aAdd( aSX3, {'CO5','01','CO5_FILIAL','C',nTamFilial,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal','Branch of the System','@!','',aSX3Copia[01][02],'','',1,	aSX3Copia[01][03],'','','S','N','','','','','','','','','','','033','',''} )
aAdd( aSX3, {'CO5','02','CO5_CODIGO','C',6,0,'Codigo','Codigo','Codigo','Codigo do Aprovador','Codigo do Aprovador','Codigo do Aprovador','@!','ExistChav("CO5")',aSX3Copia[02][02],'','',0,	aSX3Copia[02][03],'','','S','S','A','R','','','','','','','INCLUI','','','',''} )
aAdd( aSX3, {'CO5','03','CO5_NOME','C',30,0,'Nome','Nome','Nome','Nome do Aprovador','Nome do Aprovador','Nome do Aprovador','@!','',aSX3Copia[02][02],'','',0,	aSX3Copia[02][03],'','','S','S','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO5','04','CO5_CODARE','C',9,0,'Cod. Area','Cod. Area','Cod. Area','Codigo da Area','Codigo da Area','Codigo da Area','@!','ExistCpo("CO4",M->CO5_CODARE)',aSX3Copia[02][02],'','CO4',0,	aSX3Copia[02][03],'','','S','S','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO5','05','CO5_NOMARE','C',30,0,'Nome Area','Nome Area','Nome Area','Nome Area','Nome Area','Nome Area','@!','',aSX3Copia[03][02],'If(INCLUI,"",Posicione("CO4",1,xFilial("CO4")+CO5->CO5_CODARE,"CO4_DESCR"))','',0,	aSX3Copia[03][03],'','','S','S','V','V','','','','','','','','Posicione("CO4",1,xFilial("CO4")+CO5->CO5_CODARE,"CO4_DESCR")','','',''} )
aAdd( aSX3, {'CO5','06','CO5_VLRMIN','N',14,2,'Valor Minimo','Valor Minimo','Valor Minimo','Valor Minimo','Valor Minimo','Valor Minimo','@E 99,999,999,999.99','Positivo()',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO5','07','CO5_VLRMAX','N',14,2,'Valor Maximo','Valor Maximo','Valor Maximo','Valor Maximo','Valor Maximo','Valor Maximo','@E 99,999,999,999.99','Positivo()',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO5','08','CO5_LIMITE','N',14,2,'Limite Aprov','Limite Aprov','Limite Aprov','Limite Aprovacao','Limite Aprovacao','Limite Aprovacao','@E 99,999,999,999.99','Positivo()',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO5','09','CO5_TPLIM','C',1,0,'Tipo Limite','Tipo Limite','Tipo Limite','Tipo Limite','Tipo Limite','Tipo Limite','@!','Pertence("DSQM")',aSX3Copia[03][02],'"D"','',0,	aSX3Copia[03][03],'','','S','N','A','R','','','D=Diario;S=Semanal;Q=Quinzenal;M=Mensal','D=Diario;S=Semanal;Q=Quinzenal;M=Mensal','D=Diario;S=Semanal;Q=Quinzenal;M=Mensal','','','','','',''} )
//
// Tabela CO6
//
aAdd( aSX3, {'CO6','01','CO6_FILIAL','C',nTamFilial,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal','Branch of the System','@!','',aSX3Copia[01][02],'','',1,	aSX3Copia[01][03],'','','S','N','','','','','','','','','','','033','',''} )
aAdd( aSX3, {'CO6','02','CO6_CODIGO','C',nTamCliFor,0,'Codigo','Codigo','Codigo','Codigo Pre Participante','Codigo Pre Participante','Codigo Pre Participante','@!','ExistChav("CO6")',aSX3Copia[02][02],'','',0,	aSX3Copia[02][03],'','','S','S','A','R','','','','','','','INCLUI','','001','',''} )
aAdd( aSX3, {'CO6','03','CO6_TIPO','C',1,0,'Tipo','Tipo','Tipo','Tipo de Participante','Tipo de Participante','Tipo de Participante','@!','PERTENCE("CF") .AND. GCPA03VAL(M->CO6_CNPJ,M->CO6_TIPO)',aSX3Copia[02][02],'"F"','',0,	aSX3Copia[02][03],'','','S','S','A','R','','','C=Cliente; F=Fornecedor','C=Cliente; F=Fornecedor','C=Cliente; F=Fornecedor','','INCLUI','','','',''} )
aAdd( aSX3, {'CO6','04','CO6_NOME','C',40,0,'Nome','Nome','Nome','Nome do Pre Participante','Nome do Pre Participante','Nome do Pre Participante','@!','',aSX3Copia[02][02],'','',0,	aSX3Copia[02][03],'','','S','S','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO6','05','CO6_TEL','C',10,0,'Telefone','Telefone','Telefone','Telefone','Telefone','Telefone','@R 9999-9999','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO6','06','CO6_CONTAT','C',15,0,'Contato','Contato','Contato','Contato','Contato','Contato','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO6','07','CO6_END','C',40,0,'Endereco','Endereco','Endereco','Endereco','Endereco','Endereco','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO6','08','CO6_BAIRRO','C',20,0,'Bairro','Bairro','Bairro','Bairro','Bairro','Bairro','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO6','09','CO6_MUN','C',15,0,'Municipio','Municipio','Municipio','Municipio','Municipio','Municipio','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO6','10','CO6_UF','C',2,0,'Estado','Estado','Estado','Estado','Estado','Estado','@!','ExistCpo("SX5","12"+M->CO6_UF)',aSX3Copia[03][02],'','12',0,	aSX3Copia[03][03],'','','S','N','A','R','','','','','','','','','010','',''} )
aAdd( aSX3, {'CO6','11','CO6_CEP','C',8,0,'CEP','CEP','CEP','CEP','CEP','CEP','@R 99999-999','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO6','12','CO6_EMAIL','C',30,0,'E-mail','E-mail','E-mail','E-mail','E-mail','E-mail','','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO6','13','CO6_CNPJ','C',14,0,'CNPJ/CPF','CNPJ/CPF','CNPJ/CPF','CNPJ/CPF','CNPJ/CPF','CNPJ/CPF','@R 99.999.999/9999-99','VAZIO() .OR. Cgc(M->CO6_CNPJ) .AND. GCPA03VAL(M->CO6_CNPJ,M->CO6_TIPO)',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO6','14','CO6_INSCR','C',18,0,'Ins. Estad.','Ins. Estad.','Ins. Estad.','Inscricao Estadual','Inscricao Estadual','Inscricao Estadual','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','A','R','','IE(M->CO6_INSCR,M->CO6_UF)','','','','','','','','',''} )
aAdd( aSX3, {'CO6','15','CO6_FORNEC','C',nTamCliFor,0,'Cod Cadastro','Cod Cadastro','Cod Cadastro','Codigo Cadastrado','Codigo Cadastrado','Codigo Cadastrado','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','001','',''} )
aAdd( aSX3, {'CO6','16','CO6_LOJFOR','C',nTamLoja,0,'Lj Cadastro','Lj Cadastro','Lj Cadastro','Loja Cadastro','Loja Cadastro','Loja Cadastro','@!','',aSX3Copia[02][02],'','',0,	aSX3Copia[02][03],'','','S','S','A','R','','','','','','','','','002','',''} )
//
// Tabela CO7
//
aAdd( aSX3, {'CO7','01','CO7_FILIAL','C',nTamFilial,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal','Branch of the System','@!','',aSX3Copia[01][02],'','',1,	aSX3Copia[01][03],'','','S','N','','','','','','','','','','','033','',''} )
aAdd( aSX3, {'CO7','02','CO7_CODEDT','C',15,0,'Cod. Edital','Cod. Edital','Cod. Edital','Codigo do Edital','Codigo do Edital','Codigo do Edital','@!','',aSX3Copia[02][02],'','',0,	aSX3Copia[02][03],'','','S','S','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO7','03','CO7_NUMPRO','C',15,0,'Nr. Processo','Nr. Processo','Nr. Processo','Numero Processo','Numero Processo','Numero Processo','@!','',aSX3Copia[02][02],'','',0,	aSX3Copia[02][03],'','','S','S','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO7','04','CO7_VERSAO','C',3,0,'Versao','Versao','Versao','Versao','Versao','Versao','999','',aSX3Copia[02][02],'','',0,	aSX3Copia[02][03],'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO7','05','CO7_SEQ','C',6,0,'Sequecial','Sequecial','Sequecial','Sequecial','Sequecial','Sequecial','@!','',aSX3Copia[02][02],'','',0,	aSX3Copia[02][03],'','','S','S','V','R','€','','','','','','','','','',''} )
aAdd( aSX3, {'CO7','06','CO7_DTMOV','D',8,0,'Dt Movimento','Dt Movimento','Dt Movimento','Data do Movimento','Data do Movimento','Data do Movimento','@D','',aSX3Copia[02][02],'','',0,	aSX3Copia[02][03],'','','S','S','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO7','07','CO7_HRMOV','C',8,0,'Hr Movimento','Hr Movimento','Hr Movimento','Hora do Movimento','Hora do Movimento','Hora do Movimento','@R 99:99:99','',aSX3Copia[02][02],'','',0,	aSX3Copia[02][03],'','','S','S','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO7','08','CO7_DTABER','D',8,0,'Dt. Abertura','Dt. Abertura','Dt. Abertura','Data da Abertura','Data da Abertura','Data da Abertura','@D','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO7','09','CO7_HRABER','C',5,0,'Hr. Abertura','Hr. Abertura','Hr. Abertura','Hora da Abertura','Hora da Abertura','Hora da Abertura','@R 99:99','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO7','10','CO7_CODUSU','C',6,0,'Cod Usuario','Cod Usuario','Cod Usuario','Codigo do Usuario','Codigo do Usuario','Codigo do Usuario','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO7','11','CO7_MOVANT','C',2,0,'Mov Anterior','Mov Anterior','Mov Anterior','Movimento Anterior','Movimento Anterior','Movimento Anterior','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO7','12','CO7_DESANT','C',50,0,'Desc Mov Ant','Desc Mov Ant','Desc Mov Ant','Descr Movimento Anterior','Descr Movimento Anterior','Descr Movimento Anterior','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','S','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO7','13','CO7_PASANT','C',2,0,'Passo Ant.','Passo Ant.','Passo Ant.','Passo Anterior','Passo Anterior','Passo Anterior','@!','',aSX3Copia[01][02],'','',0,	aSX3Copia[01][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO7','14','CO7_MOVATU','C',2,0,'Mov Atual','Mov Atual','Mov Atual','Movimento Atual','Movimento Atual','Movimento Atual','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','€','','','','','','','','','',''} )
aAdd( aSX3, {'CO7','15','CO7_DESATU','C',50,0,'Desc Atual','Desc Atual','Desc Atual','Descr Movimento Atual','Descr Movimento Atual','Descr Movimento Atual','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','S','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO7','16','CO7_PASATU','C',2,0,'Passo Atual','Passo Atual','Passo Atual','Passo atual','Passo atual','Passo atual','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO7','17','CO7_ACAO','M',10,0,'Acao','Acao','Acao','Acao','Acao','Acao','','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO7','18','CO7_CODAC','C',6,0,'Cod. Acao','Cod. Acao','Cod. Acao','Cod. Acao','Cod. Acao','Cod. Acao','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO7','19','CO7_OBS001','M',10, 0, 'Observacoes', 'Observacoes', 'Observacoes', 'Observacoes', 'Observacoes', 'Observacoes', '', '', aSX3Copia[03][02] , '', '', 0, aSX3Copia[03][03], '', '', 'U', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', ''} )
aAdd( aSX3, {'CO7','20','CO7_OBS002','M',10, 0, 'Observacoes', 'Observacoes', 'Observacoes', 'Observacoes', 'Observacoes', 'Observacoes', '', '', aSX3Copia[03][02] , '', '', 0, aSX3Copia[03][03], '', '', 'U', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', ''} )
aAdd( aSX3, {'CO7','21','CO7_OBS003','M',10, 0, 'Observacoes', 'Observacoes', 'Observacoes', 'Observacoes', 'Observacoes', 'Observacoes', '', '', aSX3Copia[03][02] , '', '', 0, aSX3Copia[03][03], '', '', 'U', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', ''} )
aAdd( aSX3, {'CO7','22','CO7_OBS004','M',10, 0, 'Observacoes', 'Observacoes', 'Observacoes', 'Observacoes', 'Observacoes', 'Observacoes', '', '', aSX3Copia[03][02] , '', '', 0, aSX3Copia[03][03], '', '', 'U', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', ''} )
aAdd( aSX3, {'CO7','23','CO7_OBS005','M',10, 0, 'Observacoes', 'Observacoes', 'Observacoes', 'Observacoes', 'Observacoes', 'Observacoes', '', '', aSX3Copia[03][02] , '', '', 0, aSX3Copia[03][03], '', '', 'U', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', ''} )
aAdd( aSX3, {'CO7','24','CO7_OBS006','M',10, 0, 'Observacoes', 'Observacoes', 'Observacoes', 'Observacoes', 'Observacoes', 'Observacoes', '', '', aSX3Copia[03][02] , '', '', 0, aSX3Copia[03][03], '', '', 'U', 'N', 'A', 'R', '', '', '', '', '', '', '', '', '', '', ''} )
//
// Tabela CO8
//
aAdd( aSX3, {'CO8','01','CO8_FILIAL','C',nTamFilial,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal','Branch of the System','@!','',aSX3Copia[01][02],'','',1,	aSX3Copia[01][03],'','','S','N','','','','','','','','','','','033','',''} )
aAdd( aSX3, {'CO8','02','CO8_MODALI','C',2,0,'Modalidade','Modalidade','Modalidade','Codigo da Modalidade','Codigo da Modalidade','Codigo da Modalidade','@!','ExistCpo("SX5","LF"+M->CO8_MODALID)',aSX3Copia[02][02],'','LF',0,	aSX3Copia[02][03],'','','S','S','A','R','','','','','','','INCLUI','','','',''} )
aAdd( aSX3, {'CO8','03','CO8_TIPO','C',2,0,'Tipo Prazo','Tipo Prazo','Tipo Prazo','Tipo de Prazo','Tipo de Prazo','Tipo de Prazo','@!','ExistCpo("SX5","LG"+M->CO8_TIPO) .AND. ExistChav("CO8",M->CO8_MODALID+M->CO8_TIPO)',aSX3Copia[03][02],'','LG',0,	aSX3Copia[03][03],'','S','S','S','A','R','€','','','','','','INCLUI','','','',''} )
aAdd( aSX3, {'CO8','04','CO8_DESCTP','C',30,0,'Descr. Tipo','Descr. Tipo','Descr. Tipo','Descricao do Tipo','Descricao do Tipo','Descricao do Tipo','@!','',aSX3Copia[03][02],'IF(INCLUI,"",Tabela("LG",CO8->CO8_TIPO,.F.))','',0,	aSX3Copia[03][03],'','S','S','S','V','R','','','','','','','','Tabela("LG",CO8->CO8_TIPO,.F.)','','',''} )
aAdd( aSX3, {'CO8','05','CO8_DIAS','N',4,0,'Dias','Dias','Dias','Quantidade de dias','Quantidade de dias','Quantidade de dias','@E 9999','POSITIVO()',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','S','A','R','','','','','','','','','','',''} )

//
// Tabela CO9
//

aAdd( aSX3, {'CO9','01','CO9_FILIAL','C',nTamFilial,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal','Branch of the System','@!','',aSX3Copia[01][02],'','',1,	aSX3Copia[01][03],'','','S','N','','','','','','','','','','','033','',''} )
aAdd( aSX3, {'CO9','02','CO9_CODEDT','C',15,0,'Cod. Edital','Cod. Edital','Cod. Edital','Codigo Edital','Codigo Edital','Codigo Edital','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','€','','','','','','','','','',''} )
aAdd( aSX3, {'CO9','03','CO9_NUMPRO','C',15,0,'Nr. Processo','Nr. Processo','Nr. Processo','Numero Processo','Numero Processo','Numero Processo','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CO9','04','CO9_ITEM','C',6,0,'Item','Item','Item','Item da Comissao','Item da Comissao','Item da Comissao','@!','',aSX3Copia[02][02],'','',0,	aSX3Copia[02][03],'','','S','N','V','R','€','','','','','','','','','',''} )
aAdd( aSX3, {'CO9','05','CO9_NOME','C',40,0,'Nome','Nome','Nome','Nome do Designado','Nome do Designado','Nome do Designado','@!','',aSX3Copia[02][02],'','',0,	aSX3Copia[02][03],'','','S','N','A','R','€','','','','','','','','','',''} )
aAdd( aSX3, {'CO9','06','CO9_EMAIL','C',40,0,'Email','Email','Email','Email do Designado','Email do Designado','Email do Designado','','',aSX3Copia[02][02],'','',0,	aSX3Copia[02][03],'','','S','N','A','R','€','','','','','','','','','',''} )

//
// Tabela COC
//

aAdd( aSX3, {'COC','01','COC_FILIAL','C',nTamFilial,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal','Branch of the System','@!','',aSX3Copia[01][02],'','',1,	aSX3Copia[01][03],'','','S','N','','','','','','','','','','','033','',''} )
aAdd( aSX3, {'COC','02','COC_CODEDT','C',15,0,'Cod. Edital','Cod. Edital','Cod. Edital','Codigo Edital','Codigo Edital','Codigo Edital','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','€','','','','','','','','','',''} )
aAdd( aSX3, {'COC','03','COC_NUMPRO','C',15,0,'Nr. Processo','Nr. Processo','Nr. Processo','Numero Processo','Numero Processo','Numero Processo','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'COC','04','COC_ITEMEDT','C',6,0,'Item','Item','Item','Item do Produto','Item do Produto','Item do Produto','@!','',aSX3Copia[02][02],'','',0,	aSX3Copia[02][03],'','','S','N','V','R','€','','','','','','','','','',''} )
aAdd( aSX3, {'COC','05','COC_CODPRO','C',nTamProdut,0,'Cod.Produto','Cod.Produto','Cod.Produto','Codigo Produto','Codigo Produto','Codigo Produto','@!','ExistCpo("SB1") .And. GCP02VldPro()',aSX3Copia[02][02],'','SB1',0,aSX3Copia[02][03],'','S','S','N','A','R','€','','','','','','','','030','',''} )
aAdd( aSX3, {'COC','06','COC_CODIGO','C',nTamCliFor,0,'Codigo','Codigo','Codigo','Codigo do Fornecedor','Codigo do Fornecedor','Codigo do Fornecedor','@!','GCPFor2()',aSX3Copia[02][02],'','SA2',0,	aSX3Copia[02][03],'','','S','N','A','R','','','','','','','','','001','',''} )
aAdd( aSX3, {'COC','07','COC_LOJA','C',nTamLoja,0,'Loja','Loja','Loja','Loja do Fornecedor','Loja do Fornecedor','Loja do Fornecedor','@!','GCPFor2()',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','S','S','N','A','R','','','','','','','','','002','',''} )
aAdd( aSX3, {'COC','08','COC_NOME','C',40,0,'Nome','Nome','Nome','Nome do Fornecedor cotado','Nome do Fornecedor cotado','Nome do Fornecedor cotado','@!','',aSX3Copia[02][02],'If(!INCLUI,Posicione("SA2",1,xFilial("SA2")+COC->COC_CODIGO+COC->COC_LOJA,"A2_NOME"),"")','',0,	aSX3Copia[02][03],'','','S','N','V','V','','','','','','','','','','',''} )
aAdd( aSX3, {'COC','09','COC_PRECO','N',14,2,'Valor Unit.','Valor Unit.','Valor Unit.','Valor Unitario','Valor Unitario','Valor Unitario','@E 99,999,999,999.99','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'COC','10','COC_VLRCON','N',14,2,'Valor Cons.','Valor Cons.','Valor Cons.','Valor da Consulta','Valor da Consulta','Valor da Consulta','@E 99,999,999,999.99','Vazio()',aSX3Copia[02][02],'','',0,	aSX3Copia[02][03],'','','S','S','A','R','','','','','','','','','','',''} )
//
// Tabela CO0
//
aAdd( aSX3, {'CO0','01','CO0_FILIAL','C',nTamFilial,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal','Branch of the System','@!','',aSX3Copia[01][02],'','',1,	aSX3Copia[01][03],'','','S','N','','','','','','','','','','','033','',''} )
aAdd( aSX3, {'CO0','02','CO0_REGRA','C',3,0,'Regra','Regra','Regra','Regra','Regra','Regra','@!','ExistChav("CO0",M->CO0_REGRA)',aSX3Copia[02][02],'','',0,	aSX3Copia[02][03],'','S','S','S','A','R','€','','','','','','INCLUI','','','',''} )
aAdd( aSX3, {'CO0','03','CO0_DSCRGR','C',50,0,'Desc.Regra','Desc.Regra','Desc.Regra','Descricao Regra','Descricao Regra','Descricao Regra','@!','',aSX3Copia[03][02],'','',0,aSX3Copia[03][03],'','','S','S','A','R','','','','','','','','','','',''} )
//
// Tabela COD
//
aAdd( aSX3, {'COD','01','COD_FILIAL','C',nTamFilial,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal','Branch of the System','@!','',aSX3Copia[01][02],'','',1,	aSX3Copia[01][03],'','','S','N','','','','','','','','','','','033','',''} )
aAdd( aSX3, {'COD','02','COD_REGRA','C',3,0,'Regra','Regra','Regra','Regra','Regra','Regra','@!','',aSX3Copia[02][02],'"001"','',0,	aSX3Copia[02][03],'','S','S','N','A','R','€','','','','','','','','','',''} )
aAdd( aSX3, {'COD','03','COD_ESPECI','C',1,0,'Especie Edital','Especie Edital','Especie Edital','Especie do Edital','Especie do Edital','Especie do Edital','@!','',aSX3Copia[02][02],'GCPA017Ini(a,b,c)','',0,	aSX3Copia[02][03],'','','S','S','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'COD','04','COD_ITEM'	,'C',4,0,'Item','Item','Item','Item','Item','Item','@!','',aSX3Copia[02][02],'','',0,aSX3Copia[02][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'COD','05','COD_MODALI','C',2,0,'Modalidade','Modalidade','Modalidade','Modalidade','Modalidade','Modalidade','@!','ExistCpo("SX5","LF"+FwFldGet("COD_MODALI"))',aSX3Copia[02][02],'','LF',0,	aSX3Copia[02][03],'','S','S','N','A','R','€','','','','','','','','','',''} )
aAdd( aSX3, {'COD','06','COD_DESMOD','C',50,0,'Desc.Modalid','Desc.Modalid','Desc.Modalid','Descricao Modalidade','Descricao Modalidade','Descricao Modalidade','@!','',aSX3Copia[03][02],'Tabela("LF",COD->COD_MODALI,.F.)','',0,aSX3Copia[03][03],'','','S','S','V','V','','','','','','','','Tabela("LF",COD->COD_MODALI,.F.)','','',''} )
aAdd( aSX3, {'COD','07','COD_FXINI','N',14,2,'Faixa De','Faixa De','Faixa De','Faixa de Valor Inicial','Faixa de Valor Inicial','Faixa de Valor Inicial','@E 99,999,999,999.99','Positivo()',aSX3Copia[02][02],'','',0,aSX3Copia[02][03],'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'COD','08','COD_FXFIM','N',14,2,'Faixa Até','Faixa Até','Faixa Até','Faixa de Valor Final','Faixa de Valor Final','Faixa de Valor Final','@E 99,999,999,999.99','Positivo() .And. FwFldGet("COD_FXFIM")>FwFldGet("COD_FXINI")',aSX3Copia[02][02],'','',0,aSX3Copia[02][03],'','','S','N','A','R','','','','','','','','','','',''} )
aAdd( aSX3, {'COD','09','COD_FXEXC','N',14,2,'Exceção'     ,'Exceção'     ,'Exceção'     ,'Faixa de Valor Exceção','Faixa de Valor Exceção','Faixa de Valor Exceção','@E 99,999,999,999.99','Positivo()',aSX3Copia[03][02],'','',0,aSX3Copia[03][03],'','','S','N','A','R','','','','','','','','','','',''} )
//
// Tabela SC1
//
aAdd( aSX3, {'SC1',ProxSX3('SC1','C1_TPSC'),'C1_TPSC','C',1,0,'Tipo Solicit','Tipo Solicit','Tipo Solicit','Tipo de Solicitacao','Tipo de Solicitacao','Tipo de Solicitacao','','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','A','R','','','1=Normal;2=Licitacao','1=Normal;2=Licitacao','1=Normal;2=Licitacao','','INCLUI','','','',''} )
aAdd( aSX3, {'SC1',ProxSX3('SC1','C1_MODAL'),'C1_MODAL','C',2,0,'Modalidade','Modalidade','Modalidade','Modalidade','Modalidade','Modalidade','@!','ExistCpo("SX5","LF"+M->C1_MODAL)',aSX3Copia[03][02],'','LF',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'SC1',ProxSX3('SC1','C1_TPMOD'),'C1_TPMOD','C',2,0,'Tipo Modal','Tipo Modal','Tipo Modal','Tipo Modal','Tipo Modal','Tipo Modal','@!','ExistCpo("SX5","LG"+M->C1_TPMOD)',aSX3Copia[03][02],'','LG',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'SC1',ProxSX3('SC1','C1_CODED'),'C1_CODED','C',15,0,'Cod. Edital','Cod. Edital','Cod. Edital','Codigo do Edital','Codigo do Edital','Codigo do Edital','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'SC1',ProxSX3('SC1','C1_NUMPR'),'C1_NUMPR','C',15,0,'Nr. Processo','Nr. Processo','Nr. Processo','Numero Processo','Numero Processo','Numero Processo','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
//
// Tabela SC5
//
aAdd( aSX3, {'SC5',ProxSX3('SC5','C5_CODED'),'C5_CODED','C',15,0,'Cod. Edital','Cod. Edital','Cod. Edital','Codigo do Edital','Codigo do Edital','Codigo do Edital','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'SC5',ProxSX3('SC5','C5_NUMPR'),'C5_NUMPR','C',15,0,'Nr. Processo','Nr. Processo','Nr. Processo','Numero Processo','Numero Processo','Numero Processo','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'SC5',ProxSX3('SC5','C5_RESREM'),'C5_RESREM','C',1,0,'Elim. Reman.','Elim. Reman.','Elim. Reman.','Eliminado por Remanescente','Eliminado por Remanescente','Eliminado por Remanescente','@!','',aSX3Copia[04][02],'','',0,	aSX3Copia[04][03],'','','S','N','V','R','','','','','','','','','','',''} )
//
// Tabela SC7
//
aAdd( aSX3, {'SC7',ProxSX3('SC7','C7_CODED'),'C7_CODED','C',15,0,'Cod. Edital','Cod. Edital','Cod. Edital','Codigo do Edital','Codigo do Edital','Codigo do Edital','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'SC7',ProxSX3('SC7','C7_NUMPR'),'C7_NUMPR','C',15,0,'Nr. Processo','Nr. Processo','Nr. Processo','Numero Processo','Numero Processo','Numero Processo','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'SC7',ProxSX3('SC7','C7_RESREM'),'C7_RESREM','C',1,0,'Elim. Reman.','Elim. Reman.','Elim. Reman.','Eliminado por Remanescente','Eliminado por Remanescente','Eliminado por Remanescente','@!','',aSX3Copia[04][02],'','',0,	aSX3Copia[04][03],'','','S','N','V','R','','','','','','','','','','',''} )
             
//-- Tabela SC8
aAdd( aSX3, {'SC8',ProxSX3('SC8','C8_CODED'),'C8_CODED','C',15,0,'Cod. Edital','Cod. Edital','Cod. Edital','Codigo do Edital','Codigo do Edital','Codigo do Edital','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'SC8',ProxSX3('SC8','C8_NUMPR'),'C8_NUMPR','C',15,0,'Nr. Processo','Nr. Processo','Nr. Processo','Numero Processo','Numero Processo','Numero Processo','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
//
// Tabela CN9
//
aAdd( aSX3, {'CN9',ProxSX3('CN9','CN9_CODED'),'CN9_CODED','C',15,0,'Cod. Edital','Cod. Edital','Cod. Edital','Codigo do Edital','Codigo do Edital','Codigo do Edital','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CN9',ProxSX3('CN9','CN9_NUMPR'),'CN9_NUMPR','C',15,0,'Nr. Processo','Nr. Processo','Nr. Processo','Numero Processo','Numero Processo','Numero Processo','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CN9',ProxSX3('CN9','CN9_RESREM'),'CN9_RESREM','C',1,0,'Elim. Reman.','Elim. Reman.','Elim. Reman.','Eliminado por Remanescente','Eliminado por Remanescente','Eliminado por Remanescente','@!','',aSX3Copia[04][02],'','',0,	aSX3Copia[04][03],'','','S','N','V','R','','','','','','','','','','',''} )
//
// Tabela CNC
//
aAdd( aSX3, {'CNC',ProxSX3('CNC','CNC_CODED'),'CNC_CODED','C',15,0,'Cod. Edital','Cod. Edital','Cod. Edital','Codigo do Edital','Codigo do Edital','Codigo do Edital','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )
aAdd( aSX3, {'CNC',ProxSX3('CNC','CNC_NUMPR'),'CNC_NUMPR','C',15,0,'Nr. Processo','Nr. Processo','Nr. Processo','Numero Processo','Numero Processo','Numero Processo','@!','',aSX3Copia[03][02],'','',0,	aSX3Copia[03][03],'','','S','N','V','R','','','','','','','','','','',''} )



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
				cTexto += 'O tamanho do campo ' + aSX3[nI][nPosCpo] + ' nao atualizado e foi mantido em ['
				cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + ']'+ CRLF
				cTexto += '   por pertencer ao grupo de campos [' + SX3->X3_GRPSXG + ']' + CRLF + CRLF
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

		cTexto += 'Criado o campo ' + aSX3[nI][nPosCpo] + CRLF

	Else

		//
		// Verifica se o campo faz parte de um grupo e ajsuta tamanho
		//
		If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG]
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( SX3->X3_GRPSXG ) )
				If aSX3[nI][nPosTam] <> SXG->XG_SIZE
					aSX3[nI][nPosTam] := SXG->XG_SIZE
					cTexto += 'O tamanho do campo ' + aSX3[nI][nPosCpo] + ' nao atualizado e foi mantido em ['
					cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + ']'+ CRLF
					cTexto += '   por pertencer ao grupo de campos [' + SX3->X3_GRPSXG + ']' + CRLF + CRLF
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

				If AllTrim( SX3->( FieldName( nJ ) ) ) <> 'X3_VALID'
					cMsg := 'O campo ' + aSX3[nI][nPosCpo] + ' está com o ' + SX3->( FieldName( nJ ) ) + ;
					' com o conteúdo' + CRLF + ;
					'[' + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) ) + ']' + CRLF + ;
					'que será substituido pelo NOVO conteúdo' + CRLF + ;
					'[' + RTrim( AllToChar( aSX3[nI][nJ] ) ) + ']' + CRLF + ;
					'Deseja substituir ? '
	
					If      lTodosSim
						nOpcA := 1
					ElseIf  lTodosNao
						nOpcA := 2
					Else
						nOpcA := Aviso( 'ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS', cMsg, { 'Sim', 'Não', 'Sim p/Todos', 'Não p/Todos' }, 3,'Diferença de conteúdo - SX3' )
						lTodosSim := ( nOpcA == 3 )
						lTodosNao := ( nOpcA == 4 )
	
						If lTodosSim
							nOpcA := 1
							lTodosSim := ApMsgNoYes( 'Foi selecionada a opção de REALIZAR TODAS alterações no SX3 e NÃO MOSTRAR mais a tela de aviso.' + CRLF + 'Confirma a ação [Sim p/Todos] ?' )
						EndIf
	
						If lTodosNao
							nOpcA := 2
							lTodosNao := ApMsgNoYes( 'Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SX3 que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso.' + CRLF + 'Confirma esta ação [Não p/Todos]?' )
						EndIf
	
					EndIf
				Else
					nOpcA := 1		
				EndIf      
				
				If nOpcA == 1
					cTexto += 'Alterado o campo ' + aSX3[nI][nPosCpo] + CRLF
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

	oProcess:IncRegua2( 'Atualizando Campos de Tabelas (SX3)...' )

Next nI

cTexto += CRLF + 'Final da Atualizacao do SX3' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return aClone( aSX3 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ GCPAtuHlp ³ Autor ³ Eduardo Nunes Cirqueira ³ Data ³ 16/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da atualizacao dos helps de campos    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAGCP                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GCPAtuHlp(cTexto)

Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpEsp	:= {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adicionar aqui as tabelas atualizadas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cAlias	:= "CO1/CO2/CO3/CO4/CO5/CO6/CO7/CO8/CO9/SC1"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Help das rotinas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aHelpPor :=	{	"Funcionalidade disponivel apenas para ambiente TOP"}
aHelpEng := {   "Funcionalidade disponivel apenas para ambiente TOP"}
aHelpEsp := {   "Funcionalidade disponivel apenas para ambiente TOP"}
PutHelp("PGCPTOP",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Não há dados cadastrados na tabela de etapas."}
aHelpEng := {   "Não há dados cadastrados na tabela de etapas."}
aHelpEsp := {   "Não há dados cadastrados na tabela de etapas."}
PutHelp("PGCP01NOET",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"O código de etapa não é válido."}
aHelpEng := {   "O código de etapa não é válido."}
aHelpEsp := {   "O código de etapa não é válido."}
PutHelp("PGCP01COD",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Esse participante não pode ser alterado ou excluido",", porque ele já foi incluido no cadastro "," de Fornecedor/Cliente"}
aHelpEng := {	"Esse participante não pode ser alterado ou excluido",", porque ele já foi incluido no cadastro "," de Fornecedor/Cliente"}
aHelpEsp := {	"Esse participante não pode ser alterado ou excluido",", porque ele já foi incluido no cadastro "," de Fornecedor/Cliente"}
PutHelp("PGCP03FOR",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"CNPJ já consta no cadastro de participantes"}
aHelpEng := {	"CNPJ já consta no cadastro de participantes"}
aHelpEsp := {	"CNPJ já consta no cadastro de participantes"}
PutHelp("PGCP03CGC",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Participante já consta no cadastro"}
aHelpEng := {	"Participante já consta no cadastro"}
aHelpEsp := {	"Participante já consta no cadastro"}
PutHelp("PGCP03EXI",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	 "Somente edital em aberto poderá ser classificado"}
aHelpEng := {	 "Somente edital em aberto poderá ser classificado"}
aHelpEsp := {	 "Somente edital em aberto poderá ser classificado"}
PutHelp("PGCP05ETP",aHelpPor,aHelpEng,aHelpEsp,.T.)   

aHelpPor :=	{ "Não foram lançados produtos para este ","Edital. Ele não pode ser classificado."}
aHelpEng := { "Não foram lançados produtos para este ","Edital. Ele não pode ser classificado."}
aHelpEsp := { "Não foram lançados produtos para este ","Edital. Ele não pode ser classificado."}
PutHelp("PGCP05EOF",aHelpPor,aHelpEng,aHelpEsp,.T.)     

aHelpPor :=	{ "Modalidade obrigatoria"}
aHelpEng := {"Modalidade obrigatoria"}
aHelpEsp := {"Modalidade obrigatoria"}
PutHelp("PGCP05MOD",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{ "Data da Publicação não informada."}
aHelpEng := {"Data da Publicação não informada."}
aHelpEsp := {"Data da Publicação não informada."}
PutHelp("PGCP05PUBLI",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{"Para continuar é necessário informar"," os fornecedores/clientes"," para os produtos do edital."}
aHelpEng := {"Para continuar é necessário informar"," os fornecedores/clientes ","para os produtos do edital."}
aHelpEsp := {"Para continuar é necessário informar"," os fornecedores/clientes ","para os produtos do edital."}
PutHelp("PGCP05EFOR",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{"Ganhador não informado."}
aHelpEng := {"Ganhador não informado."}
aHelpEsp := {"Ganhador não informado."}
PutHelp("PGCP05NGAN",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{"Data da reunião de diretoria"," deve ser informada."}
aHelpEng := {"Data da reunião de diretoria"," deve ser informada."}
aHelpEsp := {"Data da reunião de diretoria"," deve ser informada."}
PutHelp("PGCP05REU",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{"Impossível continuar o processo:"," Emitir despacho e homologação = Não."}
aHelpEng := {"Impossível continuar o processo:"," Emitir despacho e homologação = Não."}
aHelpEsp := {"Impossível continuar o processo:"," Emitir despacho e homologação = Não."}
PutHelp("PGCP05DESP",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{"Impossível continuar o processo:"," Emitir extrato de homologação = Não."}
aHelpEng := {"Impossível continuar o processo:"," Emitir extrato de homologação = Não."}
aHelpEsp := {"Impossível continuar o processo:"," Emitir extrato de homologação = Não."}
PutHelp("PGCP051HOM",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{"Ganhador não informado."}
aHelpEng := {"Ganhador não informado."}
aHelpEsp := {"Ganhador não informado."}
PutHelp("PGCP051GAN",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{"Para continuar é necessário informar"," os participantes para os produtos do edital."}
aHelpEng := {"Para continuar é necessário informar"," os participantes para os produtos do edital."}
aHelpEsp := {"Para continuar é necessário informar"," os participantes para os produtos do edital."}
PutHelp("PGCP05PART",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{"Ganhador não informado."}
aHelpEng := {"Ganhador não informado."}
aHelpEsp := {"Ganhador não informado."}
PutHelp("PGCP052GAN",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{"Ganhador não informado."}
aHelpEng := {"Ganhador não informado."}
aHelpEsp := {"Ganhador não informado."}
PutHelp("PGCP053GAN",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{"Ganhador não informado."}
aHelpEng := {"Ganhador não informado."}
aHelpEsp := {"Ganhador não informado."}
PutHelp("PGCP054GAN",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{"Ganhador não informado."}
aHelpEng := {"Ganhador não informado."}
aHelpEsp := {"Ganhador não informado."}
PutHelp("PGCP055GAN",aHelpPor,aHelpEng,aHelpEsp,.T.)   

aHelpPor :=	{"Para continuar é necessário informar"," os Fornecedores/Clientes para"," os produtos do edital."}
aHelpEng := {"Para continuar é necessário informar"," os Fornecedores/Clientes para"," os produtos do edital."}
aHelpEsp := {"Para continuar é necessário informar"," os Fornecedores/Clientes para"," os produtos do edital."}
PutHelp("PGCP052FOR",aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{"Ganhador não informado."}
aHelpEng := {"Ganhador não informado."}
aHelpEsp := {"Ganhador não informado."}
PutHelp("PGCP056GAN",aHelpPor,aHelpEng,aHelpEsp,.T.)  

aHelpPor :=	{"Não há produtos cadastrados"," para este edital."}
aHelpEng := {"Não há produtos cadastrados"," para este edital."}
aHelpEsp := {"Não há produtos cadastrados"," para este edital."}
PutHelp("PGCP08PROD",aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{"A operação foi cancelada."}
aHelpEng := {"A operação foi cancelada."}
aHelpEsp := {"A operação foi cancelada."}
PutHelp("PGCP10CAN",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{"A operação foi cancelada."}
aHelpEng := {"A operação foi cancelada."}
aHelpEsp := {"A operação foi cancelada."}
PutHelp("PGCP11CAN",aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{"Não foi possível gerar o"," pedido para o Edital "}
aHelpEng := {"Não foi possível gerar o"," pedido para o Edital "}
aHelpEsp := {"Não foi possível gerar o"," pedido para o Edital "}
PutHelp("PGCP11EDT",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{"A operação foi cancelada."}
aHelpEng := {"A operação foi cancelada."}
aHelpEsp := {"A operação foi cancelada."}
PutHelp("PGCP13CAN",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{"O número de contrato informado já existe."}
aHelpEng := {"O número de contrato informado já existe."}
aHelpEsp := {"O número de contrato informado já existe."}
PutHelp("PGCP13CON",aHelpPor,aHelpEng,aHelpEsp,.T.)  

aHelpPor :=	{"Edital não encontrado"}
aHelpEng := {"Edital não encontrado"}
aHelpEsp := {"Edital não encontrado"}
PutHelp("PGCPR03EDT",aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{"Edital não encontrado"}
aHelpEng := {"Edital não encontrado"}
aHelpEsp := {"Edital não encontrado"}
PutHelp("PGCPR04EDT",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{"A operação foi cancelada."}
aHelpEng := {"A operação foi cancelada."}
aHelpEsp := {"A operação foi cancelada."}
PutHelp("PGCPR04CAN",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{"Edital não encontrado"}
aHelpEng := {"Edital não encontrado"}
aHelpEsp := {"Edital não encontrado"}
PutHelp("PGCPR05EDT",aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{"Edital não encontrado"}
aHelpEng := {"Edital não encontrado"}
aHelpEsp := {"Edital não encontrado"}
PutHelp("PGCPR06EDT",aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{"Dicionario desatualizado, por favor ","executar a ultima versao ","do compatibilizador u_UPDGCP" }
aHelpEng := {"Dicionario desatualizado, por favor ","executar a ultima versao ","do compatibilizador u_UPDGCP" }
aHelpEsp := {"Dicionario desatualizado, por favor ","executar a ultima versao ","do compatibilizador u_UPDGCP" }
PutHelp("PGCPNOTAB",aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{	"Somente edital em aberto ","poderá ter manutenção ou estorno "}
aHelpEng := {   "Somente edital em aberto ","poderá ter manutenção ou estorno "}
aHelpEsp := {   "Somente edital em aberto ","poderá ter manutenção ou estorno "}
PutHelp("PGCP02NOETP",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Solicitações de compras invalidas "}
aHelpEng := {   "Solicitações de compras invalidas "}
aHelpEsp := {   "Solicitações de compras invalidas "}
PutHelp("PGCP02NOSOL",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Já existe este código de"," produto para este Edital."}
aHelpEng := {   "Já existe este código de"," produto para este Edital."}
aHelpEsp := {   "Já existe este código de"," produto para este Edital."}
PutHelp("PGCP02NOPROD",aHelpPor,aHelpEng,aHelpEsp,.T.)   

aHelpPor :=	{	"Preenchimento de todos os"," campos do produto obrigatório"}
aHelpEng := {   "Preenchimento de todos os"," campos do produto obrigatório"}
aHelpEsp := {   "Preenchimento de todos os"," campos do produto obrigatório"}
PutHelp("PGCP02NOLIN",aHelpPor,aHelpEng,aHelpEsp,.T.)  

aHelpPor :=	{	"Produto Inválido"}
aHelpEng := {   "Produto Inválido"}
aHelpEsp := {   "Produto Inválido"}
PutHelp("PGCP02PRODIN",aHelpPor,aHelpEng,aHelpEsp,.T.)   

aHelpPor :=	{	"Preço unitário licitado e ","dados do participante são ","de preenchimento obrigatório"}
aHelpEng := {   "Preço unitário licitado e ","dados do participante são ","de preenchimento obrigatório"}
aHelpEsp := {   "Preço unitário licitado e ","dados do participante são ","de preenchimento obrigatório"}
PutHelp("PGCP02NOVL",aHelpPor,aHelpEng,aHelpEsp,.T.)  

aHelpPor :=	{	"Nao sera permitido linha sem nome."}
aHelpEng := {   "Nao sera permitido linha sem nome."}
aHelpEsp := {   "Nao sera permitido linha sem nome."}
PutHelp("PGCP02NONOME",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Nao sera permitido linha sem email."}
aHelpEng := {   "Nao sera permitido linha sem email."}
aHelpEsp := {   "Nao sera permitido linha sem email."}
PutHelp("PGCP02NOMAIL",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"O Email do designado não ","parece ter um formato válido"}
aHelpEng := {   "O Email do designado não ","parece ter um formato válido"}
aHelpEsp := {   "O Email do designado não ","parece ter um formato válido"}
PutHelp("PGCP02MAIL",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Somente edital em aberto ","poderá ser cancelado"}
aHelpEng := {   "Somente edital em aberto ","poderá ser cancelado"}
aHelpEsp := {   "Somente edital em aberto ","poderá ser cancelado"}
PutHelp("PGCP02NOCAN",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Edital nao cancelado"}
aHelpEng := {   "Edital nao cancelado"}
aHelpEsp := {   "Edital nao cancelado"}
PutHelp("PGCP02CAN",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Não há dados de solicitação de compras"}
aHelpEng := {   "Não há dados de solicitação de compras"}
aHelpEsp := {   "Não há dados de solicitação de compras"}
PutHelp("PGCP02SOLIC",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Informação não localizada"}
aHelpEng := {   "Informação não localizada"}
aHelpEsp := {   "Informação não localizada"}
PutHelp("PGCP02BUS",aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{	"Erro no envio do email, verifique ","as configurações no configurador. ","Mais detalhes no log do servidor"}
aHelpEng := {   "Erro no envio do email, verifique ","as configurações no configurador."," Mais detalhes no log do servidor"}
aHelpEsp := {   "Erro no envio do email, verifique ","as configurações no configurador."," Mais detalhes no log do servidor"}
PutHelp("PGCP02EMAIL",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"E-Mail(s) enviado(s) com sucesso."}
aHelpEng := {   "E-Mail(s) enviado(s) com sucesso."}
aHelpEsp := {   "E-Mail(s) enviado(s) com sucesso."}
PutHelp("PGCP02OKMAIL",aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{"Arquivo EMAILCOMIS.HTM não está"," no diretorio configurado"," no parametro MV_GCPDOT "}
aHelpEng := {"Arquivo EMAILCOMIS.HTM não está"," no diretorio configurado"," no parametro MV_GCPDOT "}
aHelpEsp := {"Arquivo EMAILCOMIS.HTM não está"," no diretorio configurado"," no parametro MV_GCPDOT "}
PutHelp("PGCP02ARQMAIL",aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{	"Fornecedor não cadastrado"}
aHelpEng := {   "Fornecedor não cadastrado"}
aHelpEsp := {   "Fornecedor não cadastrado"}
PutHelp("PGCP02FORC",aHelpPor,aHelpEng,aHelpEsp,.T.)
       
aHelpPor :=	{	"Fornecedor bloqueado"}
aHelpEng := {   "Fornecedor bloqueado"}
aHelpEsp := {   "Fornecedor bloqueado"}
PutHelp("PGCP02FORB",aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{	"Cliente não cadastrado"}
aHelpEng := {   "Cliente não cadastrado"}
aHelpEsp := {   "Cliente não cadastrado"}
PutHelp("PGCP02CLIC",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Cliente bloqueado"}
aHelpEng := {   "Cliente bloqueado"}
aHelpEsp := {   "Cliente bloqueado"}
PutHelp("PGCP02CLIB",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Participante não cadastrado"}
aHelpEng := {   "Participante não cadastrado"}
aHelpEsp := {   "Participante não cadastrado"}
PutHelp("PGCP02PART",aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{	"Participante já cadastrado", "no cadastro de fornecedores"}
aHelpEng := {   "Participante já cadastrado", "no cadastro de fornecedores"}
aHelpEsp := {   "Participante já cadastrado", "no cadastro de fornecedores"}
PutHelp("PGCP02SA2",aHelpPor,aHelpEng,aHelpEsp,.T.)                                                      

aHelpPor :=	{	"Já existe este código de ","fornecedor/cliente ","para o produto"}
aHelpEng := {   "Já existe este código de ","fornecedor/cliente ","para o produto"}
aHelpEsp := {   "Já existe este código de ","fornecedor/cliente ","para o produto"}
PutHelp("PGCP02FDUP",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{	"Existem participantes ","relacionados, primeiro exclua"}
aHelpEng := {   "Existem participantes ","relacionados, primeiro exclua"}
aHelpEsp := {   "Existem participantes ","relacionados, primeiro exclua"}
PutHelp("PGCP02MOD",aHelpPor,aHelpEng,aHelpEsp,.T.)



//ÚÄÄÄÄÄÄÄ¿
//³Tabelas³
//ÀÄÄÄÄÄÄÄÙ
// Tabela CO1
aHelpPor :=	{ " Filial do Sistema" } 
aHelpEng :=	{ " Sucursal" } 
aHelpEsp :=	{ " Branch of the System" } 
PutHelp( "PCO1_FILIAL" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Codigo do Edital" } 
aHelpEng :=	{ " Codigo do Edital" } 
aHelpEsp :=	{ " Codigo do Edital" } 
PutHelp( "PCO1_CODEDT" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Numero Processo" } 
aHelpEng :=	{ " Numero Processo" } 
aHelpEsp :=	{ " Numero Processo" } 
PutHelp( "PCO1_NUMPRO" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Etapa Edital" } 
aHelpEng :=	{ " Etapa Licitacao" } 
aHelpEsp :=	{ " Etapa Licitacao" } 
PutHelp( "PCO1_ETAPA" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Descricao da Etapa" } 
aHelpEng :=	{ " Descricao da Etapa" } 
aHelpEsp :=	{ " Descricao da Etapa" } 
PutHelp( "PCO1_DESETA" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Versao do Edital" } 
aHelpEng :=	{ " Versao do Edital" } 
aHelpEsp :=	{ " Versao do Edital" } 
PutHelp( "PCO1_VERSAO" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Data de Abertura" } 
aHelpEng :=	{ " Data de Abertura" } 
aHelpEsp :=	{ " Data de Abertura" } 
PutHelp( "PCO1_DTABER" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Hora da Abertura" } 
aHelpEng :=	{ " Hora da Abertura" } 
aHelpEsp :=	{ " Hora da Abertura" } 
PutHelp( "PCO1_HRABER" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Modalidade" } 
aHelpEng :=	{ " Modalidade" } 
aHelpEsp :=	{ " Modalidade" } 
PutHelp( "PCO1_MODALI" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Prazo Vigencia" } 
aHelpEng :=	{ " Prazo Vigencia" } 
aHelpEsp :=	{ " Prazo Vigencia" } 
PutHelp( "PCO1_PRAZO" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Tipo Prazo" } 
aHelpEng :=	{ " Tipo Prazo" } 
aHelpEsp :=	{ " Tipo Prazo" } 
PutHelp( "PCO1_TPPRAZ" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Data Publicacao" } 
aHelpEng :=	{ " Data Publicacao" } 
aHelpEsp :=	{ " Data Publicacao" } 
PutHelp( "PCO1_DTPUBL" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Tipo Aprovador 1" } 
aHelpEng :=	{ " Tipo Aprovador 1" } 
aHelpEsp :=	{ " Tipo Aprovador 1" } 
PutHelp( "PCO1_TPAPR1" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Aprovador 1" } 
aHelpEng :=	{ " Aprovador 1" } 
aHelpEsp :=	{ " Aprovador 1" } 
PutHelp( "PCO1_APROV1" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Tipo Aprovador 2" } 
aHelpEng :=	{ " Tipo Aprovador 2" } 
aHelpEsp :=	{ " Tipo Aprovador 2" } 
PutHelp( "PCO1_TPAPR2" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Aprovador 2" } 
aHelpEng :=	{ " Aprovador 2" } 
aHelpEsp :=	{ " Aprovador 2" } 
PutHelp( "PCO1_APROV2" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Descricao Modalidade" } 
aHelpEng :=	{ " Descricao Modalidade" } 
aHelpEsp :=	{ " Descricao Modalidade" } 
PutHelp( "PCO1_DESMOD" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Comissao" } 
aHelpEng :=	{ " Valor Comissao" } 
aHelpEsp :=	{ " Valor Comissao" } 
PutHelp( "PCO1_COMISS" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Reuniao Diretoria" } 
aHelpEng :=	{ " Reuniao Diretoria" } 
aHelpEsp :=	{ " Reuniao Diretoria" } 
PutHelp( "PCO1_RD" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Tipo Modalidade" } 
aHelpEng :=	{ " Tipo Licitacao" } 
aHelpEsp :=	{ " Tipo Licitacao" } 
PutHelp( "PCO1_TIPO" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Descricao Tipo" } 
aHelpEng :=	{ " Descricao Tipo" } 
aHelpEsp :=	{ " Descricao Tipo" } 
PutHelp( "PCO1_DESTIP" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Pre-Qualificado" } 
aHelpEng :=	{ " Pre-Qualificado" } 
aHelpEsp :=	{ " Pre-Qualificado" } 
PutHelp( "PCO1_PREQUA" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Passo da aprovacao" } 
aHelpEng :=	{ " Passo da aprovacao" } 
aHelpEsp :=	{ " Passo da aprovacao" } 
PutHelp( "PCO1_PASSO" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Exige caucao participacao" } 
aHelpEng :=	{ " Exige caucao participacao" } 
aHelpEsp :=	{ " Exige caucao participacao" } 
PutHelp( "PCO1_CAUCAO" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Exige caucao p/ contrato" } 
aHelpEng :=	{ " Exige caucao p/ contrato" } 
aHelpEsp :=	{ " Exige caucao p/ contrato" } 
PutHelp( "PCO1_CONTRA" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Rubrica do Juridico" } 
aHelpEng :=	{ " Rubrica do Juridico" } 
aHelpEsp :=	{ " Rubrica do Juridico" } 
PutHelp( "PCO1_RUBRIC" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Data Indicacao Comissao" } 
aHelpEng :=	{ " Data Indicacao Comissao" } 
aHelpEsp :=	{ " Data Indicacao Comissao" } 
PutHelp( "PCO1_DTCOMI" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Data da Rubrica" } 
aHelpEng :=	{ " Data da Rubrica" } 
aHelpEsp :=	{ " Data da Rubrica" } 
PutHelp( "PCO1_DTRUBR" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Data da Aprovacao" } 
aHelpEng :=	{ " Data da Aprovacao" } 
aHelpEsp :=	{ " Data da Aprovacao" } 
PutHelp( "PCO1_DTAPRO" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Valor caucao participacao" } 
aHelpEng :=	{ " Valor caucao participacao" } 
aHelpEsp :=	{ " Valor caucao participacao" } 
PutHelp( "PCO1_VLCAUC" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Valor caucao p/ contrato" } 
aHelpEng :=	{ " Valor caucao p/ contrato" } 
aHelpEsp :=	{ " Valor caucao p/ contrato" } 
PutHelp( "PCO1_VLCCON" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Valor referencial" } 
aHelpEng :=	{ " Valor referencial" } 
aHelpEsp :=	{ " Valor referencial" } 
PutHelp( "PCO1_VLPREV" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Valor contratado" } 
aHelpEng :=	{ " Valor contratado" } 
aHelpEsp :=	{ " Valor contratado" } 
PutHelp( "PCO1_VLREAL" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Centro de custo" } 
aHelpEng :=	{ " Centro de custo" } 
aHelpEsp :=	{ " Centro de custo" } 
PutHelp( "PCO1_CC" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Classe de Valor" } 
aHelpEng :=	{ " Classe de Valor" } 
aHelpEsp :=	{ " Classe de Valor" } 
PutHelp( "PCO1_CLAVLR" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Item Conta" } 
aHelpEng :=	{ " Item Conta" } 
aHelpEsp :=	{ " Item Conta" } 
PutHelp( "PCO1_ITEMCO" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Diretoria" } 
aHelpEng :=	{ " Diretoria" } 
aHelpEsp :=	{ " Diretoria" } 
PutHelp( "PCO1_DIRET" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Data Base" } 
aHelpEng :=	{ " Data Base" } 
aHelpEsp :=	{ " Data Base" } 
PutHelp( "PCO1_DTBASE" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Data de Publicacao Ratifico" } 
aHelpEng :=	{ " Data de Publicacao Ratifico" } 
aHelpEsp :=	{ " Data de Publicacao Ratifico" } 
PutHelp( "PCO1_DTRATI" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Data de Publicacao Extrato Contrato" } 
aHelpEng :=	{ " Data de Publicacao Extrato Contrato" } 
aHelpEsp :=	{ " Data de Publicacao Extrato Contrato" } 
PutHelp( "PCO1_DTEXTR" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Data da Ata Registro de Preços" } 
aHelpEng :=	{ " Data da Ata Registro de Preços" } 
aHelpEsp :=	{ " Data da Ata Registro de Preços" } 
PutHelp( "PCO1_DTATA" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

// Tabela CO2
aHelpPor :=	{ " Filial do Sistema" } 
aHelpEng :=	{ " Sucursal" } 
aHelpEsp :=	{ " Branch of the System" } 
PutHelp( "PCO2_FILIAL" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Codigo do Edital" } 
aHelpEng :=	{ " Codigo do Edital" } 
aHelpEsp :=	{ " Codigo do Edital" } 
PutHelp( "PCO2_CODEDT" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Numero do Processo" } 
aHelpEng :=	{ " Numero do Processo" } 
aHelpEsp :=	{ " Numero do Processo" } 
PutHelp( "PCO2_NUMPRO" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Item" } 
aHelpEng :=	{ " Item" } 
aHelpEsp :=	{ " Item" } 
PutHelp( "PCO2_ITEM" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Codigo Produto" } 
aHelpEng :=	{ " Codigo Produto" } 
aHelpEsp :=	{ " Codigo Produto" } 
PutHelp( "PCO2_CODPRO" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Descricao do Produto" } 
aHelpEng :=	{ " Descricao do Produto" } 
aHelpEsp :=	{ " Descricao do Produto" } 
PutHelp( "PCO2_DESCR" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Quantidade" } 
aHelpEng :=	{ " Quantidade" } 
aHelpEsp :=	{ " Quantidade" } 
PutHelp( "PCO2_QUANT" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Unidade de Medida" } 
aHelpEng :=	{ " Unidade de Medida" } 
aHelpEsp :=	{ " Unidade de Medida" } 
PutHelp( "PCO2_UM" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Origem" } 
aHelpEng :=	{ " Origem" } 
aHelpEsp :=	{ " Origem" } 
PutHelp( "PCO2_ORIGEM" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Produto Fracassado" } 
aHelpEng :=	{ " Produto Fracassado" } 
aHelpEsp :=	{ " Produto Fracassado" } 
PutHelp( "PCO2_FRACAS" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

// Tabela CO3
aHelpPor :=	{ " Filial do Sistema" } 
aHelpEng :=	{ " Sucursal" } 
aHelpEsp :=	{ " Branch of the System" } 
PutHelp( "PCO3_FILIAL" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Codigo Edital" } 
aHelpEng :=	{ " Codigo Edital" } 
aHelpEsp :=	{ " Codigo Edital" } 
PutHelp( "PCO3_CODEDT" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Numero Processo" } 
aHelpEng :=	{ " Numero Processo" } 
aHelpEsp :=	{ " Numero Processo" } 
PutHelp( "PCO3_NUMPRO" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Tipo do Participante" } 
aHelpEng :=	{ " Tipo do Participante" } 
aHelpEsp :=	{ " Tipo do Participante" } 
PutHelp( "PCO3_TIPO" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Codigo do Participante" } 
aHelpEng :=	{ " Codigo do Participante" } 
aHelpEsp :=	{ " Codigo do Participante" } 
PutHelp( "PCO3_CODIGO" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Loja do Participante" } 
aHelpEng :=	{ " Loja do Participante" } 
aHelpEsp :=	{ " Loja do Participante" } 
PutHelp( "PCO3_LOJA" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Nome do Participante" } 
aHelpEng :=	{ " Nome do Participante" } 
aHelpEsp :=	{ " Nome do Participante" } 
PutHelp( "PCO3_NOME" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Valor Unitario" } 
aHelpEng :=	{ " Valor Unitario" } 
aHelpEsp :=	{ " Valor Unitario" } 
PutHelp( "PCO3_VLUNIT" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Classificacao" } 
aHelpEng :=	{ " Classificacao" } 
aHelpEsp :=	{ " Classificacao" } 
PutHelp( "PCO3_CLASS" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Produto" } 
aHelpEng :=	{ " Produto" } 
aHelpEsp :=	{ " Produto" } 
PutHelp( "PCO3_CODPRO" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

// Tabela CO4
aHelpPor :=	{ " Filial do Sistema" } 
aHelpEng :=	{ " Sucursal" } 
aHelpEsp :=	{ " Branch of the System" } 
PutHelp( "PCO4_FILIAL" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Cod. Area" } 
aHelpEng :=	{ " Cod. Area" } 
aHelpEsp :=	{ " Cod. Area" } 
PutHelp( "PCO4_CODARE" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Descr. Area" } 
aHelpEng :=	{ " Descr. Area" } 
aHelpEsp :=	{ " Descr. Area" } 
PutHelp( "PCO4_DESCR" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Usuario Responsavel 1" } 
aHelpEng :=	{ " Usuario Responsavel 1" } 
aHelpEsp :=	{ " Usuario Responsavel 1" } 
PutHelp( "PCO4_USU1" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Nome Responsavel 1" } 
aHelpEng :=	{ " Nome Responsavel 1" } 
aHelpEsp :=	{ " Nome Responsavel 1" } 
PutHelp( "PCO4_NUSU1" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Usuario Responsavel 2" } 
aHelpEng :=	{ " Usuario Responsavel 2" } 
aHelpEsp :=	{ " Usuario Responsavel 2" } 
PutHelp( "PCO4_USU2" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Nome Responsavel 2" } 
aHelpEng :=	{ " Nome Responsavel 2" } 
aHelpEsp :=	{ " Nome Responsavel 2" } 
PutHelp( "PCO4_NUSU2" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Etapas" } 
aHelpEng :=	{ " Etapas" } 
aHelpEsp :=	{ " Etapas" } 
PutHelp( "PCO4_ETAPAS" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

// Tabela CO5
aHelpPor :=	{ " Filial do Sistema" } 
aHelpEng :=	{ " Sucursal" } 
aHelpEsp :=	{ " Branch of the System" } 
PutHelp( "PCO5_FILIAL" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Codigo do Aprovador" } 
aHelpEng :=	{ " Codigo do Aprovador" } 
aHelpEsp :=	{ " Codigo do Aprovador" } 
PutHelp( "PCO5_CODIGO" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Nome do Aprovador" } 
aHelpEng :=	{ " Nome do Aprovador" } 
aHelpEsp :=	{ " Nome do Aprovador" } 
PutHelp( "PCO5_NOME" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Codigo da Area" } 
aHelpEng :=	{ " Codigo da Area" } 
aHelpEsp :=	{ " Codigo da Area" } 
PutHelp( "PCO5_CODARE" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Nome Area" } 
aHelpEng :=	{ " Nome Area" } 
aHelpEsp :=	{ " Nome Area" } 
PutHelp( "PCO5_NOMARE" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Valor Minimo" } 
aHelpEng :=	{ " Valor Minimo" } 
aHelpEsp :=	{ " Valor Minimo" } 
PutHelp( "PCO5_VLRMIN" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Valor Maximo" } 
aHelpEng :=	{ " Valor Maximo" } 
aHelpEsp :=	{ " Valor Maximo" } 
PutHelp( "PCO5_VLRMAX" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Limite Aprovacao" } 
aHelpEng :=	{ " Limite Aprovacao" } 
aHelpEsp :=	{ " Limite Aprovacao" } 
PutHelp( "PCO5_LIMITE" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Tipo Limite" } 
aHelpEng :=	{ " Tipo Limite" } 
aHelpEsp :=	{ " Tipo Limite" } 
PutHelp( "PCO5_TPLIM" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

// Tabela CO6
aHelpPor :=	{ " Filial do Sistema" } 
aHelpEng :=	{ " Sucursal" } 
aHelpEsp :=	{ " Branch of the System" } 
PutHelp( "PCO6_FILIAL" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Codigo Pre Participante" } 
aHelpEng :=	{ " Codigo Pre Participante" } 
aHelpEsp :=	{ " Codigo Pre Participante" } 
PutHelp( "PCO6_CODIGO" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Tipo de Participante" } 
aHelpEng :=	{ " Tipo de Participante" } 
aHelpEsp :=	{ " Tipo de Participante" } 
PutHelp( "PCO6_TIPO" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Nome do Pre Participante" } 
aHelpEng :=	{ " Nome do Pre Participante" } 
aHelpEsp :=	{ " Nome do Pre Participante" } 
PutHelp( "PCO6_NOME" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Telefone" } 
aHelpEng :=	{ " Telefone" } 
aHelpEsp :=	{ " Telefone" } 
PutHelp( "PCO6_TEL" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Contato" } 
aHelpEng :=	{ " Contato" } 
aHelpEsp :=	{ " Contato" } 
PutHelp( "PCO6_CONTAT" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Endereco" } 
aHelpEng :=	{ " Endereco" } 
aHelpEsp :=	{ " Endereco" } 
PutHelp( "PCO6_END" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Bairro" } 
aHelpEng :=	{ " Bairro" } 
aHelpEsp :=	{ " Bairro" } 
PutHelp( "PCO6_BAIRRO" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Municipio" } 
aHelpEng :=	{ " Municipio" } 
aHelpEsp :=	{ " Municipio" } 
PutHelp( "PCO6_MUN" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Estado" } 
aHelpEng :=	{ " Estado" } 
aHelpEsp :=	{ " Estado" } 
PutHelp( "PCO6_UF" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " CEP" } 
aHelpEng :=	{ " CEP" } 
aHelpEsp :=	{ " CEP" } 
PutHelp( "PCO6_CEP" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " E-mail" } 
aHelpEng :=	{ " E-mail" } 
aHelpEsp :=	{ " E-mail" } 
PutHelp( "PCO6_EMAIL" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " CNPJ/CPF" } 
aHelpEng :=	{ " CNPJ/CPF" } 
aHelpEsp :=	{ " CNPJ/CPF" } 
PutHelp( "PCO6_CNPJ" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Inscricao Estadual" } 
aHelpEng :=	{ " Inscricao Estadual" } 
aHelpEsp :=	{ " Inscricao Estadual" } 
PutHelp( "PCO6_INSCR" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Codigo Cadastrado" } 
aHelpEng :=	{ " Codigo Cadastrado" } 
aHelpEsp :=	{ " Codigo Cadastrado" } 
PutHelp( "PCO6_FORNEC" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Loja Cadastro" } 
aHelpEng :=	{ " Loja Cadastro" } 
aHelpEsp :=	{ " Loja Cadastro" } 
PutHelp( "PCO6_LOJFOR" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

// Tabela CO7
aHelpPor :=	{ " Filial do Sistema" } 
aHelpEng :=	{ " Sucursal" } 
aHelpEsp :=	{ " Branch of the System" } 
PutHelp( "PCO7_FILIAL" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Codigo do Edital" } 
aHelpEng :=	{ " Codigo do Edital" } 
aHelpEsp :=	{ " Codigo do Edital" } 
PutHelp( "PCO7_CODEDT" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Numero Processo" } 
aHelpEng :=	{ " Numero Processo" } 
aHelpEsp :=	{ " Numero Processo" } 
PutHelp( "PCO7_NUMPRO" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Versao" } 
aHelpEng :=	{ " Versao" } 
aHelpEsp :=	{ " Versao" } 
PutHelp( "PCO7_VERSAO" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Sequecial" } 
aHelpEng :=	{ " Sequecial" } 
aHelpEsp :=	{ " Sequecial" } 
PutHelp( "PCO7_SEQ" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Data do Movimento" } 
aHelpEng :=	{ " Data do Movimento" } 
aHelpEsp :=	{ " Data do Movimento" } 
PutHelp( "PCO7_DTMOV" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Hora do Movimento" } 
aHelpEng :=	{ " Hora do Movimento" } 
aHelpEsp :=	{ " Hora do Movimento" } 
PutHelp( "PCO7_HRMOV" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Data da Abertura" } 
aHelpEng :=	{ " Data da Abertura" } 
aHelpEsp :=	{ " Data da Abertura" } 
PutHelp( "PCO7_DTABER" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Hora da Abertura" } 
aHelpEng :=	{ " Hora da Abertura" } 
aHelpEsp :=	{ " Hora da Abertura" } 
PutHelp( "PCO7_HRABER" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Codigo do Usuario" } 
aHelpEng :=	{ " Codigo do Usuario" } 
aHelpEsp :=	{ " Codigo do Usuario" } 
PutHelp( "PCO7_CODUSU" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Movimento Anterior" } 
aHelpEng :=	{ " Movimento Anterior" } 
aHelpEsp :=	{ " Movimento Anterior" } 
PutHelp( "PCO7_MOVANT" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Descr Movimento Anterior" } 
aHelpEng :=	{ " Descr Movimento Anterior" } 
aHelpEsp :=	{ " Descr Movimento Anterior" } 
PutHelp( "PCO7_DESANT" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Movimento Atual" } 
aHelpEng :=	{ " Movimento Atual" } 
aHelpEsp :=	{ " Movimento Atual" } 
PutHelp( "PCO7_MOVATU" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Descr Movimento Atual" } 
aHelpEng :=	{ " Descr Movimento Atual" } 
aHelpEsp :=	{ " Descr Movimento Atual" } 
PutHelp( "PCO7_DESATU" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Acao" } 
aHelpEng :=	{ " Acao" } 
aHelpEsp :=	{ " Acao" } 
PutHelp( "PCO7_ACAO" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Cod. Acao" } 
aHelpEng :=	{ " Cod. Acao" } 
aHelpEsp :=	{ " Cod. Acao" } 
PutHelp( "PCO7_CODAC" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

// Tabela CO8
aHelpPor :=	{ " Filial do Sistema" } 
aHelpEng :=	{ " Sucursal" } 
aHelpEsp :=	{ " Branch of the System" } 
PutHelp( "PCO8_FILIAL" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Codigo da Modalidade" } 
aHelpEng :=	{ " Codigo da Modalidade" } 
aHelpEsp :=	{ " Codigo da Modalidade" } 
PutHelp( "PCO8_MODALI" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Tipo de Prazo" } 
aHelpEng :=	{ " Tipo de Prazo" } 
aHelpEsp :=	{ " Tipo de Prazo" } 
PutHelp( "PCO8_TIPO" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Descricao do Tipo" } 
aHelpEng :=	{ " Descricao do Tipo" } 
aHelpEsp :=	{ " Descricao do Tipo" } 
PutHelp( "PCO8_DESCTP" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Quantidade de dias" } 
aHelpEng :=	{ " Quantidade de dias" } 
aHelpEsp :=	{ " Quantidade de dias" } 
PutHelp( "PCO8_DIAS" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

// Tabela CO9
aHelpPor :=	{ " Filial do Sistema" } 
aHelpEng :=	{ " Sucursal" } 
aHelpEsp :=	{ " Branch of the System" } 
PutHelp( "PCO9_FILIAL" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Codigo Edital" } 
aHelpEng :=	{ " Codigo Edital" } 
aHelpEsp :=	{ " Codigo Edital" } 
PutHelp( "PCO9_CODEDT" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Numero Processo" } 
aHelpEng :=	{ " Numero Processo" } 
aHelpEsp :=	{ " Numero Processo" } 
PutHelp( "PCO9_NUMPRO" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Item da Comissao" } 
aHelpEng :=	{ " Item da Comissao" } 
aHelpEsp :=	{ " Item da Comissao" } 
PutHelp( "PCO9_ITEM" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Nome do Designado" } 
aHelpEng :=	{ " Nome do Designado" } 
aHelpEsp :=	{ " Nome do Designado" } 
PutHelp( "PCO9_NOME" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Email do Designado" } 
aHelpEng :=	{ " Email do Designado" } 
aHelpEsp :=	{ " Email do Designado" } 
PutHelp( "PCO9_EMAIL" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Tipo de Solicitacao" } 
aHelpEng :=	{ " Tipo de Solicitacao" } 
aHelpEsp :=	{ " Tipo de Solicitacao" } 
PutHelp( "PC1_TPSC" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Codigo do Edital" } 
aHelpEng :=	{ " Codigo do Edital" } 
aHelpEsp :=	{ " Codigo do Edital" } 
PutHelp( "PC1_CODED" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Numero Processo" } 
aHelpEng :=	{ " Numero Processo" } 
aHelpEsp :=	{ " Numero Processo" } 
PutHelp( "PC1_NUMPR" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Modalidade" } 
aHelpEng :=	{ " Modalidade" } 
aHelpEsp :=	{ " Modalidade" } 
PutHelp( "PC1_MODAL" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Tipo Modal" } 
aHelpEng :=	{ " Tipo Modal" } 
aHelpEsp :=	{ " Tipo Modal" } 
PutHelp( "PC1_TPMOD" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Codigo do Edital" } 
aHelpEng :=	{ " Codigo do Edital" } 
aHelpEsp :=	{ " Codigo do Edital" } 
PutHelp( "PC5_CODED" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Numero Processo" } 
aHelpEng :=	{ " Numero Processo" } 
aHelpEsp :=	{ " Numero Processo" } 
PutHelp( "PC5_NUMPR" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Codigo do Edital" } 
aHelpEng :=	{ " Codigo do Edital" } 
aHelpEsp :=	{ " Codigo do Edital" } 
PutHelp( "PC7_CODED" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Numero Processo" } 
aHelpEng :=	{ " Numero Processo" } 
aHelpEsp :=	{ " Numero Processo" } 
PutHelp( "PC7_NUMPR" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Codigo do Edital" } 
aHelpEng :=	{ " Codigo do Edital" } 
aHelpEsp :=	{ " Codigo do Edital" } 
PutHelp( "PCN9_CODED" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Numero Processo" } 
aHelpEng :=	{ " Numero Processo" } 
aHelpEsp :=	{ " Numero Processo" } 
PutHelp( "PCN9_NUMPR" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Codigo do Edital" } 
aHelpEng :=	{ " Codigo do Edital" } 
aHelpEsp :=	{ " Codigo do Edital" } 
PutHelp( "PCNC_CODED" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

aHelpPor :=	{ " Numero Processo" } 
aHelpEng :=	{ " Numero Processo" } 
aHelpEsp :=	{ " Numero Processo" } 
PutHelp( "PCNC_NUMPR" ,aHelpPor,aHelpEng,aHelpEsp,.T.) 

cTexto := STR0041+cAlias+CRLF

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ GCPAtuSX5 ³ Autor ³ Eduardo Nunes Cirqueira ³ Data ³ 16/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAGCP                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GCPAtuSX5(cTexto)

Local aEstrut   := {}
Local aSX5      := {}
Local cAlias    := ''
Local nI        := 0
Local nJ        := 0
Local nTamFilial:= GCPTamSXG("033",2)

aEstrut:= { "X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}

//
// Tabela 00
//
aadd( aSx5, {Space(nTamFilial),'00','LE','Etapas da licitacao','Etapas da licitacao','Etapas da licitacao'} )
aadd( aSx5, {Space(nTamFilial),'00','LF','Modalidades de licitacao','Modalidades de licitacao','Modalidades de licitacao'} )
aadd( aSx5, {Space(nTamFilial),'00','LG','Tipos de licitacao','Tipos de licitacao','Tipos de licitacao'} )
aadd( aSx5, {Space(nTamFilial),'00','LH','Prazos das modalidades','Prazos das modalidades','Prazos das modalidades'} )
aadd( aSx5, {Space(nTamFilial),'00','LJ','Diretorias da licitacao','Diretorias da licitacao','Diretorias da licitacao'} )
//
// Tabela LE
//
Aadd( Asx5, {Space(nTamFilial),'LE','AC','Abertura Comercial','Abertura Comercial','Abertura Comercial'} )
Aadd( Asx5, {Space(nTamFilial),'LE','AD','Abertura Documentacao','Abertura Documentacao','Abertura Documentacao'} )
Aadd( Asx5, {Space(nTamFilial),'LE','AS','Assinatura Do Contrato','Assinatura Do Contrato','Assinatura Do Contrato'} )
Aadd( Asx5, {Space(nTamFilial),'LE','CO','Contrato','Contrato','Contrato'} )
Aadd( Asx5, {Space(nTamFilial),'LE','ED','Edital','Edital','Edital'} )
Aadd( Asx5, {Space(nTamFilial),'LE','FV','Faturamento / Vendas','Faturamento / Vendas','Faturamento / Vendas'} )
Aadd( Asx5, {Space(nTamFilial),'LE','HO','Homologacao','Homologacao','Homologacao'} )
Aadd( Asx5, {Space(nTamFilial),'LE','MT','Manutencao Do Edital','Manutencao Do Edital','Manutencao Do Edital'} )
Aadd( Asx5, {Space(nTamFilial),'LE','PB','Publicacao','Publicacao','Publicacao'} )
Aadd( Asx5, {Space(nTamFilial),'LE','PC','Pedido De Compras','Pedido De Compras','Pedido De Compras'} )
Aadd( Asx5, {Space(nTamFilial),'LE','PE','Processo Encerrado','Processo Encerrado','Processo Encerrado'} )
Aadd( Asx5, {Space(nTamFilial),'LE','PM','Pedido Manual','Pedido Manual','Pedido Manual'} )
Aadd( Asx5, {Space(nTamFilial),'LE','PX','Pregao','Pregao','Pregao'} )
Aadd( Asx5, {Space(nTamFilial),'LE','TP','Tecnica / Tecnica Preco','Tecnica / Tecnica Preco','Tecnica / Tecnica Preco'} )
Aadd( Asx5, {Space(nTamFilial),'LE','JR','Juridico','Juridico','Juridico'} )
Aadd( Asx5, {Space(nTamFilial),'LE','GP','Gerar Pedido / Contrato','Gerar Pedido / Contrato','Gerar Pedido / Contrato'} )
Aadd( Asx5, {Space(nTamFilial),'LE','PR','Pedido Revogado','Pedido Revogado','Pedido Revogado'} ) // edu totvs 2912
Aadd( Asx5, {Space(nTamFilial),'LE','SR','Sistema Registro de Preço','Sistema Registro de Preço','Sistema Registro de Preço'} ) //MetroRec
Aadd( Asx5, {Space(nTamFilial),'LE','AP','Ata de Sistema Registro de Preço','Ata de Sistema Registro de Preço','Ata de Sistema Registro de Preço'} ) //MetroRec
//
// Tabela LF
//
Aadd( Asx5, {Space(nTamFilial),'LF','CC','Concorrencia','Concorrencia','Concorrencia'} )
Aadd( Asx5, {Space(nTamFilial),'LF','CS','Concurso','Concurso','Concurso'} )
Aadd( Asx5, {Space(nTamFilial),'LF','CV','Convite','Convite','Convite'} )
Aadd( Asx5, {Space(nTamFilial),'LF','LL','Leilao','Leilao','Leilao'} )
Aadd( Asx5, {Space(nTamFilial),'LF','PG','Pregao','Pregao','Pregao'} )
Aadd( Asx5, {Space(nTamFilial),'LF','TP','Tomada De Precos','Tomada De Precos','Tomada De Precos'} )
Aadd( Asx5, {Space(nTamFilial),'LF','DL','Dispensa Licitação','Dispensa Licitação','Dispensa Licitação'} )
Aadd( Asx5, {Space(nTamFilial),'LF','IN','Inexigibilidade','Inexigibilidade','Inexigibilidade'} )
//
// Tabela LG
//
Aadd( Asx5, {Space(nTamFilial),'LG','PE','Pregao Eletronico','Pregao Eletronico','Pregao Eletronico'} )
Aadd( Asx5, {Space(nTamFilial),'LG','DV','Dispensa por Valor','Dispensa por Valor','Dispensa por Valor'} )
Aadd( Asx5, {Space(nTamFilial),'LG','DE','Dispensa Emergencial','Dispensa Emergencial','Dispensa Emergencial'} )
Aadd( Asx5, {Space(nTamFilial),'LG','PR','Presencial','Presencial','Presencial'} )
Aadd( Asx5, {Space(nTamFilial),'LG','RP','Registro de Preco','Registro de Preco','Registro de Preco'} )
Aadd( Asx5, {Space(nTamFilial),'LG','DR','Dispensa Remanescente','Dispensa Remanescente','Dispensa Remanescente'} ) //Fabrica
Aadd( Asx5, {Space(nTamFilial),'LG','AA','Adesao a Ata','Adesao a Ata','Adesao a Ata'} ) //Fabrica
Aadd( Asx5, {Space(nTamFilial),'LG','DI','Dispensa Inexigibilidade','Dispensa Inexigibilidade','Dispensa Inexigibilidade'} ) //Fabrica
Aadd( Asx5, {Space(nTamFilial),'LG','MP','Menor Preço','Menor Preço','Menor Preço'} ) //Fabrica
Aadd( Asx5, {Space(nTamFilial),'LG','MT','Melhor Técnica','Melhor Técnica','Melhor Técnica'} ) //Fabrica
Aadd( Asx5, {Space(nTamFilial),'LG','TP','Técnica e preço','Técnica e preço','Técnica e preço'} ) //Fabrica
//
// Tabela LH
//
Aadd( Asx5, {Space(nTamFilial),'LH','01','Publicacao','Publicacao','Publicacao'} )
Aadd( Asx5, {Space(nTamFilial),'LH','02','Recurso','Recurso','Recurso'} )
Aadd( Asx5, {Space(nTamFilial),'LH','03','Recurso Externo','Recurso Externo','Recurso Externo'} )
Aadd( Asx5, {Space(nTamFilial),'LH','04','Impugnacao','Impugnacao','Impugnacao'} )
Aadd( Asx5, {Space(nTamFilial),'LH','05','Publicacao Para Tecnica','Publicacao Para Tecnica','Publicacao Para Tecnica'} )
Aadd( Asx5, {Space(nTamFilial),'LH','06','Publicacao Para Tecnica De Preco','Publicacao Para Tecnica De Preco','Publicacao Para Tecnica De Preco'} )
Aadd( Asx5, {Space(nTamFilial),'LH','07','Publicacao Para Menor Preco','Publicacao Para Menor Preco','Publicacao Para Menor Preco'} )
Aadd( Asx5, {Space(nTamFilial),'LH','08','Audiencia','Audiencia','Audiencia'} )
//
// Tabela LJ
//
Aadd( Asx5, {Space(nTamFilial),'LJ','AF','Administracao Financeira','Administracao Financeira','Administracao Financeira'} )
Aadd( Asx5, {Space(nTamFilial),'LJ','DJ','Diretoria Juridica','Diretoria Juridica','Diretoria Juridica'} )
Aadd( Asx5, {Space(nTamFilial),'LJ','EG','Engenharia','Engenharia','Engenharia'} )
Aadd( Asx5, {Space(nTamFilial),'LJ','OP','Operacoes','Operacoes','Operacoes'} )
Aadd( Asx5, {Space(nTamFilial),'LJ','PR','Presidencia','Presidencia','Presidencia'} )
Aadd( Asx5, {Space(nTamFilial),'LJ','RI','Relacoes Institucionais','Relacoes Institucionais','Relacoes Institucionais'} )
Aadd( Asx5, {Space(nTamFilial),'LJ','VP','Vice-Presidencia','Vice-Presidencia','Vice-Presidencia'} )

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX5 ) )

dbSelectArea( 'SX5' )
SX5->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX5 )

	oProcess:IncRegua2( 'Atualizando tabelas...' )

	If !SX5->( dbSeek( aSX5[nI][1] + aSX5[nI][2] + aSX5[nI][3]) )
		cTexto += 'Item da tabela criado. Tabela '   + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + '/' + aSX5[nI][3] + CRLF
		RecLock( 'SX5', .T. )
	Else
		cTexto += 'Item da tabela alterado. Tabela ' + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + '/' + aSX5[nI][3] + CRLF
		RecLock( 'SX5', .F. )
	EndIf

	For nJ := 1 To Len( aSX5[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSX5[nI][nJ] )
		EndIf
	Next nJ

	MsUnLock()

	aAdd( aArqUpd, aSX5[nI][1] )

	If !( aSX5[nI][1] $ cAlias )
		cAlias += aSX5[nI][1] + '/'
	EndIf

Next nI

cTexto += CRLF + 'Final da Atualizacao do SX5' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return aClone( aSX5 )  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ GCPAtuSX6 ³ Autor ³ Eduardo Nunes Cirqueira ³ Data ³ 16/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAGCP                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GCPAtuSX6(cTexto)

Local aEstrut   := {}
Local aSX6      := {}
Local cAlias    := ''
Local cMsg      := ''
Local lContinua := .T.
Local lReclock  := .T.
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0
Local nTamFil   := Len( SX6->X6_FIL )
Local nTamVar   := Len( SX6->X6_VAR )
Local nTamFilial:= GCPTamSXG("033",2)

aEstrut := { 'X6_FIL'    , 'X6_VAR'  , 'X6_TIPO'   , 'X6_DESCRIC', 'X6_DSCSPA' , 'X6_DSCENG' , 'X6_DESC1'  , 'X6_DSCSPA1',;
             'X6_DSCENG1', 'X6_DESC2', 'X6_DSCSPA2', 'X6_DSCENG2', 'X6_CONTEUD', 'X6_CONTSPA', 'X6_CONTENG', 'X6_PROPRI' , 'X6_PYME' }
//Criacao do modulo SIGAGCP
	aAdd( aSX6, {Space(nTamFilial),'MV_GCPALDT','C','Etapas onde solicita alteracao da database','','','','','','','','','PB,HO,TP,AD,AC,PX','','','S',''} )
	aAdd( aSX6, {Space(nTamFilial),'MV_GCPHOMG','C','Arquivo Dot com o modelo do Aviso de Homologacao','','','','','','','','','GCP_EXTHOM','','','S',''} )
	aAdd( aSX6, {Space(nTamFilial),'MV_GCPDEST','C','Diretorio de Gravacao dos documentos relatorios','','','','','','','','','C:\WORDTMP\','','','S',''} )
	aAdd( aSX6, {Space(nTamFilial),'MV_GCPLOJ','C','Codigo da Loja dos Fornecedores participante','','','','','','','','','01','','','S',''} )
	aAdd( aSX6, {Space(nTamFilial),'MV_GCPMCLI','C','Modalidades que o participante e um cliente(SA1)','','','Ex: LL\LA','','','','','','LL\','LL\','LL\','S',''} )
	aAdd( aSX6, {Space(nTamFilial),"MV_GCPDOC",'C','Caminho para gravar os arquivos docs gerados','','','','','','','','','\samples\documents\gcp\doc\','','','S',''} )

	aAdd( aSX6, {Space(nTamFilial),"MV_GCPDOT",'C','Caminho onde se encontra os arquivos dot','','','','','','','','','\samples\documents\gcp\dot\','','','S',''} )
	aAdd( aSX6, {Space(nTamFilial),'MV_GCPTERM','C','Arquivo Dot com o modelo do Termo de Homologacao','','','','','','','','','GCP_TERHOM','','','S',''} )
	aAdd( aSX6, {Space(nTamFilial),'MV_GCPDESP','C','Arquivo Dot com o modelo do Termo de Despacho','','','','','','','','','GCP_DESP','','','S',''} )
	aAdd( aSX6, {Space(nTamFilial),"MV_GCPPRD",'C','Arquivo Dot com o modelo da Proposta de Resolucao',' de Diretoria','','','','','','','',"GCP_RESDIR",'','','S',''} )
	aAdd( aSX6, {Space(nTamFilial),"MV_GCPPORT",'N','Porta do servidor de SMTP','','','','','','','','',"25",'','','S',''} )

	aAdd( aSX6, {Space(nTamFilial),'MV_GCPPARE','L','Ativa o cadastro de área','','','','','','','','','.T.','','','S',''} )			              
			
			
//
// Atualizando dicionário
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

			cMsg := 'O parâmetro ' + aSX6[nI][2] + ' está com o conteúdo' + CRLF + ;
			'[' + RTrim( StrTran( SX6->X6_CONTEUD, ' ', '' ) ) + ']' + CRLF + ;
			', que é será substituido pelo NOVO conteúdo ' + CRLF + ;
			'[' + RTrim( StrTran( aSX6[nI][13]   , ' ', '' ) ) + ']' + CRLF + ;
			'Deseja substituir ? '

			If      lTodosSim
				nOpcA := 1
			ElseIf  lTodosNao
				nOpcA := 2
			Else
				nOpcA := Aviso( 'ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS', cMsg, { 'Sim', 'Não', 'Sim p/Todos', 'Não p/Todos' }, 3,'Diferença de conteúdo - SX6' )
				lTodosSim := ( nOpcA == 3 )
				lTodosNao := ( nOpcA == 4 )

				If lTodosSim
					nOpcA := 1
					lTodosSim := ApMsgNoYes( 'Foi selecionada a opção de REALIZAR TODAS alterações no SX6 e NÃO MOSTRAR mais a tela de aviso.' + CRLF + 'Confirma a ação [Sim p/Todos] ?' )
				EndIf

				If lTodosNao
					nOpcA := 2
					lTodosNao := ApMsgNoYes( 'Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SX6 que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso.' + CRLF + 'Confirma esta ação [Não p/Todos]?' )
				EndIf

			EndIf

			lContinua := ( nOpcA == 1 )

			If lContinua
				cTexto += 'Foi alterado o parâmetro ' + aSX6[nI][1] + aSX6[nI][2] + ' de [' + ;
				AllTrim( SX6->X6_CONTEUD ) + ']' + ' para [' + AllTrim( aSX6[nI][13] ) + ']' + CRLF
			EndIf

		Else
			lContinua := .F.
		EndIf

	Else
		cTexto += 'Foi incluído o parâmetro ' + aSX6[nI][1] + aSX6[nI][2] + ' Conteúdo [' + AllTrim( aSX6[nI][13] ) + ']'+ CRLF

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

		oProcess:IncRegua2( 'Atualizando Arquivos (SX6)...')

	EndIf

Next nI

cTexto += CRLF + 'Final da Atualizacao do SX6' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return aClone( aSX6 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ GCPAtuSX7 ³ Autor ³ Eduardo Nunes Cirqueira ³ Data ³ 16/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAGCP                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GCPAtuSX7(cTexto)

Local aEstrut   := {}
Local aSX7      := {}
Local cAlias    := ''
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )

cTexto  += 'Inicio da Atualizacao do SX7' + CRLF + CRLF

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}

//
// Campo CO1_MODALI
//
aAdd( aSX7, {'CO1_MODALI','001','Tabela("LF",M->CO1_MODALI,.F.)','CO1_DESMOD','P','N','',0,'','S',''} )
//
// Campo CO1_TIPO
//
aAdd( aSX7, {'CO1_TIPO  ','001','Tabela("LG",M->CO1_TIPO,.F.)','CO1_DESTIP','P','N','',0,'','S',''} )
//
// Campo CO1_TPAPR1
//
aAdd( aSX7, {'CO1_TPAPR1','001','Space(Len(CO1->CO1_APROV1))','CO1_APROV1','P','N','',0,'','S',''} )
//
// Campo CO1_TPAPR2
//
aAdd( aSX7, {'CO1_TPAPR2','001','Space(Len(CO1->CO1_APROV2))','CO1_APROV2','P','N','',0,'','S',''} )
//
// Campo CO1_REGRA
//
aAdd( aSX7, {'CO1_REGRA','001','CO0->CO0_DSCRGR','CO1_DSCRGR','P','S','CO0',1,'xFilial("CO0")+M->CO1_REGRA','S',''} )
//
// Campo CO2_CODPRO
//
aAdd( aSX7, {'CO2_CODPRO','001','GCPValDesc(M->CO2_CODPRO)','CO2_DESCR','P','N','',0,'','S',''} )
aAdd( aSX7, {'CO2_CODPRO','002','POSICIONE( "SB1", 1, XFILIAL( "SB1" ) + M->CO2_CODPRO, "B1_UM")','CO2_UM','P','N','',0,'','S',''} )
// 
// Campo CO3_LOJA
//
aAdd( aSX7, {'CO3_LOJA  ','001','Space(2)','CO3_LOJA','P','N','',0,'M->CO3_TIPO == "1"','S',''} )
//
// Campo CO3_TIPO
//
aAdd( aSX7, {'CO3_TIPO  ','001','Space(Len(CO3->CO3_CODIGO))','CO3_CODIGO','P','N','',0,'','S',''} )
aAdd( aSX7, {'CO3_TIPO  ','002','Space(Len(CO3->CO3_LOJA))','CO3_LOJA','P','N','',0,'','S',''} )
aAdd( aSX7, {'CO3_TIPO  ','003','Space(Len(SA2->A2_NOME))','CO3_NOME','P','N','',0,'','S',''} )
//
// Campo CO4_USU1
//
aAdd( aSX7, {'CO4_USU1  ','001','UsrRetName(M->CO4_USU1)','CO4_NUSU1','P','N','',0,'','S',''} )
//
// Campo CO4_USU2
//
aAdd( aSX7, {'CO4_USU2  ','001','UsrRetName(M->CO4_USU2)','CO4_NUSU2','P','N','',0,'','S',''} )
//
// Campo CO8_TIPO
//
aAdd( aSX7, {'CO8_TIPO  ','001','Tabela("LH",M->CO8_TIPO,.F.)','CO8_DESCTP','P','N','',0,'','S',''} )
//
// Campo CO3_TIPO
//
aAdd( aSX7, {'COC_CODIGO  ','001','SA2->A2_NOME','COC_NOME','P','S','SA2',1,'xFilial("SA2")+M->COC_CODIGO+ALLTRIM(M->COC_LOJA)','S',''} )
aAdd( aSX7, {'COC_LOJA  ','002','SA2->A2_NOME','COC_NOME','P','S','SA2',1,'xFilial("SA2")+M->COC_CODIGO+M->COC_LOJA','S',''} )
//
// Campo COD_MODALI
//
aAdd( aSX7, {'COD_MODALI','001','X5DESCRI()','COD_DESMOD','P','S','SX5',1,'xFilial("SX5")+"LF"+FwFldGet("COD_MODALI")','S',''} )
//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX7 ) )

dbSelectArea( 'SX7' )
dbSetOrder( 1 )

For nI := 1 To Len( aSX7 )

	If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ) )

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + '/'
			cTexto += 'Foi incluído o gatilho ' + aSX7[nI][1] + '/' + aSX7[nI][2] + CRLF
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
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ GCPAtuSXA ³ Autor ³ Eduardo Nunes Cirqueira ³ Data ³ 16/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXA                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAGCP                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GCPAtuSXA(cTexto)

Local aEstrut   := {}
Local aSXA      := {}
Local cAlias    := ''
Local nI        := 0
Local nJ        := 0

cTexto  += 'Inicio da Atualizacao do SXA' + CRLF + CRLF

aEstrut := { 'XA_ALIAS', 'XA_ORDEM', 'XA_DESCRIC', 'XA_DESCSPA', 'XA_DESCENG', 'XA_PROPRI' }


//
// Atualizando dicionário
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

		cTexto += 'Foi incluída a pasta ' + aSXA[nI][1] + '/' + aSXA[nI][2]  + CRLF

		oProcess:IncRegua2( 'Atualizando Arquivos (SXA)...')

	EndIf

Next nI

cTexto += CRLF + 'Final da Atualizacao do SXA' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return aClone( aSXA )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ GCPAtuSXB ³ Autor ³ Eduardo Nunes Cirqueira ³ Data ³ 16/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAGCP                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GCPAtuSXB(cTexto)
//  XB_ALIAS XB_TIPO XB_SEQ XB_COLUNA XB_DESCRI XB_DESCSPA XB_DESCENG XB_CONTEM

Local aEstrut   := {}
Local aSXB      := {}
Local cMsg      := ''
Local cAlias    := ''
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0

cTexto  += 'Inicio da Atualizacao do SXB' + CRLF + CRLF

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

//
// Consulta CO0
//
aAdd( aSXB, {'CO0','1','01','DB','Regra','Regra','Regra','CO0'} )
aAdd( aSXB, {'CO0','2','01','01','Regra','Regra','Regra',''} )
aAdd( aSXB, {'CO0','4','01','01','Regra','Regra','Regra','CO0_REGRA'} )
aAdd( aSXB, {'CO0','4','01','02','Descrição','Descrição','Descrição','CO0_DSCRGR'} )
aAdd( aSXB, {'CO0','5','01','','','','','CO0_REGRA'} )

//
// Consulta CO1
//
aAdd( aSXB, {'CO1','1','01','DB','Edital','Edital','Edital','CO1'} )
aAdd( aSXB, {'CO1','2','01','01','Edital','Edital','Edital',''} )
aAdd( aSXB, {'CO1','4','01','01','Edital','Edital','Edital','CO1_CODEDT'} )
aAdd( aSXB, {'CO1','4','01','02','Processo','Processo','Processo','CO1_NUMPRO'} )
aAdd( aSXB, {'CO1','5','01','','','','','CO1_CODEDT'} )
aAdd( aSXB, {'CO1','5','02','','','','','CO1_NUMPRO'} )

//
// Consulta CO4
//
aAdd( aSXB, {'CO4','1','01','DB','Area','Area','Area','CO4'} )
aAdd( aSXB, {'CO4','2','01','01','Cod. Area','Cod. Area','Cod. Area',''} )
aAdd( aSXB, {'CO4','2','02','02','Descr. Area','Descr. Area','Descr. Area',''} )
aAdd( aSXB, {'CO4','4','01','01','Cod. Area','Cod. Area','Cod. Area','CO4_CODARE'} )
aAdd( aSXB, {'CO4','4','01','02','Descr. Area','Descr. Area','Descr. Area','CO4_DESCR'} )
aAdd( aSXB, {'CO4','4','02','01','Descr. Area','Descr. Area','Descr. Area','CO4_DESCR'} )
aAdd( aSXB, {'CO4','4','02','02','Cod. Area','Cod. Area','Cod. Area','CO4_CODARE'} )
aAdd( aSXB, {'CO4','5','01','','','','','CO4->CO4_CODARE'} )
aAdd( aSXB, {'CO4','5','02','','','','','CO4->CO4_DESCR'} )
//
// Consulta CO5
//
aAdd( aSXB, {'CO5','1','01','DB','Aprovadores','Aprovadores','Aprovadores','CO5'} )
aAdd( aSXB, {'CO5','2','01','01','Codigo','Codigo','Codigo',''} )
aAdd( aSXB, {'CO5','4','01','01','Codigo','Codigo','Codigo','CO5_CODIGO'} )
aAdd( aSXB, {'CO5','4','01','02','Nome','Nome','Nome','CO5_NOME'} )
aAdd( aSXB, {'CO5','5','01','','','','','CO5->CO5_CODIGO'} )
//
// Consulta CO6
//
aAdd( aSXB, {'CO6','1','01','DB','Participantes-Fornec','Participantes-Fornec','Participantes-Fornec','CO6'} )
aAdd( aSXB, {'CO6','2','01','01','Codigo','Codigo','Codigo',''} )
aAdd( aSXB, {'CO6','3','01','01','Cadastra Novo','Registra Nuevo','Add New','01'} )
aAdd( aSXB, {'CO6','4','01','01','Codigo','Codigo','Codigo','CO6_CODIGO'} )
aAdd( aSXB, {'CO6','4','01','02','Nome','Nome','Nome','CO6_NOME'} )
aAdd( aSXB, {'CO6','5','01','','','','','CO6->CO6_CODIGO'} )
aAdd( aSXB, {'CO6','6','01','','','','','EMPTY(CO6->CO6_FORNEC) .AND. CO6->CO6_TIPO=="F"'} )
//
// Consulta CO6C
//
aAdd( aSXB, {'CO6C','1','01','DB','Participantes-Client','Participantes-Client','Participantes-Client','CO6'} )
aAdd( aSXB, {'CO6C','2','01','01','Codigo','Codigo','Codigo',''} )
aAdd( aSXB, {'CO6C','4','01','01','Codigo','Codigo','Codigo','CO6_CODIGO'} )
aAdd( aSXB, {'CO6C','4','01','02','Nome','Nome','Nome','CO6_NOME'} )
aAdd( aSXB, {'CO6C','5','01','','','','','CO6->CO6_CODIGO'} )
aAdd( aSXB, {'CO6C','6','01','','','','','EMPTY(CO6->CO6_FORNEC) .AND. CO6->CO6_TIPO=="C"'} )

aAdd( aSXB, {'_CO5','1','01','RE','Aprovadores','Aprovadores','Aprovadores','SX5'} )
aAdd( aSXB, {'_CO5','2','01','01','','','','GCPUSRF3()'} )
aAdd( aSXB, {'_CO5','5','01','','','','',''} )

aAdd( aSXB, {'_CO6','1','01','RE','Participantes','Participantes','Participantes','SX5'} )
aAdd( aSXB, {'_CO6','2','01','01','','','','GCRCO6F3()'} )
aAdd( aSXB, {'_CO6','5','01','','','','','M->CO3_CODIGO'} )

aAdd( aSXB, {'_CO4','1','01','RE','Etapas da Licitacao','Etapas da Licitacao','Etapas da Licitacao','SX5'} )
aAdd( aSXB, {'_CO4','2','01','01','','','','GCP01ETPF3()'} )
aAdd( aSXB, {'_CO4','5','01','','','','','M->CO4_ETAPAS'} )

//
// Consulta CO8
//
aAdd( aSXB, {'CO8','1','01','DB','Tipos de Modalidade','Tipos de Modalidade','Tipos de Modalidade','CO8'} )
aAdd( aSXB, {'CO8','2','01','01','Modalidade','Modalidade','Modalidade',''} )
aAdd( aSXB, {'CO8','4','01','01','Modalidade','Modalidade','Modalidade','CO8_MODALI'} )
aAdd( aSXB, {'CO8','4','01','02','Tipo Modal','Tipo Modal','Tipo Modal','CO8_TIPO'} )
aAdd( aSXB, {'CO8','4','01','03','Descr Tipo','Descr Tipo','Descr Tipo','CO8_DESCTP'} )
aAdd( aSXB, {'CO8','5','01','','','','','CO8->CO8_TIPO'} )
aAdd( aSXB, {'CO8','6','01','','','','','M->CO1_MODALI == CO8->CO8_MODALI'} )

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSXB ) )

dbSelectArea( 'SXB' )
dbSetOrder( 1 )

For nI := 1 To Len( aSXB )

	If !Empty( aSXB[nI][1] )

		If !SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )

			If !( aSXB[nI][1] $ cAlias )
				cAlias += aSXB[nI][1] + '/'
				cTexto += 'Foi incluída a consulta padrão ' + aSXB[nI][1] + CRLF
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

					cMsg := 'A consulta padrao ' + aSXB[nI][1] + ' está com o ' + SXB->( FieldName( nJ ) ) + ;
					' com o conteúdo' + CRLF + ;
					'[' + RTrim( AllToChar( SXB->( FieldGet( nJ ) ) ) ) + ']' + CRLF + ;
					', e este é diferente do conteúdo' + CRLF + ;
					'[' + RTrim( AllToChar( aSXB[nI][nJ] ) ) + ']' + CRLF +;
					'Deseja substituir ? '

					If      lTodosSim
						nOpcA := 1
					ElseIf  lTodosNao
						nOpcA := 2
					Else
						nOpcA := Aviso( 'ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS', cMsg, { 'Sim', 'Não', 'Sim p/Todos', 'Não p/Todos' }, 3,'Diferença de conteúdo - SXB' )
						lTodosSim := ( nOpcA == 3 )
						lTodosNao := ( nOpcA == 4 )

						If lTodosSim
							nOpcA := 1
							lTodosSim := ApMsgNoYes( 'Foi selecionada a opção de REALIZAR TODAS alterações no SXB e NÃO MOSTRAR mais a tela de aviso.' + CRLF + 'Confirma a ação [Sim p/Todos] ?' )
						EndIf

						If lTodosNao
							nOpcA := 2
							lTodosNao := ApMsgNoYes( 'Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SXB que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso.' + CRLF + 'Confirma esta ação [Não p/Todos]?' )
						EndIf

					EndIf

					If nOpcA == 1
						RecLock( 'SXB', .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
						dbCommit()
						MsUnLock()

						If !( aSXB[nI][1] $ cAlias )
							cAlias += aSXB[nI][1] + '/'
							cTexto += 'Foi Alterada a consulta padrao ' + aSXB[nI][1] + CRLF
						EndIf

					EndIf

				EndIf

			Next

		EndIf

	EndIf

	oProcess:IncRegua2( 'Atualizando Consultas Padroes (SXB)...' )

Next nI

cTexto += CRLF + 'Final da Atualizacao do SXB' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return aClone( aSXB )

                       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³GCPAtuSIX ³ Autor ³ Eduardo Nunes Cirqueira ³ Data ³ 16/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Funcao de processamento da gravacao do SIX                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAGCP                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GCPAtuSIX(cTexto)
Local aEstrut   := {}
Local aSIX      := {}
Local lAlt      := .F.
Local nI        := 0
Local nJ        := 0
Local cChkDUP	:= .F.

cTexto  += 'Inicio da Atualizacao do SIX' + CRLF + CRLF

aEstrut := {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

//
// Tabela CO1
//
aAdd( aSIX, {'CO1','1','CO1_FILIAL+CO1_CODEDT+CO1_NUMPRO','Cod. Edital + Num. Processo','Cod. Edital + Num. Processo','Cod. Edital + Num. Processo','S','','',''} )

// Tabela CO2
aAdd( aSIX, {'CO2','1','CO2_FILIAL+CO2_CODEDT+CO2_NUMPRO+CO2_CODPRO','Cod. Edital+Num.Processo+Produto','Cod. Edital+Num.Processo+Produto','Cod. Edital+Num.Processo+Produto','S','','','S'} )
aAdd( aSIX, {'CO2','2','CO2_FILIAL+CO2_CODEDT+CO2_NUMPRO+CO2_ITEM'  ,'Cod. Edital+Num.Processo+Item','Cod. Edital+Num.Processo+Item','Cod. Edital+Num.Processo+Item','S','','','S'} )
aAdd( aSIX, {'CO2','3','CO2_FILIAL+CO2_CODEDT+CO2_NUMPRO+CO2_LOTE','Cod. Edital+Num.Processo+Lote','Cod. Edital+Num.Processo+Lote','Cod. Edital+Num.Processo+Lote','S','','','S'} )

// Tabela CO3
aAdd( aSIX, {'CO3','1','CO3_FILIAL+CO3_CODEDT+CO3_NUMPRO+CO3_CODPRO+CO3_TIPO+CO3_CODIGO+CO3_LOJA','Cod. Edital+Nr. Processo+Produto+Tipo+Codigo+Loja','Cod. Edital+Nr. Processo+Produto+Tipo+Codigo+Loja','Cod. Edital+Nr. Processo+Produto+Tipo+Codigo+Loja','S','','','S'} )
aAdd( aSIX, {'CO3','2','CO3_FILIAL+CO3_CODEDT+CO3_NUMPRO+CO3_LOTE','Cod. Edital+Num.Processo+Lote','Cod. Edital+Num.Processo+Lote','Cod. Edital+Num.Processo+Lote','S','','','S'} )
aAdd( aSIX, {'CO3','3','CO3_FILIAL+CO3_CODEDT+CO3_NUMPRO+CO3_CODPRO+CO3_ITEM+CO3_LOTE','Cod. Edital+Num.Processo+Produto+Item+Lote','Cod. Edital+Num.Processo+Produto+Item+Lote','Cod. Edital+Num.Processo+Produto+Item+Lote','S','','','S'} )

// Tabela CO4
aAdd( aSIX, {'CO4','1','CO4_FILIAL+CO4_CODARE','Cod. Area','Cod. Area','Cod. Area','S','','','S'} )
aAdd( aSIX, {'CO4','2','CO4_FILIAL+CO4_DESCR','Descr. Area','Descr. Area','Descr. Area','S','','','S'} )   
aAdd( aSIX, {'CO4','3','CO4_FILIAL+CO4_USU1','Usuário 1','Usuário 1','Usuário 1','S','','','S'} )
aAdd( aSIX, {'CO4','4','CO4_FILIAL+CO4_USU2','Usuário 2','Usuário 2','Usuário 2','S','','','S'} )

// Tabela CO5
aAdd( aSIX, {'CO5','1','CO5_FILIAL+CO5_CODIGO','Codigo','Codigo','Codigo','S','','','S'} )

// Tabela CO6
aAdd( aSIX, {'CO6','1','CO6_FILIAL+CO6_CODIGO','Codigo','Codigo','Codigo','S','','','S'} )

// Tabela CO7
aAdd( aSIX, {'CO7','1','CO7_FILIAL+CO7_CODEDT+CO7_NUMPRO+CO7_SEQ+CO7_DTMOV+CO7_HRMOV','Cod. Edital+Nr. Processo+Sequecial+Dt Movimento+Hr Movimento','Cod. Edital+Nr. Processo+Sequecial+Dt Movimento+Hr Movimento','Cod. Edital+Nr. Processo+Sequecial+Dt Movimento+Hr Movimento','S','','','S'} )

// Tabela CO8
aAdd( aSIX, {'CO8','1','CO8_FILIAL+CO8_MODALI+CO8_TIPO','Modalidade+Tipo Prazo','Modalidade+Tipo Prazo','Modalidade+Tipo Prazo','S','','','S'} )

// Tabela CO9
aAdd( aSIX, {'CO9','1','CO9_FILIAL+CO9_CODEDT+CO9_NUMPRO+CO9_ITEM','Cod. Edital+Nr. Processo+Item','Cod. Edital+Nr. Processo+Item','Cod. Edital+Nr. Processo+Item','S','','','S'} )

// Tabela COC
aAdd( aSIX, {'COC','1','COC_FILIAL+COC_CODEDT+COC_NUMPRO+COC_ITEMED+COC_CODIGO+COC_LOJA','Nome','Nome','Nome','S','','','S'} )

// Tabela CO0
aAdd( aSIX, {'CO0','1','CO0_FILIAL+CO0_REGRA','Regra','Regra','Regra','S','','','S'} )

// Tabela COD
aAdd( aSIX, {'COD','1','COD_FILIAL+COD_REGRA+COD_ESPECI+COD_ITEM','Regra+Especie+Item','Regra+Especie+Item','Regra+Especie+Item','S','','','S'} )

SIX->(dbSetOrder(1))

// Tabela SC1
SIX->(dbSeek('SC2'))
SIX->(dbSkip(-1))
aAdd( aSIX, {'SC1',Soma1(SIX->ORDEM),'C1_FILIAL+C1_CODED+C1_NUMPR+C1_PRODUTO+C1_NUM+C1_ITEM','Cod. Edital+Nr. Processo + Produto + Numero da SC + Item da SC','Cod. Edital+Nr. Processo + Produto + Numero da SC + Item da SC','Cod. Edital+Nr. Processo + Produto + Numero da SC + Item da SC','N','','GCP01','N'} )

// Tabela SC7
SIX->(dbSeek('SC8'))
SIX->(dbSkip(-1))
aAdd( aSIX, {'SC7',Soma1(SIX->ORDEM),'C7_FILIAL+C7_CODED+C7_NUMPR','Cod. Edital+Nr. Processo','Cod. Edital+Nr. Processo','Cod. Edital+Nr. Processo','S','','GCP01','S'} )

// Tabela SC8
SIX->(dbSeek('SC9'))
SIX->(dbSkip(-1))
aAdd( aSIX, {'SC8',Soma1(SIX->ORDEM),'C8_FILIAL+C8_CODED+C8_NUMPR','Cod. Edital+Nr. Processo + Produto + Numero da SC + Item da SC','Cod. Edital+Nr. Processo + Produto + Numero da SC + Item da SC','Cod. Edital+Nr. Processo + Produto + Numero da SC + Item da SC','N','','GCP01','N'} )

// Tabela CN9
SIX->(dbSeek('CNA'))
SIX->(dbSkip(-1))
aAdd( aSIX, {'CN9',Soma1(SIX->ORDEM),'CN9_FILIAL+CN9_CODED+CN9_NUMPR','Cod. Edital+Nr. Processo','Cod. Edital+Nr. Processo','Cod. Edital+Nr. Processo','S','','GCP01','S'} )

// Tabela CNC
SIX->(dbSeek('CND'))
SIX->(dbSkip(-1))
aAdd( aSIX, {'CNC',Soma1(SIX->ORDEM),'CNC_FILIAL+CNC_CODED+CNC_NUMPR','Cod. Edital+Nr. Processo','Cod. Edital+Nr. Processo','Cod. Edital+Nr. Processo','S','','GCP01','S'} )

//
// Atualizando dicionário
//

oProcess:SetRegua2(Len(aSIX))

dbSelectArea('SIX')
SIX->(dbSetOrder(1))
For nI := 1 To Len(aSIX)
	cChkDUP := .F.
	SIX->(Dbseek(aSIX[nI,1]))
	while !SIX->(EOF()) .And. SIX->INDICE == aSIX[nI,1]
		if 	StrTran(Upper(AllTrim(SIX->CHAVE)),' ','') == StrTran(Upper(AllTrim(aSIX[nI,3])),' ','')
			cChkDUP := .T.				
		EndIf 
		SIX->(DBSKIP())
    EndDO 
	If !cChkDUP
		If !(lAlt := SIX->(dbSeek(aSIX[nI,1]+aSIX[nI,2])))
			RecLock('SIX',.T.)
			cTexto += 'Índice criado ' + aSIX[nI][1] + '/' + aSIX[nI][2] + ' - ' + aSIX[nI][3] + CRLF
		EndIf
	
		If !lAlt .Or. !	StrTran(Upper(AllTrim(CHAVE)		),' ','') == ;
		    			StrTran(Upper(AllTrim(aSIX[nI,3])	),' ','')
			aAdd(aArqUpd,aSIX[nI,1])
			
			If lAlt
				TcInternal(60,RetSqlName(aSIX[nI,1])+"|"+RetSqlName(aSIX[nI,1])+aSIX[nI,2]) //-- Exclui fisicamente no banco
				RecLock('SIX',.F.)
				cTexto += 'Índice alterado ' +aSIX[nI,1] + '/' +aSIX[nI,2] +' - ' +aSIX[nI,3] +CRLF
			EndIf
	
			For nJ := 1 To Len(aSIX[nI])
				If FieldPos(aEstrut[nJ]) > 0
					FieldPut(FieldPos(aEstrut[nJ]),aSIX[nI,nJ])
				EndIf
			Next nJ
		EndIf

		dbCommit()
		MsUnLock()

		oProcess:IncRegua2('Atualizando índices...')
	EndIf 
Next nI

cTexto += CRLF +'Final da Atualizacao do SIX' +CRLF +Replicate( '-', 128 ) +CRLF +CRLF

Return aClone(aSIX)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ GCPAtuSX9 º Autor ³ Microsiga          º Data ³  19/05/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX9 - Relacionament  ³±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ AtuSX9ACD                                                   ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GCPAtuSX9( cTexto )
Local aEstrut   := {}
Local aSX9      := {}
Local cAlias    := ''
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX9->X9_DOM )

cTexto  += 'Inicio da Atualizacao do SX9' + CRLF + CRLF

aEstrut := { 'X9_DOM'   , 'X9_IDENT'  , 'X9_CDOM'   , 'X9_EXPDOM', 'X9_EXPCDOM' ,'X9_PROPRI', ;
             'X9_LIGDOM', 'X9_LIGCDOM', 'X9_CONDSQL', 'X9_USEFIL', 'X9_ENABLE' }

// Relacionamento CO1
AADD(aSX9, { 'CO1'   , '', 'CNC'  , 'CO1_CODEDT+CO1_NUMPRO', 'CNC_CODED+CNC_NUMPR' ,'S','1', 'N', '', 'S', 'S' })
AADD(aSX9, { 'CO1'   , '', 'SC7'  , 'CO1_CODEDT+CO1_NUMPRO', 'C7_CODED+C7_NUMPR' ,'S','1', 'N', '', 'S', 'S' })
AADD(aSX9, { 'CO1'   , '', 'CN9'  , 'CO1_CODEDT+CO1_NUMPRO', 'CN9_CODED+CN9_NUMPR' ,'S','1', 'N', '', 'S', 'S' })
AADD(aSX9, { 'CO1'   , '', 'CO7'  , 'CO1_CODEDT+CO1_NUMPRO', 'CO7_CODEDT+CO7_NUMPRO' ,'S','1', 'N', '', 'S', 'S' })

// Relacionamento CO2
AADD(aSX9, { 'CO2'   , '', 'CO1'  , 'CO2_CODEDT+CO2_NUMPRO', 'CO1_CODEDT+CO1_NUMPRO' ,'S','1', 'N', '', 'S', 'S' })
AADD(aSX9, { 'CO2'   , '', 'CO3'  , 'CO2_CODEDT+CO2_NUMPRO+CO2_CODPRO', 'CO3_CODEDT+CO3_NUMPRO+CO3_CODPRO' ,'S','1', 'N', '', 'S', 'S' })
AADD(aSX9, { 'CO2'   , '', 'COC'  , 'CO2_CODEDT+CO2_NUMPRO+CO2_CODPRO', 'COC_CODEDT+COC_NUMPRO+COC_CODPRO' ,'S','1', 'N', '', 'S', 'S' })

// Relacionamento CO3
AADD(aSX9, { 'CO6'   , '', 'CO3'  , 'CO6_CODIGO', 'CO3_CODIGO' ,'S','1', 'N', '', 'S', 'S' })

// Relacionamento CO8
AADD(aSX9, { 'CO8'   , '', 'CO1'  , 'CO8_MODALI+CO8_TIPO', 'CO1_MODALI+CO1_TIPO' ,'S','1', 'N', '', 'S', 'S' })

// Relacionamento SC1
AADD(aSX9, { 'SC1'   , '', 'CO1'  , 'C1_CODED+C1_NUMPR', 'CO1_CODEDT+CO1_NUMPRO' ,'S','1', 'N', '', 'S', 'S' })
AADD(aSX9, { 'SC1'   , '', 'SC8'  , 'C1_COTACAO+C1_PRODUTO+C1_IDENT', 'C8_NUM+C8_PRODUTO+C8_ITEM' ,'S','N', '1', '', 'S', 'S' })

// Relacionamento SC5
AADD(aSX9, { 'SC5'   , '', 'CO1'  , 'C5_CODED+C5_NUMPR', 'CO1_CODEDT+CO1_NUMPRO' ,'S','1', 'N', '', 'S', 'S' })

// Relacionamento SC8
AADD(aSX9, { 'SC8'   , '', 'CO1'  , 'C8_CODED+C8_NUMPR', 'CO1_CODEDT+CO1_NUMPRO' ,'S','N', '1', '', 'S', 'S' })

// Relacionamento CN9
AADD(aSX9, { 'CN9'   , '', 'CO1'  , 'CN9_CODED+CN9_NUMPR', 'CO1_CODEDT+CO1_NUMPRO' ,'S','1', 'N', '', 'S', 'S' })

//
// Atualizando dicionário
// 
oProcess:SetRegua2( Len( aSX9 ) )

DbSelectArea( 'SX9' )

For nI := 1 To Len( aSX9 )
	DbSetOrder( 2 )   
	If !SX9->( dbSeek( PadR( aSX9[nI][3], nTamSeek)+PadR( aSX9[nI][1], nTamSeek)))

		If !( aSX9[nI][1] $ cAlias )
			cAlias += aSX9[nI][1] + '/'
			cTexto += 'Foi incluído o Relacionamento ' + aSX9[nI][1] +'/'+ aSX9[nI][3] + CRLF
		EndIf
		aSX9[nI][2]:= ProxIdent(PadR( aSX9[nI][1], nTamSeek),PadR(aSX9[nI][3],nTamSeek)) //Identificador
		RecLock( 'SX9', .T. )
	Else

		If !( aSX9[nI][1] $ cAlias )
			cAlias += aSX9[nI][1] + '/'
			cTexto += 'Foi alterado o Relacionamento ' + aSX9[nI][1] +'/'+ aSX9[nI][3] + CRLF
		EndIf
		aSX9[nI][2] := ProxIdent(PadR( aSX9[nI][1], nTamSeek),PadR(aSX9[nI][3],nTamSeek)) //Identificador
		RecLock( 'SX9', .F. )
	EndIf

	For nJ := 1 To Len( aSX9[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSX9[nI][nJ] )
		EndIf
	Next nJ

	dbCommit()
	MsUnLock()

	oProcess:IncRegua2( 'Atualizando Arquivos (SX9)...')

Next nI


AADD(aSX9, { 'X9_DOM'   , 'X9_IDENT'  , 'X9_CDOM'   , 'X9_EXPDOM', 'X9_EXPCDOM' ,'X9_PROPRI','X9_LIGDOM', 'X9_LIGCDOM', 'X9_CONDSQL', 'X9_USEFIL', 'X9_ENABLE' })

cTexto += CRLF + 'Final da Atualizacao do SX9' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return aClone( aSX9 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³TamSXG ³ Autor ³ Alvaro Camillo Neto  	³ Data ³ 14/01/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Função que retorna tamanho do campo                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Geral                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GCPTamSXG(cGrupo,nTamPad)
Local nSize := 0

DbSelectArea("SXG")
DbSetOrder(1)

IF DbSeek(cGrupo)
	nSize := SXG->XG_SIZE
Else
	nSize := nTamPad
Endif

Return nSize

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ProxSX3  ³ Autor ³ --------------------- ³ Data ³ 23/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a próxima ordem disponivel no SX3 para o ALIAS     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGAGCP                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProxSX3(cAlias,cCpo)
Local aArea 	:= GetArea()
Local aAreaSX3 	:= SX3->(GetArea())
Local nOrdem	:= 0
Local nPosOrdem	:= 0

Static aOrdem	:= {}

Default cCpo	:= ""

IF !Empty(cCpo)
	SX3->(DbSetOrder(2))
	IF SX3->(MsSeek(cCpo))
		nOrdem := Val(RetAsc(SX3->X3_ORDEM,3,.F.))
	ENDIF
ENDIF

IF Empty(cCpo) .OR. nOrdem == 0

	IF (nPosOrdem := aScan(aOrdem, {|aLinha| aLinha[1] == cAlias})) == 0
	
		SX3->(dbSetOrder(1))
		SX3->(MsSeek(cAlias))
		WHILE SX3->(!EOF()) .AND. SX3->X3_ARQUIVO == cAlias
			nOrdem++
			SX3->(dbSkip())
		END	
		nOrdem++
		AADD(aOrdem,{cAlias,nOrdem})
	
	ELSE
    	aOrdem[nPosOrdem][2]++
		nOrdem := aOrdem[nPosOrdem][2]

    ENDIF

ENDIF

RestArea(aAreaSX3)
RestArea(aArea)
Return RetAsc(Str(nOrdem),2,.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºRotina    ³ ProxIdent  º Autor ³ Aecio Ferreira Gomes º Data ³  15/06/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Retorna Proxima numeração do ID do  relacionamento quando	  º±±
±±º			 ³ novo registro, caso contrario, retorna o ID posicionado.		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GCPAtuSX9                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1 = Alias dominio do relacionamento					      º±±
±±º			 ³ ExpC2 = Alias contra dominio do relacionamento		     	  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProxIdent(cDominio, cCDominio)  
Local cIdent := ''
Local aIdent := {}
Local aArea	 := GetArea()

DbSelectArea( 'SX9' )
DbSetOrder( 2 )   

cIdent:= StrZero(Val("1"),Len(X9_IDENT))

If DbSeek(cCDominio+cDominio)
	cIdent := X9_IDENT
Else              
	DbSetOrder( 1 )   
	If DbSeek(cDominio)
		While !Eof() .And. cDominio == X9_DOM
			AADD(aIdent,X9_IDENT)
			DbSkip()
		End              
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ordena o array para pegar a ultima numeração do identificador³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(aIdent)
			aSort(aIdent,,,{|x,y| x > y})
			cIdent:= Soma1(aIdent[1])
		EndIf
	EndIf
EndIf

RestArea(aArea)
Return(cIdent)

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
	ApMsgStop( STR0030 ) //'Não foi possível abrir SM0 exclusivo.'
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

oDlg:cToolTip := STR0031 //'Tela para Múltiplas Seleções de Empresas/Filiais'

oDlg:cTitle := STR0032 //'Selecione a(s) Empresa(s) para Atualização'

@ 10, 10 Listbox  oLbx Var  cVar Fields Header ' ', ' ', STR0033 Size 178, 095 Of oDlg Pixel //'Empresa'
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt STR0034   Message STR0035 Size 40, 007 Pixel Of oDlg; //'Todos'###'Marca / Desmarca Todos'
on Click MarcaTodos( lChk, @aVetor, oLbx )

@ 123, 10 Button oButInv Prompt '&Inverter'  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message STR0036 Of oDlg //'Inverter Seleção'

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt STR0033 Size  40, 08 Of oDlg Pixel //'Empresa'
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture '@!'  Valid (  cMascEmp := StrTran( cMascEmp, ' ', '?' ), cMascFil := StrTran( cMascFil, ' ', '?' ), oMascEmp:Refresh(), .T. ) ;
Message STR0037  Of oDlg //'Máscara Empresa ( ?? )'
@ 123, 50 Button oButMarc Prompt '&Marcar'    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message STR0038    Of oDlg //'Marcar usando máscara ( ?? )'
@ 123, 90 Button oButDMar Prompt '&Desmarcar' Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message STR0039 Of oDlg //'Desmarcar usando máscara ( ?? )'

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop STR0040  Enable Of oDlg //'Confirma a Seleção'
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop STR0041 Enable Of oDlg //'Abandona a Seleção'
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
±±º Programa ³ MyOpenSM º Autor ³ Microsiga          º Data ³  19/05/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento abertura do SM0 modo exclusivo     ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ MyOpenSM                                                   ³±±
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
	ApMsgStop( 'Não foi possível a abertura da tabela ' + ;
		'de empresas de forma exclusiva.', 'ATENÇÃO' )
EndIf

Return lOpen

