#include "UPDTMK71.CH"
#INCLUDE 'PROTHEUS.CH'
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ UPDTMK71 บ Autor ณ TOTVS Protheus     บ Data ณ  26/07/2013 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ UPDTMK71   - Gerado por EXPORDIC / Upd. V.4.5.2 EFS        ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function UPDTMK74()

Local   aSay     := {}
Local   aButton  := {}
Local   aMarcadas:= {}
Local   cTitulo  := STR0001//'ATUALIZAวรO DE DICIONมRIOS E TABELAS'
Local   cDesc1   := STR0114//"Esta rotina tem como fun็ใo fazer  a atualiza็ใo  dos dicionแrios do Sistema ( SX?/SIX"
Local   cDesc2   := STR0115//Este processo deve ser executado em modo EXCLUSIVO, ou seja nใo podem haver outros
Local   cDesc3   := STR0002//'usuแrios  ou  jobs utilizando  o sistema.  ษ extremamente recomendav้l  que  se  fa็a um'
Local   cDesc4   := STR0003//'BACKUP  dos DICIONมRIOS  e da  BASE DE DADOS antes desta atualiza็ใo, para que caso '
Local   cDesc5   := STR0004//'ocorra eventuais falhas, esse backup seja ser restaurado.'
Local   cDesc6   := ''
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
//aAdd( aSay, cDesc6 )
//aAdd( aSay, cDesc7 )

// Botoes Tela Inicial
aAdd(  aButton, {  1, .T., { || lOk := .T., FechaBatch() } } )
aAdd(  aButton, {  2, .T., { || lOk := .F., FechaBatch() } } )

FormBatch(  cTitulo,  aSay,  aButton )

If lOk
	aMarcadas := EscEmpresa()

	If !Empty( aMarcadas )
		If  MsgNoYes( 'Confirma a atualiza็ใo dos dicionแrios ?', cTitulo )
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, STR0006, STR0005, .F. )//'Aguarde, atualizando ...'//'Atualizando'
			oProcess:Activate()

			If lOk
				Final( STR0007 )//'Atualiza็ใo Concluํda.'
			Else
				Final( STR0008 )//'Atualiza็ใo nใo Realizada.'
			EndIf

		Else
			MsgStop( STR0009, 'UPDTMK71' )//'Atualiza็ใo nใo Realizada.'

		EndIf

	Else
		MsgStop( STR0010, 'UPDTMK71' )//'Atualiza็ใo nใo Realizada.'

	EndIf

EndIf

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ TOTVS Protheus     บ Data ณ  26/07/2013 บฑฑ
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
Local   cAux      := ''
Local   cFile     := ''
Local   cFileLog  := ''
Local   cMask     := STR0011//'Arquivos Texto (*.TXT)|*.txt|'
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

