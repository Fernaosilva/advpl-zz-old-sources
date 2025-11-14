#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'UPDTMK27.CH'
#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_NAO_USADO "€€€€€€€€€€€€€€"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ UPDTMK50 บ Autor ณ Microsiga          บ Data ณ  02/12/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update para ajustar SX para o relat๓rio de       ณฑฑ
ฑฑบ          ณ motivos de liga็๕es                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ                                                            ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function UPDTMK50()

Local   aSay     := {}
Local   aButton  := {}
Local   aMarcadas:= {}
Local   cTitulo  := STR0001 //"ATUALIZAวรO DE DICIONมRIOS E TABELAS"
Local   cDesc1   := STR0002 //"Esta rotina tem como fun็ใo fazer  a atualiza็ใo  dos dicionแrios do Sistema ( SX?/SIX )"
Local   cDesc2   := STR0003 //"Este processo deve ser executado em modo EXCLUSIVO, ou seja nใo podem haver outros"
Local   cDesc3   := STR0004 //"usuแrios  ou  jobs utilizando  o sistema.  ษ extremamente recomendav้l  que  se  fa็a um"
Local   cDesc4   := STR0005 //"BACKUP  dos DICIONมRIOS  e da  BASE DE DADOS antes desta atualiza็ใo, para que caso "
Local   cDesc5   := STR0006 //"ocorra eventuais falhas, esse backup seja ser restaurado."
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

	If  ApMsgNoYes( STR0007, cTitulo ) //"Confirma a atualiza็ใo dos dicionแrios ?"
		oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd ) }, STR0008, STR0009, .F. ) //"Atualizando"###"Aguarde, atualizando ..."
		oProcess:Activate()

		If lOk
			Final( STR0010 ) //"Atualiza็ใo Concluํda."
		Else
			Final( STR0011 ) //"Atualiza็ใo nใo Realizada."
		EndIf

	Else
		Final( STR0011 ) //"Atualiza็ใo nใo Realizada."

	EndIf

EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSTProc  บ Autor ณ Microsiga          บ Data ณ  28/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da grava็ใo dos arquivos           ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSTProc  - V.3.5                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSTProc( lEnd )
Local   cTexto    := ''
Local   cFile     := ''
Local   cFileLog  := ''
Local   cAux      := ''
Local   cMask     := STR0012+' (*.TXT)|*.txt|' //"Arquivos Texto"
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

Private aArqUpd   := {}

If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea("SM0")
	dbGotop()
	While !Eof() 
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	

	If lOpen

		For nI := 1 To Len( aRecnoSM0 )

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 2 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.

			cTexto += Replicate( '-', 128 ) + CRLF
			cTexto += STR0013 + SM0->M0_CODIGO + '/' + SM0->M0_NOME + CRLF + CRLF //"Empresa : "

			oProcess:SetRegua1( 8 )

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX2         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0014+" - " + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...'  ) //"Dicionแrio de arquivos"
			cTexto += FSAtuSX2()

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX3         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			cTexto += FSAtuSX3()

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SIX         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0015 + ' - ' + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //"Dicionแrio de ํndices"
			cTexto += FSAtuSIX()

			oProcess:IncRegua1( STR0016 + ' - ' + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //"Dicionแrio de dados"
			oProcess:IncRegua2( STR0017) //'Atualizando campos/ํndices'


			// Alteracao fisica dos arquivos
			__SetX31Mode( .F. )

			For nX := 1 To Len( aArqUpd )

				If Select( aArqUpd[nx] ) > 0
					dbSelectArea( aArqUpd[nx] )
					dbCloseArea()
				EndIf

				X31UpdTable( aArqUpd[nx] )

				If __GetX31Error()
					Alert( __GetX31Trace() )
					ApMsgStop( STR0018 + aArqUpd[nx] + STR0019, STR0020 ) //'Ocorreu um erro desconhecido durante a atualiza็ใo da tabela : ' ###'. Verifique a integridade do dicionแrio e da tabela.' ###'ATENวรO'
					cTexto += STR0021 + aArqUpd[nx] + CRLF //'Ocorreu um erro desconhecido durante a atualiza็ใo da estrutura da tabela : '
				EndIf

			Next nX

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX6         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0022+' - ' + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...'  ) //'Dicionแrio de parโmetros'
			//cTexto += FSAtuSX6()

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX1         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			UpdSX1() 			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX7         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0023+' - ' + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...'  ) //'Dicionแrio de gatilhos'
			//cTexto += FSAtuSX7()

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SXA         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0024+' - ' + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...'  ) //'Dicionแrio de pastas'
			//cTexto += FSAtuSXA()

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SXB         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0025+' - ' + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...'  ) //'Dicionแrio de consultas padrใo'
			//cTexto += FSAtuSXB()

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX5         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0026+' - '  + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //'Dicionแrio de tabelas sistema'
			//cTexto += FSAtuSX5()

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza o dicionแrio SX9         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0027+' - '  + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //'Dicionแrio de relacionamentos'
			//cTexto += FSAtuSX9()

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAtualiza os helps                 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			oProcess:IncRegua1( STR0028+' - '  + SM0->M0_CODIGO + ' ' + SM0->M0_NOME + ' ...' ) //'Helps de Campo'
			//cTexto += FSAtuHlp()

			RpcClearEnv()

			If !( lOpen := MyOpenSm0Ex() )
				Exit
			EndIf

		Next nI

		If lOpen

			cAux += Replicate( '-', 128 ) + CRLF
			cAux += Replicate( ' ', 128 ) + CRLF
			cAux += STR0029 + CRLF //'LOG DA ATUALIZACAO DOS DICIONมRIOS'
			cAux += Replicate( ' ', 128 ) + CRLF
			cAux += Replicate( '-', 128 ) + CRLF
			cAux += CRLF
			cAux += STR0030		        + CRLF	//' Dados Ambiente'
			cAux += ' --------------------'  + CRLF
			cAux += STR0031 + cEmpAnt + '/' + cFilAnt  + CRLF //' Empresa / Filial...: '
			cAux += STR0032 + Capital( AllTrim( GetAdvFVal( 'SM0', 'M0_NOMECOM', cEmpAnt + cFilAnt, 1, '' ) ) ) + CRLF //' Nome Empresa.......: '
			cAux += STR0033 + Capital( AllTrim( GetAdvFVal( 'SM0', 'M0_FILIAL' , cEmpAnt + cFilAnt, 1, '' ) ) ) + CRLF //' Nome Filial........: '
			cAux += ' DataBase...........: ' + DtoC( dDataBase )  + CRLF
			cAux += STR0034 + DtoC( Date() ) + ' / ' + Time()  + CRLF		//' Data / Hora........: '
			cAux += ' Environment........: ' + GetEnvServer()  + CRLF
			cAux += ' StartPath..........: ' + GetSrvProfString( 'StartPath', '' )  + CRLF
			cAux += ' RootPath...........: ' + GetSrvProfString( 'RootPath', '' )  + CRLF
			cAux += STR0035 + GetVersao(.T.)  + CRLF //' Versao.............: '
			//cAux += STR0036 + GetModuleFileName()  + CRLF //' Modulo.............: '
			cAux += STR0037 + __cUserId + ' ' +  cUserName + CRLF //' Usuario Microsiga..: '
			cAux += ' Computer Name......: ' + GetComputerName()  + CRLF

			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				cAux += ' '  + CRLF
				cAux += STR0038 + CRLF //' Dados Thread'
				cAux += ' --------------------'  + CRLF
				cAux += STR0039 + aInfo[nPos][1] + CRLF //' Usuario da Rede....: '
				cAux += STR0040 + aInfo[nPos][2] + CRLF //' Estacao............: '
				cAux += STR0041 + aInfo[nPos][5] + CRLF //' Programa Inicial...: '
				cAux += ' Environment........: ' + aInfo[nPos][6] + CRLF
				cAux += STR0042 + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), '' ), Chr( 10 ), '' ) )  + CRLF //' Conexao............: '
			EndIf
			cAux += Replicate( '-', 128 ) + CRLF
			cAux += CRLF

			cTexto := cAux + cTexto

			cFileLog := MemoWrite( CriaTrab( , .F. ) + '.log', cTexto )

			Define Font oFont Name 'Mono AS' Size 5, 12

			Define MsDialog oDlg Title STR0010 From 3, 0 to 340, 417 Pixel //"Atualiza็ใo Concluํda."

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
ฑฑบ Programa ณ FSAtuSX2 บ Autor ณ Microsiga          บ Data ณ  04/05/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX2 - Arquivos      ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX2 - V.3.5                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX2()

