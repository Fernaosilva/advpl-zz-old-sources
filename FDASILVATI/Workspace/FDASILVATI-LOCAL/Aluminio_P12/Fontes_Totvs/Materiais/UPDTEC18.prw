#INCLUDE "PROTHEUS.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

//--------------------------------------------------------------------
/*/{Protheus.doc} UPDTEC18
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  30/05/2014
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function UPDTEC18( cEmpAmb, cFilAmb )

Local   aSay      := {}
Local   aButton   := {}
Local   aMarcadas := {}
Local   cTitulo   := "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"
Local   cDesc1    := "Esta rotina tem como função fazer  a atualização  dos dicionários do Sistema ( SX?/SIX )"
Local   cDesc2    := "Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros"
Local   cDesc3    := "usuários  ou  jobs utilizando  o sistema.  É EXTREMAMENTE recomendavél  que  se  faça um"
Local   cDesc4    := "BACKUP  dos DICIONÁRIOS  e da  BASE DE DADOS antes desta atualização, para que caso "
Local   cDesc5    := "ocorram eventuais falhas, esse backup possa ser restaurado."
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
		If lAuto .OR. MsgNoYes( "Confirma a atualização dos dicionários ?", cTitulo )
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas ) }, "Atualizando", "Aguarde, atualizando ...", .F. )
			oProcess:Activate()

			If lAuto
				If lOk
					MsgStop( "Atualização Realizada.", "UPDFST" )
				Else
					MsgStop( "Atualização não Realizada.", "UPDFST" )
				EndIf
				dbCloseAll()
			Else
				If lOk
					Final( "Atualização Concluída." )
				Else
					Final( "Atualização não Realizada." )
				EndIf
			EndIf

		Else
			MsgStop( "Atualização não Realizada.", "UPDFST" )

		EndIf

	Else
		MsgStop( "Atualização não Realizada.", "UPDFST" )

	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  30/05/2014
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSTProc( lEnd, aMarcadas )
Local   aInfo     := {}
Local   aRecnoSM0 := {}
Local   cAux      := ""
Local   cFile     := ""
Local   cFileLog  := ""
Local   cMask     := "Arquivos Texto" + "(*.TXT)|*.txt|"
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

	dbSelectArea( "SM0" )
	dbGoTop()

	While !SM0->( EOF() )
		// Só adiciona no aRecnoSM0 se a empresa for diferente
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
				MsgStop( "Atualização da empresa " + aRecnoSM0[nI][2] + " não efetuada." )
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += "Empresa : " + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF + CRLF

			oProcess:SetRegua1( 8 )

			//------------------------------------
			// Atualiza o dicionário SX2
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de arquivos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX2( @cTexto )

			//------------------------------------
			// Atualiza o dicionário SX3
			//------------------------------------
			FSAtuSX3( @cTexto )

			//------------------------------------
			// Atualiza o dicionário SIX
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de índices" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSIX( @cTexto )

			oProcess:IncRegua1( "Dicionário de dados" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			oProcess:IncRegua2( "Atualizando campos/índices" )

			// Alteração física dos arquivos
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
					MsgStop( "Ocorreu um erro desconhecido durante a atualização da tabela : " + aArqUpd[nX] + ". Verifique a integridade do dicionário e da tabela.", "ATENÇÃO" )
					cTexto += "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : " + aArqUpd[nX] + CRLF
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX

			//------------------------------------
			// Atualiza o dicionário SX7
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de gatilhos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX7( @cTexto )

			//------------------------------------
			// Atualiza o dicionário SXB
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de consultas padrão" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSXB( @cTexto )
			
				
			//------------------------------------
			// Atualiza o dicionário SX9
			//------------------------------------
			oProcess:IncRegua1( "Dicionário de relacionamentos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuSX9()

			//------------------------------------
			// Atualiza os helps
			//------------------------------------
			oProcess:IncRegua1( "Helps de Campo" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
			FSAtuHlp( @cTexto )

			RpcClearEnv()

		Next nI

		If MyOpenSm0(.T.)

			cAux += Replicate( "-", 128 ) + CRLF
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += "LOG DA ATUALIZAÇÃO DOS DICIONÁRIOS" + CRLF
			cAux += Replicate( " ", 128 ) + CRLF
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF
			cAux += " Dados Ambiente" + CRLF
			cAux += " --------------------"  + CRLF
			cAux += " Empresa / Filial...: " + cEmpAnt + "/" + cFilAnt  + CRLF
			cAux += " Nome Empresa.......: " + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF
			cAux += " Nome Filial........: " + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) + CRLF
			cAux += " DataBase...........: " + DtoC( dDataBase )  + CRLF
			cAux += " Data / Hora Ínicio.: " + DtoC( Date() )  + " / " + Time()  + CRLF
			cAux += " Environment........: " + GetEnvServer()  + CRLF
			cAux += " StartPath..........: " + GetSrvProfString( "StartPath", "" )  + CRLF
			cAux += " RootPath...........: " + GetSrvProfString( "RootPath" , "" )  + CRLF
			cAux += " Versão.............: " + GetVersao(.T.)  + CRLF
			cAux += " Usuário TOTVS .....: " + __cUserId + " " +  cUserName + CRLF
			cAux += " Computer Name......: " + GetComputerName() + CRLF

			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				cAux += " "  + CRLF
				cAux += " Dados Thread" + CRLF
				cAux += " --------------------"  + CRLF
				cAux += " Usuário da Rede....: " + aInfo[nPos][1] + CRLF
				cAux += " Estação............: " + aInfo[nPos][2] + CRLF
				cAux += " Programa Inicial...: " + aInfo[nPos][5] + CRLF
				cAux += " Environment........: " + aInfo[nPos][6] + CRLF
				cAux += " Conexão............: " + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) )  + CRLF
			EndIf
			cAux += Replicate( "-", 128 ) + CRLF
			cAux += CRLF

			cTexto := cAux + cTexto + CRLF

			cTexto += Replicate( "-", 128 ) + CRLF
			cTexto += " Data / Hora Final.: " + DtoC( Date() ) + " / " + Time()  + CRLF
			cTexto += Replicate( "-", 128 ) + CRLF

			cFileLog := MemoWrite( CriaTrab( , .F. ) + ".log", cTexto )

			Define Font oFont Name "Mono AS" Size 5, 12

			Define MsDialog oDlg Title "Atualização concluida." From 3, 0 to 340, 417 Pixel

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


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX2
Função de processamento da gravação do SX2 - Arquivos

@author TOTVS Protheus
@since  30/05/2014
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX2( cTexto )
Local aEstrut   := {}
Local aSX2      := {}
Local cAlias    := ""
Local cEmpr     := ""
Local cPath     := ""
Local nI        := 0
Local nJ        := 0

cTexto  += "Ínicio da Atualização" + " SX2" + CRLF + CRLF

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
// Tabela RR0
//
aAdd( aSX2, { ;
	'RR0'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'RR0'+cEmpr																, ; //X2_ARQUIVO
	'Feriados'																, ; //X2_NOME
	'Feriados'																, ; //X2_NOMESPA
	'Holidays'																, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'RR0_FILIAL+DTOS(RR0_DATA) +RR0_CODCAL'									, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	16																		} ) //X2_MODULO
	

//
// Tabela AC0
//
aAdd( aSX2, { ;
	'AC0'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'AC0'+cEmpr																, ; //X2_ARQUIVO
	'CADASTRO DE FERIADO'													, ; //X2_NOME
	'CADASTRO DE FERIADO'													, ; //X2_NOMESPA
	'CADASTRO DE FERIADO'													, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'AC0_FILIAL+AC0_CODIGO'													, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO
	
	
//
// Tabela TDW
//
aAdd( aSX2, { ;
	'TDW'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'TDW'+cEmpr																, ; //X2_ARQUIVO
	'ESCALA'																, ; //X2_NOME
	'ESCALA'																, ; //X2_NOMESPA
	'ESCALA'																, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'TDW_FILIAL+TDW_COD'													, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela TDX
//
aAdd( aSX2, { ;
	'TDX'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'TDX'+cEmpr																, ; //X2_ARQUIVO
	'CONFIGURACAO DA ESCALA'													, ; //X2_NOME
	'CONFIGURACAO DA ESCALA'													, ; //X2_NOMESPA
	'CONFIGURACAO DA ESCALA'													, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'TDX_FILIAL+TDX_COD'													, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela TDY
//
aAdd( aSX2, { ;
	'TDY'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'TDY'+cEmpr																, ; //X2_ARQUIVO
	'EXCECOES DO POSTO'														, ; //X2_NOME
	'EXCECOES DO POSTO'														, ; //X2_NOMESPA
	'EXCECOES DO POSTO'														, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'TDY_FILIAL+TDY_COD'													, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela TGW
//
aAdd( aSX2, { ;
	'TGW'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'TGW'+cEmpr																, ; //X2_ARQUIVO
	'COBERTURA PARA A ESCALA'												, ; //X2_NOME
	'COBERTURA PARA A ESCALA'												, ; //X2_NOMESPA
	'COBERTURA PARA A ESCALA'												, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'TGW_FILIAL+TGW_COD'													, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela TGX
//
aAdd( aSX2, { ;
	'TGX'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'TGX'+cEmpr																, ; //X2_ARQUIVO
	'CONFIGURACAO ESCALA COBERTURA'											, ; //X2_NOME
	'CONFIGURACAO ESCALA COBERTURA'											, ; //X2_NOMESPA
	'CONFIGURACAO ESCALA COBERTURA'											, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'TGX_FILIAL+TGX_COD'													, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO


//
// Tabela TGY
//
aAdd( aSX2, { ;
	'TGY'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'TGY'+cEmpr																, ; //X2_ARQUIVO
	'REL. ESCALAXFUNC EFETIVO'												, ; //X2_NOME
	'REL. ESCALAXFUNC EFETIVO'												, ; //X2_NOMESPA
	'REL. ESCALAXFUNC EFETIVO'												, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'TGY_FILIAL+TGY_ESCALA+TGY_CODTDX+TGY_CODTFF+TGY_ITEM'			, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela TGZ
//
aAdd( aSX2, { ;
	'TGZ'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'TGZ'+cEmpr																, ; //X2_ARQUIVO
	'REL. ESCALAXFUNC COBERTURA'											, ; //X2_NOME
	'REL. ESCALAXFUNC COBERTURA'											, ; //X2_NOMESPA
	'REL. ESCALAXFUNC COBERTURA'											, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'TGZ_FILIAL+TGZ_ESCALA+TGZ_CODTDX+TGZ_CODTFF+TGZ_ITEM'			, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO
	
//
// Tabela TDV
//
aAdd( aSX2, { ;
	'TDV'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'TDV'+cEmpr																, ; //X2_ARQUIVO
	'INTEGRACAO AGENDA X RH'												, ; //X2_NOME
	'INTEGRACAO AGENDA X RH'												, ; //X2_NOMESPA
	'INTEGRACAO AGENDA X RH'												, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	''																		, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( "SX2" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	oProcess:IncRegua2( "Atualizando Arquivos (SX2)..." )

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + "/"
			cTexto += "Foi incluída a tabela " + aSX2[nI][1] + CRLF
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
		MsUnLock()

	Else

		If  !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), " ", "" ) == StrTran( Upper( AllTrim( aSX2[nI][12]  ) ), " ", "" ) )
			RecLock( "SX2", .F. )
			SX2->X2_UNICO := aSX2[nI][12]
			MsUnlock()

			If MSFILE( RetSqlName( aSX2[nI][1] ),RetSqlName( aSX2[nI][1] ) + "_UNQ"  )
				TcInternal( 60, RetSqlName( aSX2[nI][1] ) + "|" + RetSqlName( aSX2[nI][1] ) + "_UNQ" )
			EndIf

			cTexto += "Foi alterada a chave única da tabela " + aSX2[nI][1] + CRLF
		EndIf

	EndIf

Next nI

cTexto += CRLF + "Final da Atualização" + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL



//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  02/07/2014
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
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
Local nPosVld   := 0
Local nSeqAtu   := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )

cTexto  += "Ínicio da Atualização" + " SX3" + CRLF + CRLF

aEstrut := { { "X3_ARQUIVO", 0 }, { "X3_ORDEM"  , 0 }, { "X3_CAMPO"  , 0 }, { "X3_TIPO"   , 0 }, { "X3_TAMANHO", 0 }, { "X3_DECIMAL", 0 }, ;
             { "X3_TITULO" , 0 }, { "X3_TITSPA" , 0 }, { "X3_TITENG" , 0 }, { "X3_DESCRIC", 0 }, { "X3_DESCSPA", 0 }, { "X3_DESCENG", 0 }, ;
             { "X3_PICTURE", 0 }, { "X3_VALID"  , 0 }, { "X3_USADO"  , 0 }, { "X3_RELACAO", 0 }, { "X3_F3"     , 0 }, { "X3_NIVEL"  , 0 }, ;
             { "X3_RESERV" , 0 }, { "X3_CHECK"  , 0 }, { "X3_TRIGGER", 0 }, { "X3_PROPRI" , 0 }, { "X3_BROWSE" , 0 }, { "X3_VISUAL" , 0 }, ;
             { "X3_CONTEXT", 0 }, { "X3_OBRIGAT", 0 }, { "X3_VLDUSER", 0 }, { "X3_CBOX"   , 0 }, { "X3_CBOXSPA", 0 }, { "X3_CBOXENG", 0 }, ;
             { "X3_PICTVAR", 0 }, { "X3_WHEN"   , 0 }, { "X3_INIBRW" , 0 }, { "X3_GRPSXG" , 0 }, { "X3_FOLDER" , 0 }, { "X3_PYME"   , 0 }, ;
             { "X3_AGRUP"  , 0 } }

aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )

//
// --- ATENÇÃO ---
// Coloque .F. na 2a. posição de cada elemento do array, para os dados do SX3
// que não serão atualizados quando o campo já existir.
//

//
// Campos Tabela RR0
//
aAdd( aSX3, { ;
	{'RR0'																	,.T.}, ; //X3_ARQUIVO
	{'01'																	,.T.}, ; //X3_ORDEM
	{'RR0_FILIAL'															,.T.}, ; //X3_CAMPO
	{'C'																	,.T.}, ; //X3_TIPO
	{8																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Filial'																,.T.}, ; //X3_TITULO
	{'Sucursal'																,.T.}, ; //X3_TITSPA
	{'Branch'																,.T.}, ; //X3_TITENG
	{'Filial'																,.T.}, ; //X3_DESCRIC
	{'Sucursal'																,.T.}, ; //X3_DESCSPA
	{'System Branch'														,.T.}, ; //X3_DESCENG
	{''																		,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;                   
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;                    
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{1																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(65)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{''																		,.T.}, ; //X3_PROPRI
	{'N'																	,.T.}, ; //X3_BROWSE
	{''																		,.T.}, ; //X3_VISUAL
	{''																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{'033'																	,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{'S'																	,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'RR0'																	,.T.}, ; //X3_ARQUIVO
	{'02'																	,.T.}, ; //X3_ORDEM
	{'RR0_DATA'																,.T.}, ; //X3_CAMPO
	{'D'																	,.T.}, ; //X3_TIPO
	{8																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Data'																	,.T.}, ; //X3_TITULO
	{'Fecha'																,.T.}, ; //X3_TITSPA
	{'Date'																	,.T.}, ; //X3_TITENG
	{'Data do Feriado'														,.T.}, ; //X3_DESCRIC
	{'Fecha del Feriado'													,.T.}, ; //X3_DESCSPA
	{'Date of Holiday'														,.T.}, ; //X3_DESCENG
	{''																		,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;               
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;                
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{1																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(65)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{''																		,.T.}, ; //X3_PROPRI
	{'S'																	,.T.}, ; //X3_BROWSE
	{'A'																	,.T.}, ; //X3_VISUAL
	{'R'																	,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{'S'																	,.T.}	, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'RR0'																	,.T.}, ; //X3_ARQUIVO
	{'03'																	,.T.}, ; //X3_ORDEM
	{'RR0_DESC'																,.T.}, ; //X3_CAMPO
	{'C'																	,.T.}, ; //X3_TIPO
	{30																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Descricao'															,.T.}, ; //X3_TITULO
	{'Descripcion'															,.T.}, ; //X3_TITSPA
	{'Description'															,.T.}, ; //X3_TITENG
	{'Descrição do Feriado'													,.T.}, ; //X3_DESCRIC
	{'Descripcion del Feriado'												,.T.}, ; //X3_DESCSPA
	{'Description of Holiday'												,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;                
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;                 
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{1																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(65)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{''																		,.T.}, ; //X3_PROPRI
	{'S'																	,.T.}, ; //X3_BROWSE
	{''																		,.T.}, ; //X3_VISUAL
	{''																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{'S'																	,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'RR0'																	,.T.}, ; //X3_ARQUIVO
	{'04'																	,.T.}, ; //X3_ORDEM
	{'RR0_TPEXT'															,.T.}, ; //X3_CAMPO
	{'C'																	,.T.}, ; //X3_TIPO
	{1																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'H.E.Normal'															,.T.}, ; //X3_TITULO
	{'H.E.Normal'															,.T.}, ; //X3_TITSPA
	{'Regular OT.'														,.T.}, ; //X3_TITENG
	{'Tipo de Hora Extra Normal'										,.T.}, ; //X3_DESCRIC
	{'Tipo de Hora Extra Normal'										,.T.}, ; //X3_DESCSPA
	{'Regular Overtime Type'												,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;               
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;               
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{1																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(65)													,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{''																		,.T.}, ; //X3_PROPRI
	{'S'																	,.T.}, ; //X3_BROWSE
	{''																		,.T.}, ; //X3_VISUAL
	{''																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{'#PonRetOpcBox(03)'													,.T.}, ; //X3_CBOX
	{'#PonRetOpcBox(03)'													,.T.}, ; //X3_CBOXSPA
	{'#PonRetOpcBox(03)'													,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{'S'																	,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'RR0'																	,.T.}, ; //X3_ARQUIVO
	{'05'																	,.T.}, ; //X3_ORDEM
	{'RR0_TPEXTN'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{1																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'H.E.Noturna'															,.T.}, ; //X3_TITULO
	{'H.E.Nocturna'															,.T.}, ; //X3_TITSPA
	{'Night OT.'																,.T.}, ; //X3_TITENG
	{'Tipo de Hora Extra Not.'												,.T.}, ; //X3_DESCRIC
	{'Tipo de Hora Extra Noct.'												,.T.}, ; //X3_DESCSPA
	{'Night Overtime Type'													,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;                 
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;                 
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{1																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(65)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{''																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{''																		,.T.}, ; //X3_VISUAL
	{''																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{'#PonRetOpcBox(03)'														,.T.}, ; //X3_CBOX
	{'#PonRetOpcBox(03)'														,.T.}, ; //X3_CBOXSPA
	{'#PonRetOpcBox(03)'														,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{'S'																		,.T.}, ; //X3_PYME
	{''																		, .T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'RR0'																	,.T.},; //X3_ARQUIVO
	{'06'																	,.T.},; //X3_ORDEM
	{'RR0_FIXO'																,.T.},; //X3_CAMPO
	{'C'																		,.T.},; //X3_TIPO
	{1																		,.T.},; //X3_TAMANHO
	{0																		,.T.},; //X3_DECIMAL
	{'Feriado Fixo'															,.T.},; //X3_TITULO
	{'Feriado Fijo'															,.T.},; //X3_TITSPA
	{'Fix. Holiday'															,.T.},; //X3_TITENG
	{'Feriado Fixo'															,.T.},; //X3_DESCRIC
	{'Feriado Fijo'															,.T.},; //X3_DESCSPA
	{'Fixed Holiday'															,.T.},; //X3_DESCENG
	{'@!'																	,.T.},; //X3_PICTURE
	{'Pertence("SN")'														,.T.},; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;                 
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;                 
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.},; //X3_USADO
	{''																		,.T.},; //X3_RELACAO
	{''																		,.T.},; //X3_F3
	{1																		,.T.},; //X3_NIVEL
	{Chr(254) + Chr(65)														,.T.},; //X3_RESERV
	{''																		,.T.},; //X3_CHECK
	{''																		,.T.},; //X3_TRIGGER
	{''																		,.T.},; //X3_PROPRI
	{'S'																		,.T.},; //X3_BROWSE
	{''																		,.T.},; //X3_VISUAL
	{''																		,.T.},; //X3_CONTEXT
	{''																		,.T.},; //X3_OBRIGAT
	{''																		,.T.},; //X3_VLDUSER
	{'#PonRetOpcBox(05)'														,.T.},; //X3_CBOX
	{'#PonRetOpcBox(05)'														,.T.},; //X3_CBOXSPA
	{'#PonRetOpcBox(05)'														,.T.},; //X3_CBOXENG
	{''																		,.T.},; //X3_PICTVAR
	{''																		,.T.},; //X3_WHEN
	{''																		,.T.},; //X3_INIBRW
	{''																		,.T.},; //X3_GRPSXG
	{''																		,.T.},; //X3_FOLDER
	{'S'																	,.T.},; //X3_PYME
	{''																		,.T.}}) //X3_AGRUP

aAdd( aSX3, { ;
	{'RR0'																	,.T.}, ; //X3_ARQUIVO
	{'07'																	,.T.}, ; //X3_ORDEM
	{'RR0_MESDIA'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{4																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Mes/Dia Feri'															,.T.}, ; //X3_TITULO
	{'Mes/Dia Fer'															,.T.}, ; //X3_TITSPA
	{'Hol. M/D'																,.T.}, ; //X3_TITENG
	{'Mes e Dia do Feriado'													,.T.}, ; //X3_DESCRIC
	{'Mes y Dia del Feriado'													,.T.}, ; //X3_DESCSPA
	{'Holiday Month and Day'													,.T.}, ; //X3_DESCENG
	{'9999'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;                
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;                
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{1																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(65)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{''																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{''																		,.T.}, ; //X3_VISUAL
	{''																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{'S'																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'RR0'																	,.T.}, ; //X3_ARQUIVO
	{'08'																	,.T.}, ; //X3_ORDEM
	{'RR0_RHEXP'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{6																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Contr.Exp.RH'															,.T.}, ; //X3_TITULO
	{'Contr.Exp.RH'															,.T.}, ; //X3_TITSPA
	{'HR Exp Ctrl'															,.T.}, ; //X3_TITENG
	{'Controle de Exportação RH'												,.T.}, ; //X3_DESCRIC
	{'Control Exportacion RRHH'												,.T.}, ; //X3_DESCSPA
	{'HR Export Control'														,.T.}, ; //X3_DESCENG
	{''																		,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;                
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;                
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{1																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(65)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{''																		,.T.}, ; //X3_PROPRI
	{''																		,.T.}, ; //X3_BROWSE
	{''																		,.T.}, ; //X3_VISUAL
	{''																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{'S'																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'RR0'																	,.T.}, ; //X3_ARQUIVO
	{'09'																	,.T.}, ; //X3_ORDEM
	{'RR0_CODCAL'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{6																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Codigo Calen'															,.T.}, ; //X3_TITULO
	{'Codigo Calen'															,.T.}, ; //X3_TITSPA
	{'Codigo Calen'															,.T.}, ; //X3_TITENG
	{'Codigo do Calendario'													,.T.}, ; //X3_DESCRIC
	{'Codigo do Calendario'													,.T.}, ; //X3_DESCSPA
	{'Codigo do Calendario'													,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;                
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;                
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP


//
// Campos Tabela TFF
//
aAdd( aSX3, { ;
	{'TFF'																	,.T.}, ; //X3_ARQUIVO
	{'31'																	,.T.}, ; //X3_ORDEM
	{'TFF_ESCALA'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{6																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Escala'																,.T.}, ; //X3_TITULO
	{'Escala'																,.T.}, ; //X3_TITSPA
	{'Escala'																,.T.}, ; //X3_TITENG
	{'Codigo da Escala'														,.T.}, ; //X3_DESCRIC
	{'Codigo da Escala'														,.T.}, ; //X3_DESCSPA
	{'Codigo da Escala'														,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;                
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;               
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{'TDW'																	,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{'S'																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TFF'																	,.T.}, ; //X3_ARQUIVO
	{'32'																	,.T.}, ; //X3_ORDEM
	{'TFF_NOMESC'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{60																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Desc. Escala'															,.T.}, ; //X3_TITULO
	{'Desc. Escala'															,.T.}, ; //X3_TITSPA
	{'Desc. Escala'															,.T.}, ; //X3_TITENG
	{'Descricao da Escala'													,.T.}, ; //X3_DESCRIC
	{'Descricao da Escala'													,.T.}, ; //X3_DESCSPA
	{'Descricao da Escala'													,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;                
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;                
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{'ATINIPADMVC(' + DUPLAS  + 'TECA740' + DUPLAS  + ',' + DUPLAS  + 'TFF_RH,' + DUPLAS  + ',' + SIMPLES + 'TDW_DESC' + SIMPLES + ',' + SIMPLES + 'TDW' + SIMPLES + ',1, ' + DUPLAS  + 'XFILIAL(' + SIMPLES + 'TDW' + SIMPLES + ')+TFF->TFF_ESCALA' + DUPLAS  + ')',.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'V'																		,.T.}, ; //X3_VISUAL
	{'V'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TFF'																	,.T.}, ; //X3_ARQUIVO
	{'33'																	,.T.}, ; //X3_ORDEM
	{'TFF_CALEND'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{6																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Calendario'															,.T.}, ; //X3_TITULO
	{'Calendario'															,.T.}, ; //X3_TITSPA
	{'Calendario'															,.T.}, ; //X3_TITENG
	{'Codigo do Calendario'													,.T.}, ; //X3_DESCRIC
	{'Codigo do Calendario'													,.T.}, ; //X3_DESCSPA
	{'Codigo do Calendario'													,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{'Vazio() .OR. ExistCpo("AC0")'											,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{'AC0'																	,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{'S'																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TFF'																	,.T.}, ; //X3_ARQUIVO
	{'34'																	,.T.}, ; //X3_ORDEM
	{'TFF_DSCALE'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{30																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Desc. Calend'															,.T.}, ; //X3_TITULO
	{'Desc. Calend'															,.T.}, ; //X3_TITSPA
	{'Desc. Calend'															,.T.}, ; //X3_TITENG
	{'Descricao do Calendario'												,.T.}, ; //X3_DESCRIC
	{'Descricao do Calendario'												,.T.}, ; //X3_DESCSPA
	{'Descricao do Calendario'												,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{'ATINIPADMVC(' + DUPLAS  + 'TECA740' + DUPLAS  + ',' + DUPLAS  + 'TFF_RH' + DUPLAS  + ',' + SIMPLES + 'AC0_DESC' + SIMPLES + ',' + SIMPLES + 'AC0' + SIMPLES + ',1, ' + DUPLAS  + 'XFILIAL(' + SIMPLES + 'AC0' + SIMPLES + ')+TFF->TFF_CALEND' + DUPLAS  + ')',.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'V'																		,.T.}, ; //X3_VISUAL
	{'V'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP
	
	
	
//
// Campos Tabela AC0
//
aAdd( aSX3, { ;
	{'AC0'																	,.T.}, ; //X3_ARQUIVO
	{'01'																	,.T.}, ; //X3_ORDEM
	{'AC0_FILIAL'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{8																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Filial'																,.T.}, ; //X3_TITULO
	{'Sucursal'																,.T.}, ; //X3_TITSPA
	{'Branch'																,.T.}, ; //X3_TITENG
	{'Filial do Sistema'														,.T.}, ; //X3_DESCRIC
	{'Sucursal'																,.T.}, ; //X3_DESCSPA
	{'Branch of the System'													,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{1																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{''																		,.T.}, ; //X3_VISUAL
	{''																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{'033'																	,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'AC0'																	,.T.}, ; //X3_ARQUIVO
	{'02'																	,.T.}, ; //X3_ORDEM
	{'AC0_CODIGO'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{6																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Codigo'																,.T.}, ; //X3_TITULO
	{'Codigo'																,.T.}, ; //X3_TITSPA
	{'Codigo'																,.T.}, ; //X3_TITENG
	{'Codigo do Feriado'														,.T.}, ; //X3_DESCRIC
	{'Codigo do Feriado'														,.T.}, ; //X3_DESCSPA
	{'Codigo do Feriado'														,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'AC0'																	,.T.}, ; //X3_ARQUIVO
	{'03'																	,.T.}, ; //X3_ORDEM
	{'AC0_DESC'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{30																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Descricao'																,.T.}, ; //X3_TITULO
	{'Descricao'																,.T.}, ; //X3_TITSPA
	{'Descricao'																,.T.}, ; //X3_TITENG
	{'Descricao do Feriado'													,.T.}, ; //X3_DESCRIC
	{'Descricao do Feriado'													,.T.}, ; //X3_DESCSPA
	{'Descricao do Feriado'													,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP
	
	
	
//
// Campos Tabela TDW
//
aAdd( aSX3, { ;
	{'TDW'																	,.T.}, ; //X3_ARQUIVO
	{'01'																	,.T.}, ; //X3_ORDEM
	{'TDW_FILIAL'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{8																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Filial'																,.T.}, ; //X3_TITULO
	{'Sucursal'																,.T.}, ; //X3_TITSPA
	{'Branch'																,.T.}, ; //X3_TITENG
	{'Filial do Sistema'														,.T.}, ; //X3_DESCRIC
	{'Sucursal'																,.T.}, ; //X3_DESCSPA
	{'Branch of the System'													,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{1																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{''																		,.T.}, ; //X3_VISUAL
	{''																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{'033'																	,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TDW'																	,.T.}, ; //X3_ARQUIVO
	{'02'																	,.T.}, ; //X3_ORDEM
	{'TDW_COD'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{6																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Codigo'																,.T.}, ; //X3_TITULO
	{'Codigo'																,.T.}, ; //X3_TITSPA
	{'Codigo'																,.T.}, ; //X3_TITENG
	{'Codigo'																,.T.}, ; //X3_DESCRIC
	{'Codigo'																,.T.}, ; //X3_DESCSPA
	{'Codigo'																,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{"ExistChav('TDW')"														,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{'GETSXENUM("TDW", "TDW_COD")'											,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TDW'																	,.T.}, ; //X3_ARQUIVO
	{'03'																	,.T.}, ; //X3_ORDEM
	{'TDW_DESC'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{60																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Escala'																,.T.}, ; //X3_TITULO
	{'Escala'																,.T.}, ; //X3_TITSPA
	{'Escala'																,.T.}, ; //X3_TITENG
	{'Escala'																,.T.}, ; //X3_DESCRIC
	{'Escala'																,.T.}, ; //X3_DESCSPA
	{'Escala'																,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TDW'																	,.T.}, ; //X3_ARQUIVO
	{'04'																	,.T.}, ; //X3_ORDEM
	{'TDW_STATUS'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{1																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Status'																,.T.}, ; //X3_TITULO
	{'Status'																,.T.}, ; //X3_TITSPA
	{'Status'																,.T.}, ; //X3_TITENG
	{'Status'																,.T.}, ; //X3_DESCRIC
	{'Status'																,.T.}, ; //X3_DESCSPA
	{'Status'																,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{'Pertence("12")'														,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{'1=Ativa;2=Inativa'														,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TDW'																	,.T.}, ; //X3_ARQUIVO
	{'05'																	,.T.}, ; //X3_ORDEM
	{'TDW_STACFG'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{1																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Status Conf.'															,.T.}, ; //X3_TITULO
	{'Status Conf.'															,.T.}, ; //X3_TITSPA
	{'Status Conf.'															,.T.}, ; //X3_TITENG
	{'Status da Configuracao'												,.T.}, ; //X3_DESCRIC
	{'Status da Configuracao'												,.T.}, ; //X3_DESCSPA
	{'Status da Configuracao'												,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{'Pertence("12")'														,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{'1=Escala Configurada;2=Escala Inconsistente'							,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

//
// Campos Tabela TDX
//
aAdd( aSX3, { ;
	{'TDX'																	,.T.}, ; //X3_ARQUIVO
	{'01'																	,.T.}, ; //X3_ORDEM
	{'TDX_FILIAL'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{8																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Filial'																,.T.}, ; //X3_TITULO
	{'Sucursal'																,.T.}, ; //X3_TITSPA
	{'Branch'																,.T.}, ; //X3_TITENG
	{'Filial do Sistema'														,.T.}, ; //X3_DESCRIC
	{'Sucursal'																,.T.}, ; //X3_DESCSPA
	{'Branch of the System'													,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{1																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{''																		,.T.}, ; //X3_VISUAL
	{''																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{'033'																	,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TDX'																	,.T.}, ; //X3_ARQUIVO
	{'02'																	,.T.}, ; //X3_ORDEM
	{'TDX_COD'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{6																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Codigo'																,.T.}, ; //X3_TITULO
	{'Codigo'																,.T.}, ; //X3_TITSPA
	{'Codigo'																,.T.}, ; //X3_TITENG
	{'Codigo'																,.T.}, ; //X3_DESCRIC
	{'Codigo'																,.T.}, ; //X3_DESCSPA
	{'Codigo'																,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{'ExistChav("TDX")'														,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{'GETSXENUM("TDX", "TDX_COD")'											,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TDX'																	,.T.}, ; //X3_ARQUIVO
	{'03'																	,.T.}, ; //X3_ORDEM
	{'TDX_CODTDW'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{6																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Escala'																,.T.}, ; //X3_TITULO
	{'Escala'																,.T.}, ; //X3_TITSPA
	{'Escala'																,.T.}, ; //X3_TITENG
	{'Escala'																,.T.}, ; //X3_DESCRIC
	{'Escala'																,.T.}, ; //X3_DESCSPA
	{'Escala'																,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{'ExistCpo("TDW")'														,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TDX'																	,.T.}, ; //X3_ARQUIVO
	{'04'																	,.T.}, ; //X3_ORDEM
	{'TDX_TURNO'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{3																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Turno'																	,.T.}, ; //X3_TITULO
	{'Turno'																	,.T.}, ; //X3_TITSPA
	{'Turno'																	,.T.}, ; //X3_TITENG
	{'Turno'																	,.T.}, ; //X3_DESCRIC
	{'Turno'																	,.T.}, ; //X3_DESCSPA
	{'Turno'																	,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{'Vazio() .Or. ExistCpo("SR6")'											,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{'SR6'																	,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TDX'																	,.T.}, ; //X3_ARQUIVO
	{'05'																	,.T.}, ; //X3_ORDEM
	{'TDX_DESTUR'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{50																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Desc. Turno'															,.T.}, ; //X3_TITULO
	{'Desc. Turno'															,.T.}, ; //X3_TITSPA
	{'Desc. Turno'															,.T.}, ; //X3_TITENG
	{'Descricao do Turno'													,.T.}, ; //X3_DESCRIC
	{'Descricao do Turno'													,.T.}, ; //X3_DESCSPA
	{'Descricao do Turno'													,.T.}, ; //X3_DESCENG
	{''																		,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{'If(!INCLUI, At580Init(TDX->TDX_TURNO), "")'															,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'V'																		,.T.}, ; //X3_VISUAL
	{'V'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TDX'																	,.T.}, ; //X3_ARQUIVO
	{'06'																	,.T.}, ; //X3_ORDEM
	{'TDX_SEQTUR'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{2																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Seq. Turno'															,.T.}, ; //X3_TITULO
	{'Seq. Turno'															,.T.}, ; //X3_TITSPA
	{'Seq. Turno'															,.T.}, ; //X3_TITENG
	{'Sequencia do turno'													,.T.}, ; //X3_DESCRIC
	{'Sequencia do turno'													,.T.}, ; //X3_DESCSPA
	{'Sequencia do turno'													,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TDX'																	,.T.}, ; //X3_ARQUIVO
	{'07'																	,.T.}, ; //X3_ORDEM
	{'TDX_QUANT'																,.T.}, ; //X3_CAMPO
	{'N'																		,.T.}, ; //X3_TIPO
	{3																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Quantidade'															,.T.}, ; //X3_TITULO
	{'Quantidade'															,.T.}, ; //X3_TITSPA
	{'Quantidade'															,.T.}, ; //X3_TITENG
	{'Quantidade'															,.T.}, ; //X3_DESCRIC
	{'Quantidade'															,.T.}, ; //X3_DESCSPA
	{'Quantidade'															,.T.}, ; //X3_DESCENG
	{'@E 999'																,.T.}, ; //X3_PICTURE
	{'Positivo()'															,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TDX'																	,.T.}, ; //X3_ARQUIVO
	{'08'																	,.T.}, ; //X3_ORDEM
	{'TDX_TIPO'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{1																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Tipo'																	,.T.}, ; //X3_TITULO
	{'Tipo'																	,.T.}, ; //X3_TITSPA
	{'Tipo'																	,.T.}, ; //X3_TITENG
	{'Tipo do Recurso'														,.T.}, ; //X3_DESCRIC
	{'Tipo do Recurso'														,.T.}, ; //X3_DESCSPA
	{'Tipo do Recurso'														,.T.}, ; //X3_DESCENG
	{''																		,.T.}, ; //X3_PICTURE
	{'Pertence("12345")'														,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{'"1"'																	,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{'1=Efetivo;2=Folguista;3=Almocista;4=Jantista;5=Ferista'				,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TDX'																	,.T.}, ; //X3_ARQUIVO
	{'09'																	,.T.}, ; //X3_ORDEM
	{'TDX_STATUS'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{1																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Status'																,.T.}, ; //X3_TITULO
	{'Status'																,.T.}, ; //X3_TITSPA
	{'Status'																,.T.}, ; //X3_TITENG
	{'Status'																,.T.}, ; //X3_DESCRIC
	{'Status'																,.T.}, ; //X3_DESCSPA
	{'Status'																,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{'Pertence("123")'														,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{'1=Configurado;2=Nao Configurado;3=Configuracao Inconsistente'			,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

//
// Campos Tabela TDY
//
aAdd( aSX3, { ;
	{'TDY'																	,.T.}, ; //X3_ARQUIVO
	{'01'																	,.T.}, ; //X3_ORDEM
	{'TDY_FILIAL'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{8																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Filial'																,.T.}, ; //X3_TITULO
	{'Sucursal'																,.T.}, ; //X3_TITSPA
	{'Branch'																,.T.}, ; //X3_TITENG
	{'Filial do Sistema'														,.T.}, ; //X3_DESCRIC
	{'Sucursal'																,.T.}, ; //X3_DESCSPA
	{'Branch of the System'													,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{1																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{''																		,.T.}, ; //X3_VISUAL
	{''																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{'033'																	,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TDY'																	,.T.}, ; //X3_ARQUIVO
	{'02'																	,.T.}, ; //X3_ORDEM
	{'TDY_COD'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{6																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Codigo'																,.T.}, ; //X3_TITULO
	{'Codigo'																,.T.}, ; //X3_TITSPA
	{'Codigo'																,.T.}, ; //X3_TITENG
	{'Codigo'																,.T.}, ; //X3_DESCRIC
	{'Codigo'																,.T.}, ; //X3_DESCSPA
	{'Codigo'																,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{'ExistChav("TDY")'														,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{'GETSXENUM("TDY", "TDY_COD")'											,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TDY'																	,.T.}, ; //X3_ARQUIVO
	{'03'																	,.T.}, ; //X3_ORDEM
	{'TDY_DIASEM'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{1																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Dia da Sem.'															,.T.}, ; //X3_TITULO
	{'Dia da Sem.'															,.T.}, ; //X3_TITSPA
	{'Dia da Sem.'															,.T.}, ; //X3_TITENG
	{'Dia da Semana'															,.T.}, ; //X3_DESCRIC
	{'Dia da Semana'															,.T.}, ; //X3_DESCSPA
	{'Dia da Semana'															,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{'Pertence("1234567")'													,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{'1=Domingo;2=Segunda;3=Terca;4=Quarta;5=Quinta;6=Sexta;7=Sabado'		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

	
aAdd( aSX3, { ;
	{ 'TDY'																	, .T. }, ; //X3_ARQUIVO
	{ '04'																	, .T. }, ; //X3_ORDEM
	{ 'TDY_ENTRA1'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 5																		, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ '1ª Entrada'															, .T. }, ; //X3_TITULO
	{ '1ª Entrada'															, .T. }, ; //X3_TITSPA
	{ '1ª Entrada'															, .T. }, ; //X3_TITENG
	{ '1ª Entrada'															, .T. }, ; //X3_DESCRIC
	{ '1ª Entrada'															, .T. }, ; //X3_DESCSPA
	{ '1ª Entrada'															, .T. }, ; //X3_DESCENG
	{ '@E 99.99'															, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'U'																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'TDY'																	, .T. }, ; //X3_ARQUIVO
	{ '05'																	, .T. }, ; //X3_ORDEM
	{ 'TDY_SAIDA1'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 5																		, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ '1ª Saida'															, .T. }, ; //X3_TITULO
	{ '1ª Saida'															, .T. }, ; //X3_TITSPA
	{ '1ª Saida'															, .T. }, ; //X3_TITENG
	{ '1ª Saida'															, .T. }, ; //X3_DESCRIC
	{ '1ª Saida'															, .T. }, ; //X3_DESCSPA
	{ '1ª Saida'															, .T. }, ; //X3_DESCENG
	{ '@E 99.99'															, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'U'																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP	
	
aAdd( aSX3, { ;
	{'TDY'																	,.T.}, ; //X3_ARQUIVO
	{'06'																	,.T.}, ; //X3_ORDEM
	{'TDY_ENTRA2'															,.T.}, ; //X3_CAMPO
	{'N'																		,.T.}, ; //X3_TIPO
	{5																		,.T.}, ; //X3_TAMANHO
	{2																		,.T.}, ; //X3_DECIMAL
	{'2ª Entrada'															,.T.}, ; //X3_TITULO
	{'2ª Entrada'															,.T.}, ; //X3_TITSPA
	{'2ª Entrada'															,.T.}, ; //X3_TITENG
	{'2ª Entrada'															,.T.}, ; //X3_DESCRIC
	{'2ª Entrada'															,.T.}, ; //X3_DESCSPA
	{'2ª Entrada'															,.T.}, ; //X3_DESCENG
	{'@E 99.99'																,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TDY'																	,.T.}, ; //X3_ARQUIVO
	{'07'																	,.T.}, ; //X3_ORDEM
	{'TDY_SAIDA2'															,.T.}, ; //X3_CAMPO
	{'N'																		,.T.}, ; //X3_TIPO
	{5																		,.T.}, ; //X3_TAMANHO
	{2																		,.T.}, ; //X3_DECIMAL
	{'2ª Saida'																,.T.}, ; //X3_TITULO
	{'2ª Saida'																,.T.}, ; //X3_TITSPA
	{'2ª Saida'																,.T.}, ; //X3_TITENG
	{'2ª Saida'																,.T.}, ; //X3_DESCRIC
	{'2ª Saida'																,.T.}, ; //X3_DESCSPA
	{'2ª Saida'																,.T.}, ; //X3_DESCENG
	{'@E 99.99'																,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TDY'																	,.T.}, ; //X3_ARQUIVO
	{'08'																	,.T.}, ; //X3_ORDEM
	{'TDY_ENTRA3'															,.T.}, ; //X3_CAMPO
	{'N'																		,.T.}, ; //X3_TIPO
	{5																		,.T.}, ; //X3_TAMANHO
	{2																		,.T.}, ; //X3_DECIMAL
	{'3ª Entrada'															,.T.}, ; //X3_TITULO
	{'3ª Entrada'															,.T.}, ; //X3_TITSPA
	{'3ª Entrada'															,.T.}, ; //X3_TITENG
	{'3ª Entrada'															,.T.}, ; //X3_DESCRIC
	{'3ª Entrada'															,.T.}, ; //X3_DESCSPA
	{'3ª Entrada'															,.T.}, ; //X3_DESCENG
	{'@E 99.99'																,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TDY'																	,.T.}, ; //X3_ARQUIVO
	{'09'																	,.T.}, ; //X3_ORDEM
	{'TDY_SAIDA3'															,.T.}, ; //X3_CAMPO
	{'N'																		,.T.}, ; //X3_TIPO
	{5																		,.T.}, ; //X3_TAMANHO
	{2																		,.T.}, ; //X3_DECIMAL
	{'3ª Saida'																,.T.}, ; //X3_TITULO
	{'3ª Saida'																,.T.}, ; //X3_TITSPA
	{'3ª Saida'																,.T.}, ; //X3_TITENG
	{'3ª Saida'																,.T.}, ; //X3_DESCRIC
	{'3ª Saida'																,.T.}, ; //X3_DESCSPA
	{'3ª Saida'																,.T.}, ; //X3_DESCENG
	{'@E 99.99'																,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TDY'																	,.T.}, ; //X3_ARQUIVO
	{'10'																	,.T.}, ; //X3_ORDEM
	{'TDY_ENTRA4'															,.T.}, ; //X3_CAMPO
	{'N'																		,.T.}, ; //X3_TIPO
	{5																		,.T.}, ; //X3_TAMANHO
	{2																		,.T.}, ; //X3_DECIMAL
	{'4ª Entrada'															,.T.}, ; //X3_TITULO
	{'4ª Entrada'															,.T.}, ; //X3_TITSPA
	{'4ª Entrada'															,.T.}, ; //X3_TITENG
	{'4ª Entrada'															,.T.}, ; //X3_DESCRIC
	{'4ª Entrada'															,.T.}, ; //X3_DESCSPA
	{'4ª Entrada'															,.T.}, ; //X3_DESCENG
	{'@E 99.99'																,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TDY'																	,.T.}, ; //X3_ARQUIVO
	{'11'																	,.T.}, ; //X3_ORDEM
	{'TDY_SAIDA4'															,.T.}, ; //X3_CAMPO
	{'N'																		,.T.}, ; //X3_TIPO
	{5																		,.T.}, ; //X3_TAMANHO
	{2																		,.T.}, ; //X3_DECIMAL
	{'4ª Saida'																,.T.}, ; //X3_TITULO
	{'4ª Saida'																,.T.}, ; //X3_TITSPA
	{'4ª Saida'																,.T.}, ; //X3_TITENG
	{'4ª Saida'																,.T.}, ; //X3_DESCRIC
	{'4ª Saida'																,.T.}, ; //X3_DESCSPA
	{'4ª Saida'																,.T.}, ; //X3_DESCENG
	{'@E 99.99'																,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TDY'																	,.T.}, ; //X3_ARQUIVO
	{'14'																	,.T.}, ; //X3_ORDEM
	{'TDY_HREXT'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{1																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Hora Extra'															,.T.}, ; //X3_TITULO
	{'Hora Extra'															,.T.}, ; //X3_TITSPA
	{'Hora Extra'															,.T.}, ; //X3_TITENG
	{'Hora Extra'															,.T.}, ; //X3_DESCRIC
	{'Hora Extra'															,.T.}, ; //X3_DESCSPA
	{'Hora Extra'															,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{'Pertence("12")'														,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{'"2"'																	,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{'1=Normal;2=F.T.'													,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TDY'																	,.T.}, ; //X3_ARQUIVO
	{'15'																	,.T.}, ; //X3_ORDEM
	{'TDY_CODTDX'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{6																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Cod.Conf.Esc'															,.T.}, ; //X3_TITULO
	{'Cod.Conf.Esc'															,.T.}, ; //X3_TITSPA
	{'Cod.Conf.Esc'															,.T.}, ; //X3_TITENG
	{'Codigo Conf. Escala'													,.T.}, ; //X3_DESCRIC
	{'Codigo Conf. Escala'													,.T.}, ; //X3_DESCSPA
	{'Codigo Conf. Escala'													,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{'ExistCpo("TDX")'														,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TDY'																	,.T.}, ; //X3_ARQUIVO
	{'16'																	,.T.}, ; //X3_ORDEM
	{'TDY_FERIAD'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{1																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Feriado'																,.T.}, ; //X3_TITULO
	{'Feriado'																,.T.}, ; //X3_TITSPA
	{'Feriado'																,.T.}, ; //X3_TITENG
	{'Feriado'																,.T.}, ; //X3_DESCRIC
	{'Feriado'																,.T.}, ; //X3_DESCSPA
	{'Feriado'																,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{'"2"'																	,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{'1=Sim;2=Nao'															,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TDY'																	,.T.}, ; //X3_ARQUIVO
	{'17'																	,.T.}, ; //X3_ORDEM
	{'TDY_TROSEQ'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{1																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Troca Seq.'															,.T.}, ; //X3_TITULO
	{'Troca Seq.'															,.T.}, ; //X3_TITSPA
	{'Troca Seq.'															,.T.}, ; //X3_TITENG
	{'Troca Sequencia'														,.T.}, ; //X3_DESCRIC
	{'Troca Sequencia'														,.T.}, ; //X3_DESCSPA
	{'Troca Sequencia'														,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{'Pertence("12")'														,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{'"2"'																	,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{'1=Sim;2=Nao'															,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TDY'																	,.T.}, ; //X3_ARQUIVO
	{'18'																	,.T.}, ; //X3_ORDEM
	{'TDY_HORMEN'															,.T.}, ; //X3_CAMPO
	{'N'																		,.T.}, ; //X3_TIPO
	{5																		,.T.}, ; //X3_TAMANHO
	{2																		,.T.}, ; //X3_DECIMAL
	{'Limite.Inf'															,.T.}, ; //X3_TITULO
	{'Limite.Inf'															,.T.}, ; //X3_TITSPA
	{'Limite.Inf'															,.T.}, ; //X3_TITENG
	{'Limite.Inferior'														,.T.}, ; //X3_DESCRIC
	{'Limite.Inferior'														,.T.}, ; //X3_DESCSPA
	{'Limite.Inferior'														,.T.}, ; //X3_DESCENG
	{'@E 99.99'																,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{'VAL(SUPERGETMV("MV_HORMENO"))'											,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TDY'																	,.T.}, ; //X3_ARQUIVO
	{'19'																	,.T.}, ; //X3_ORDEM
	{'TDY_HORMAI'															,.T.}, ; //X3_CAMPO
	{'N'																		,.T.}, ; //X3_TIPO
	{5																		,.T.}, ; //X3_TAMANHO
	{2																		,.T.}, ; //X3_DECIMAL
	{'Limite Sup.'															,.T.}, ; //X3_TITULO
	{'Limite Sup.'															,.T.}, ; //X3_TITSPA
	{'Limite Sup.'															,.T.}, ; //X3_TITENG
	{'Limite Superior'														,.T.}, ; //X3_DESCRIC
	{'Limite Superior'														,.T.}, ; //X3_DESCSPA
	{'Limite Superior'														,.T.}, ; //X3_DESCENG
	{'@E 99.99'																,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{'VAL(SUPERGETMV("MV_HORMAIS"))'											,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

//
// Campos Tabela TGW
//
aAdd( aSX3, { ;
	{'TGW'																	,.T.}, ; //X3_ARQUIVO
	{'01'																	,.T.}, ; //X3_ORDEM
	{'TGW_FILIAL'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{8																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Filial'																,.T.}, ; //X3_TITULO
	{'Sucursal'																,.T.}, ; //X3_TITSPA
	{'Branch'																,.T.}, ; //X3_TITENG
	{'Filial do Sistema'														,.T.}, ; //X3_DESCRIC
	{'Sucursal'																,.T.}, ; //X3_DESCSPA
	{'Branch of the System'													,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{1																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{''																		,.T.}, ; //X3_VISUAL
	{''																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{'033'																	,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGW'																	,.T.}, ; //X3_ARQUIVO
	{'02'																	,.T.}, ; //X3_ORDEM
	{'TGW_COD'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{6																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Codigo'																,.T.}, ; //X3_TITULO
	{'Codigo'																,.T.}, ; //X3_TITSPA
	{'Codigo'																,.T.}, ; //X3_TITENG
	{'Codigo'																,.T.}, ; //X3_DESCRIC
	{'Codigo'																,.T.}, ; //X3_DESCSPA
	{'Codigo'																,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{"ExistChav('TGW')"														,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{'GETSXENUM("TGW", "TGW_COD")'											,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGW'																	,.T.}, ; //X3_ARQUIVO
	{'03'																	,.T.}, ; //X3_ORDEM
	{'TGW_EFETDX'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{6																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Efetivo'																,.T.}, ; //X3_TITULO
	{'Efetivo'																,.T.}, ; //X3_TITSPA
	{'Efetivo'																,.T.}, ; //X3_TITENG
	{'Codigo do Efetivo'														,.T.}, ; //X3_DESCRIC
	{'Codigo do Efetivo'														,.T.}, ; //X3_DESCSPA
	{'Codigo do Efetivo'														,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{'ExistCpo("TDX")'														,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGW'																	,.T.}, ; //X3_ARQUIVO
	{'04'																	,.T.}, ; //X3_ORDEM
	{'TGW_DIASEM'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{1																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Dia da Sem.'															,.T.}, ; //X3_TITULO
	{'Dia da Sem.'															,.T.}, ; //X3_TITSPA
	{'Dia da Sem.'															,.T.}, ; //X3_TITENG
	{'Dia da Semana'															,.T.}, ; //X3_DESCRIC
	{'Dia da Semana'															,.T.}, ; //X3_DESCSPA
	{'Dia da Semana'															,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{'Pertence("1234567")'													,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{'"1"'																	,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{'1=Domingo;2=Segunda;3=Terca;4=Quarta;5=Quinta;6=Sexta;7=Sabado'		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGW'																	,.T.}, ; //X3_ARQUIVO
	{'05'																	,.T.}, ; //X3_ORDEM
	{'TGW_HORINI'															,.T.}, ; //X3_CAMPO
	{'N'																		,.T.}, ; //X3_TIPO
	{5																		,.T.}, ; //X3_TAMANHO
	{2																		,.T.}, ; //X3_DECIMAL
	{'Entrada'																,.T.}, ; //X3_TITULO
	{'Entrada'																,.T.}, ; //X3_TITSPA
	{'Entrada'																,.T.}, ; //X3_TITENG
	{'Hora de Entrada'														,.T.}, ; //X3_DESCRIC
	{'Hora de Entrada'														,.T.}, ; //X3_DESCSPA
	{'Hora de Entrada'														,.T.}, ; //X3_DESCENG
	{'@E 99.99'																,.T.}, ; //X3_PICTURE
	{'VldHora(FwFldGet("TGW_HORINI"))'										,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGW'																	,.T.}, ; //X3_ARQUIVO
	{'06'																	,.T.}, ; //X3_ORDEM
	{'TGW_HORFIM'															,.T.}, ; //X3_CAMPO
	{'N'																		,.T.}, ; //X3_TIPO
	{5																		,.T.}, ; //X3_TAMANHO
	{2																		,.T.}, ; //X3_DECIMAL
	{'Saida'																	,.T.}, ; //X3_TITULO
	{'Saida'																	,.T.}, ; //X3_TITSPA
	{'Saida'																	,.T.}, ; //X3_TITENG
	{'Hora de Saida'															,.T.}, ; //X3_DESCRIC
	{'Hora de Saida'															,.T.}, ; //X3_DESCSPA
	{'Hora de Saida'															,.T.}, ; //X3_DESCENG
	{'@E 99.99'																,.T.}, ; //X3_PICTURE
	{'VldHora(FwFldGet("TGW_HORFIM"))'										,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGW'																	,.T.}, ; //X3_ARQUIVO
	{'07'																	,.T.}, ; //X3_ORDEM
	{'TGW_STATUS'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{1																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Status'																,.T.}, ; //X3_TITULO
	{'Status'																,.T.}, ; //X3_TITSPA
	{'Status'																,.T.}, ; //X3_TITENG
	{'Status'																,.T.}, ; //X3_DESCRIC
	{'Status'																,.T.}, ; //X3_DESCSPA
	{'Status'																,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{'Pertence("123")'														,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{'"2"'																	,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{'1=Trabalha;2=Folga;3=Intervalo'										,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGW'																	,.T.}, ; //X3_ARQUIVO
	{'08'																	,.T.}, ; //X3_ORDEM
	{'TGW_COBTDX'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{2																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Cobertura'																,.T.}, ; //X3_TITULO
	{'Cobertura'																,.T.}, ; //X3_TITSPA
	{'Cobertura'																,.T.}, ; //X3_TITENG
	{'Item da cobertura'														,.T.}, ; //X3_DESCRIC
	{'Codigo da Cobertura'													,.T.}, ; //X3_DESCSPA
	{'Codigo da Cobertura'													,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{'TGWCOB'																,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGW'																	,.T.}, ; //X3_ARQUIVO
	{'09'																	,.T.}, ; //X3_ORDEM
	{'TGW_COBTIP'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{1																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Tipo'																	,.T.}, ; //X3_TITULO
	{'Tipo'																	,.T.}, ; //X3_TITSPA
	{'Tipo'																	,.T.}, ; //X3_TITENG
	{'Tipo da cobertura'														,.T.}, ; //X3_DESCRIC
	{'Tipo da cobertura'														,.T.}, ; //X3_DESCSPA
	{'Tipo da cobertura'														,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'V'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{'1=Folguista;2=Almocista;3=Jantista;4=Ferista'							,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

//
// Campos Tabela TGX
//
aAdd( aSX3, { ;
	{'TGX'																	,.T.}, ; //X3_ARQUIVO
	{'01'																	,.T.}, ; //X3_ORDEM
	{'TGX_FILIAL'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{8																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Filial'																,.T.}, ; //X3_TITULO
	{'Sucursal'																,.T.}, ; //X3_TITSPA
	{'Branch'																,.T.}, ; //X3_TITENG
	{'Filial do Sistema'														,.T.}, ; //X3_DESCRIC
	{'Sucursal'																,.T.}, ; //X3_DESCSPA
	{'Branch of the System'													,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{1																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{''																		,.T.}, ; //X3_VISUAL
	{''																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{'033'																	,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGX'																	,.T.}, ; //X3_ARQUIVO
	{'02'																	,.T.}, ; //X3_ORDEM
	{'TGX_COD'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{6																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Codigo'																,.T.}, ; //X3_TITULO
	{'Codigo'																,.T.}, ; //X3_TITSPA
	{'Codigo'																,.T.}, ; //X3_TITENG
	{'Codigo'																,.T.}, ; //X3_DESCRIC
	{'Codigo'																,.T.}, ; //X3_DESCSPA
	{'Codigo'																,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{'ExistChav("TGX")'																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{'GETSXENUM("TGX", "TGX_COD")'											,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGX'																	,.T.}, ; //X3_ARQUIVO
	{'03'																	,.T.}, ; //X3_ORDEM
	{'TGX_CODTDW'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{6																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Escala'																,.T.}, ; //X3_TITULO
	{'Escala'																,.T.}, ; //X3_TITSPA
	{'Escala'																,.T.}, ; //X3_TITENG
	{'Escala'																,.T.}, ; //X3_DESCRIC
	{'Escala'																,.T.}, ; //X3_DESCSPA
	{'Escala'																,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{'ExistCpo("TDW")'														,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGX'																	,.T.}, ; //X3_ARQUIVO
	{'04'																	,.T.}, ; //X3_ORDEM
	{'TGX_QUANT'																,.T.}, ; //X3_CAMPO
	{'N'																		,.T.}, ; //X3_TIPO
	{3																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Quantidade'															,.T.}, ; //X3_TITULO
	{'Quantidade'															,.T.}, ; //X3_TITSPA
	{'Quantidade'															,.T.}, ; //X3_TITENG
	{'Quantidade'															,.T.}, ; //X3_DESCRIC
	{'Quantidade'															,.T.}, ; //X3_DESCSPA
	{'Quantidade'															,.T.}, ; //X3_DESCENG
	{'@E 999'																,.T.}, ; //X3_PICTURE
	{'Positivo()'															,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGX'																	,.T.}, ; //X3_ARQUIVO
	{'05'																	,.T.}, ; //X3_ORDEM
	{'TGX_TIPO'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{1																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Tipo'																	,.T.}, ; //X3_TITULO
	{'Tipo'																	,.T.}, ; //X3_TITSPA
	{'Tipo'																	,.T.}, ; //X3_TITENG
	{'Tipo cobertura'														,.T.}, ; //X3_DESCRIC
	{'Tipo cobertura'														,.T.}, ; //X3_DESCSPA
	{'Tipo cobertura'														,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{'Pertence("1234")'														,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{'"1"'																	,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{'1=Folguista;2=Almocista;3=Jantista;4=Ferista'							,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGX'																	,.T.}, ; //X3_ARQUIVO
	{'07'																	,.T.}, ; //X3_ORDEM
	{'TGX_ITEM'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{2																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Item'																	,.T.}, ; //X3_TITULO
	{'Item'																	,.T.}, ; //X3_TITSPA
	{'Item'																	,.T.}, ; //X3_TITENG
	{'Item da cobertura'														,.T.}, ; //X3_DESCRIC
	{'Item da cobertura'														,.T.}, ; //X3_DESCSPA
	{'Item da cobertura'														,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'S'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP
	
	
	


//
// Campos Tabela TGY
//
aAdd( aSX3, { ;
	{'TGY'																	,.T.}, ; //X3_ARQUIVO
	{'01'																	,.T.}, ; //X3_ORDEM
	{'TGY_FILIAL'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{8																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Filial'																,.T.}, ; //X3_TITULO
	{'Sucursal'																,.T.}, ; //X3_TITSPA
	{'Branch'																,.T.}, ; //X3_TITENG
	{'Filial do Sistema'														,.T.}, ; //X3_DESCRIC
	{'Sucursal'																,.T.}, ; //X3_DESCSPA
	{'Branch of the System'													,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{1																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{''																		,.T.}, ; //X3_VISUAL
	{''																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{'033'																	,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGY'																	,.T.}, ; //X3_ARQUIVO
	{'02'																	,.T.}, ; //X3_ORDEM
	{'TGY_ESCALA'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{6																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Cod. Escala'															,.T.}, ; //X3_TITULO
	{'Cod. Escala'															,.T.}, ; //X3_TITSPA
	{'Cod. Escala'															,.T.}, ; //X3_TITENG
	{'Codigo da Escala'														,.T.}, ; //X3_DESCRIC
	{'Codigo da Escala'														,.T.}, ; //X3_DESCSPA
	{'Codigo da Escala'														,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'V'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGY'																	,.T.}, ; //X3_ARQUIVO
	{'03'																	,.T.}, ; //X3_ORDEM
	{'TGY_CODTDX'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{6																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Conf. Escala'															,.T.}, ; //X3_TITULO
	{'Conf. Escala'															,.T.}, ; //X3_TITSPA
	{'Conf. Escala'															,.T.}, ; //X3_TITENG
	{'Codigo configuracao escal'												,.T.}, ; //X3_DESCRIC
	{'Codigo configuracao escal'												,.T.}, ; //X3_DESCSPA
	{'Codigo configuracao escal'												,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'V'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGY'																	,.T.}, ; //X3_ARQUIVO
	{'04'																	,.T.}, ; //X3_ORDEM
	{'TGY_ITEM'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{2																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Item'																	,.T.}, ; //X3_TITULO
	{'Item'																	,.T.}, ; //X3_TITSPA
	{'Item'																	,.T.}, ; //X3_TITENG
	{'Item do relacionamento'												,.T.}, ; //X3_DESCRIC
	{'Item do relacionamento'												,.T.}, ; //X3_DESCSPA
	{'Item do relacionamento'												,.T.}, ; //X3_DESCENG
	{'99'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'V'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGY'																	,.T.}, ; //X3_ARQUIVO
	{'05'																	,.T.}, ; //X3_ORDEM
	{'TGY_ATEND'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{6																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Cod. Atend'															,.T.}, ; //X3_TITULO
	{'Cod. Atend'															,.T.}, ; //X3_TITSPA
	{'Cod. Atend'															,.T.}, ; //X3_TITENG
	{'Codigo Atendente'														,.T.}, ; //X3_DESCRIC
	{'Codigo Atendente'														,.T.}, ; //X3_DESCSPA
	{'Codigo Atendente'														,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{'AA1'																	,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{'S'																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{'ExistCpo("AA1")'														,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGY'																	,.T.}, ; //X3_ARQUIVO
	{'06'																	,.T.}, ; //X3_ORDEM
	{'TGY_NOME'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{30																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Nome Atend.'															,.T.}, ; //X3_TITULO
	{'Nome Atend.'															,.T.}, ; //X3_TITSPA
	{'Nome Atend.'															,.T.}, ; //X3_TITENG
	{'Nome do Atendente'														,.T.}, ; //X3_DESCRIC
	{'Nome do Atendente'														,.T.}, ; //X3_DESCSPA
	{'Nome do Atendente'														,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'V'																		,.T.}, ; //X3_VISUAL
	{'V'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGY'																	,.T.}, ; //X3_ARQUIVO
	{'07'																	,.T.}, ; //X3_ORDEM
	{'TGY_TURNO'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{3																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Turno'																	,.T.}, ; //X3_TITULO
	{'Turno'																	,.T.}, ; //X3_TITSPA
	{'Turno'																	,.T.}, ; //X3_TITENG
	{'Turno do Atendente'													,.T.}, ; //X3_DESCRIC
	{'Turno do Atendente'													,.T.}, ; //X3_DESCSPA
	{'Turno do Atendente'													,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{'SR6'																	,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{'S'																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'V'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGY'																	,.T.}, ; //X3_ARQUIVO
	{'08'																	,.T.}, ; //X3_ORDEM
	{'TGY_DESC'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{50																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Descricao'																,.T.}, ; //X3_TITULO
	{'Descricao'																,.T.}, ; //X3_TITSPA
	{'Descricao'																,.T.}, ; //X3_TITENG
	{'Descricao do Turno'													,.T.}, ; //X3_DESCRIC
	{'Descricao do Turno'													,.T.}, ; //X3_DESCSPA
	{'Descricao do Turno'													,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'V'																		,.T.}, ; //X3_VISUAL
	{'V'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGY'																	,.T.}, ; //X3_ARQUIVO
	{'09'																	,.T.}, ; //X3_ORDEM
	{'TGY_SEQ'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{2																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Seq. Ini tur'															,.T.}, ; //X3_TITULO
	{'Seq. Ini tur'															,.T.}, ; //X3_TITSPA
	{'Seq. Ini tur'															,.T.}, ; //X3_TITENG
	{'Sequencia do Turno'													,.T.}, ; //X3_DESCRIC
	{'Sequencia do Turno'													,.T.}, ; //X3_DESCSPA
	{'Sequencia do Turno'													,.T.}, ; //X3_DESCENG
	{'99'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'V'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGY'																	,.T.}, ; //X3_ARQUIVO
	{'10'																	,.T.}, ; //X3_ORDEM
	{'TGY_DTINI'																,.T.}, ; //X3_CAMPO
	{'D'																		,.T.}, ; //X3_TIPO
	{8																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Data Inicial'															,.T.}, ; //X3_TITULO
	{'Data Inicial'															,.T.}, ; //X3_TITSPA
	{'Data Inicial'															,.T.}, ; //X3_TITENG
	{'Data Inicial'															,.T.}, ; //X3_DESCRIC
	{'Data Inicial'															,.T.}, ; //X3_DESCSPA
	{'Data Inicial'															,.T.}, ; //X3_DESCENG
	{''																		,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGY'																	,.T.}, ; //X3_ARQUIVO
	{'11'																	,.T.}, ; //X3_ORDEM
	{'TGY_DTFIM'																,.T.}, ; //X3_CAMPO
	{'D'																		,.T.}, ; //X3_TIPO
	{8																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Data Final'															,.T.}, ; //X3_TITULO
	{'Data Final'															,.T.}, ; //X3_TITSPA
	{'Data Final'															,.T.}, ; //X3_TITENG
	{'Data Final'															,.T.}, ; //X3_DESCRIC
	{'Data Final'															,.T.}, ; //X3_DESCSPA
	{'Data Final'															,.T.}, ; //X3_DESCENG
	{''																		,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGY'																	,.T.}, ; //X3_ARQUIVO
	{'13'																	,.T.}, ; //X3_ORDEM
	{'TGY_GRUPO'																,.T.}, ; //X3_CAMPO
	{'N'																		,.T.}, ; //X3_TIPO
	{3																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Grupo'																	,.T.}, ; //X3_TITULO
	{'Grupo'																	,.T.}, ; //X3_TITSPA
	{'Grupo'																	,.T.}, ; //X3_TITENG
	{'Grupo'																	,.T.}, ; //X3_DESCRIC
	{'Grupo'																	,.T.}, ; //X3_DESCSPA
	{'Grupo'																	,.T.}, ; //X3_DESCENG
	{'@E 999'																,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGY'																	,.T.}, ; //X3_ARQUIVO
	{'14'																	,.T.}, ; //X3_ORDEM
	{'TGY_CODTFF'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{6																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Codigo RH'																,.T.}, ; //X3_TITULO
	{'Codigo RH'																,.T.}, ; //X3_TITSPA
	{'Codigo RH'																,.T.}, ; //X3_TITENG
	{'Codigo recursos humanos'												,.T.}, ; //X3_DESCRIC
	{'Codigo recursos humanos'												,.T.}, ; //X3_DESCSPA
	{'Codigo recursos humanos'												,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

//
// Campos Tabela TGZ
//
aAdd( aSX3, { ;
	{'TGZ'																	,.T.}, ; //X3_ARQUIVO
	{'01'																	,.T.}, ; //X3_ORDEM
	{'TGZ_FILIAL'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{8																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Filial'																,.T.}, ; //X3_TITULO
	{'Sucursal'																,.T.}, ; //X3_TITSPA
	{'Branch'																,.T.}, ; //X3_TITENG
	{'Filial do Sistema'														,.T.}, ; //X3_DESCRIC
	{'Sucursal'																,.T.}, ; //X3_DESCSPA
	{'Branch of the System'													,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{1																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{''																		,.T.}, ; //X3_VISUAL
	{''																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{'033'																	,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGZ'																	,.T.}, ; //X3_ARQUIVO
	{'02'																	,.T.}, ; //X3_ORDEM
	{'TGZ_ESCALA'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{6																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Cod. Escala'															,.T.}, ; //X3_TITULO
	{'Cod. Escala'															,.T.}, ; //X3_TITSPA
	{'Cod. Escala'															,.T.}, ; //X3_TITENG
	{'Codigo da Escala'														,.T.}, ; //X3_DESCRIC
	{'Codigo da Escala'														,.T.}, ; //X3_DESCSPA
	{'Codigo da Escala'														,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'V'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGZ'																	,.T.}, ; //X3_ARQUIVO
	{'03'																	,.T.}, ; //X3_ORDEM
	{'TGZ_CODTDX'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{6																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Conf. Escala'															,.T.}, ; //X3_TITULO
	{'Conf. Escala'															,.T.}, ; //X3_TITSPA
	{'Conf. Escala'															,.T.}, ; //X3_TITENG
	{'configuracao Escala'													,.T.}, ; //X3_DESCRIC
	{'configuracao Escala'													,.T.}, ; //X3_DESCSPA
	{'configuracao Escala'													,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'V'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGZ'																	,.T.}, ; //X3_ARQUIVO
	{'04'																	,.T.}, ; //X3_ORDEM
	{'TGZ_ITEM'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{2																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Item'																	,.T.}, ; //X3_TITULO
	{'Item'																	,.T.}, ; //X3_TITSPA
	{'Item'																	,.T.}, ; //X3_TITENG
	{'Item'																	,.T.}, ; //X3_DESCRIC
	{'Item'																	,.T.}, ; //X3_DESCSPA
	{'Item'																	,.T.}, ; //X3_DESCENG
	{'99'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'V'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGZ'																	,.T.}, ; //X3_ARQUIVO
	{'05'																	,.T.}, ; //X3_ORDEM
	{'TGZ_ATEND'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{6																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Cod. Atend.'															,.T.}, ; //X3_TITULO
	{'Cod. Atend.'															,.T.}, ; //X3_TITSPA
	{'Cod. Atend.'															,.T.}, ; //X3_TITENG
	{'Codigo do Atendente'													,.T.}, ; //X3_DESCRIC
	{'Codigo do Atendente'													,.T.}, ; //X3_DESCSPA
	{'Codigo do Atendente'													,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{'AA1'																	,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{'S'																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{'ExistCpo("AA1")'														,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGZ'																	,.T.}, ; //X3_ARQUIVO
	{'06'																	,.T.}, ; //X3_ORDEM
	{'TGZ_NOME'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{30																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Nome Atend.'															,.T.}, ; //X3_TITULO
	{'Nome Atend.'															,.T.}, ; //X3_TITSPA
	{'Nome Atend.'															,.T.}, ; //X3_TITENG
	{'Nome do Atendente'														,.T.}, ; //X3_DESCRIC
	{'Nome do Atendente'														,.T.}, ; //X3_DESCSPA
	{'Nome do Atendente'														,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'V'																		,.T.}, ; //X3_VISUAL
	{'V'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGZ'																	,.T.}, ; //X3_ARQUIVO
	{'07'																	,.T.}, ; //X3_ORDEM
	{'TGZ_TURNO'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{3																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Turno'																	,.T.}, ; //X3_TITULO
	{'Turno'																	,.T.}, ; //X3_TITSPA
	{'Turno'																	,.T.}, ; //X3_TITENG
	{'Turno do Atendente'													,.T.}, ; //X3_DESCRIC
	{'Turno do Atendente'													,.T.}, ; //X3_DESCSPA
	{'Turno do Atendente'													,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{'S'																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'V'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGZ'																	,.T.}, ; //X3_ARQUIVO
	{'08'																	,.T.}, ; //X3_ORDEM
	{'TGZ_DESC'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{50																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Descricao'																,.T.}, ; //X3_TITULO
	{'Descricao'																,.T.}, ; //X3_TITSPA
	{'Descricao'																,.T.}, ; //X3_TITENG
	{'Descricao do Turno'													,.T.}, ; //X3_DESCRIC
	{'Descricao do Turno'													,.T.}, ; //X3_DESCSPA
	{'Descricao do Turno'													,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'V'																		,.T.}, ; //X3_VISUAL
	{'V'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGZ'																	,.T.}, ; //X3_ARQUIVO
	{'09'																	,.T.}, ; //X3_ORDEM
	{'TGZ_SEQ'																,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{2																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Seq Ini Tur'															,.T.}, ; //X3_TITULO
	{'Seq Ini Tur'															,.T.}, ; //X3_TITSPA
	{'Seq Ini Tur'															,.T.}, ; //X3_TITENG
	{'Sequencia Inicial Turno'												,.T.}, ; //X3_DESCRIC
	{'Sequencia Inicial Turno'												,.T.}, ; //X3_DESCSPA
	{'Sequencia Inicial Turno'												,.T.}, ; //X3_DESCENG
	{'99'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'V'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGZ'																	,.T.}, ; //X3_ARQUIVO
	{'10'																	,.T.}, ; //X3_ORDEM
	{'TGZ_DTINI'																,.T.}, ; //X3_CAMPO
	{'D'																		,.T.}, ; //X3_TIPO
	{8																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Data Inicial'															,.T.}, ; //X3_TITULO
	{'Data Inicial'															,.T.}, ; //X3_TITSPA
	{'Data Inicial'															,.T.}, ; //X3_TITENG
	{'Data Inicial'															,.T.}, ; //X3_DESCRIC
	{'Data Inicial'															,.T.}, ; //X3_DESCSPA
	{'Data Inicial'															,.T.}, ; //X3_DESCENG
	{''																		,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP

aAdd( aSX3, { ;
	{'TGZ'																	,.T.}, ; //X3_ARQUIVO
	{'11'																	,.T.}, ; //X3_ORDEM
	{'TGZ_DTFIM'																,.T.}, ; //X3_CAMPO
	{'D'																		,.T.}, ; //X3_TIPO
	{8																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Data Fiim'																,.T.}, ; //X3_TITULO
	{'Data Fiim'																,.T.}, ; //X3_TITSPA
	{'Data Fiim'																,.T.}, ; //X3_TITENG
	{'Data Fim Alocacao'														,.T.}, ; //X3_DESCRIC
	{'Data Fim Alocacao'														,.T.}, ; //X3_DESCSPA
	{'Data Fim Alocacao'														,.T.}, ; //X3_DESCENG
	{''																		,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP
	
aAdd( aSX3, { ;
	{'TGZ'																	,.T.}, ; //X3_ARQUIVO
	{'13'																	,.T.}, ; //X3_ORDEM
	{'TGZ_GRUPO'																,.T.}, ; //X3_CAMPO
	{'N'																		,.T.}, ; //X3_TIPO
	{3																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Grupo'																	,.T.}, ; //X3_TITULO
	{'Grupo'																	,.T.}, ; //X3_TITSPA
	{'Grupo'																	,.T.}, ; //X3_TITENG
	{'Grupo'																	,.T.}, ; //X3_DESCRIC
	{'Grupo'																	,.T.}, ; //X3_DESCSPA
	{'Grupo'																	,.T.}, ; //X3_DESCENG
	{'@E 999'																,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP
		
aAdd( aSX3, { ;
	{'TGZ'																	,.T.}, ; //X3_ARQUIVO
	{'14'																	,.T.}, ; //X3_ORDEM
	{'TGZ_CODTFF'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{6																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Codigo'																,.T.}, ; //X3_TITULO
	{'Codigo'																,.T.}, ; //X3_TITSPA
	{'Codigo'																,.T.}, ; //X3_TITENG
	{'Codigo recursos humanos'												,.T.}, ; //X3_DESCRIC
	{'Codigo recursos humanos'												,.T.}, ; //X3_DESCSPA
	{'Codigo recursos humanos'												,.T.}, ; //X3_DESCENG
	{'@!'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{'€'																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP


//
// Campos Tabela AA1
//
aAdd( aSX3, { ;
	{'AA1'																	,.T.}, ; //X3_ARQUIVO
	{'55'																	,.T.}, ; //X3_ORDEM
	{'AA1_SEQTUR'															,.T.}, ; //X3_CAMPO
	{'C'																		,.T.}, ; //X3_TIPO
	{2																		,.T.}, ; //X3_TAMANHO
	{0																		,.T.}, ; //X3_DECIMAL
	{'Seq. Turno'															,.T.}, ; //X3_TITULO
	{'Seq. Turno'															,.T.}, ; //X3_TITSPA
	{'Seq. Turno'															,.T.}, ; //X3_TITENG
	{'Seq. Turno'															,.T.}, ; //X3_DESCRIC
	{'Seq. Turno'															,.T.}, ; //X3_DESCSPA
	{'Seq. Turno'															,.T.}, ; //X3_DESCENG
	{'99'																	,.T.}, ; //X3_PICTURE
	{''																		,.T.}, ; //X3_VALID
	{Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					,.T.}, ; //X3_USADO
	{''																		,.T.}, ; //X3_RELACAO
	{''																		,.T.}, ; //X3_F3
	{0																		,.T.}, ; //X3_NIVEL
	{Chr(254) + Chr(192)														,.T.}, ; //X3_RESERV
	{''																		,.T.}, ; //X3_CHECK
	{''																		,.T.}, ; //X3_TRIGGER
	{'U'																		,.T.}, ; //X3_PROPRI
	{'N'																		,.T.}, ; //X3_BROWSE
	{'A'																		,.T.}, ; //X3_VISUAL
	{'R'																		,.T.}, ; //X3_CONTEXT
	{''																		,.T.}, ; //X3_OBRIGAT
	{''																		,.T.}, ; //X3_VLDUSER
	{''																		,.T.}, ; //X3_CBOX
	{''																		,.T.}, ; //X3_CBOXSPA
	{''																		,.T.}, ; //X3_CBOXENG
	{''																		,.T.}, ; //X3_PICTVAR
	{''																		,.T.}, ; //X3_WHEN
	{''																		,.T.}, ; //X3_INIBRW
	{''																		,.T.}, ; //X3_GRPSXG
	{''																		,.T.}, ; //X3_FOLDER
	{''																		,.T.}, ; //X3_PYME
	{''																		,.T.}} ) //X3_AGRUP
	


//
// Campos Tabela TDV
//
aAdd( aSX3, { ;
	{ 'TDV'																	, .T. }, ; //X3_ARQUIVO
	{ '01'																	, .T. }, ; //X3_ORDEM
	{ 'TDV_FILIAL'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 8																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Filial'																, .T. }, ; //X3_TITULO
	{ 'Sucursal'															, .T. }, ; //X3_TITSPA
	{ 'Branch'																, .T. }, ; //X3_TITENG
	{ 'Filial do Sistema'													, .T. }, ; //X3_DESCRIC
	{ 'Sucursal'															, .T. }, ; //X3_DESCSPA
	{ 'Branch of the System'												, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'U'																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ '033'																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'TDV'																	, .T. }, ; //X3_ARQUIVO
	{ '02'																	, .T. }, ; //X3_ORDEM
	{ 'TDV_CODABB'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 12																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Cod. Agenda'															, .T. }, ; //X3_TITULO
	{ 'Cod. Agenda'															, .T. }, ; //X3_TITSPA
	{ 'Cod. Agenda'															, .T. }, ; //X3_TITENG
	{ 'Codigo da Agenda'													, .T. }, ; //X3_DESCRIC
	{ 'Codigo da Agenda'													, .T. }, ; //X3_DESCSPA
	{ 'Codigo da Agenda'													, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'U'																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'TDV'																	, .T. }, ; //X3_ARQUIVO
	{ '03'																	, .T. }, ; //X3_ORDEM
	{ 'TDV_DTREF'															, .T. }, ; //X3_CAMPO
	{ 'D'																	, .T. }, ; //X3_TIPO
	{ 8																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Data Ref.'															, .T. }, ; //X3_TITULO
	{ 'Data Ref.'															, .T. }, ; //X3_TITSPA
	{ 'Data Ref.'															, .T. }, ; //X3_TITENG
	{ 'Data de Referencia'													, .T. }, ; //X3_DESCRIC
	{ 'Data de Referencia'													, .T. }, ; //X3_DESCSPA
	{ 'Data de Referencia'													, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'U'																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ '€'																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'TDV'																	, .T. }, ; //X3_ARQUIVO
	{ '04'																	, .T. }, ; //X3_ORDEM
	{ 'TDV_TURNO'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Turno'																, .T. }, ; //X3_TITULO
	{ 'Turno'																, .T. }, ; //X3_TITSPA
	{ 'Turno'																, .T. }, ; //X3_TITENG
	{ 'Turno'																, .T. }, ; //X3_DESCRIC
	{ 'Turno'																, .T. }, ; //X3_DESCSPA
	{ 'Turno'																, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'U'																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'TDV'																	, .T. }, ; //X3_ARQUIVO
	{ '05'																	, .T. }, ; //X3_ORDEM
	{ 'TDV_SEQTRN'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 2																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Seq. Turno'															, .T. }, ; //X3_TITULO
	{ 'Seq. Turno'															, .T. }, ; //X3_TITSPA
	{ 'Seq. Turno'															, .T. }, ; //X3_TITENG
	{ 'Sequencia de Turno'													, .T. }, ; //X3_DESCRIC
	{ 'Sequencia de Turno'													, .T. }, ; //X3_DESCSPA
	{ 'Sequencia de Turno'													, .T. }, ; //X3_DESCENG
	{ '99'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'U'																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'TDV'																	, .T. }, ; //X3_ARQUIVO
	{ '06'																	, .T. }, ; //X3_ORDEM
	{ 'TDV_TPEXT'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Tp.He Normal'														, .T. }, ; //X3_TITULO
	{ 'Tp.He Normal'														, .T. }, ; //X3_TITSPA
	{ 'Tp.He Normal'														, .T. }, ; //X3_TITENG
	{ 'Tipo de Hora Extra Normal'											, .T. }, ; //X3_DESCRIC
	{ 'Tipo de Hora Extra Normal'											, .T. }, ; //X3_DESCSPA
	{ 'Tipo de Hora Extra Normal'											, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ '"1"'																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'U'																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ '#PonRetOpcBox(03)'													, .T. }, ; //X3_CBOX
	{ '#PonRetOpcBox(03)'													, .T. }, ; //X3_CBOXSPA
	{ '#PonRetOpcBox(03)'													, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'TDV'																	, .T. }, ; //X3_ARQUIVO
	{ '07'																	, .T. }, ; //X3_ORDEM
	{ 'TDV_TPEXTN'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Tp.He Not.'															, .T. }, ; //X3_TITULO
	{ 'Tp.He Not.'															, .T. }, ; //X3_TITSPA
	{ 'Tp.He Not.'															, .T. }, ; //X3_TITENG
	{ 'Tipo de Hora Ext Noturna'											, .T. }, ; //X3_DESCRIC
	{ 'Tipo de Hora Ext Noturna'											, .T. }, ; //X3_DESCSPA
	{ 'Tipo de Hora Ext Noturna'											, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ '"5"'																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'U'																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ '#PonRetOpcBox(03)'													, .T. }, ; //X3_CBOX
	{ '#PonRetOpcBox(03)'													, .T. }, ; //X3_CBOXSPA
	{ '#PonRetOpcBox(03)'													, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'TDV'																	, .T. }, ; //X3_ARQUIVO
	{ '08'																	, .T. }, ; //X3_ORDEM
	{ 'TDV_NONHOR'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Nona Hora'															, .T. }, ; //X3_TITULO
	{ 'Nona Hora'															, .T. }, ; //X3_TITSPA
	{ 'Nona Hora'															, .T. }, ; //X3_TITENG
	{ 'Apura Nona Hora'														, .T. }, ; //X3_DESCRIC
	{ 'Apura Nona Hora'														, .T. }, ; //X3_DESCSPA
	{ 'Apura Nona Hora'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ '"N"'																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'U'																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ '#PonRetOpcBox(05)'													, .T. }, ; //X3_CBOX
	{ '#PonRetOpcBox(05)'													, .T. }, ; //X3_CBOXSPA
	{ '#PonRetOpcBox(05)'													, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'TDV'																	, .T. }, ; //X3_ARQUIVO
	{ '09'																	, .T. }, ; //X3_ORDEM
	{ 'TDV_CODREF'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 2																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Cod.Refeicao'														, .T. }, ; //X3_TITULO
	{ 'Cod.Refeicao'														, .T. }, ; //X3_TITSPA
	{ 'Cod.Refeicao'														, .T. }, ; //X3_TITENG
	{ 'Codigo da Refeicao'													, .T. }, ; //X3_DESCRIC
	{ 'Codigo da Refeicao'													, .T. }, ; //X3_DESCSPA
	{ 'Codigo da Refeicao'													, .T. }, ; //X3_DESCENG
	{ '99'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'SP1'																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'U'																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ 'Vazio() .OR. ExistCpo("SP1")'										, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'TDV'																	, .T. }, ; //X3_ARQUIVO
	{ '10'																	, .T. }, ; //X3_ORDEM
	{ 'TDV_INSREP'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 2																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Interv.SREP'															, .T. }, ; //X3_TITULO
	{ 'Interv.SREP'															, .T. }, ; //X3_TITSPA
	{ 'Interv.SREP'															, .T. }, ; //X3_TITENG
	{ 'Intervalo para ACJEF'												, .T. }, ; //X3_DESCRIC
	{ 'Intervalo para ACJEF'												, .T. }, ; //X3_DESCSPA
	{ 'Intervalo para ACJEF'												, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'U'																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ '#PonRetOpcBox(07)'													, .T. }, ; //X3_CBOX
	{ '#PonRetOpcBox(07)'													, .T. }, ; //X3_CBOXSPA
	{ '#PonRetOpcBox(07)'													, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'TDV'																	, .T. }, ; //X3_ARQUIVO
	{ '11'																	, .T. }, ; //X3_ORDEM
	{ 'TDV_TPDIA'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Tipo Dia'															, .T. }, ; //X3_TITULO
	{ 'Tipo Dia'															, .T. }, ; //X3_TITSPA
	{ 'Tipo Dia'															, .T. }, ; //X3_TITENG
	{ 'Tipo Dia'															, .T. }, ; //X3_DESCRIC
	{ 'Tipo Dia'															, .T. }, ; //X3_DESCSPA
	{ 'Tipo Dia'															, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'U'																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ '#PonRetOpcBox(01)'													, .T. }, ; //X3_CBOX
	{ '#PonRetOpcBox(01)'													, .T. }, ; //X3_CBOXSPA
	{ '#PonRetOpcBox(01)'													, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'TDV'																	, .T. }, ; //X3_ARQUIVO
	{ '12'																	, .T. }, ; //X3_ORDEM
	{ 'TDV_HRMEN'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 5																		, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ 'Limite Infer'														, .T. }, ; //X3_TITULO
	{ 'Limite Infer'														, .T. }, ; //X3_TITSPA
	{ 'Limite Infer'														, .T. }, ; //X3_TITENG
	{ 'Limite Minimo da Tabela'												, .T. }, ; //X3_DESCRIC
	{ 'Limite Minimo da Tabela'												, .T. }, ; //X3_DESCSPA
	{ 'Limite Minimo da Tabela'												, .T. }, ; //X3_DESCENG
	{ '@E 99.99'															, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'U'																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'TDV'																	, .T. }, ; //X3_ARQUIVO
	{ '13'																	, .T. }, ; //X3_ORDEM
	{ 'TDV_HRMAI'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 5																		, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ 'Limite Super'														, .T. }, ; //X3_TITULO
	{ 'Limite Super'														, .T. }, ; //X3_TITSPA
	{ 'Limite Super'														, .T. }, ; //X3_TITENG
	{ 'Limite Maximo da Tabela'												, .T. }, ; //X3_DESCRIC
	{ 'Limite Maximo da Tabela'												, .T. }, ; //X3_DESCSPA
	{ 'Limite Maximo da Tabela'												, .T. }, ; //X3_DESCENG
	{ '@E 99.99'															, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'U'																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'TDV'																	, .T. }, ; //X3_ARQUIVO
	{ '14'																	, .T. }, ; //X3_ORDEM
	{ 'TDV_INTVL1'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ '1a.S.Interv'															, .T. }, ; //X3_TITULO
	{ '1a.S.Interv'															, .T. }, ; //X3_TITSPA
	{ '1a.S.Interv'															, .T. }, ; //X3_TITENG
	{ '1a Saida e Intervalo'												, .T. }, ; //X3_DESCRIC
	{ '1a Saida e Intervalo'												, .T. }, ; //X3_DESCSPA
	{ '1a Saida e Intervalo'												, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ '"N"'																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'U'																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ '#PonRetOpcBox(05)'													, .T. }, ; //X3_CBOX
	{ '#PonRetOpcBox(05)'													, .T. }, ; //X3_CBOXSPA
	{ '#PonRetOpcBox(05)'													, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'TDV'																	, .T. }, ; //X3_ARQUIVO
	{ '15'																	, .T. }, ; //X3_ORDEM
	{ 'TDV_INTVL2'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ '2a.S.Interv'															, .T. }, ; //X3_TITULO
	{ '2a.S.Interv'															, .T. }, ; //X3_TITSPA
	{ '2a.S.Interv'															, .T. }, ; //X3_TITENG
	{ '2a Saida e Intervalo'												, .T. }, ; //X3_DESCRIC
	{ '2a Saida e Intervalo'												, .T. }, ; //X3_DESCSPA
	{ '2a Saida e Intervalo'												, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ '"N"'																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'U'																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ '#PonRetOpcBox(05)'													, .T. }, ; //X3_CBOX
	{ '#PonRetOpcBox(05)'													, .T. }, ; //X3_CBOXSPA
	{ '#PonRetOpcBox(05)'													, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'TDV'																	, .T. }, ; //X3_ARQUIVO
	{ '16'																	, .T. }, ; //X3_ORDEM
	{ 'TDV_INTVL3'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ '3a.S.Interv.'														, .T. }, ; //X3_TITULO
	{ '3a.S.Interv.'														, .T. }, ; //X3_TITSPA
	{ '3a.S.Interv.'														, .T. }, ; //X3_TITENG
	{ '3a Saida e Intervalo'												, .T. }, ; //X3_DESCRIC
	{ '3a Saida e Intervalo'												, .T. }, ; //X3_DESCSPA
	{ '3a Saida e Intervalo'												, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ '"N"'																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'U'																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ '#PonRetOpcBox(05)'													, .T. }, ; //X3_CBOX
	{ '#PonRetOpcBox(05)'													, .T. }, ; //X3_CBOXSPA
	{ '#PonRetOpcBox(05)'													, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'TDV'																	, .T. }, ; //X3_ARQUIVO
	{ '18'																	, .T. }, ; //X3_ORDEM
	{ 'TDV_FERIAD'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 30																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Feriado'																, .T. }, ; //X3_TITULO
	{ 'Feriado'																, .T. }, ; //X3_TITSPA
	{ 'Feriado'																, .T. }, ; //X3_TITENG
	{ 'Feriado'																, .T. }, ; //X3_DESCRIC
	{ 'Feriado'																, .T. }, ; //X3_DESCSPA
	{ 'Feriado'																, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'U'																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'TDV'																	, .T. }, ; //X3_ARQUIVO
	{ '19'																	, .T. }, ; //X3_ORDEM
	{ 'TDV_FTPEXT'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Tp.He Nor. F'														, .T. }, ; //X3_TITULO
	{ 'Tp.He Nor. F'														, .T. }, ; //X3_TITSPA
	{ 'Tp.He Nor. F'														, .T. }, ; //X3_TITENG
	{ 'Tipo de Hora Ext Nor Fer.'											, .T. }, ; //X3_DESCRIC
	{ 'Tipo de Hora Ext Nor Fer.'											, .T. }, ; //X3_DESCSPA
	{ 'Tipo de Hora Ext Nor Fer.'											, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'U'																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ '#PonRetOpcBox(03)'													, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'TDV'																	, .T. }, ; //X3_ARQUIVO
	{ '20'																	, .T. }, ; //X3_ORDEM
	{ 'TDV_FEXTN'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Tp.He Not.'															, .T. }, ; //X3_TITULO
	{ 'Tp.He Not.'															, .T. }, ; //X3_TITSPA
	{ 'Tp.He Not.'															, .T. }, ; //X3_TITENG
	{ 'Tipo de Hr Ext N. Fer'												, .T. }, ; //X3_DESCRIC
	{ 'Tipo de Hr Ext N. Fer'												, .T. }, ; //X3_DESCSPA
	{ 'Tipo de Hr Ext N. Fer'												, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)													, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'U'																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .T. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ '#PonRetOpcBox(03)'													, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ ''																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_PYME
	{ ''																	, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'TDV'																	, .T. }, ; //X3_ARQUIVO
	{ '21'																	, .T. }, ; //X3_ORDEM
	{ 'TDV_CODFER'															, .T. }, ; //X3_CAMPO
	{ 'C'																		, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Feriado'																, .T. }, ; //X3_TITULO
	{ 'Feriado'																, .T. }, ; //X3_TITSPA
	{ 'Feriado'																, .T. }, ; //X3_TITENG
	{ 'Feriado'																, .T. }, ; //X3_DESCRIC
	{ 'Feriado'																, .T. }, ; //X3_DESCSPA
	{ 'Feriado'																, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																		, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																		, .T. }, ; //X3_RELACAO
	{ ''																		, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)														, .T. }, ; //X3_RESERV
	{ ''																		, .T. }, ; //X3_CHECK
	{ ''																		, .T. }, ; //X3_TRIGGER
	{ 'U'																		, .T. }, ; //X3_PROPRI
	{ 'N'																		, .T. }, ; //X3_BROWSE
	{ 'A'																		, .T. }, ; //X3_VISUAL
	{ 'R'																		, .T. }, ; //X3_CONTEXT
	{ ''																		, .T. }, ; //X3_OBRIGAT
	{ ''																		, .T. }, ; //X3_VLDUSER
	{ ''																		, .T. }, ; //X3_CBOX
	{ ''																		, .T. }, ; //X3_CBOXSPA
	{ ''																		, .T. }, ; //X3_CBOXENG
	{ ''																		, .T. }, ; //X3_PICTVAR
	{ ''																		, .T. }, ; //X3_WHEN
	{ ''																		, .T. }, ; //X3_INIBRW
	{ ''																		, .T. }, ; //X3_GRPSXG
	{ ''																		, .T. }, ; //X3_FOLDER
	{ ''																		, .T. }, ; //X3_PYME
	{ ''																		, .T. }} ) //X3_AGRUP

aAdd( aSX3, { ;
	{ 'TDV'																	, .T. }, ; //X3_ARQUIVO
	{ '22'																	, .T. }, ; //X3_ORDEM
	{ 'TDV_GRUPO'																, .T. }, ; //X3_CAMPO
	{ 'N'																		, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Grupo'																	, .T. }, ; //X3_TITULO
	{ 'Grupo'																	, .T. }, ; //X3_TITSPA
	{ 'Grupo'																	, .T. }, ; //X3_TITENG
	{ 'Grupo da escala'														, .T. }, ; //X3_DESCRIC
	{ 'Grupo da escala'														, .T. }, ; //X3_DESCSPA
	{ 'Grupo da escala'														, .T. }, ; //X3_DESCENG
	{ '@E 999'																, .T. }, ; //X3_PICTURE
	{ ''																		, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ ''																		, .T. }, ; //X3_RELACAO
	{ ''																		, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)														, .T. }, ; //X3_RESERV
	{ ''																		, .T. }, ; //X3_CHECK
	{ ''																		, .T. }, ; //X3_TRIGGER
	{ 'U'																		, .T. }, ; //X3_PROPRI
	{ 'N'																		, .T. }, ; //X3_BROWSE
	{ 'A'																		, .T. }, ; //X3_VISUAL
	{ 'R'																		, .T. }, ; //X3_CONTEXT
	{ ''																		, .T. }, ; //X3_OBRIGAT
	{ ''																		, .T. }, ; //X3_VLDUSER
	{ ''																		, .T. }, ; //X3_CBOX
	{ ''																		, .T. }, ; //X3_CBOXSPA
	{ ''																		, .T. }, ; //X3_CBOXENG
	{ ''																		, .T. }, ; //X3_PICTVAR
	{ ''																		, .T. }, ; //X3_WHEN
	{ ''																		, .T. }, ; //X3_INIBRW
	{ ''																		, .T. }, ; //X3_GRPSXG
	{ ''																		, .T. }, ; //X3_FOLDER
	{ ''																		, .T. }, ; //X3_PYME
	{ ''																		, .T. }} ) //X3_AGRUP


//
// Campos Tabela ABR
//
aAdd( aSX3, { ;
	{ 'ABR'																	, .T. }, ; //X3_ARQUIVO
	{ '22'																	, .T. }, ; //X3_ORDEM
	{ 'ABR_TIPDIA'															, .T. }, ; //X3_CAMPO
	{ 'C'																		, .T. }, ; //X3_TIPO
	{ 1																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Tipo do dia'															, .T. }, ; //X3_TITULO
	{ 'Tipo do dia'															, .T. }, ; //X3_TITSPA
	{ 'Tipo do dia'															, .T. }, ; //X3_TITENG
	{ 'Tipo do dia'															, .T. }, ; //X3_DESCRIC
	{ 'Tipo do dia'															, .T. }, ; //X3_DESCSPA
	{ 'Tipo do dia'															, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																		, .T. }, ; //X3_VALID
	{ Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, .T. }, ; //X3_USADO
	{ '" "'																	, .T. }, ; //X3_RELACAO
	{ ''																		, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ Chr(254) + Chr(192)														, .T. }, ; //X3_RESERV
	{ ''																		, .T. }, ; //X3_CHECK
	{ ''																		, .T. }, ; //X3_TRIGGER
	{ 'U'																		, .T. }, ; //X3_PROPRI
	{ 'N'																		, .T. }, ; //X3_BROWSE
	{ 'A'																		, .T. }, ; //X3_VISUAL
	{ 'V'																		, .T. }, ; //X3_CONTEXT
	{ ''																		, .T. }, ; //X3_OBRIGAT
	{ 'Pertence(" SN")'														, .T. }, ; //X3_VLDUSER
	{ 'S=Trabalhado;N=Nao Trabalhado'											, .T. }, ; //X3_CBOX
	{ 'S=Trabalhado;N=Nao Trabalhado'											, .T. }, ; //X3_CBOXSPA
	{ 'S=Trabalhado;N=Nao Trabalhado'											, .T. }, ; //X3_CBOXENG
	{ ''																		, .T. }, ; //X3_PICTVAR
	{ ''																		, .T. }, ; //X3_WHEN
	{ ''																		, .T. }, ; //X3_INIBRW
	{ ''																		, .T. }, ; //X3_GRPSXG
	{ ''																		, .T. }, ; //X3_FOLDER
	{ ''																		, .T. }, ; //X3_PYME
	{ ''																		, .T. }} ) //X3_AGRUP

//
// Atualizando dicionário
//

nPosArq := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ARQUIVO" } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ORDEM"   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_CAMPO"   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_TAMANHO" } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_GRPSXG"  } )
nPosVld := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_VALID"   } )

aSort( aSX3,,, { |x,y| x[nPosArq][1]+x[nPosOrd][1]+x[nPosCpo][1] < y[nPosArq][1]+y[nPosOrd][1]+y[nPosCpo][1] } )

oProcess:SetRegua2( Len( aSX3 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 )
cAliasAtu := ""

For nI := 1 To Len( aSX3 )

	//
	// Verifica se o campo faz parte de um grupo e ajsuta tamanho
	//
	If !Empty( aSX3[nI][nPosSXG][1] )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX3[nI][nPosSXG][1] ) )
			If aSX3[nI][nPosTam][1] <> SXG->XG_SIZE
				aSX3[nI][nPosTam][1] := SXG->XG_SIZE
				cTexto += "O tamanho do campo " + aSX3[nI][nPosCpo][1] + " NÃO atualizado e foi mantido em ["
				cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF
				cTexto += "   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]" + CRLF + CRLF
			EndIf
		EndIf
	EndIf

	SX3->( dbSetOrder( 2 ) )

	If !( aSX3[nI][nPosArq][1] $ cAlias )
		cAlias += aSX3[nI][nPosArq][1] + "/"
		aAdd( aArqUpd, aSX3[nI][nPosArq][1] )
	EndIf

	If !SX3->( dbSeek( PadR( aSX3[nI][nPosCpo][1], nTamSeek ) ) )

		//
		// Busca ultima ocorrencia do alias
		//
		If ( aSX3[nI][nPosArq][1] <> cAliasAtu )
			cSeqAtu   := "00"
			cAliasAtu := aSX3[nI][nPosArq][1]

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
				SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), cSeqAtu ) )

			ElseIf aEstrut[nJ][2] > 0
				SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ][1] ) )

			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

		cTexto += "Criado o campo " + aSX3[nI][nPosCpo][1] + CRLF

	Else

		//
		// Verifica se o campo faz parte de um grupo e ajsuta tamanho
		//
		If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG][1]
			SXG->( dbSetOrder( 1 ) )
			If SXG->( MSSeek( SX3->X3_GRPSXG ) )
				If aSX3[nI][nPosTam][1] <> SXG->XG_SIZE
					aSX3[nI][nPosTam][1] := SXG->XG_SIZE
					cTexto +=  "O tamanho do campo " + aSX3[nI][nPosCpo][1] + " NÃO atualizado e foi mantido em ["
					cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]"+ CRLF
					cTexto +=  "   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]" + CRLF + CRLF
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
			If aSX3[nI][nJ][2]
				If  aEstrut[nJ][2] > 0 .AND. ;
					PadR( StrTran( AllToChar( SX3->( FieldGet( aEstrut[nJ][2] ) ) ), " ", "" ), 250 ) <> ;
					PadR( StrTran( AllToChar( aSX3[nI][nJ][1]                     ), " ", "" ), 250 ) .AND. ;
					!AllTrim( aEstrut[nJ][1] ) == "X3_ORDEM"

					cMsg := "O campo " + aSX3[nI][nPosCpo][1] + " está com o " + SX3->( FieldName( aEstrut[nJ][2] ) ) + ;
					" com o conteúdo" + CRLF + ;
					"[" + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) )   + "]" + CRLF + ;
					"que será substituído pelo NOVO conteúdo" + CRLF + ;
					"[" + RTrim( AllToChar( aSX3[nI][nJ][1] ) )           + "]" + CRLF + ;
					"Deseja substituir ? "

					If      lTodosSim
						nOpcA := 1
					ElseIf  lTodosNao
						nOpcA := 2
					Else
						nOpcA := Aviso( "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS", cMsg, { "Sim", "Não", "Sim p/Todos", "Não p/Todos" }, 3, "Diferença de conteúdo - SX3" )
						lTodosSim := ( nOpcA == 3 )
						lTodosNao := ( nOpcA == 4 )

						If lTodosSim
							nOpcA := 1
							lTodosSim := MsgNoYes( "Foi selecionada a opção de REALIZAR TODAS alterações no SX3 e NÃO MOSTRAR mais a tela de aviso." + CRLF + "Confirma a ação [Sim p/Todos] ?" )
						EndIf

						If lTodosNao
							nOpcA := 2
							lTodosNao := MsgNoYes( "Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SX3 que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso." + CRLF + "Confirma esta ação [Não p/Todos]?" )
						EndIf

					EndIf

					If nOpcA == 1
						cTexto += "Alterado o campo " + aSX3[nI][nPosCpo][1] + CRLF
						cTexto += "   " + PadR( SX3->( FieldName( nJ ) ), 10 ) + " de [" + AllToChar( SX3->( FieldGet( nJ ) ) ) + "]" + CRLF
						cTexto += "            para [" + AllToChar( aSX3[nI][nJ][1] )          + "]" + CRLF + CRLF

						RecLock( "SX3", .F. )
						FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ][1] )
						dbCommit()
						MsUnLock()
					EndIf

				EndIf

			EndIf

		Next

	EndIf

	oProcess:IncRegua2( "Atualizando Campos de Tabelas (SX3)..." )

Next nI

cTexto += CRLF + "Final da Atualização" + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSIX
Função de processamento da gravação do SIX - Indices

@author TOTVS Protheus
@since  30/05/2014
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSIX( cTexto )
Local aEstrut   := {}
Local aSIX      := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0

cTexto  += "Ínicio da Atualização" + " SIX" + CRLF + CRLF

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }


//
// Tabela RR0
//
aAdd( aSIX, { ;
	'RR0'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'RR0_FILIAL+Dtos(RR0_DATA)+RR0_CODCAL'										, ; //CHAVE
	'Data'																	, ; //DESCRICAO
	'Fecha'																	, ; //DESCSPA
	'Date'																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'RR0'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'RR0_FILIAL+RR0_CODCAL'													, ; //CHAVE
	'Codigo Calen'															, ; //DESCRICAO
	'Codigo Calen'															, ; //DESCSPA
	'Codigo Calen'															, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ
	
	
	
//
// Tabela AC0
//
aAdd( aSIX, { ;
	'AC0'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'AC0_FILIAL+AC0_CODIGO'													, ; //CHAVE
	'Codigo'																, ; //DESCRICAO
	'Codigo'																, ; //DESCSPA
	'Codigo'																, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ
	
	
	
//
// Tabela TDW
//
aAdd( aSIX, { ;
	'TDW'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'TDW_FILIAL+TDW_COD'													, ; //CHAVE
	'Codigo'																, ; //DESCRICAO
	'Codigo'																, ; //DESCSPA
	'Codigo'																, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela TDX
//
aAdd( aSIX, { ;
	'TDX'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'TDX_FILIAL+TDX_COD'													, ; //CHAVE
	'Codigo'																, ; //DESCRICAO
	'Codigo'																, ; //DESCSPA
	'Codigo'																, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'TDX'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'TDX_FILIAL+TDX_CODTDW'													, ; //CHAVE
	'Escala'																, ; //DESCRICAO
	'Escala'																, ; //DESCSPA
	'Escala'																, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'TDX'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'TDX_FILIAL+TDX_CODTDW+TDX_TURNO'									, ; //CHAVE
	'Escala+turno'														, ; //DESCRICAO
	'Escala+turno'														, ; //DESCSPA
	'Escala+turno'														, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela TDY
//
aAdd( aSIX, { ;
	'TDY'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'TDY_FILIAL+TDY_COD'													, ; //CHAVE
	'Codigo'																, ; //DESCRICAO
	'Codigo'																, ; //DESCSPA
	'Codigo'																, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'TDY'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'TDY_FILIAL+TDY_CODTDX'													, ; //CHAVE
	'Cod. It. RH+Cod.Conf.Esc'												, ; //DESCRICAO
	'Cod. It. RH+Cod.Conf.Esc'												, ; //DESCSPA
	'Cod. It. RH+Cod.Conf.Esc'												, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela TGW
//
aAdd( aSIX, { ;
	'TGW'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'TGW_FILIAL+TGW_COD'													, ; //CHAVE
	'Codigo'																, ; //DESCRICAO
	'Codigo'																, ; //DESCSPA
	'Codigo'																, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ
	
aAdd( aSIX, { ;
	'TGW'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'TGW_FILIAL+TGW_EFETDX'													, ; //CHAVE
	'Efetivo'																, ; //DESCRICAO
	'Efetivo'																, ; //DESCSPA
	'Efetivo'																, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela TGX
//
aAdd( aSIX, { ;
	'TGX'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'TGX_FILIAL+TGX_COD'													, ; //CHAVE
	'Codigo'																, ; //DESCRICAO
	'Codigo'																, ; //DESCSPA
	'Codigo'																, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'TGX'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'TGX_FILIAL+TGX_CODTDW+TGX_ITEM'										, ; //CHAVE
	'Escala+Seq. Cobertu+Item'												, ; //DESCRICAO
	'Escala+Seq. Cobertu+Item'												, ; //DESCSPA
	'Escala+Seq. Cobertu+Item'												, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ
	
	
aAdd( aSIX, { ;
	'ABQ'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'ABQ_FILIAL+ABQ_CODTFF+ABQ_FILTFF'									, ; //CHAVE
	'Cod.Rec.Hum'															, ; //DESCRICAO
	'Cod.Rec.Hum'															, ; //DESCSPA
	'Hum Res Cod'															, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ
	
	
//
// Tabela TGY
//
aAdd( aSIX, { ;
	'TGY'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'TGY_FILIAL+TGY_ESCALA+TGY_CODTDX+TGY_CODTFF+TGY_ITEM'			, ; //CHAVE
	'Cod. Escala+Conf. Escala+Item'											, ; //DESCRICAO
	'Cod. Escala+Conf. Escala+Item'											, ; //DESCSPA
	'Cod. Escala+Conf. Escala+Item'											, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela TGZ
//
aAdd( aSIX, { ;
	'TGZ'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'TGZ_FILIAL+TGZ_ESCALA+TGZ_CODTDX+TGZ_CODTFF+TGZ_ITEM'				, ; //CHAVE
	'Cod. Escala+Conf. Escala+Item'											, ; //DESCRICAO
	'Cod. Escala+Conf. Escala+Item'											, ; //DESCSPA
	'Cod. Escala+Conf. Escala+Item'											, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ
	
//
// Tabela TDV
//
aAdd( aSIX, { ;
	'TDV'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'TDV_FILIAL+TDV_CODABB'													, ; //CHAVE
	'Codigo da agenda'														, ; //DESCRICAO
	'Codigo da agenda'														, ; //DESCSPA
	'Codigo da agenda'														, ; //DESCENG
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela AA1
//	
aAdd( aSIX, { ;
	'AA1'																	, ; //INDICE
	'7'																		, ; //ORDEM
	'AA1_FILIAL+AA1_CDFUNC+AA1_FUNFIL'										, ; //CHAVE
	'Matricula + Filial Func'												, ; //DESCRICAO
	'Matricula + Filial Func'												, ; //DESCSPA
	'Matricula + Filial Func'												, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ


//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( "SIX" )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )

	lAlt    := .F.
	lDelInd := .F.

	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		cTexto += "Índice criado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF
	Else
		lAlt := .T.
		aAdd( aArqUpd, aSIX[nI][1] )
		If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "") == ;
		    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
			cTexto += "Chave do índice alterado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF
			lDelInd := .T. // Se for alteração precisa apagar o indice do banco
		EndIf
	EndIf

	RecLock( "SIX", !lAlt )
	For nJ := 1 To Len( aSIX[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
		EndIf
	Next nJ
	MsUnLock()

	dbCommit()

	If lDelInd
		TcInternal( 60, RetSqlName( aSIX[nI][1] ) + "|" + RetSqlName( aSIX[nI][1] ) + aSIX[nI][2] )
	EndIf

	oProcess:IncRegua2( "Atualizando índices..." )

Next nI

cTexto += CRLF + "Final da Atualização" + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX7
Função de processamento da gravação do SX7 - Gatilhos

@author TOTVS Protheus
@since  27/06/2014
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX7( cTexto )
Local aEstrut   := {}
Local aAreaSX3  := SX3->( GetArea() )
Local aSX7      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )

cTexto  += "Ínicio da Atualização" + " SX7" + CRLF + CRLF

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }

//
// Campo TFF_ESCALA
//
aAdd( aSX7, { ;
	'TFF_ESCALA'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'POSICIONE("TDW",1,xFilial("TDW")+M->TFF_ESCALA,"TDW_DESC")'			, ; //X7_REGRA
	'TFF_NOMESC'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo TGY_ATEND
//
aAdd( aSX7, { ;
	'TGY_ATEND'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("AA1",1,xFilial("AA1")+M->TGY_ATEND,"AA1_NOMTEC")'			, ; //X7_REGRA
	'TGY_NOME'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo TGY_TURNO
//
aAdd( aSX7, { ;
	'TGY_TURNO'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'POSICIONE("SR6",1,XFILIAL("SR6") + M->TGY_TURNO,"R6_DESC")'			, ; //X7_REGRA
	'TGY_DESC'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo TGZ_ATEND
//
aAdd( aSX7, { ;
	'TGZ_ATEND'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("AA1",1,xFilial("AA1")+M->TGZ_ATEND,"AA1_NOMTEC")'			, ; //X7_REGRA
	'TGZ_NOME'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo TGZ_TURNO
//
aAdd( aSX7, { ;
	'TGZ_TURNO'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'POSICIONE("SR6",1,XFILIAL("SR6") + M->TGZ_TURNO,"R6_DESC")'			, ; //X7_REGRA
	'TGZ_DESC'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC


//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX7 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 )

dbSelectArea( "SX7" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX7 )

	If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ) )

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			cTexto += "Foi incluído o gatilho " + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF
		EndIf

		RecLock( "SX7", .T. )
		For nJ := 1 To Len( aSX7[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX7[nI][nJ] )
			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

		If SX3->( dbSeek( SX7->X7_CAMPO ) )
			RecLock( "SX3", .F. )
			SX3->X3_TRIGGER := "S"
			MsUnLock()
		EndIf

	EndIf
	oProcess:IncRegua2( "Atualizando Arquivos (SX7)..." )

Next nI

RestArea( aAreaSX3 )

cTexto += CRLF + "Final da Atualização" + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXB
Função de processamento da gravação do SXB - Consultas Padrao

@author TOTVS Protheus
@since  30/05/2014
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXB( cTexto )
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ""
Local cMsg      := ""
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0

cTexto  += "Ínicio da Atualização" + " SXB" + CRLF + CRLF

aEstrut := { "XB_ALIAS",  "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , ;
             "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }


//
// Consulta AC0
//
aAdd( aSXB, { ;
	'AC0'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Calend.de Feriado'														, ; //XB_DESCRI
	'Calend.de Feriado'														, ; //XB_DESCSPA
	'Calend.de Feriado'														, ; //XB_DESCENG
	'AC0'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AC0'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Codigo'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AC0'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Codigo'																, ; //XB_DESCENG
	'AC0_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AC0'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Descricao'																, ; //XB_DESCRI
	'Descricao'																, ; //XB_DESCSPA
	'Descricao'																, ; //XB_DESCENG
	'AC0_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'AC0'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'AC0->AC0_CODIGO'														} ) //XB_CONTEM

//
// Consulta TDW
//
aAdd( aSXB, { ;
	'TDW'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	'Cadastro Escala'														, ; //XB_DESCRI
	'Cadastro Escala'														, ; //XB_DESCSPA
	'Cadastro Escala'														, ; //XB_DESCENG
	'TDW'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TDW'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Codigo'																, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TDW'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Filial'																, ; //XB_DESCRI
	'Sucursal'																, ; //XB_DESCSPA
	'Branch'																, ; //XB_DESCENG
	'TDW_FILIAL'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TDW'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI
	'Codigo'																, ; //XB_DESCSPA
	'Codigo'																, ; //XB_DESCENG
	'TDW_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TDW'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	'Escala'																, ; //XB_DESCRI
	'Escala'																, ; //XB_DESCSPA
	'Escala'																, ; //XB_DESCENG
	'TDW_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TDW'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	'Status'																, ; //XB_DESCRI
	'Status'																, ; //XB_DESCSPA
	'Status'																, ; //XB_DESCENG
	'TDW_STATUS'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TDW'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'TDW->TDW_COD'															} ) //XB_CONTEM

//
// Consulta TGWCOB
//
aAdd( aSXB, { ;
	'TGWCOB'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	'Cobertura do efetivo'													, ; //XB_DESCRI
	'Cobertura do efetivo'													, ; //XB_DESCSPA
	'Cobertura do efetivo'													, ; //XB_DESCENG
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TGWCOB'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'At580CobEfe()'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'TGWCOB'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'At580RetCob()'															} ) //XB_CONTEM

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSXB ) )

dbSelectArea( "SXB" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXB )

	If !Empty( aSXB[nI][1] )

		If !SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )

			If !( aSXB[nI][1] $ cAlias )
				cAlias += aSXB[nI][1] + "/"
				cTexto += "Foi incluída a consulta padrão " + aSXB[nI][1] + CRLF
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

					cMsg := "A consulta padrão " + aSXB[nI][1] + " está com o " + SXB->( FieldName( nJ ) ) + ;
					" com o conteúdo" + CRLF + ;
					"[" + RTrim( AllToChar( SXB->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;
					", e este é diferente do conteúdo" + CRLF + ;
					"[" + RTrim( AllToChar( aSXB[nI][nJ] ) ) + "]" + CRLF +;
					"Deseja substituir ? "

					If      lTodosSim
						nOpcA := 1
					ElseIf  lTodosNao
						nOpcA := 2
					Else
						nOpcA := Aviso( "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS", cMsg, { "Sim", "Não", "Sim p/Todos", "Não p/Todos" }, 3, "Diferença de conteúdo - SXB" )
						lTodosSim := ( nOpcA == 3 )
						lTodosNao := ( nOpcA == 4 )

						If lTodosSim
							nOpcA := 1
							lTodosSim := MsgNoYes( "Foi selecionada a opção de REALIZAR TODAS alterações no SXB e NÃO MOSTRAR mais a tela de aviso." + CRLF + "Confirma a ação [Sim p/Todos] ?" )
						EndIf

						If lTodosNao
							nOpcA := 2
							lTodosNao := MsgNoYes( "Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SXB que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso." + CRLF + "Confirma esta ação [Não p/Todos]?" )
						EndIf

					EndIf

					If nOpcA == 1
						RecLock( "SXB", .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
						dbCommit()
						MsUnLock()

						If !( aSXB[nI][1] $ cAlias )
							cAlias += aSXB[nI][1] + "/"
							cTexto += "Foi alterada a consulta padrão " + aSXB[nI][1] + CRLF
						EndIf

					EndIf

				EndIf

			Next

		EndIf

	EndIf

	oProcess:IncRegua2( "Atualizando Consultas Padrões (SXB)..." )

Next nI

cTexto += CRLF + "Final da Atualização" + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return NIL



//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX9
Função de processamento da gravação do SX9 - Relacionamento

@author TOTVS Protheus
@since  06/03/2015
@obs    Gerado por EXPORDIC - V.4.22.10.8 EFS / Upd. V.4.19.13 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX9()
Local aEstrut   := {}
Local aSX9      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX9->X9_DOM )

AutoGrLog( "Ínicio da Atualização" + " SX9" + CRLF )

aEstrut := { "X9_DOM"    , "X9_IDENT"  , "X9_CDOM"   , "X9_EXPDOM" , "X9_EXPCDOM", "X9_PROPRI" , "X9_LIGDOM" , ;
             "X9_LIGCDOM", "X9_CONDSQL", "X9_USEFIL" , "X9_VINFIL" , "X9_CHVFOR" , "X9_ENABLE" }


//
// Domínio AA1
//

aAdd( aSX9, { ;
	'AA1'																	, ; //X9_DOM
	'027'																	, ; //X9_IDENT
	'TGY'																	, ; //X9_CDOM
	'AA1_CODTEC'															, ; //X9_EXPDOM
	'TGY_ATEND'																, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

//
// Domínio AC0
//
aAdd( aSX9, { ;
	'AC0'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'TFF'																	, ; //X9_CDOM
	'AC0_CODIGO'															, ; //X9_EXPDOM
	'TFF_CALEND'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

//
// Domínio TDW
//
aAdd( aSX9, { ;
	'TDW'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'TFF'																	, ; //X9_CDOM
	'TDW_CODIGO'															, ; //X9_EXPDOM
	'TFF_ESCALA'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

//
// Domínio TDX
//
aAdd( aSX9, { ;
	'TDX'																	, ; //X9_DOM
	'001'																	, ; //X9_IDENT
	'TGY'																	, ; //X9_CDOM
	'TDX_COD'																, ; //X9_EXPDOM
	'TGY_CODTDX'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'TDX'																	, ; //X9_DOM
	'002'																	, ; //X9_IDENT
	'TGW'																	, ; //X9_CDOM
	'TDX_COD'																, ; //X9_EXPDOM
	'TGW_EFETDX'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE

aAdd( aSX9, { ;
	'TDX'																	, ; //X9_DOM
	'003'																	, ; //X9_IDENT
	'TDY'																	, ; //X9_CDOM
	'TDX_COD'																, ; //X9_EXPDOM
	'TDY_CODTDX'															, ; //X9_EXPCDOM
	'S'																		, ; //X9_PROPRI
	'1'																		, ; //X9_LIGDOM
	'N'																		, ; //X9_LIGCDOM
	''																		, ; //X9_CONDSQL
	'S'																		, ; //X9_USEFIL
	'S'																		, ; //X9_VINFIL
	'S'																		, ; //X9_CHVFOR
	'S'																		} ) //X9_ENABLE


//
// Atualizando dicionário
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

		AutoGrLog( "Foi incluído o relacionamento " + aSX9[nI][1] + "/" + aSX9[nI][3] )

		oProcess:IncRegua2( "Atualizando Arquivos (SX9)..." )

	EndIf

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SX9" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuHlp
Função de processamento da gravação dos Helps de Campos

@author TOTVS Protheus
@since  30/05/2014
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuHlp( cTexto )
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

cTexto  += "Ínicio da Atualização" + " " + "Helps de Campos" + CRLF + CRLF


oProcess:IncRegua2( "Atualizando Helps de Campos ..." )

//
// Helps Tabela TDW
//
//
// Helps Tabela TDX
//
//
// Helps Tabela TDY
//
aHlpPor := {}
aAdd( aHlpPor, 'Informe o limite minimo para as' )
aAdd( aHlpPor, 'Marcações do Dia.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PTDY_HORMEN", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TDY_HORMEN" + CRLF

aHlpPor := {}
aAdd( aHlpPor, 'Preencher com Informe o limite maximo' )
aAdd( aHlpPor, 'para as Marcações do Dia.' )
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PTDY_HORMAI", aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += "Atualizado o Help do campo " + "TDY_HORMAI" + CRLF

//
// Helps Tabela TFF
//
cTexto += CRLF + "Final da Atualização" + " " + "Helps de Campos" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return {}


//--------------------------------------------------------------------
/*/{Protheus.doc} EscEmpresa
Função genérica para escolha de Empresa, montada pelo SM0