If ( lOpen := MyOpenSm0(.T.) )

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

	SM0->( dbCloseArea() )

	If lOpen

		For nI := 1 To Len( aRecnoSM0 )

			If !( lOpen := MyOpenSm0(.F.) )
				MsgStop( STR0013 + aRecnoSM0[nI][2] + STR0012 )//' nใo efetuada.'//'Atualiza็ใo da empresa '
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			cTexto += Replicate( '-', 128 ) + CRLF
			cTexto += 'Empresa : ' + SM0->M0_CODIGO + '/' + SM0->M0_NOME + CRLF + CRLF

			oProcess:SetRegua1( 8 )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX2         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( 'Dicionแrio de arquivos - ' + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' )
			FSAtuSX2( @cTexto )
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX3         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			FSAtuSX3( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SIX         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( 'Dicionแrio de ํndices - ' + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' )
			FSAtuSIX( @cTexto )

			oProcess:IncRegua1( 'Dicionแrio de dados - ' + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' )
			oProcess:IncRegua2( STR0014)//'Atualizando campos/ํndices'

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
					MsgStop( STR0017 + aArqUpd[nX] + STR0015, STR0016 )//'. Verifique a integridade do dicionแrio e da tabela.'//'ATENวรO'//'Ocorreu um erro desconhecido durante a atualiza็ใo da tabela : '
					cTexto += STR0018 + aArqUpd[nX] + CRLF//'Ocorreu um erro desconhecido durante a atualiza็ใo da estrutura da tabela : '
				EndIf

				If cTopBuild >= '20090811' .AND. TcInternal( 89 ) == 'CLOB_SUPPORTED'
					TcInternal( 25, 'OFF' )
				EndIf

			Next nX

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX6         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( 'Dicionแrio de parโmetros - ' + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' )
			FSAtuSX6( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX7         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( 'Dicionแrio de gatilhos - ' + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' )
			FSAtuSX7( @cTexto )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza os helps                 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0019  + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' )//'Helps de Campo - '
			FSAtuHlp( @cTexto )

			RpcClearEnv()

		Next nI

		If MyOpenSm0(.T.)

			cAux += Replicate( '-', 128 ) + CRLF
			cAux += Replicate( ' ', 128 ) + CRLF
			cAux += STR0020 + CRLF//'LOG DA ATUALIZACAO DOS DICIONมRIOS'
			cAux += Replicate( ' ', 128 ) + CRLF
			cAux += Replicate( '-', 128 ) + CRLF
			cAux += CRLF
			cAux += STR0021        + CRLF//' Dados Ambiente'
			cAux += STR0022  + CRLF//' --------------------'
			cAux += STR0023 + cEmpAnt + '/' + cFilAnt  + CRLF//' Empresa / Filial...: '
			cAux += STR0024 + Capital( AllTrim( GetAdvFVal( 'SM0', 'M0_NOMECOM', cEmpAnt + cFilAnt, 1, '' ) ) ) + CRLF//' Nome Empresa.......: '
			cAux += STR0025 + Capital( AllTrim( GetAdvFVal( 'SM0', 'M0_FILIAL' , cEmpAnt + cFilAnt, 1, '' ) ) ) + CRLF//' Nome Filial........: '
			cAux += STR0026 + DtoC( dDataBase )  + CRLF//' DataBase...........: '
			cAux += STR0027 + DtoC( Date() ) + ' / ' + Time()  + CRLF//' Data / Hora Inicio.: '
			cAux += STR0028 + GetEnvServer()  + CRLF//' Environment........: '
			cAux += STR0029 + GetSrvProfString( STR0030, '' )  + CRLF//' StartPath..........: '//'StartPath'
			cAux += STR0031 + GetSrvProfString( 'RootPath', '' )  + CRLF//' RootPath...........: '
			cAux += STR0032 + GetVersao(.T.)  + CRLF//' Versao.............: '
			cAux += STR0033 + __cUserId + ' ' +  cUserName + CRLF//' Usuario TOTVS    ..: '
			cAux += STR0034 + GetComputerName()  + CRLF//' Computer Name......: '

			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				cAux += ' '  + CRLF
				cAux += STR0035 + CRLF//' Dados Thread'
				cAux += STR0036  + CRLF//' --------------------'
				cAux += STR0037 + aInfo[nPos][1] + CRLF//' Usuario da Rede....: '
				cAux += STR0038 + aInfo[nPos][2] + CRLF//' Estacao............: '
				cAux += STR0039 + aInfo[nPos][5] + CRLF//' Programa Inicial...: '
				cAux += STR0040 + aInfo[nPos][6] + CRLF//' Environment........: '
				cAux += STR0041 + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), '' ), Chr( 10 ), '' ) )  + CRLF//' Conexao............: '
			EndIf
			cAux += Replicate( '-', 128 ) + CRLF
			cAux += CRLF

			cTexto := cAux + cTexto + CRLF

			cTexto += Replicate( '-', 128 ) + CRLF
			cTexto += STR0042 + DtoC( Date() ) + ' / ' + Time()  + CRLF//' Data / Hora Final.: '
			cTexto += Replicate( '-', 128 ) + CRLF

			cFileLog := MemoWrite( CriaTrab( , .F. ) + STR0043, cTexto )//'.log'

			Define Font oFont Name STR0044 Size 5, 12//'Mono AS'

			Define MsDialog oDlg Title STR0045 From 3, 0 to 340, 417 Pixel//'Atualizacao concluida.'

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
ฑฑบ Programa ณ FSAtuSX2 บ Autor ณ TOTVS Protheus     บ Data ณ  26/07/2013 บฑฑ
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
Local cModo     := ''

cTexto  += 'Inicio da Atualizacao do SX2' + CRLF + CRLF

aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG",;
			  "X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_UNICO","X2_PYME"}

dbSelectArea( 'SX2' )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )
cModo := SX2->X2_MODO
/******************************************************************************************
* Adiciona as informacoes das tabelas num array, para trabalho posterior
******************************************************************************************/
aAdd(aSX2,{	"AAV",; 								//Chave
			cPath,;									//Path
			"AAV"+cEmpr,;							//Nome do Arquivo
			"Regras de Transf. Automatica",;		 			//Nome Port
			"Regras de Transf. Automatica",;		 			//Nome Port
			"Regras de Transf. Automatica",;		 			//Nome Port
			0,;									//Delete
			cModo,;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"",;						//Unico
			"S"})								//Modulo
//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( 'SX2' )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	oProcess:IncRegua2( STR0046)//'Atualizando Arquivos (SX2)...'

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + '/'
			cTexto += STR0047 + aSX2[nI][1] + CRLF//'Foi incluํda a tabela '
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
				cTexto += STR0048 + aSX2[nI][1] + CRLF//'Foi alterada chave unica da tabela '
			Else
				cTexto += STR0049 + aSX2[nI][1] + CRLF//'Foi criada   chave unica da tabela '
			EndIf
		EndIf

	EndIf

Next nI

cTexto += CRLF + STR0050 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF//'Final da Atualizacao do SX2'

Return aClone( aSX2 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX3 บ Autor ณ TOTVS Protheus     บ Data ณ  26/07/2013 บฑฑ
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
Local cTabela   := ''
Local cOrdem    := ''
Local cCampo    := ''

cUsadoObr	:= "€€€€€€€€€€€€€€ฐ"
cReservObr	:= "€"
cUsadoOpc	:= "€€€€€€€€€€€€€€ "
cReservOpc	:= "€"
cUsadoNao	:= "€€€€€€€€€€€€€€€"
cReservNao	:= "€€"

cTexto  += 'Inicio da Atualizacao do SX3' + CRLF + CRLF

aEstrut := { 'X3_ARQUIVO', 'X3_ORDEM'  , 'X3_CAMPO'  , 'X3_TIPO'   , 'X3_TAMANHO', 'X3_DECIMAL',;
             'X3_TITULO' , 'X3_TITSPA' , 'X3_TITENG' , 'X3_DESCRIC', 'X3_DESCSPA', 'X3_DESCENG',;
             'X3_PICTURE', 'X3_VALID'  , 'X3_USADO'  , 'X3_RELACAO', 'X3_F3'     , 'X3_NIVEL'  ,;
             'X3_RESERV' , 'X3_CHECK'  , 'X3_TRIGGER', 'X3_PROPRI' , 'X3_BROWSE' , 'X3_VISUAL' ,;
             'X3_CONTEXT', 'X3_OBRIGAT', 'X3_VLDUSER', 'X3_CBOX'   , 'X3_CBOXSPA', 'X3_CBOXENG',;
             'X3_PICTVAR', 'X3_WHEN'   , 'X3_INIBRW' , 'X3_GRPSXG' , 'X3_FOLDER' , 'X3_PYME'     }

//
// Tabela AAV
//
cTabela := "AAV"  
cOrdem := "01"
cCampo := Padr('AAV_FILIAL',Len(SX3->X3_CAMPO))
// Projeto TDI - TFEGRP Transferencia Automatica de Chamados por condicao
aAdd(aSX3,{	cTabela,;					//Arquivo
			cOrdem,;							//Ordem
			'AAV_FILIAL',;							//Campo
			'C',;								//Tipo
			FWGETTAMFILIAL ,;				//Tamanho
			0,;								//Decimal
			"Filial",;						//Titulo
			"Filial",;						//Titulo SPA
			"Filial",;						//Titulo ENG
			"Filial",;						//Descricao
			"Filial",;						//Descricao SPA
			"Filial",;						//Descricao ENG
			'@!',;							//Picture
			'',;								//VALID
			cUsadoNao,;						//USADO
			'',;								//RELACAO
			'',;								//F3
			1,;								//NIVEL
			cReservNao,;					//RESERV
			'',;								//CHECK
			'',;								//TRIGGER
			'S',;								//PROPRI
			'N',;								//BROWSE
			'V',;								//VISUAL
			'R',;								//CONTEXT
			'',;								//OBRIGAT
			'',;								//VLDUSER
			'',;								//CBOX
			'',;								//CBOX SPA
			'',;								//CBOX ENG
			'',;								//PICTVAR
			'',;								//WHEN
			'',;								//INIBRW
			'',;								//SXG
			'1',;								//FOLDER
			'S'})								//PYME

cCampo := Padr('AAV_CODIGO',Len(SX3->X3_CAMPO))
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	cTabela,;					//Arquivo
			cOrdem,;							//Ordem
			cCampo,;							//Campo
			'C'						,; //X3_TIPO
			10							,; //X3_TAMANHO
			0							,; //X3_DECIMAL
			"Codigo"					,; //X3_TITULO
			"Codigo"   				,; //X3_TITSPA
			"Codigo"     			,; //X3_TITENG
			"Codigo da Regra"		,; //X3_DESCRIC
			"Codigo da Regra"		,; //X3_DESCSPA
			"Codigo da Regra"		,; //X3_DESCENG
			'@!'						,; //X3_PICTURE
			'NaoVazio()',; //X3_VALID
			cUsadoObr ,; // '€€€€€€€€€€€€€€ฐ'		,; //X3_USADO
			'GetSXENum( "AAV", "AAV_CODIGO" )'	,; //X3_RELACAO
			''							,; //X3_F3
			1							,; //X3_NIVEL
			cReservObr ,; // '€'						,; //X3_RESERV
			''							,; //X3_CHECK
			''							,; //X3_TRIGGER
			'S'						,; //X3_PROPRI
			'S'						,; //X3_BROWSE
			'V'						,; //X3_VISUAL
			'R'						,; //X3_CONTEXT
			''							,; //X3_OBRIGAT
			''							,; //X3_VLDUSER
			''							,; //X3_CBOX
			''							,; //X3_CBOXSPA
			''							,; //X3_CBOXENG
			''							,; //X3_PICTVAR
			''							,; //X3_WHEN
			''							,; //X3_INIBRW
			''							,; //X3_GRPSXG
			''							,; //X3_FOLDER
			''							} ) //X3_PYME
			