Local aEstrut   := {}
Local aSX2		:= {}
Local nI		:= 0					// Contador de Loop
Local nJ		:= 0					// Contador de Loop
Local cTexto    := STR0043 + CRLF + CRLF //Inicio da Atualizacao do SX2
Local cAlias := ''     					//Nome da tabela
Local cPath     := ''
Local cEmpr     := ''
Local cNome		:= ""					//String para nome da empresa e filial

aEstrut := { 'X2_CHAVE', 'X2_PATH', 'X2_ARQUIVO', 'X2_NOME', 'X2_NOMESPA', 'X2_NOMEENG', 'X2_DELET', ;
             'X2_MODO' , 'X2_TTS' , 'X2_ROTINA' , 'X2_PYME', 'X2_UNICO'  , 'X2_MODULO' }

dbSelectArea( 'SX2' )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )
cNome := Substr(SX2->X2_ARQUIVO,4,5)  

aAdd(aSX2,{	"AGI",; 								//Chave
			cPath,;									//Path
			"AGI"+cNome,;							//Nome do Arquivo
			"Grupos DAC (ACD)",;					//Nome Port
			"Grupos DAC (ACD)",;	 				//Nome Esp
			"ACD Group",;				 			//Nome Ing
			0,;										//Delete
			"E",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"S",;									//Pyme
			"AGI_FILIAL+AGI_COD",;					//Unico
			13})									//Modulo
			
aAdd(aSX2,{	"AGL",; 								//Chave
			cPath,;									//Path
			"AGL"+cNome,;							//Nome do Arquivo
			"Liga็๕es Anotadas",;					//Nome Port
			"Liga็๕es Anotadas",;	 				//Nome Esp
			"Liga็๕es Anotadas",;		 			//Nome Ing
			0,;										//Delete
			"C",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"S",;									//Pyme
			"AGL_FILIAL+AGL_ANOTAC",;				//Unico
			13})									//Modulo
			
For nI:= 1 To Len(aSX2)
	If !Empty(aSX2[nI][1])
		If !MsSeek(aSX2[nI,1])
			If !(aSX2[nI,1]$cAlias)
				cAlias += aSX2[nI,1]+"/"
			EndIf
			RecLock("SX2",.T.) //Adiciona registro
			For nJ:=1 To Len(aSX2[nI])
				If FieldPos(aEstrut[nJ]) > 0
					FieldPut(FieldPos(aEstrut[nJ]),aSX2[nI,nJ])
				EndIf
			Next nJ
			SX2->X2_PATH := cPath
			SX2->X2_ARQUIVO := aSX2[nI,1]+cNome
			dbCommit()
			MsUnLock()
		EndIf
	EndIf
Next nI

cTexto += CRLF + STR0046 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //Final da Atualizacao do SX2

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX3 บ Autor ณ Microsiga          บ Data ณ  28/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX3 - Campos        ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX3 - V.3.5                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX3()
Local aSX3      := {}
Local aEstrut   := {}
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )
Local cAlias    := ''
Local cAliasAtu := ''
Local cSeqAtu   := ''
Local nSeqAtu   := 0
Local cTexto    := STR0047 + CRLF + CRLF //'Inicio da Atualizacao do SX3'

