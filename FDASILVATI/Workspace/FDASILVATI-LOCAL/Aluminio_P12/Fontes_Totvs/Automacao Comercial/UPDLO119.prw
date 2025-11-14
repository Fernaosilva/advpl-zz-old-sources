#INCLUDE "UPDLO119.CH"
#INCLUDE "PROTHEUS.CH"
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ UPDLO119 ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  20/08/2013 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de update dos dicion·rios para compatibilizaÁ„o     ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ UPDLO119   - Gerado por EXPORDIC / Upd. V.4.10.7 EFS       ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
User Function UPDLO119( cEmpAmb, cFilAmb )

Local   aSay      := {}  // Mensagens de Tela Inicial
Local   aButton   := {}  // Botoes Tela Inicial
Local   aMarcadas := {}  // Filiais
Local   cTitulo   := STR0001 //"ATUALIZA«√O DE DICION¡RIOS E TABELAS"
Local   cDesc1    := STR0002 //"Esta rotina tem como funÁ„o fazer  a atualizaÁ„o  dos dicion·rios do Sistema ( SX?/SIX )"
Local   cDesc2    := STR0003 //"para a nova funcionalidade do SIGALOJA/SIGAFRT: Garantia Estendida."
Local   cDesc3    := STR0004 //"Este processo deve ser executado em modo EXCLUSIVO, ou seja n„o podem haver outros"
Local   cDesc4    := STR0005 //"usu·rios  ou  jobs utilizando  o sistema.  … extremamente recomendavÈl  que  se  faÁa um"
Local   cDesc5    := STR0006 //"BACKUP  dos DICION¡RIOS  e da  BASE DE DADOS antes desta atualizaÁ„o. "
Local   cDesc6    := ""
Local   cDesc7    := ""
Local   lOk       := .F.
Local   lAuto     := ( cEmpAmb <> NIL .or. cFilAmb <> NIL )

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
		If lAuto .OR. MsgNoYes( STR0007, cTitulo )  //"Confirma a atualizaÁ„o dos dicion·rios ?"
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, STR0008, STR0009, .F. )  //"Atualizando"###"Aguarde, atualizando ..."
			oProcess:Activate()

		If lAuto
			If lOk
				MsgStop( STR0010, "UPDLO119" )  //"AtualizaÁ„o Realizada."
				dbCloseAll()
			Else
				MsgStop( STR0011, "UPDLO119" )  //"AtualizaÁ„o n„o Realizada."
				dbCloseAll()
			EndIf
		Else
			If lOk
				Final(STR0012 )  //"AtualizaÁ„o ConcluÌda."
			Else
				Final( STR0011 )  //"AtualizaÁ„o n„o Realizada."
			EndIf
		EndIf

		Else
			MsgStop(STR0011, "UPDLO119" )  //"AtualizaÁ„o n„o Realizada."

		EndIf

	Else
		MsgStop( STR0011, "UPDLO119" )  //"AtualizaÁ„o n„o Realizada."

	EndIf

EndIf
Return NIL

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ FSTProc  ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  30/07/2013 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravaÁ„o dos arquivos           ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSTProc    - Gerado por EXPORDIC / Upd. V.4.10.7 EFS       ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FSTProc( lEnd, aMarcadas )
Local   aInfo     := {} // Informacao do Usuario
Local   aRecnoSM0 := {} // Registros da SM0
Local   cAux      := "" // Grava mensagem do log
Local   cFile     := "" // Arquivo do Log
Local   cFileLog  := "" // Arquivo do log
Local   cMask     := STR0013 + "(*.TXT)|*.txt|"  //"Arquivos Texto"
Local   cTCBuild  := "TCGetBuild" //
Local   cTexto    := "" // Texto do Log
Local   cTopBuild := "" // Versao da Build
Local   lOpen     := .F. // Verifica se pode abrir determinados arquivos
Local   lRet      := .T. // Verificacao de Retorno
Local   nI        := 0   //  Contador
Local   nPos      := 0   //  Posicao no ascan
Local   nRecno    := 0   //  numero de registros
Local   nX        := 0   //  contador
Local   oDlg      := NIL //  Objeto da Dialog
Local   oFont     := NIL //  Objeto do Fonte
Local   oMemo     := NIL //  Objeto campo memo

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
				MsgStop(STR0014+ aRecnoSM0[nI][2] + STR0015 ) //"AtualizaÁ„o da empresa "###" n„o efetuada."
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += STR0016 + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF  //"Empresa : "

			oProcess:SetRegua1( 8 )

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Atualiza o dicion·rio SX2         ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			oProcess:IncRegua1( STR0017 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )  //"Dicion·rio de arquivos"
			FSAtuSX2( @cTexto )

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Atualiza o dicion·rio SX3         ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			FSAtuSX3( @cTexto )

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Atualiza o dicion·rio SIX         ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			oProcess:IncRegua1(STR0018+ " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicion·rio de Ìndices"
			FSAtuSIX( @cTexto )

			oProcess:IncRegua1( STR0019 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )  //"Dicion·rio de dados"
			oProcess:IncRegua2( STR0020 )  //"Atualizando campos/Ìndices"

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
					MsgStop( STR0021 + aArqUpd[nX] + STR0022, STR0023 ) //"Ocorreu um erro desconhecido durante a atualizaÁ„o da tabela : "###". Verifique a integridade do dicion·rio e da tabela."###"ATEN«√O"
					cTexto += STR0024 + aArqUpd[nX] + CRLF  //"Ocorreu um erro desconhecido durante a atualizaÁ„o da estrutura da tabela : "
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Atualiza o dicion·rio SX6         ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			oProcess:IncRegua1( STR0025 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicion·rio de par‚metros"
			FSAtuSX6( @cTexto )

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Atualiza o dicion·rio SXB         ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			oProcess:IncRegua1( STR0026 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )  //"Dicion·rio de consultas padr„o"
			FSAtuSXB( @cTexto )

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Atualiza o dicion·rio SX9         ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			oProcess:IncRegua1( STR0027 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )  //"Dicion·rio de relacionamentos"
			FSAtuSX9( @cTexto )

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Atualiza o dicion·rio SX1         ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			oProcess:IncRegua1( STR0028 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )  //"Dicion·rio de perguntas"
			FSAtuSX1( @cTexto )

			//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
			//≥Atualiza os helps                 ≥
			//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ
			oProcess:IncRegua1( STR0029 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )  //"Helps de Campo"
			FSAtuHlp( @cTexto )
			FSAtuHlpX1( @cTexto )             

			RpcClearEnv()

		Next nI

		If MyOpenSm0(.T.)

			cAux += Replicate( "-", 128 ) + CRLF
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += STR0030 + CRLF  //"LOG DA ATUALIZACAO DOS DICION¡RIOS"
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF
			cAux += STR0031 + CRLF  //" Dados Ambiente"
			cAux += " --------------------"  + CRLF
			cAux += STR0032 + cEmpAnt + "/" + cFilAnt  + CRLF  //" Empresa / Filial...: "
			cAux += STR0033 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF  //" Nome Empresa.......: "
			cAux += STR0034 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF  //" Nome Filial........: "
			cAux += STR0035 + DtoC( dDataBase )  + CRLF  //" DataBase...........: "
			cAux += STR0036 + DtoC( Date() )  + " / " + Time()  + CRLF  //" Environment........: "
			cAux += STR0036 + GetEnvServer()  + CRLF  //" Environment........: "
			cAux += STR0037 + GetSrvProfString( "StartPath", "" )  + CRLF  //" StartPath..........: "
			cAux += STR0038 + GetSrvProfString( "RootPath" , "" )  + CRLF  //" RootPath...........: "
			cAux += STR0039 + GetVersao(.T.)  + CRLF  //" Versao.............: "
			cAux += STR0040 + __cUserId + " " +  cUserName + CRLF  //" Usuario TOTVS .....: "
			cAux += STR0041 + GetComputerName() + CRLF  //" Computer Name......: "

			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				cAux += " "  + CRLF
				cAux += STR0042 + CRLF //" Dados Thread" //" Dados Thread"
				cAux += " --------------------"  + CRLF
				cAux += STR0043 + aInfo[nPos][1] + CRLF  //" Usuario da Rede....: "
				cAux += STR0044 + aInfo[nPos][2] + CRLF  //" Estacao............: "
				cAux += STR0045 + aInfo[nPos][5] + CRLF  //" Programa Inicial...: "
				cAux += STR0036 + aInfo[nPos][6] + CRLF  //" Environment........: "
				cAux += STR0046 + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) )  + CRLF  //" Conexao............: "
			EndIf
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF

			cTexto := cAux + cTexto + CRLF

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += STR0047 + DtoC( Date() ) + " / " + Time()  + CRLF  //" Data / Hora Final.: "
			cTexto += Replicate( "-", 128 ) + CRLF

			cFileLog := MemoWrite( CriaTrab( , .F. ) + ".log", cTexto )

			Define Font oFont Name "Mono AS" Size 5, 12

			Define MsDialog oDlg Title STR0048 From 3, 0 to 340, 417 Pixel  //"Atualizacao concluida."

			@ 5, 5 Get oMemo Var cTexto Memo Size 200, 145 Of oDlg Pixel
			oMemo:bRClicked := { || AllwaysTrue() }
			oMemo:oFont     := oFont

			Define SButton From 153, 175 Type  1 Action oDlg:End() Enable Of oDlg Pixel 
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
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ FSAtuSX2 ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  30/07/2013 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravacao do SX2 - Arquivos      ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSAtuSX2   - Gerado por EXPORDIC / Upd. V.4.10.7 EFS       ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FSAtuSX2( cTexto )
Local aEstrut   := {} // Vetor com a estrututa de dados
Local aSX2      := {} // Vetor com a Estrutura do SX2
Local cAlias    := "" // Alias 
Local cEmpr     := "" // Empresa
Local cPath     := "" // Caminho do SX2
Local nI        := 0  // Contador
Local nJ        := 0  // Contador