cCampo := Padr('AAV_ASSUNT',Len(SX3->X3_CAMPO))
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	cTabela,;					//Arquivo
			cOrdem,;							//Ordem
			cCampo,;							//Campo
			'C',;								//X3_TIPO
			Len(SX5->X5_CHAVE),; 		//X3_TAMANHO
			0,; 								//X3_DECIMAL
			"Cod.Assunto"				,; //X3_TITULO
			"Cod.Assunto"   			,; //X3_TITSPA
			"Cod.Assunto"     			,; //X3_TITENG
			"Codigo do Assunto"		,; //X3_DESCRIC
			"Codigo do Assunto"		,; //X3_DESCSPA
			"Codigo do Assunto"		,; //X3_DESCENG
			"@!"							,; //X3_PICTURE
			'if(FindFunction("TK560VLD"),TK560VLD("AAV_ASSUNT"),.T.)',; //X3_VALID
			cUsadoObr 					,; // '€€€€€€€€€€€€€€ฐ'		,; //X3_USADO
			''								,; //X3_RELACAO
			'T1'							,; //X3_F3
			1								,; //X3_NIVEL
			cReservObr 					,; // '€'						,; //X3_RESERV
			''								,; //X3_CHECK
			'S'							,; //X3_TRIGGER
			'S'							,; //X3_PROPRI
			'S'							,; //X3_BROWSE
			'A'							,; //X3_VISUAL
			'R'							,; //X3_CONTEXT
			''								,; //X3_OBRIGAT
			''								,; //X3_VLDUSER
			''								,; //X3_CBOX
			''								,; //X3_CBOXSPA
			''								,; //X3_CBOXENG
			''								,; //X3_PICTVAR
			''								,; //X3_WHEN
			''								,; //X3_INIBRW
			''								,; //X3_GRPSXG
			''								,; //X3_FOLDER
			''								} ) //X3_PYME

