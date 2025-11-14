#INCLUDE "updtmk69.ch"
#INCLUDE 'PROTHEUS.CH'
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ UPDTMK69 ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  24/05/2013 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de update dos dicion·rios para compatibilizaÁ„o     ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ UPDTMK69   - Gerado por EXPORDIC / Upd. V.4.5.2 EFS        ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
User Function UPDTMK69()

Local   aSay     := {}
Local   aButton  := {}
Local   aMarcadas:= {}
Local   cTitulo  := STR0001 //'ATUALIZA«√O DE DICION¡RIOS E TABELAS'
Local   cDesc1   := STR0002 //'Esta rotina tem como funÁ„o fazer  a atualizaÁ„o  dos dicion·rios do Sistema ( SX?/SIX )'
Local   cDesc2   := STR0003 //'Este processo deve ser executado em modo EXCLUSIVO, ou seja n„o podem haver outros'
Local   cDesc3   := STR0004 //'usu·rios  ou  jobs utilizando  o sistema.  … extremamente recomendavÈl  que  se  faÁa um'
Local   cDesc4   := STR0005 //'BACKUP  dos DICION¡RIOS  e da  BASE DE DADOS antes desta atualizaÁ„o, para que caso '
Local   cDesc5   := STR0006 //'ocorra eventuais falhas, esse backup seja ser restaurado.'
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
		If  MsgNoYes( STR0007, cTitulo ) //'Confirma a atualizaÁ„o dos dicion·rios ?'
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, STR0008, STR0009, .F. ) //'Atualizando'###'Aguarde, atualizando ...'
			oProcess:Activate()

			If lOk
				Final( STR0010 ) //'AtualizaÁ„o ConcluÌda.'
			Else
				Final( STR0011 ) //'AtualizaÁ„o n„o Realizada.'
			EndIf

		Else
			MsgStop( STR0011, 'UPDTMK69' ) //'AtualizaÁ„o n„o Realizada.'

		EndIf

	Else
		MsgStop( STR0011, 'UPDTMK69' ) //'AtualizaÁ„o n„o Realizada.'

	EndIf

EndIf