aEstrut := { 'X3_ARQUIVO', 'X3_ORDEM'  , 'X3_CAMPO'  , 'X3_TIPO'   , 'X3_TAMANHO', 'X3_DECIMAL', ;
             'X3_TITULO' , 'X3_TITSPA' , 'X3_TITENG' , 'X3_DESCRIC', 'X3_DESCSPA', 'X3_DESCENG', ;
             'X3_PICTURE', 'X3_VALID'  , 'X3_USADO'  , 'X3_RELACAO', 'X3_F3'     , 'X3_NIVEL'  , ;
             'X3_RESERV' , 'X3_CHECK'  , 'X3_TRIGGER', 'X3_PROPRI' , 'X3_BROWSE' , 'X3_VISUAL' , ;
             'X3_CONTEXT', 'X3_OBRIGAT', 'X3_VLDUSER', 'X3_CBOX'   , 'X3_CBOXSPA', 'X3_CBOXENG', ;
             'X3_PICTVAR', 'X3_WHEN'   , 'X3_INIBRW' , 'X3_GRPSXG' , 'X3_FOLDER' , 'X3_PYME'   }

//
// Tabela AGI
//
aAdd( aSX3, { ;
	'AGI'																				, ; //X3_ARQUIVO
	'01'																				, ; //X3_ORDEM
	'AGI_FILIAL'																		, ; //X3_CAMPO
	'C'																					, ; //X3_TIPO
	2																					, ; //X3_TAMANHO
	0																					, ; //X3_DECIMAL
	'Filial'																			, ; //X3_TITULO
	'Filial'																			, ; //X3_TITSPA
	'Filial'															   				, ; //X3_TITENG
	'Filial do sistema'																	, ; //X3_DESCRIC
	'Filial do sistema'												   					, ; //X3_DESCSPA
	'Filial do sistema'																	, ; //X3_DESCENG
	''																					, ; //X3_PICTURE
	''																					, ; //X3_VALID
	X3_NAO_USADO																		, ; //X3_USADO
	''																					, ; //X3_RELACAO
	''																					, ; //X3_F3
	1																					, ; //X3_NIVEL
	Chr(254) + Chr(192)																	, ; //X3_RESERV
	''																					, ; //X3_CHECK
	''																					, ; //X3_TRIGGER
	'S'																					, ; //X3_PROPRI
	'N'																					, ; //X3_BROWSE
	'V'																					, ; //X3_VISUAL
	'R'																					, ; //X3_CONTEXT
	''																					, ; //X3_OBRIGAT
	''																					, ; //X3_VLDUSER
	''																					, ; //X3_CBOX
	''																					, ; //X3_CBOXSPA
	''																					, ; //X3_CBOXENG
	''																					, ; //X3_PICTVAR
	''																					, ; //X3_WHEN
	''																					, ; //X3_INIBRW
	'033'																				, ; //X3_GRPSXG
	''																	   				, ; //X3_FOLDER
	'S'																   					} ) //X3_PYME

aAdd( aSX3, { ;
	'AGI'																				, ; //X3_ARQUIVO
	'02'																				, ; //X3_ORDEM
	'AGI_COD'																			, ; //X3_CAMPO
	'C'																					, ; //X3_TIPO
	5																					, ; //X3_TAMANHO
	0																					, ; //X3_DECIMAL
	'Codigo DAC'																		, ; //X3_TITULO
	'Codigo DAC'																		, ; //X3_TITSPA
	'Codigo DAC'														   				, ; //X3_TITENG
	'Codigo tabela DAC'																	, ; //X3_DESCRIC
	'Codigo tabela DAC'													   				, ; //X3_DESCSPA
	'Codigo tabela DAC'																	, ; //X3_DESCENG
	'@!'			   																	, ; //X3_PICTURE
	'ExistChav("AGI",M->AGI_COD,1)'														, ; //X3_VALID
	X3_USADO_EMUSO																		, ; //X3_USADO
	''																					, ; //X3_RELACAO
	''																					, ; //X3_F3
	1																					, ; //X3_NIVEL
	Chr(254) + Chr(192)																	, ; //X3_RESERV
	''																					, ; //X3_CHECK
	''																					, ; //X3_TRIGGER
	'S'																					, ; //X3_PROPRI
	'S'																					, ; //X3_BROWSE
	'A'																					, ; //X3_VISUAL
	'R'																					, ; //X3_CONTEXT
	''																					, ; //X3_OBRIGAT
	''																					, ; //X3_VLDUSER
	''																					, ; //X3_CBOX
	''																					, ; //X3_CBOXSPA
	''																					, ; //X3_CBOXENG
	''																					, ; //X3_PICTVAR
	'INCLUI'																			, ; //X3_WHEN
	''																					, ; //X3_INIBRW
	''																					, ; //X3_GRPSXG
	''																	   				, ; //X3_FOLDER
	'S'																   					} ) //X3_PYME

aAdd( aSX3, { ;
	'AGI'																				, ; //X3_ARQUIVO
	'03'																				, ; //X3_ORDEM
	'AGI_NUM'																			, ; //X3_CAMPO
	'N'																					, ; //X3_TIPO
	6																					, ; //X3_TAMANHO
	0																					, ; //X3_DECIMAL
	'Numero DAC'																		, ; //X3_TITULO
	'Numero DAC'																		, ; //X3_TITSPA
	'Numero DAC'														   				, ; //X3_TITENG
	'Numero do Grupo DAC'																, ; //X3_DESCRIC
	'Numero do Grupo DAC'												   				, ; //X3_DESCSPA
	'Numero do Grupo DAC'																, ; //X3_DESCENG
	'999999'		   																	, ; //X3_PICTURE
	''																					, ; //X3_VALID
	X3_USADO_EMUSO																		, ; //X3_USADO
	''																					, ; //X3_RELACAO
	''																					, ; //X3_F3
	1																					, ; //X3_NIVEL
	Chr(254) + Chr(192)																	, ; //X3_RESERV
	''																					, ; //X3_CHECK
	''																					, ; //X3_TRIGGER
	'S'																					, ; //X3_PROPRI
	'S'																					, ; //X3_BROWSE
	'A'																					, ; //X3_VISUAL
	'R'																					, ; //X3_CONTEXT
	''																					, ; //X3_OBRIGAT
	''																					, ; //X3_VLDUSER
	''																					, ; //X3_CBOX
	''																					, ; //X3_CBOXSPA
	''																					, ; //X3_CBOXENG
	''																					, ; //X3_PICTVAR
	''																					, ; //X3_WHEN
	''																					, ; //X3_INIBRW
	''																					, ; //X3_GRPSXG
	''																	   				, ; //X3_FOLDER
	'S'																   					} ) //X3_PYME