cTexto  += STR0049 + " SX2" + CRLF + CRLF  //"Inicio da Atualizacao"

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"  , "X2_NOMESPA", "X2_NOMEENG", ;
             "X2_DELET"  , "X2_MODO"   , "X2_TTS"    , "X2_ROTINA", "X2_PYME"   , "X2_UNICO"  , ;
             "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )
//
// Tabela MFQ
//
aAdd( aSX2, {'MFQ',cPath,'MFQ'+cEmpr,STR0113,STR0113,STR0113,0,'E','','','','','E','E',0} ) //'TIPO DE EVENTOS'
//
// Tabela MFP
//
aAdd( aSX2, {'MFP',cPath,'MFP'+cEmpr,STR0114,STR0114,STR0114,0,'E','','','','','E','E',0} ) //'EVENTOS'
//
// Tabela MFR
//
aAdd( aSX2, {'MFR',cPath,'MFR'+cEmpr,STR0115,STR0115,STR0115,0,'E','','','','','E','E',0} ) //'FILTRO DE EVENTO'


//
// Atualizando dicion·rio
//
oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( "SX2" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	oProcess:IncRegua2( STR0050 ) //"Atualizando Arquivos (SX2)..."

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + "/"
			cTexto += STR0051 + aSX2[nI][1] + CRLF //"Foi incluÌda a tabela "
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
					cTexto += STR0052 + aSX2[nI][1] + CRLF //"Foi alterada chave unica da tabela "
				Else
					cTexto += STR0231 + aSX2[nI][1] + CRLF //"Foi criada   chave unica da tabela "
				EndIf
			EndIf  
		#ENDIF

	EndIf

Next nI

cTexto += CRLF + STR0053 + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"

Return aClone( aSX2 )

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ FSAtuSX3 ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  30/07/2013 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravacao do SX3 - Campos        ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSAtuSX3   - Gerado por EXPORDIC / Upd. V.4.10.7 EFS       ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FSAtuSX3( cTexto )
Local aEstrut   := {} // Vetor com a Estrutura
Local aSX3      := {} // Estrutura do SX3
Local cAlias    := "" // Alias
Local cAliasAtu := "" // Alias 
Local cMsg      := "" // Mensagem
Local cSeqAtu   := "" // Sequencia
Local lTodosNao := .F. // Verificacao de todos
Local lTodosSim := .F. // Verificacao de todos 
Local nI        := 0 // Contador
Local nJ        := 0 // Contador
Local nOpcA     := 0 // opcoes
Local nPosArq   := 0 // posicao no arquivo
Local nPosCpo   := 0 // posicao no arquivo
Local nPosOrd   := 0 // posicao no arquivo
Local nPosSXG   := 0 // posicao no arquivo
Local nPosTam   := 0 // posicao no arquivo
Local nSeqAtu   := 0 // posicao no arquivo
Local nTamSeek  := Len( SX3->X3_CAMPO ) // tamanho do campo
Local aHelpPor  := {} // Help Portugues
Local aHelpEng  := {} // Help Ingles
Local aHelpSpa  := {} // Help Espanhol  

cTexto  += STR0049 + " SX3" + CRLF + CRLF //"Inicio da Atualizacao" //"Inicio da Atualizacao"

aEstrut := { "X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", ;
             "X3_TITULO" , "X3_TITSPA" , "X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", ;
             "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  , ;
             "X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" , ;
             "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", ;
             "X3_PICTVAR", "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"   }
//
// Tabela MFP
//
aAdd( aSX3, {'MFP','01','MFP_FILIAL','C',2,0,STR0116,STR0116,STR0116,STR0119,STR0119,STR0119,'@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(192),'','','S','N','A','R','','','','','','','','','033','',''} ) //'Filial'###'Filial do Sistema'
aAdd( aSX3, {'MFP','02','MFP_CODEVE','C',10,0,STR0121,STR0121,STR0121,STR0121,STR0121,STR0121,'','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GETSXENUM("MFP","MFP_CODEVE")','',0,	Chr(254) + Chr(192),'','','S','S','V','R','Ä','','','','','','','','','',''} ) //'Codigo Event'
aAdd( aSX3, {'MFP','03','MFP_DESCR','C',50,0,STR0122,STR0122,STR0122,STR0117,STR0117,STR0117,'@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','S','A','R','Ä','','','','','','','','','',''} ) //'Descr Evento'###'DescriÁ„o do Evento'
aAdd( aSX3, {'MFP','04','MFP_TIPEVE','C',6,0,STR0123,STR0123,STR0123,STR0123,STR0123,STR0123,'','ExistCpo("MFQ",M->MFP_TIPEVE) .and. LOJA7031A()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','MFQ',0,	Chr(254) + Chr(192),'','','S','S','A','R','Ä','','','','','','','','','',''} ) //'Tipo Evento'
aAdd( aSX3, {'MFP','05','MFP_DESTEV','C',30,0,STR0124,STR0124,STR0124,STR0125,STR0125,STR0125,'','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','S','V','V','','','','','','','','','','',''} ) //'Descr Tp Eve'###'DescriÁ„o Tipo de Evento'
aAdd( aSX3, {'MFP','06','MFP_LINK','C',100,0,STR0126,STR0126,STR0126,STR0127,STR0127,STR0127,'@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','N','A','R','','','','','','','','','','',''} ) //'Link'###'Link Relacionado'
aAdd( aSX3, {'MFP','07','MFP_OBS','C',250,0,STR0128,STR0128,STR0128,STR0128,STR0128,STR0128,'@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','N','A','R','','','','','','','','','','',''} ) //'ObservaÁ„o'
aAdd( aSX3, {'MFP','08','MFP_DTINI','D',8,0,STR0129,STR0129,STR0129,STR0130,STR0130,STR0130,'','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','S','A','R','Ä','','','','','','','','','',''} ) //'Inicio Event'###'Inicio Evento'
aAdd( aSX3, {'MFP','09','MFP_DTFIM','D',8,0,STR0131,STR0131,STR0131,STR0132,STR0132,STR0132,'','M->MFP_DTFIM >= M->MFP_DTINI',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','S','A','R','Ä','','','','','','','','','',''} ) //'Fim Evento'###'Fim do Evento'
aAdd( aSX3, {'MFP','10','MFP_AVSTER','L',1,0,STR0133,STR0133,STR0133,STR0134,STR0134,STR0134,'','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'.F.','',0,	Chr(254) + Chr(192),'','','S','N','A','R','','','','','','','','','','',''} ) //'Avisa Termin'###'Avisa TÈrmino'
aAdd( aSX3, {'MFP','11','MFP_DANTEC','N',2,0,STR0135,STR0135,STR0135,STR0136,STR0136,STR0136,'99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','N','A','R','','','','','','','','','','',''} ) //'Dias Anteced'###'Dias AntecedÍncia Aviso'
aAdd( aSX3, {'MFP','12','MFP_IMPPRV','C',1,0,STR0137,STR0137,STR0137,STR0137,STR0137,STR0137,'','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','N','A','R','','','1=Percentual;2=Absoluto','','','','','','','',''} ) //'Tipo Impacto'
aAdd( aSX3, {'MFP','13','MFP_IMPPAB','N',8,2,STR0138,STR0138,STR0138,STR0215,STR0215,STR0215,'@E 99,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','N','A','R','','','','','','','','','','',''} ) //'Imp Previsto'###'Impacto Previsto'
aAdd( aSX3, {'MFP','14','MFP_IMPPPC','N',8,2,STR0139,STR0139,STR0139,STR0139,STR0139,STR0139,'@E 99,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','N','A','R','','','','','','','','','','',''} ) //'Impacto Real'
aAdd( aSX3, {'MFP','15','MFP_IMPPLN','L',1,0,STR0140,STR0140,STR0140,STR0141,STR0141,STR0141,'','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'.F.','',0,	Chr(254) + Chr(192),'','','S','N','A','R','','','','','','','','','','',''} ) //'Imp Planejam'###'Impacto Planejamento'
aAdd( aSX3, {'MFP','16','MFP_IMPREP','L',1,0,STR0142,STR0142,STR0142,STR0143,STR0143,STR0143,'','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'.F.','',0,	Chr(254) + Chr(192),'','','S','N','A','R','','','','','','','','','','',''} ) //'Imp Reposic.'###'Impacto ReposiÁ„o'
aAdd( aSX3, {'MFP','17','MFP_DRPEXP','C',8,0,STR0144,STR0144,STR0144,STR0145,STR0145,STR0145,'','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',9,	Chr(254) + Chr(192),'','','S','N','V','R','','','','','','','','','','',''} ) ////'Ident.Exp.'###'Ident.Exp.Dados'
//
// Tabela MFQ
//
aAdd( aSX3, {'MFQ','01','MFQ_FILIAL','C',2,0,STR0116,STR0116,STR0116,STR0119,STR0119,STR0119,'@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(192),'','','S','N','','','','','','','','','','','033','',''} ) //'Filial'###'Filial do Sistema'
aAdd( aSX3, {'MFQ','02','MFQ_CODIGO','C',6,0,STR0146,STR0146,STR0146,STR0146,STR0146,STR0146,'','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'GETSXENUM("MFQ","MFQ_CODIGO")','',0,	Chr(254) + Chr(192),'','','S','S','V','R','Ä','','','','','','','','','',''} ) //'CÛdigo'
aAdd( aSX3, {'MFQ','03','MFQ_DESCR','C',30,0,STR0147,STR0147,STR0147,STR0147,STR0147,STR0147,'@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','S','A','R','','','','','','','','','','',''} ) //'DescriÁ„o'
//
// Tabela MFR
//
aAdd( aSX3, {'MFR','01','MFR_FILIAL','C',2,0,STR0116,STR0116,STR0116,STR0119,STR0119,STR0119,'@!','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128),'','',1,	Chr(254) + Chr(192),'','','S','N','','','','','','','','','','','033','',''} ) //'Filial'###'Filial do Sistema'
aAdd( aSX3, {'MFR','02','MFR_CODEVE','C',10,0,STR0148,STR0148,STR0148,STR0149,STR0149,STR0149,'','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','N','V','R','','','','','','','','','','',''} ) //'Cod. Evento'###'CÛdigo do Evento'
aAdd( aSX3, {'MFR','03','MFR_TIPO','C',1,0,STR0150,STR0150,STR0150,STR0150,STR0150,STR0150,'','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','S','A','R','Ä','','','','','','','','','',''} ) //'Tipo'
aAdd( aSX3, {'MFR','04','MFR_ITEM','C',3,0,STR0151,STR0151,STR0151,STR0151,STR0151,STR0151,'','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','S','A','R','','','','','','','','','','',''} ) //'Item Filtro'
aAdd( aSX3, {'MFR','05','MFR_PRODUT','C',30,0,STR0152,STR0152,STR0152,STR0153,STR0153,STR0153,'','LOJA7031A()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','SB1',0,	Chr(254) + Chr(192),'','','S','S','A','R','','','','','','','','','','',''} ) //'Produto'###'CÛdigo do Produto'
aAdd( aSX3, {'MFR','06','MFR_DESPRO','C',30,0,STR0147,STR0147,STR0147,STR0147,STR0147,STR0147,'','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'LOJA7031B()','',0,	Chr(254) + Chr(192),'','','S','S','V','V','','','','','','','','','','',''} ) //'DescriÁ„o'
aAdd( aSX3, {'MFR','07','MFR_GRUPO','C',4,0,STR0154,STR0154,STR0154,STR0118,STR0118,STR0118,'','LOJA7031A()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','SBM',0,	Chr(254) + Chr(192),'','','S','S','A','R','','','','','','','','','','',''} ) //'Grupo Prod.'###'Grupo Produtos'
aAdd( aSX3, {'MFR','08','MFR_DESGRP','C',30,0,STR0147,STR0147,STR0147,STR0147,STR0147,STR0147,'','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'LOJA7031B()','',0,	Chr(254) + Chr(192),'','','S','S','V','V','','','','','','','','','','',''} ) //'DescriÁ„o'
aAdd( aSX3, {'MFR','09','MFR_CATEG','C',6,0,STR0155,STR0155,STR0155,STR0155,STR0155,STR0155,'','LOJA7031A()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','ACU',0,	Chr(254) + Chr(192),'','','S','S','A','R','','','','','','','','','','',''} ) //'Categoria'
aAdd( aSX3, {'MFR','10','MFR_DESCAT','C',30,0,STR0147,STR0147,STR0147,STR0147,STR0147,STR0147,'','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'LOJA7031B()','',0,	Chr(254) + Chr(192),'','','S','S','V','V','','','','','','','','','','',''} ) //'DescriÁ„o'
aAdd( aSX3, {'MFR','11','MFR_FORNEC','C',6,0,STR0156,STR0156,STR0156,STR0120,STR0120,STR0120,'','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','SA2',0,	Chr(254) + Chr(192),'','','S','S','A','R','','','','','','','','','','',''} ) //'Cod Fornec'###'CÛdigo do Fornecedor'
aAdd( aSX3, {'MFR','12','MFR_LOJA','C',2,0,STR0157,STR0157,STR0157,STR0157,STR0157,STR0157,'','LOJA7031A()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','S','A','R','','','','','','','','','','',''} ) //'Loja'
aAdd( aSX3, {'MFR','13','MFR_DESFOR','C',40,0,STR0147,STR0147,STR0147,STR0147,STR0147,STR0147,'','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'LOJA7031B()','',0,	Chr(254) + Chr(192),'','','S','S','V','V','','','','','','','','','','',''} ) //'DescriÁ„o'
aAdd( aSX3, {'MFR','14','MFR_ARMAZ','C',6,0,STR0158,STR0158,STR0158,STR0158,STR0158,STR0158,'','LOJA7031A()',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','NNR',0,	Chr(254) + Chr(192),'','','S','S','A','R','','','','','','','','','','',''} ) //'Armazem'
aAdd( aSX3, {'MFR','15','MFR_DESARM','C',20,0,STR0147,STR0147,STR0147,STR0147,STR0147,STR0147,'','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'LOJA7031B()','',0,	Chr(254) + Chr(192),'','','S','S','V','V','','','','','','','','','','',''} ) //'DescriÁ„o'
aAdd( aSX3, {'MFR','16','MFR_GRID','C',1,0,STR0159,STR0159,STR0159,STR0159,STR0159,STR0159,'','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','N','V','R','','','','','','','','','','',''} ) //'Grid'
//
// Tabela SB5
//
aAdd( aSX3, {'SB5','01','B5_DRPEXP','C',8,0,STR0144,STR0144,STR0144,STR0145,STR0145,STR0145,'','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','N','V','R','','','','','','','','','','',''} ) //'Ident.Exp.'###'Ident.Exp.Dados'
//
// Tabela SB2
//
aAdd( aSX3, {'SB2','01','B2_DRSALDO','N',14,2,STR0160,STR0160,STR0160,STR0160,STR0160,STR0160,'@E 99,999,999,999.99','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','N','V','R','','','','','','','','','','',''} ) //'Saldo DRP'
//
// Tabela NNR
//
aAdd( aSX3, {'NNR','01','NNR_DRPEXP','C',8,0,STR0144,STR0144,STR0144,STR0145,STR0145,STR0145,'','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','N','V','R','','','','','','','','','','',''} ) //'Ident.Exp.'###'Ident.Exp.Dados'
//
// Tabela SD3
//
aAdd( aSX3, {'SD3','01','D3_DRPEXP','C',8,0,STR0144,STR0144,STR0144,STR0145,STR0145,STR0145,'','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','N','V','R','','','','','','','','','','',''} ) //'Ident.Exp.'###'Ident.Exp.Dados'
//
// Tabela SD2
//
aAdd( aSX3, {'SD2','01','D2_DRPEXP','C',8,0,STR0144,STR0144,STR0144,STR0145,STR0145,STR0145,'','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','N','V','R','','','','','','','','','','',''} ) //'Ident.Exp.'###'Ident.Exp.Dados'
//
// Tabela SD1
//
aAdd( aSX3, {'SD1','01','D1_DRPEXP','C',8,0,STR0144,STR0144,STR0144,STR0145,STR0145,STR0145,'','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','N','V','R','','','','','','','','','','',''} ) //'Ident.Exp.'###'Ident.Exp.Dados'
//
// Tabela SC7
//
aAdd( aSX3, {'SC7','01','C7_DRPEXP','C',8,0,STR0144,STR0144,STR0144,STR0145,STR0145,STR0145,'','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','N','V','R','','','','','','','','','','',''} ) //'Ident.Exp.'###'Ident.Exp.Dados'

aAdd( aSX3, { ;
	'SC7'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'C7_DRPIMP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0234																, ; //X3_TITULO		#"DRP Neogrid?"
	STR0234																, ; //X3_TITSPA		#"DRP Neogrid?"
	STR0234																, ; //X3_TITENG		#"DRP Neogrid?"
	STR0235																, ; //X3_DESCRIC		#"Ped. import. pelo DRP?"
	STR0235																, ; //X3_DESCSPA		#"Ped. import. pelo DRP?"
	STR0235																, ; //X3_DESCENG		#"Ped. import. pelo DRP?"
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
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
	'IIF(C7_ORIGEM == "LOJA7033","Sim","")'							, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela SC1
//
aAdd( aSX3, { ;
	'SC1'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'C1_DRPIMP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0234																, ; //X3_TITULO		#"DRP Neogrid?"
	STR0234																, ; //X3_TITSPA		#"DRP Neogrid?"
	STR0234																, ; //X3_TITENG		#"DRP Neogrid?"
	STR0236																, ; //X3_DESCRIC		#"Sol. import. pelo DRP?"
	STR0236																, ; //X3_DESCSPA		#"Sol. import. pelo DRP?"
	STR0236																, ; //X3_DESCENG		#"Sol. import. pelo DRP?"
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)													, ; //X3_RESERV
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
	'IIF(C1_ORIGEM == "LOJA7033","Sim","")'							, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME

//
// Tabela SA2
//
aAdd( aSX3, {'SA2','01','A2_DRPEXP','C',8,0,STR0144,STR0144,STR0144,STR0145,STR0145,STR0145,'','',Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) +Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160),'','',0,	Chr(254) + Chr(192),'','','S','N','V','R','','','','','','','','','','',''} ) //'Ident.Exp.'###'Ident.Exp.Dados'

//
// Atualizando dicion·rio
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
				cTexto += STR0054 + aSX3[nI][nPosCpo] + STR0055 //"O tamanho do campo "###" nao atualizado e foi mantido em ["
				cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF
				cTexto += STR0056 + SX3->X3_GRPSXG + "]" + CRLF + CRLF  //"   por pertencer ao grupo de campos ["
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
			If     nJ == nPosOrd  // Ordem
				FieldPut( FieldPos( aEstrut[nJ] ), cSeqAtu )

			ElseIf FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
			EndIf
		Next nJ
		DbCommit()
		MsUnLock()
		cTexto += STR0057 + aSX3[nI][nPosCpo] + CRLF  //"Criado o campo "
	Else
		//
		// Verifica se o campo faz parte de um grupo e ajsuta tamanho
		//
		If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG]
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( SX3->X3_GRPSXG ) )
				If aSX3[nI][nPosTam] <> SXG->XG_SIZE
					aSX3[nI][nPosTam] := SXG->XG_SIZE
					cTexto +=  STR0054 + aSX3[nI][nPosCpo] + STR0055  //"O tamanho do campo "###" nao atualizado e foi mantido em ["
					cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]"+ CRLF
					cTexto +=  STR0056 + SX3->X3_GRPSXG + "]" + CRLF + CRLF  //"   por pertencer ao grupo de campos ["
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
				AllTrim( SX3->( FieldName( nJ ) ) ) <> "X3_ORDEM"

				cMsg := STR0058 + aSX3[nI][nPosCpo] +STR0059 + SX3->( FieldName( nJ ) ) + ;  //"O campo "###" est· com o "
				STR0060 + CRLF + ;  //" com o conte˙do"
				"[" + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;
				STR0061 + CRLF + ;  //"que ser· substituido pelo NOVO conte˙do"
				"[" + RTrim( AllToChar( aSX3[nI][nJ] ) ) + "]" + CRLF + ;
				STR0062  //"Deseja substituir ? "
				If  lTodosSim
					nOpcA := 1
				ElseIf  lTodosNao
					nOpcA := 2
				Else
					nOpcA := Aviso( STR0001, cMsg, { STR0063, STR0064, STR0065, STR0066 }, 3, STR0067 )  //"ATUALIZA«√O DE DICION¡RIOS E TABELAS"###"Sim"###"N„o"###"Sim p/Todos"###"N„o p/Todos"###"DiferenÁa de conte˙do - SX3"
					lTodosSim := ( nOpcA == 3 )
					lTodosNao := ( nOpcA == 4 )

					If lTodosSim
						nOpcA := 1
						lTodosSim := MsgNoYes( STR0068 + CRLF + STR0069 )  //"Foi selecionada a opÁ„o de REALIZAR TODAS alteraÁıes no SX3 e N√O MOSTRAR mais a tela de aviso."###"Confirma a aÁ„o [Sim p/Todos] ?"
					EndIf

					If lTodosNao
						nOpcA := 2
						lTodosNao := MsgNoYes( STR0070 + CRLF + STR0071 )  //"Foi selecionada a opÁ„o de N√O REALIZAR nenhuma alteraÁ„o no SX3 que esteja diferente da base e N√O MOSTRAR mais a tela de aviso."###"Confirma esta aÁ„o [N„o p/Todos]?"
					EndIf

				EndIf

				If nOpcA == 1
					cTexto += STR0072 + aSX3[nI][nPosCpo] + CRLF  //"Alterado o campo "
					cTexto += "   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + STR0073  + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF  //" de ["
					cTexto += STR0074 + AllToChar( aSX3[nI][nJ] )          + "]" + CRLF + CRLF  //"            para ["

					RecLock( "SX3", .F. )
					FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
					dbCommit()
					MsUnLock()
				EndIf
			EndIf
		Next
	EndIf
	oProcess:IncRegua2( STR0075 )  //"Atualizando Campos de Tabelas (SX3)..."
Next nI
cTexto += CRLF + STR0053 + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF  //"Final da Atualizacao"
Return NIL
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ FSAtuSIX ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  30/07/2013 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravacao do SIX - Indices       ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSAtuSIX   - Gerado por EXPORDIC / Upd. V.4.10.7 EFS       ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FSAtuSIX( cTexto )
Local aEstrut   := {}   // Estrutura
Local aSIX      := {}   // Estrutura
Local lAlt      := .F.  // Verificacao
Local lDelInd   := .F.  // Verificacao
Local nI        := 0    // Contador
Local nJ        := 0    // Contador
Local cDelInd		:= ""	// Mensagem para deletar Ìndices

cTexto  += STR0049 + " SIX" + CRLF + CRLF  //"Inicio da Atualizacao"
aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }
//
// Tabela MFP
//
aAdd( aSIX, {'MFP','1','MFP_FILIAL+MFP_CODEVE',STR0149,STR0149,STR0149,'S','','','S'} ) //'CÛdigo Evento'
//
// Tabela MFQ
//
aAdd( aSIX, {'MFQ','1','MFQ_FILIAL+MFQ_CODIGO',STR0146,STR0146,STR0146,'S','','','S'} ) //'CÛdigo'
//
// Tabela MFR
//
aAdd( aSIX, {'MFR','1','MFR_FILIAL+MFR_CODEVE+MFR_TIPO+MFR_ITEM',STR0161,STR0161,STR0161,'S','','','S'} ) //'Cod. Evento+Tipo+Item Filtro'
//
// Atualizando dicion·rio
//
oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( "SIX" )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt    := .F.
	lDelInd := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		cTexto += STR0076 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF  //"Õndice criado "
	Else
		lAlt := .T.
		aAdd( aArqUpd, aSIX[nI][1] )
		If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "") == ;
		    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
			cTexto += STR0077 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF  //"Chave do Ìndice alterado "
			lDelInd := .T. // Se for alteracao precisa apagar o indice do banco
		Else
			cTexto += STR0078 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF  //"Indice alterado "
		EndIf
	EndIf

	RecLock( "SIX", !lAlt )
	For nJ := 1 To Len( aSIX[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
		EndIf
	Next nJ
	MsUnLock()
	DbCommit()
	If lDelInd
		#IFDEF TOP
			TcInternal(60,RetSqlName(aSix[nI,1]) + "|" + RetSqlName(aSix[nI,1]) + aSix[nI,2]) //Exclui sem precisar baixar o TOP
		#ELSE
			cDelInd += aSix[nI,1]+"/"
		#ENDIF
	Endif	

	oProcess:IncRegua2( STR0079 )  //"Atualizando Ìndices..."
Next nI
cTexto += CRLF + STR0053 + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF  //"Final da Atualizacao"

If !Empty(cDelInd)
	cTexto += STR0232 + cDelInd + CHR(13) + CHR(10)  //"Apague os indices das tabelas: "
EndIf

Return NIL
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ FSAtuSX6 ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  30/07/2013 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravacao do SX6 - Par‚metros    ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSAtuSX6   - Gerado por EXPORDIC / Upd. V.4.10.7 EFS       ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FSAtuSX6( cTexto )
Local aEstrut   := {}  // Estrutura
Local aSX6      := {}  // Estrutura
Local cAlias    := ""  // Alias
Local lContinua := .T. // Validacao
Local lReclock  := .T. // Validacao
Local nI        := 0   // Contador
Local nJ        := 0   // Contador
Local nTamFil   := Len( SX6->X6_FIL ) // tamanho do registro
Local nTamVar   := Len( SX6->X6_VAR ) // tamanho do registro

cTexto  += STR0049 + " SX6" + CRLF + CRLF  //"Inicio da Atualizacao"

aEstrut := { "X6_FIL"    , "X6_VAR"  , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , "X6_DSCSPA1",;
             "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI" , "X6_PYME" }

aAdd( aSX6, {'  ','MV_LJDRP'  ,'L',STR0233,STR0233,STR0233,"","","","","","",'.F.','.F.','.F.','S',''} )  //"Ativa IntegraÁ„o Protheus x DRP Neogrid"
aAdd( aSX6, {'  ','MV_LJNEOCM','N',STR0206,STR0206,STR0206,STR0219,STR0219,STR0219,STR0220,STR0220,STR0220,'2','2','2','S',''} )  //"Tipo de comunicaÁ„o: (1) ser· utilizado via"###" Webservice, (2) ser· utilizado via FTP"###" atravÈs de um Client da NeoGrid (startClient)"
aAdd( aSX6, {'  ','MV_LJNEOCP','C',STR0207,STR0207,STR0207,STR0221,STR0221,STR0221,STR0222,STR0222,STR0222,'001','001','001','S',''} )  //"CondiÁ„o de pagamento utilizada para a"###" importaÁ„o dos pedidos de venda/solicitaÁ„o"###" de compra gerados pelo DRP Neogrid."
aAdd( aSX6, {'  ','MV_LJNEOIN','C',STR0208,STR0208,STR0208,STR0223,STR0223,STR0223,STR0224,STR0224,STR0224,'\Client NeoGrid\WebEDIMercadorClient_V3.6.1\IN\','\Client NeoGrid\WebEDIMercadorClient_V3.6.1\IN\','\Client NeoGrid\WebEDIMercadorClient_V3.6.1\IN\','S',''} )  //"Indica o diretÛrio/pasta que armazenar· os"###" arquivos (download) oriundos do"###" processamento do DRP da Neogrid."
aAdd( aSX6, {'  ','MV_LJNEOUT','C',STR0209,STR0209,STR0209,STR0225,STR0225,STR0225,STR0226,STR0226,STR0226,'\Client NeoGrid\WebEDIMercadorClient_V3.6.1\OUT\','\Client NeoGrid\WebEDIMercadorClient_V3.6.1\OUT\','\Client NeoGrid\WebEDIMercadorClient_V3.6.1\OUT\','S',''} )  //"Permite indicar o diretÛrio/pasta, onde ser·"###" armazenado os arquivos (upload) a serem"###" enviados e processados (DRP da Neogrid)."
aAdd( aSX6, {'  ','MV_LJNERCV','C',STR0228,STR0228,STR0228,STR0229,STR0229,STR0229,STR0230,STR0230,STR0230,'\Client NeoGrid\WebEDIMercadorClient_V3.6.1\Received\','\Client NeoGrid\WebEDIMercadorClient_V3.6.1\Received\','\Client NeoGrid\WebEDIMercadorClient_V3.6.1\Received\','S',''} )  //"Indica o diretÛrio/pasta que armazenar· os"###" arquivos lidos em MV_LJNEOIN e processados"###" no Job de Retorno."
aAdd( aSX6, {'  ','MV_LJNEOPV','N',STR0210,STR0210,STR0210,STR0211,STR0211,STR0211,STR0227,STR0227,STR0227,'1','1','1','S',''} )  //"Determina se o retorno do DRP (Neogrid), ser·"###" <1> Pedido de Compra, <2> SolicitaÁ„o de"###" Compra, <3> Transf. de Estoque entre Filiais."
aAdd( aSX6, {'  ','MV_LJNEOEM','N',STR0212,STR0212,STR0212,STR0213,STR0213,STR0213,STR0214,STR0214,STR0214,'','','','S',''} )  //"Par‚metro para configurar o cÛdigo da empresa"###" cadastrada na soluÁ„o Neogrid. O Neogrid dever·"###" fornecer este cÛdigo."
aAdd( aSX6, {'  ','MV_LJUSDRP','C',STR0216,STR0216,STR0216,STR0217,STR0217,STR0217,STR0218,STR0218,STR0218,'','','','S',''} )  //"Informe o cÛdigo de usu·rio padr„o do DRP Neogrid."###" O Neogrid dever· fornecer este cÛdigo. Atente"###" pelo n˙mero de dÌgitos."
aAdd( aSX6, {'  ','MV_LJNETES','C',STR0241,STR0241,STR0241,STR0242,STR0242,STR0242,'','','','','','','S',''} )  //"Informe o TES de saÌda para transferÍncia"###" entre filiais."
aAdd( aSX6, {'  ','MV_LJNETEE','C',STR0243,STR0243,STR0243,STR0244,STR0244,STR0244,'','','','','','','S',''} )  //"Informe o TES de entrada para transferÍncia"###" entre filiais."
aAdd( aSX6, {'  ','MV_LJNECPT','C',STR0245,STR0245,STR0245,STR0246,STR0246,STR0246,'','','','','','','S',''} )  //"Informe a condiÁ„o de pagamento para"###" transferÍncia entre filiais."
aAdd( aSX6, {'  ','MV_LJNESER','C',STR0247,STR0247,STR0247,STR0248,STR0248,STR0248,'','','','','','','S',''} )  //"Informe a sÈrie especÌfica para transferÍncia"###" entre filiais."
aAdd( aSX6, {'  ','MV_LJNEESP','C',STR0249,STR0249,STR0249,STR0250,STR0250,STR0250,'','','','','','','S',''} )  //"Informe a espÈcie especÌfica para transferÍncia"###" entre filiais."
aAdd( aSX6, {'  ','MV_LJNEOBK','C',STR0252,STR0252,STR0252,STR0253,STR0253,STR0253,STR0254,STR0254,STR0254,'\Client NeoGrid\WebEDIMercadorClient_V3.6.1\OUT_BK\','\Client NeoGrid\WebEDIMercadorClient_V3.6.1\OUT_BK\','\Client NeoGrid\WebEDIMercadorClient_V3.6.1\OUT_BK\','S',''} )  //"Permite indicar o diretÛrio/pasta, onde ser·"###" armazenado a cÛpia dos arquivos (upload)"###" a serem enviados e processados no DRP."
aAdd( aSX6, {'  ','MV_LJNEOGR','C',STR0255,STR0255,STR0255,STR0256,STR0256,STR0256,STR0257,STR0257,STR0257,'0','0','0','S',''} )  //"Informe a tabela para compor as tags <Grupo1>"###" a <Grupo12> no Arquivo de Itens: 0=Categoria"###" (ACU/ACV);1=Produto (SB1)"

//
// Atualizando dicion·rio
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
		cTexto += STR0080 + aSX6[nI][1] + aSX6[nI][2] + STR0081 + AllTrim( aSX6[nI][13] ) + "]"+ CRLF  //"Foi incluÌdo o par‚metro "###" Conte˙do ["
	EndIf

	If lContinua
		If !( aSX6[nI][1] $ cAlias )
			cAlias += aSX6[nI][1] + "/"
		EndIf

		RecLock( "SX6", lReclock )
		For nJ := 1 To Len( aSX6[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX6[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
	EndIf

	oProcess:IncRegua2( STR0082 )  //"Atualizando Arquivos (SX6)..."

Next nI
cTexto += CRLF + STR0053 + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF  //"Final da Atualizacao"
Return NIL
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ FSAtuSXB ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  30/07/2013 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravacao do SXB - Consultas Pad ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSAtuSXB   - Gerado por EXPORDIC / Upd. V.4.10.7 EFS       ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FSAtuSXB( cTexto )
Local aEstrut   := {}  // Estrutura
Local aSXB      := {}  // Estrutura
Local cAlias    := ""  // Alias
Local cMsg      := ""  // Mensagem
Local lTodosNao := .F. // Verificacao
Local lTodosSim := .F. // Verificacao
Local nI        := 0   // Contador
Local nJ        := 0   // Contador
Local nOpcA     := 0   // Opcao

cTexto  += STR0049 + " SXB" + CRLF + CRLF  //"Inicio da Atualizacao"
aEstrut := { "XB_ALIAS",  "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , ;
             "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }
//
// Consulta MFQ
//
aAdd( aSXB, { ;
	'MFQ'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	STR0171																, ; //XB_DESCRI //'Tipo de Evento'
	STR0171																, ; //XB_DESCSPA
	STR0171																, ; //XB_DESCENG
	'MFQ'																	} ) //XB_CONTEM
aAdd( aSXB, { ;
	'MFQ'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0172																, ; //XB_DESCRI //'Codigo'
	STR0172													   			, ; //XB_DESCSPA
	STR0172												   				, ; //XB_DESCENG
	''																		} ) //XB_CONTEM
aAdd( aSXB, { ;
	'MFQ'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0172																, ; //XB_DESCRI //'Codigo'
	STR0172																, ; //XB_DESCSPA
	STR0172																, ; //XB_DESCENG
	'MFQ_CODIGO'															} ) //XB_CONTEM
aAdd( aSXB, { ;
	'MFQ'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0173																, ; //XB_DESCRI //'Descricao'
	STR0173																, ; //XB_DESCSPA
	STR0173																, ; //XB_DESCENG
	'MFQ_DESCR'															    } ) //XB_CONTEM
aAdd( aSXB, { ;
	'MFQ'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																	    , ; //XB_COLUNA
	''															   		    , ; //XB_DESCRI 
	''															   		    , ; //XB_DESCSPA
	''															   		    , ; //XB_DESCENG
	'MFQ->MFQ_CODIGO'														} ) //XB_CONTEM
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
				cTexto += STR0083 + aSXB[nI][1] + CRLF  //"Foi incluÌda a consulta padr„o "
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

					cMsg := STR0084 + aSXB[nI][1] + STR0059 + SXB->( FieldName( nJ ) ) + ;  //"A consulta padrao "###" est· com o "
					STR0060 + CRLF + ;  //" com o conte˙do"
					"[" + RTrim( AllToChar( SXB->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;
					STR0085 + CRLF + ;  //", e este È diferente do conte˙do"
					"[" + RTrim( AllToChar( aSXB[nI][nJ] ) ) + "]" + CRLF + STR0062 //"Deseja substituir ? "

					If      lTodosSim
						nOpcA := 1
					ElseIf  lTodosNao
						nOpcA := 2
					Else
						nOpcA := Aviso( STR0001, cMsg, { STR0063, STR0064, STR0065, STR0066 }, 3, STR0086 )  //"ATUALIZA«√O DE DICION¡RIOS E TABELAS"###"Sim"###"N„o"###"Sim p/Todos"###"N„o p/Todos"###"DiferenÁa de conte˙do - SXB"
						lTodosSim := ( nOpcA == 3 )
						lTodosNao := ( nOpcA == 4 )

						If lTodosSim
							nOpcA := 1
							lTodosSim := MsgNoYes( STR0087 + CRLF + STR0069 )  //"Foi selecionada a opÁ„o de REALIZAR TODAS alteraÁıes no SXB e N√O MOSTRAR mais a tela de aviso."###"Confirma a aÁ„o [Sim p/Todos] ?"
						EndIf

						If lTodosNao
							nOpcA := 2
							lTodosNao := MsgNoYes( STR0088 + CRLF + STR0071 ) //"Foi selecionada a opÁ„o de N√O REALIZAR nenhuma alteraÁ„o no SXB que esteja diferente da base e N√O MOSTRAR mais a tela de aviso."###"Confirma esta aÁ„o [N„o p/Todos]?"
						EndIf

					EndIf

					If nOpcA == 1
						RecLock( "SXB", .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
						dbCommit()
						MsUnLock()

						If !( aSXB[nI][1] $ cAlias )
							cAlias += aSXB[nI][1] + "/"
							cTexto += STR0089 + aSXB[nI][1] + CRLF  //"Foi Alterada a consulta padrao "
						EndIf
					EndIf
				EndIf
			Next
		EndIf
	EndIf
	oProcess:IncRegua2( STR0090 ) //"Atualizando Consultas Padroes (SXB)..."
Next nI
cTexto += CRLF + STR0053 + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF  //"Final da Atualizacao"
Return NIL
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ FSAtuSX1 ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  30/07/2013 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravacao do SX1 - Perguntas     ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSAtuSX1   - Gerado por EXPORDIC / Upd. V.4.10.7 EFS       ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/                   
Static Function FSAtuSX1( cTexto )
Local aEstrut   := {}   // Estrtura
Local aSX1      := {}   // Estrtura
Local aStruDic  := SX1->( dbStruct() )   // Estrtura
Local cAlias    := "SX1" // alias
Local nI        := 0     // Contador
Local nJ        := 0     // Contador
Local nTam1     := Len( SX1->X1_GRUPO ) // Tamanhdo do registro
Local nTam2     := Len( SX1->X1_ORDEM ) // Tamanhdo do registro

cTexto  += STR0091 + cAlias + CRLF + CRLF  //"Inicio da Atualizacao "

aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
             "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
             "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
             "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
             "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
             "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
             "X1_IDFIL"   }
//
// Atualizando dicion·rio
//
oProcess:SetRegua2( Len( aSX1 ) )

dbSelectArea( "SX1" )
SX1->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX1 )
	oProcess:IncRegua2( STR0092 )  //"Atualizando perguntas..."

	If !SX1->( dbSeek( PadR( aSX1[nI][1], nTam1 ) + PadR( aSX1[nI][2], nTam2 ) ) )
		cTexto +=  STR0093  + aSX1[nI][1] + "/" + aSX1[nI][2] + CRLF  //"Pergunta Criada. Grupo/Ordem "
		RecLock( "SX1", .T. )
	Else
		cTexto +=  STR0094 + aSX1[nI][1] + "/" + aSX1[nI][2] + CRLF  //"Pergunta Alterada. Grupo/Ordem "
		RecLock( "SX1", .F. )
	EndIf

	For nJ := 1 To Len( aSX1[nI] )
		If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
			SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aSX1[nI][nJ] ) )
		EndIf
	Next nJ

	MsUnLock()

Next nI
cTexto += CRLF + STR0053 + " SX1" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"
Return NIL
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ FSAtuSX9 ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  30/07/2013 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravacao do SX9 - Relacionament ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSAtuSX9   - Gerado por EXPORDIC / Upd. V.4.10.7 EFS       ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FSAtuSX9( cTexto )
Local aEstrut   := {} // Estrutura
Local aSX9      := {} // Estrutura
Local cAlias    := "" // Alias
Local nI        := 0  // Contador
Local nJ        := 0  // Contador
Local nTamSeek  := Len( SX9->X9_DOM ) // tamanho do campo

cTexto  += STR0049 + " SX9" + CRLF + CRLF  //"Inicio da Atualizacao"

aEstrut := { "X9_DOM"   , "X9_IDENT"  , "X9_CDOM"   , "X9_EXPDOM", "X9_EXPCDOM" ,"X9_PROPRI", ;
             "X9_LIGDOM", "X9_LIGCDOM", "X9_CONDSQL", "X9_USEFIL", "X9_ENABLE" }
//
// Dominio MFP
//
aAdd( aSX9, { ;
	'MFP'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'MFR'																	, ; //X9_CDOM
	'MFP_CODEVE'															, ; //X9_EXPDOM
	'MFR_CODEVE'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		} ) //X9_ENABLE
//
// Atualizando dicion·rio
//
oProcess:SetRegua2( Len( aSX9 ) )

dbSelectArea( "SX9" )
dbSetOrder( 2 )

For nI := 1 To Len( aSX9 )
	If !SX9->( dbSeek( PadR( aSX9[nI][3], nTamSeek ) + PadR( aSX9[nI][1], nTamSeek ) ) )
		If !( aSX9[nI][1]+aSX9[nI][3] $ cAlias )
			cAlias += aSX9[nI][1]+aSX9[nI][3] + "/"
		EndIf

		RecLock( "SX9", .T. )
		For nJ := 1 To Len( aSX9[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX9[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
		cTexto += STR0095 + aSX9[nI][1] + "/" + aSX9[nI][3] + CRLF  //"Foi incluÌdo o relacionamento "
		oProcess:IncRegua2( STR0096 )  //"Atualizando Arquivos (SX9)..."
	EndIf
Next nI
cTexto += CRLF + STR0053 + " SX9" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF  //"Final da Atualizacao"
Return NIL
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
Local   aSalvAmb := GetArea()     // Area
Local   aSalvSM0 := {}            // Area
Local   aRet     := {}            // retorno
Local   aVetor   := {}            // Retorno
Local   oDlg     := NIL           // Dialog
Local   oChkMar  := NIL           // Mark 
Local   oLbx     := NIL           // LIbraracao
Local   oMascEmp := NIL           // marcacao da empresa
Local   oMascFil := NIL           // marcacao da filial
Local   oButMarc := NIL           // BOtao
Local   oButDMar := NIL           // Botao
Local   oButInv  := NIL           // Botao de inversao
Local   oSay     := NIL           // Mensage,
Local   oOk      := LoadBitmap( GetResources(), "LBOK" )
Local   oNo      := LoadBitmap( GetResources(), "LBNO" )
Local   lChk     := .F.           // validacao
Local   lOk      := .F.           // validacao
Local   lTeveMarc:= .F.           // validacao
Local   cVar     := ""            // Variavel
Local   cNomEmp  := ""            // Nome da empresa
Local   cMascEmp := "??"          // Mascara da empresa
Local   cMascFil := "??"          // Mascara da Filial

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

oDlg:cToolTip := STR0097 //"Tela para M˙ltiplas SeleÁıes de Empresas/Filiais"

oDlg:cTitle   := STR0098 //"Selecione a(s) Empresa(s) para AtualizaÁ„o"

@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", STR0099 Size 178, 095 Of oDlg Pixel  //"Empresa"
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt STR0100   Message  Size 40, 007 Pixel Of oDlg; //"Todos"
on Click MarcaTodos( lChk, @aVetor, oLbx )

@ 123, 10 Button oButInv Prompt STR0101  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Inverter"
Message STR0102 Of oDlg  //"Inverter SeleÁ„o"

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt STR0099 Size  40, 08 Of oDlg Pixel  //"Empresa"
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), cMascFil := StrTran( cMascFil, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message "M·scara Empresa ( ?? )"  Of oDlg 
@ 123, 50 Button oButMarc Prompt "&Marcar"    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; 
Message STR0103    Of oDlg  //"Marcar usando m·scara ( ?? )"
@ 123, 80 Button oButDMar Prompt "&Desmarcar" Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; 
Message STR0104 Of oDlg  //"Desmarcar usando m·scara ( ?? )"

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop STR0105  Enable Of oDlg  //"Confirma a SeleÁ„o"
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop STR0106 Enable Of oDlg  //"Abandona a SeleÁ„o"
Activate MSDialog  oDlg Center

RestArea( aSalvAmb )
dbSelectArea( "SM0" )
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
Local  nI := 0 // Contador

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
Local  nI := 0 // Contador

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
Local  nI    := 0  //Contador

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
Local cPos1 := SubStr( cMascEmp, 1, 1 ) // Posicao
Local cPos2 := SubStr( cMascEmp, 2, 1 ) // Posicao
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
Local lTTrue := .T.   // Validacao
Local nI     := 0     // Contador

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
±±∫ Programa ≥ MyOpenSM0∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  30/07/2013 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento abertura do SM0 modo exclusivo     ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ MyOpenSM0  - Gerado por EXPORDIC / Upd. V.4.10.7 EFS       ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function MyOpenSM0(lShared)

Local lOpen := .F. // Validacao
Local nLoop := 0   // Verificacao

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
	MsgStop( STR0107 + ;  //"N„o foi possÌvel a abertura da tabela "
	IIf( lShared, STR0108, STR0109 ), STR0023 ) //"de empresas (SM0)."###"de empresas (SM0) de forma exclusiva."###"ATEN«√O"
EndIf
Return lOpen
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥FormataHelp∫Autor  ≥Vendas Clientes       ∫ Data ≥  13/08/10   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Rotina para formatar uma string em uma array respeitando       ∫±±
±±∫          ≥um tamanho maximo para visualizacao de help de campo           ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥                                                               ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FormataHelp(cTexto,nLimite)
	Local aRet      := {} // Retorno
	Local nI        := 0  // Contador
	Local nTam      := 0  // Tamanho
	Local nCont     := 1  // Contador
	Local nPos      := 0  // Posicao no ascan
	Local cVogais   := "AEIOU¡…Õ”⁄¬ Œ‘€¿»Ã“Ÿ√’ƒÀœ÷‹"
	Local cConsoa   := "BCDFGHJKLMNPQRSTVXWYZ«—"
	Local cPontua   := "(){}[]:.,;"
	Local cNum      := "0123456789"
	Local cEspaco   := " " + Chr(13) + Chr(10)
	Local lPontua   := .F.
	Local lUltVog   := .F.
	Local lEncVoc   := .F.
	Local lEncCon   := .F.
	Local lTritongo := .F.
	Local lEspaco   := .F.
	Local lConEsp   := .F.
	Local lPalDuas  := .F.
	Local lPalTres  := .F. 
	Local nLinMax	:= 40

	Default cTexto 	:= ""
	Default nLimite	:= 35

	If Empty(cTexto)
		Return aRet
	EndIf

	cTexto	:= AllTrim(cTexto)
	nTam 	:= Len(cTexto)
	aRet	:= Array(1)
	nPos	:= Len(aRet)

	If nTam > nLimite
		aRet[nPos] := ""
		For nI := 1 to nTam 
			If nI > 1
				lPontua := Upper(Substr(cTexto,nI,1)) $ (cPontua + cNum)
				lUltVog	:= Upper(Right(aRet[nPos],1)) $ cVogais
				lEncVoc	:= Upper(Substr(cTexto,nI,1)) $ cVogais .AND. lUltVog
				lEncCon	:= Upper(Substr(cTexto,nI,1)) $ cConsoa .AND. Upper(Substr(cTexto,nI + 1,1)) $ cConsoa
				If lEncCon
					If Upper(Substr(cTexto,nI + 2,1)) $ "LR"
						lTritongo := .T.
					Else
						lTritongo := .F.
					EndIf
				Else
					lTritongo := .F.
				EndIf
				
				lEspaco	:= Upper(Substr(cTexto,nI,1)) $ cEspaco
				lConEsp	:= Upper(Substr(cTexto,nI,1)) $ cConsoa .AND. Upper(Substr(cTexto,nI + 1,1)) $ cEspaco 
				
				//Palavra duas letras, que nao deve ser quebrada
				If nI > 2
					lPalDuas := Upper(Substr(cTexto,nI - 2,1)) $ cEspaco .AND. Upper(Substr(cTexto,nI,1)) $ (cConsoa + cVogais) .AND. ;
								Upper(Substr(cTexto,nI + 2,1)) $ (cEspaco + cPontua)
				Else
					lPalDuas := .F.
				EndIf			
				//Palavra tres letras, que nao deve ser quebrada
				If !lPalDuas .AND. nI > 2
					lPalTres := Upper(Substr(cTexto,nI - 2,1)) $ cEspaco .AND. Upper(Substr(cTexto,nI,1)) $ (cConsoa + cVogais) .AND. ;
								Upper(Substr(cTexto,nI + 1,1)) $ (cConsoa + cVogais) .AND. Upper(Substr(cTexto,nI + 2,1)) $ (cEspaco + cPontua)
				Else
					lPalTres := .F.
				EndIf
				
				If nCont > nLimite .AND. ((!lPontua .AND. lUltVog .AND. !lEncVoc .AND. (!lEncCon .OR. lTritongo) .AND. !lConEsp .AND. ;
											!lPalDuas .AND. !lPalTres) .OR. (lEspaco))
					nCont := 0
					//Se nao for o ultimo caracter
					If nI < nTam
						//Se o caracter processado for uma consoante ou vogal e nao for um tritongo inserir o separador
						If Upper(Substr(cTexto,nI,1)) $ (cVogais + cConsoa)
							If lTritongo
								aRet[nPos] += Substr(cTexto,nI,1) + "-"
							Else
								aRet[nPos] += "-"
							EndIf
						EndIf
					EndIf
					aAdd(aRet,"")
					nPos := Len(aRet)
				Else
					//Negar o tritongo, pois nao havera necessidade de quebra e a letra precisa ser adicionada
					lTritongo := .F.
				EndIf
			EndIf
			If !lTritongo
				//Se for o ˙ltimo caractere trunca de qualquer maneira				
				If Len(aRet[nPos]) == nLinMax .AND. !lEspaco //nao pode adicionar mais nada trunca
					nCont := 0
					aAdd(aRet,"")
					nPos := Len(aRet)				
				EndIf
				aRet[nPos] += Substr(cTexto,nI,1)
			EndIf
			nCont++
		Next nI
		For nI := 1 to Len(aRet)
			aRet[nI] := LTrim(aRet[nI])
		Next nI	
	Else
		aRet[nPos] := cTexto
	EndIf
Return aRet
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ FSAtuHlp ∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  31/07/2013 ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravacao dos Helps de Campos    ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSAtuHlp   - Gerado por EXPORDIC / Upd. V.4.10.7 EFS       ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FSAtuHlp( cTexto )
Local aHlpPor   := {}    // Vetor com Help em Portugues
Local aHlpEng   := {}    // Vetor com Help em Ingles
Local aHlpSpa   := {}    // Vetor com Help em Espanhol
cTexto  += STR0049 + " " + STR0110 + CRLF + CRLF  //"Inicio da Atualizacao"###"Helps de Campos"

//      
// Helps Tabela MFP
//
//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0175 ) //"Informe a Filial do Sistema."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFP_FILIAL  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFP_FILIAL  " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0176 ) //"Informe o Codigo do Evento."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFP_CODEVE  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFP_CODEVE  " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0177 ) //"Informe a DescriÁ„o do Evento."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFP_DESCR   ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFP_DESCR   " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0178 ) //"Informe o Tipo do Evento."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFP_TIPEVE  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFP_TIPEVE  " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0179 ) //"Informe a DescriÁ„o do Tipo do Evento."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFP_DESTEV  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFP_DESTEV  " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0180 ) //"Informe o Link Relacionado."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFP_LINK    ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFP_LINK    " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0181 ) //"Informe a ObservaÁ„o do Evento."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFP_OBS     ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFP_OBS     " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0182 ) //"Informe a Data de Inicio do Evento."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFP_DTINI   ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFP_DTINI   " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0183 ) //"Informe a Data Final do Evento."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFP_DTFIM   ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFP_DTFIM   " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0184 ) //"Informe o Aviso de termino do evento."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFP_AVSTER  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFP_AVSTER  " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0185 ) //"Informe os Dias antecedencia do aviso."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFP_DANTEC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFP_DANTEC  " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0186 ) //"Informe o Tipo de impacto."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFP_IMPPRV  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFP_IMPPRV  " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0187 ) //"Informe o Impacto Previsto."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFP_IMPPAB  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFP_IMPPAB  " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0188 ) //"Informe o Impacto Real."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFP_IMPPPC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFP_IMPPPC  " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0189 ) //"Informe o Impacto Planejamento."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFP_IMPPLN  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFP_IMPPLN  " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0190 ) //"Informe o Impacto reposicao."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFP_IMPREP  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFP_IMPREP  " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0191 ) //"IdentificaÁ„o se o registro j·"
aAdd( aHlpPor, STR0251 ) //" foi exportado."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFP_DRPEXP  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFP_DRPEXP  " + CRLF //"Atualizado o Help do campo "

//      
// Helps Tabela MFQ
//
//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0175 ) //"Informe a Filial do Sistema."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFQ_FILIAL  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFQ_FILIAL  " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0176 ) //"Informe o Codigo do Evento."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFQ_CODIGO  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFQ_CODIGO  " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0177 ) //"Informe a DescriÁ„o do Evento."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFQ_DESCR   ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFQ_DESCR   " + CRLF //"Atualizado o Help do campo "


//      
// Helps Tabela MFR
//
//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0175 ) //"Informe a Filial do Sistema."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFR_FILIAL  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFR_FILIAL  " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0176 ) //"Informe o Codigo do Evento."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFR_CODEVE  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFR_CODEVE  " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0192 ) //"Informe o Tipo do Filtro. < Produto >  < Fornecedor >  < Armazem >"
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFR_TIPO    ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFR_TIPO    " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0193 ) //"Informe o Item do Filtro."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFR_ITEM    ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFR_ITEM    " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0194 ) //"Informe o CÛdigo do Produto."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFR_PRODUT  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFR_PRODUT  " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0195 ) //"Informe o DescriÁ„o do Produto."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFR_DESPRO  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFR_DESPRO  " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0196 ) //"Informe o Grupo do Produto."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFR_GRUPO   ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFR_GRUPO   " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0197 ) //"Informe a DescriÁ„o do grupo do produto."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFR_DESGRP  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFR_DESGRP  " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0198 ) //"Informe o CÛdigo da categoria."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFR_CATEG   ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFR_CATEG   " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0199 ) //"Informe a DescriÁ„o da categoria."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFR_DESCAT  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFR_DESCAT  " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0200 ) //"Informe o Codigo do Fornecedor."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFR_FORNEC  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFR_FORNEC  " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0201 ) //"Informe o Codigo da loja do fornecedor."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFR_LOJA    ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFR_LOJA    " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0202 ) //"Informe a DescriÁ„o do fornecedor."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFR_DESFOR  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFR_DESFOR  " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0203 ) //"Informe o Codigo do Armazem."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFR_ARMAZ   ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFR_ARMAZ   " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0204 ) //"Informe a DescriÁ„o do Armazem."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFR_DESARM  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFR_DESARM  " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0205 ) //"Informe o Grid."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PMFR_GRID    ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "MFR_GRID    " + CRLF //"Atualizado o Help do campo "

//      
// Helps Tabela Outras
//
//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0191 ) //"IdentificaÁ„o se o registro j·"
aAdd( aHlpPor, STR0251 ) //" foi exportado."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PB5_DRPEXP   ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "B5_DRPEXP   " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0191 ) //"IdentificaÁ„o se o registro j·"
aAdd( aHlpPor, STR0251 ) //" foi exportado."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PB2_DRSALDO  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "B2_DRSALDO  " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0191 ) //"IdentificaÁ„o se o registro j·"
aAdd( aHlpPor, STR0251 ) //" foi exportado."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PNNR_DRPEXP  ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "NNR_DRPEXP  " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0191 ) //"IdentificaÁ„o se o registro j·"
aAdd( aHlpPor, STR0251 ) //" foi exportado."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PA2_DRPEXP   ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "A2_DRPEXP   " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0191 ) //"IdentificaÁ„o se o registro j·"
aAdd( aHlpPor, STR0251 ) //" foi exportado."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PD3_DRPEXP    ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "D3_DRPEXP    " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0191 ) //"IdentificaÁ„o se o registro j·"
aAdd( aHlpPor, STR0251 ) //" foi exportado."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PD2_DRPEXP    ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "D2_DRPEXP    " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0191 ) //"IdentificaÁ„o se o registro j·"
aAdd( aHlpPor, STR0251 ) //" foi exportado."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PD1_DRPEXP    ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "D1_DRPEXP    " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0191 ) //"IdentificaÁ„o se o registro j·"
aAdd( aHlpPor, STR0251 ) //" foi exportado."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PC7_DRPEXP    ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "C7_DRPEXP    " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0237 ) //"IdentificaÁ„o se o pedido foi"
aAdd( aHlpPor, STR0238 ) //" importado pelo DRP Neogrid."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PC7_DRPIMP    ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "C7_DRPIMP    " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
aHlpPor := {}
aAdd( aHlpPor, STR0239 ) //"IdentificaÁ„o se a solicitaÁ„o foi"
aAdd( aHlpPor, STR0240 ) //" importada pelo DRP Neogrid."
aHlpEng := aHlpSpa := aHlpPor

PutHelp( "PC1_DRPIMP    ", aHlpPor, aHlpEng, aHlpSpa, .T. )

cTexto += STR0174 + "C1_DRPIMP    " + CRLF //"Atualizado o Help do campo "

//---------------------------------------------------------------------------------------
cTexto += CRLF + STR0053 + " " + STR0110 + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao"###"Helps de Campos"


Return {}
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫ Programa ≥ FSAtuHlpX∫ Autor ≥ TOTVS Protheus     ∫ Data ≥  31/07/2013 ∫±±        
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫ Descricao≥ Funcao de processamento da gravacao dos Helps de Perguntas ≥±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±≥ Uso      ≥ FSAtuHlpX1 - Gerado por EXPORDIC / Upd. V.4.10.7 EFS       ≥±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FSAtuHlpX1( cTexto )

cTexto  += STR0049 + " " + STR0111 + CRLF + CRLF  //"Inicio da Atualizacao"###"Helps de Perguntas"
oProcess:IncRegua2( STR0112 )  //"Atualizando Helps de Perguntas ..."
Return {}