Return NIL


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ FSTProc  ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  24/05/2013 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravaÁ„o dos arquivos           ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSTProc    - Gerado por EXPORDIC / Upd. V.4.5.2 EFS        ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FSTProc( lEnd, aMarcadas )
Local   aInfo     := {}
Local   aRecnoSM0 := {}
Local   cAux      := ''
Local   cFile     := ''
Local   cFileLog  := ''
Local   cMask     := STR0012 //'Arquivos Texto (*.TXT)|*.txt|'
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
				MsgStop( STR0013 + aRecnoSM0[nI][2] + STR0014 ) //'AtualizaÁ„o da empresa '###' n„o efetuada.'
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			cTexto += Replicate( '-', 128 ) + CRLF
			cTexto += STR0015 + SM0->M0_CODIGO + '/' + SM0->M0_NOME + CRLF + CRLF //'Empresa : '

			oProcess:SetRegua1( 8 )

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Atualiza o dicion·rio SX2         ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			oProcess:IncRegua1( STR0016 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //'Dicion·rio de arquivos - '
			FSAtuSX2( @cTexto )

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Atualiza o dicion·rio SX3         ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			FSAtuSX3( @cTexto )

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Atualiza o dicion·rio SIX         ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			oProcess:IncRegua1( STR0017 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //'Dicion·rio de Ìndices - '
			FSAtuSIX( @cTexto )

			oProcess:IncRegua1( STR0018 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //'Dicion·rio de dados - '
			oProcess:IncRegua2( STR0019) //'Atualizando campos/Ìndices'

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
					MsgStop( STR0020 + aArqUpd[nX] + STR0021, STR0022 ) //'Ocorreu um erro desconhecido durante a atualizaÁ„o da tabela : '###'. Verifique a integridade do dicion·rio e da tabela.'###'ATEN«√O'
					cTexto += STR0023 + aArqUpd[nX] + CRLF //'Ocorreu um erro desconhecido durante a atualizaÁ„o da estrutura da tabela : '
				EndIf

				If cTopBuild >= '20090811' .AND. TcInternal( 89 ) == 'CLOB_SUPPORTED'
					TcInternal( 25, 'OFF' )
				EndIf

			Next nX

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Atualiza o dicion·rio SX6         ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			oProcess:IncRegua1( STR0024 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //'Dicion·rio de par‚metros - '
			FSAtuSX6( @cTexto )

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Atualiza o dicion·rio SX7         ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			oProcess:IncRegua1( STR0025 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //'Dicion·rio de gatilhos - '
			FSAtuSX7( @cTexto )

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Atualiza o dicion·rio SXA         ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			oProcess:IncRegua1( STR0026 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //'Dicion·rio de pastas - '
			FSAtuSXA( @cTexto )

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Atualiza o dicion·rio SXB         ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			oProcess:IncRegua1( STR0027 + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //'Dicion·rio de consultas padr„o - '
			FSAtuSXB( @cTexto )

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Atualiza o dicion·rio SX5         ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			oProcess:IncRegua1( STR0028  + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //'Dicion·rio de tabelas sistema - '
			FSAtuSX5( @cTexto )

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Atualiza o dicion·rio SX9         ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			oProcess:IncRegua1( STR0029  + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //'Dicion·rio de relacionamentos - '
			FSAtuSX9( @cTexto )

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Atualiza o dicion·rio SX1         ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			oProcess:IncRegua1( STR0030  + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //'Dicion·rio de perguntas - '
			FSAtuSX1( @cTexto )

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Atualiza os helps                 ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			oProcess:IncRegua1( STR0031  + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //'Helps de Campo - '
			FSAtuHlp( @cTexto )
			FSAtuHlpX1( @cTexto )

			RpcClearEnv()

		Next nI

		If MyOpenSm0(.T.)

			cAux += Replicate( '-', 128 ) + CRLF
			cAux += Replicate( ' ', 128 ) + CRLF
			cAux += STR0032 + CRLF //'LOG DA ATUALIZACAO DOS DICION¡RIOS'
			cAux += Replicate( ' ', 128 ) + CRLF
			cAux += Replicate( '-', 128 ) + CRLF
			cAux += CRLF
			cAux += STR0033        + CRLF //' Dados Ambiente'
			cAux += ' --------------------'  + CRLF
			cAux += STR0034 + cEmpAnt + '/' + cFilAnt  + CRLF //' Empresa / Filial...: '
			cAux += STR0035 + Capital( AllTrim( GetAdvFVal( 'SM0', 'M0_NOMECOM', cEmpAnt + cFilAnt, 1, '' ) ) ) + CRLF //' Nome Empresa.......: '
			cAux += STR0036 + Capital( AllTrim( GetAdvFVal( 'SM0', 'M0_FILIAL' , cEmpAnt + cFilAnt, 1, '' ) ) ) + CRLF //' Nome Filial........: '
			cAux += STR0037 + DtoC( dDataBase )  + CRLF //' DataBase...........: '
			cAux += STR0038 + DtoC( Date() ) + ' / ' + Time()  + CRLF //' Data / Hora Inicio.: '
			cAux += STR0039 + GetEnvServer()  + CRLF //' Environment........: '
			cAux += STR0040 + GetSrvProfString( STR0041, '' )  + CRLF //' StartPath..........: '###'StartPath'
			cAux += STR0042 + GetSrvProfString( STR0043, '' )  + CRLF //' RootPath...........: '###'RootPath'
			cAux += STR0044 + GetVersao(.T.)  + CRLF //' Versao.............: '
			cAux += STR0045 + __cUserId + ' ' +  cUserName + CRLF //' Usuario TOTVS    ..: '
			cAux += STR0046 + GetComputerName()  + CRLF //' Computer Name......: '

			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				cAux += ' '  + CRLF
				cAux += STR0047 + CRLF //' Dados Thread'
				cAux += ' --------------------'  + CRLF
				cAux += STR0048 + aInfo[nPos][1] + CRLF //' Usuario da Rede....: '
				cAux += STR0049 + aInfo[nPos][2] + CRLF //' Estacao............: '
				cAux += STR0050 + aInfo[nPos][5] + CRLF //' Programa Inicial...: '
				cAux += STR0039 + aInfo[nPos][6] + CRLF //' Environment........: '
				cAux += STR0051 + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), '' ), Chr( 10 ), '' ) )  + CRLF //' Conexao............: '
			EndIf
			cAux += Replicate( '-', 128 ) + CRLF
			cAux += CRLF

			cTexto := cAux + cTexto + CRLF

			cTexto += Replicate( '-', 128 ) + CRLF
			cTexto += STR0052 + DtoC( Date() ) + ' / ' + Time()  + CRLF //' Data / Hora Final.: '
			cTexto += Replicate( '-', 128 ) + CRLF

			cFileLog := MemoWrite( CriaTrab( , .F. ) + '.log', cTexto )

			Define Font oFont Name 'Mono AS' Size 5, 12

			Define MsDialog oDlg Title STR0053 From 3, 0 to 340, 417 Pixel //'Atualizacao concluida.'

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
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ FSAtuSX2 ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  24/05/2013 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravacao do SX2 - Arquivos      ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSAtuSX2   - Gerado por EXPORDIC / Upd. V.4.5.2 EFS        ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FSAtuSX2( cTexto )
Local aEstrut   := {}
Local aSX2      := {}
Local cAlias    := ''
Local cEmpr     := ''
Local cPath     := ''
Local nI        := 0
Local nJ        := 0

cTexto  += STR0054 + CRLF + CRLF //'Inicio da Atualizacao do SX2'

aEstrut := { 'X2_CHAVE', 'X2_PATH', 'X2_ARQUIVO', 'X2_NOME', 'X2_NOMESPA', 'X2_NOMEENG', 'X2_DELET', ;
             'X2_MODO' , 'X2_TTS' , 'X2_ROTINA' , 'X2_PYME', 'X2_UNICO'  , 'X2_MODULO' }

dbSelectArea( 'SX2' )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela ACH
//
aAdd( aSX2, { ;
	'ACH'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'ACH'+cEmpr															, ; //X2_ARQUIVO
	'Suspects'																, ; //X2_NOME
	'Suspects'																, ; //X2_NOMESPA
	'Suspects'																, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'ACH_FILIAL+ACH_CODIGO'												, ; //X2_UNICO
	13																		} ) //X2_MODULO

//
// Tabela SA1
//
aAdd( aSX2, { ;
	'SA1'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'SA1'+cEmpr															, ; //X2_ARQUIVO
	'Clientes'																, ; //X2_NOME
	'Clientes'																, ; //X2_NOMESPA
	'Customers'															, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'A1_FILIAL+A1_COD+A1_LOJA'											, ; //X2_UNICO
	5																		} ) //X2_MODULO

//
// Tabela SUS
//
aAdd( aSX2, { ;
	'SUS'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'SUS'+cEmpr															, ; //X2_ARQUIVO
	'Prospects'															, ; //X2_NOME
	'Prospects'															, ; //X2_NOMESPA
	'Prospects'															, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'US_FILIAL+US_COD+US_LOJA'											, ; //X2_UNICO
	13																		} ) //X2_MODULO

//
// Atualizando dicion·rio
//
oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( 'SX2' )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	oProcess:IncRegua2( STR0055) //'Atualizando Arquivos (SX2)...'

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + '/'
			cTexto += STR0056 + aSX2[nI][1] + CRLF //'Foi incluÌda a tabela '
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
				cTexto += STR0057 + aSX2[nI][1] + CRLF //'Foi alterada chave unica da tabela '
			Else
				cTexto += STR0058 + aSX2[nI][1] + CRLF //'Foi criada   chave unica da tabela '
			EndIf
		EndIf

	EndIf

Next nI

cTexto += CRLF + STR0059 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da Atualizacao do SX2'

Return aClone( aSX2 )


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ FSAtuSX3 ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  24/05/2013 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravacao do SX3 - Campos        ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSAtuSX3   - Gerado por EXPORDIC / Upd. V.4.5.2 EFS        ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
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

cTexto  += STR0060 + CRLF + CRLF //'Inicio da Atualizacao do SX3'

aEstrut := { 'X3_ARQUIVO', 'X3_ORDEM'  , 'X3_CAMPO'  , 'X3_TIPO'   , 'X3_TAMANHO', 'X3_DECIMAL', ;
             'X3_TITULO' , 'X3_TITSPA' , 'X3_TITENG' , 'X3_DESCRIC', 'X3_DESCSPA', 'X3_DESCENG', ;
             'X3_PICTURE', 'X3_VALID'  , 'X3_USADO'  , 'X3_RELACAO', 'X3_F3'     , 'X3_NIVEL'  , ;
             'X3_RESERV' , 'X3_CHECK'  , 'X3_TRIGGER', 'X3_PROPRI' , 'X3_BROWSE' , 'X3_VISUAL' , ;
             'X3_CONTEXT', 'X3_OBRIGAT', 'X3_VLDUSER', 'X3_CBOX'   , 'X3_CBOXSPA', 'X3_CBOXENG', ;
             'X3_PICTVAR', 'X3_WHEN'   , 'X3_INIBRW' , 'X3_GRPSXG' , 'X3_FOLDER' , 'X3_PYME'   }

//
// Tabela ACH
//
aAdd( aSX3, { ;
	'ACH'																	, ; //X3_ARQUIVO
	'39'																	, ; //X3_ORDEM
	'ACH_ORIGEM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0061																, ; //X3_TITULO //'Origem'
	STR0061																, ; //X3_TITSPA //'Origem'
	STR0061																, ; //X3_TITENG //'Origem'
	STR0062																, ; //X3_DESCRIC //'Origem do Suspect'
	STR0062																, ; //X3_DESCSPA //'Origem do Suspect'
	STR0062																, ; //X3_DESCENG //'Origem do Suspect'
	'@!'																		, ; //X3_PICTURE
	'vazio() .OR. Pertence("123456789AB")'																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0063, ; //X3_CBOX //'1=Mailing;2=Campanha;3=Web;4=Indicacao;5=Evento;6=Anuncio;7=Parceiro;8=Relacoes publicas;9=Seminario;A=Boca-a-boca;B=Outros'
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'ACH'																	, ; //X3_ARQUIVO
	'40'																	, ; //X3_ORDEM
	'ACH_ENTORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0064																, ; //X3_TITULO //'Ent. Origem'
	STR0064																, ; //X3_TITSPA //'Ent. Origem'
	STR0064																, ; //X3_TITENG //'Ent. Origem'
	STR0065																, ; //X3_DESCRIC //'Entidade de Origem'
	STR0065																, ; //X3_DESCSPA //'Entidade de Origem'
	STR0065																, ; //X3_DESCENG //'Entidade de Origem'
	''																		, ; //X3_PICTURE
	'If(FindFunction("TK341VldCd"),TK341VldCd() ,.T.)'				, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'F3ORIG'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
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
	'If(FindFunction("Tk341VldEnt"),Tk341VldEnt(),.T.)'						, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela SA1
//
aAdd( aSX3, { ;
	'SA1'																	, ; //X3_ARQUIVO
	'M7'																	, ; //X3_ORDEM
	'A1_ORIGCT'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0066															, ; //X3_TITULO //'Orig. Conta'
	STR0066															, ; //X3_TITSPA //'Orig. Conta'
	STR0066															, ; //X3_TITENG //'Orig. Conta'
	STR0067														, ; //X3_DESCRIC //'Origem do Cliente'
	STR0067														, ; //X3_DESCSPA //'Origem do Cliente'
	STR0067														, ; //X3_DESCENG //'Origem do Cliente'
	'@!'																		, ; //X3_PICTURE
	'vazio() .OR. Pertence("123456789AB")'																		, ; //X3_VALID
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
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0063, ; //X3_CBOX //'1=Mailing;2=Campanha;3=Web;4=Indicacao;5=Evento;6=Anuncio;7=Parceiro;8=Relacoes publicas;9=Seminario;A=Boca-a-boca;B=Outros'
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SA1'																	, ; //X3_ARQUIVO
	'M9'																	, ; //X3_ORDEM
	'A1_ENTORI'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0064															, ; //X3_TITULO //'Ent. Origem'
	STR0064															, ; //X3_TITSPA //'Ent. Origem'
	STR0064															, ; //X3_TITENG //'Ent. Origem'
	STR0065													, ; //X3_DESCRIC //'Entidade de Origem'
	STR0065													, ; //X3_DESCSPA //'Entidade de Origem'
	STR0065													, ; //X3_DESCENG //'Entidade de Origem'
	''																		, ; //X3_PICTURE
	'If(FindFunction("A030VldCd"),A030VldCd() ,.T.)'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'F3ORIG'																, ; //X3_F3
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
	'If(FindFunction("A030VldEnt"),A030VldEnt() ,.T.)'						, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela SUS
//

aAdd( aSX3, { ;
	'SUS'																	, ; //X3_ARQUIVO
	'40'																	, ; //X3_ORDEM
	'US_ORIGEM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0061																, ; //X3_TITULO //'Origem'
	STR0061																, ; //X3_TITSPA //'Origem'
	STR0061																, ; //X3_TITENG //'Origem'
	STR0140														, ; //X3_DESCRIC //'Origem desse Prospect'
	STR0140														, ; //X3_DESCSPA //'Origem desse Prospect'
	STR0140														, ; //X3_DESCENG //'Origem desse Prospect'
	'@!'																		, ; //X3_PICTURE
	'vazio() .OR. Pertence("123456789AB")'																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'U'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0063, ; //X3_CBOX //'1=Mailing;2=Campanha;3=Web;4=Indicacao;5=Evento;6=Anuncio;7=Parceiro;8=Relacoes publicas;9=Seminario;A=Boca-a-boca;B=Outros'
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	'S'																		} ) //X3_PYME
	
aAdd( aSX3, { ;
	'SUS'																	, ; //X3_ARQUIVO
	'71'																	, ; //X3_ORDEM
	'US_ENTORI'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0064															, ; //X3_TITULO //'Ent. Origem'
	STR0064															, ; //X3_TITSPA //'Ent. Origem'
	STR0064															, ; //X3_TITENG //'Ent. Origem'
	STR0065													, ; //X3_DESCRIC //'Entidade de Origem'
	STR0065													, ; //X3_DESCSPA //'Entidade de Origem'
	STR0065													, ; //X3_DESCENG //'Entidade de Origem'
	''																		, ; //X3_PICTURE
	'If(FindFunction("TK260VldCd"),TK260VldCd() ,.T.)'						, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'F3ORIG'																, ; //X3_F3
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
	'If(FindFunction("Tk260VldEnt"),Tk260VldEnt() ,.T.)'					, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//
// Tabela SA2
//
aAdd( aSX3, { ;
	'SA2'																	, ; //X3_ARQUIVO
	'J5'																	, ; //X3_ORDEM
	'A2_FORNEMA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0162															, ; //X3_TITULO//'Forn.Mailing'
	STR0162															, ; //X3_TITSPA//'Forn.Mailing'
	STR0162															, ; //X3_TITENG//'Forn.Mailing'
	STR0163													, ; //X3_DESCRIC//'Fornecedor de Mailing'
	STR0163													, ; //X3_DESCSPA//'Fornecedor de Mailing'
	STR0163													, ; //X3_DESCENG//'Fornecedor de Mailing'
	''																		, ; //X3_PICTURE
	'Pertence("12")'																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																		, ; //X3_RELACAO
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
	STR0164															, ; //X3_CBOX//'1=Sim;2=Nao'
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Atualizando dicion·rio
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
				cTexto += STR0069 + aSX3[nI][nPosCpo] + STR0070 //'O tamanho do campo '###' nao atualizado e foi mantido em ['
				cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + ']'+ CRLF
				cTexto += STR0071 + SX3->X3_GRPSXG + ']' + CRLF + CRLF //'   por pertencer ao grupo de campos ['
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

		cTexto += STR0072 + aSX3[nI][nPosCpo] + CRLF //'Criado o campo '

	Else

		//
		// Verifica se o campo faz parte de um grupo e ajsuta tamanho
		//
		If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG]
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( SX3->X3_GRPSXG ) )
				If aSX3[nI][nPosTam] <> SXG->XG_SIZE
					aSX3[nI][nPosTam] := SXG->XG_SIZE
					cTexto += STR0069 + aSX3[nI][nPosCpo] + STR0070 //'O tamanho do campo '###' nao atualizado e foi mantido em ['
					cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + ']'+ CRLF
					cTexto += STR0071 + SX3->X3_GRPSXG + ']' + CRLF + CRLF //'   por pertencer ao grupo de campos ['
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

				cMsg := STR0073 + aSX3[nI][nPosCpo] + STR0074 + SX3->( FieldName( nJ ) ) + ; //'O campo '###' est· com o '
				STR0075 + CRLF + ; //' com o conte˙do'
				'[' + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) ) + ']' + CRLF + ;
				STR0076 + CRLF + ; //'que ser· substituido pelo NOVO conte˙do'
				'[' + RTrim( AllToChar( aSX3[nI][nJ] ) ) + ']' + CRLF + ;
				STR0077 //'Deseja substituir ? '

				If      lTodosSim
					nOpcA := 1
				ElseIf  lTodosNao
					nOpcA := 2
				Else
					nOpcA := Aviso( STR0001, cMsg, { STR0078, STR0079, STR0080, STR0081 }, 3,STR0082 ) //'ATUALIZA«√O DE DICION¡RIOS E TABELAS'###'Sim'###'N„o'###'Sim p/Todos'###'N„o p/Todos'###'DiferenÁa de conte˙do - SX3'
					lTodosSim := ( nOpcA == 3 )
					lTodosNao := ( nOpcA == 4 )

					If lTodosSim
						nOpcA := 1
						lTodosSim := MsgNoYes( STR0083 + CRLF + STR0084 ) //'Foi selecionada a opÁ„o de REALIZAR TODAS alteraÁıes no SX3 e N√O MOSTRAR mais a tela de aviso.'###'Confirma a aÁ„o [Sim p/Todos] ?'
					EndIf

					If lTodosNao
						nOpcA := 2
						lTodosNao := MsgNoYes( STR0085 + CRLF + STR0086 ) //'Foi selecionada a opÁ„o de N√O REALIZAR nenhuma alteraÁ„o no SX3 que esteja diferente da base e N√O MOSTRAR mais a tela de aviso.'###'Confirma esta aÁ„o [N„o p/Todos]?'
					EndIf

				EndIf

				If nOpcA == 1
					cTexto += STR0087 + aSX3[nI][nPosCpo] + CRLF //'Alterado o campo '
					cTexto += '   ' + PadR( SX3->( FieldName( nJ ) ), 10 ) + STR0088 + AllToChar( SX3->( FieldGet( nJ ) ) ) + ']' + CRLF //' de ['
					cTexto += STR0089 + AllToChar( aSX3[nI][nJ] )          + ']' + CRLF + CRLF //'            para ['

					RecLock( 'SX3', .F. )
					FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
					dbCommit()
					MsUnLock()

				EndIf

			EndIf

		Next

	EndIf

	oProcess:IncRegua2( STR0090 ) //'Atualizando Campos de Tabelas (SX3)...'

Next nI

cTexto += CRLF + STR0091 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da Atualizacao do SX3'

Return aClone( aSX3 )


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ FSAtuSIX ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  24/05/2013 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravacao do SIX - Indices       ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSAtuSIX   - Gerado por EXPORDIC / Upd. V.4.5.2 EFS        ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FSAtuSIX( cTexto )
Local aEstrut   := {}
Local aSIX      := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0

cTexto  += STR0092 + CRLF + CRLF //'Inicio da Atualizacao do SIX'

aEstrut := { 'INDICE' , 'ORDEM' , 'CHAVE', 'DESCRICAO', 'DESCSPA'  , ;
             'DESCENG', 'PROPRI', 'F3'   , 'NICKNAME' , 'SHOWPESQ' }

//
// Atualizando dicion·rio
//
oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( 'SIX' )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		RecLock( 'SIX', .T. )
		lDelInd := .F.
		cTexto += STR0093 + aSIX[nI][1] + '/' + aSIX[nI][2] + ' - ' + aSIX[nI][3] + CRLF //'Õndice criado '
	Else
		lAlt := .F.
		RecLock( 'SIX', .F. )
	EndIf

	If !StrTran( Upper( AllTrim( CHAVE )       ), ' ', '') == ;
	    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), ' ', '' )
		aAdd( aArqUpd, aSIX[nI][1] )

		If lAlt
			lDelInd := .T.  // Se for alteracao precisa apagar o indice do banco
			cTexto += STR0094 + aSIX[nI][1] + '/' + aSIX[nI][2] + ' - ' + aSIX[nI][3] + CRLF //'Õndice alterado '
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

	oProcess:IncRegua2( STR0095 ) //'Atualizando Ìndices...'

Next nI

cTexto += CRLF + STR0096 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da Atualizacao do SIX'

Return aClone( aSIX )


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ FSAtuSX6 ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  24/05/2013 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravacao do SX6 - Par‚metros    ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSAtuSX6   - Gerado por EXPORDIC / Upd. V.4.5.2 EFS        ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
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

cTexto  += STR0097 + CRLF + CRLF //'Inicio da Atualizacao do SX6'

aEstrut := { 'X6_FIL'    , 'X6_VAR'  , 'X6_TIPO'   , 'X6_DESCRIC', 'X6_DSCSPA' , 'X6_DSCENG' , 'X6_DESC1'  , 'X6_DSCSPA1',;
             'X6_DSCENG1', 'X6_DESC2', 'X6_DSCSPA2', 'X6_DSCENG2', 'X6_CONTEUD', 'X6_CONTSPA', 'X6_CONTENG', 'X6_PROPRI' , 'X6_PYME' }

cTexto += CRLF + STR0098 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da Atualizacao do SX6'

Return aClone( aSX6 )

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ FSAtuSX7 ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  24/05/2013 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravacao do SX7 - Gatilhos      ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSAtuSX7   - Gerado por EXPORDIC / Upd. V.4.5.2 EFS        ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FSAtuSX7( cTexto )
Local aEstrut   := {}
Local aSX7      := {}
Local cAlias    := ''
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )

cTexto  += STR0099 + CRLF + CRLF //'Inicio da Atualizacao do SX7'

aEstrut := { 'X7_CAMPO', 'X7_SEQUENC', 'X7_REGRA', 'X7_CDOMIN', 'X7_TIPO', 'X7_SEEK', ;
             'X7_ALIAS', 'X7_ORDEM'  , 'X7_CHAVE', 'X7_PROPRI', 'X7_CONDIC' }

//
// Campo ACH_ORIGEM
//
aAdd( aSX7, { ;
	'ACH_ORIGEM'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'" "'																	, ; //X7_REGRA
	'ACH_ENTORI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo 
//
aAdd( aSX7, { ;
	'US_ORIGEM'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'" "'																	, ; //X7_REGRA
	'US_ENTORI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo A1_ORIGCT
//
aAdd( aSX7, { ;
	'A1_ORIGCT'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'" "'																	, ; //X7_REGRA
	'A1_ENTORI'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Atualizando dicion·rio
//
oProcess:SetRegua2( Len( aSX7 ) )

dbSelectArea( 'SX7' )
dbSetOrder( 1 )

For nI := 1 To Len( aSX7 )

	If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ) )

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + '/'
			cTexto += STR0141 + aSX7[nI][1] + '/' + aSX7[nI][2] + CRLF //'Foi incluÌdo o gatilho '
		EndIf

		RecLock( 'SX7', .T. )
	Else

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + '/'
			cTexto += STR0142 + aSX7[nI][1] + '/' + aSX7[nI][2] + CRLF //'Foi alterado o gatilho '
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

	oProcess:IncRegua2( STR0143) //'Atualizando Arquivos (SX7)...'

Next nI

cTexto += CRLF + STR0100 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da Atualizacao do SX7'

Return aClone( aSX7 )


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ FSAtuSXA ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  24/05/2013 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravacao do SXA - Pastas        ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSAtuSXA   - Gerado por EXPORDIC / Upd. V.4.5.2 EFS        ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FSAtuSXA( cTexto )
Local aEstrut   := {}
Local aSXA      := {}
Local cAlias    := ''
Local nI        := 0
Local nJ        := 0

cTexto  += STR0167 + CRLF + CRLF //'Inicio da Atualizacao do SXA'

aEstrut := { 'XA_ALIAS', 'XA_ORDEM', 'XA_DESCRIC', 'XA_DESCSPA', 'XA_DESCENG', 'XA_PROPRI' }

//
// Tabela SA2
//
aAdd( aSXA, { ;
	'SA2'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	'Cadastrais'															, ; //XA_DESCRIC
	'De registro'															, ; //XA_DESCSPA
	'Records'																, ; //XA_DESCENG
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SA2'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	'CONTATO'																, ; //XA_DESCRIC
	'CONTATO'																, ; //XA_DESCSPA
	'CONTACT'																, ; //XA_DESCENG
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SA2'																	, ; //XA_ALIAS
	'2'																		, ; //XA_ORDEM
	'Adm/Fin.'																, ; //XA_DESCRIC
	'Adm./Fin.'																, ; //XA_DESCSPA
	'Adm./Fin.'																, ; //XA_DESCENG
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SA2'																	, ; //XA_ALIAS
	'3'																		, ; //XA_ORDEM
	'Fiscais'																, ; //XA_DESCRIC
	'Fiscales'																, ; //XA_DESCSPA
	'Fiscal'																, ; //XA_DESCENG
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SA2'																	, ; //XA_ALIAS
	'4'																		, ; //XA_ORDEM
	'Compras'																, ; //XA_DESCRIC
	'Compras'																, ; //XA_DESCSPA
	'Purchases'																, ; //XA_DESCENG
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SA2'																	, ; //XA_ALIAS
	'5'																		, ; //XA_ORDEM
	'Direitos autorais'														, ; //XA_DESCRIC
	'Derechos de autor'														, ; //XA_DESCSPA
	'Copyright'																, ; //XA_DESCENG
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SA2'																	, ; //XA_ALIAS
	'6'																		, ; //XA_ORDEM
	'TMS'																	, ; //XA_DESCRIC
	'TMS'																	, ; //XA_DESCSPA
	'TMS'																	, ; //XA_DESCENG
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'SA2'																	, ; //XA_ALIAS
	'7'																		, ; //XA_ORDEM
	'Residente Exterior'													, ; //XA_DESCRIC
	'Residente Exterior'													, ; //XA_DESCSPA
	'Lives Abroad'															, ; //XA_DESCENG
	'S'																		} ) //XA_PROPRI

//
// Atualizando dicion·rio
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

		cTexto += STR0165 + aSXA[nI][1] + '/' + aSXA[nI][2]  + CRLF//'Foi incluÌda a pasta '

		oProcess:IncRegua2( STR0166)//'Atualizando Arquivos (SXA)...'

	EndIf

Next nI

cTexto += CRLF + STR0168 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da Atualizacao do SXA'

Return aClone( aSXA )


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ FSAtuSXB ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  24/05/2013 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravacao do SXB - Consultas Pad ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSAtuSXB   - Gerado por EXPORDIC / Upd. V.4.5.2 EFS        ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FSAtuSXB( cTexto )
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ''
Local cMsg      := ''
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0

cTexto  += STR0103 + CRLF + CRLF //'Inicio da Atualizacao do SXB'

aEstrut := { 'XB_ALIAS',  'XB_TIPO'   , 'XB_SEQ'    , 'XB_COLUNA' , ;
             'XB_DESCRI', 'XB_DESCSPA', 'XB_DESCENG', 'XB_CONTEM' }   
             
             
aAdd( aSXB, { ;
'F3ORIG'                                                                                                                                                                                                                                                         , ; //XB_ALIAS
'1'                                                                                                                                                                                                                                                                                      , ; //XB_TIPO
'01'                                                                                                                                                                                                                                                                   , ; //XB_SEQ
'RE'                                                                                                                                                                                                                                                                   , ; //XB_COLUNA
'Origem da Entidade  '                                                                                                                                                                                              , ; //XB_DESCRI
'Origem da Entidade  '                                                                                                                                                                                             , ; //XB_DESCSPA
'Origem da Entidade  '                                                                                                                                                                                              , ; //XB_DESCENG
'SA2'} ) //XB_CONTEM

aAdd( aSXB, { ;
'F3ORIG'                                                                                                                                                                                                                                                         , ; //XB_ALIAS
'2'                                                                                                                                                                                                                                                                                      , ; //XB_TIPO
'01'                                                                                                                                                                                                                                                                   , ; //XB_SEQ
'01'                                                                                                                                                                                                                                                                   , ; //XB_COLUNA
''                                                                                                                                                                                                                                                                                        , ; //XB_DESCRI
''                                                                                                                                                                                                                                                                                        , ; //XB_DESCSPA
''                                                                                                                                                                                                                                                                                        , ; //XB_DESCENG
'TkxFunOrig()'} ) //XB_CONTEM 

aAdd( aSXB, { ;
'F3ORIG'                                                                                                                                                                                                                                                         , ; //XB_ALIAS
'5'                                                                                                                                                                                                                                                                                      , ; //XB_TIPO
'01'                                                                                                                                                                                                                                                                   , ; //XB_SEQ
''                                                                                                                                                                                                                                                                   , ; //XB_COLUNA
''                                                                                                                                                                                                                                                                                        , ; //XB_DESCRI
''                                                                                                                                                                                                                                                                                        , ; //XB_DESCSPA
''                                                                                                                                                                                                                                                                                        , ; //XB_DESCENG
'TkxRetOrig()'} ) //XB_CONTEM  

//
// Consulta SA2MAI
//
aAdd( aSXB, { ;
	'SA2MAI'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Fornecedor de Mailin'													, ; //XB_DESCRI
	'Fornecedor de Mailin'													, ; //XB_DESCSPA
	'Fornecedor de Mailin'													, ; //XB_DESCENG
	'SA2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2MAI'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo + Loja'															, ; //XB_DESCRI
	'Codigo + Tienda'														, ; //XB_DESCSPA
	'Supplier + Unit'														, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2MAI'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Razao Social + Loja'													, ; //XB_DESCRI
	'Razon Social + Tiend'													, ; //XB_DESCSPA
	'Name + Unit'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2MAI'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Cnpj/Cpf'																, ; //XB_DESCRI
	'Cnpj/Cpf'																, ; //XB_DESCSPA
	'Cnpj/Cpf'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2MAI'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Supplier'																, ; //XB_DESCENG
	'A2_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2MAI'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Loja'																	, ; //XB_DESCRI
	'Tienda'																, ; //XB_DESCSPA
	'Unit'																	, ; //XB_DESCENG
	'A2_LOJA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2MAI'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Razao Social'															, ; //XB_DESCRI
	'Razon Social'															, ; //XB_DESCSPA
	'Company Name'															, ; //XB_DESCENG
	'A2_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2MAI'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Supplier'																, ; //XB_DESCENG
	'A2_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2MAI'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Loja'																	, ; //XB_DESCRI
	'Tienda'																, ; //XB_DESCSPA
	'Unit'																	, ; //XB_DESCENG
	'A2_LOJA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2MAI'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Razao Social'															, ; //XB_DESCRI
	'Razon Social'															, ; //XB_DESCSPA
	'Company Name'															, ; //XB_DESCENG
	'A2_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2MAI'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Supplier'																, ; //XB_DESCENG
	'A2_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2MAI'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Loja'																	, ; //XB_DESCRI
	'Tienda'																, ; //XB_DESCSPA
	'Unit'																	, ; //XB_DESCENG
	'A2_LOJA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2MAI'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'CNPJ/CPF'																, ; //XB_DESCRI
	'CNPJ/CPF'																, ; //XB_DESCSPA
	'CNPJ/CPF'																, ; //XB_DESCENG
	'A2_CGC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2MAI'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Razao Social'															, ; //XB_DESCRI
	'Razon Social'															, ; //XB_DESCSPA
	'Company Name'															, ; //XB_DESCENG
	'A2_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2MAI'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'Razao Social'															, ; //XB_DESCRI
	'Razon Social'															, ; //XB_DESCSPA
	'Company Name'															, ; //XB_DESCENG
	'A2_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2MAI'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SA2->A2_COD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SA2MAI'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SA2->A2_FORNEMA=="1"'													} ) //XB_CONTEM

//
// Consulta SUS
//
aAdd( aSXB, { ;
	'SUS'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Prospects'																, ; //XB_DESCRI
	'Prospects'																, ; //XB_DESCSPA
	'Prospects'																, ; //XB_DESCENG
	'SUS'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SUS'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'CÛdigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SUS'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SUS'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Telefone'																, ; //XB_DESCRI
	'Telefono'																, ; //XB_DESCSPA
	'Phone Number'															, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SUS'																	, ; //XB_ALIAS
	'3'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Cadastra Novo'															, ; //XB_DESCRI
	'Registra Nuevo'														, ; //XB_DESCSPA
	'Add New'																, ; //XB_DESCENG
	'01'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SUS'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'CÛdigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'US_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SUS'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Loja'																	, ; //XB_DESCRI
	'Tienda'																, ; //XB_DESCSPA
	'Unit'																	, ; //XB_DESCENG
	'US_LOJA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SUS'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	'SUBSTR(US_NOME,1,30)'													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SUS'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	'SUBSTR(US_NOME,1,30)'													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SUS'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'CÛdigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'US_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SUS'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Loja'																	, ; //XB_DESCRI
	'Tienda'																, ; //XB_DESCSPA
	'Unit'																	, ; //XB_DESCENG
	'US_LOJA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SUS'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Telefone'																, ; //XB_DESCRI
	'Telefono'																, ; //XB_DESCSPA
	'Phone Number'															, ; //XB_DESCENG
	'US_TEL'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SUS'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	'US_NOME'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SUS'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SUS->US_COD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SUS'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SUS->US_LOJA'															} ) //XB_CONTEM

//
// Consulta TMP
//
aAdd( aSXB, { ;
	'TMP'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'PROSPECT'																, ; //XB_DESCRI
	'PROSPECT'																, ; //XB_DESCSPA
	'PROSPECT'																, ; //XB_DESCENG
	'SUSFTMKIPO();Incluir;SUS->US_COD;SUS->US_LOJA'							} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TMP'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TMP'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TMP'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Tel'																	, ; //XB_DESCRI
	'Tel.'																	, ; //XB_DESCSPA
	'Phone No.'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TMP'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'US_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TMP'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Loja'																	, ; //XB_DESCRI
	'Tienda'																, ; //XB_DESCSPA
	'Unit'																	, ; //XB_DESCENG
	'US_LOJA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TMP'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	'SUBSTR(US_NOME,1,30)'													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TMP'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	'SUBSTR(US_NOME,1,30)'													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TMP'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'05'																	, ; //XB_COLUNA
	'CÛdigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'US_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TMP'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'06'																	, ; //XB_COLUNA
	'Loja'																	, ; //XB_DESCRI
	'Tienda'																, ; //XB_DESCSPA
	'Unit'																	, ; //XB_DESCENG
	'US_LOJA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TMP'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'07'																	, ; //XB_COLUNA
	'Tel'																	, ; //XB_DESCRI
	'Tel.'																	, ; //XB_DESCSPA
	'Phone No.'																, ; //XB_DESCENG
	'US_TEL'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TMP'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'08'																	, ; //XB_COLUNA
	'Nome'																	, ; //XB_DESCRI
	'Nombre'																, ; //XB_DESCSPA
	'Name'																	, ; //XB_DESCENG
	'SUBSTR(US_NOME,1,30)'													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TMP'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'09'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Code'																	, ; //XB_DESCENG
	'US_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TMP'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'03'																	, ; //XB_SEQ
	'10'																	, ; //XB_COLUNA
	'Loja'																	, ; //XB_DESCRI
	'Tienda'																, ; //XB_DESCSPA
	'Unit'																	, ; //XB_DESCENG
	'US_LOJA'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TMP'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SUS->US_COD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TMP'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SUS->US_LOJA'															} ) //XB_CONTEM


//
// Atualizando dicion·rio
//
oProcess:SetRegua2( Len( aSXB ) )

dbSelectArea( "SXB" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXB )
                
                If !Empty( aSXB[nI][1] )
                               
                               If !SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )
                                               
                                               If !( aSXB[nI][1] $ cAlias )
                                                               cAlias += aSXB[nI][1] + "/"
                                                               cTexto += STR0144 + aSXB[nI][1] + CRLF // "Foi incluÌda a consulta padr„o "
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
                                                                              
                                                                              cMsg := STR0145 + aSXB[nI][1] + STR0146 + SXB->( FieldName( nJ ) ) + ;	//"A consulta padrao "," est· com o "
                                                                              STR0147 + CRLF + ;																//" com o conte˙do" 
                                                                              "[" + RTrim( AllToChar( SXB->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;  
                                                                              STR0148 + CRLF + ;																//", e este È diferente do conte˙do"
                                                                              "[" + RTrim( AllToChar( aSXB[nI][nJ] ) ) + "]" + CRLF +;
                                                                              STR0149																			//"Deseja substituir ? "
                                                                              
                                                                              If      lTodosSim
                                                                                              nOpcA := 1
                                                                              ElseIf  lTodosNao
                                                                                              nOpcA := 2
                                                                              Else
                                                                                              nOpcA := Aviso( STR0150, cMsg, {STR0151,STR0152, STR0153, STR0154,}, 3, STR0155,)//"ATUALIZA«√O DE DICION¡RIOS E TABELAS","Sim","N„o","Sim p/Todos","N„o p/Todos","DiferenÁa de conte˙do - SXB" 
                                                                                              lTodosSim := ( nOpcA == 3 )
                                                                                              lTodosNao := ( nOpcA == 4 )
                                                                                              
                                                                                              If lTodosSim
                                                                                                              nOpcA := 1
                                                                                                              lTodosSim := MsgNoYes( STR0156+ CRLF + STR0157)//"Foi selecionada a opÁ„o de REALIZAR TODAS alteraÁıes no SXB e N√O MOSTRAR mais a tela de aviso.","Confirma a aÁ„o [Sim p/Todos] ?"
                                                                                              EndIf
                                                                                              
                                                                                              If lTodosNao
                                                                                                              nOpcA := 2
                                                                                                              lTodosNao := MsgNoYes( STR0158 + CRLF + STR0159) //"Foi selecionada a opÁ„o de N√O REALIZAR nenhuma alteraÁ„o no SXB que esteja diferente da base e N√O MOSTRAR mais a tela de aviso.","Confirma esta aÁ„o [N„o p/Todos]?"  
                                                                                              EndIf
                                                                                              
                                                                              EndIf
                                                                              
                                                                              If nOpcA == 1
                                                                                              RecLock( "SXB", .F. )
                                                                                              FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
                                                                                              dbCommit()
                                                                                              MsUnLock()
                                                                                              
                                                                                              If !( aSXB[nI][1] $ cAlias )
                                                                                                              cAlias += aSXB[nI][1] + "/"
                                                                                                              cTexto += STR0160 + aSXB[nI][1] + CRLF // "Foi Alterada a consulta padrao "  
                                                                                              EndIf
                                                                                              
                                                                              EndIf
                                                                              
                                                               EndIf
                                                               
                                               Next
                                               
                               EndIf
                               
                EndIf
                
                oProcess:IncRegua2( STR0161 )            //"Atualizando Consultas Padroes (SXB)..."
                
Next nI 


cTexto += CRLF + STR0104 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da Atualizacao do SXB'

Return aClone( aSXB )


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ FSAtuSX5 ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  24/05/2013 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravacao do SX5 - Indices       ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSAtuSX5   - Gerado por EXPORDIC / Upd. V.4.5.2 EFS        ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FSAtuSX5( cTexto )
Local aEstrut   := {}
Local aSX5      := {}
Local cAlias    := ''
Local nI        := 0
Local nJ        := 0

cTexto  += STR0105 + CRLF + CRLF //'Inicio Atualizacao SX5'

aEstrut := { 'X5_FILIAL', 'X5_TABELA', 'X5_CHAVE', 'X5_DESCRI', 'X5_DESCSPA', 'X5_DESCENG' }

//
// Atualizando dicion·rio
//
oProcess:SetRegua2( Len( aSX5 ) )

dbSelectArea( 'SX5' )
SX5->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX5 )

	oProcess:IncRegua2( STR0106 ) //'Atualizando tabelas...'

	If !SX5->( dbSeek( aSX5[nI][1] + aSX5[nI][2] + aSX5[nI][3]) )
		cTexto += STR0107   + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + '/' + aSX5[nI][3] + CRLF //'Item da tabela criado. Tabela '
		RecLock( 'SX5', .T. )
	Else
		cTexto += STR0108 + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + '/' + aSX5[nI][3] + CRLF //'Item da tabela alterado. Tabela '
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

cTexto += CRLF + STR0109 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da Atualizacao do SX5'

Return aClone( aSX5 )


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ FSAtuSX1 ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  24/05/2013 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravacao do SX1 - Perguntas     ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSAtuSX1   - Gerado por EXPORDIC / Upd. V.4.5.2 EFS        ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FSAtuSX1( cTexto )
Local aEstrut   := {}
Local aSX1      := {}
Local aStruDic  := SX1->( dbStruct() )
Local cAlias    := ''
Local nI        := 0
Local nJ        := 0
Local nTam1     := Len( SX1->X1_GRUPO )
Local nTam2     := Len( SX1->X1_ORDEM )

cTexto  += STR0110 + CRLF + CRLF //'Inicio Atualizacao SX1'

aEstrut := { 'X1_GRUPO'  , 'X1_ORDEM'  , 'X1_PERGUNT', 'X1_PERSPA' , 'X1_PERENG' , 'X1_VARIAVL', 'X1_TIPO'   , ;
             'X1_TAMANHO', 'X1_DECIMAL', 'X1_PRESEL' , 'X1_GSC'    , 'X1_VALID'  , 'X1_VAR01'  , 'X1_DEF01'  , ;
             'X1_DEFSPA1', 'X1_DEFENG1', 'X1_CNT01'  , 'X1_VAR02'  , 'X1_DEF02'  , 'X1_DEFSPA2', 'X1_DEFENG2', ;
             'X1_CNT02'  , 'X1_VAR03'  , 'X1_DEF03'  , 'X1_DEFSPA3', 'X1_DEFENG3', 'X1_CNT03'  , 'X1_VAR04'  , ;
             'X1_DEF04'  , 'X1_DEFSPA4', 'X1_DEFENG4', 'X1_CNT04'  , 'X1_VAR05'  , 'X1_DEF05'  , 'X1_DEFSPA5', ;
             'X1_DEFENG5', 'X1_CNT05'  , 'X1_F3'     , 'X1_PYME'   , 'X1_GRPSXG' , 'X1_HELP'   , 'X1_PICTURE', ;
             'X1_IDFIL'   }

//
// Atualizando dicion·rio
//
oProcess:SetRegua2( Len( aSX1 ) )

dbSelectArea( 'SX1' )
SX1->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX1 )

	oProcess:IncRegua2( STR0111 ) //'Atualizando perguntas...'

	If !SX1->( dbSeek( PadR( aSX1[nI][1], nTam1 ) + PadR( aSX1[nI][2], nTam2 ) ) )
		cTexto += STR0112   + aSX1[nI][1] + '/' + aSX1[nI][2] + CRLF //'Pergunta Criada. Grupo/Ordem '
		RecLock( 'SX1', .T. )
	Else
		cTexto += STR0113 + aSX1[nI][1] + '/' + aSX1[nI][2] + CRLF //'Pergunta Alterada. Grupo/Ordem '
		RecLock( 'SX1', .F. )
	EndIf

	For nJ := 1 To Len( aSX1[nI] )
		If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
			SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aSX1[nI][nJ] ) )
		EndIf
	Next nJ

	MsUnLock()

Next nI

cTexto += CRLF + STR0114 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da Atualizacao do SX1'

Return aClone( aSX1 )


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ FSAtuSX9 ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  24/05/2013 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravacao do SX9 - Relacionament ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSAtuSX9   - Gerado por EXPORDIC / Upd. V.4.5.2 EFS        ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FSAtuSX9( cTexto )
Local aEstrut   := {}
Local aSX9      := {}
Local cAlias    := ''
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX9->X9_DOM )

cTexto  += STR0115 + CRLF + CRLF //'Inicio da Atualizacao do SX9'

aEstrut := { 'X9_DOM'   , 'X9_IDENT'  , 'X9_CDOM'   , 'X9_EXPDOM', 'X9_EXPCDOM' ,'X9_PROPRI', ;
             'X9_LIGDOM', 'X9_LIGCDOM', 'X9_CONDSQL', 'X9_USEFIL', 'X9_ENABLE' }

//
// Dominio ACH
//
aAdd( aSX9, { ;
	'ACH'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'SUC'																	, ; //X9_CDOM
	'ACH_CODIGO+ACH_LOJA'													, ; //X9_EXPDOM
	'UC_CHAVE'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#UC_ENTIDAD='ACH'"														, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'ACH'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'SU6'																	, ; //X9_CDOM
	'ACH_CODIGO+ACH_LOJA'													, ; //X9_EXPDOM
	'U6_CODENT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#U6_ENTIDA ='ACH'"														, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'ACH'																	, ; //X9_DOM
	'003'																	, ; //X9_IDENT
	'ACI'																	, ; //X9_CDOM
	'ACH_CODIGO+ACH_LOJA'													, ; //X9_EXPDOM
	'ACI_CHAVE'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#ACI_ENTIDA='ACH'"														, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

//
// Dominio SA1
//
aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'NW2'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'NW2_CCLIEN+NW2_CLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'SCA'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'CA_CLIENTE+CA_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'003'																	, ; //X9_IDENT
	'SAO'																	, ; //X9_CDOM
	'A1_COD'																, ; //X9_EXPDOM
	'AO_CLIENTE'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'004'																	, ; //X9_IDENT
	'SAO'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AO_CLIENTE+AO_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'005'																	, ; //X9_IDENT
	'AD5'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AD5_CODCLI+AD5_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'006'																	, ; //X9_IDENT
	'AB3'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AB3_CODCLI+AB3_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'007'																	, ; //X9_IDENT
	'AAM'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AAM_CODCLI+AAM_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'008'																	, ; //X9_IDENT
	'SUA'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'UA_CLIENTE+UA_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'009'																	, ; //X9_IDENT
	'NU8'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'NU8_CCLIEN+NU8_CLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'010'																	, ; //X9_IDENT
	'SLM'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'LM_CLIENTE+LM_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'011'																	, ; //X9_IDENT
	'NSZ'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'NSZ_CCLIEN+NSZ_LCLIEN'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'012'																	, ; //X9_IDENT
	'NT9'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'NT9_CEMPCL+NT9_LOJACL'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'013'																	, ; //X9_IDENT
	'VIL'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VIL_COD+VIL_LOJA'														, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'014'																	, ; //X9_IDENT
	'VO4'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VO4_FATPAR+VO4_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'015'																	, ; //X9_IDENT
	'DX8'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'DX8_CLIENT+DX8_LJCLI'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'016'																	, ; //X9_IDENT
	'SD0'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'D0_CLIENTE+D0_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'017'																	, ; //X9_IDENT
	'DXS'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'DXS_CLIENT+DXS_LJCLI'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'018'																	, ; //X9_IDENT
	'QM2'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'QM2_CLIE+QM2_LOJA'														, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'019'																	, ; //X9_IDENT
	'SD2'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'D2_CLIENTE+D2_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#D2_TIPO   <>'D' AND #D2_TIPO   <>'B'"									, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'020'																	, ; //X9_IDENT
	'SD6'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'D6_CLIENTE+D6_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'021'																	, ; //X9_IDENT
	'ACQ'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'ACQ_CODCLI+ACQ_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'022'																	, ; //X9_IDENT
	'ABH'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'ABH_CODCLI+ABH_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'023'																	, ; //X9_IDENT
	'ABE'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'ABE_CODFAB+ABE_LOJAFA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'024'																	, ; //X9_IDENT
	'AB6'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AB6_CODCLI+AB6_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'025'																	, ; //X9_IDENT
	'ELA'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'ELA_IMPORT+ELA_LOJIMP'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'N'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'026'																	, ; //X9_IDENT
	'EJY'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'EJY_IMPORT+EJY_LOJIMP'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'N'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'027'																	, ; //X9_IDENT
	'EEN'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'EEN_IMPORT+EEN_IMLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'028'																	, ; //X9_IDENT
	'ABK'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'ABK_CODCLI+ABK_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'029'																	, ; //X9_IDENT
	'SJ3'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'J3_CLIENTE+J3_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'030'																	, ; //X9_IDENT
	'SF1'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'F1_FORNECE+F1_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#F1_TIPO   ='D' OR #F1_TIPO   ='B'"									, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'031'																	, ; //X9_IDENT
	'SC5'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'C5_CLIENTE+C5_LOJACLI'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#C5_TIPO   <>'D' AND #C5_TIPO   <>'B'"									, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'032'																	, ; //X9_IDENT
	'ACS'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'ACS_CODCLI+ACS_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'033'																	, ; //X9_IDENT
	'AB1'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AB1_CODCLI+AB1_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'034'																	, ; //X9_IDENT
	'AAK'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AAK_CODFAB+AAK_LOJAFA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'035'																	, ; //X9_IDENT
	'DA7'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'DA7_CLIENT+DA7_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'036'																	, ; //X9_IDENT
	'DAF'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'DAF_CODCLI+DAF_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'037'																	, ; //X9_IDENT
	'DAH'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'DAH_CODCLI+DAH_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'038'																	, ; //X9_IDENT
	'AAH'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AAH_CODCLI+AAH_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'039'																	, ; //X9_IDENT
	'AA3'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AA3_CODFAB+AA3_LOJAFA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'040'																	, ; //X9_IDENT
	'SA7'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'A7_CLIENTE+A7_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'041'																	, ; //X9_IDENT
	'AD7'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AD7_CODCLI+AD7_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'042'																	, ; //X9_IDENT
	'ABD'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'ABD_CODFAB+ABD_LOJAFA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'043'																	, ; //X9_IDENT
	'SCK'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'CK_CLIENTE+CK_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'044'																	, ; //X9_IDENT
	'QQ7'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'QQ7_CLIENT+QQ7_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'045'																	, ; //X9_IDENT
	'QMZ'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'QMZ_CLIENT+QMZ_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'046'																	, ; //X9_IDENT
	'DCK'																	, ; //X9_CDOM
	'A1_COD'																, ; //X9_EXPDOM
	'DCK_CODCLI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'047'																	, ; //X9_IDENT
	'DCK'																	, ; //X9_CDOM
	'A1_COD'																, ; //X9_EXPDOM
	'DCK_CODOPL'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'048'																	, ; //X9_IDENT
	'AB4'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AB4_CODFAB+AB4_LOJAFA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'049'																	, ; //X9_IDENT
	'SE3'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'E3_CODCLI+E3_LOJA'														, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'050'																	, ; //X9_IDENT
	'SAA'																	, ; //X9_CDOM
	'A1_COD'																, ; //X9_EXPDOM
	'AA_CLIENTE'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'051'																	, ; //X9_IDENT
	'AB9'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AB9_CODCLI+AB9_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'052'																	, ; //X9_IDENT
	'MB1'																	, ; //X9_CDOM
	'A1_COD'																, ; //X9_EXPDOM
	'MB1_CLIENT'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'053'																	, ; //X9_IDENT
	'JMO'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'JMO_CLIENT+JMO_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'054'																	, ; //X9_IDENT
	'NU9'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'NU9_CCLIEN+NU9_CLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'055'																	, ; //X9_IDENT
	'NUC'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'NUC_CCLIEN+NUC_CLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'056'																	, ; //X9_IDENT
	'NU0'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'NU0_CCLIEN+NU0_CLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'057'																	, ; //X9_IDENT
	'NTB'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'NTB_CCLIEN+NTB_LOJACL'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'058'																	, ; //X9_IDENT
	'CD2'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'CD2_CODCLI+CD2_LOJCLI'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'059'																	, ; //X9_IDENT
	'TON'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'TON_CLIENT+TON_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'060'																	, ; //X9_IDENT
	'VC1'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VC1_CODCLI+VC1_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'061'																	, ; //X9_IDENT
	'VCF'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VCF_CODCLI+VCF_LOJCLI'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#VCF_CODCLI<>'      ' OR #VCF_LOJCLI<>'  '"							, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'062'																	, ; //X9_IDENT
	'CN9'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'CN9_CLIENT+CN9_LOJACL'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'063'																	, ; //X9_IDENT
	'N0E'																	, ; //X9_CDOM
	'A1_COD'																, ; //X9_EXPDOM
	'N0E_CODCLI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'064'																	, ; //X9_IDENT
	'MAA'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'MAA_CODCLI+MAA_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'065'																	, ; //X9_IDENT
	'MAG'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'MAG_CODCLI+MAG_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'066'																	, ; //X9_IDENT
	'VP1'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VP1_CODCLI+VP1_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'067'																	, ; //X9_IDENT
	'EXJ'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'EXJ_COD+EXJ_LOJA'														, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'068'																	, ; //X9_IDENT
	'CDA'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'CDA_CLIFOR+CDA_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#CDA_TPMOVI='S'"														, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'069'																	, ; //X9_IDENT
	'VFD'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VFD_CODCLI+VFD_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'070'																	, ; //X9_IDENT
	'QQ4'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'QQ4_CLIENT+QQ4_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	''																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'071'																	, ; //X9_IDENT
	'SL1'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'L1_CLIENT+L1_LOJENT'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'072'																	, ; //X9_IDENT
	'EE1'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'EE1_CODCLI+EE1_CLLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'073'																	, ; //X9_IDENT
	'N01'																	, ; //X9_CDOM
	'A1_COD'																, ; //X9_EXPDOM
	'N01_PROPRI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'074'																	, ; //X9_IDENT
	'SEU'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'EU_CLIENTE+EU_LOJACLI'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'075'																	, ; //X9_IDENT
	'VEM'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VEM_CODCLI+VEM_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'076'																	, ; //X9_IDENT
	'VV4'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VV4_CODCLI+VV4_LOJCLI'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'077'																	, ; //X9_IDENT
	'EEQ'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'EEQ_IMPORT+EEQ_IMLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'078'																	, ; //X9_IDENT
	'B76'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'B76_CODCLI+B76_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'079'																	, ; //X9_IDENT
	'AD8'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AD8_CODCLI+AD8_LOJCLI'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'N'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'080'																	, ; //X9_IDENT
	'QF6'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'QF6_CLIENT+QF6_LOJCLI'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'081'																	, ; //X9_IDENT
	'SAR'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AR_CODCLI+AR_LOJCLI'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'082'																	, ; //X9_IDENT
	'EE7'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'EE7_IMPORT+EE7_IMLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'083'																	, ; //X9_IDENT
	'EE7'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'EE7_CLIENT+EE7_CLLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'084'																	, ; //X9_IDENT
	'EE7'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'EE7_CONSIG+EE7_COLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'085'																	, ; //X9_IDENT
	'QPR'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'QPR_CLIENT+QPR_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'086'																	, ; //X9_IDENT
	'NVW'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'NVW_CCLIEN+NVW_CLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'087'																	, ; //X9_IDENT
	'N43'																	, ; //X9_CDOM
	'A1_COD'																, ; //X9_EXPDOM
	'N43_CODCON'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'088'																	, ; //X9_IDENT
	'SW2'																	, ; //X9_CDOM
	'A1_COD'																, ; //X9_EXPDOM
	'W2_CLIENTE'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'089'																	, ; //X9_IDENT
	'NWZ'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'NWZ_CCLIEN+NWZ_CLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'090'																	, ; //X9_IDENT
	'DYF'																	, ; //X9_CDOM
	'A1_COD'																, ; //X9_EXPDOM
	'DYF_CLIDES'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'N'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'091'																	, ; //X9_IDENT
	'EJW'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'EJW_IMPORT+EJW_LOJIMP'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'N'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'N'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'092'																	, ; //X9_IDENT
	'SEM'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'EM_CLIENTE+EM_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'093'																	, ; //X9_IDENT
	'AF8'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AF8_CLIENT+AF8_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'094'																	, ; //X9_IDENT
	'ADA'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'ADA_CODCLI+ADA_LOJCLI'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'095'																	, ; //X9_IDENT
	'SUC'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'UC_CHAVE'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#UC_ENTIDAD='SA1'"														, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'096'																	, ; //X9_IDENT
	'AA3'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AA3_CODCLI+AA3_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'097'																	, ; //X9_IDENT
	'NUA'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'NUA_CCLIEN+NUA_CLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'098'																	, ; //X9_IDENT
	'EF1'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'EF1_CLIENT+EF1_CLLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'099'																	, ; //X9_IDENT
	'TOZ'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'TOZ_CLIENT+TOZ_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'100'																	, ; //X9_IDENT
	'AJH'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AJH_CLIENT+AJH_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'101'																	, ; //X9_IDENT
	'VOI'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VOI_CLIFAT+VOI_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'102'																	, ; //X9_IDENT
	'VOI'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VOI_CLIRES+VOI_LOJRES'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'103'																	, ; //X9_IDENT
	'DXP'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'DXP_CLIENT+DXP_LJCLI'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'104'																	, ; //X9_IDENT
	'CND'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'CND_CLIENT+CND_LOJACL'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'105'																	, ; //X9_IDENT
	'NVE'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'NVE_CCLIEN+NVE_LCLIEN'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'106'																	, ; //X9_IDENT
	'VC4'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VC4_CODCLI+VC4_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#VC4_CODCLI<>'      ' OR #VC4_LOJA  <>'  '"							, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'107'																	, ; //X9_IDENT
	'VCC'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VCC_CODCLI+VCC_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'108'																	, ; //X9_IDENT
	'NPG'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'NPG_CLIORI+NPG_LOJORI'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'109'																	, ; //X9_IDENT
	'NPG'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'NPG_CLIDES+NPG_LOJDES'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'110'																	, ; //X9_IDENT
	'DE5'																	, ; //X9_CDOM
	'A1_CGC'																, ; //X9_EXPDOM
	'DE5_CGCREM'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'111'																	, ; //X9_IDENT
	'DE5'																	, ; //X9_CDOM
	'A1_CGC'																, ; //X9_EXPDOM
	'DE5_CGCDES'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'112'																	, ; //X9_IDENT
	'DE5'																	, ; //X9_CDOM
	'A1_CGC'																, ; //X9_EXPDOM
	'DE5_CGCCON'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'113'																	, ; //X9_IDENT
	'DE5'																	, ; //X9_CDOM
	'A1_CGC'																, ; //X9_EXPDOM
	'DE5_CGCDPC'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'114'																	, ; //X9_IDENT
	'DE5'																	, ; //X9_CDOM
	'A1_CGC'																, ; //X9_EXPDOM
	'DE5_CGCDEV'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'115'																	, ; //X9_IDENT
	'SDH'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'DH_CLIENTE+DH_LOJACLI'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'116'																	, ; //X9_IDENT
	'TMW'																	, ; //X9_CDOM
	'A1_COD'																, ; //X9_EXPDOM
	'TMW_CLIDE'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'117'																	, ; //X9_IDENT
	'TMW'																	, ; //X9_CDOM
	'A1_COD'																, ; //X9_EXPDOM
	'TMW_CLIATE'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'118'																	, ; //X9_IDENT
	'N45'																	, ; //X9_CDOM
	'A1_COD'																, ; //X9_EXPDOM
	'N45_COD'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	''																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'119'																	, ; //X9_IDENT
	'JA2'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'JA2_CLIENT+JA2_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'120'																	, ; //X9_IDENT
	'N04'																	, ; //X9_CDOM
	'A1_COD'																, ; //X9_EXPDOM
	'N04_CODCLI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'121'																	, ; //X9_IDENT
	'N05'																	, ; //X9_CDOM
	'A1_COD'																, ; //X9_EXPDOM
	'N05_PROPRI'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'122'																	, ; //X9_IDENT
	'VS1'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VS1_CLIFAT+VS1_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'123'																	, ; //X9_IDENT
	'MA8'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'MA8_CODCLI+MA8_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'124'																	, ; //X9_IDENT
	'MA9'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'MA9_CODCLI+MA9_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'125'																	, ; //X9_IDENT
	'VFB'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VFB_CODCLI+VFB_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#VFB_CODCLI<>'      ' OR #VFB_LOJA  <>'  '"							, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'126'																	, ; //X9_IDENT
	'VFC'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VFC_CODCLI+VFC_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'127'																	, ; //X9_IDENT
	'VE6'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VE6_CODCLI+VE6_LOJCLI'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#VE6_CODCLI<>'      ' OR #VE6_LOJCLI<>'  '"							, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'128'																	, ; //X9_IDENT
	'VE6'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VE6_FATPAR+VE6_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#VE6_FATPAR<>'      ' OR #VE6_LOJA  <>'  '"							, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'129'																	, ; //X9_IDENT
	'ABA'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'ABA_FABANT+ABA_LOJANT'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'130'																	, ; //X9_IDENT
	'SE1'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'E1_CLIENTE+E1_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'131'																	, ; //X9_IDENT
	'AB8'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AB8_CODCLI+AB8_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'132'																	, ; //X9_IDENT
	'ABA'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'ABA_CODFAB+ABA_LOJAFA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'133'																	, ; //X9_IDENT
	'SL1'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'L1_CLIENTE+L1_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'134'																	, ; //X9_IDENT
	'SA1'																	, ; //X9_CDOM
	'A1_COD'																, ; //X9_EXPDOM
	'A1_CLIFAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'135'																	, ; //X9_IDENT
	'AB2'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AB2_CODFAB+AB2_LOJAFA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'136'																	, ; //X9_IDENT
	'AB2'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AB2_CODCLI+AB2_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'137'																	, ; //X9_IDENT
	'SEX'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'EX_CODCLI+EX_LOJA'														, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'138'																	, ; //X9_IDENT
	'SD1'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'D1_FORNECE+D1_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#D1_TIPO   ='D' OR #D1_TIPO   ='B'"									, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'139'																	, ; //X9_IDENT
	'VV0'																	, ; //X9_CDOM
	'A1_COD'																, ; //X9_EXPDOM
	'VV0_CODAVA'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'140'																	, ; //X9_IDENT
	'AGW'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AGW_CLIENT+AGW_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'141'																	, ; //X9_IDENT
	'MEI'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'MEI_CODCLI+MEI_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'142'																	, ; //X9_IDENT
	'CNX'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'CNX_CLIENT+CNX_LOJACL'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'143'																	, ; //X9_IDENT
	'CC1'																	, ; //X9_CDOM
	'A1_VINCULO'															, ; //X9_EXPDOM
	'CC1_CODIGO'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'144'																	, ; //X9_IDENT
	'VC2'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VC2_CODCLI+VC2_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'145'																	, ; //X9_IDENT
	'JMN'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'JMN_CLIENT+JMN_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'146'																	, ; //X9_IDENT
	'AFP'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AFP_CLIENT+AFP_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'147'																	, ; //X9_IDENT
	'VSO'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VSO_PROVEI+VSO_LOJPRO'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#VSO_PROVEI<>'      ' OR #VSO_LOJPRO<>'  '"							, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'148'																	, ; //X9_IDENT
	'VV0'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VV0_CLIFTD+VV0_LOJFTD'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'149'																	, ; //X9_IDENT
	'VV0'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VV0_CODAVA+VV0_LOJAAV'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#VV0_CODAVA<>'      ' OR #VV0_LOJAAV<>'  '"							, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'150'																	, ; //X9_IDENT
	'VV0'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VV0_CODCLI+VV0_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'151'																	, ; //X9_IDENT
	'JC5'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'JC5_CLIENT+JC5_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'152'																	, ; //X9_IDENT
	'SE6'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'E6_CLIENTE+E6_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'153'																	, ; //X9_IDENT
	'SUS'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'US_CODCLI+US_LOJACLI'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'154'																	, ; //X9_IDENT
	'DYA'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'DYA_CLIDES+DYA_LOJDES'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'155'																	, ; //X9_IDENT
	'NUT'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'NUT_CCLIEN+NUT_CLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'156'																	, ; //X9_IDENT
	'NV6'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'NV6_CCLIEN+NV6_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'157'																	, ; //X9_IDENT
	'NVE'																	, ; //X9_CDOM
	'A1_COD'																, ; //X9_EXPDOM
	'NVE_CIDIO'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'158'																	, ; //X9_IDENT
	'NVV'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'NVV_CCLIEN+NVV_CLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'159'																	, ; //X9_IDENT
	'ABV'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'ABV_CODCLI+ABV_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'160'																	, ; //X9_IDENT
	'ACI'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'ACI_CHAVE'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#ACI_ENTIDA='SA1'"														, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'161'																	, ; //X9_IDENT
	'NWG'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'NWG_CCLIEN+NWG_LCLIEN'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'162'																	, ; //X9_IDENT
	'AI4'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AI4_CODCLI+AI4_LOJCLI'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'163'																	, ; //X9_IDENT
	'AF1'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AF1_CLIENT+AF1_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'164'																	, ; //X9_IDENT
	'ELB'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'ELB_IMPORT+ELB_LOJIMP'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'165'																	, ; //X9_IDENT
	'SCB'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'CB_CLIENTE+CB_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'166'																	, ; //X9_IDENT
	'SCJ'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'CJ_CLIENTE+CJ_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'167'																	, ; //X9_IDENT
	'SCJ'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'CJ_CLIENT+CJ_LOJAENT'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'168'																	, ; //X9_IDENT
	'AI1'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AI1_CODCLI+AI1_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'169'																	, ; //X9_IDENT
	'SU6'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'U6_CODENT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#U6_ENTIDA ='SA1'"														, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'170'																	, ; //X9_IDENT
	'QK1'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'QK1_CODCLI+QK1_LOJCLI'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'171'																	, ; //X9_IDENT
	'ACO'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'ACO_CODCLI+ACO_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'172'																	, ; //X9_IDENT
	'SFM'																	, ; //X9_CDOM
	'A1_COD'																, ; //X9_EXPDOM
	'FM_CLIENTE'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'173'																	, ; //X9_IDENT
	'SF2'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'F2_CLIENTE+F2_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#F2_TIPO   <>'D' AND #F2_TIPO   <>'B'"									, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'174'																	, ; //X9_IDENT
	'SEL'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'EL_CLIENTE+EL_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'175'																	, ; //X9_IDENT
	'SEL'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'EL_CLIORIG+EL_LOJORIG'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'176'																	, ; //X9_IDENT
	'ST9'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'T9_CLIENTE+T9_LOJACLI'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'177'																	, ; //X9_IDENT
	'ACW'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'ACW_CODCLI+ACW_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'178'																	, ; //X9_IDENT
	'SAB'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AB_CLIENTE+AB_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'179'																	, ; //X9_IDENT
	'SDA'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'DA_CLIFOR+DA_LOJA'														, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#DA_ORIGEM ='SD2'"														, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'180'																	, ; //X9_IDENT
	'AA4'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AA4_CODFAB+AA4_LOJAFA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'181'																	, ; //X9_IDENT
	'AB7'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AB7_CODFAB+AB7_LOJAFA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'182'																	, ; //X9_IDENT
	'AB7'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AB7_CODCLI+AB7_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'183'																	, ; //X9_IDENT
	'DAD'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'DAD_CODCLI+DAD_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'184'																	, ; //X9_IDENT
	'AAJ'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AAJ_CODCLI+AAJ_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'185'																	, ; //X9_IDENT
	'AAL'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AAL_CODFAB+AAL_LOJAFA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'186'																	, ; //X9_IDENT
	'MAB'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'MAB_CODCLI+MAB_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'187'																	, ; //X9_IDENT
	'MAC'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'MAC_CODCLI+MAC_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'188'																	, ; //X9_IDENT
	'MAH'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'MAH_CODCLI+MAH_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'189'																	, ; //X9_IDENT
	'MAI'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'MAI_CODCLI+MAI_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'190'																	, ; //X9_IDENT
	'VP2'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VP2_CODCLI+VP2_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'191'																	, ; //X9_IDENT
	'VP4'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VP4_CODCLI+VP4_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'192'																	, ; //X9_IDENT
	'VS6'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VS6_CODCLI+VS6_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#VS6_CODCLI<>'      ' OR #VS6_LOJA  <>'  '"							, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'193'																	, ; //X9_IDENT
	'VC3'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VC3_CODCLI+VC3_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'194'																	, ; //X9_IDENT
	'VC6'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VC6_CODCLI+VC6_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'195'																	, ; //X9_IDENT
	'VF2'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VF2_CODCLI+VF2_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'196'																	, ; //X9_IDENT
	'VGA'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VGA_CODCLI+VGA_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#VGA_CODCLI<>'      ' OR #VGA_LOJA  <>'  '"							, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'197'																	, ; //X9_IDENT
	'VG8'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VG8_CODCLI+VG8_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#VG8_CODCLI<>'      ' OR #VG8_LOJA  <>'  '"							, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'198'																	, ; //X9_IDENT
	'JMM'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'JMM_CLIENT+JMM_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'199'																	, ; //X9_IDENT
	'TM0'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'TM0_CLIENT+TM0_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'200'																	, ; //X9_IDENT
	'EXH'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'EXH_CODCLI+EXH_CLLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'201'																	, ; //X9_IDENT
	'SFE'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'FE_CLIENTE+FE_LOJCLI'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'202'																	, ; //X9_IDENT
	'EEC'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'EEC_IMPORT+EEC_IMLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'203'																	, ; //X9_IDENT
	'EEC'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'EEC_CLIENT+EEC_CLLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'204'																	, ; //X9_IDENT
	'ACF'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'ACF_CLIENT+ACF_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'205'																	, ; //X9_IDENT
	'ACK'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'ACK_CODCLI+ACK_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'206'																	, ; //X9_IDENT
	'MDD'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'MDD_CLIV+MDD_LJCLIV'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'207'																	, ; //X9_IDENT
	'MDD'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'MDD_CLIR+MDD_LJCLIR'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'208'																	, ; //X9_IDENT
	'NUD'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'NUD_CCLIEN+NUD_CLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'209'																	, ; //X9_IDENT
	'NUB'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'NUB_CCLIEN+NUB_CLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'210'																	, ; //X9_IDENT
	'NU8'																	, ; //X9_CDOM
	'A1_COD'																, ; //X9_EXPDOM
	'NU8_CCLIEN'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'211'																	, ; //X9_IDENT
	'NTP'																	, ; //X9_CDOM
	'A1_FILIAL+A1_COD+A1_LOJA'												, ; //X9_EXPDOM
	'NTP_FILIAL+NTP_CCLIEN+NTP_CLOJA'										, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'212'																	, ; //X9_IDENT
	'SF9'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'F9_CLIENTE+F9_LOJACLI'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'213'																	, ; //X9_IDENT
	'EFA'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'EFA_CLIENT+EFA_LOJCLI'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'214'																	, ; //X9_IDENT
	'DXN'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'DXN_CLIENT+DXN_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'215'																	, ; //X9_IDENT
	'VAO'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VAO_CODCLI+VAO_LOJCLI'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'216'																	, ; //X9_IDENT
	'SS2'																	, ; //X9_CDOM
	'A1_COD'																, ; //X9_EXPDOM
	'S2_CLIFAT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'217'																	, ; //X9_IDENT
	'VAZ'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VAZ_CODCLI+VAZ_LOJCLI'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'218'																	, ; //X9_IDENT
	'VV1'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VV1_PROANT+VV1_LJPANT'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'219'																	, ; //X9_IDENT
	'VV0'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VV0_CLIALI+VV0_LOJALI'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'220'																	, ; //X9_IDENT
	'VV0'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VV0_CLFINA+VV0_LJFINA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'221'																	, ; //X9_IDENT
	'VSA'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VSA_CODCLI+VSA_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'222'																	, ; //X9_IDENT
	'AIH'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'AIH_CODCLI+AIH_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'N'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'223'																	, ; //X9_IDENT
	'FI2'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'FI2_CODCLI+FI2_LOJCLI'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#FI2_CARTEI='1'"														, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'224'																	, ; //X9_IDENT
	'VV1'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VV1_PROATU+VV1_LJPATU'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#VV1_PROATU<>'      ' OR #VV1_LJPATU<>'  '"							, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'225'																	, ; //X9_IDENT
	'VV9'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VV9_CODCLI+VV9_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#VV9_CODCLI<>'      ' OR #VV9_LOJA  <>'  '"							, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'226'																	, ; //X9_IDENT
	'VVD'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VVD_CODCLI+VVD_LOJACL'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#VVD_CODCLI<>'      ' OR #VVD_LOJACL<>'  '"							, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'227'																	, ; //X9_IDENT
	'MA6'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'MA6_CODCLI+MA6_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'228'																	, ; //X9_IDENT
	'MA7'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'MA7_CODCLI+MA7_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'229'																	, ; //X9_IDENT
	'MAE'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'MAE_CODCLI+MAE_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'230'																	, ; //X9_IDENT
	'MAK'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'MAK_CODCLI+MAK_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	''																		, ; //X9_USEFIL
	''																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'231'																	, ; //X9_IDENT
	'B44'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'B44_CODCLI+B44_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'1'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'232'																	, ; //X9_IDENT
	'VFA'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VFA_CODCLI+VFA_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'233'																	, ; //X9_IDENT
	'VOG'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VOG_CODCLI+VOG_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#VOG_CODCLI<>'      ' OR #VOG_LOJA  <>'  '"							, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'234'																	, ; //X9_IDENT
	'VO1'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VO1_PROVEI+VO1_LOJPRO'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#VO1_PROVEI<>'      ' OR #VO1_LOJPRO<>'  '"							, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'235'																	, ; //X9_IDENT
	'NT0'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'NT0_CCLIEN+NT0_CLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'236'																	, ; //X9_IDENT
	'QPK'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'QPK_CLIENT+QPK_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'237'																	, ; //X9_IDENT
	'EEC'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'EEC_CONSIG+EEC_COLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'238'																	, ; //X9_IDENT
	'FJ4'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'FJ4_CLIENT+FJ4_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'239'																	, ; //X9_IDENT
	'NWO'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'NWO_CCLIEN+NWO_CLOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'240'																	, ; //X9_IDENT
	'VO1'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'VO1_FATPAR+VO1_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'241'																	, ; //X9_IDENT
	'TO0'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'TO0_CLIENT+TO0_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'242'																	, ; //X9_IDENT
	'SK1'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'K1_CLIENTE+K1_LOJA'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'243'																	, ; //X9_IDENT
	'CNT'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'CNT_FORNEC+CNT_LJFORN'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SA1'																	, ; //X9_DOM
	'244'																	, ; //X9_IDENT
	'CN8'																	, ; //X9_CDOM
	'A1_COD+A1_LOJA'														, ; //X9_EXPDOM
	'CN8_CLIENT+CN8_LOJACL'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

//
// Dominio SUS
//
aAdd( aSX9, { ;
	'SUS'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'SUC'																	, ; //X9_CDOM
	'US_COD+US_LOJA'														, ; //X9_EXPDOM
	'UC_CHAVE'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#UC_ENTIDAD='SUS'"														, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SUS'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'AD7'																	, ; //X9_CDOM
	'US_COD+US_LOJA'														, ; //X9_EXPDOM
	'AD7_PROSPE+AD7_LOJPRO'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SUS'																	, ; //X9_DOM
	'003'																	, ; //X9_IDENT
	'AD1'																	, ; //X9_CDOM
	'US_COD+US_LOJA'														, ; //X9_EXPDOM
	'AD1_PROSPE+AD1_LOJPRO'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SUS'																	, ; //X9_DOM
	'004'																	, ; //X9_IDENT
	'ADC'																	, ; //X9_CDOM
	'US_COD+US_LOJA'														, ; //X9_EXPDOM
	'ADC_PROSPE+ADC_LOJPRO'													, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SUS'																	, ; //X9_DOM
	'005'																	, ; //X9_IDENT
	'ACI'																	, ; //X9_CDOM
	'US_COD+US_LOJA'														, ; //X9_EXPDOM
	'ACI_CHAVE'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#ACI_ENTIDA='SUS'"														, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'SUS'																	, ; //X9_DOM
	'006'																	, ; //X9_IDENT
	'SU6'																	, ; //X9_CDOM
	'US_COD+US_LOJA'														, ; //X9_EXPDOM
	'U6_CODENT'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	"#U6_ENTIDA ='SUS'"														, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE

//
// Atualizando dicion·rio
//
oProcess:SetRegua2( Len( aSX9 ) )

dbSelectArea( 'SX9' )
dbSetOrder( 2 )

For nI := 1 To Len( aSX9 )

	If !SX9->( dbSeek( PadR( aSX9[nI][3], nTamSeek ) + PadR( aSX9[nI][1], nTamSeek ) ) )

		If !( aSX9[nI][1]+aSX9[nI][3] $ cAlias )
			cAlias += aSX9[nI][1]+aSX9[nI][3] + '/'
		EndIf

		RecLock( 'SX9', .T. )
		For nJ := 1 To Len( aSX9[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX9[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()

		cTexto += STR0116 + aSX9[nI][1] + '/' + aSX9[nI][3] + CRLF //'Foi incluÌdo o relacionamento '

		oProcess:IncRegua2( STR0117) //'Atualizando Arquivos (SX9)...'

	EndIf

Next nI

cTexto += CRLF + STR0118 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da Atualizacao do SX9'

Return aClone( aSX9 )


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ FSAtuHlp ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  24/05/2013 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravacao dos Helps de Campos    ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSAtuHlp   - Gerado por EXPORDIC / Upd. V.4.5.2 EFS        ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FSAtuHlp( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto += STR0169 + CRLF + CRLF //'Inicio da Atualizacao ds Helps de Campos'

oProcess:IncRegua2(  STR0170 )//'Atualizando Helps de Campos ...'

//
// Helps Tabela SA2
//
aHlpPor := {}
aAdd( aHlpPor, STR0171 )//'Informa se È um fornecedor de mailing.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PA2_FORNEMA', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0172 + CRLF//'Atualizado o Help do campo A2_FORNEMA'

cTexto += CRLF + STR0173 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da AtualizaÁ„o do Help de Campo A2_FORNEMA'

//
// Helps Tabela ACH
//
aHlpPor := {}
aAdd( aHlpPor, STR0174 )//'Informa a origem do suspect.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PACH_ORIGEM', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0175 + CRLF//'Atualizado o Help do campo ACH_ORIGEM'

cTexto += CRLF + STR0176 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da AtualizaÁ„o do Help de Campo ACH_ORIGEM'

//
// Helps Tabela ACH
//
aHlpPor := {}
aAdd( aHlpPor, STR0177 )//'Informa a entidade relacionada a origem'
aAdd( aHlpPor, STR0192 )//'do suspect.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PACH_ENTORI', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0178 + CRLF//'Atualizado o Help do campo ACH_ENTORI'

cTexto += CRLF + STR0179 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da AtualizaÁ„o do Help de Campo ACH_ENTORI'

//
// Helps Tabela SUS
//
aHlpPor := {}
aAdd( aHlpPor, STR0180 )//'Informa a origem do prospect.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PUS_ORIGEM', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0181 + CRLF//'Atualizado o Help do campo US_ORIGEM'

cTexto += CRLF + STR0182 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da AtualizaÁ„o do Help de Campo US_ORIGEM'

//
// Helps Tabela SUS
//
aHlpPor := {}
aAdd( aHlpPor, STR0183 )//'Informa a entidade relacionada a origem'
aAdd( aHlpPor, STR0193 )//'do prospect.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PUS_ENTORI', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0184 + CRLF//'Atualizado o Help do campo US_ENTORI'

cTexto += CRLF + STR0185 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da AtualizaÁ„o do Help de Campo US_ENTORI'

//
// Helps Tabela SA1
//
aHlpPor := {}
aAdd( aHlpPor, STR0186 )//'Informa a origem do cliente.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PA1_ORIGCT', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0187 + CRLF//'Atualizado o Help do campo A1_ORIGCT'

cTexto += CRLF + STR0188 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da AtualizaÁ„o do Help de Campo A1_ORIGCT'

//
// Helps Tabela SA1
//
aHlpPor := {}
aAdd( aHlpPor, STR0189 )//'Informa a entidade relacionada a origem'
aAdd( aHlpPor, STR0194 )//'do cliente.'
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'PA1_ENTORI', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += STR0190 + CRLF//'Atualizado o Help do campo A1_ENTORI'

cTexto += CRLF + STR0191 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da AtualizaÁ„o do Help de Campo A1_ENTORI'

Return {}


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ FSAtuHlpX∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  24/05/2013 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravacao dos Helps de Perguntas ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSAtuHlpX1 - Gerado por EXPORDIC / Upd. V.4.5.2 EFS        ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FSAtuHlpX1( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto += STR0121 + CRLF + CRLF //'Inicio da Atualizacao ds Helps de Perguntas'

cTexto += CRLF + STR0122 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da Atualizacao dos Helps de Perguntas'

Return {}


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Rotina    ≥ESCEMPRESA∫Autor  ≥ Ernani Forastieri  ∫ Data ≥  27/09/04   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao Generica para escolha de Empresa, montado pelo SM0_ ∫±±
±±∫          ≥ Retorna vetor contendo as selecoes feitas.                 ∫±±
±±∫          ≥ Se nao For marcada nenhuma o vetor volta vazio.            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ Generico                                                   ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function EscEmpresa()
//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Parametro  nTipo                           ≥
//≥ 1  - Monta com Todas Empresas/Filiais      ≥
//≥ 2  - Monta so com Empresas                 ≥
//≥ 3  - Monta so com Filiais de uma Empresa   ≥
//≥                                            ≥
//≥ Parametro  aMarcadas                       ≥
//≥ Vetor com Empresas/Filiais pre marcadas    ≥
//≥                                            ≥
//≥ Parametro  cEmpSel                         ≥
//≥ Empresa que sera usada para montar selecao ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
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

oDlg:cToolTip := STR0123 //'Tela para M˙ltiplas SeleÁıes de Empresas/Filiais'

oDlg:cTitle := STR0124 //'Selecione a(s) Empresa(s) para AtualizaÁ„o'

@ 10, 10 Listbox  oLbx Var  cVar Fields Header ' ', ' ', STR0125 Size 178, 095 Of oDlg Pixel //'Empresa'
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt STR0126   Message STR0127 Size 40, 007 Pixel Of oDlg; //'Todos'###'Marca / Desmarca Todos'
on Click MarcaTodos( lChk, @aVetor, oLbx )

@ 123, 10 Button oButInv Prompt STR0128  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //'&Inverter'
Message STR0129 Of oDlg //'Inverter SeleÁ„o'

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt STR0125 Size  40, 08 Of oDlg Pixel //'Empresa'
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture '@!'  Valid (  cMascEmp := StrTran( cMascEmp, ' ', '?' ), cMascFil := StrTran( cMascFil, ' ', '?' ), oMascEmp:Refresh(), .T. ) ;
Message STR0130  Of oDlg //'M·scara Empresa ( ?? )'
@ 123, 50 Button oButMarc Prompt STR0131    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //'&Marcar'
Message STR0132    Of oDlg //'Marcar usando m·scara ( ?? )'
@ 123, 80 Button oButDMar Prompt STR0133 Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //'&Desmarcar'
Message STR0134 Of oDlg //'Desmarcar usando m·scara ( ?? )'

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop STR0135  Enable Of oDlg //'Confirma a SeleÁ„o'
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop STR0136 Enable Of oDlg //'Abandona a SeleÁ„o'
Activate MSDialog  oDlg Center

RestArea( aSalvAmb )
dbSelectArea( 'SM0' )
dbCloseArea()

Return  aRet


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Rotina    ≥MARCATODOS∫Autor  ≥ Ernani Forastieri  ∫ Data ≥  27/09/04   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao Auxiliar para marcar/desmarcar todos os itens do    ∫±±
±±∫          ≥ ListBox ativo                                              ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ Generico                                                   ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function MarcaTodos( lMarca, aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := lMarca
Next nI

oLbx:Refresh()

Return NIL


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Rotina    ≥INVSELECAO∫Autor  ≥ Ernani Forastieri  ∫ Data ≥  27/09/04   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao Auxiliar para inverter selecao do ListBox Ativo     ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ Generico                                                   ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function InvSelecao( aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := !aVetor[nI][1]
Next nI

oLbx:Refresh()

Return NIL


/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Rotina    ≥RETSELECAO∫Autor  ≥ Ernani Forastieri  ∫ Data ≥  27/09/04   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao Auxiliar que monta o retorno com as selecoes        ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ Generico                                                   ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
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
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Rotina    ≥ MARCAMAS ∫Autor  ≥ Ernani Forastieri  ∫ Data ≥  20/11/04   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao para marcar/desmarcar usando mascaras               ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ Generico                                                   ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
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
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Rotina    ≥ VERTODOS ∫Autor  ≥ Ernani Forastieri  ∫ Data ≥  20/11/04   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Funcao auxiliar para verificar se estao todos marcardos    ∫±±
±±∫          ≥ ou nao                                                     ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ Generico                                                   ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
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
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ MyOpenSM0∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  24/05/2013 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento abertura do SM0 modo exclusivo     ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ MyOpenSM0  - Gerado por EXPORDIC / Upd. V.4.5.2 EFS        ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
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
	MsgStop( STR0137 + ; //'N„o foi possÌvel a abertura da tabela '
	IIf( lShared, STR0138, STR0139 ), STR0022 ) //'de empresas (SM0).'###'de empresas (SM0) de forma exclusiva.'###'ATEN«√O'
EndIf

Return lOpen


/////////////////////////////////////////////////////////////////////////////