@return aRet Vetor contendo as seleções feitas.
             Se não for marcada nenhuma o vetor volta vazio

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function EscEmpresa()

//---------------------------------------------
// Parâmetro  nTipo
// 1 - Monta com Todas Empresas/Filiais
// 2 - Monta só com Empresas
// 3 - Monta só com Filiais de uma Empresa
//
// Parâmetro  aMarcadas
// Vetor com Empresas/Filiais pré marcadas
//
// Parâmetro  cEmpSel
// Empresa que será usada para montar seleção
//---------------------------------------------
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

oDlg:cToolTip := "Tela para Múltiplas Seleções de Empresas/Filiais"

oDlg:cTitle   := "Selecione a(s) Empresa(s) para Atualização"

@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", "Empresa" Size 178, 095 Of oDlg Pixel
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt "Todos"   Message  Size 40, 007 Pixel Of oDlg;
on Click MarcaTodos( lChk, @aVetor, oLbx )

@ 123, 10 Button oButInv Prompt "&Inverter"  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Inverter Seleção" Of oDlg

// Marca/Desmarca por mascara
@ 113, 51 Say  oSay Prompt "Empresa" Size  40, 08 Of oDlg Pixel
@ 112, 80 MSGet  oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), cMascFil := StrTran( cMascFil, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message "Máscara Empresa ( ?? )"  Of oDlg
@ 123, 50 Button oButMarc Prompt "&Marcar"    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Marcar usando máscara ( ?? )"    Of oDlg
@ 123, 80 Button oButDMar Prompt "&Desmarcar" Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ;
Message "Desmarcar usando máscara ( ?? )" Of oDlg

Define SButton From 111, 125 Type 1 Action ( RetSelecao( @aRet, aVetor ), oDlg:End() ) OnStop "Confirma a Seleção"  Enable Of oDlg
Define SButton From 111, 158 Type 2 Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) OnStop "Abandona a Seleção" Enable Of oDlg
Activate MSDialog  oDlg Center