aAdd( aSX3, { ;
	'AGI'																				, ; //X3_ARQUIVO
	'04'																				, ; //X3_ORDEM
	'AGI_DACNAM'																			, ; //X3_CAMPO
	'C'																					, ; //X3_TIPO
	30																					, ; //X3_TAMANHO
	0																					, ; //X3_DECIMAL
	'Nome Grupo'																		, ; //X3_TITULO
	'Nome Grupo'																		, ; //X3_TITSPA
	'Nome Grupo'														   				, ; //X3_TITENG
	'Nome do Grupo DAC'																	, ; //X3_DESCRIC
	'Nome do Grupo DAC'													   				, ; //X3_DESCSPA
	'Nome do Grupo DAC'																	, ; //X3_DESCENG
	'@!'			   																	, ; //X3_PICTURE
	''																					, ; //X3_VALID
	X3_USADO_EMUSO																		, ; //X3_USADO
	''																					, ; //X3_RELACAO
	''																					, ; //X3_F3
	1																					, ; //X3_NIVEL
	Chr(254) + Chr(192)																	, ; //X3_RESERV
	''																					, ; //X3_CHECK
	''																					, ; //X3_TRIGGER
	'S'																					, ; //X3_PROPRI
	'S'																					, ; //X3_BROWSE
	'A'																					, ; //X3_VISUAL
	'R'																					, ; //X3_CONTEXT
	''																					, ; //X3_OBRIGAT
	''																					, ; //X3_VLDUSER
	''																					, ; //X3_CBOX
	''																					, ; //X3_CBOXSPA
	''																					, ; //X3_CBOXENG
	''																					, ; //X3_PICTVAR
	''																					, ; //X3_WHEN
	''																					, ; //X3_INIBRW
	''																					, ; //X3_GRPSXG
	''																	   				, ; //X3_FOLDER
	'S'																   					} ) //X3_PYME
//
// Tabela AGL
//
aAdd( aSX3, { ;
	'AGL'																				, ; //X3_ARQUIVO
	'06'																				, ; //X3_ORDEM
	'AGL_OPNAME'																		, ; //X3_CAMPO
	'C'																					, ; //X3_TIPO
	50																					, ; //X3_TAMANHO
	0																					, ; //X3_DECIMAL
	'Nome Operador'																		, ; //X3_TITULO
	'Nome Operador'																		, ; //X3_TITSPA
	'Operator Name'														   				, ; //X3_TITENG
	'Nome do operador'																	, ; //X3_DESCRIC
	'Nombre del operador'												   				, ; //X3_DESCSPA
	'Operator Name'																		, ; //X3_DESCENG
	'@!'																				, ; //X3_PICTURE
	''																					, ; //X3_VALID
	X3_USADO_EMUSO																		, ; //X3_USADO
	'IIF(!INCLUI,POSICIONE("SU7",1,XFILIAL("SU7") +AGL->AGL_OPERAD, "U7_NOME")," ")'	, ; //X3_RELACAO
	''																					, ; //X3_F3
	1																					, ; //X3_NIVEL
	Chr(254) + Chr(192)																	, ; //X3_RESERV
	''																					, ; //X3_CHECK
	''																					, ; //X3_TRIGGER
	'S'																					, ; //X3_PROPRI
	'N'																					, ; //X3_BROWSE
	'V'																					, ; //X3_VISUAL
	'V'																					, ; //X3_CONTEXT
	''																					, ; //X3_OBRIGAT
	''																					, ; //X3_VLDUSER
	''																					, ; //X3_CBOX
	''																					, ; //X3_CBOXSPA
	''																					, ; //X3_CBOXENG
	''																					, ; //X3_PICTVAR
	''																					, ; //X3_WHEN
	'POSICIONE("SU7",1,XFILIAL("SU7") +AGL->AGL_OPERAD, "U7_NOME")'						, ; //X3_INIBRW
	''																					, ; //X3_GRPSXG
	''																	   				, ; //X3_FOLDER
	'S'																   					} ) //X3_PYME

aAdd( aSX3, { ;
	'AGL'																				, ; //X3_ARQUIVO
	'07'																				, ; //X3_ORDEM
	'AGL_GRUPO'																			, ; //X3_CAMPO
	'N'																					, ; //X3_TIPO
	6																					, ; //X3_TAMANHO
	0																					, ; //X3_DECIMAL
	'Grupo'																				, ; //X3_TITULO
	'Grupo'																				, ; //X3_TITSPA
	'Group'																   				, ; //X3_TITENG
	'Codigo do Grupo DAC'																, ; //X3_DESCRIC
	'Codigo del Grupo DAC'												   				, ; //X3_DESCSPA
	'ACD Group Code'																	, ; //X3_DESCENG
	''																					, ; //X3_PICTURE
	'NaoVazio() .And. ExistCpo("AGK")'													, ; //X3_VALID
	X3_USADO_EMUSO																		, ; //X3_USADO
	''																					, ; //X3_RELACAO
	''																					, ; //X3_F3
	1																					, ; //X3_NIVEL
	Chr(254) + Chr(192)																	, ; //X3_RESERV
	''																					, ; //X3_CHECK
	''																					, ; //X3_TRIGGER
	'S'																					, ; //X3_PROPRI
	'N'																					, ; //X3_BROWSE
	'A'																					, ; //X3_VISUAL
	'R'																					, ; //X3_CONTEXT
	''																					, ; //X3_OBRIGAT
	''																					, ; //X3_VLDUSER
	''																					, ; //X3_CBOX
	''																					, ; //X3_CBOXSPA
	''																					, ; //X3_CBOXENG
	''																					, ; //X3_PICTVAR
	''																					, ; //X3_WHEN
	''																					, ; //X3_INIBRW
	''																					, ; //X3_GRPSXG
	''																	   				, ; //X3_FOLDER
	'S'																   					} ) //X3_PYME
	