cCampo := Padr('AAV_DESASS',Len(SX3->X3_CAMPO))
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	cTabela,;				//Arquivo
			cOrdem,;						//Ordem
			cCampo,;						//Campo
			'C'						,; //X3_TIPO
			Len(SX5->X5_DESCRI)	,; //X3_TAMANHO
			0							,; //X3_DECIMAL
			"Descr.Assunt"			,; //X3_TITULO
			"Descr.Assunt"			,; //X3_TITSPA
			"Descr.Assunt"			,; //X3_TITENG
			"Descricao do Assunto"	,; //X3_DESCRIC
			"Descricao do Assunto"	,; //X3_DESCSPA
			"Descricao do Assunto"	,; //X3_DESCENG
			'@!'							,; //X3_PICTURE
			'',; //X3_VALID
			cUsadoOpc ,; // '€€€€€€€€€€€€€€ฐ'		,; //X3_USADO
			'IIF(!INCLUI,Posicione("SX5",1,xFilial("SX5")+ "T1" + AAV->AAV_ASSUNT,"X5_DESCRI"),"")'	,; //X3_RELACAO
			''								,; //X3_F3
			1								,; //X3_NIVEL
			cReservOpc					,; // '€'						,; //X3_RESERV
			''								,; //X3_CHECK
			''								,; //X3_TRIGGER
			'S'							,; //X3_PROPRI
			'S'							,; //X3_BROWSE
			'V'							,; //X3_VISUAL
			'V'							,; //X3_CONTEXT
			''								,; //X3_OBRIGAT
			''								,; //X3_VLDUSER
			''								,; //X3_CBOX
			''								,; //X3_CBOXSPA
			''								,; //X3_CBOXENG
			''								,; //X3_PICTVAR
			''								,; //X3_WHEN
			'Posicione("SX5",1,xFilial("SX5")+ "T1" + AAV->AAV_ASSUNT,"X5DESCRI()")',; //X3_INIBRW
			''								,; //X3_GRPSXG
			''								,; //X3_FOLDER
			''								}) //X3_PYME

cCampo := Padr('AAV_GRUPO',Len(SX3->X3_CAMPO))
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	cTabela,;					//Arquivo
			cOrdem,;							//Ordem
			cCampo,;							//Campo
			'C'	,; 						//X3_TIPO
			TamSX3("U0_CODIGO")[1]	,;	//X3_TAMANHO
			0								,; //X3_DECIMAL
			"Grupo"						,; //X3_TITULO
			"Grupo"   					,; //X3_TITSPA
			"Grupo"     				,; //X3_TITENG
			"Grupo de Atendimento"		,; //X3_DESCRIC
			"Grupo de Atendimento"		,; //X3_DESCSPA
			"Grupo de Atendimento"		,; //X3_DESCENG
			PesqPict("SU0", "U0_CODIGO")	,; //X3_PICTURE
			'if(FindFunction("TK560VLD"),TK560VLD("AAV_GRUPO"),.T.)',; //X3_VALID
			cUsadoObr 				,; //X3_USADO
			''							,; //X3_RELACAO
			'TMKSU0'						,; //X3_F3
			1							,; //X3_NIVEL
			cReservObr 				,; //X3_RESERV
			''							,; //X3_CHECK
			'S'						,; //X3_TRIGGER
			'S'						,; //X3_PROPRI
			'S'						,; //X3_BROWSE
			'A'						,; //X3_VISUAL
			'R'						,; //X3_CONTEXT
			''							,; //X3_OBRIGAT
			''							,; //X3_VLDUSER
			''							,; //X3_CBOX
			''							,; //X3_CBOXSPA
			''							,; //X3_CBOXENG
			''							,; //X3_PICTVAR
			''							,; //X3_WHEN
			''							,; //X3_INIBRW
			''							,; //X3_GRPSXG
			''							,; //X3_FOLDER
			''							} ) //X3_PYME

cCampo := Padr('AAV_DESGRP',Len(SX3->X3_CAMPO))
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	cTabela,;					//Arquivo
			cOrdem,;							//Ordem
			cCampo,;							//Campo
			'C'						,; //X3_TIPO
			TamSX3("U0_NOME")[1]	,; //X3_TAMANHO
			0								,; //X3_DECIMAL
			"Descr. Grupo"			,; //X3_TITULO
			"Descr. Grupo"			,; //X3_TITSPA
			"Descr. Grupo"			,; //X3_TITENG
			"Descricao do Grupo"	,; //X3_DESCRIC
			"Descricao do Grupo"	,; //X3_DESCSPA
			"Descricao do Grupo"	,; //X3_DESCENG
			PesqPict("SU0", "U0_NOME")	,; //X3_PICTURE
			'',; //X3_VALID
			cUsadoOpc ,; // '€€€€€€€€€€€€€€ฐ'		,; //X3_USADO
			'If(!Inclui,Posicione("SU0",1,xFilial("AAV")+AAV->AAV_GRUPO,"U0_NOME"),"")'	,; //X3_RELACAO
			''								,; //X3_F3
			1								,; //X3_NIVEL
			cReservOpc					,; // '€'						,; //X3_RESERV
			''								,; //X3_CHECK
			''								,; //X3_TRIGGER
			'S'							,; //X3_PROPRI
			'S'							,; //X3_BROWSE
			'V'							,; //X3_VISUAL
			'V'							,; //X3_CONTEXT
			''								,; //X3_OBRIGAT
			''								,; //X3_VLDUSER
			''								,; //X3_CBOX
			''								,; //X3_CBOXSPA
			''								,; //X3_CBOXENG
			''								,; //X3_PICTVAR
			''								,; //X3_WHEN
			'Posicione("SU0",1,xFilial("AAV")+AAV->AAV_GRUPO,"U0_NOME")'	,; //X3_INIBRW
			''								,; //X3_GRPSXG
			''								,; //X3_FOLDER
			''								}) //X3_PYME