RestArea( aSalvAmb )
dbSelectArea( "SM0" )
dbCloseArea()

Return  aRet


//--------------------------------------------------------------------
/*/{Protheus.doc} MarcaTodos
Função auxiliar para marcar/desmarcar todos os ítens do ListBox ativo

@param lMarca  Contéudo para marca .T./.F.
@param aVetor  Vetor do ListBox
@param oLbx    Objeto do ListBox

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function MarcaTodos( lMarca, aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := lMarca
Next nI

oLbx:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} InvSelecao
Função auxiliar para inverter a seleção do ListBox ativo

@param aVetor  Vetor do ListBox
@param oLbx    Objeto do ListBox

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function InvSelecao( aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := !aVetor[nI][1]
Next nI

oLbx:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} RetSelecao
Função auxiliar que monta o retorno com as seleções

@param aRet    Array que terá o retorno das seleções (é alterado internamente)
@param aVetor  Vetor do ListBox

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function RetSelecao( aRet, aVetor )
Local  nI    := 0

aRet := {}
For nI := 1 To Len( aVetor )
	If aVetor[nI][1]
		aAdd( aRet, { aVetor[nI][2] , aVetor[nI][3], aVetor[nI][2] +  aVetor[nI][3] } )
	EndIf
Next nI

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} MarcaMas
Função para marcar/desmarcar usando máscaras

@param oLbx     Objeto do ListBox
@param aVetor   Vetor do ListBox
@param cMascEmp Campo com a máscara (???)
@param lMarDes  Marca a ser atribuída .T./.F.

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function MarcaMas( oLbx, aVetor, cMascEmp, lMarDes )
Local cPos1 := SubStr( cMascEmp, 1, 1 )
Local cPos2 := SubStr( cMascEmp, 2, 1 )
Local nPos  := oLbx:nAt
Local nZ    := 0

For nZ := 1 To Len( aVetor )
	If cPos1 == "?" .or. SubStr( aVetor[nZ][2], 1, 1 ) == cPos1
		If cPos2 == "?" .or. SubStr( aVetor[nZ][2], 2, 1 ) == cPos2
			aVetor[nZ][1] := lMarDes
		EndIf
	EndIf
Next

oLbx:nAt := nPos
oLbx:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} VerTodos
Função auxiliar para verificar se estão todos marcados ou não

@param aVetor   Vetor do ListBox
@param lChk     Marca do CheckBox do marca todos (referncia)
@param oChkMar  Objeto de CheckBox do marca todos

@author Ernani Forastieri
@since  27/09/2004
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function VerTodos( aVetor, lChk, oChkMar )
Local lTTrue := .T.
Local nI     := 0

For nI := 1 To Len( aVetor )
	lTTrue := IIf( !aVetor[nI][1], .F., lTTrue )
Next nI

lChk := IIf( lTTrue, .T., .F. )
oChkMar:Refresh()

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} MyOpenSM0
Função de processamento abertura do SM0 modo exclusivo

@author TOTVS Protheus
@since  30/05/2014
@obs    Gerado por EXPORDIC - V.4.19.9.2 EFS / Upd. V.4.17.9 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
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
	MsgStop( "Não foi possível a abertura da tabela " + ;
	IIf( lShared, "de empresas (SM0).", "de empresas (SM0) de forma exclusiva." ), "ATENÇÃO" )
EndIf

Return lOpen


/////////////////////////////////////////////////////////////////////////////