aAdd( aSX3, { ;
	'AGL'																				, ; //X3_ARQUIVO
	'09'																				, ; //X3_ORDEM
	'AGL_GRPNAM'																			, ; //X3_CAMPO
	'C'																					, ; //X3_TIPO
	30																					, ; //X3_TAMANHO
	0																					, ; //X3_DECIMAL
	'Nome Grupo'																		, ; //X3_TITULO
	'Nome Grupo'																		, ; //X3_TITSPA
	'Group Name'														   				, ; //X3_TITENG
	'Nome do Grupo DAC'																	, ; //X3_DESCRIC
	'Nombre del Grupo DAC'												   				, ; //X3_DESCSPA
	'ACD Group Name'																	, ; //X3_DESCENG
	''																					, ; //X3_PICTURE
	''																					, ; //X3_VALID
	X3_USADO_EMUSO																		, ; //X3_USADO
	'IIF(!INCLUI,POSICIONE("AGI",1,XFILIAL("AGI") +AGL->AGL_GRUPO,"AGI_DACNAM")," ")'	, ; //X3_RELACAO
	''																					, ; //X3_F3
	1																					, ; //X3_NIVEL
	Chr(254) + Chr(192)																	, ; //X3_RESERV
	''																					, ; //X3_CHECK
	''																					, ; //X3_TRIGGER
	'S'																					, ; //X3_PROPRI
	'N'																					, ; //X3_BROWSE
	'V'																					, ; //X3_VISUAL
	'V'																					, ; //X3_CONTEXT
	''																					, ; //X3_OBRIGAT
	''																					, ; //X3_VLDUSER
	''																					, ; //X3_CBOX
	''																					, ; //X3_CBOXSPA
	''																					, ; //X3_CBOXENG
	''																					, ; //X3_PICTVAR
	''																					, ; //X3_WHEN
	'POSICIONE("AGI",1,XFILIAL("AGI") +AGL->AGL_GRUPO,"AGI_DACNAM")'					, ; //X3_INIBRW
	''																					, ; //X3_GRPSXG
	''																	   				, ; //X3_FOLDER
	'S'																   					} ) //X3_PYME
	
aAdd( aSX3, { ;
	'AGL'																				, ; //X3_ARQUIVO
	'10'																				, ; //X3_ORDEM
	'AGL_MOTNAM'																		, ; //X3_CAMPO
	'C'																					, ; //X3_TIPO
	30																					, ; //X3_TAMANHO
	0																					, ; //X3_DECIMAL
	'Desc Motivo'																		, ; //X3_TITULO
	'Desc Motivo'																		, ; //X3_TITSPA
	'Desc Motivo'														   				, ; //X3_TITENG
	'Descricao do Motivo'																, ; //X3_DESCRIC
	'Descricion del motivo'												   				, ; //X3_DESCSPA
	'Descricao do motivo'																, ; //X3_DESCENG
	''																					, ; //X3_PICTURE
	''																					, ; //X3_VALID
	X3_USADO_EMUSO																		, ; //X3_USADO
	'IIF(!INCLUI,POSICIONE("AGK",1,XFILIAL("AGK") +AGK->AGK_MOTIVO,"AGK_DESCRI")," ")'	, ; //X3_RELACAO
	''																					, ; //X3_F3
	1																					, ; //X3_NIVEL
	Chr(254) + Chr(192)																	, ; //X3_RESERV
	''																					, ; //X3_CHECK
	''																					, ; //X3_TRIGGER
	'S'																					, ; //X3_PROPRI
	'N'																					, ; //X3_BROWSE
	'V'																					, ; //X3_VISUAL
	'V'																					, ; //X3_CONTEXT
	''																					, ; //X3_OBRIGAT
	''																					, ; //X3_VLDUSER
	''																					, ; //X3_CBOX
	''																					, ; //X3_CBOXSPA
	''																					, ; //X3_CBOXENG
	''																					, ; //X3_PICTVAR
	''																					, ; //X3_WHEN
	'IIF(!INCLUI,POSICIONE("AGK",1,XFILIAL("AGk") +AGk->AGK_MOTIVO,"AGK_DESCRI")," ")'	, ; //X3_INIBRW
	''																					, ; //X3_GRPSXG
	''																	   				, ; //X3_FOLDER
	'S'																   					} ) //X3_PYME
//
// Atualizando dicionแrio
//
aSort( aSX3,,, { |x,y| x[1]+x[2]+x[3] < y[1]+y[2]+y[3] } )

oProcess:SetRegua2( Len( aSX3 ) )

dbSelectArea( 'SX3' )
dbSetOrder( 2 )
cAliasAtu := ''

For nI := 1 To Len( aSX3 )

	SX3->( dbSetOrder( 2 ) )

	If !SX3->( dbSeek( PadR( aSX3[nI][3], nTamSeek ) ) )

		If !( aSX3[nI][1] $ cAlias )
			cAlias += aSX3[nI][1] + '/'
			aAdd( aArqUpd, aSX3[nI][1] )
		EndIf

		//
		// Busca ultima ocorrencia do alias
		//
		If ( aSX3[nI][1] <> cAliasAtu )
			cSeqAtu   := '00'
			cAliasAtu := aSX3[nI][1]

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

		cTexto += STR0048 + aSX3[nI][3] + CRLF //'Criado o campo '

	Else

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

				If ApMsgNoYes( STR0049 + aSX3[nI][3] + STR0050 + SX3->( FieldName( nJ ) ) + ; //'O campo ' ###' estแ com o '
					STR0051 + CRLF + ; //' com o conte๚do'
					'[' + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) ) + ']' + CRLF + ;
					STR0052 + CRLF + ; //'que serแ substituido pelo NOVO conte๚do'
					'[' + RTrim( AllToChar( aSX3[nI][nJ] ) ) + ']' + CRLF + ;
					STR0053, STR0054 ) //'Deseja substituir ? '###'Confirmar substitui็ใo de conte๚do'

					cTexto += STR0055 + aSX3[nI][3] + CRLF //'Alterado o campo '
					cTexto += '   ' + PadR( SX3->( FieldName( nJ ) ), 10 ) + ' '+STR0056+' [' + AllToChar( SX3->( FieldGet( nJ ) ) ) + ']' + CRLF //'de'
					cTexto += '            '+STR0057+' [' + AllToChar( aSX3[nI][nJ] )          + ']' + CRLF + CRLF //'para'

					RecLock( 'SX3', .F. )
					FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
					dbCommit()
					MsUnLock()

					If !( aSX3[nI][1] $ cAlias )
						cAlias += aSX3[nI][1] + '/'
						aAdd( aArqUpd, aSX3[nI][1] )
					EndIf

				EndIf

			EndIf

		Next

	EndIf

	oProcess:IncRegua2( STR0058 ) //'Atualizando Campos de Tabelas (SX3)...'