cCampo := Padr('AAV_OPERAD',Len(SX3->X3_CAMPO))
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	cTabela,;					//Arquivo
			cOrdem,;							//Ordem
			cCampo,;							//Campo
			'C'						,; //X3_TIPO
			TamSX3("U7_COD")[1]	,; //X3_TAMANHO
			0							,; //X3_DECIMAL
			"Cod.Operad"					,; //X3_TITULO
			"Cod.Operad"   				,; //X3_TITSPA
			"Cod.Operad"     			,; //X3_TITENG
			"Codigo do Operador"		,; //X3_DESCRIC
			"Codigo do Operador"		,; //X3_DESCSPA
			"Codigo do Operador"		,; //X3_DESCENG
			''								,; //X3_PICTURE
			'if(FindFunction("TK560VLD"),TK560VLD("AAV_OPERAD"),.T.)',; //X3_VALID
			cUsadoOpc 					,; // '€€€€€€€€€€€€€€ฐ'		,; //X3_USADO
			''								,; //X3_RELACAO
			'TMK018'							,; //X3_F3
			1								,; //X3_NIVEL
			cReservOpc 					,; // '€'						,; //X3_RESERV
			''								,; //X3_CHECK
			'S'							,; //X3_TRIGGER
			'S'							,; //X3_PROPRI
			'S'							,; //X3_BROWSE
			'A'							,; //X3_VISUAL
			'R'							,; //X3_CONTEXT
			''								,; //X3_OBRIGAT
			''								,; //X3_VLDUSER
			''								,; //X3_CBOX
			''								,; //X3_CBOXSPA
			''								,; //X3_CBOXENG
			''								,; //X3_PICTVAR
			'!Empty(M->AAV_ASSUNT) .and. TK510VldGrupo(M->AAV_GRUPO,,2)',; //X3_WHEN
			''								,; //X3_INIBRW
			''								,; //X3_GRPSXG
			''								,; //X3_FOLDER
			''								} ) //X3_PYME
			
cCampo := Padr('AAV_DESOPE',Len(SX3->X3_CAMPO))
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	cTabela,;					//Arquivo
			cOrdem,;							//Ordem
			cCampo,;							//Campo
			'C'						,; //X3_TIPO
			TamSX3("U7_NOME")[1]	,; //X3_TAMANHO
			0								,; //X3_DECIMAL
			"Descr.Operad"			,; //X3_TITULO
			"Descr.Operad"			,; //X3_TITSPA
			"Descr.Operad"			,; //X3_TITENG
			"Descricao do Operador"	,; //X3_DESCRIC
			"Descricao do Operador"	,; //X3_DESCSPA
			"Descricao do Operador"	,; //X3_DESCENG
			'@!'							,; //X3_PICTURE
			'',; //X3_VALID
			cUsadoOpc ,; // '€€€€€€€€€€€€€€ฐ'		,; //X3_USADO
			'If(!Inclui,Posicione("SU7",1,xFilial("AAV")+AAV->AAV_OPERAD,"U7_NOME"),"")'	,; //X3_RELACAO
			''								,; //X3_F3
			1								,; //X3_NIVEL
			cReservOpc					,; // '€'						,; //X3_RESERV
			''								,; //X3_CHECK
			''								,; //X3_TRIGGER
			'S'							,; //X3_PROPRI
			'S'							,; //X3_BROWSE
			'V'							,; //X3_VISUAL
			'V'							,; //X3_CONTEXT
			''								,; //X3_OBRIGAT
			''								,; //X3_VLDUSER
			''								,; //X3_CBOX
			''								,; //X3_CBOXSPA
			''								,; //X3_CBOXENG
			''								,; //X3_PICTVAR
			''								,; //X3_WHEN
			'Posicione("SU7",1,xFilial("AAV")+AAV->AAV_OPERAD,"U7_NOME")',; //X3_INIBRW
			''								,; //X3_GRPSXG
			''								,; //X3_FOLDER
			''								}) //X3_PYME


cCampo := Padr('AAV_REGRA',Len(SX3->X3_CAMPO))
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	cTabela,;					//Arquivo
			cOrdem,;							//Ordem
			cCampo,;							//Campo
			'C'						,; //X3_TIPO
			TamSX3("M4_FORMULA")[1],; //X3_TAMANHO
			0							,; //X3_DECIMAL
			"Regra"					,; //X3_TITULO
			"Regra"   				,; //X3_TITSPA
			"Regra"     			,; //X3_TITENG
			"Form. Regra de Transf."		,; //X3_DESCRIC
			"Form. Regra de Transf."		,; //X3_DESCSPA
			"Form. Regra de Transf."		,; //X3_DESCENG
			''						,; //X3_PICTURE
			'if(FindFunction("TK560VLD"),TK560VLD("AAV_REGRA"),.T.)',; //X3_VALID
			cUsadoObr ,; // '€€€€€€€€€€€€€€ฐ'		,; //X3_USADO
			''	,; //X3_RELACAO
			''							,; //X3_F3
			1							,; //X3_NIVEL
			cReservObr ,; // '€'						,; //X3_RESERV
			''							,; //X3_CHECK
			'S'						,; //X3_TRIGGER
			'S'						,; //X3_PROPRI
			'N'						,; //X3_BROWSE
			'A'						,; //X3_VISUAL
			'R'						,; //X3_CONTEXT
			''							,; //X3_OBRIGAT
			''							,; //X3_VLDUSER
			''							,; //X3_CBOX
			''							,; //X3_CBOXSPA
			''							,; //X3_CBOXENG
			''							,; //X3_PICTVAR
			''							,; //X3_WHEN
			''							,; //X3_INIBRW
			''							,; //X3_GRPSXG
			''							,; //X3_FOLDER
			''							} ) //X3_PYME

cCampo := Padr('AAV_DESREG',Len(SX3->X3_CAMPO))
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	cTabela,;					//Arquivo
			cOrdem,;							//Ordem
			cCampo,;							//Campo
			'C'						,; //X3_TIPO
			80							,; //X3_TAMANHO
			0							,; //X3_DECIMAL
			"Desc. Regra"					,; //X3_TITULO
			"Desc. Regra"   				,; //X3_TITSPA
			"Desc. Regra"     			,; //X3_TITENG
			"Descricao da Regra"		,; //X3_DESCRIC
			"Descricao da Regra"		,; //X3_DESCSPA
			"Descricao da Regra"		,; //X3_DESCENG
			''						,; //X3_PICTURE
			'',; //X3_VALID
			cUsadoOpc ,; // '€€€€€€€€€€€€€€ฐ'		,; //X3_USADO
			''	,; //X3_RELACAO
			''							,; //X3_F3
			1							,; //X3_NIVEL
			cReservOpc ,; // '€'						,; //X3_RESERV
			''							,; //X3_CHECK
			''							,; //X3_TRIGGER
			'S'						,; //X3_PROPRI
			'N'						,; //X3_BROWSE
			'A'						,; //X3_VISUAL
			'R'						,; //X3_CONTEXT
			''							,; //X3_OBRIGAT
			''							,; //X3_VLDUSER
			''							,; //X3_CBOX
			''							,; //X3_CBOXSPA
			''							,; //X3_CBOXENG
			''							,; //X3_PICTVAR
			''							,; //X3_WHEN
			''							,; //X3_INIBRW
			''							,; //X3_GRPSXG
			''							,; //X3_FOLDER
			''							} ) //X3_PYME


cCampo := Padr('AAV_PRIORI',Len(SX3->X3_CAMPO))
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	cTabela					,;	//Arquivo
			cOrdem						,;	//Ordem
			cCampo						,;	//Campo
			'C'			 				,; //X3_TIPO
			3								,; //X3_TAMANHO
			0								,; //X3_DECIMAL
			"Prioridade"				,; //X3_TITULO
			"Prioridade"   			,; //X3_TITSPA
			"Prioridade"     			,; //X3_TITENG
			"Prioridade de execucao"		,; //X3_DESCRIC
			"Prioridade de execucao"		,; //X3_DESCSPA
			"Prioridade de execucao"		,; //X3_DESCENG
			'999'								,; //X3_PICTURE
			'if(FindFunction("TK560VLD"),TK560VLD("AAV_PRIORI"),.T.)'	,; //X3_VALID
			cUsadoObr 					,; //X3_USADO
			''								,; //X3_RELACAO
			''								,; //X3_F3
			1								,; //X3_NIVEL
			cReservObr 					,; //X3_RESERV
			''								,; //X3_CHECK
			'S'							,; //X3_TRIGGER
			'S'							,; //X3_PROPRI
			'S'							,; //X3_BROWSE
			'A'							,; //X3_VISUAL
			'R'							,; //X3_CONTEXT
			''								,; //X3_OBRIGAT
			''								,; //X3_VLDUSER
			''								,; //X3_CBOX
			''								,; //X3_CBOXSPA
			''								,; //X3_CBOXENG
			''								,; //X3_PICTVAR
			''								,; //X3_WHEN
			''								,; //X3_INIBRW
			''								,; //X3_GRPSXG
			''								,; //X3_FOLDER
			''								} ) //X3_PYME