Next nI

cTexto += CRLF + STR0059 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da Atualizacao do SX3'

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSIX บ Autor ณ Microsiga          บ Data ณ  04/05/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SIX - Indices       ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSIX - V.3.5                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSIX()
Local cTexto    := STR0060 + CRLF + CRLF //'Inicio da Atualizacao do SIX'
Local cAlias    := ''
Local lDelInd   := .F.
Local aSIX      := {}
Local aEstrut   := {}
Local nI        := 0
Local nJ        := 0
Local lAlt      := .F.
Local cSeq      := ''

aEstrut := { 'INDICE' , 'ORDEM' , 'CHAVE', 'DESCRICAO', 'DESCSPA'  , ;
             'DESCENG', 'PROPRI', 'F3'   , 'NICKNAME' , 'SHOWPESQ' }

aAdd( aSIX, {'AGI','3','AGI_FILIAL+STR(AGI_NUM)','Numero Grp DAC','Numero Grp DAC','Numero Grp DAC','U','','','S'} )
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
		cTexto += STR0061 + aSIX[nI][1] + '/' + aSIX[nI][2] + ' - ' + aSIX[nI][3] + CRLF //'อndice criado '
	Else
		lDelInd := .F.
		If Upper(AllTrim(SIX->CHAVE)) <> Upper(AllTrim(aSIX[nI][3]))
			If Empty(aSIX[nI][9]) //Nickname em branco
				If ApMsgYesNo(STR0062 + aSIX[nI][1] + STR0063 + aSIX[nI][2] + STR0064 + SM0->M0_CODIGO + STR0065) //'O indice da tabela '###' definido como ordem '###' no UPDATE jแ existe no dicionario da empresa: '###' com uma CHAVE diferente da do UPDATE. Voc๊ confirma essa alteracao ? OBS: NAO FOI ESPECIFICADO UM NICKNAME PARA ESSE INDICE. PODEM OCORRER ERROS NA EXECUCAO DAS ROTINAS ENVOLVIDAS SE FOR CONFIRMADA ESSA OPCAO.'
					lDelInd := .T.
					RecLock( 'SIX', .F. )
				Else
					cTexto += STR0066 + aSIX[nI][1] + STR0067 + aSIX[nI][2] + STR0068 + aSIX[nI][3] + STR0069 + CRLF	 //'ATENCAO, o indice da tabela '###' ordem '###' com a expressao ' ###' nao foi atualizado pelo UPDATE.'
					Loop
				EndIf
			Else
				If ApMsgYesNo(STR0070 + aSIX[nI][1] + STR0071 + aSIX[nI][2] + STR0072 + SM0->M0_CODIGO + STR0073) //'O indice da tabela '###' definido como ordem ' ###' no UPDATE jแ existe no dicionario da empresa: '###' com uma CHAVE diferente da do UPDATE. Voc๊ confirma a numeracao automatica desse indice ? OBS: FOI ESPECIFICADO UM NICKNAME PARA ESSE INDICE.'
					//Pega a proxima sequencia de indice
					SIX->(dbGoTop())
					SIX->( dbSeek( aSIX[nI][1] ) )
					While SIX->(!Eof()) .And. SIX->INDICE == aSIX[nI][1]
						cSeq := SIX->ORDEM
						SIX->(dbSkip())
					EndDo
					cSeq := Soma1(cSeq)
					lDelInd := .F.
					
					aSIX[nI][2] := cSeq

					RecLock( 'SIX', .T. )
					lDelInd := .F.
					cTexto += STR0061 + aSIX[nI][1] + '/' + aSIX[nI][2] + ' - ' + aSIX[nI][3] + CRLF //'อndice criado '
				Else
					cTexto += STR0066 + aSIX[nI][1] + STR0067 + aSIX[nI][2] + STR0068 + aSIX[nI][3] + STR0074 + CRLF	//' nao foi atualizado pelo UPDATE.'
					Loop
				EndIf
			EndIf
		Else
			lDelInd := .T.
			cTexto += STR0075 + aSIX[nI][1] + '/' + aSIX[nI][2] + ' - ' + aSIX[nI][3] + CRLF //'อndice alterado '
			lAlt := .T.
		EndIf
	EndIf

	If StrTran( Upper( AllTrim( CHAVE )       ), ' ', '') <> ;
	   StrTran( Upper( AllTrim( aSIX[nI][3] ) ), ' ', '' )
		aAdd( aArqUpd, aSIX[nI][1] )

		If !( aSIX[nI][1] $ cAlias )
			cAlias += aSIX[nI][1] + '/'
		EndIf

		For nJ := 1 To Len( aSIX[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

		If lDelInd
			TcInternal( 60, RetSqlName( aSIX[nI][1] ) + '|' + RetSqlName( aSIX[nI][1] ) + aSIX[nI][2] ) // Exclui sem precisar baixar o TOP
		EndIf

	EndIf

	oProcess:IncRegua2( STR0076 ) //'Atualizando ํndices...'

Next nI

cTexto += CRLF + CRLF + STR0077 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da Atualizacao do SIX'

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX6 บ Autor ณ Microsiga          บ Data ณ  28/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX6 - Parโmetros    ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX6 - V.3.5                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX6()

Local aEstrut   := {}



Local cTexto    := STR0078 + CRLF + CRLF //'Inicio da Atualizacao do SX6'



aEstrut := { 'X6_FIL'    , 'X6_VAR'  , 'X6_TIPO'   , 'X6_DESCRIC', 'X6_DSCSPA' , 'X6_DSCENG' , 'X6_DESC1'  , 'X6_DSCSPA1',;
             'X6_DSCENG1', 'X6_DESC2', 'X6_DSCSPA2', 'X6_DSCENG2', 'X6_CONTEUD', 'X6_CONTSPA', 'X6_CONTENG', 'X6_PROPRI' }

cTexto += CRLF + STR0079 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da Atualizacao do SX6'

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX7 บ Autor ณ Microsiga          บ Data ณ  28/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX7 - Gatilhos      ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX7 - V.3.5                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX7()

Local aEstrut   := {}
Local cTexto    := STR0080 + CRLF + CRLF //Inicio da Atualizacao do SX7

aEstrut := { 'X7_CAMPO', 'X7_SEQUENC', 'X7_REGRA', 'X7_CDOMIN', 'X7_TIPO', 'X7_SEEK', ;
             'X7_ALIAS', 'X7_ORDEM'  , 'X7_CHAVE', 'X7_PROPRI', 'X7_CONDIC' }

cTexto += CRLF + STR0084 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da Atualizacao do SX7'

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSXA บ Autor ณ Microsiga          บ Data ณ  28/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SXA - Pastas        ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSXA - V.3.5                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSXA()

Local aEstrut   := {}



Local cTexto    :=STR0085 + CRLF + CRLF // 'Inicio da Atualizacao do SXA'

aEstrut := { 'XA_ALIAS', 'XA_ORDEM', 'XA_DESCRIC', 'XA_DESCSPA', 'XA_DESCENG', 'XA_PROPRI' }

cTexto += CRLF + STR0086 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da Atualizacao do SXA'

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSXB บ Autor ณ Microsiga          บ Data ณ  28/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SXB - Consultas Pad ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSXB - V.3.5                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSXB()
Local aSXB      := {}
Local aEstrut   := {}
Local nI        := 0
Local nJ        := 0
Local cAlias    := STR0101 + CRLF + CRLF //'Inicio da Atualizacao do SXB'
Local cTexto    := ''

aEstrut := { 'XB_ALIAS',  'XB_TIPO'   , 'XB_SEQ'    , 'XB_COLUNA' , ;
             'XB_DESCRI', 'XB_DESCSPA', 'XB_DESCENG', 'XB_CONTEM' }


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
				cTexto += STR0102 + aSXB[nI][1] + CRLF //'Foi incluํda a consulta padrใo '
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
					StrTran( AllToChar( SXB->( FieldGet( nJ ) )  ), ' ', '' ) <> ;
					StrTran( AllToChar( aSXB[nI][nJ]             ), ' ', '' )

					If ApMsgNoyes( STR0103 + aSXB[nI][1] + STR0104 + SXB->( FieldName( nJ ) ) + ;
					STR0105 + CRLF + ;
					'[' + RTrim( AllToChar( SXB->( FieldGet( nJ ) ) ) ) + ']' + CRLF + ;
					STR0106 + CRLF + ;
					'[' + RTrim( AllToChar( aSXB[nI][nJ] ) ) + ']' + CRLF +;
					STR0107, STR0108)

						RecLock( 'SXB', .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
						dbCommit()
						MsUnLock()

						If !( aSXB[nI][1] $ cAlias )
							cAlias += aSXB[nI][1] + '/'
							cTexto += STR0109 + aSXB[nI][1] + CRLF
						EndIf

					EndIf

				EndIf

			Next

		EndIf

	EndIf

	oProcess:IncRegua2( STR0110 ) //'Atualizando Consultas Padroes (SXB)...'

Next nI

cTexto += CRLF + STR0087 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX5 บ Autor ณ Microsiga          บ Data ณ  28/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX5 - Indices       ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX5 - V.3.5                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX5()
Local cTexto    := STR0088 + CRLF + CRLF //'Inicio Atualizacao SX5'
Local cAlias    := ''
Local aSX5      := {}
Local aEstrut   := {}
Local nI        := 0
Local nJ        := 0

aEstrut := { 'X5_FILIAL', 'X5_TABELA', 'X5_CHAVE', 'X5_DESCRI', 'X5_DESCSPA', 'X5_DESCENG' }

//
// Atualizando dicionแrio
//
oProcess:SetRegua2( Len( aSX5 ) )

dbSelectArea( 'SX5' )
SX5->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX5 )

	oProcess:IncRegua2( STR0089 ) //'Atualizando tabelas...'

	If !SX5->( dbSeek( aSX5[nI][1] + aSX5[nI][2] + aSX5[nI][3]) )
		cTexto += STR0090   + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + '/' + aSX5[nI][3] + CRLF //'Item da tabela criado. Tabela '
		RecLock( 'SX5', .T. )
	Else
		cTexto += STR0091 + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + '/' + aSX5[nI][3] + CRLF //'Item da tabela alterado. Tabela '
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

cTexto += CRLF + STR0092 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da Atualizacao do SX5'

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSX9 บ Autor ณ Microsiga          บ Data ณ  28/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX9 - Relacionament ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSX9 - V.3.5                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FSAtuSX9()

Local aEstrut   := {}




Local cTexto    := STR0093 + CRLF + CRLF //'Inicio da Atualizacao do SX9'

aEstrut := { 'X9_DOM'   , 'X9_IDENT'  , 'X9_CDOM'   , 'X9_EXPDOM', 'X9_EXPCDOM' ,'X9_PROPRI', ;
             'X9_LIGDOM', 'X9_LIGCDOM', 'X9_CONDSQL', 'X9_USEFIL', 'X9_ENABLE' }

cTexto += CRLF + STR0094 + CRLF + Replicate( '-', 128 ) + CRLF + CRLF //'Final da Atualizacao do SX9'

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณUpdSX1       บAutor  ณ Vendas CRM      บ Data ณ  27/12/06   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria as perguntas no dicionแrio de dados.                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function UpdSX1()
	Local aPHelpPor := {}

	PutSx1("TMKR050","01","Filial De:","Filial De:","Filial De:","mv_ch01","C",08,0,1,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",{"Filial inicial a ser selecionada"},{},{}) //"Filial De:"
	PutSx1("TMKR050","02","Filial At้:","Filial At้:","Filial At้:","mv_ch02","C",08,0,1,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",{"Filial final a ser selecionada"},{},{}) //"Filail At้:"
	PutSx1("TMKR050","03","Data de:","Data de:","Data de:","mv_ch03","D",08,0,1,"G","","","","","mv_par03","","","","01/11/10","","","","","","","","","","","","",{"Data inicial a ser selecionada"},{},{}) //Data De:"
	PutSx1("TMKR050","04","Data At้:","Data At้:","Data At้:","mv_ch04","D",08,0,1,"G","","","","","mv_par04","","","","31/12/10","","","","","","","","","","","","",{"Data final a ser selecionada"},{},{}) //"Data At้:"
	PutSx1("TMKR050","05","Operador de:","Operador de:","Operador de:","mv_ch05","C",08,0,1,"G","","SU7","","","mv_par05","","","","","","","","","","","","","","","","",{"Codigo inicial do operador a ser selecionado"},{},{}) //"Operador De:"
	PutSx1("TMKR050","06","Operador At้:","Operador At้:","Operador At้:","mv_ch06","C",08,0,1,"G","","SU7","","","mv_par06","","","","zzzzzz","","","","","","","","","","","","",{"Codigo final do operador a ser selecionado"},{},{}) //"Operador At้:"
	PutSx1("TMKR050","07","Grupo DAC:","Grupo DAC:","Grupo DAC:","mv_ch07","C",50,0,1,"R","","AGI","","","mv_par07","","","","AGL.AGL_GRUPO","","","","","","","","","","","","",{"Codigo do grupo DAC inicial a ser selecionado"},{},{}) //Grupo DAC:"
	PutSx1("TMKR050","08","Motivo de:","Motivo de:","Motivo de:","mv_ch09","C",08,0,1,"G","","AGK","","","mv_par09","","","","","","","","","","","","","","","","",{"Codigo inicial do motivo a ser selecionado"},{},{}) //Motivo De:"
	PutSx1("TMKR050","09","Motivo At้:","Motivo At้:","Motivo At้:","mv_ch10","C",08,0,1,"G","","AGK","","","mv_par10","","","","zzzzzz","","","","","","","","","","","","",{"Codigo final do motivo a ser selecionado"},{},{}) //"Motivo At้:"
	PutSx1("TMKR050","10","Tipo de relat๓rio:","Tipo de relat๓rio:","Tipo de relat๓rio:","mv_ch11","N",1,0,1,"C","","","","","mv_par11","Analํtico","Analํtico","Analํtico","","Sint้tico","Sint้tico","Sint้tico","","","","","","","","","",{"Relat๓rio analitico exibe todos os registros selecioandos.","Relat๓rios sint้ticos agrupam os registros selecionados"},{},{}) //"Analํtico" //"Sint้tico"
	PutSx1("TMKR050","11","Agrupar por:","Agrupar por:","Agrupar por:","mv_ch12","N",1,0,1,"C","","","","","mv_par12","Grupo DAC","Grupo DAC","ACD Group","","Operador","Operador","Operator","","","","","","","","","",{"Agrupa os registros por Grupos ou Operadores"},{},{}) //"Agrupar por:"
	
	aPHelpPor := { "Filial inicial." }
	PutHelp(".TMKR050901.",aPHelpPor,aPHelpPor,aPHelpPor,.T.)	
	aPHelpPor := { "Filial final." }
	PutHelp(".TMKR050902.",aPHelpPor,aPHelpPor,aPHelpPor,.T.)		
	aPHelpPor := { "Data inicial." }
	PutHelp(".TMKR050903.",aPHelpPor,aPHelpPor,aPHelpPor,.T.)	
	aPHelpPor := { "Data final." }
	PutHelp(".TMKR050904.",aPHelpPor,aPHelpPor,aPHelpPor,.T.)		
	aPHelpPor := { "Operador inicial." }
	PutHelp(".TMKR050905.",aPHelpPor,aPHelpPor,aPHelpPor,.T.)	
	aPHelpPor := { "Operador final." }
	PutHelp(".TMKR050906.",aPHelpPor,aPHelpPor,aPHelpPor,.T.)
	aPHelpPor := { "Grupo DAC." }
	PutHelp(".TMKR050907.",aPHelpPor,aPHelpPor,aPHelpPor,.T.)	
	aPHelpPor := { "Motivo inicial." }
	PutHelp(".TMKR050908.",aPHelpPor,aPHelpPor,aPHelpPor,.T.)	
	aPHelpPor := { "Motivo final." }
	PutHelp(".TMKR050909.",aPHelpPor,aPHelpPor,aPHelpPor,.T.)		
	aPHelpPor := { "Indica se serแ um relat๓rio analํtico ou sint้tico. O relat๓rio analํtico nใo leva em considera็ใo o agrupamento (Pergunta 11)." }
	PutHelp(".TMKR050910.",aPHelpPor,aPHelpPor,aPHelpPor,.T.)	
	aPHelpPor := { "Agrupamento utilizado pelo relat๓rio sint้tico." }
	PutHelp(".TMKR050911.",aPHelpPor,aPHelpPor,aPHelpPor,.T.)		
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ MyOpenSM บ Autor ณ Microsiga          บ Data ณ  13/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento abertura do SM0 modo exclusivo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ MyOpenSM - V.3.5                                           ณฑฑ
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