cCampo := Padr('AAV_STATUS',Len(SX3->X3_CAMPO))
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	cTabela,;					//Arquivo
			cOrdem,;							//Ordem
			cCampo,;							//Campo
			'C'						,; //X3_TIPO
			1							,; //X3_TAMANHO
			0							,; //X3_DECIMAL
			"Status"					,; //X3_TITULO
			"Status"   				,; //X3_TITSPA
			"Status"     			,; //X3_TITENG
			"Status da regra"		,; //X3_DESCRIC
			"Status da regra"		,; //X3_DESCSPA
			"Status da regra"		,; //X3_DESCENG
			''							,; //X3_PICTURE
			'Pertence("01")'		,; //X3_VALID
			cUsadoObr 				,; // '€€€€€€€€€€€€€€ฐ'		,; //X3_USADO
			'"1"'						,; //X3_RELACAO
			''							,; //X3_F3
			1							,; //X3_NIVEL
			cReservObr 				,; // '€'						,; //X3_RESERV
			''							,; //X3_CHECK
			''							,; //X3_TRIGGER
			'S'						,; //X3_PROPRI
			'S'						,; //X3_BROWSE
			'A'						,; //X3_VISUAL
			'R'						,; //X3_CONTEXT
			''							,; //X3_OBRIGAT
			''							,; //X3_VLDUSER
			'0=Inativa;1=Ativa'	,; //X3_CBOX
			'0=Inativa;1=Ativa'	,; //X3_CBOXSPA
			'0=Inativa;1=Ativa'	,; //X3_CBOXENG
			''							,; //X3_PICTVAR
			''							,; //X3_WHEN
			''							,; //X3_INIBRW
			''							,; //X3_GRPSXG
			''							,; //X3_FOLDER
			''							} ) //X3_PYME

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
				cTexto += STR0052 + aSX3[nI][nPosCpo] + STR0051//' nao atualizado e foi mantido em ['//'O tamanho do campo '
				cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + ']'+ CRLF
				cTexto += STR0053 + SX3->X3_GRPSXG + ']' + CRLF + CRLF//'   por pertencer ao grupo de campos ['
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
					cTexto += STR0055 + aSX3[nI][nPosCpo] + STR0054//' nao atualizado e foi mantido em ['//'O tamanho do campo '
					cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + ']'+ CRLF
					cTexto += STR0056 + SX3->X3_GRPSXG + ']' + CRLF + CRLF//'   por pertencer ao grupo de campos ['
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

				cMsg := STR0058 + aSX3[nI][nPosCpo] + STR0057 + SX3->( FieldName( nJ ) ) + ;//' estแ com o '//'O campo '
				STR0059 + CRLF + ;//' com o conte๚do'
				'[' + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) ) + ']' + CRLF + ;
				STR0060 + CRLF + ;//'que serแ substituido pelo NOVO conte๚do'
				'[' + RTrim( AllToChar( aSX3[nI][nJ] ) ) + ']' + CRLF + ;
				'Deseja substituir ? '

				If      lTodosSim
					nOpcA := 1
				ElseIf  lTodosNao
					nOpcA := 2
				Else
					nOpcA := Aviso( STR0061, cMsg, { STR0065, STR0063, STR0064, STR0062 }, 3,STR0116 )//'ATUALIZAวรO DE DICIONมRIOS E TABELAS'//'Nใo p/Todos'//'Nใo'//'Sim p/Todos'//'Sim'//Diferen็a de conte๚do - SX3
					lTodosSim := ( nOpcA == 3 )
					lTodosNao := ( nOpcA == 4 )

					If lTodosSim
						nOpcA := 1
						lTodosSim := MsgNoYes( STR0066 + CRLF + STR0117 )//'Foi selecionada a op็ใo de REALIZAR TODAS altera็๕es no SX3 e NรO MOSTRAR mais a tela de aviso.'//Confirma a a็ใo [Sim p/Todos] ?
					EndIf

					If lTodosNao
						nOpcA := 2
						lTodosNao := MsgNoYes( STR0067 + CRLF + STR0118 )//'Foi selecionada a op็ใo de NรO REALIZAR nenhuma altera็ใo no SX3 que esteja diferente da base e NรO MOSTRAR mais a tela de aviso.'//Confirma esta a็ใo [Nใo p/Todos]?
					EndIf

				EndIf

				If nOpcA == 1
					cTexto += STR0068 + aSX3[nI][nPosCpo] + CRLF//'Alterado o campo '
					cTexto += '   ' + PadR( SX3->( FieldName( nJ ) ), 10 ) + STR0069 + AllToChar( SX3->( FieldGet( nJ ) ) ) + ']' + CRLF//' de ['
					cTexto += '            para [' + AllToChar( aSX3[nI][nJ] )          + ']' + CRLF + CRLF

					RecLock( 'SX3', .F. )
					FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
					dbCommit()
					MsUnLock()

				EndIf

			EndIf

		Next

	EndIf

	oProcess:IncRegua2( STR0070 )//'Atualizando Campos de Tabelas (SX3)...'

Next nI

cTexto += CRLF + STR0071 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF//'Final da Atualizacao do SX3'

Return aClone( aSX3 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX7 บ Autor ณ TOTVS Protheus     บ Data ณ  10/10/2013 บฑฑ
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

aEstrut:= { "X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS",;
			"X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}

aadd(aSX7,{	"AAV_GRUPO",;		 		//Campo
			"001",;							//Sequencia
			"Posicione('SU0',1,xFilial('AAV')+M->AAV_GRUPO,'U0_NOME')",;	//Regra
			"AAV_DESGRP",;      			//Campo Dominio
			"P",;             			//Tipo
			"N",;  							//Posiciona?
			"",;								//Alias
			0,;								//Ordem do Indice
			"",;								//Chave
			"S",;								//Proprietario
			""})								//Condicao 

aadd(aSX7,{	"AAV_ASSUNT",;			 	//Campo
			"001",;							//Sequencia
			"Posicione('SX5',1,xFilial('SX5')+ 'T1' + M->AAV_ASSUNT,'X5DESCRI()')",;	//Regra
			"AAV_DESASS",;      			//Campo Dominio
			"P",;              			//Tipo
			"N",;  							//Posiciona?
			"",;								//Alias
			0,;								//Ordem do Indice
			"",;								//Chave
			"S",;								//Proprietario
			""})								//Condicao 


aadd(aSX7,{	"AAV_OPERAD",;			 	//Campo
			"001",;							//Sequencia
			"Posicione('SU7',1,xFilial('AAV')+M->AAV_OPERAD,'U7_NOME')",;	//Regra
			"AAV_DESEQU",;      			//Campo Dominio
			"P",;              			//Tipo
			"N",;  							//Posiciona?
			"",;								//Alias
			0,;								//Ordem do Indice
			"",;								//Chave
			"S",;								//Proprietario
			""})								//Condicao 
			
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
ฑฑบ Programa ณ FSAtuSIX บ Autor ณ TOTVS Protheus     บ Data ณ  26/07/2013 บฑฑ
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

Local cAlias    := ''
Local lDelInd   := .F.
Local aSIX      := {}
Local aEstrut   := {}
Local nI        := 0
Local nJ        := 0
Local lAlt      := .F.
Local cSeq      := ''
cTexto  += 'Inicio da Atualizacao do SIX' + CRLF + CRLF

aEstrut := { 'INDICE' , 'ORDEM' , 'CHAVE', 'DESCRICAO', 'DESCSPA'  ,;
             'DESCENG', 'PROPRI', 'F3'   , 'NICKNAME' , 'SHOWPESQ' }

aAdd( aSIX, {'AAV','1','AAV_FILIAL+AAV_CODIGO','Codigo','Codigo','Codigo','','','','S'} )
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
		cTexto += STR0072 + aSIX[nI][1] + '/' + aSIX[nI][2] + ' - ' + aSIX[nI][3] + CRLF//'อndice criado '
	Else
		lAlt := .F.
		RecLock( 'SIX', .F. )
	EndIf

	If !StrTran( Upper( AllTrim( CHAVE )       ), ' ', '') == ;
	    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), ' ', '' )
		aAdd( aArqUpd, aSIX[nI][1] )

		If lAlt
			lDelInd := .T.  // Se for alteracao precisa apagar o indice do banco
			cTexto += STR0073 + aSIX[nI][1] + '/' + aSIX[nI][2] + ' - ' + aSIX[nI][3] + CRLF//'อndice alterado '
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

	oProcess:IncRegua2( STR0074 )//'Atualizando ํndices...'

Next nI

cTexto += CRLF + STR0075 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF//'Final da Atualizacao do SIX'

Return aClone( aSIX )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX6 บ Autor ณ TOTVS Protheus     บ Data ณ  26/07/2013 บฑฑ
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
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0
Local nTamFil   := Len( SX6->X6_FIL )
Local nTamVar   := Len( SX6->X6_VAR )

cTexto  += 'Inicio da Atualizacao do SX6' + CRLF + CRLF

aEstrut :=	{	"X6_FIL",;
				"X6_VAR",;
				"X6_TIPO",;
				"X6_DESCRIC",;
				"X6_DSCSPA",;
				"X6_DSCENG",;
				"X6_DESC1",;
				"X6_DSCENG1",;
				"X6_DSCSPA1",;
				"X6_CONTEUD",;
				"X6_CONTSPA",;
				"X6_CONTENG",;
				"X6_PROPRI",;
				"X6_PYME"}

/*
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMV_TKNOTWF                                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Aadd(aSX6,{	"  ",;
			"MV_TKTABRG",;
			"C",;
			"Tabelas utilizadas para avaliacao de regras",;
			"Tabelas utilizadas para avaliacao de regras",;
			"Tabelas utilizadas para avaliacao de regras",;
			"separadas por ponto-e-virgula",;
			"separadas por ponto-e-virgula",;
			"separadas por ponto-e-virgula",;
			'ADE;ADF;',;
			'ADE;ADF;',;
			'ADE;ADF;',;
			"S",;
			"S"})
			*/

cTexto += CRLF + STR0076 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF//'Final da Atualizacao do SX6'

Return aClone( aSX6 )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuHlp บ Autor ณ TOTVS Protheus     บ Data ณ  26/07/2013 บฑฑ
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

cTexto  += "Inicio da Atualizacao" + " " + "Helps de Campos" + CRLF + CRLF

oProcess:IncRegua2( "Atualizando Helps de Campos ..." )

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

oDlg:cToolTip := STR0124	//Tela para M๚ltiplas Sele็๕es de Empresas/Filiais

oDlg:cTitle := STR0105//'Selecione a(s) Empresa(s) para Atualiza็ใo'

@ 10, 10 Listbox  oLbx Var  cVar Fields Header ' ', ' ', 'Empresa' Size 178, 095 Of oDlg Pixel
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt 'Todos'   Message STR0106 Size 40, 007 Pixel Of oDlg;//'Marca / Desmarca Todos'
on Click MarcaTodos( lChk, @aVetor, oLbx )

@ 123, 10 Button oButInv Prompt '&Inverter'  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message STR0125 Of oDlg	//Inverter Sele็ใo

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt 'Empresa' Size  40, 08 Of oDlg Pixel
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture '@!'  Valid (  cMascEmp := StrTran( cMascEmp, ' ', '?' ), cMascFil := StrTran( cMascFil, ' ', '?' ), oMascEmp:Refresh(), .T. ) ;
Message STR0107  Of oDlg//'Mแscara Empresa ( ?? )'
@ 123, 50 Button oButMarc Prompt '&Marcar'    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message STR0108    Of oDlg//'Marcar usando mแscara ( ?? )'
@ 123, 80 Button oButDMar Prompt '&Desmarcar' Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message STR0126 Of oDlg	//Desmarcar usando mแscara ( ?? )

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop 'Confirma a Sele็ใo'  Enable Of oDlg
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop STR0109 Enable Of oDlg//'Abandona a Sele็ใo'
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
ฑฑบ Programa ณ MyOpenSM0บ Autor ณ TOTVS Protheus     บ Data ณ  26/07/2013 บฑฑ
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
	MsgStop( STR0110 + ;//'Nใo foi possํvel a abertura da tabela '
	IIf( lShared, STR0113, STR0112 ), STR0111 )//'ATENวรO'//'de empresas (SM0) de forma exclusiva.'//'de empresas (SM0).'
EndIf

Return lOpen


/////////////////////////////////////////////////////////////////////////////
