#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDLO139.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

#DEFINE CSSBOTAO	"QPushButton { color: #024670; "+;
"    border-image: url(rpo:fwstd_btn_nml.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"+;
"QPushButton:pressed {	color: #FFFFFF; "+;
"    border-image: url(rpo:fwstd_btn_prd.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"

//--------------------------------------------------------------------
/*/{Protheus.doc} UPDLO139
Função de update de dicionários para compatibilização.

@author TOTVS Protheus
@since  30/07/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function UPDLO139( cEmpAmb, cFilAmb )

Local   aSay      := {}
Local   aButton   := {}
Local   aMarcadas := {}
Local   cTitulo   := STR0001 //"ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"
Local   cDesc1    := STR0002 //"Esta rotina tem como função fazer  a atualização  dos dicionários do Sistema ( SX?/SIX )"
Local   cDesc2    := STR0003 //"para a nova funcionalidade do SIGALOJA/SIGAFRT: Serviços Financeiros."
Local   cDesc3    := STR0004 //"Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros"
Local   cDesc4    := STR0005 //"usuários  ou  jobs utilizando  o sistema.  É EXTREMAMENTE recomendável  que  se  faça um"
Local   cDesc5    := STR0006 //"BACKUP  dos DICIONÁRIOS  e da  BASE DE DADOS antes desta atualização, para que caso "
Local   cDesc6    := STR0007 //"ocorram eventuais falhas, esse backup possa ser restaurado."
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
aAdd( aSay, cDesc6 )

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
		If lAuto .OR. MsgNoYes( STR0008, cTitulo ) //"Confirma a atualização dos dicionários ?"
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas, lAuto ) }, STR0009, STR0010, .F. ) //"Atualizando"#"Aguarde, atualizando ..."
			oProcess:Activate()

			If lAuto
				If lOk
					MsgStop( STR0011, "UPDLO139" ) //"Atualização Realizada."
				Else
					MsgStop( STR0012, "UPDLO139" ) //"Atualização não Realizada."
				EndIf
				dbCloseAll()
			Else
				If lOk
					Final( STR0013 ) //"Atualização Concluída."
				Else
					Final( STR0012 ) //"Atualização não Realizada."
				EndIf
			EndIf

		Else
			MsgStop( STR0012, "UPDLO139" ) //"Atualização não Realizada."

		EndIf

	Else
		MsgStop( STR0012, "UPDLO139" ) //"Atualização não Realizada."

	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  30/07/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSTProc( lEnd, aMarcadas, lAuto )
Local   aInfo     := {}
Local   aRecnoSM0 := {}
Local   cAux      := ""
Local   cFile     := ""
Local   cFileLog  := ""
Local   cMask     := STR0014 + "(*.TXT)|*.txt|" //"Arquivos Texto"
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
				MsgStop( STR0015 + aRecnoSM0[nI][2] + STR0016 ) //"Atualização da empresa "#" não efetuada."
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( Replicate( " ", 128 ) )
			AutoGrLog( STR0017 ) //"LOG DA ATUALIZAÇÃO DOS DICIONÁRIOS"
			AutoGrLog( Replicate( " ", 128 ) )
			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( " " )
			AutoGrLog( STR0018 ) //" Dados Ambiente"
			AutoGrLog( " --------------------" )
			AutoGrLog( STR0019 + cEmpAnt + "/" + cFilAnt ) //" Empresa / Filial...: "
			AutoGrLog( STR0020 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) ) //" Nome Empresa.......: "
			AutoGrLog( STR0021 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) ) //" Nome Filial........: "
			AutoGrLog( STR0022 + DtoC( dDataBase ) ) //" DataBase...........: "
			AutoGrLog( STR0023 + DtoC( Date() )  + " / " + Time() ) //" Data / Hora Ínicio.: "
			AutoGrLog( STR0024 + GetEnvServer()  ) //" Environment........: "
			AutoGrLog( STR0025 + GetSrvProfString( "StartPath", "" ) ) //" StartPath..........: "
			AutoGrLog( STR0026 + GetSrvProfString( "RootPath" , "" ) ) //" RootPath...........: "
			AutoGrLog( STR0027 + GetVersao(.T.) ) //" Versão.............: "
			AutoGrLog( STR0028 + __cUserId + " " +  cUserName ) //" Usuário TOTVS .....: "
			AutoGrLog( STR0029 + GetComputerName() ) //" Computer Name......: "

			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				AutoGrLog( " " )
				AutoGrLog( STR0030 ) //" Dados Thread"
				AutoGrLog( " --------------------" )
				AutoGrLog( STR0031 + aInfo[nPos][1] ) //" Usuário da Rede....: "
				AutoGrLog( STR0032 + aInfo[nPos][2] ) //" Estação............: "
				AutoGrLog( STR0033 + aInfo[nPos][5] ) //" Programa Inicial...: "
				AutoGrLog( STR0034 + aInfo[nPos][6] ) //" Environment........: "
				AutoGrLog( STR0035 + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) ) ) //" Conexão............: "
			EndIf
			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( " " )

			If !lAuto
				AutoGrLog( Replicate( "-", 128 ) )
				AutoGrLog( STR0036 + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF ) //"Empresa : "
			EndIf

			oProcess:SetRegua1( 8 )

			//------------------------------------
			// Atualiza o dicionário SX2
			//------------------------------------
			oProcess:IncRegua1( STR0037 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de arquivos"
			FSAtuSX2()

			//------------------------------------
			// Atualiza o dicionário SX3
			//------------------------------------
			FSAtuSX3()

			//------------------------------------
			// Atualiza o dicionário SIX
			//------------------------------------
			oProcess:IncRegua1( STR0038 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de índices"
			FSAtuSIX()

			oProcess:IncRegua1( STR0039 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de dados"
			oProcess:IncRegua2( STR0040 ) //"Atualizando campos/índices"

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
					MsgStop( STR0041 + aArqUpd[nX] + STR0042, STR0043 ) //"Ocorreu um erro desconhecido durante a atualização da tabela : "#". Verifique a integridade do dicionário e da tabela."#"ATENÇÃO"
					AutoGrLog( STR0044 + aArqUpd[nX] ) //"Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : "
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX

			//------------------------------------
			// Atualiza o dicionário SX6
			//------------------------------------
			oProcess:IncRegua1( STR0045 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de parâmetros"
			FSAtuSX6()

			//------------------------------------
			// Atualiza o dicionário SX7
			//------------------------------------
			oProcess:IncRegua1( STR0046 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de gatilhos"
			FSAtuSX7()

			//------------------------------------
			// Atualiza o dicionário SXA
			//------------------------------------
			oProcess:IncRegua1( STR0047 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de pastas"
			FSAtuSXA()

			//------------------------------------
			// Atualiza o dicionário SXB
			//------------------------------------
			oProcess:IncRegua1( STR0048 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de consultas padrão"
			FSAtuSXB()

			//------------------------------------
			// Atualiza o dicionário SX5
			//------------------------------------
			oProcess:IncRegua1( STR0049 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de tabelas sistema"
			FSAtuSX5()

			//------------------------------------
			// Atualiza o dicionário SX1
			//------------------------------------
			oProcess:IncRegua1( STR0050 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de perguntas"
			FSAtuSX1()

			//------------------------------------
			// Atualiza os helps
			//------------------------------------
			oProcess:IncRegua1( STR0051 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Helps de Campo"
			FSAtuHlp()
			FSAtuHlpX1()

			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( STR0053 + DtoC( Date() ) + " / " + Time() ) //" Data / Hora Final.: "
			AutoGrLog( Replicate( "-", 128 ) )

			RpcClearEnv()

		Next nI

		If !lAuto

			cTexto := LeLog()

			Define Font oFont Name "Mono AS" Size 5, 12

			Define MsDialog oDlg Title STR0052 From 3, 0 to 340, 417 Pixel //"Atualização concluida."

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
@since  30/07/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX2()
Local aEstrut   := {}
Local aSX2      := {}
Local cAlias    := ""
Local cEmpr     := ""
Local cPath     := ""
Local nI        := 0
Local nJ        := 0

AutoGrLog( STR0068 + " SX2" + CRLF ) //"Ínicio da Atualização"

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"  , "X2_NOMESPA", "X2_NOMEENG", ;
             "X2_DELET"  , "X2_MODO"   , "X2_TTS"    , "X2_ROTINA", "X2_PYME"   , "X2_UNICO"  , ;
             "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }

dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIF(!EMPTY(cPath),IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath ),cPath)
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela MG6
//
aAdd( aSX2, { ;
	'MG6'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MG6'+cEmpr																, ; //X2_ARQUIVO
	STR0069																	, ; //X2_NOME 		//#"GRUPO DE LAYOUT"
	STR0069																	, ; //X2_NOMESPA 	//#"GRUPO DE LAYOUT"
	STR0069																	, ; //X2_NOMEENG 	//#"GRUPO DE LAYOUT"
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'MG6_FILIAL+MG6_CODIGO+MG6_LAYOUT'										, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela MG7
//
aAdd( aSX2, { ;
	'MG7'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MG7'+cEmpr																, ; //X2_ARQUIVO
	STR0070																	, ; //X2_NOME 		//#"CONFIGURADOR  REGRA CLIENTE"
	STR0070																	, ; //X2_NOMESPA 	//#"CONFIGURADOR  REGRA CLIENTE"
	STR0070																	, ; //X2_NOMEENG 	//#"CONFIGURADOR  REGRA CLIENTE"
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'MG7_FILIAL+MG7_CODIGO+MG7_ITEM'										, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela MG8
//
aAdd( aSX2, { ;
	'MG8'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MG8'+cEmpr																, ; //X2_ARQUIVO
	STR0054																	, ; //X2_NOME 		#"CADASTRO DE SERVICO"
	STR0054																	, ; //X2_NOMESPA 	#"CADASTRO DE SERVICO"
	STR0054																	, ; //X2_NOMEENG 	#"CADASTRO DE SERVICO"
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'MG8_FILIAL+MG8_CODIGO'													, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela MG9
//
aAdd( aSX2, { ;
	'MG9'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MG9'+cEmpr																, ; //X2_ARQUIVO
	STR0055																	, ; //X2_NOME 		#"CHAVE DE REGISTRO"
	STR0055																	, ; //X2_NOMESPA	#"CHAVE DE REGISTRO"
	STR0055																	, ; //X2_NOMEENG	#"CHAVE DE REGISTRO"
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'MG9_FILIAL+MG9_CODIGO'													, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela MBF
//
aAdd( aSX2, { ;
	'MBF'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MBF'+cEmpr																, ; //X2_ARQUIVO
	STR0056																	, ; //X2_NOME		#"GARANTIA POR FAIXA DE PRECO"
	STR0056																	, ; //X2_NOMESPA	#"GARANTIA POR FAIXA DE PRECO"
	STR0056																	, ; //X2_NOMEENG	#"GARANTIA POR FAIXA DE PRECO"
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'MBF_FILIAL+MBF_PRDGAR+MBF_PRODPR+MBF_GRUPO'							, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela MBL
//
aAdd( aSX2, { ;
	'MBL'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MBL'+cEmpr																, ; //X2_ARQUIVO
	STR0057																	, ; //X2_NOME 		#"Itens do Orcamento"
	STR0057																	, ; //X2_NOMESPA	#"Itens do Orcamento"
	STR0057																	, ; //X2_NOMEENG	#"Itens do Orcamento"
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'N'																		, ; //X2_PYME
	'MBL_FILIAL+MBL_CODIGO+MBL_ITEM'										, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela MFE
//
aAdd( aSX2, { ;
	'MFE'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MFE'+cEmpr																, ; //X2_ARQUIVO
	STR0058																	, ; //X2_NOME		#"Cadastro de Linhas"
	STR0058																	, ; //X2_NOMESPA	#"Cadastro de Linhas"
	STR0058																	, ; //X2_NOMEENG	#"Cadastro de Linhas"
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'MFE_FILIAL+MFE_CODIGO+MFE_ITEM'										, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela MFF
//
aAdd( aSX2, { ;
	'MFF'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MFF'+cEmpr																, ; //X2_ARQUIVO
	STR0059																	, ; //X2_NOME		#"CADASTRO DE BLOCOS"
	STR0059																	, ; //X2_NOMESPA	#"CADASTRO DE BLOCOS"
	STR0059																	, ; //X2_NOMEENG	#"CADASTRO DE BLOCOS"
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'MFF_FILIAL+MFF_CODIGO+MFF_CABECA+MFF_REGIST+MFF_RODAPE'				, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela MFG
//
aAdd( aSX2, { ;
	'MFG'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MFG'+cEmpr																, ; //X2_ARQUIVO
	STR0060																	, ; //X2_NOME		#"CADASTRO DE LAYOUT"
	STR0060																	, ; //X2_NOMESPA	#"CADASTRO DE LAYOUT"
	STR0060																	, ; //X2_NOMEENG	#"CADASTRO DE LAYOUT"
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'MFG_FILIAL+MFG_CODIGO'													, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela MFH
//
aAdd( aSX2, { ;
	'MFH'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MFH'+cEmpr																, ; //X2_ARQUIVO
	STR0061																	, ; //X2_NOME		#"LOTES ARQUIVOS GERADOS"
	STR0061																	, ; //X2_NOMESPA	#"LOTES ARQUIVOS GERADOS"
	STR0061																	, ; //X2_NOMEENG	#"LOTES ARQUIVOS GERADOS"
	0																		, ; //X2_DELET
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'MFH_FILIAL+MFH_LOTE'													, ; //X2_UNICO
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela MFI
//
aAdd( aSX2, { ;
	'MFI'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MFI'+cEmpr																, ; //X2_ARQUIVO
	STR0062																	, ; //X2_NOME		#"VENDAS GAR. EST./SERV. FIN."
	STR0062																	, ; //X2_NOMESPA	#"VENDAS GAR. EST./SERV. FIN."
	STR0062																	, ; //X2_NOMEENG	#"VENDAS GAR. EST./SERV. FIN."
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	'S'																		, ; //X2_PYME
	'MFI_FILIAL+MFI_CODIGO'													, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela MFO
//
aAdd( aSX2, { ;
	'MFO'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MFO'+cEmpr																, ; //X2_ARQUIVO
	STR0063																	, ; //X2_NOME		#"CADASTRO DE ERROS"
	STR0063																	, ; //X2_NOMESPA	#"CADASTRO DE ERROS"
	STR0063																	, ; //X2_NOMEENG	#"CADASTRO DE ERROS"
	0																		, ; //X2_DELET
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	'MFO_FILIAL+MFO_CODIGO'													, ; //X2_UNICO
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( "SX2" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	oProcess:IncRegua2( STR0064 ) //"Atualizando Arquivos (SX2)..."

	If SX2->( dbSeek( aSX2[nI][1] ) )
		RecLock( "SX2", .F. )
		SX2->(dbDelete())
		MsUnlock()
		
		AutoGrLog( STR0514 + aSX2[nI][1] ) //"Foi alterada a tabela "
	Else
		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + "/"
			AutoGrLog( STR0065 + aSX2[nI][1] ) //"Foi incluída a tabela "
		EndIf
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
Next nI

AutoGrLog( CRLF + STR0067 + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização" 

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  30/07/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX3()
Local aEstrut   := {}
Local aSX3      := {}
Local cAlias    := ""
Local cAliasAtu := ""
Local cMsg      := ""
Local cSeqAtu   := ""
Local cX3Campo  := ""
Local cX3Dado   := ""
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

AutoGrLog( STR0068 + " SX3" + CRLF ) //"Ínicio da Atualização" 

aEstrut := { { "X3_ARQUIVO", 0 }, { "X3_ORDEM"  , 0 }, { "X3_CAMPO"  , 0 }, { "X3_TIPO"   , 0 }, { "X3_TAMANHO", 0 }, { "X3_DECIMAL", 0 }, ;
             { "X3_TITULO" , 0 }, { "X3_TITSPA" , 0 }, { "X3_TITENG" , 0 }, { "X3_DESCRIC", 0 }, { "X3_DESCSPA", 0 }, { "X3_DESCENG", 0 }, ;
             { "X3_PICTURE", 0 }, { "X3_VALID"  , 0 }, { "X3_USADO"  , 0 }, { "X3_RELACAO", 0 }, { "X3_F3"     , 0 }, { "X3_NIVEL"  , 0 }, ;
             { "X3_RESERV" , 0 }, { "X3_CHECK"  , 0 }, { "X3_TRIGGER", 0 }, { "X3_PROPRI" , 0 }, { "X3_BROWSE" , 0 }, { "X3_VISUAL" , 0 }, ;
             { "X3_CONTEXT", 0 }, { "X3_OBRIGAT", 0 }, { "X3_VLDUSER", 0 }, { "X3_CBOX"   , 0 }, { "X3_CBOXSPA", 0 }, { "X3_CBOXENG", 0 }, ;
             { "X3_PICTVAR", 0 }, { "X3_WHEN"   , 0 }, { "X3_INIBRW" , 0 }, { "X3_GRPSXG" , 0 }, { "X3_FOLDER" , 0 }, { "X3_PYME"   , 0 }, ;
             { "X3_AGRUP"  , 0 } }

aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )


//
// Campos Tabela MG6
//
aAdd( aSX3, { ;
	'MG6'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MG6_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWGETTAMFILIAL															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0071																	, ; //X3_TITULO		#"Filial"
	STR0071																	, ; //X3_TITSPA		#"Filial"
	STR0071																	, ; //X3_TITENG		#"Filial"
	STR0072																	, ; //X3_DESCRIC	#"Filial do Sistema"
	STR0072																	, ; //X3_DESCSPA	#"Filial do Sistema"
	STR0072																	, ; //X3_DESCENG	#"Filial do Sistema"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG6'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MG6_CODIGO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0073																	, ; //X3_TITULO		#"Codigo"
	STR0073																	, ; //X3_TITSPA		#"Codigo"
	STR0073																	, ; //X3_TITENG		#"Codigo"
	STR0074																	, ; //X3_DESCRIC	#"Codigo Grupo Layout"
	STR0074																	, ; //X3_DESCSPA	#"Codigo Grupo Layout"
	STR0074																	, ; //X3_DESCENG	#"Codigo Grupo Layout"
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'GetSXENum("MG6","MG6_CODIGO")'											, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG6'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MG6_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0075																	, ; //X3_TITULO		#"Descricao"
	STR0075																	, ; //X3_TITSPA		#"Descricao"
	STR0075																	, ; //X3_TITENG		#"Descricao"
	STR0077																	, ; //X3_DESCRIC	#"Descricao Grupo de Layout"
	STR0077																	, ; //X3_DESCSPA	#"Descricao Grupo de Layout"
	STR0077																	, ; //X3_DESCENG	#"Descricao Grupo de Layout"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG6'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MG6_ITEM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0078																	, ; //X3_TITULO 	#"Item"
	STR0078																	, ; //X3_TITSPA		#"Item"
	STR0078																	, ; //X3_TITENG		#"Item"
	STR0078																	, ; //X3_DESCRIC	#"Item"
	STR0078																	, ; //X3_DESCSPA	#"Item"
	STR0078																	, ; //X3_DESCENG	#"Item"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG6'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MG6_LAYOUT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0079																	, ; //X3_TITULO		#"Cod.Layout"
	STR0079																	, ; //X3_TITSPA		#"Cod.Layout"
	STR0079																	, ; //X3_TITENG		#"Cod.Layout"
	STR0080																	, ; //X3_DESCRIC	#"Codigo do layout"
	STR0080																	, ; //X3_DESCSPA	#"Codigo do layout"
	STR0080																	, ; //X3_DESCENG	#"Codigo do layout"
	'@!'																	, ; //X3_PICTURE	
	'ExistCPO("MFG",M->MG6_LAYOUT)'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'MFG'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG6'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MG6_DSCLAY'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0081																	, ; //X3_TITULO		#"Desc.Layout"
	STR0081																	, ; //X3_TITSPA		#"Desc.Layout"
	STR0081																	, ; //X3_TITENG		#"Desc.Layout"
	STR0082																	, ; //X3_DESCRIC	#"Descricao do layout"
	STR0082																	, ; //X3_DESCSPA	#"Descricao do layout"
	STR0082																	, ; //X3_DESCENG	#"Descricao do layout"
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'If(!INCLUI,Posicione("MFG",1,xFilial("MFG")+MG6->MG6_LAYOUT,"MFG_DESCRI")," ")', ; //X3_RELACAO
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
	'POSICIONE("MFG",1,xFilial("MFG")+MG6->MG6_LAYOUT,"MFG_DESCRI")'		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG6'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MG6_CODERR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0507																	, ; //X3_TITULO		#"Cod. Erro"
	STR0507																	, ; //X3_TITSPA		#"Cod. Erro"
	STR0507																	, ; //X3_TITENG		#"Cod. Erro"
	STR0508																	, ; //X3_DESCRIC	#"Codigo do Erro"
	STR0508																	, ; //X3_DESCSPA	#"Codigo do Erro"
	STR0508																	, ; //X3_DESCENG	#"Codigo do Erro"
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'MFO'																	, ; //X3_F3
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

//
// Campos Tabela MG7
//
aAdd( aSX3, { ;
	'MG7'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MG7_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWGETTAMFILIAL															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0071																	, ; //X3_TITULO		#"Filial"
	STR0071																	, ; //X3_TITSPA		#"Filial"
	STR0071																	, ; //X3_TITENG		#"Filial"
	STR0072																	, ; //X3_DESCRIC	#"Filial do Sistema"
	STR0072																	, ; //X3_DESCSPA	#"Filial do Sistema"
	STR0072																	, ; //X3_DESCENG	#"Filial do Sistema"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG7'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MG7_CODIGO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0073																	, ; //X3_TITULO		#"Codigo"
	STR0073																	, ; //X3_TITSPA		#"Codigo"
	STR0073																	, ; //X3_TITENG		#"Codigo"
	STR0083																	, ; //X3_DESCRIC	#"Codigo Regra Cliente"
	STR0083																	, ; //X3_DESCSPA	#"Codigo Regra Cliente"
	STR0083																	, ; //X3_DESCENG	#"Codigo Regra Cliente"
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'GetSXENum("MG7","MG7_CODIGO")'											, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG7'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MG7_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0075																	, ; //X3_TITULO		#"Descricao"
	STR0075																	, ; //X3_TITSPA		#"Descricao"
	STR0075																	, ; //X3_TITENG		#"Descricao"
	STR0084																	, ; //X3_DESCRIC	#"Descricao Regra Cliente"
	STR0084																	, ; //X3_DESCSPA	#"Descricao Regra Cliente"
	STR0084																	, ; //X3_DESCENG	#"Descricao Regra Cliente"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG7'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MG7_ITEM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0078																	, ; //X3_TITULO 	#"Item"
	STR0078																	, ; //X3_TITSPA		#"Item"
	STR0078																	, ; //X3_TITENG		#"Item"
	STR0078																	, ; //X3_DESCRIC	#"Item"
	STR0078																	, ; //X3_DESCSPA	#"Item"
	STR0078																	, ; //X3_DESCENG	#"Item"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG7'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MG7_CAMPO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0085																	, ; //X3_TITULO		#"Cpo.Cad. Cli"
	STR0085																	, ; //X3_TITSPA		#"Cpo.Cad. Cli"
	STR0085																	, ; //X3_TITENG		#"Cpo.Cad. Cli"
	STR0086																	, ; //X3_DESCRIC	#"Cpo.Cadastro de Cliente"
	STR0086																	, ; //X3_DESCSPA	#"Cpo.Cadastro de Cliente"
	STR0086																	, ; //X3_DESCENG	#"Cpo.Cadastro de Cliente"
	'@!'																	, ; //X3_PICTURE
	'LJ871BA(1) .AND. Lj871VldCpo()'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SX3MG7'																, ; //X3_F3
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG7'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MG7_FORMUL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	128																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0087																	, ; //X3_TITULO		#"Formula"
	STR0087																	, ; //X3_TITSPA		#"Formula"
	STR0087																	, ; //X3_TITENG		#"Formula"
	STR0087																	, ; //X3_DESCRIC	#"Formula"
	STR0087																	, ; //X3_DESCSPA	#"Formula"
	STR0087																	, ; //X3_DESCENG	#"Formula"
	'@!'																	, ; //X3_PICTURE
	'A370VerFor() .AND. Lj871VldCpo()'										, ; //X3_VALID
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG7'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MG7_MSGPD'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	250																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0088																	, ; //X3_TITULO		#"Msg.Padrao"
	STR0088																	, ; //X3_TITSPA		#"Msg.Padrao"
	STR0088																	, ; //X3_TITENG		#"Msg.Padrao"
	STR0089																	, ; //X3_DESCRIC	#"Mensagem padrao"
	STR0089																	, ; //X3_DESCSPA	#"Mensagem padrao"
	STR0089																	, ; //X3_DESCENG	#"Mensagem padrao"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

//
// Campos Tabela MG8
//
aAdd( aSX3, { ;
	'MG8'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MG8_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWGETTAMFILIAL															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0071																	, ; //X3_TITULO		#"Filial"
	STR0071																	, ; //X3_TITSPA		#"Filial"
	STR0071																	, ; //X3_TITENG		#"Filial"
	STR0072																	, ; //X3_DESCRIC	#"Filial do Sistema"
	STR0072																	, ; //X3_DESCSPA	#"Filial do Sistema"
	STR0072																	, ; //X3_DESCENG	#"Filial do Sistema"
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
	'1'																		, ; //X3_FOLDER 	
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG8'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MG8_CODIGO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0090																	, ; //X3_TITULO		#"Cod. Servico"
	STR0090																	, ; //X3_TITSPA		#"Cod. Servico"
	STR0090																	, ; //X3_TITENG		#"Cod. Servico"
	STR0090																	, ; //X3_DESCRIC	#"Cod. Servico"
	STR0090																	, ; //X3_DESCSPA	#"Cod. Servico"
	STR0090																	, ; //X3_DESCENG	#"Cod. Servico"
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'GetSXENum("MG8","MG8_CODIGO")'											, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'1'																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG8'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MG8_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0075																	, ; //X3_TITULO		#"Descricao"
	STR0075																	, ; //X3_TITSPA		#"Descricao"
	STR0075																	, ; //X3_TITENG		#"Descricao"
	STR0076																	, ; //X3_DESCRIC	#"Descricao do Serviço"
	STR0076																	, ; //X3_DESCSPA	#"Descricao do Serviço"
	STR0076																	, ; //X3_DESCENG	#"Descricao do Serviço"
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
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG8'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MG8_INIVIG'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0091																	, ; //X3_TITULO		#"Dt. Ini. Vig"
	STR0091																	, ; //X3_TITSPA		#"Dt. Ini. Vig"
	STR0091																	, ; //X3_TITENG		#"Dt. Ini. Vig"
	STR0092																	, ; //X3_DESCRIC	#"Data Inicial Vigencia"
	STR0092																	, ; //X3_DESCSPA	#"Data Inicial Vigencia"
	STR0092																	, ; //X3_DESCENG	#"Data Inicial Vigencia"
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
	'S'																		, ; //X3_PROPRI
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
	'1'																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG8'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MG8_FIMVIG'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0093																	, ; //X3_TITULO		#"Dt.Fim Vigen"
	STR0093																	, ; //X3_TITSPA		#"Dt.Fim Vigen"
	STR0093																	, ; //X3_TITENG		#"Dt.Fim Vigen"
	STR0094																	, ; //X3_DESCRIC	#"Data final Vigencia"
	STR0094																	, ; //X3_DESCSPA	#"Data final Vigencia"
	STR0094																	, ; //X3_DESCENG	#"Data final Vigencia"
	''																		, ; //X3_PICTURE
	'M->MG8_FIMVIG >= M->MG8_INIVIG'										, ; //X3_VALID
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
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG8'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MG8_GRPLAY'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0095																	, ; //X3_TITULO		#"Grupo Layout"
	STR0095																	, ; //X3_TITSPA		#"Grupo Layout"
	STR0095																	, ; //X3_TITENG		#"Grupo Layout"
	STR0095																	, ; //X3_DESCRIC	#"Grupo Layout"
	STR0095																	, ; //X3_DESCSPA	#"Grupo Layout"
	STR0095																	, ; //X3_DESCENG	#"Grupo Layout"
	'@!'																	, ; //X3_PICTURE
	'ExistCPO("MG6",M->MG8_GRPLAY)'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'MG6'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'1'																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG8'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MG8_ADMIN'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0096																	, ; //X3_TITULO		#"Adm.Financ"
	STR0096																	, ; //X3_TITSPA		#"Adm.Financ"
	STR0096																	, ; //X3_TITENG		#"Adm.Financ"
	STR0097																	, ; //X3_DESCRIC	#"Administradora financeira"
	STR0097																	, ; //X3_DESCSPA	#"Administradora financeira"
	STR0097																	, ; //X3_DESCENG	#"Administradora financeira"
	'@!'																	, ; //X3_PICTURE
	'ExistCPO("SAE",M->MG8_ADMIN)'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SAE'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'1'																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG8'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'MG8_PRDSB1'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0098																	, ; //X3_TITULO		#"Prd.Serv.Ven"
	STR0098																	, ; //X3_TITSPA		#"Prd.Serv.Ven"
	STR0098																	, ; //X3_TITENG		#"Prd.Serv.Ven"
	STR0099																	, ; //X3_DESCRIC	#"Prd.Serv. na venda"
	STR0099																	, ; //X3_DESCSPA	#"Prd.Serv. na venda"
	STR0099																	, ; //X3_DESCENG	#"Prd.Serv. na venda"
	'@!'																	, ; //X3_PICTURE
	'ExistCPO("SB1",M->MG8_PRDSB1) .AND. Mg8VldPd(M->MG8_PRDSB1)'			, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SB1SFI'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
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
	'030'																	, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG8'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'MG8_DCRSB1'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0100																	, ; //X3_TITULO		#"Desc.Prod"
	STR0100																	, ; //X3_TITSPA		#"Desc.Prod"
	STR0100																	, ; //X3_TITENG		#"Desc.Prod"
	STR0101																	, ; //X3_DESCRIC	#"Descricao do Produto"
	STR0101																	, ; //X3_DESCSPA	#"Descricao do Produto"
	STR0101																	, ; //X3_DESCENG	#"Descricao do Produto"
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'If(!INCLUI,Posicione("SB1",1,xFilial("SB1")+MG8->MG8_PRDSB1,"B1_DESC")," ")', ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'Posicione("SB1",1,xFilial("SB1")+MG8->MG8_PRDSB1,"B1_DESC")'			, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG8'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'MG8_TESSB1'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0102																	, ; //X3_TITULO		#"Tes Prd.Ven"
	STR0102																	, ; //X3_TITSPA		#"Tes Prd.Ven"
	STR0102																	, ; //X3_TITENG		#"Tes Prd.Ven"
	STR0103																	, ; //X3_DESCRIC	#"Tes Prd.Venda"
	STR0103																	, ; //X3_DESCSPA	#"Tes Prd.Venda"
	STR0103																	, ; //X3_DESCENG	#"Tes Prd.Venda"
	'@!'																	, ; //X3_PICTURE
	'ExistCPO(' + DUPLAS  + 'SF4' + DUPLAS  + ',M->MG8_TESSB1) .AND. M->MG8_TESSB1 > ' + SIMPLES + '500' + SIMPLES + '', ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SF4'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'1'																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG8'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'MG8_NATURE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0104																	, ; //X3_TITULO		#"Natureza"
	STR0104																	, ; //X3_TITSPA		#"Natureza"
	STR0104																	, ; //X3_TITENG		#"Natureza"
	STR0105																	, ; //X3_DESCRIC	#"Codigo Natureza"
	STR0105																	, ; //X3_DESCSPA	#"Codigo Natureza"
	STR0105																	, ; //X3_DESCENG	#"Codigo Natureza"
	'@!'																	, ; //X3_PICTURE
	'ExistCPO("SED",M->MG8_NATURE)'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SED'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG8'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'MG8_PREFIX'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0106																	, ; //X3_TITULO		#"Prefixo"
	STR0106																	, ; //X3_TITSPA		#"Prefixo"
	STR0106																	, ; //X3_TITENG		#"Prefixo"
	STR0106																	, ; //X3_DESCRIC	#"Prefixo"
	STR0106																	, ; //X3_DESCSPA	#"Prefixo"
	STR0106																	, ; //X3_DESCENG	#"Prefixo"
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
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG8'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'MG8_PRDSF'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0107																	, ; //X3_TITULO		#"Prd Prest Sv"
	STR0107																	, ; //X3_TITSPA		#"Prd Prest Sv"
	STR0107																	, ; //X3_TITENG		#"Prd Prest Sv"
	STR0108																	, ; //X3_DESCRIC	#"Produto Prestacao Servico"
	STR0108																	, ; //X3_DESCSPA	#"Produto Prestacao Servico"
	STR0108																	, ; //X3_DESCENG	#"Produto Prestacao Servico"
	'@!'																	, ; //X3_PICTURE
	'ExistCPO("SB1",M->MG8_PRDSF)'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SB1'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'030'																	, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG8'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'MG8_DCRSF'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0109																	, ; //X3_TITULO		#"Desc.Produto"
	STR0109																	, ; //X3_TITSPA		#"Desc.Produto"
	STR0109																	, ; //X3_TITENG		#"Desc.Produto"
	STR0101																	, ; //X3_DESCRIC	#"Descricao do Produto"
	STR0101																	, ; //X3_DESCSPA	#"Descricao do Produto"
	STR0101																	, ; //X3_DESCENG	#"Descricao do Produto"
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'If(!INCLUI,Posicione("SB1",1,xFilial("SB1")+MG8->MG8_PRDSF,"B1_DESC")," ")', ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'Posicione("SB1",1,xFilial("SB1")+MG8->MG8_PRDSF,"B1_DESC")'			, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG8'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'MG8_MESSF'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0110																	, ; //X3_TITULO		#"Meses Servic"
	STR0110																	, ; //X3_TITSPA		#"Meses Servic"
	STR0110																	, ; //X3_TITENG		#"Meses Servic"
	STR0111																	, ; //X3_DESCRIC	#"Meses Servico Financeiro"
	STR0111																	, ; //X3_DESCSPA	#"Meses Servico Financeiro"
	STR0111																	, ; //X3_DESCENG	#"Meses Servico Financeiro"
	'@E 99,999'																, ; //X3_PICTURE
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
	'1'																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG8'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'MG8_RDMAKE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0112																	, ; //X3_TITULO		#"Script Impr."
	STR0112																	, ; //X3_TITSPA		#"Script Impr."
	STR0112																	, ; //X3_TITENG		#"Script Impr."
	STR0113																	, ; //X3_DESCRIC	#"Script Impressao"
	STR0113																	, ; //X3_DESCSPA	#"Script Impressao"
	STR0113																	, ; //X3_DESCENG	#"Script Impressao"
	'@!'																	, ; //X3_PICTURE
	'A370VerFor()'															, ; //X3_VALID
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
	'1'																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG8'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'MG8_TPPREC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0114																	, ; //X3_TITULO		#"Tipo Precifi"
	STR0114																	, ; //X3_TITSPA		#"Tipo Precifi"
	STR0114																	, ; //X3_TITENG		#"Tipo Precifi"
	STR0115																	, ; //X3_DESCRIC	#"Tipo Precificacao"				
	STR0115																	, ; //X3_DESCSPA	#"Tipo Precificacao"
	STR0115																	, ; //X3_DESCENG	#"Tipo Precificacao"
	''																		, ; //X3_PICTURE
	'Pertence("12") .AND. Lj871VlTp()'										, ; //X3_VALID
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
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0520																, ; //X3_CBOX		//"1=Faixa de preco;2=Fixo"
	STR0520																, ; //X3_CBOXSPA	//"1=Faixa de preco;2=Fixo"
	STR0520																, ; //X3_CBOXENG	//"1=Faixa de preco;2=Fixo"
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG8'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'MG8_TPXPRD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0116																	, ; //X3_TITULO		#"Vinc. Produt"
	STR0116																	, ; //X3_TITSPA		#"Vinc. Produt"
	STR0116																	, ; //X3_TITENG		#"Vinc. Produt"
	STR0117																	, ; //X3_DESCRIC	#"Vinculado Produto"
	STR0117																	, ; //X3_DESCSPA	#"Vinculado Produto"
	STR0117																	, ; //X3_DESCENG	#"Vinculado Produto"
	'@!'																	, ; //X3_PICTURE
	'Pertence("12") .AND. Lj871VlTp()'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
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
	STR0165																	, ; //X3_CBOX //"1=Sim;2=Nao"
	STR0165																	, ; //X3_CBOXSPA //"1=Sim;2=Nao"
	STR0165																	, ; //X3_CBOXENG //"1=Sim;2=Nao"
	''																		, ; //X3_PICTVAR
	'M->MG8_TPPREC=="2"'													, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG8'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'MG8_TES'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0118																	, ; //X3_TITULO		#"Tp Saida"
	STR0118																	, ; //X3_TITSPA		#"Tp Saida"
	STR0118																	, ; //X3_TITENG		#"Tp Saida"
	STR0119																	, ; //X3_DESCRIC	#"Tipo de Saida"
	STR0119																	, ; //X3_DESCSPA	#"Tipo de Saida"
	STR0119																	, ; //X3_DESCENG	#"Tipo de Saida"
	'@!'																	, ; //X3_PICTURE
	'ExistCPO(' + DUPLAS  + 'SF4' + DUPLAS  + ',M->MG8_TES) .AND. M->MG8_TES > ' + SIMPLES + '500' + SIMPLES + '', ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SF4'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG8'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'MG8_REGRA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0120																	, ; //X3_TITULO		#"Regra Cli."
	STR0120																	, ; //X3_TITSPA		#"Regra Cli."
	STR0120																	, ; //X3_TITENG		#"Regra Cli."
	STR0121																	, ; //X3_DESCRIC	#"Regra Cliente"
	STR0121																	, ; //X3_DESCSPA	#"Regra Cliente"
	STR0121																	, ; //X3_DESCENG	#"Regra Cliente"
	'@!'																	, ; //X3_PICTURE
	'ExistCPO("MG7",M->MG8_REGRA)'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'MG7'																	, ; //X3_F3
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
	'1'																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

//
// Campos Tabela MG9
//
aAdd( aSX3, { ;
	'MG9'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MG9_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWGETTAMFILIAL															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0071																	, ; //X3_TITULO		#"Filial"
	STR0071																	, ; //X3_TITSPA		#"Filial"
	STR0071																	, ; //X3_TITENG		#"Filial"
	STR0072																	, ; //X3_DESCRIC	#"Filial do Sistema"
	STR0072																	, ; //X3_DESCSPA	#"Filial do Sistema"
	STR0072																	, ; //X3_DESCENG	#"Filial do Sistema"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG9'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MG9_CODIGO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0073																	, ; //X3_TITULO		#"Codigo"
	STR0073																	, ; //X3_TITSPA		#"Codigo"
	STR0073																	, ; //X3_TITENG		#"Codigo"
	STR0073																	, ; //X3_DESCRIC	#"Codigo"
	STR0073																	, ; //X3_DESCSPA	#"Codigo"
	STR0073																	, ; //X3_DESCENG	#"Codigo"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG9'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MG9_FILORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0122																	, ; //X3_TITULO		#"Fil. Origem"
	STR0122																	, ; //X3_TITSPA		#"Fil. Origem"
	STR0122																	, ; //X3_TITENG		#"Fil. Origem"
	STR0123																	, ; //X3_DESCRIC	#"Filial de Origem"
	STR0123																	, ; //X3_DESCSPA	#"Filial de Origem"
	STR0123																	, ; //X3_DESCENG	#"Filial de Origem"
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG9'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MG9_NUM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0124																	, ; //X3_TITULO		#"Num. Orcamen"
	STR0124																	, ; //X3_TITSPA		#"Num. Orcamen"
	STR0124																	, ; //X3_TITENG		#"Num. Orcamen"
	STR0125																	, ; //X3_DESCRIC	#"Numero de Orcamento"
	STR0125																	, ; //X3_DESCSPA	#"Numero de Orcamento"
	STR0125																	, ; //X3_DESCENG	#"Numero de Orcamento"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG9'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MG9_ITEM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0078																	, ; //X3_TITULO 	#"Item"
	STR0078																	, ; //X3_TITSPA		#"Item"
	STR0078																	, ; //X3_TITENG		#"Item"
	STR0078																	, ; //X3_DESCRIC	#"Item"
	STR0078																	, ; //X3_DESCSPA	#"Item"
	STR0078																	, ; //X3_DESCENG	#"Item"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MG9'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MG9_PRODUT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0126																	, ; //X3_TITULO		#"Cod. Produto"
	STR0126																	, ; //X3_TITSPA		#"Cod. Produto"
	STR0126																	, ; //X3_TITENG		#"Cod. Produto"
	STR0127																	, ; //X3_DESCRIC	#"Codigo do Produto"
	STR0127																	, ; //X3_DESCSPA	#"Codigo do Produto"
	STR0127																	, ; //X3_DESCENG	#"Codigo do Produto"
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
	'030'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

//
// Campos Tabela MBF
//
aAdd( aSX3, { ;
	'MBF'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MBF_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWGETTAMFILIAL															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0071																	, ; //X3_TITULO		#"Filial"
	STR0071																	, ; //X3_TITSPA		#"Filial"
	STR0071																	, ; //X3_TITENG		#"Filial"
	STR0072																	, ; //X3_DESCRIC	#"Filial do Sistema"
	STR0072																	, ; //X3_DESCSPA	#"Filial do Sistema"
	STR0072																	, ; //X3_DESCENG	#"Filial do Sistema"
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MBF'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MBF_PRDGAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0544																, ; //X3_TITULO	//"Prod. Servic"
	STR0544																, ; //X3_TITSPA	//"Prod. Servic"
	STR0544																, ; //X3_TITENG	//"Prod. Servic"
	STR0272																, ; //X3_DESCRIC //"Produto Garantia/Servico"
	STR0272																, ; //X3_DESCSPA //"Produto Garantia/Servico"
	STR0272																, ; //X3_DESCENG //"Produto Garantia/Servico"
	'@!'																	, ; //X3_PICTURE
	'Lj980VlPro(1)'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SB1GEL'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'Lj980Ed()'																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'030'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MBF'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MBF_DESGAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0545																, ; //X3_TITULO	//"Desc Servic."
	STR0545																, ; //X3_TITSPA	//"Desc Servic."
	STR0545																, ; //X3_TITENG	//"Desc Servic."
	STR0546																, ; //X3_DESCRIC	//"Descricao Prod Gar/Serv"
	STR0546																, ; //X3_DESCSPA	//"Descricao Prod Gar/Serv"
	STR0546																, ; //X3_DESCENG	//"Descricao Prod Gar/Serv"
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(32)						, ; //X3_USADO
	'IF(!EMPTY(M->MBF_PRDGAR), Posicione("SB1",  1,  xFilial("SB1") + M->MBF_PRDGAR, "B1_DESC"),"")', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(151) + Chr(128)														, ; //X3_RESERV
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
	'Posicione("SB1",  1,  xFilial("SB1") + MBF->MBF_PRDGAR, "B1_DESC")'	, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MBF'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MBF_PRODPR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0126																	, ; //X3_TITULO		#"Cod. Produto"
	STR0126																	, ; //X3_TITSPA		#"Cod. Produto"
	STR0126																	, ; //X3_TITENG		#"Cod. Produto"
	STR0127																	, ; //X3_DESCRIC	#"Codigo do Produto"
	STR0127																	, ; //X3_DESCSPA	#"Codigo do Produto"
	STR0127																	, ; //X3_DESCENG	#"Codigo do Produto"
	'@!'																	, ; //X3_PICTURE
	'Lj980VlPro(2)'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SB1NGL'																, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'R'																		, ; //X3_VISUAL
	'A'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'Lj980Ed()'																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	'030'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MBF'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MBF_DESPRD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0100																	, ; //X3_TITULO		#"Desc.Prod"
	STR0100																	, ; //X3_TITSPA		#"Desc.Prod"
	STR0100																	, ; //X3_TITENG		#"Desc.Prod"
	STR0101																	, ; //X3_DESCRIC	#"Descricao do Produto"
	STR0101																	, ; //X3_DESCSPA	#"Descricao do Produto"
	STR0101																	, ; //X3_DESCENG	#"Descricao do Produto"
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'IF(!EMPTY(M->MBF_PRODPR), Posicione("SB1",  1,  xFilial("SB1") + M->MBF_PRODPR, "B1_DESC"),"")', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'Posicione("SB1",  1,  xFilial("SB1") + MBF->MBF_PRODPR, "B1_DESC")'	, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MBF'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MBF_GRUPO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0128																	, ; //X3_TITULO		#"Grupo Prod"
	STR0128																	, ; //X3_TITSPA		#"Grupo Prod"
	STR0128																	, ; //X3_TITENG		#"Grupo Prod"
	STR0129																	, ; //X3_DESCRIC	#"Grupo do Produto"
	STR0129																	, ; //X3_DESCSPA	#"Grupo do Produto"
	STR0129																	, ; //X3_DESCENG	#"Grupo do Produto"
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("SBM",M->MBF_GRUPO) .AND. ExistChav("MBF",M->MBF_PRDGAR+M->MBF_PRODPR + M->MBF_GRUPO)', ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SBM'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	'S'																		, ; //X3_TRIGGER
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
	'Lj980Ed()'																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MBF'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MBF_DESGR'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0130																	, ; //X3_TITULO		#"Desc Grupo"
	STR0130																	, ; //X3_TITSPA		#"Desc Grupo"
	STR0130																	, ; //X3_TITENG		#"Desc Grupo"
	STR0131																	, ; //X3_DESCRIC	#"Descricao do Grupo"
	STR0131																	, ; //X3_DESCSPA	#"Descricao do Grupo"
	STR0131																	, ; //X3_DESCENG	#"Descricao do Grupo"
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'IF(!EMPTY(M->MBF_GRUPO),Posicione("SBM",  1,  xFilial("SBM") + M->MBF_GRUPO, "BM_DESC"),"")', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'Posicione("SBM",  1,  xFilial("SBM") + MBF->MBF_GRUPO, "BM_DESC")'		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MBF'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'MBF_CODIGO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0073																	, ; //X3_TITULO		#"Codigo"
	STR0073																	, ; //X3_TITSPA		#"Codigo"
	STR0073																	, ; //X3_TITENG		#"Codigo"
	STR0132																	, ; //X3_DESCRIC	#"Codigo da Faixa"
	STR0132																	, ; //X3_DESCSPA	#"Codigo da Faixa"
	STR0132																	, ; //X3_DESCENG	#"Codigo da Faixa"
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'GETSX8NUM("MBF","MBF_CODIGO")'											, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MBF'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'MBF_DTINI'																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0133																	, ; //X3_TITULO		#"Dt Ini Vigen"
	STR0133																	, ; //X3_TITSPA		#"Dt Ini Vigen"
	STR0133																	, ; //X3_TITENG		#"Dt Ini Vigen"
	STR0134																	, ; //X3_DESCRIC	#"Dt Inicial da vigencia"
	STR0134																	, ; //X3_DESCSPA	#"Dt Inicial da vigencia"
	STR0134																	, ; //X3_DESCENG	#"Dt Inicial da vigencia"
	''																		, ; //X3_PICTURE
	'M->MBF_DTINI >= dDataBase'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'DDATABASE'																, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MBF'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'MBF_DTFIM'																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0135																	, ; //X3_TITULO		#"Dt Fim Vigen"
	STR0135																	, ; //X3_TITSPA		#"Dt Fim Vigen"
	STR0135																	, ; //X3_TITENG		#"Dt Fim Vigen"
	STR0136																	, ; //X3_DESCRIC	#"Data fim da vigencia"
	STR0136																	, ; //X3_DESCSPA	#"Data fim da vigencia"
	STR0136																	, ; //X3_DESCENG	#"Data fim da vigencia"
	''																		, ; //X3_PICTURE
	'M->MBF_DTFIM >= M->MBF_DTINI'											, ; //X3_VALID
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MBF'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'MBF_TPPREC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0114																	, ; //X3_TITULO		#"Tipo Precifi"
	STR0114																	, ; //X3_TITSPA		#"Tipo Precifi"
	STR0114																	, ; //X3_TITENG		#"Tipo Precifi"
	STR0115																	, ; //X3_DESCRIC	#"Tipo Precificacao"				
	STR0115																	, ; //X3_DESCSPA	#"Tipo Precificacao"
	STR0115																	, ; //X3_DESCENG	#"Tipo Precificacao"
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'IF(INCLUI,"", IF(POSICIONE("MG8", 2, XFILIAL("MG8") + MBF_PRDGAR, "MG8_TPPREC") == "1", "FAIXA DE PRECO", "PRECO FIXO"))', ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		} ) //X3_PYME
	
//
// Campos Tabela MBL
//
aAdd( aSX3, { ;
	'MBL'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MBL_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWGETTAMFILIAL															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0071																	, ; //X3_TITULO		#"Filial"
	STR0071																	, ; //X3_TITSPA		#"Filial"
	STR0071																	, ; //X3_TITENG		#"Filial"
	STR0072																	, ; //X3_DESCRIC	#"Filial do Sistema"
	STR0072																	, ; //X3_DESCSPA	#"Filial do Sistema"
	STR0072																	, ; //X3_DESCENG	#"Filial do Sistema"
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MBL'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MBL_NUM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0137																	, ; //X3_TITULO		#"No Orcamento"
	STR0137																	, ; //X3_TITSPA		#"No Orcamento"
	STR0137																	, ; //X3_TITENG		#"No Orcamento"
	STR0138																	, ; //X3_DESCRIC	#"Numero do Orcamento"
	STR0138																	, ; //X3_DESCSPA	#"Numero do Orcamento"
	STR0138																	, ; //X3_DESCENG	#"Numero do Orcamento"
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
	'N'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MBL'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MBL_ITEM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0078																	, ; //X3_TITULO 	#"Item"
	STR0078																	, ; //X3_TITSPA		#"Item"
	STR0078																	, ; //X3_TITENG		#"Item"
	STR0139																	, ; //X3_DESCRIC	#"Item da Faixa"
	STR0139																	, ; //X3_DESCSPA	#"Item da Faixa"
	STR0139																	, ; //X3_DESCENG	#"Item da Faixa"
	'99999'																	, ; //X3_PICTURE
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MBL'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MBL_PRODUT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0126																	, ; //X3_TITULO		#"Cod. Produto"
	STR0126																	, ; //X3_TITSPA		#"Cod. Produto"
	STR0126																	, ; //X3_TITENG		#"Cod. Produto"
	STR0127																	, ; //X3_DESCRIC	#"Codigo do Produto"
	STR0127																	, ; //X3_DESCSPA	#"Codigo do Produto"
	STR0127																	, ; //X3_DESCENG	#"Codigo do Produto"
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
	'030'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	'N'																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MBL'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MBL_CODIGO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0073																	, ; //X3_TITULO		#"Codigo"
	STR0073																	, ; //X3_TITSPA		#"Codigo"
	STR0073																	, ; //X3_TITENG		#"Codigo"
	STR0132																	, ; //X3_DESCRIC	#"Codigo da Faixa"
	STR0132																	, ; //X3_DESCSPA	#"Codigo da Faixa"
	STR0132																	, ; //X3_DESCENG	#"Codigo da Faixa"
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	"IF(EMPTY(M->MBL_CODIGO), M->MBF_CODIGO, '')"							, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MBL'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MBL_VLINI'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0140																	, ; //X3_TITULO		#"Faixa de"
	STR0140																	, ; //X3_TITSPA		#"Faixa de"
	STR0140																	, ; //X3_TITENG		#"Faixa de"
	STR0140																	, ; //X3_DESCRIC	#"Faixa de"
	STR0140																	, ; //X3_DESCSPA	#"Faixa de"
	STR0140																	, ; //X3_DESCENG	#"Faixa de"
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
	'Positivo() .AND. LJ980IT()'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'LJ980IVLIN()'															, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MBL'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MBL_VLFIM'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0141																	, ; //X3_TITULO		#"Faixa Ate"
	STR0141																	, ; //X3_TITSPA		#"Faixa Ate"
	STR0141																	, ; //X3_TITENG		#"Faixa Ate"
	STR0141																	, ; //X3_DESCRIC	#"Faixa Ate"
	STR0141																	, ; //X3_DESCSPA	#"Faixa Ate"
	STR0141																	, ; //X3_DESCENG	#"Faixa Ate"
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
	'Positivo() .AND. LJ980IT()'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(132) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MBL'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'MBL_VALOR'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0142																	, ; //X3_TITULO		#"Valor Servic"
	STR0142																	, ; //X3_TITSPA		#"Valor Servic"
	STR0142																	, ; //X3_TITENG		#"Valor Servic"
	STR0143																	, ; //X3_DESCRIC	#"Valor Garantia/Serv. Fin."
	STR0143																	, ; //X3_DESCSPA	#"Valor Garantia/Serv. Fin."
	STR0143																	, ; //X3_DESCENG	#"Valor Garantia/Serv. Fin."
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MBL'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'MBL_CUSTO'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0144																	, ; //X3_TITULO		#"Custo Servic"
	STR0144																	, ; //X3_TITSPA		#"Custo Servic"
	STR0144																	, ; //X3_TITENG		#"Custo Servic"
	STR0145																	, ; //X3_DESCRIC	#"Custo Garantia/Serv.Fin."
	STR0145																	, ; //X3_DESCSPA	#"Custo Garantia/Serv.Fin."
	STR0145																	, ; //X3_DESCENG	#"Custo Garantia/Serv.Fin."
	'@E 999,999,999.99'														, ; //X3_PICTURE
	'Positivo()'															, ; //X3_VALID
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

//
// Campos Tabela MFE
//
aAdd( aSX3, { ;
	'MFE'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MFE_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWGETTAMFILIAL															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0071																	, ; //X3_TITULO		#"Filial"
	STR0071																	, ; //X3_TITSPA		#"Filial"
	STR0071																	, ; //X3_TITENG		#"Filial"
	STR0072																	, ; //X3_DESCRIC	#"Filial do Sistema"
	STR0072																	, ; //X3_DESCSPA	#"Filial do Sistema"
	STR0072																	, ; //X3_DESCENG	#"Filial do Sistema"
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFE'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MFE_CODIGO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0073																	, ; //X3_TITULO		#"Codigo"
	STR0073																	, ; //X3_TITSPA		#"Codigo"
	STR0073																	, ; //X3_TITENG		#"Codigo"
	STR0146																	, ; //X3_DESCRIC	#"Codigo Linha"
	STR0146																	, ; //X3_DESCSPA	#"Codigo Linha"
	STR0146																	, ; //X3_DESCENG	#"Codigo Linha"
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'GetSXENum("MFE","MFE_CODIGO")'											, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'INCLUI'																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFE'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MFE_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0075																	, ; //X3_TITULO		#"Descricao"
	STR0075																	, ; //X3_TITSPA		#"Descricao"
	STR0075																	, ; //X3_TITENG		#"Descricao"
	STR0147																	, ; //X3_DESCRIC	#"Descricao da linha"
	STR0147																	, ; //X3_DESCSPA	#"Descricao da linha"
	STR0147																	, ; //X3_DESCENG	#"Descricao da linha"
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
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'INCLUI'																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFE'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MFE_TIPO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0148																	, ; //X3_TITULO		#"Tipo Linha"
	STR0148																	, ; //X3_TITSPA		#"Tipo Linha"
	STR0148																	, ; //X3_TITENG		#"Tipo Linha"
	STR0148																	, ; //X3_DESCRIC	#"Tipo Linha"
	STR0148																	, ; //X3_DESCSPA	#"Tipo Linha"
	STR0148																	, ; //X3_DESCENG	#"Tipo Linha"
	'@!'																	, ; //X3_PICTURE
	'Pertence("123")'														, ; //X3_VALID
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
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0521																, ; //X3_CBOX		//"1=Cabecalho;2=Registro;3=Rodape"
	STR0521																, ; //X3_CBOXSPA	//"1=Cabecalho;2=Registro;3=Rodape"
	STR0521																, ; //X3_CBOXENG	//"1=Cabecalho;2=Registro;3=Rodape"
	''																		, ; //X3_PICTVAR
	'INCLUI'																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFE'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MFE_CARACT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0149																	, ; //X3_TITULO		#"Caracter Sep"
	STR0149																	, ; //X3_TITSPA		#"Caracter Sep"
	STR0149																	, ; //X3_TITENG		#"Caracter Sep"
	STR0150																	, ; //X3_DESCRIC	#"Caracter Separador"
	STR0150																	, ; //X3_DESCSPA	#"Caracter Separador"
	STR0150																	, ; //X3_DESCENG	#"Caracter Separador"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFE'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MFE_ITEM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0151																	, ; //X3_TITULO		#"Item Linha"
	STR0151																	, ; //X3_TITSPA		#"Item Linha"
	STR0151																	, ; //X3_TITENG		#"Item Linha"
	STR0152																	, ; //X3_DESCRIC	#"Item da Linha"
	STR0152																	, ; //X3_DESCSPA	#"Item da Linha"
	STR0152																	, ; //X3_DESCENG	#"Item da Linha"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFE'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MFE_COLINI'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0152																	, ; //X3_TITULO //"Col. Inicial"
	STR0152																	, ; //X3_TITSPA //"Col. Inicial"
	STR0152																	, ; //X3_TITENG //"Col. Inicial"
	STR0153																	, ; //X3_DESCRIC //"Coluna Inicial"
	STR0153																	, ; //X3_DESCSPA //"Coluna Inicial"
	STR0153																	, ; //X3_DESCENG //"Coluna Inicial"
	'@R 999999999'															, ; //X3_PICTURE
	'Positivo()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'Lj870IVlIn()'															, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFE'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'MFE_COLFIN'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0154																	, ; //X3_TITULO //"Col. Final"
	STR0154																	, ; //X3_TITSPA //"Col. Final"
	STR0154																	, ; //X3_TITENG //"Col. Final"
	STR0155																	, ; //X3_DESCRIC //"Coluna Final"
	STR0155																	, ; //X3_DESCSPA //"Coluna Final"
	STR0155																	, ; //X3_DESCENG //"Coluna Final"
	'@E 999999999'															, ; //X3_PICTURE
	'Positivo() .AND. FWFLDGET("MFE_COLINI")  <  FWFLDGET("MFE_COLFIN")'	, ; //X3_VALID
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFE'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'MFE_ALIAS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0156																	, ; //X3_TITULO //"Alias"
	STR0156																	, ; //X3_TITSPA //"Alias"
	STR0156																	, ; //X3_TITENG //"Alias"
	STR0157																	, ; //X3_DESCRIC //"Alias da Tabela"
	STR0157																	, ; //X3_DESCSPA //"Alias da Tabela"
	STR0157																	, ; //X3_DESCENG //"Alias da Tabela"
	'@!'																	, ; //X3_PICTURE
	'MFEVldCpo("MFE_ALIAS")'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SX2PAD'																, ; //X3_F3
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFE'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'MFE_CAMPO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0158																	, ; //X3_TITULO //"Campo"
	STR0158																	, ; //X3_TITSPA //"Campo"
	STR0158																	, ; //X3_TITENG //"Campo"
	STR0159																	, ; //X3_DESCRIC //"Campo da Tabela"
	STR0159																	, ; //X3_DESCSPA //"Campo da Tabela"
	STR0159																	, ; //X3_DESCENG //"Campo da Tabela"
	''																		, ; //X3_PICTURE
	'MFEVldCpo("MFE_CAMPO")'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SX3MFE'																, ; //X3_F3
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFE'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'MFE_DCRCPO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0160																	, ; //X3_TITULO //"Desc Campo"
	STR0160																	, ; //X3_TITSPA //"Desc Campo"
	STR0160																	, ; //X3_TITENG //"Desc Campo"
	STR0161																	, ; //X3_DESCRIC //"Descricao do Campo"
	STR0161																	, ; //X3_DESCSPA //"Descricao do Campo"
	STR0161																	, ; //X3_DESCENG //"Descricao do Campo"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFE'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'MFE_CHAVE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0162																	, ; //X3_TITULO //"Campo Chave"
	STR0162																	, ; //X3_TITSPA //"Campo Chave"
	STR0162																	, ; //X3_TITENG //"Campo Chave"
	STR0162																	, ; //X3_DESCRIC //"Campo Chave"
	STR0162																	, ; //X3_DESCSPA //"Campo Chave"
	STR0162																	, ; //X3_DESCENG //"Campo Chave"
	'@!'																	, ; //X3_PICTURE
	'MFEVldCpo("MFE_CHAVE")'												, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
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
	STR0165																	, ; //X3_CBOX //"1=Sim;2=Nao"
	STR0165																	, ; //X3_CBOXSPA //"1=Sim;2=Nao"
	STR0165																	, ; //X3_CBOXENG //"1=Sim;2=Nao"
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFE'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'MFE_IDERRO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0163																	, ; //X3_TITULO //"Chave Retorn" //updlo116
	STR0163																	, ; //X3_TITSPA //"Chave Retorn"
	STR0163																	, ; //X3_TITENG //"Chave Retorn"
	STR0164																	, ; //X3_DESCRIC //"Chave Retorno"
	STR0164																	, ; //X3_DESCSPA //"Chave Retorno"
	STR0164																	, ; //X3_DESCENG //"Chave Retorno"
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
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
	STR0165																	, ; //X3_CBOX //"1=Sim;2=Nao"
	STR0165																	, ; //X3_CBOXSPA //"1=Sim;2=Nao"
	STR0165																	, ; //X3_CBOXENG //"1=Sim;2=Nao"
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFE'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'MFE_FORMUL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0087																	, ; //X3_TITULO		#"Formula"
	STR0087																	, ; //X3_TITSPA		#"Formula"
	STR0087																	, ; //X3_TITENG		#"Formula"
	STR0087																	, ; //X3_DESCRIC	#"Formula"
	STR0087																	, ; //X3_DESCSPA	#"Formula"
	STR0087																	, ; //X3_DESCENG	#"Formula"
	''																		, ; //X3_PICTURE
	'MFEVldCpo("MFE_FORMUL")'											, ; //X3_VALID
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFE'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'MFE_RETSEP'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0166																	, ; //X3_TITULO //"C.Sep Retorn"
	STR0166																	, ; //X3_TITSPA //"C.Sep Retorn"
	STR0166																	, ; //X3_TITENG //"C.Sep Retorn"
	STR0167																	, ; //X3_DESCRIC //"C.Sep Retorno"
	STR0167																	, ; //X3_DESCSPA //"C.Sep Retorno"
	STR0167																	, ; //X3_DESCENG //"C.Sep Retorno"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

//
// Campos Tabela MFF
//
aAdd( aSX3, { ;
	'MFF'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MFF_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWGETTAMFILIAL															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0071																	, ; //X3_TITULO		#"Filial"
	STR0071																	, ; //X3_TITSPA		#"Filial"
	STR0071																	, ; //X3_TITENG		#"Filial"
	STR0072																	, ; //X3_DESCRIC	#"Filial do Sistema"
	STR0072																	, ; //X3_DESCSPA	#"Filial do Sistema"
	STR0072																	, ; //X3_DESCENG	#"Filial do Sistema"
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFF'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MFF_CODIGO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0073																	, ; //X3_TITULO		#"Codigo"
	STR0073																	, ; //X3_TITSPA		#"Codigo"
	STR0073																	, ; //X3_TITENG		#"Codigo"
	STR0168																	, ; //X3_DESCRIC //"Codigo do Bloco"
	STR0168																	, ; //X3_DESCSPA //"Codigo do Bloco"
	STR0168																	, ; //X3_DESCENG //"Codigo do Bloco"
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'GetSXENum("MFF","MFF_CODIGO")'											, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFF'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MFF_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0075																	, ; //X3_TITULO		#"Descricao"
	STR0075																	, ; //X3_TITSPA		#"Descricao"
	STR0075																	, ; //X3_TITENG		#"Descricao"
	STR0169																	, ; //X3_DESCRIC //"Descricao do bloco"
	STR0169																	, ; //X3_DESCSPA //"Descricao do bloco"
	STR0169																	, ; //X3_DESCENG //"Descricao do bloco"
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
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'INCLUI'																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFF'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MFF_CABECA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0170																	, ; //X3_TITULO //"Cod. Cabeca"
	STR0170																	, ; //X3_TITSPA //"Cod. Cabeca"
	STR0170																	, ; //X3_TITENG //"Cod. Cabeca"
	STR0171																	, ; //X3_DESCRIC //"Codigo do Cabecalho"
	STR0171																	, ; //X3_DESCSPA //"Codigo do Cabecalho"
	STR0171																	, ; //X3_DESCENG //"Codigo do Cabecalho"
	''																		, ; //X3_PICTURE
	'ExistCPO("MFE",M->MFF_CABECA)'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'MFE01'																	, ; //X3_F3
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFF'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MFF_REGIST'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0172																	, ; //X3_TITULO //"Cod. Regist"
	STR0172																	, ; //X3_TITSPA //"Cod. Regist"
	STR0172																	, ; //X3_TITENG //"Cod. Regist"
	STR0173																	, ; //X3_DESCRIC //"Codigo do Registro"
	STR0173																	, ; //X3_DESCSPA //"Codigo do Registro"
	STR0173																	, ; //X3_DESCENG //"Codigo do Registro"
	''																		, ; //X3_PICTURE
	'ExistCPO("MFE",M->MFF_REGIST)'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'MFE02'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFF'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MFF_RODAPE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0174																	, ; //X3_TITULO //"Cod.Rodape"
	STR0174																	, ; //X3_TITSPA //"Cod.Rodape"
	STR0174																	, ; //X3_TITENG //"Cod.Rodape"
	STR0175																	, ; //X3_DESCRIC //"Codigo do Rodape"
	STR0175																	, ; //X3_DESCSPA //"Codigo do Rodape"
	STR0175																	, ; //X3_DESCENG //"Codigo do Rodape"
	''																		, ; //X3_PICTURE
	'ExistCPO("MFE",M->MFF_RODAPE)'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'MFE03'																	, ; //X3_F3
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

//
// Campos Tabela MFG
//
aAdd( aSX3, { ;
	'MFG'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MFG_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWGETTAMFILIAL															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0071																	, ; //X3_TITULO		#"Filial"
	STR0071																	, ; //X3_TITSPA		#"Filial"
	STR0071																	, ; //X3_TITENG		#"Filial"
	STR0072																	, ; //X3_DESCRIC	#"Filial do Sistema"
	STR0072																	, ; //X3_DESCSPA	#"Filial do Sistema"
	STR0072																	, ; //X3_DESCENG	#"Filial do Sistema"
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFG'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MFG_CODIGO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0073																	, ; //X3_TITULO		#"Codigo"
	STR0073																	, ; //X3_TITSPA		#"Codigo"
	STR0073																	, ; //X3_TITENG		#"Codigo"
	STR0080																	, ; //X3_DESCRIC	#"Codigo do layout"
	STR0080																	, ; //X3_DESCSPA	#"Codigo do layout"
	STR0080																	, ; //X3_DESCENG	#"Codigo do layout"
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'GetSXENum("MFG","MFG_CODIGO")'											, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFG'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MFG_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0075																	, ; //X3_TITULO		#"Descricao"
	STR0075																	, ; //X3_TITSPA		#"Descricao"
	STR0075																	, ; //X3_TITENG		#"Descricao"
	STR0082																	, ; //X3_DESCRIC	#"Descricao do layout"
	STR0082																	, ; //X3_DESCSPA	#"Descricao do layout"
	STR0082																	, ; //X3_DESCENG	#"Descricao do layout"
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
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'INCLUI'																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFG'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MFG_CODBLO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0176																	, ; //X3_TITULO //"Cod. Bloco"
	STR0176																	, ; //X3_TITSPA //"Cod. Bloco"
	STR0176																	, ; //X3_TITENG //"Cod. Bloco"
	STR0168																	, ; //X3_DESCRIC //"Codigo do Bloco"
	STR0168																	, ; //X3_DESCSPA //"Codigo do Bloco"
	STR0168																	, ; //X3_DESCENG //"Codigo do Bloco"
	''																		, ; //X3_PICTURE
	'ExistCPO("MFF",M->MFG_CODBLO)'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'MFF01'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFG'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MFG_TIPLAY'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0220																	, ; //X3_TITULO //"Tipo"
	STR0220																	, ; //X3_TITSPA //"Tipo"
	STR0220																	, ; //X3_TITENG //"Tipo"
	STR0220																	, ; //X3_DESCRIC //"Tipo"
	STR0220																	, ; //X3_DESCSPA //"Tipo"
	STR0220																	, ; //X3_DESCENG //"Tipo"
	''																		, ; //X3_PICTURE
	'Pertence("12")'					  									, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	"'1'"																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(199) + Chr(128)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0522																, ; //X3_CBOX		//"1=Exporta;2=Importa"
	STR0522																, ; //X3_CBOXSPA	//"1=Exporta;2=Importa"
	STR0522																, ; //X3_CBOXENG	//"1=Exporta;2=Importa"
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

//
// Campos Tabela MFH
//
aAdd( aSX3, { ;
	'MFH'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MFH_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWGETTAMFILIAL															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0071																	, ; //X3_TITULO		#"Filial"
	STR0071																	, ; //X3_TITSPA		#"Filial"
	STR0071																	, ; //X3_TITENG		#"Filial"
	STR0072																	, ; //X3_DESCRIC	#"Filial do Sistema"
	STR0072																	, ; //X3_DESCSPA	#"Filial do Sistema"
	STR0072																	, ; //X3_DESCENG	#"Filial do Sistema"
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(65)														, ; //X3_RESERV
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFH'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MFH_LOTE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0177																	, ; //X3_TITULO //"Numero Lote"
	STR0177																	, ; //X3_TITSPA //"Numero Lote"
	STR0177																	, ; //X3_TITENG //"Numero Lote"
	STR0177																	, ; //X3_DESCRIC //"Numero Lote"
	STR0177																	, ; //X3_DESCSPA //"Numero Lote"
	STR0177																	, ; //X3_DESCENG //"Numero Lote"
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'GetSXENum("MFH","MFH_LOTE")'											, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'INCLUI'																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFH'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MFH_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0075																	, ; //X3_TITULO		#"Descricao"
	STR0075																	, ; //X3_TITSPA		#"Descricao"
	STR0075																	, ; //X3_TITENG		#"Descricao"
	STR0178																	, ; //X3_DESCRIC //"Descricao do Lote"
	STR0178																	, ; //X3_DESCSPA //"Descricao do Lote"
	STR0178																	, ; //X3_DESCENG //"Descricao do Lote"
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
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	'INCLUI'																, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFH'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MFH_DTINI'																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0179																	, ; //X3_TITULO //"Dt Vend De"
	STR0179																	, ; //X3_TITSPA //"Dt Vend De"
	STR0179																	, ; //X3_TITENG //"Dt Vend De"
	STR0180																	, ; //X3_DESCRIC //"Data de venda De"
	STR0180																	, ; //X3_DESCSPA //"Data de venda De"
	STR0180																	, ; //X3_DESCENG //"Data de venda De"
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
	'S'																		, ; //X3_PROPRI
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFH'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MFH_DTFIM'																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0181																	, ; //X3_TITULO //"Dt Vend Ate"
	STR0181																	, ; //X3_TITSPA //"Dt Vend Ate"
	STR0181																	, ; //X3_TITENG //"Dt Vend Ate"
	STR0182																	, ; //X3_DESCRIC //"Data de venda Ate"
	STR0182																	, ; //X3_DESCSPA //"Data de venda Ate"
	STR0182																	, ; //X3_DESCENG //"Data de venda Ate"
	''																		, ; //X3_PICTURE
	'M->MFH_DTFIM >= M->MFH_DTINI'										, ; //X3_VALID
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

//
// Campos Tabela MFI
//
aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MFI_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWGETTAMFILIAL															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0071																	, ; //X3_TITULO		#"Filial"
	STR0071																	, ; //X3_TITSPA		#"Filial"
	STR0071																	, ; //X3_TITENG		#"Filial"
	STR0072																	, ; //X3_DESCRIC	#"Filial do Sistema"
	STR0072																	, ; //X3_DESCSPA	#"Filial do Sistema"
	STR0072																	, ; //X3_DESCENG	#"Filial do Sistema"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MFI_CODIGO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0073																	, ; //X3_TITULO		#"Codigo"
	STR0073																	, ; //X3_TITSPA		#"Codigo"
	STR0073																	, ; //X3_TITENG		#"Codigo"
	STR0173																	, ; //X3_DESCRIC //"Codigo do Registro"
	STR0173																	, ; //X3_DESCSPA //"Codigo do Registro"
	STR0173																	, ; //X3_DESCENG //"Codigo do Registro"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MFI_FILORI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0183																	, ; //X3_TITULO //"Filial Ori."
	STR0183																	, ; //X3_TITSPA //"Filial Ori."
	STR0183																	, ; //X3_TITENG //"Filial Ori."
	STR0184																	, ; //X3_DESCRIC //"Filial Origem"
	STR0184																	, ; //X3_DESCSPA //"Filial Origem"
	STR0184																	, ; //X3_DESCENG //"Filial Origem"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MFI_NUM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0137																	, ; //X3_TITULO		#"No Orcamento"
	STR0137																	, ; //X3_TITSPA		#"No Orcamento"
	STR0137																	, ; //X3_TITENG		#"No Orcamento"
	STR0138																	, ; //X3_DESCRIC	#"Numero do Orcamento"
	STR0138																	, ; //X3_DESCSPA	#"Numero do Orcamento"
	STR0138																	, ; //X3_DESCENG	#"Numero do Orcamento"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MFI_ITEM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0185																	, ; //X3_TITULO //"Numero Item"
	STR0185																	, ; //X3_TITSPA //"Numero Item"
	STR0185																	, ; //X3_TITENG //"Numero Item"
	STR0185																	, ; //X3_DESCRIC //"Numero Item"
	STR0185																	, ; //X3_DESCSPA //"Numero Item"
	STR0185																	, ; //X3_DESCENG //"Numero Item"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MFI_PRODUT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0126																	, ; //X3_TITULO		#"Cod. Produto"
	STR0126																	, ; //X3_TITSPA		#"Cod. Produto"
	STR0126																	, ; //X3_TITENG		#"Cod. Produto"
	STR0127																	, ; //X3_DESCRIC	#"Codigo do Produto"
	STR0127																	, ; //X3_DESCSPA	#"Codigo do Produto"
	STR0127																	, ; //X3_DESCENG	#"Codigo do Produto"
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
	'030'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MFI_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0075																	, ; //X3_TITULO		#"Descricao"
	STR0075																	, ; //X3_TITSPA		#"Descricao"
	STR0075																	, ; //X3_TITENG		#"Descricao"
	STR0101																	, ; //X3_DESCRIC	#"Descricao do Produto"
	STR0101																	, ; //X3_DESCSPA	#"Descricao do Produto"
	STR0101																	, ; //X3_DESCENG	#"Descricao do Produto"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'MFI_QUANT'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0186																	, ; //X3_TITULO //"Quantidade"
	STR0186																	, ; //X3_TITSPA //"Quantidade"
	STR0186																	, ; //X3_TITENG //"Quantidade"
	STR0186																	, ; //X3_DESCRIC //"Quantidade"
	STR0186																	, ; //X3_DESCSPA //"Quantidade"
	STR0186																	, ; //X3_DESCENG //"Quantidade"
	'@E 99,999.99'															, ; //X3_PICTURE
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'MFI_VRUNIT'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0187																	, ; //X3_TITULO //"Preco Unit."
	STR0187																	, ; //X3_TITSPA //"Preco Unit."
	STR0187																	, ; //X3_TITENG //"Preco Unit."
	STR0188																	, ; //X3_DESCRIC //"Preco Unitario"
	STR0188																	, ; //X3_DESCSPA //"Preco Unitario"
	STR0188																	, ; //X3_DESCENG //"Preco Unitario"
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'MFI_VLRITE'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0189																	, ; //X3_TITULO //"Vlr.Item"
	STR0189																	, ; //X3_TITSPA //"Vlr.Item"
	STR0189																	, ; //X3_TITENG //"Vlr.Item"
	STR0190																	, ; //X3_DESCRIC //"Valor do Item"
	STR0190																	, ; //X3_DESCSPA //"Valor do Item"
	STR0190																	, ; //X3_DESCENG //"Valor do Item"
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'MFI_VALALT'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0191																	, ; //X3_TITULO //"Valor Alter"
	STR0191																	, ; //X3_TITSPA //"Valor Alter"
	STR0191																	, ; //X3_TITENG //"Valor Alter"
	STR0192																	, ; //X3_DESCRIC //"Valor Alterado"
	STR0192																	, ; //X3_DESCSPA //"Valor Alterado"
	STR0192																	, ; //X3_DESCENG //"Valor Alterado"
	'@E 99,999,999,999.99'													, ; //X3_PICTURE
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'MFI_GARANT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0193																	, ; //X3_TITULO //"Garantia"
	STR0193																	, ; //X3_TITSPA //"Garantia"
	STR0193																	, ; //X3_TITENG //"Garantia"
	STR0194																	, ; //X3_DESCRIC //"Garantia Estendida"
	STR0194																	, ; //X3_DESCSPA //"Garantia Estendida"
	STR0194																	, ; //X3_DESCENG //"Garantia Estendida"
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
	'030'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'MFI_CLIENT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0195																	, ; //X3_TITULO //"Cliente"
	STR0195																	, ; //X3_TITSPA //"Cliente"
	STR0195																	, ; //X3_TITENG //"Cliente"
	STR0196																	, ; //X3_DESCRIC //"Codigo do Cliente"
	STR0196																	, ; //X3_DESCSPA //"Codigo do Cliente"
	STR0196																	, ; //X3_DESCENG //"Codigo do Cliente"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'MFI_LOJA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0197																	, ; //X3_TITULO //"Loja Cliente"
	STR0197																	, ; //X3_TITSPA //"Loja Cliente"
	STR0197																	, ; //X3_TITENG //"Loja Cliente"
	STR0197																	, ; //X3_DESCRIC //"Loja Cliente"
	STR0197																	, ; //X3_DESCSPA //"Loja Cliente"
	STR0197																	, ; //X3_DESCENG //"Loja Cliente"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'MFI_SITGAR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0198																	, ; //X3_TITULO //"Status GE/SF"
	STR0198																	, ; //X3_TITSPA //"Status GE/SF"
	STR0198																	, ; //X3_TITENG //"Status GE/SF"
	STR0199																	, ; //X3_DESCRIC //"Status Garantia/Serv.Fin."
	STR0199																	, ; //X3_DESCSPA //"Status Garantia/Serv.Fin."
	STR0199																	, ; //X3_DESCENG //"Status Garantia/Serv.Fin."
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
	'V'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0200																	, ; //X3_CBOX //"01=Enviado;02=Ok;03=ErroVend.;04=Pendente;05=Env.Canc.;06=Ok Canc.;07=ErroCanc;08=Pend.Canc"
	STR0200																	, ; //X3_CBOXSPA //"01=Enviado;02=Ok;03=ErroVend.;04=Pendente;05=Env.Canc.;06=Ok Canc.;07=ErroCanc;08=Pend.Canc"
	STR0200																	, ; //X3_CBOXENG //"01=Enviado;02=Ok;03=ErroVend.;04=Pendente;05=Env.Canc.;06=Ok Canc.;07=ErroCanc;08=Pend.Canc"
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'MFI_NUMLOT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0201																	, ; //X3_TITULO //"Num. Lote"
	STR0201																	, ; //X3_TITSPA //"Num. Lote"
	STR0201																	, ; //X3_TITENG //"Num. Lote"
	STR0177																	, ; //X3_DESCRIC //"Numero Lote"
	STR0177																	, ; //X3_DESCSPA //"Numero Lote"
	STR0177																	, ; //X3_DESCENG //"Numero Lote"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'MFI_NSERIE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0202																	, ; //X3_TITULO //"Numero Serie"
	STR0202																	, ; //X3_TITSPA //"Numero Serie"
	STR0202																	, ; //X3_TITENG //"Numero Serie"
	STR0203																	, ; //X3_DESCRIC //"N.de serie do produto"
	STR0203																	, ; //X3_DESCSPA //"N.de serie do produto"
	STR0203																	, ; //X3_DESCENG //"N.de serie do produto"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'MFI_DOC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0204																	, ; //X3_TITULO //"Nota NF"
	STR0204																	, ; //X3_TITSPA //"Nota NF"
	STR0204																	, ; //X3_TITENG //"Nota NF"
	STR0205																	, ; //X3_DESCRIC //"Numero da Nota Fiscal"
	STR0205																	, ; //X3_DESCSPA //"Numero da Nota Fiscal"
	STR0205																	, ; //X3_DESCENG //"Numero da Nota Fiscal"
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
	'018'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'MFI_SERIE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0206																	, ; //X3_TITULO //"Serie NF"
	STR0206																	, ; //X3_TITSPA //"Serie NF"
	STR0206																	, ; //X3_TITENG //"Serie NF"
	STR0207																	, ; //X3_DESCRIC //"Serie da Nota Fiscal"
	STR0207																	, ; //X3_DESCSPA //"Serie da Nota Fiscal"
	STR0207																	, ; //X3_DESCENG //"Serie da Nota Fiscal"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'MFI_EMISSA'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0208																	, ; //X3_TITULO //"Dt Emissao"
	STR0208																	, ; //X3_TITSPA //"Dt Emissao"
	STR0208																	, ; //X3_TITENG //"Dt Emissao"
	STR0209																	, ; //X3_DESCRIC //"Data de Emissao da venda"
	STR0209																	, ; //X3_DESCSPA //"Data de Emissao da venda"
	STR0209																	, ; //X3_DESCENG //"Data de Emissao da venda"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'MFI_DTVIGE'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0210																	, ; //X3_TITULO //"Dt Vigencia"
	STR0210																	, ; //X3_TITSPA //"Dt Vigencia"
	STR0210																	, ; //X3_TITENG //"Dt Vigencia"
	STR0211																	, ; //X3_DESCRIC //"Dt Ini. Vigencia GE/SF"
	STR0211																	, ; //X3_DESCSPA //"Dt Ini. Vigencia GE/SF"
	STR0211																	, ; //X3_DESCENG //"Dt Ini. Vigencia GE/SF"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'22'																	, ; //X3_ORDEM
	'MFI_FIMVIG'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0212																	, ; //X3_TITULO //"Fim Vigencia"
	STR0212																	, ; //X3_TITSPA //"Fim Vigencia"
	STR0212																	, ; //X3_TITENG //"Fim Vigencia"
	STR0213																	, ; //X3_DESCRIC //"Fim da vigencia GE/SF"
	STR0213																	, ; //X3_DESCSPA //"Fim da vigencia GE/SF"
	STR0213																	, ; //X3_DESCENG //"Fim da vigencia GE/SF"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'MFI_DTLOTE'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0214																	, ; //X3_TITULO //"Dt Emis. Lot"
	STR0214																	, ; //X3_TITSPA //"Dt Emis. Lot"
	STR0214																	, ; //X3_TITENG //"Dt Emis. Lot"
	STR0215																	, ; //X3_DESCRIC //"Data Emissao do Lote"
	STR0215																	, ; //X3_DESCSPA //"Data Emissao do Lote"
	STR0215																	, ; //X3_DESCENG //"Data Emissao do Lote"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'24'																	, ; //X3_ORDEM
	'MFI_COND'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0216																	, ; //X3_TITULO //"Cond. Pagto."
	STR0216																	, ; //X3_TITSPA //"Cond. Pagto."
	STR0216																	, ; //X3_TITENG //"Cond. Pagto."
	STR0217																	, ; //X3_DESCRIC //"Condicao de Pagamento"
	STR0217																	, ; //X3_DESCSPA //"Condicao de Pagamento"
	STR0217																	, ; //X3_DESCENG //"Condicao de Pagamento"
	'999'																	, ; //X3_PICTURE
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'25'																	, ; //X3_ORDEM
	'MFI_PARCEL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0218																	, ; //X3_TITULO //"Parcela"
	STR0218																	, ; //X3_TITSPA //"Parcela"
	STR0218																	, ; //X3_TITENG //"Parcela"
	STR0219																	, ; //X3_DESCRIC //"Parcela do Titulo"
	STR0219																	, ; //X3_DESCSPA //"Parcela do Titulo"
	STR0219																	, ; //X3_DESCENG //"Parcela do Titulo"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'26'																	, ; //X3_ORDEM
	'MFI_TIPO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0220																	, ; //X3_TITULO //"Tipo"
	STR0220																	, ; //X3_TITSPA //"Tipo"
	STR0220																	, ; //X3_TITENG //"Tipo"
	STR0221																	, ; //X3_DESCRIC //"Tipo do Titulo"
	STR0221																	, ; //X3_DESCSPA //"Tipo do Titulo"
	STR0221																	, ; //X3_DESCENG //"Tipo do Titulo"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'27'																	, ; //X3_ORDEM
	'MFI_TITULO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0222																	, ; //X3_TITULO //"No.Titulo"
	STR0222																	, ; //X3_TITSPA //"No.Titulo"
	STR0222																	, ; //X3_TITENG //"No.Titulo"
	STR0223																	, ; //X3_DESCRIC //"No.do titulo financeiro"
	STR0223																	, ; //X3_DESCSPA //"No.do titulo financeiro"
	STR0223																	, ; //X3_DESCENG //"No.do titulo financeiro"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'28'																	, ; //X3_ORDEM
	'MFI_PREFIX'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0106																	, ; //X3_TITULO		#"Prefixo"
	STR0106																	, ; //X3_TITSPA		#"Prefixo"
	STR0106																	, ; //X3_TITENG		#"Prefixo"
	STR0224																	, ; //X3_DESCRIC //"Prefixo do titulo"
	STR0224																	, ; //X3_DESCSPA //"Prefixo do titulo"
	STR0224																	, ; //X3_DESCENG //"Prefixo do titulo"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'29'																	, ; //X3_ORDEM
	'MFI_DIAGAR'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0225																	, ; //X3_TITULO //"Dias Garanti"
	STR0225																	, ; //X3_TITSPA //"Dias Garanti"
	STR0225																	, ; //X3_TITENG //"Dias Garanti"
	STR0226																	, ; //X3_DESCRIC //"Dias de Garantia"
	STR0226																	, ; //X3_DESCSPA //"Dias de Garantia"
	STR0226																	, ; //X3_DESCENG //"Dias de Garantia"
	'@R 99999'																, ; //X3_PICTURE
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'30'																	, ; //X3_ORDEM
	'MFI_ADMIN'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0096																	, ; //X3_TITULO		#"Adm.Financ"
	STR0096																	, ; //X3_TITSPA		#"Adm.Financ"
	STR0096																	, ; //X3_TITENG		#"Adm.Financ"
	STR0097																	, ; //X3_DESCRIC	#"Administradora financeira"
	STR0097																	, ; //X3_DESCSPA	#"Administradora financeira"
	STR0097																	, ; //X3_DESCENG	#"Administradora financeira"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'31'																	, ; //X3_ORDEM
	'MFI_PEDIDO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0227																	, ; //X3_TITULO //"Pedido Ven."
	STR0227																	, ; //X3_TITSPA //"Pedido Ven."
	STR0227																	, ; //X3_TITENG //"Pedido Ven."
	STR0228																	, ; //X3_DESCRIC //"Pedido de Venda"
	STR0228																	, ; //X3_DESCSPA //"Pedido de Venda"
	STR0228																	, ; //X3_DESCENG //"Pedido de Venda"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'32'																	, ; //X3_ORDEM
	'MFI_CUSTO'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0229																	, ; //X3_TITULO //"Custo GE/SF"
	STR0229																	, ; //X3_TITSPA //"Custo GE/SF"
	STR0229																	, ; //X3_TITENG //"Custo GE/SF"
	STR0230																	, ; //X3_DESCRIC //"Custo Garantia/Serv. Fin."
	STR0230																	, ; //X3_DESCSPA //"Custo Garantia/Serv. Fin."
	STR0230																	, ; //X3_DESCENG //"Custo Garantia/Serv. Fin."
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'33'																	, ; //X3_ORDEM
	'MFI_CODINT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0231																	, ; //X3_TITULO //"Cod.Prod.Seg"
	STR0231																	, ; //X3_TITSPA //"Cod.Prod.Seg"
	STR0231																	, ; //X3_TITENG //"Cod.Prod.Seg"
	STR0232																	, ; //X3_DESCRIC //"Codigo Produto Seguradora"
	STR0232																	, ; //X3_DESCSPA //"Codigo Produto Seguradora"
	STR0232																	, ; //X3_DESCENG //"Codigo Produto Seguradora"
	'@1'																	, ; //X3_PICTURE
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'34'																	, ; //X3_ORDEM
	'MFI_FORNEC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0233																	, ; //X3_TITULO //"Fornecedor"
	STR0233																	, ; //X3_TITSPA //"Fornecedor"
	STR0233																	, ; //X3_TITENG //"Fornecedor"
	STR0234																	, ; //X3_DESCRIC //"Codigo do Fornecedor"
	STR0234																	, ; //X3_DESCSPA //"Codigo do Fornecedor"
	STR0234																	, ; //X3_DESCENG //"Codigo do Fornecedor"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'35'																	, ; //X3_ORDEM
	'MFI_LJFORN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	4																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0235																	, ; //X3_TITULO //"Lj Fornec"
	STR0235																	, ; //X3_TITSPA //"Lj Fornec"
	STR0235																	, ; //X3_TITENG //"Lj Fornec"
	STR0236																	, ; //X3_DESCRIC //"Loja Fornecedor"
	STR0236																	, ; //X3_DESCSPA //"Loja Fornecedor"
	STR0236																	, ; //X3_DESCENG //"Loja Fornecedor"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'36'																	, ; //X3_ORDEM
	'MFI_VEND'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0237																	, ; //X3_TITULO //"Vendedor"
	STR0237																	, ; //X3_TITSPA //"Vendedor"
	STR0237																	, ; //X3_TITENG //"Vendedor"
	STR0238																	, ; //X3_DESCRIC //"Codigo do Vendedor"
	STR0238																	, ; //X3_DESCSPA //"Codigo do Vendedor"
	STR0238																	, ; //X3_DESCENG //"Codigo do Vendedor"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'37'																	, ; //X3_ORDEM
	'MFI_ERRO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0239																	, ; //X3_TITULO //"Erro Arq"
	STR0239																	, ; //X3_TITSPA //"Erro Arq"
	STR0239																	, ; //X3_TITENG //"Erro Arq"
	STR0240																	, ; //X3_DESCRIC //"Erro Arquivo"
	STR0240																	, ; //X3_DESCSPA //"Erro Arquivo"
	STR0240																	, ; //X3_DESCENG //"Erro Arquivo"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'38'																	, ; //X3_ORDEM
	'MFI_DESCPR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0100																	, ; //X3_TITULO		#"Desc.Prod"
	STR0100																	, ; //X3_TITSPA		#"Desc.Prod"
	STR0100																	, ; //X3_TITENG		#"Desc.Prod"
	STR0101																	, ; //X3_DESCRIC	#"Descricao do Produto"
	STR0101																	, ; //X3_DESCSPA	#"Descricao do Produto"
	STR0101																	, ; //X3_DESCENG	#"Descricao do Produto"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'39'																	, ; //X3_ORDEM
	'MFI_ORIGEM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0241																	, ; //X3_TITULO //"Origem"
	STR0241																	, ; //X3_TITSPA //"Origem"
	STR0241																	, ; //X3_TITENG //"Origem"
	STR0242																	, ; //X3_DESCRIC //"Origem do Registro"
	STR0242																	, ; //X3_DESCSPA //"Origem do Registro"
	STR0242																	, ; //X3_DESCENG //"Origem do Registro"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFI'																	, ; //X3_ARQUIVO
	'40'																	, ; //X3_ORDEM
	'MFI_CHAVE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0243																	, ; //X3_TITULO //"Cod. Chave"
	STR0243																	, ; //X3_TITSPA //"Cod. Chave"
	STR0243																	, ; //X3_TITENG //"Cod. Chave"
	STR0244																	, ; //X3_DESCRIC //"Codigo Chave"
	STR0244																	, ; //X3_DESCSPA //"Codigo Chave"
	STR0244																	, ; //X3_DESCENG //"Codigo Chave"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

//
// Campos Tabela MFO
//
aAdd( aSX3, { ;
	'MFO'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MFO_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	FWGETTAMFILIAL															, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0071																	, ; //X3_TITULO		#"Filial"
	STR0071																	, ; //X3_TITSPA		#"Filial"
	STR0071																	, ; //X3_TITENG		#"Filial"
	STR0072																	, ; //X3_DESCRIC	#"Filial do Sistema"
	STR0072																	, ; //X3_DESCSPA	#"Filial do Sistema"
	STR0072																	, ; //X3_DESCENG	#"Filial do Sistema"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFO'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MFO_CODIGO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0073																	, ; //X3_TITULO		#"Codigo"
	STR0073																	, ; //X3_TITSPA		#"Codigo"
	STR0073																	, ; //X3_TITENG		#"Codigo"
	STR0245																	, ; //X3_DESCRIC //"Codigo Erro"
	STR0245																	, ; //X3_DESCSPA //"Codigo Erro"
	STR0245																	, ; //X3_DESCENG //"Codigo Erro"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'MFO'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MFO_DESCRI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0246																	, ; //X3_TITULO //"Descri Erro"
	STR0246																	, ; //X3_TITSPA //"Descri Erro"
	STR0246																	, ; //X3_TITENG //"Descri Erro"
	STR0247																	, ; //X3_DESCRIC //"Descricao do Erro"
	STR0247																	, ; //X3_DESCSPA //"Descricao do Erro"
	STR0247																	, ; //X3_DESCENG //"Descricao do Erro"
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

//
// Campos Tabela SAE
//
aAdd( aSX3, { ;
	'SAE'																	, ; //X3_ARQUIVO
	'25'																	, ; //X3_ORDEM
	'AE_LAYOUT'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0248																	, ; //X3_TITULO //"Cod. Layout"
	STR0248																	, ; //X3_TITSPA //"Cod. Layout"
	STR0248																	, ; //X3_TITENG //"Cod. Layout"
	STR0249																	, ; //X3_DESCRIC //"Codigo Layout"
	STR0249																	, ; //X3_DESCSPA //"Codigo Layout"
	STR0249																	, ; //X3_DESCENG //"Codigo Layout"
	''																		, ; //X3_PICTURE
	'ExistCPO("MFG",M->AE_LAYOUT)'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'MFG'																	, ; //X3_F3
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

aAdd( aSX3, { ;
	'SAE'																	, ; //X3_ARQUIVO
	'26'																	, ; //X3_ORDEM
	'AE_LAYIMP'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0250																	, ; //X3_TITULO //"Cod Lay Ret"
	STR0250																	, ; //X3_TITSPA //"Cod Lay Ret"
	STR0250																	, ; //X3_TITENG //"Cod Lay Ret"
	STR0251																	, ; //X3_DESCRIC //"Cod. Layout de Retorno"
	STR0251																	, ; //X3_DESCSPA //"Cod. Layout de Retorno"
	STR0251																	, ; //X3_DESCENG //"Cod. Layout de Retorno"
	'@!'																	, ; //X3_PICTURE
	'ExistCPO("MFG",M->AE_LAYIMP)'											, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'MFG'																	, ; //X3_F3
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
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

//
// Campos Tabela SB0
//
aAdd( aSX3, { ;
	'SB0'																	, ; //X3_ARQUIVO
	'25'																	, ; //X3_ORDEM
	'B0_SERVFIN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0252																	, ; //X3_TITULO //"Serv.Financ?"
	STR0252																	, ; //X3_TITSPA //"Serv.Financ?"
	STR0252																	, ; //X3_TITENG //"Serv.Financ?"
	STR0253																	, ; //X3_DESCRIC //"Servico Financeiro"
	STR0253																	, ; //X3_DESCSPA //"Servico Financeiro"
	STR0253																	, ; //X3_DESCENG //"Servico Financeiro"
	'@!'																	, ; //X3_PICTURE
	'Pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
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
	STR0165																	, ; //X3_CBOX //"1=Sim;2=Nao"
	STR0165																	, ; //X3_CBOXSPA //"1=Sim;2=Nao"
	STR0165																	, ; //X3_CBOXENG //"1=Sim;2=Nao"
	''																		, ; //X3_PICTVAR
	'Lj110SFWhen()'															, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_PYME
	''																		} ) //X3_AGRUP

//
// Tabela SLR
//

aAdd( aSX3, { ;
	'SLR'																	, ; //X3_ARQUIVO
	'ZZ'																	, ; //X3_ORDEM
	'LR_ITEMCOB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0254																	, ; //X3_TITULO //"Item Cobertu"
	STR0254																	, ; //X3_TITSPA //"Item Cobertu"
	STR0254																	, ; //X3_TITENG //"Item Cobertu"
	STR0255																	, ; //X3_DESCRIC //"Item Cobertura Servico"
	STR0255																	, ; //X3_DESCSPA //"Item Cobertura Servico"
	STR0255																	, ; //X3_DESCENG //"Item Cobertura Servico"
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
	''																		} ) //X3_PYME
	
aAdd( aSX3, { ;
	'SLR'																	, ; //X3_ARQUIVO
	'ZZ'																	, ; //X3_ORDEM
	'LR_PRDCOBE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0256																	, ; //X3_TITULO //"Produto Cob."
	STR0256																	, ; //X3_TITSPA //"Produto Cob."
	STR0256																	, ; //X3_TITENG //"Produto Cob."
	STR0257																	, ; //X3_DESCRIC //"Produto Cobertura Servico"
	STR0257																	, ; //X3_DESCSPA //"Produto Cobertura Servico"
	STR0257																	, ; //X3_DESCENG //"Produto Cobertura Servico"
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
	''																		} ) //X3_PYME	

//
// Tabela SL2
//

aAdd( aSX3, { ;
	'SL2'																	, ; //X3_ARQUIVO
	'B9'																	, ; //X3_ORDEM
	'L2_ITEMCOB'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0254																	, ; //X3_TITULO //"Item Cobertu"
	STR0254																	, ; //X3_TITSPA //"Item Cobertu"
	STR0254																	, ; //X3_TITENG //"Item Cobertu"
	STR0255																	, ; //X3_DESCRIC //"Item Cobertura Servico"
	STR0255																	, ; //X3_DESCSPA //"Item Cobertura Servico"
	STR0255																	, ; //X3_DESCENG //"Item Cobertura Servico"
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
	''																		} ) //X3_PYME
	
aAdd( aSX3, { ;
	'SL2'																	, ; //X3_ARQUIVO
	'C0'																	, ; //X3_ORDEM
	'L2_PRDCOBE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0256																	, ; //X3_TITULO //"Produto Cob."
	STR0256																	, ; //X3_TITSPA //"Produto Cob."
	STR0256																	, ; //X3_TITENG //"Produto Cob."
	STR0257																	, ; //X3_DESCRIC //"Produto Cobertura Servico"
	STR0257																	, ; //X3_DESCSPA //"Produto Cobertura Servico"
	STR0257																	, ; //X3_DESCENG //"Produto Cobertura Servico"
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
	''																		} ) //X3_PYME


//
// Atualizando dicionário
//
nPosArq := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ARQUIVO" } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ORDEM"   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_CAMPO"   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_TAMANHO" } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_GRPSXG"  } )
nPosVld := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_VALID"   } )

aSort( aSX3,,, { |x,y| x[nPosArq]+x[nPosOrd]+x[nPosCpo] < y[nPosArq]+y[nPosOrd]+y[nPosCpo] } )

oProcess:SetRegua2( Len( aSX3 ) )

dbSelectArea( "SX3" )
dbSetOrder( 2 )
cAliasAtu := ""

For nI := 1 To Len( aSX3 )

	//
	// Verifica se o campo faz parte de um grupo e ajusta tamanho
	//
	If !Empty( aSX3[nI][nPosSXG] )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX3[nI][nPosSXG] ) )
			If aSX3[nI][nPosTam] <> SXG->XG_SIZE
				aSX3[nI][nPosTam] := SXG->XG_SIZE
				AutoGrLog( "O tamanho do campo " + aSX3[nI][nPosCpo] + " NÃO atualizado e foi mantido em [" + ;
				AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF + ;
				" por pertencer ao grupo de campos [" + SXG->XG_GRUPO + "]" + CRLF )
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
				SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), cSeqAtu ) )

			ElseIf aEstrut[nJ][2] > 0
				SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ] ) )

			EndIf
		Next nJ
	Else
		RecLock( "SX3", .F. )
		For nJ := 1 To Len( aSX3[nI] )
			SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ] ) )			
		Next nJ
	EndIf
	
	dbCommit()
	MsUnLock()

	AutoGrLog( "Criado campo " + aSX3[nI][nPosCpo] )

	oProcess:IncRegua2( "Atualizando Campos de Tabelas (SX3)..." )

Next nI

AutoGrLog( CRLF + STR0067 + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSIX
Função de processamento da gravação do SIX - Indices

@author TOTVS Protheus
@since  30/07/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSIX()
Local aEstrut   := {}
Local aSIX      := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0

AutoGrLog( STR0068 + " SIX" + CRLF ) //"Ínicio da Atualização"

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }


//
// Tabela MG6
//
aAdd( aSIX, { ;
	'MG6'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MG6_FILIAL+MG6_CODIGO+MG6_LAYOUT'									, ; //CHAVE
	STR0523																, ; //DESCRICAO	//"Codigo+Layout"
	STR0523																, ; //DESCSPA		//"Codigo+Layout"
	STR0523																, ; //DESCENG		//"Codigo+Layout"
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela MG7
//
aAdd( aSIX, { ;
	'MG7'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MG7_FILIAL+MG7_CODIGO+MG7_ITEM'									, ; //CHAVE
	STR0524																, ; //DESCRICAO	//"Filial+Codigo+Item"
	STR0524																, ; //DESCSPA		//"Filial+Codigo+Item"
	STR0524																, ; //DESCENG		//"Filial+Codigo+Item"
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela MG8
//
aAdd( aSIX, { ;
	'MG8'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MG8_FILIAL+MG8_CODIGO'												, ; //CHAVE
	STR0525																, ; //DESCRICAO	//"Cod. Servico"	
	STR0525																, ; //DESCSPA		//"Cod. Servico"	
	STR0525																, ; //DESCENG		//"Cod. Servico"
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MG8'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'MG8_FILIAL+MG8_PRDSB1'												, ; //CHAVE
	STR0526																, ; //DESCRICAO	//"Filial +Prd. SB1"
	STR0526																, ; //DESCSPA		//"Filial +Prd. SB1"
	STR0526																, ; //DESCENG		//"Filial +Prd. SB1"
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela MG9
//
aAdd( aSIX, { ;
	'MG9'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MG9_FILIAL+MG9_CODIGO'													, ; //CHAVE
	STR0073																	, ; //DESCRICAO	#"Codigo"
	STR0073																	, ; //DESCSPA	#"Codigo"
	STR0073																	, ; //DESCENG	#"Codigo"
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela MBF
//
aAdd( aSIX, { ;
	'MBF'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MBF_FILIAL+MBF_PRDGAR+MBF_PRODPR+MBF_GRUPO'						, ; //CHAVE
	STR0527																, ; //DESCRICAO	//"Prod. Garant + Produto + Grupo Prod"
	STR0527																, ; //DESCSPA		//"Prod. Garant + Producto + Grupo Prod"
	STR0527																, ; //DESCENG		//"Warranty Prd + Product + Prod. Grp."
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MBF'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'MBF_FILIAL+MBF_PRDGAR+MBF_PRODPR+MBF_GRUPO+MBF_CODIGO'			, ; //CHAVE
	STR0528																, ; //DESCRICAO	//"Prod. Garant + Produto + Grupo Prod + Codigo"
	STR0528																, ; //DESCSPA		//"Prod. Garant + Producto + Grupo Prod + Codigo"
	STR0528																, ; //DESCENG		//"Warranty Prd + Product + Prod. Grp. + Code"
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MBF'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'MBF_FILIAL + MBF_CODIGO'											, ; //CHAVE
	STR0529																, ; //DESCRICAO	//"Codigo da Faixa"
	STR0529																, ; //DESCSPA		//"Codigo da Faixa"
	STR0529																, ; //DESCENG		//"Codigo da Faixa"
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MBF'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'MBF_FILIAL + MBF_PRODPR + MBF_GRUPO'								, ; //CHAVE
	STR0530																, ; //DESCRICAO	//"Produto + Grupo"
	STR0530																, ; //DESCSPA		//"Produto + Grupo"
	STR0530																, ; //DESCENG		//"Produto + Grupo"
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MBF'																	, ; //INDICE
	'5'																		, ; //ORDEM
	'MBF_FILIAL + MBF_GRUPO + MBF_PRODPR'								, ; //CHAVE
	STR0531																, ; //DESCRICAO	//"Grupo + Produto"
	STR0531																, ; //DESCSPA		//"Grupo + Produto"
	STR0531																, ; //DESCENG		//"Grupo + Produto"
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela MBL
//
aAdd( aSIX, { ;
	'MBL'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MBL_FILIAL+MBL_CODIGO+MBL_ITEM'									, ; //CHAVE
	STR0532																, ; //DESCRICAO	//"Codigo da Faixa +Item"
	STR0532																, ; //DESCSPA		//"Codigo da Faixa +Item"
	STR0532																, ; //DESCENG		//"Codigo da Faixa +Item"
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela MFE
//
aAdd( aSIX, { ;
	'MFE'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MFE_FILIAL+MFE_CODIGO+MFE_ITEM'									, ; //CHAVE
	STR0533																, ; //DESCRICAO	//"Codigo Linha+Item Linha"
	STR0533																, ; //DESCSPA		//"Codigo Linha+Item Linha"
	STR0533																, ; //DESCENG		//"Codigo Linha+Item Linha"
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela MFF
//
aAdd( aSIX, { ;
	'MFF'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MFF_FILIAL+MFF_CODIGO'												, ; //CHAVE
	STR0073																, ; //DESCRICAO	//"Codigo"
	STR0073																, ; //DESCSPA		//"Codigo"
	STR0073																, ; //DESCENG		//"Codigo"	
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MFF'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'MFF_FILIAL+MFF_CABECA+MFF_REGIST+MFF_RODAPE'						, ; //CHAVE
	STR0534																, ; //DESCRICAO	//"Cod. Cabeca+Cod. Regist+Cod.Rodape"
	STR0534																, ; //DESCSPA		//"Cod. Cabeca+Cod. Regist+Cod.Rodape"
	STR0534																, ; //DESCENG		//"Cod. Cabeca+Cod. Regist+Cod.Rodape"
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela MFG
//
aAdd( aSIX, { ;
	'MFG'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MFG_FILIAL+MFG_CODIGO'												, ; //CHAVE
	STR0073																, ; //DESCRICAO	//"Codigo"	
	STR0073																, ; //DESCSPA		//"Codigo"
	STR0073																, ; //DESCENG		//"Codigo"	
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela MFH
//
aAdd( aSIX, { ;
	'MFH'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MFH_FILIAL+MFH_LOTE'												, ; //CHAVE
	STR0535																, ; //DESCRICAO	//"Numero Lote" 
	STR0535																, ; //DESCSPA 	//"Numero Lote"
	STR0535																, ; //DESCENG		//"Numero Lote"
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela MFI
//
aAdd( aSIX, { ;
	'MFI'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MFI_FILIAL+MFI_FILORI+MFI_NUM+MFI_PRODUT+MFI_ITEM'				, ; //CHAVE
	STR0536																, ; //DESCRICAO	//"No Orcamento+Filial Ori+Produto+Numero Item"
	STR0536																, ; //DESCSPA		//"No Orcamento+Filial Ori+Produto+Numero Item"
	STR0536																, ; //DESCENG		//"No Orcamento+Filial Ori+Produto+Numero Item"
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MFI'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'MFI_FILIAL+MFI_FILORI+MFI_DOC+MFI_SERIE+MFI_ITEM'				, ; //CHAVE
	STR0537																, ; //DESCRICAO	//"Filial Ori+Nota NF+Serie NF+Numero Item"
	STR0537																, ; //DESCSPA		//"Filial Ori+Nota NF+Serie NF+Numero Item"
	STR0537																, ; //DESCENG		//"Filial Ori+Nota NF+Serie NF+Numero Item"
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MFI'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'MFI_FILIAL+MFI_NUMLOT'												, ; //CHAVE
	STR0538																, ; //DESCRICAO	//"Num. Lote"
	STR0538																, ; //DESCSPA		//"Num. Lote"
	STR0538																, ; //DESCENG		//"Num. Lote"
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MFI'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'MFI_FILIAL+MFI_FILORI+MFI_NUM+MFI_ADMIN'							, ; //CHAVE
	STR0539																, ; //DESCRICAO	//"Filial Ori+No Orcamento+Filial Ori+Adm. Financ."
	STR0539																, ; //DESCSPA		//"Filial Ori+No Orcamento+Filial Ori+Adm. Financ."
	STR0539																, ; //DESCENG		//"Filial Ori+No Orcamento+Filial Ori+Adm. Financ."
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MFI'																	, ; //INDICE
	'5'																		, ; //ORDEM
	'MFI_FILIAL+MFI_CODIGO'												, ; //CHAVE
	STR0540																, ; //DESCRICAO	//"Filial+Codigo"
	STR0540																, ; //DESCSPA		//"Filial+Codigo"
	STR0540																, ; //DESCENG		//"Filial+Codigo"
	'U'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela MFO
//
aAdd( aSIX, { ;
	'MFO'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MFO_FILIAL+MFO_CODIGO'												, ; //CHAVE
	STR0073																, ; //DESCRICAO	//"Codigo"	
	STR0073																, ; //DESCSPA		//"Codigo"	
	STR0073																, ; //DESCENG		//"Codigo"	
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela SAE - Recuperar o índice 3 - descrição, pois na Consulta Padrão está chamando a descrição que não tinha antes
//
aAdd( aSIX, { ;
	'SAE'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'AE_FILIAL+AE_DESC+AE_COD'											, ; //CHAVE
	STR0550																, ; //DESCRICAO	//"Descrição"	
	STR0550																, ; //DESCSPA		//"Descrição"	
	STR0550																, ; //DESCENG		//"Descrição"	
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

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
		AutoGrLog( STR0501 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] ) //"Índice criado "
	Else
		lAlt := .T.
		aAdd( aArqUpd, aSIX[nI][1] )
		If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "" ) == ;
		    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
			AutoGrLog( STR0502 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] ) //"Chave do índice alterado "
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

	oProcess:IncRegua2( STR0503 ) //"Atualizando índices..."

Next nI

AutoGrLog( CRLF + STR0067 + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX6
Função de processamento da gravação do SX6 - Parâmetros

@author TOTVS Protheus
@since  30/07/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX6()
Local aEstrut   := {}
Local aSX6      := {}
Local cAlias    := ""
Local cMsg      := ""
Local lContinua := .T.
Local lReclock  := .T.
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0
Local nTamFil   := Len( SX6->X6_FIL )
Local nTamVar   := Len( SX6->X6_VAR )

AutoGrLog( STR0068 + " SX6" + CRLF ) //"Ínicio da Atualização"

aEstrut := { "X6_FIL"    , "X6_VAR"  , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , "X6_DSCSPA1",;
             "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI" , "X6_PYME" }

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJCSF'																, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	STR0258																	, ; //X6_DESCRIC //"Define se habilita o controle de servicos"
	STR0258																	, ; //X6_DSCSPA //"Define se habilita o controle de servicos"
	STR0258																	, ; //X6_DSCENG //"Define se habilita o controle de servicos"
	STR0259																	, ; //X6_DESC1 //"financeiros. .T. - Habilita"
	STR0259																	, ; //X6_DSCSPA1 //"financeiros. .T. - Habilita"
	STR0259																	, ; //X6_DSCENG1 //"financeiros. .T. - Habilita"
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'.F.'																	, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	''																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJTPSF'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0260																, ; //X6_DESCRIC //"Define o tipo do produto de servico financeiro"
	STR0260																, ; //X6_DSCSPA
	STR0260																, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'SF'																	, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	''																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJNATRE'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0261																	, ; //X6_DESCRIC //"Natureza para garantia estendida"
	STR0261																	, ; //X6_DSCSPA //"Natureza para garantia estendida"
	STR0261																	, ; //X6_DSCENG //"Natureza para garantia estendida"
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	STR0504																	, ; //X6_CONTEUD 	#"GARANTIA"
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		} ) //X6_PYME

//
// Atualizando dicionário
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
		AutoGrLog( STR0262 + aSX6[nI][1] + aSX6[nI][2] + STR0263 + AllTrim( aSX6[nI][13] ) + "]" ) //"Foi incluído o parâmetro "#" Conteúdo ["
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

	oProcess:IncRegua2( STR0264 ) //"Atualizando Arquivos (SX6)..."

Next nI

AutoGrLog( CRLF + STR0067 + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX7
Função de processamento da gravação do SX7 - Gatilhos

@author TOTVS Protheus
@since  30/07/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX7()
Local aEstrut   := {}
Local aAreaSX3  := SX3->( GetArea() )
Local aSX7      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )

AutoGrLog( STR0068 + " SX7" + CRLF ) //"Ínicio da Atualização"

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }

//
// Campo MG6_LAYOUT
//
aAdd( aSX7, { ;
	'MG6_LAYOUT'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'POSICIONE("MFG",1,XFILIAL("MFG")+M->MG6_LAYOUT,"MFG_DESCRI")'			, ; //X7_REGRA
	'MG6_DSCLAY'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo MG8_PRDSB1
//
aAdd( aSX7, { ;
	'MG8_PRDSB1'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'POSICIONE("SB1",1,XFILIAL("SB1")+M->MG8_PRDSB1,"B1_DESC")'				, ; //X7_REGRA
	'MG8_DCRSB1'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo MG8_PRDSF
//
aAdd( aSX7, { ;
	'MG8_PRDSF'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'POSICIONE("SB1",1,XFILIAL("SB1")+M->MG8_PRDSF,"B1_DESC")'				, ; //X7_REGRA
	'MG8_DCRSF'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo MBF_GRUPO
//
aAdd( aSX7, { ;
	'MBF_GRUPO'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("SBM",1, xFilial("SBM") + M->MBF_GRUPO, "BM_DESC")'			, ; //X7_REGRA
	'MBF_DESGR'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo MBF_PRDGAR
//
aAdd( aSX7, { ;
	'MBF_PRDGAR'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("SB1",1, xFilial("SB1") + M->MBF_PRDGAR, "B1_DESC")'			, ; //X7_REGRA
	'MBF_DESGAR'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

aAdd( aSX7, { ;
	'MBF_PRDGAR'															, ; //X7_CAMPO
	'002'																	, ; //X7_SEQUENC
	'IF(Posicione("MG8",2,xFilial("MG8")+M->MBF_PRDGAR,"MG8_TPPREC")=="1","FAIXA DE PRECO","PRECO FIXO")', ; //X7_REGRA
	'MBF_TPPREC'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC	
//
// Campo MBF_PRODPR
//
aAdd( aSX7, { ;
	'MBF_PRODPR'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Posicione("SB1",1, xFilial("SB1") + M->MBF_PRODPR, "B1_DESC")'			, ; //X7_REGRA
	'MBF_DESPRD'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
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
			AutoGrLog( STR0505 + aSX7[nI][1] + "/" + aSX7[nI][2] ) //"Foi incluído o gatilho "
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
	oProcess:IncRegua2( STR0265 ) //"Atualizando Arquivos (SX7)..."

Next nI

RestArea( aAreaSX3 )

AutoGrLog( CRLF + STR0067 + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXA
Função de processamento da gravação do SXA - Pastas

@author TOTVS Protheus
@since  30/07/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXA()
Local aEstrut   := {}
Local aSXA      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local lAlterou  := .F.

AutoGrLog( STR0068 + " SXA" + CRLF ) //"Ínicio da Atualização"

aEstrut := { "XA_ALIAS"  , "XA_ORDEM"  , "XA_DESCRIC", "XA_DESCSPA", ;
             "XA_DESCENG", "XA_PROPRI" , "XA_AGRUP"  , "XA_TIPO"     }

//
// Tabela MG8
//
aAdd( aSXA, { ;
	'MG8'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	STR0266																	, ; //XA_DESCRIC //"Cadastro"
	STR0266																	, ; //XA_DESCSPA //"Cadastro"
	STR0266																	, ; //XA_DESCENG //"Cadastro"
	'S'																		, ; //XA_PROPRI
	''																		, ; //XA_AGRUP
	''																		} ) //XA_TIPO

aAdd( aSXA, { ;
	'MG8'																	, ; //XA_ALIAS
	'2'																		, ; //XA_ORDEM
	STR0267																	, ; //XA_DESCRIC //"Financeiro/Faturamento"
	STR0267																	, ; //XA_DESCSPA //"Financeiro/Faturamento"
	STR0267																	, ; //XA_DESCENG //"Financeiro/Faturamento"
	'S'																		, ; //XA_PROPRI
	''																		, ; //XA_AGRUP
	''																		} ) //XA_TIPO

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSXA ) )

dbSelectArea( "SXA" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXA )

	If !SXA->( dbSeek( aSXA[nI][1] + aSXA[nI][2] ) )
		lAlterou := .T.
		
		RecLock( "SXA", .T. )
		
		For nJ := 1 To Len( aSXA[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSXA[nI][nJ] )
			EndIf
		Next nJ
		
		dbCommit()
		MsUnLock()			
	EndIf
	
	If lAlterou
		AutoGrLog( STR0268 + aSXA[nI][1] + "/" + aSXA[nI][2] + "  " + aSXA[nI][3] ) //"Foi incluída a pasta "
	EndIf

	oProcess:IncRegua2( STR0269 ) //"Atualizando Arquivos (SXA)..."	

Next nI

AutoGrLog( CRLF + STR0067 + " SXA" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXB
Função de processamento da gravação do SXB - Consultas Padrao

@author TOTVS Protheus
@since  30/07/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXB()
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ""
Local cMsg      := ""
Local lTodosNao := .F.
Local lTodosSim := .F.
Local nI        := 0
Local nJ        := 0
Local nOpcA     := 0

AutoGrLog( STR0068 + " SXB" + CRLF ) //"Ínicio da Atualização"

aEstrut := { "XB_ALIAS",  "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , ;
             "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }


//
// Consulta MFO
//
aAdd( aSXB, { ;
	'MFO'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	STR0508																	, ; //XB_DESCRI //"Codigo do Erro"
	STR0508																	, ; //XB_DESCSPA //"Codigo do Erro"
	STR0508																	, ; //XB_DESCENG //"Codigo do Erro"
	'MFO'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFO'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0073																	, ; //XB_DESCRI		#"Codigo"
	STR0073																	, ; //XB_DESCSPA	#"Codigo"
	STR0073																	, ; //XB_DESCENG	#"Codigo"
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0071																	, ; //XB_DESCRI //"Filial"
	STR0071																	, ; //XB_DESCSPA //"Filial"
	STR0071																	, ; //XB_DESCENG //"Filial"
	'MFO_FILIAL'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0073																	, ; //XB_DESCRI		#"Codigo"
	STR0073																	, ; //XB_DESCSPA	#"Codigo"
	STR0073																	, ; //XB_DESCENG	#"Codigo"
	'MFO_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFO'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	STR0075																	, ; //XB_DESCRI //"Descricao"
	STR0075																	, ; //XB_DESCSPA //"Descricao"
	STR0075																	, ; //XB_DESCENG //"Descricao"
	'MFO_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFO'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'MFO->MFO_CODIGO'														} ) //XB_CONTEM

//
// Consulta MG6
//
aAdd( aSXB, { ;
	'MG6'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	STR0270																	, ; //XB_DESCRI //"Grupo de Layout"
	STR0270																	, ; //XB_DESCSPA //"Grupo de Layout"
	STR0270																	, ; //XB_DESCENG //"Grupo de Layout"
	'MG6'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MG6'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0073																	, ; //XB_DESCRI		#"Codigo"
	STR0073																	, ; //XB_DESCSPA	#"Codigo"
	STR0073																	, ; //XB_DESCENG	#"Codigo"
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MG6'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0071																	, ; //XB_DESCRI //"Filial"
	STR0071																	, ; //XB_DESCSPA //"Filial"
	STR0071																	, ; //XB_DESCENG //"Filial"
	'MG6_FILIAL'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MG6'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0073																	, ; //XB_DESCRI		#"Codigo"
	STR0073																	, ; //XB_DESCSPA	#"Codigo"
	STR0073																	, ; //XB_DESCENG	#"Codigo"
	'MG6_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MG6'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	STR0075																	, ; //XB_DESCRI //"Descricao"
	STR0075																	, ; //XB_DESCSPA //"Descricao"
	STR0075																	, ; //XB_DESCENG //"Descricao"
	'MG6_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MG6'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'MG6->MG6_CODIGO'														} ) //XB_CONTEM

//
// Consulta MG7
//
aAdd( aSXB, { ;
	'MG7'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	STR0271																	, ; //XB_DESCRI //"Confg. Regra Cliente"
	STR0271																	, ; //XB_DESCSPA //"Confg. Regra Cliente"
	STR0271																	, ; //XB_DESCENG //"Confg. Regra Cliente"
	'MG7'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MG7'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0541																, ; //XB_DESCRI	//"Codigo+item+cpo.cad."
	STR0541																, ; //XB_DESCSPA	//"Codigo+item+cpo.cad."
	STR0541																, ; //XB_DESCENG	//"Codigo+item+cpo.cad."
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MG7'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0071																	, ; //XB_DESCRI
	STR0071																	, ; //XB_DESCSPA
	STR0071																	, ; //XB_DESCENG
	'MG7_FILIAL'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MG7'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0073																	, ; //XB_DESCRI		#"Codigo"
	STR0073																	, ; //XB_DESCSPA	#"Codigo"
	STR0073																	, ; //XB_DESCENG	#"Codigo"
	'MG7_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MG7'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	STR0075																	, ; //XB_DESCRI		#"Descricao"
	STR0075																	, ; //X3_DESCSPA	#"Descricao"
	STR0075																	, ; //X3_DESCENG	#"Descricao"
	'MG7_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MG7'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'MG7->MG7_CODIGO'														} ) //XB_CONTEM

//
// Consulta MG8
//
aAdd( aSXB, { ;
	'MG8'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	STR0253																	, ; //XB_DESCRI //"Servico Financeiro"
	STR0253																	, ; //XB_DESCSPA //"Servico Financeiro"
	STR0253																	, ; //XB_DESCENG //"Servico Financeiro"
	'MG8'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MG8'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0090																	, ; //XB_DESCRI		#"Cod. Servico"
	STR0090																	, ; //XB_DESCSPA	#"Cod. Servico"
	STR0090																	, ; //XB_DESCENG	#"Cod. Servico"
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MG8'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0071																	, ; //XB_DESCRI	//"Filial"
	STR0071																	, ; //XB_DESCSPA	//"Filial"
	STR0071																	, ; //XB_DESCENG	//"Filial"
	'MG8_FILIAL'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MG8'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0090																	, ; //XB_DESCRI		#"Cod. Servico"
	STR0090																	, ; //XB_DESCSPA	#"Cod. Servico"
	STR0090																	, ; //XB_DESCENG	#"Cod. Servico"
	'MG8_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MG8'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	STR0075																	, ; //XB_DESCRI		#"Descricao"
	STR0075																	, ; //X3_DESCSPA	#"Descricao"
	STR0075																	, ; //X3_DESCENG	#"Descricao"
	'MG8_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MG8'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'MG8->MG8_CODIGO'														} ) //XB_CONTEM

//
// Consulta SB1SFI
//
aAdd( aSXB, { ;
	'SB1SFI'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	STR0549																	, ; //XB_DESCRI //"Produto Garant/Serv."
	STR0549																	, ; //XB_DESCSPA //"Produto Garant/Serv."
	STR0549																	, ; //XB_DESCENG //"Produto Garant/Serv."
	'SB1'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1SFI'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0073																	, ; //XB_DESCRI		#"Codigo"
	STR0073																	, ; //XB_DESCSPA	#"Codigo"
	STR0073																	, ; //XB_DESCENG	#"Codigo"
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1SFI'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0073																	, ; //XB_DESCRI		#"Codigo"
	STR0073																	, ; //XB_DESCSPA	#"Codigo"
	STR0073																	, ; //XB_DESCENG	#"Codigo"
	'B1_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1SFI'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0075																	, ; //XB_DESCRI		#"Descricao"
	STR0075																	, ; //X3_DESCSPA	#"Descricao"
	STR0075																	, ; //X3_DESCENG	#"Descricao"
	'B1_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1SFI'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SB1->B1_COD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1SFI'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SB1->B1_TIPO == SuperGetMv("MV_LJTPSF",,"SF")'							} ) //XB_CONTEM

//
// Consulta MFE01
//
aAdd( aSXB, { ;
	'MFE01'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	STR0058																	, ; //XB_DESCRI //"Cadastro de Linhas"
	STR0058																	, ; //XB_DESCSPA //"Cadastro de Linhas"
	STR0058																	, ; //XB_DESCENG //"Cadastro de Linhas"
	'MFE'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFE01'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0542																, ; //XB_DESCRI	//"Codigo Linha+item Li"	
	STR0542																, ; //XB_DESCSPA	//"Codigo Linha+item Li"
	STR0542																, ; //XB_DESCENG	//"Codigo Linha+item Li"
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFE01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0071																	, ; //XB_DESCRI //"Filial"
	STR0071																	, ; //XB_DESCSPA //"Filial"
	STR0071																	, ; //XB_DESCENG //"Filial"
	'MFE_FILIAL'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFE01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0146																	, ; //XB_DESCRI		#"Codigo Linha"
	STR0146																	, ; //XB_DESCSPA	#"Codigo Linha"
	STR0146																	, ; //XB_DESCENG	#"Codigo Linha"
	'MFE_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFE01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	STR0075																	, ; //XB_DESCRI		#"Descricao"
	STR0075																	, ; //X3_DESCSPA	#"Descricao"
	STR0075																	, ; //X3_DESCENG	#"Descricao"
	'MFE_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFE01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	STR0148																	, ; //XB_DESCRI		#"Tipo Linha"
	STR0148																	, ; //XB_DESCSPA	#"Tipo Linha"
	STR0148																	, ; //XB_DESCENG	#"Tipo Linha"
	'MFE_TIPO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFE01'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'MFE->MFE_CODIGO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFE01'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	"MFE->MFE_TIPO=='1'"													} ) //XB_CONTEM

//
// Consulta MFE02
//
aAdd( aSXB, { ;
	'MFE02'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	STR0058																	, ; //XB_DESCRI //"Cadastro de Linhas"
	STR0058																	, ; //XB_DESCSPA //"Cadastro de Linhas"
	STR0058																	, ; //XB_DESCENG //"Cadastro de Linhas"
	'MFE'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFE02'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0542																, ; //XB_DESCRI	//"Codigo Linha+item Li"
	STR0542																, ; //XB_DESCSPA	//"Codigo Linha+item Li"
	STR0542																, ; //XB_DESCENG	//"Codigo Linha+item Li"
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFE02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0071																	, ; //XB_DESCRI //"Filial"
	STR0071																	, ; //XB_DESCSPA //"Filial"
	STR0071																	, ; //XB_DESCENG //"Filial"
	'MFE_FILIAL'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFE02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0146																	, ; //XB_DESCRI		#"Codigo Linha"
	STR0146																	, ; //XB_DESCSPA	#"Codigo Linha"
	STR0146																	, ; //XB_DESCENG	#"Codigo Linha"
	'MFE_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFE02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	STR0075																	, ; //XB_DESCRI		#"Descricao"
	STR0075																	, ; //X3_DESCSPA	#"Descricao"
	STR0075																	, ; //X3_DESCENG	#"Descricao"
	'MFE_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFE02'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	STR0148																	, ; //XB_DESCRI		#"Tipo Linha"
	STR0148																	, ; //XB_DESCSPA	#"Tipo Linha"
	STR0148																	, ; //XB_DESCENG	#"Tipo Linha"
	'MFE_TIPO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFE02'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'MFE->MFE_CODIGO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFE02'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	"MFE->MFE_TIPO=='2'"													} ) //XB_CONTEM

//
// Consulta MFE03
//
aAdd( aSXB, { ;
	'MFE03'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	STR0058																	, ; //XB_DESCRI //"Cadastro de Linhas"
	STR0058																	, ; //XB_DESCSPA //"Cadastro de Linhas"
	STR0058																	, ; //XB_DESCENG //"Cadastro de Linhas"
	'MFE'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFE03'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0542																, ; //XB_DESCRI	//"Codigo Linha+item Li"
	STR0542																, ; //XB_DESCSPA	//"Codigo Linha+item Li"
	STR0542																, ; //XB_DESCENG	//"Codigo Linha+item Li"
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFE03'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0071																	, ; //XB_DESCRI //"Filial"
	STR0071																	, ; //XB_DESCSPA //"Filial"
	STR0071																	, ; //XB_DESCENG //"Filial"
	'MFE_FILIAL'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFE03'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0146																	, ; //XB_DESCRI		#"Codigo Linha"
	STR0146																	, ; //XB_DESCSPA	#"Codigo Linha"
	STR0146																	, ; //XB_DESCENG	#"Codigo Linha"
	'MFE_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFE03'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	STR0075																	, ; //XB_DESCRI		#"Descricao"
	STR0075																	, ; //X3_DESCSPA	#"Descricao"
	STR0075																	, ; //X3_DESCENG	#"Descricao"
	'MFE_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFE03'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	STR0148																	, ; //XB_DESCRI		#"Tipo Linha"
	STR0148																	, ; //XB_DESCSPA	#"Tipo Linha"
	STR0148																	, ; //XB_DESCENG	#"Tipo Linha"
	'MFE_TIPO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFE03'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'MFE->MFE_CODIGO'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFE03'																	, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	"MFE->MFE_TIPO=='3'"													} ) //XB_CONTEM

//
// Consulta MFF01
//
aAdd( aSXB, { ;
	'MFF01'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	STR0059																	, ; //XB_DESCRI //"CADASTRO DE BLOCOS"
	STR0059																	, ; //XB_DESCSPA //"CADASTRO DE BLOCOS"
	STR0059																	, ; //XB_DESCENG //"CADASTRO DE BLOCOS"
	'MFF'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFF01'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0073																	, ; //XB_DESCRI		#"Codigo"
	STR0073																	, ; //XB_DESCSPA	#"Codigo"
	STR0073																	, ; //XB_DESCENG	#"Codigo"
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFF01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0071																	, ; //XB_DESCRI //"Filial"
	STR0071																	, ; //XB_DESCSPA //"Filial"
	STR0071																	, ; //XB_DESCENG //"Filial"
	'MFF_FILIAL'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFF01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0073																	, ; //XB_DESCRI		#"Codigo"
	STR0073																	, ; //XB_DESCSPA	#"Codigo"
	STR0073																	, ; //XB_DESCENG	#"Codigo"
	'MFF_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFF01'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	STR0075																	, ; //XB_DESCRI		#"Descricao"
	STR0075																	, ; //X3_DESCSPA	#"Descricao"
	STR0075																	, ; //X3_DESCENG	#"Descricao"
	'MFF_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFF01'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'MFF->MFF_CODIGO'														} ) //XB_CONTEM

//
// Consulta MFG
//
aAdd( aSXB, { ;
	'MFG'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	STR0060																	, ; //XB_DESCRI //"CADASTRO DE LAYOUT"
	STR0060																	, ; //XB_DESCSPA //"CADASTRO DE LAYOUT"
	STR0060																	, ; //XB_DESCENG //"CADASTRO DE LAYOUT"
	'MFG'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFG'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0073																	, ; //XB_DESCRI		#"Codigo"
	STR0073																	, ; //XB_DESCSPA	#"Codigo"
	STR0073																	, ; //XB_DESCENG	#"Codigo"
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFG'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0071																	, ; //XB_DESCRI //"Filial"
	STR0071																	, ; //XB_DESCSPA //"Filial"
	STR0071																	, ; //XB_DESCENG //"Filial"
	'MFG_FILIAL'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFG'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0073																	, ; //XB_DESCRI		#"Codigo"
	STR0073																	, ; //XB_DESCSPA	#"Codigo"
	STR0073																	, ; //XB_DESCENG	#"Codigo"
	'MFG_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFG'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	STR0075																	, ; //XB_DESCRI		#"Descricao"
	STR0075																	, ; //X3_DESCSPA	#"Descricao"
	STR0075																	, ; //X3_DESCENG	#"Descricao"
	'MFG_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFG'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	STR0176																	, ; //XB_DESCRI //"Cod. Bloco"
	STR0176																	, ; //XB_DESCSPA //"Cod. Bloco"
	STR0176																	, ; //XB_DESCENG //"Cod. Bloco"
	'MFG_CODBLO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFG'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'MFG->MFG_CODIGO'														} ) //XB_CONTEM

//
// Consulta MFH
//
aAdd( aSXB, { ;
	'MFH'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	STR0273																	, ; //XB_DESCRI //"Cadastro de Lote"
	STR0273																	, ; //XB_DESCSPA //"Cadastro de Lote"
	STR0273																	, ; //XB_DESCENG //"Cadastro de Lote"
	'MFH'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFH'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0177																	, ; //XB_DESCRI //"Numero Lote"
	STR0177																	, ; //XB_DESCSPA //"Numero Lote"
	STR0177																	, ; //XB_DESCENG //"Numero Lote"
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFH'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0071																	, ; //XB_DESCRI //"Filial"
	STR0071																	, ; //XB_DESCSPA //"Filial"
	STR0071																	, ; //XB_DESCENG //"Filial"
	'MFH_FILIAL'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFH'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0177																	, ; //XB_DESCRI //"Numero Lote"
	STR0177																	, ; //XB_DESCSPA //"Numero Lote"
	STR0177																	, ; //XB_DESCENG //"Numero Lote"
	'MFH_LOTE'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFH'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	STR0075																	, ; //XB_DESCRI		#"Descricao"
	STR0075																	, ; //X3_DESCSPA	#"Descricao"
	STR0075																	, ; //X3_DESCENG	#"Descricao"
	'MFH_DESCRI'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MFH'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'MFH->MFH_LOTE'															} ) //XB_CONTEM

//
// Consulta SB1GEL
//
aAdd( aSXB, { ;
	'SB1GEL'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	STR0274																	, ; //XB_DESCRI //"Produtos Garantia"
	STR0274																	, ; //XB_DESCSPA //"Produtos Garantia"
	STR0274																	, ; //XB_DESCENG //"Produtos Garantia"
	'SB1'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1GEL'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0073																	, ; //XB_DESCRI		#"Codigo"
	STR0073																	, ; //XB_DESCSPA	#"Codigo"
	STR0073																	, ; //XB_DESCENG	#"Codigo"
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1GEL'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	STR0543																, ; //XB_DESCRI	//"Grupo + Codigo"
	STR0543																, ; //XB_DESCSPA	//"Grupo + Codigo"
	STR0543																, ; //XB_DESCENG	//"Grupo + Codigo"
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1GEL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0073																	, ; //XB_DESCRI		#"Codigo"
	STR0073																	, ; //XB_DESCSPA	#"Codigo"
	STR0073																	, ; //XB_DESCENG	#"Codigo"
	'B1_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1GEL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0075																	, ; //XB_DESCRI		#"Descricao"
	STR0075																	, ; //X3_DESCSPA	#"Descricao"
	STR0075																	, ; //X3_DESCENG	#"Descricao"
	'B1_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1GEL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	STR0275																	, ; //XB_DESCRI //"Grupo"
	STR0275																	, ; //XB_DESCSPA //"Grupo"
	STR0275																	, ; //XB_DESCENG //"Grupo"
	'B1_GRUPO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1GEL'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SB1->B1_COD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1GEL'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SB1->B1_TIPO == SuperGetMv("MV_LJTPGAR",,"GE") .OR. (SB1->B1_TIPO == SuperGetMv("MV_LJTPSF",,"SF") .AND. POSICIONE("MG8",2,xFilial("MG8")+SB1->B1_COD,"MG8_TPXPRD") == "1")'} ) //XB_CONTEM

//
// Consulta SB1NGL
//
aAdd( aSXB, { ;
	'SB1NGL'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	STR0276																	, ; //XB_DESCRI //"Produtos nao Garan"
	STR0276																	, ; //XB_DESCSPA //"Produtos nao Garan"
	STR0276																	, ; //XB_DESCENG //"Produtos nao Garan"
	'SB1'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1NGL'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0073																	, ; //XB_DESCRI		#"Codigo"
	STR0073																	, ; //XB_DESCSPA	#"Codigo"
	STR0073																	, ; //XB_DESCENG	#"Codigo"
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1NGL'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	STR0543																, ; //XB_DESCRI	//"Grupo + Codigo"
	STR0543																, ; //XB_DESCSPA	//"Grupo + Codigo"
	STR0543																, ; //XB_DESCENG	//"Grupo + Codigo"
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1NGL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0073																	, ; //XB_DESCRI		#"Codigo"
	STR0073																	, ; //XB_DESCSPA	#"Codigo"
	STR0073																	, ; //XB_DESCENG	#"Codigo"
	'B1_COD'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1NGL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0075																	, ; //XB_DESCRI		#"Descricao"
	STR0075																	, ; //X3_DESCSPA	#"Descricao"
	STR0075																	, ; //X3_DESCENG	#"Descricao"
	'B1_DESC'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1NGL'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	STR0275																	, ; //XB_DESCRI //"Grupo"
	STR0275																	, ; //XB_DESCSPA //"Grupo"
	STR0275																	, ; //XB_DESCENG //"Grupo"
	'B1_GRUPO'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1NGL'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'SB1->B1_COD'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SB1NGL'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'(SB1->B1_TIPO <> SuperGetMv("MV_LJTPGAR",,"GE") .AND. SB1->B1_GARANT == "1") .OR. (SB1->B1_TIPO <> SuperGetMv("MV_LJTPSF",,"SF") .AND. POSICIONE("SB0",1,xFilial("SB0")+SB1->B1_COD,"B0_SERVFIN") == "1")'} ) //XB_CONTEM

//
// Consulta SX3MFE
//
aAdd( aSXB, { ;
	'SX3MFE'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	STR0277																	, ; //XB_DESCRI //"Campos do Sistema"
	STR0277																	, ; //XB_DESCSPA //"Campos do Sistema"
	STR0277																	, ; //XB_DESCENG //"Campos do Sistema"
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SX3MFE'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'LJ870A()'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SX3MFE'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'LJ870B()'																} ) //XB_CONTEM

//
// Consulta SX3MG7
//
aAdd( aSXB, { ;
	'SX3MG7'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	STR0277																	, ; //XB_DESCRI //"Campos do Sistema"
	STR0277																	, ; //XB_DESCSPA //"Campos do Sistema"
	STR0277																	, ; //XB_DESCENG //"Campos do Sistema"
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SX3MG7'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'LJ871BA()'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'SX3MG7'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	'LJ871BB()'																} ) //XB_CONTEM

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
				AutoGrLog( STR0278 + aSXB[nI][1] ) //"Foi incluída a consulta padrão "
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

					cMsg := STR0279 + aSXB[nI][1] + STR0280 + SXB->( FieldName( nJ ) ) + ; //"A consulta padrão "#" está com o "
					" com o conteúdo" + CRLF + ;
					"[" + RTrim( AllToChar( SXB->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;
					", e este é diferente do conteúdo" + CRLF + ;
					"[" + RTrim( AllToChar( aSXB[nI][nJ] ) ) + "]" + CRLF +;
					STR0281 //"Deseja substituir ? "

					If      lTodosSim
						nOpcA := 1
					ElseIf  lTodosNao
						nOpcA := 2
					Else
						nOpcA := Aviso( STR0282, cMsg, { STR0283, STR0284, STR0285, STR0286 }, 3, STR0287 ) //"ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"#"Sim"#"Não"#"Sim p/Todos"#"Não p/Todos"#"Diferença de conteúdo - SXB"
						lTodosSim := ( nOpcA == 3 )
						lTodosNao := ( nOpcA == 4 )

						If lTodosSim
							nOpcA := 1
							lTodosSim := MsgNoYes( STR0288 + CRLF + STR0289 ) //"Foi selecionada a opção de REALIZAR TODAS alterações no SXB e NÃO MOSTRAR mais a tela de aviso."#"Confirma a ação [Sim p/Todos] ?"
						EndIf

						If lTodosNao
							nOpcA := 2
							lTodosNao := MsgNoYes( STR0290 + CRLF + STR0291 ) //"Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SXB que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso."#"Confirma esta ação [Não p/Todos]?"
						EndIf

					EndIf

					If nOpcA == 1
						RecLock( "SXB", .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
						dbCommit()
						MsUnLock()

							If !( aSXB[nI][1] $ cAlias )
								cAlias += aSXB[nI][1] + "/"
								AutoGrLog( STR0292 + aSXB[nI][1] ) //"Foi alterada a consulta padrão "
							EndIf

					EndIf

				EndIf

			Next

		EndIf

	EndIf
	
	oProcess:IncRegua2( STR0293 ) //"Atualizando Consultas Padrões (SXB)..."

Next nI

AutoGrLog( CRLF + STR0067 + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX1
Função de processamento da gravação do SX1 - Perguntas

@author TOTVS Protheus
@since  30/07/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX1()
Local aEstrut   := {}
Local aSX1      := {}
Local aStruDic  := SX1->( dbStruct() )
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTam1     := Len( SX1->X1_GRUPO )
Local nTam2     := Len( SX1->X1_ORDEM )

AutoGrLog( STR0068 + cAlias + CRLF ) //"Ínicio da Atualização"

aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
             "X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
             "X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
             "X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
             "X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
             "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
             "X1_IDFIL"   }

//
// Perguntas LOJA871C
//

aAdd( aSX1, { ;
	'LOJA871C'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	STR0294																	, ; //X1_PERGUNT //"Filial De ?"
	STR0294																	, ; //X1_PERSPA //"Filial De ?"
	STR0294																	, ; //X1_PERENG //"Filial De ?"
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SM0'																	, ; //X1_F3
	''																		, ; //X1_PYME
	'033'																	, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'LOJA871C'																, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	STR0295															, ; //X1_PERGUNT //"Filial Ate ?"
	STR0295															, ; //X1_PERSPA //"Filial Ate ?"
	STR0295															, ; //X1_PERENG //"Filial Ate ?"
	'MV_CH2'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SM0'																	, ; //X1_F3
	''																		, ; //X1_PYME
	'033'																	, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'LOJA871C'																, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	STR0368																	, ; //X1_PERGUNT //"Serviço Financeiro." 
	STR0368																	, ; //X1_PERSPA //"Serviço Financeiro." 
	STR0368																	, ; //X1_PERENG //"Serviço Financeiro." 
	'MV_CH3'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	15																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'NaoVazio() .AND. ExistCpo("MG8",MV_PAR03)'								, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'MG8'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'LOJA871C'																, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	STR0177+'?'																, ; //X1_PERGUNT //"Numero Lote"
	STR0177+'?'																, ; //X1_PERSPA //"Numero Lote"
	STR0177+'?'																, ; //X1_PERENG //"Numero Lote"
	'MV_CH4'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	10																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'NaoVazio() .AND. ExistCpo("MFH",MV_PAR04)'								, ; //X1_VALID
	'MV_PAR04'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'MFH'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

//
// Perguntas LOJA870E
//

aAdd( aSX1, { ;
	'LOJA870E'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	STR0297																	, ; //X1_PERGUNT //"Fechamento?"
	STR0297																	, ; //X1_PERSPA //"Fechamento?"
	STR0297																	, ; //X1_PERENG //"Fechamento?"
	'MV_CH1'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	1																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	STR0298																	, ; //X1_DEF01 //"1=S.Financeiro"
	STR0298																	, ; //X1_DEFSPA1 //"1=S.Financeiro"
	STR0298																	, ; //X1_DEFENG1 //"1=S.Financeiro"
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	STR0299																	, ; //X1_DEF02 //"2=Gar.Estendida"
	STR0299																	, ; //X1_DEFSPA2 //"2=Gar.Estendida"
	STR0299																	, ; //X1_DEFENG2 //"2=Gar.Estendida"
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

//
// Perguntas LOJA870F
//

aAdd( aSX1, { ;
	'LOJA870F'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	STR0300																	, ; //X1_PERGUNT //"Grupo de Filial de?"
	STR0300																	, ; //X1_PERSPA //"Grupo de Filial de?"
	STR0300																	, ; //X1_PERENG //"Grupo de Filial de?"
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'Vazio() .Or. ExistCpo("SAU",MV_PAR01)'									, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SAU'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'LOJA870F'																, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	STR0301																	, ; //X1_PERGUNT //"Grupo de Filial ate?"
	STR0301																	, ; //X1_PERSPA //"Grupo de Filial ate?"
	STR0301																	, ; //X1_PERENG //"Grupo de Filial ate?"
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	3																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'Vazio() .Or. ExistCpo("SAU",MV_PAR02)'									, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SAU'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'LOJA870F'																, ; //X1_GRUPO
	'03'																	, ; //X1_ORDEM
	STR0302																	, ; //X1_PERGUNT //"Filial De ?"
	STR0302																	, ; //X1_PERSPA //"Filial De ?"
	STR0302																	, ; //X1_PERENG //"Filial De ?"
	'MV_CH3'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR03'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SM0'																	, ; //X1_F3
	''																		, ; //X1_PYME
	'033'																	, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'LOJA870F'																, ; //X1_GRUPO
	'04'																	, ; //X1_ORDEM
	STR0303																	, ; //X1_PERGUNT //"Filial Ate ?"
	STR0303																	, ; //X1_PERSPA //"Filial Ate ?"
	STR0303																	, ; //X1_PERENG //"Filial Ate ?"
	'MV_CH4'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	2																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR04'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SM0'																	, ; //X1_F3
	''																		, ; //X1_PYME
	'033'																	, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'LOJA870F'																, ; //X1_GRUPO
	'05'																	, ; //X1_ORDEM
	STR0180+' ?'															, ; //X1_PERGUNT //"Data de venda De"
	STR0180+' ?'															, ; //X1_PERSPA //"Data de venda De"
	STR0180+' ?'															, ; //X1_PERENG //"Data de venda De"
	'MV_CH5'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR05'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'LOJA870F'																, ; //X1_GRUPO
	'06'																	, ; //X1_ORDEM
	STR0182+' ?'															, ; //X1_PERGUNT //"Data de venda Ate"
	STR0182+' ?'															, ; //X1_PERSPA //"Data de venda Ate"
	STR0182+' ?'															, ; //X1_PERENG //"Data de venda Ate"
	'MV_CH6'																, ; //X1_VARIAVL
	'D'																		, ; //X1_TIPO
	8																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR06'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'LOJA870F'																, ; //X1_GRUPO
	'07'																	, ; //X1_ORDEM
	STR0304																	, ; //X1_PERGUNT //"Vendedor De?"
	STR0304																	, ; //X1_PERSPA //"Vendedor De?"
	STR0304																	, ; //X1_PERENG //"Vendedor De?"
	'MV_CH7'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR07'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SA3'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'LOJA870F'																, ; //X1_GRUPO
	'08'																	, ; //X1_ORDEM
	STR0305																	, ; //X1_PERGUNT //"Vendedor Ate?"
	STR0305																	, ; //X1_PERSPA //"Vendedor Ate?"
	STR0305																	, ; //X1_PERENG //"Vendedor Ate?"
	'MV_CH8'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	6																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR08'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'SA3'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'LOJA870F'																, ; //X1_GRUPO
	'09'																	, ; //X1_ORDEM
	STR0306																	, ; //X1_PERGUNT //"Status ?"
	STR0306																	, ; //X1_PERSPA //"Status ?"
	STR0306																	, ; //X1_PERENG //"Status ?"
	'MV_CH9'																, ; //X1_VARIAVL
	'N'																		, ; //X1_TIPO
	1																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	3																		, ; //X1_PRESEL
	'C'																		, ; //X1_GSC
	''																		, ; //X1_VALID
	'MV_PAR09'																, ; //X1_VAR01
	STR0307																	, ; //X1_DEF01 //"Faturado"
	STR0307																	, ; //X1_DEFSPA1 //"Faturado"
	STR0307																	, ; //X1_DEFENG1 //"Faturado"
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	STR0308																	, ; //X1_DEF02 //"Cancelado"
	STR0308																	, ; //X1_DEFSPA2 //"Cancelado"
	STR0308																	, ; //X1_DEFENG2 //"Cancelado"
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	STR0309																	, ; //X1_DEF03 //"Ambos"
	STR0309																	, ; //X1_DEFSPA3 //"Ambos"
	STR0309																	, ; //X1_DEFENG3 //"Ambos"
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	''																		, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

//
// Perguntas LOJA871H
//

aAdd( aSX1, { ;
	'LOJA871H'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	STR0177+'?'																, ; //X1_PERGUNT //"Numero Lote"
	STR0177+'?'																, ; //X1_PERSPA //"Numero Lote"
	STR0177+'?'																, ; //X1_PERENG //"Numero Lote"
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	10																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'NaoVazio() .AND. ExistCpo("MFH",MV_PAR01)'								, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'MFH'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

aAdd( aSX1, { ;
	'LOJA871H'																, ; //X1_GRUPO
	'02'																	, ; //X1_ORDEM
	STR0368																	, ; //X1_PERGUNT //"Serviço Financeiro." 
	STR0368																	, ; //X1_PERSPA //"Serviço Financeiro." 
	STR0368																	, ; //X1_PERENG //"Serviço Financeiro." 
	'MV_CH2'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	15																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'NaoVazio() .AND. ExistCpo("MG8",MV_PAR02)'								, ; //X1_VALID
	'MV_PAR02'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'MG8'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

//
// Perguntas LOJA870I
//

aAdd( aSX1, { ;
	'LOJA870I'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	STR0177+'?'																, ; //X1_PERGUNT //"Numero Lote"
	STR0177+'?'																, ; //X1_PERSPA //"Numero Lote"
	STR0177+'?'																, ; //X1_PERENG //"Numero Lote"
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	10																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'NaoVazio() .AND. ExistCpo("MFH",MV_PAR01)'								, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'MFH'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

//
// Perguntas LOJA871J
//

aAdd( aSX1, { ;
	'LOJA871J'																, ; //X1_GRUPO
	'01'																	, ; //X1_ORDEM
	STR0177+'?'																, ; //X1_PERGUNT //"Numero Lote"
	STR0177+'?'																, ; //X1_PERSPA //"Numero Lote"
	STR0177+'?'																, ; //X1_PERENG //"Numero Lote"
	'MV_CH1'																, ; //X1_VARIAVL
	'C'																		, ; //X1_TIPO
	10																		, ; //X1_TAMANHO
	0																		, ; //X1_DECIMAL
	0																		, ; //X1_PRESEL
	'G'																		, ; //X1_GSC
	'NaoVazio() .AND. ExistCpo("MFH",MV_PAR01)'								, ; //X1_VALID
	'MV_PAR01'																, ; //X1_VAR01
	''																		, ; //X1_DEF01
	''																		, ; //X1_DEFSPA1
	''																		, ; //X1_DEFENG1
	''																		, ; //X1_CNT01
	''																		, ; //X1_VAR02
	''																		, ; //X1_DEF02
	''																		, ; //X1_DEFSPA2
	''																		, ; //X1_DEFENG2
	''																		, ; //X1_CNT02
	''																		, ; //X1_VAR03
	''																		, ; //X1_DEF03
	''																		, ; //X1_DEFSPA3
	''																		, ; //X1_DEFENG3
	''																		, ; //X1_CNT03
	''																		, ; //X1_VAR04
	''																		, ; //X1_DEF04
	''																		, ; //X1_DEFSPA4
	''																		, ; //X1_DEFENG4
	''																		, ; //X1_CNT04
	''																		, ; //X1_VAR05
	''																		, ; //X1_DEF05
	''																		, ; //X1_DEFSPA5
	''																		, ; //X1_DEFENG5
	''																		, ; //X1_CNT05
	'MFH'																	, ; //X1_F3
	''																		, ; //X1_PYME
	''																		, ; //X1_GRPSXG
	''																		, ; //X1_HELP
	''																		, ; //X1_PICTURE
	''																		} ) //X1_IDFIL

//
// Atualizando dicionário
//

nPosPerg:= aScan( aEstrut, "X1_GRUPO"   )
nPosOrd := aScan( aEstrut, "X1_ORDEM"   )
nPosTam := aScan( aEstrut, "X1_TAMANHO" )
nPosSXG := aScan( aEstrut, "X1_GRPSXG"  )

oProcess:SetRegua2( Len( aSX1 ) )

dbSelectArea( "SX1" )
SX1->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX1 )

	//
	// Verifica se o campo faz parte de um grupo e ajusta tamanho
	//
	If !Empty( aSX1[nI][nPosSXG]  )
		SXG->( dbSetOrder( 1 ) )
		If SXG->( MSSeek( aSX1[nI][nPosSXG] ) )
			If aSX1[nI][nPosTam] <> SXG->XG_SIZE
				aSX1[nI][nPosTam] := SXG->XG_SIZE
				AutoGrLog( STR0311 + aSX1[nI][nPosPerg] + " / " + aSX1[nI][nPosOrd] + STR0312 + ; //"O tamanho da pergunta "#" NÃO atualizado e foi mantido em ["
				AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF + ;
				STR0313 + SXG->XG_GRUPO + "]" + CRLF ) //"   por pertencer ao grupo de campos ["
			EndIf
		EndIf
	EndIf

	oProcess:IncRegua2( STR0310 ) //"Atualizando perguntas..."

	If !SX1->( dbSeek( PadR( aSX1[nI][nPosPerg], nTam1 ) + PadR( aSX1[nI][nPosOrd], nTam2 ) ) )
		AutoGrLog( STR0314 + aSX1[nI][nPosPerg] + "/" + aSX1[nI][nPosOrd] ) //"Pergunta Criada. Grupo/Ordem "
		RecLock( "SX1", .T. )
	Else
		AutoGrLog( STR0315 + aSX1[nI][nPosPerg] + "/" + aSX1[nI][nPosOrd] ) //"Pergunta Alterada. Grupo/Ordem "
		RecLock( "SX1", .F. )
	EndIf

	For nJ := 1 To Len( aSX1[nI] )
		If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
			SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aSX1[nI][nJ] ) )
		EndIf
	Next nJ

	MsUnLock()

Next nI

AutoGrLog( CRLF + STR0067 + " SX1" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX5
Função de processamento da gravação do SX5 - Indices

@author TOTVS Protheus
@since  30/07/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX5()
Local aEstrut   := {}
Local aSX5      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamFil   := Len( SX5->X5_FILIAL )

AutoGrLog( STR0068 + " SX5" + CRLF ) //"Ínicio da Atualização"

aEstrut := { "X5_FILIAL", "X5_TABELA", "X5_CHAVE", "X5_DESCRI", "X5_DESCSPA", "X5_DESCENG" }

//
// Tabela 02
//
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'02'																	, ; //X5_TABELA
	'SF'																	, ; //X5_CHAVE
	STR0253																	, ; //X5_DESCRI //"Servico Financeiro"
	STR0253																	, ; //X5_DESCSPA //"Servico Financeiro"
	STR0253																	} ) //X5_DESCENG //"Servico Financeiro"

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX5 ) )

dbSelectArea( "SX5" )
SX5->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX5 )

	oProcess:IncRegua2( STR0316 ) //"Atualizando tabelas..."

	If !SX5->( dbSeek( PadR( aSX5[nI][1], nTamFil ) + aSX5[nI][2] + aSX5[nI][3] ) )
		AutoGrLog( STR0317 + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + "/" + aSX5[nI][3] ) //"Item da tabela criado. Tabela "
		RecLock( "SX5", .T. )
	Else
		AutoGrLog( STR0318 + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + "/" + aSX5[nI][3] ) //"Item da tabela alterado. Tabela "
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

AutoGrLog( CRLF + STR0067 + " SX5" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuHlp
Função de processamento da gravação dos Helps de Campos

@author TOTVS Protheus
@since  30/07/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuHlp()
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

AutoGrLog( STR0068 + " " + STR0319 + CRLF ) //#"Ínicio da Atualização"#"Helps de Campos"


oProcess:IncRegua2( STR0320 ) //"Atualizando Helps de Campos ..."

//
// Helps Tabela MG6
//
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0371 ) //"Código da Filial"
PutHelp( "PMG6_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG6_FILIAL" ) //"Atualizado o Help do campo "
                                                                     
aHlpPor := {}
aAdd( aHlpPor, STR0074 ) //"Codigo Grupo Layout"
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG6_CODIGO", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG6_CODIGO" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0077 ) //"Descricao Grupo de Layout"
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG6_DESCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG6_DESCRI" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0078 ) //"Item"
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG6_ITEM  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG6_ITEM" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0322 ) //"Informe o codigo do layout a ser"
aAdd( aHlpPor, STR0323 ) //"vinculado ao grupo."
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG6_LAYOUT", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG6_LAYOUT" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0082 ) //"Descricao do layout"
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG6_DSCLAY", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG6_DSCLAY" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0508 ) //"Codigo do Erro"
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG6_CODERR", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG6_CODERR" ) //"Atualizado o Help do campo "

//
// Helps Tabela MG7
//
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0371 ) //"Código da Filial"
PutHelp( "PMG7_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG7_FILIAL" ) //"Atualizado o Help do campo "
                                                                     
aHlpPor := {}
aAdd( aHlpPor, STR0083 ) //"Codigo Regra Cliente"
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG7_CODIGO", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG7_CODIGO" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0084 ) //"Descricao Regra Cliente"
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG7_DESCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG7_DESCRI" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0078 ) //Item
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG7_ITEM  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG7_ITEM" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0324 ) //"Informe o campo que deseja ser validado"
aAdd( aHlpPor, STR0325 ) //"no momento da venda. O campo informado"
aAdd( aHlpPor, STR0326 ) //"também será validado o seu preenchimento"
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG7_CAMPO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG7_CAMPO" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0327 ) //"Informe a formula que pode ser executada"
aAdd( aHlpPor, STR0328 ) //"para validação do campo."
aAdd( aHlpPor, STR0329 ) //"O retorno da fórmula deve ser lógico."
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG7_FORMUL", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG7_FORMUL" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0330 ) //"Informe a mensagem padrão a ser"
aAdd( aHlpPor, STR0331 ) //"apresentada caso houver o bloqueio."
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG7_MSGPD ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG7_MSGPD" ) //"Atualizado o Help do campo "

//
// Helps Tabela MG8
//
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0371 ) //"Código da Filial"
PutHelp( "PMG8_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG8_FILIAL" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0548 ) //"Código do Serviço Financeiro"
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG8_CODIGO", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG8_CODIGO" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0506 ) //"Descricao do Serviço Financeiro"
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG8_DESCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG8_DESCRI" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0332 ) //"Informe a data inicial de vigencia do"
aAdd( aHlpPor, STR0333 ) //"produto serviço."
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG8_INIVIG", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG8_INIVIG" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0334 ) //"Informe a data final de vigencia do"
aAdd( aHlpPor, STR0335 ) //"produto serviço."
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG8_FIMVIG", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG8_FIMVIG" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0336 ) //"Informe o codigo do grupo de layout."
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG8_GRPLAY", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG8_GRPLAY" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0337 ) //"Informe a Administradora financeira do"
aAdd( aHlpPor, STR0338 ) //"produto serviço."
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG8_ADMIN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG8_ADMIN" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0339 ) //"Codigo do produto na SB1."
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG8_PRDSB1", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG8_PRDSB1" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0340 ) //"Informe o codigo da natureza do titulo"
aAdd( aHlpPor, STR0341 ) //"provisório, que será gerado apos a venda"
aAdd( aHlpPor, STR0342 ) //"de um serviço. Tabela(SED)."
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG8_NATURE", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG8_NATURE" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0343 ) //"Informe o Prefixo do titulo."
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG8_PREFIX", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG8_PREFIX" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0344 ) //"Informe o produto Prestação de serviço"
aAdd( aHlpPor, STR0345 ) //"que será usado no momento do fechamento"
aAdd( aHlpPor, STR0346 ) //"da Prestação de Serviço, para que seja"
aAdd( aHlpPor, STR0347 ) //"feito um pedido de venda em nome da Adm."
aAdd( aHlpPor, STR0348 ) //"Financeira ( Prestador do serviço )."
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG8_PRDSF ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG8_PRDSF" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0349 ) //"Informe a quantidade em meses do contrato"
aAdd( aHlpPor, STR0350 ) //"de prestação de serviço."
aAdd( aHlpPor, STR0350 ) //"Ex:  12 ( contrato 1 ano )"
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG8_MESSF", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG8_MESSF" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0352 ) //"Informe o Script que será impresso o"
aAdd( aHlpPor, STR0353 ) //"termo de adesão do serviço financeiro."
aAdd( aHlpPor, STR0354 ) //"Caso o campo seja vazio será impresso o"
aAdd( aHlpPor, STR0355 ) //"SCRIPT PADRÃO TOTVS ao final da venda"
aAdd( aHlpPor, STR0356 ) //"assistida."
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG8_RDMAKE", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG8_RDMAKE" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0357 ) //"Tipo de precificação do serviço:"
aAdd( aHlpPor, STR0358 ) //"1=Faixa de preço"
aAdd( aHlpPor, STR0359 ) //"2=Fixo ( O preço fixo é informado no"
aAdd( aHlpPor, STR0360 ) //"cadsatro de produto )."
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG8_TPPREC", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG8_TPPREC" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0361 ) //"Informe o tipo de saida para o pedido de"
aAdd( aHlpPor, STR0362 ) //"venda que será gerado ao final do"
aAdd( aHlpPor, STR0363 ) //"fechamento do serviço financeiro."
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG8_TES   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG8_TES" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0364 ) //"Informe o codigo da Regra do cliente, "
aAdd( aHlpPor, STR0365 ) //"para que seja validado no momento da "
aAdd( aHlpPor, STR0366 ) //"venda."
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG8_REGRA ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG8_REGRA" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0369 ) //"Informe o tipo de saida para o produto "
aAdd( aHlpPor, STR0368 ) //"Serviço Financeiro."
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG8_TESSB1   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG8_TESSB1" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0374 ) //"Define se o Serviço Financeiro poderá "
aAdd( aHlpPor, STR0375 ) //"ser vinculado a algum Produto de Venda "
aAdd( aHlpPor, STR0369 ) //"ou será vendido avulso. "
aAdd( aHlpPor, STR0370 ) //"Sim = Vinculado; Nao = Avulso"
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG8_TPXPRD   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG8_TPXPRD" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0518 ) //"Descrição do produto Serviço Financeiro."
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG8_DCRSB1   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG8_DCRSB1" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0519 ) //"Descrição do produto Prestação de Serviço."
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG8_DCRSF    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG8_DCRSF " ) //"Atualizado o Help do campo "

//
// Helps Tabela MG9
//
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0371 ) //"Código da Filial"
PutHelp( "PMG9_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG9_FILIAL" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0509 ) //"Código da chave de registro."
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG9_CODIGO", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG9_CODIGO" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0510 ) //"Filial de origem."
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG9_FILORI", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG9_FILORI" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0511 ) //"Número do Orçamento."
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG9_NUM", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG9_NUM" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0512 ) //"Item do Orçamento."
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG9_ITEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG9_ITEM" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0513 ) //"Código do Produto."
aHlpEng := {}
aHlpSpa := {}

PutHelp( "PMG9_PRODUT", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MG9_PRODUTO" ) //"Atualizado o Help do campo "

//
// Helps Tabela MBF
//
aHlpPor := {}
aAdd( aHlpPor, STR0371 ) //"Código da Filial"
aHlpEng := {}
aAdd( aHlpEng, STR0371 ) //"Código da Filial"
aHlpSpa := {}
aAdd( aHlpSpa, STR0371 ) //"Código da Filial"

PutHelp( "PMBF_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MBF_FILIAL" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0372 ) //"Informar o código de produto do tipo"
aAdd( aHlpPor, STR0373 ) //"garantia ou servico financeiro"
aHlpEng := {}
aAdd( aHlpEng, STR0372 ) //"Informar o código de produto do tipo"
aAdd( aHlpEng, STR0373 ) //"garantia ou servico financeiro"
aHlpSpa := {}
aAdd( aHlpSpa, STR0372 ) //"Informar o código de produto do tipo"
aAdd( aHlpSpa, STR0373 ) //"garantia ou servico financeiro"

PutHelp( "PMBF_PRDGAR", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MBF_PRDGAR" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0376 ) //"Exibição da descrição do produto do tipo"
aAdd( aHlpPor, STR0373 ) //"garantia ou servico financeiro"
aHlpEng := {}
aAdd( aHlpEng, STR0376 ) //"Exibição da descrição do produto do tipo"
aAdd( aHlpEng, STR0373 ) //"garantia ou servico financeiro"
aHlpSpa := {}
aAdd( aHlpSpa, STR0376 ) //"Exibição da descrição do produto do tipo"
aAdd( aHlpSpa, STR0373 ) //"garantia ou servico financeiro"

PutHelp( "PMBF_DESGAR", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MBF_DESGAR" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0377 ) //"Informar o código do produto para o qual"
aAdd( aHlpPor, STR0378 ) //"a faixa é válida"
aHlpEng := {}
aAdd( aHlpEng, STR0377 ) //"Informar o código do produto para o qual"
aAdd( aHlpEng, STR0378 ) //"a faixa é válida"
aHlpSpa := {}
aAdd( aHlpSpa, STR0377 ) //"Informar o código do produto para o qual"
aAdd( aHlpSpa, STR0378 ) //"a faixa é válida"

PutHelp( "PMBF_PRODPR", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MBF_PRODPR" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0379 ) //"Exibe a descrição do produto associado a"
aAdd( aHlpPor, STR0380 ) //"faixa de preço"
aHlpEng := {}
aAdd( aHlpEng, STR0379 ) //"Exibe a descrição do produto associado a"
aAdd( aHlpEng, STR0380 ) //"faixa de preço"
aHlpSpa := {}
aAdd( aHlpSpa, STR0379 ) //"Exibe a descrição do produto associado a"
aAdd( aHlpSpa, STR0380 ) //"faixa de preço"

PutHelp( "PMBF_DESPRD", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MBF_DESPRD" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0381 ) //"Informar o grupo do produto para o qual"
aAdd( aHlpPor, STR0382 ) //"a faixa é válida"
aHlpEng := {}
aAdd( aHlpEng, STR0381 ) //"Informar o grupo do produto para o qual"
aAdd( aHlpEng, STR0382 ) //"a faixa é válida"
aHlpSpa := {}
aAdd( aHlpSpa, STR0381 ) //"Informar o grupo do produto para o qual"
aAdd( aHlpSpa, STR0382 ) //"a faixa é válida"

PutHelp( "PMBF_GRUPO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MBF_GRUPO" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0383 ) //"Informe a descrição do grupo associado à"
aAdd( aHlpPor, STR0380 ) //"faixa de preço"
aHlpEng := {}
aAdd( aHlpEng, STR0383 ) //"Informe a descrição do grupo associado à"
aAdd( aHlpEng, STR0380 ) //"faixa de preço"
aHlpSpa := {}
aAdd( aHlpSpa, STR0383 ) //"Informe a descrição do grupo associado à"
aAdd( aHlpSpa, STR0380 ) //"faixa de preço"

PutHelp( "PMBF_DESGR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MBF_DESGR" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0384 ) //"Informar o codigo da faixa de preço"
aHlpEng := {}
aAdd( aHlpEng, STR0384 ) //"Informar o codigo da faixa de preço"
aHlpSpa := {}
aAdd( aHlpSpa, STR0384 ) //"Informar o codigo da faixa de preço"

PutHelp( "PMBF_CODIGO", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MBF_CODIGO" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp(STR0385) //"Informe a data inicial da vigencia da Faixa de Preço"
PutHelp( "PMBF_DTINI", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MBF_DTINI" ) //"Atualizado o Help do campo "
   
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0386 ) //"Informe a data final da vigencia da Faixa de Preço"
PutHelp( "PMBF_DTFIM", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MBF_DTFIM" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0515 ) //"Informar o Tipo de Precificação"
aHlpEng := {}
aAdd( aHlpEng, STR0515 ) //"Informar o Tipo de Precificação"
aHlpSpa := {}
aAdd( aHlpSpa, STR0515 ) //"Informar o Tipo de Precificação"

PutHelp( "PMBF_TPPREC", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MBF_TPPREC" ) //"Atualizado o Help do campo "

//
// Helps Tabela MBL
//
aHlpPor := {}
aAdd( aHlpPor, STR0387 ) //"Codigo da Filial no Sistema."
aHlpEng := {}
aAdd( aHlpEng, STR0387 ) //"Codigo da Filial no Sistema."
aHlpSpa := {}
aAdd( aHlpSpa, STR0387 ) //"Codigo da Filial no Sistema."

PutHelp( "PMBL_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MBL_FILIAL" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0388 ) //"Numero do Orcamento (utilizado na "
aAdd( aHlpPor, STR0389 ) //"Integracao com SIAC-Itautec)."
aHlpEng := {}
aAdd( aHlpEng, STR0388 ) //"Numero do Orcamento (utilizado na "
aAdd( aHlpEng, STR0389 ) //"Integracao com SIAC-Itautec)."
aHlpSpa := {}
aAdd( aHlpSpa, STR0388 ) //"Numero do Orcamento (utilizado na "
aAdd( aHlpSpa, STR0389 ) //"Integracao com SIAC-Itautec)."

PutHelp( "PMBL_NUM   ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MBL_NUM" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0390 ) //"Item do Orcamento. Utilizado na "
aAdd( aHlpPor, STR0391 ) //"Integração com Sistema SIAC-Itautec."
aHlpEng := {}
aAdd( aHlpEng, STR0390 ) //"Item do Orcamento. Utilizado na "
aAdd( aHlpEng, STR0391 ) //"Integração com Sistema SIAC-Itautec."
aHlpSpa := {}
aAdd( aHlpSpa, STR0390 ) //"Item do Orcamento. Utilizado na "
aAdd( aHlpSpa, STR0391 ) //"Integração com Sistema SIAC-Itautec."

PutHelp( "PMBL_ITEM  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MBL_ITEM" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0392 ) //"Codigo do Produto. Utilizado na"
aAdd( aHlpPor, STR0391 ) //"Integração com Sistema SIAC-Itautec."
aHlpEng := {}
aAdd( aHlpEng, STR0392 ) //"Codigo do Produto. Utilizado na"
aAdd( aHlpEng, STR0391 ) //"Integração com Sistema SIAC-Itautec."
aHlpSpa := {}
aAdd( aHlpSpa, STR0392 ) //"Codigo do Produto. Utilizado na"
aAdd( aHlpSpa, STR0391 ) //"Integração com Sistema SIAC-Itautec."

PutHelp( "PMBL_PRODUT", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MBL_PRODUT" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0384 ) //"Informar o codigo da faixa de preço"

PutHelp( "PMBL_CODIGO", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MBL_CODIGO" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0393 ) //"Informar a faixa inicial para o valor da "
aAdd( aHlpPor, STR0394 ) //"garantia estendida ou servico financeiro"
aHlpEng := {}
aAdd( aHlpEng, STR0393 ) //"Informar a faixa inicial para o valor da "
aAdd( aHlpEng, STR0394 ) //"garantia estendida ou servico financeiro"
aHlpSpa := {}
aAdd( aHlpSpa, STR0393 ) //"Informar a faixa inicial para o valor da "
aAdd( aHlpSpa, STR0394 ) //"garantia estendida ou servico financeiro"

PutHelp( "PMBL_VLINI ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MBL_VLINI" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0395 ) //"Informar a faixa final para o valor da "
aAdd( aHlpPor, STR0396 ) //"garantia estendida ou servico financeiro"
aHlpEng := {}
aAdd( aHlpEng, STR0395 ) //"Informar a faixa final para o valor da "
aAdd( aHlpEng, STR0396 ) //"garantia estendida ou servico financeiro"
aHlpSpa := {}
aAdd( aHlpSpa, STR0395 ) //"Informar a faixa final para o valor da "
aAdd( aHlpSpa, STR0396 ) //"garantia estendida ou servico financeiro"

PutHelp( "PMBL_VLFIM ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MBL_VLFIM" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0397 ) //"Informar o valor da garantia estendida"
aAdd( aHlpPor, STR0398 ) //"ou servico financeiro"
aHlpEng := {}
aAdd( aHlpEng, STR0397 ) //"Informar o valor da garantia estendida"
aAdd( aHlpEng, STR0398 ) //"ou servico financeiro"
aHlpSpa := {}
aAdd( aHlpSpa, STR0397 ) //"Informar o valor da garantia estendida"
aAdd( aHlpSpa, STR0398 ) //"ou servico financeiro"

PutHelp( "PMBL_VALOR ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MBL_VALOR" ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0399 ) //"Informar o custo da garantia estendida "
aAdd( aHlpPor, STR0400 ) //"ou servico financeiro"
aHlpEng := {}
aAdd( aHlpEng, STR0399 ) //"Informar o custo da garantia estendida "
aAdd( aHlpEng, STR0400 ) //"ou servico financeiro"
aHlpSpa := {}
aAdd( aHlpSpa, STR0399 ) //"Informar o custo da garantia estendida "
aAdd( aHlpSpa, STR0400 ) //"ou servico financeiro"

PutHelp( "PMBL_CUSTO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MBL_CUSTO" ) //"Atualizado o Help do campo "

//
// Helps Tabela MFE
// 
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0072 ) //"Filial do Sistema"
PutHelp( "PMFE_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFE_FILIAL" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0401 ) //"Descrição da linha."
PutHelp( "PMFE_DESCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFE_DESCRI" )    //"Atualizado o Help do campo "
        
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0402 ) //"Informe o tipo do cadastro : 1 = Cabeçalho ; 2 = Registro ; 3 = Rodapé."
PutHelp( "PMFE_TIPO", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFE_TIPO" )          //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0403 ) //"Codigo sequencial do cadastro."
PutHelp( "PMFE_CODIGO", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFE_CODIGO" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0404 ) //"Caracter delimitador para gerar o arquivo texto."
PutHelp( "PMFE_CARACT", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFE_CARACT" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0152 ) //"Item da linha"
PutHelp( "PMFE_ITEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFE_ITEM" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0153 ) //"Coluna Inicial"
PutHelp( "PMFE_COLINI", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFE_COLINI" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0155 ) //"Coluna Final"
PutHelp( "PMFE_COLFIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFE_COLFIN" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0405 ) //"Informe a tabela que deseja visualizar no Campo MFE_CAMPO"
PutHelp( "PMFE_ALIAS", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFE_ALIAS" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0406 ) //"Informe o Campo que irá ser extraído a informação para o arquivo texto."
PutHelp( "PMFE_CAMPO", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFE_CAMPO" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0407 ) //"Campo Chave para o arquivo texto. Obrigatório informar para o cadatros do tipo registro, apenas um campo é chave no cadastro de linhas do tipo registro."
PutHelp( "PMFE_CHAVE ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFE_CHAVE" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0408 ) //"Chave Retorno do arquivo texto." 
PutHelp( "PMFE_IDERRO", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFE_IDERRO" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0409 ) //"Caracter separador de retorno do arquivo texto."
PutHelp( "PMFE_RETSEP", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFE_RETSEP" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0410 ) //"Descrição do campo da linha"
PutHelp( "PMFE_DCRCPO", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFE_DCRCPO" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0411 ) //"Campo Formula, é possivel efetuar formulas Protheus e chamadas de Funções."
PutHelp( "PMFE_FORMUL", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFE_FORMUL" ) //"Atualizado o Help do campo "

//
// Helps Tabela MFF
//   
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0072 ) //"Filial do Sistema"
PutHelp( "PMFF_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFF_FILIAL" ) //"Atualizado o Help do campo "
         
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0412 ) //"Codigo sequencial do cadastro."
PutHelp( "PMFF_CODIGO", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFF_CODIGO" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0413 ) //"Descrição do bloco."
PutHelp( "PMFF_DESCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFF_DESCRI" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0414 ) //"Informar a Linha cadastrada como CABEÇALHO ."
PutHelp( "PMFF_CABECA", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFF_CABECA" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0415 ) //"Informar a Linha cadastrada como REGISTRO ."
PutHelp( "PMFF_REGIST", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFF_REGIST" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0416 ) //"Informar a Linha cadastrada como RODAPÉ ."
PutHelp( "PMFF_RODAPE", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFF_RODAPE" ) //"Atualizado o Help do campo "

//
// Helps Tabela MFG
// 
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0072 ) //"Filial do Sistema"
PutHelp( "PMFG_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFG_FILIAL" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0403 ) //"Codigo sequencial do cadastro."
PutHelp( "PMFG_CODIGO", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFG_CODIGO" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0417 ) //"Descrição do Layout."
PutHelp( "PMFG_DESCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFG_DESCRI" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0418 ) //"Codigo do bloco que será vinculado ao layout."
PutHelp( "PMFG_CODBLO", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFG_CODBLO" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0516 ) //"Tipo de Layout."
PutHelp( "PMFG_TIPLAY", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFG_TIPLAY" ) //"Atualizado o Help do campo "

//
// Helps Tabela MFH
//
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0072 ) //"Filial do Sistema"
PutHelp( "PMFH_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFH_FILIAL" ) //"Atualizado o Help do campo "
                 
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0403 ) //"Codigo sequencial do cadastro."
PutHelp( "PMFH_LOTE", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFH_LOTE" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0419 ) //"Descrição do Lote."
PutHelp( "PMFH_DESCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFH_DESCRI" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0420 ) //"Data Inicial do Lote para processamento do arquivo."
PutHelp( "PMFH_DTINI", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFH_DTINI" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0421 ) //"Data Final do Lote para processamento do arquivo."
PutHelp( "PMFH_DTFIM", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFH_DTFIM" ) //"Atualizado o Help do campo "

//      
// Helps Tabela MFI
//
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0072 ) //"Filial do Sistema"
PutHelp( "PMFI_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_FILIAL" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0173 ) //"Codigo do Registro""
PutHelp( "PMFI_CODIGO", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_CODIGO" ) //"Atualizado o Help do campo "
         
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0422 ) //"Filial de Origem da venda"
PutHelp( "PMFI_FILORI", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_FILORI" ) //"Atualizado o Help do campo "
                                               
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0423 ) //"Numero do orçamento"
PutHelp( "PMFI_NUM", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_NUM" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0424 ) //"Item do orçamento"
PutHelp( "PMFI_ITEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_ITEM" ) //"Atualizado o Help do campo "
                                                                 
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0425 ) //"Produto do orçamento"
PutHelp( "PMFI_PRODUT", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_PRODUT" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0426 ) //"Descrição do produto"
PutHelp( "PMFI_DESCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_DESCRI" ) //"Atualizado o Help do campo "
                               
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0427 ) //"Quantidade Vendida"
PutHelp( "PMFI_QUANT", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_QUANT" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0428 ) //"Valor unitario do produto"
PutHelp( "PMFI_VRUNIT", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_VRUNIT" ) //"Atualizado o Help do campo "
                
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0190 ) //"Valor do item"
PutHelp( "PMFI_VLRITE", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_VLRITE" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0429 ) //"Valor total alterado da garantia estendida."
PutHelp( "PMFI_VALALT", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_VALALT" ) //"Atualizado o Help do campo "
                                
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0430 ) //"Codigo do produto garantia"
PutHelp( "PMFI_GARANT", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_GARANT" ) //"Atualizado o Help do campo "
                         
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0431 ) //"Cliente do orçamento"
PutHelp( "PMFI_CLIENT", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_CLIENT" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0432 ) //"Loja Cliente do orçamento"
PutHelp( "PMFI_LOJA", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_LOJA" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0199+" "+STR0200 ) //"Status da garantia"#"01=Enviado;02=Ok;03=ErroVend.;04=Pendente;05=Env.Canc.;06=Ok Canc.;07=ErroCanc;08=Pend.Canc"
PutHelp( "PMFI_SITGAR", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_SITGAR" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0433 ) //"Numero do lote gerado"
PutHelp( "PMFI_NUMLOT", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_NUMLOT" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0434 ) //"Numero de serie do produto"
PutHelp( "PMFI_NSERIE", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_NSERIE" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0435 ) //"Numero do documento"
PutHelp( "PMFI_DOC", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_DOC" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0436 ) //"Numero de serie do documento"
PutHelp( "PMFI_SERIE", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_SERIE" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0437 ) //"Data de emissao do orçamento"
PutHelp( "PMFI_EMISSA", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_EMISSA" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0439 ) //"Data inicial de vigencia da garantia fabrica/estendida"
PutHelp( "PMFI_DTVIGE", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_DTVIGE" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0440 ) //"Data final de vigencia da garantia fabrica/estendida"
PutHelp( "PMFI_FIMVIG", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_FIMVIG" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0441 ) //"Data de emissao do lote."
PutHelp( "PMFI_DTLOTE", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_DTLOTE" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0442 ) //"Condição de pagamento."
PutHelp( "PMFI_COND", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_COND" ) //"Atualizado o Help do campo "
                                                                     
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0443 ) //"Tipo do titulo provisorio financeiro"
PutHelp( "PMFI_TIPO", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_TIPO" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0444 ) //"Parcela do titulo provisorio financeiro"
PutHelp( "PMFI_PARCEL", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_PARCEL" ) //"Atualizado o Help do campo "
                                       
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0445 ) //"Titulo do provisorio financeiro"
PutHelp( "PMFI_TITULO", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_TITULO" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0446 ) //"Prefixo do titulo do provisorio financeiro"
PutHelp( "PMFI_PREFIX", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_PREFIX" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0447 ) //"Quantidade de dias da garantia"
PutHelp( "PMFI_DIAGAR", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_DIAGAR" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0097 ) //"Administradora financeira"
PutHelp( "PMFI_ADMIN", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_ADMIN" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0448 ) //"Pedido de Venda serviço faturamento"
PutHelp( "PMFI_PEDIDO", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_PEDIDO" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0230 ) //"Custo da garantia"
PutHelp( "PMFI_CUSTO", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_CUSTO" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0449 ) //"Codigo do produto seguradora"
PutHelp( "PMFI_CODINT", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_CODINT" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0234 ) //"Codigo do Fornecedor"
PutHelp( "PMFI_FORNEC", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_FORNEC" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0450 ) //"Codigo da loja fornecedor"
PutHelp( "PMFI_LJFORN", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_LJFORN" ) //"Atualizado o Help do campo "
                                          
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0238 ) //"Codigo do Vendedor"
PutHelp( "PMFI_VEND", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_VEND" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0451 ) //"Erro Arquivo texto retornado pela administradora financeira."
PutHelp( "PMFI_ERRO  ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_ERRO" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0452) //"Descricao do Produto que foi vendido." 
PutHelp( "PMFI_DESCPR", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_DESCPR" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0453 ) //"Origem do registro"
PutHelp( "PMFI_ORIGEM", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_ORIGEM" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0517 ) //"Codigo da Chave"
PutHelp( "PMFI_CHAVE", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFI_CHAVE" ) //"Atualizado o Help do campo "

//
// Helps Tabela MFO
//         
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0072 ) //"Filial do Sistema"
PutHelp( "PMFO_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFO_FILIAL" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0438 ) //"Codigo do erro."
PutHelp( "PMFO_CODIGO", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFO_CODIGO" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0454 ) //"Descrição do erro."
PutHelp( "PMFO_DESCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "MFO_DESCRI" ) //"Atualizado o Help do campo "

//
// Helps Tabela SAE
//
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0455 ) //"Codigo do Layout de retorno do arquivo texto."
PutHelp( "PAE_LAYIMP ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "AE_LAYIMP" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0455 ) //"Codigo do Layout de retorno do arquivo texto."
PutHelp( "PAE_LAYOUT ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "AE_LAYOUT" ) //"Atualizado o Help do campo "

//
// Helps Tabela SB0
//
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0456 ) //"Define se produto poderá ser vinculado a Serviços Financeiros."
PutHelp( "B0_SERVFIN ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "B0_SERVIN" ) //"Atualizado o Help do campo "

//
// Helps Tabela SLR
//
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0457 ) //"Item de Cobertura do Serviço Financeiro"
PutHelp( "PLR_ITEMCOB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "LR_ITEMCOB" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0458 ) //"Produto de Cobertura do Serviço Financeiro"
PutHelp( "PLR_PRDCOBE ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "LR_PRDCOBE" ) //"Atualizado o Help do campo "

//
// Helps Tabela SL2
//
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0457 ) //"Item de Cobertura do Serviço Financeiro"
PutHelp( "PL2_ITEMCOB ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "L2_ITEMCOB" ) //"Atualizado o Help do campo "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0458 ) //"Produto de Cobertura do Serviço Financeiro"
PutHelp( "PL2_PRDCOBE ", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0321 + "L2_PRDCOBE" ) //"Atualizado o Help do campo "

AutoGrLog( CRLF + STR0067 + " " + STR0319 + CRLF + Replicate( "-", 128 ) + CRLF ) //#"Final da Atualização" ##"Helps de Campos"

Return {}


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuHlpX1
Função de processamento da gravação dos Helps de Perguntas

@author TOTVS Protheus
@since  30/07/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuHlpX1()
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

AutoGrLog( STR0068 + " " + STR0459 + CRLF ) //#"Ínicio da Atualização" ##"Helps de Perguntas"


oProcess:IncRegua2( STR0461 ) //"Atualizando Helps de Perguntas ..."

//
// Helps Perguntas LOJA870E
//
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0460 ) //"Tipo de Fechamento"
PutHelp( "P.LOJA870E01.", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0461 + "LOJA870E01" ) //"Atualizado o Help de Perguntas "

//
// Helps Perguntas LOJA871C
//
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0462 ) //"Informe Filial inicial."
PutHelp( "P.LOJA871C01.", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0461 + "LOJA871C01" ) //"Atualizado o Help de Perguntas "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0463 ) //"Informe Filial final."
PutHelp( "P.LOJA871C02.", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0461 + "LOJA871C02" ) //"Atualizado o Help de Perguntas "
                 
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0464 ) //"Informe o serviço financeiro"
PutHelp( "P.LOJA871C03.", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0461 + "LOJA871C03" ) //"Atualizado o Help de Perguntas "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0465 ) //"Informe o numero do lote."
PutHelp( "P.LOJA871C04.", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0461 + "LOJA871C04" ) //"Atualizado o Help de Perguntas "

//
// Helps Perguntas LOJA870F
//
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0466 ) //"Informe o Grupo de Filial inicial"
PutHelp( "P.LOJA870F01.", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0461 + "LOJA870F01" ) //"Atualizado o Help de Perguntas "


aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0467 ) //"Informe o Grupo de Filial final"
PutHelp( "P.LOJA870F02.", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0461 + "LOJA870F02" ) //"Atualizado o Help de Perguntas "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0462 )
PutHelp( "P.LOJA870F03.", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0461 + "LOJA870F03" ) //"Atualizado o Help de Perguntas "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0463 ) //"Informe Filial final."
PutHelp( "P.LOJA870F04.", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0461 + "LOJA870F04" ) //"Atualizado o Help de Perguntas "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0468 ) //"Informe Periodo de venda inicial."
PutHelp( "P.LOJA870F05.", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0461 + "LOJA870F05" ) //"Atualizado o Help de Perguntas "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0469 ) //"Informe Periodo de venda final."
PutHelp( "P.LOJA870F06.", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0461 + "LOJA870F06" ) //"Atualizado o Help de Perguntas "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0470 ) //"Informe o vendedor inicial."
PutHelp( "P.LOJA870F07.", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0461 + "LOJA870F07" ) //"Atualizado o Help de Perguntas "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0471 ) //"Informe o vendedor Final."
PutHelp( "P.LOJA870F08.", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0461 + "LOJA870F08" ) //"Atualizado o Help de Perguntas "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0472 ) //"Informar qual status deseja visualizar 1= Faturado;2=Cancelado;3=Ambos"
PutHelp( "P.LOJA870F09.", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0461 + "LOJA870F09" ) //"Atualizado o Help de Perguntas "

//
// Helps Perguntas LOJA871H
//
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0465 ) //"Informe o numero do lote."
PutHelp( "P.LOJA871H01.", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0461 + "LOJA871H01" ) //"Atualizado o Help de Perguntas "

aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0464 ) //"Informe o Serviço Financeiro"
PutHelp( "P.LOJA871H02.", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0461 + "LOJA871H02" ) //"Atualizado o Help de Perguntas "

//
// Helps Perguntas LOJA870I
//
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0465 ) ////"Informe o numero do lote."
PutHelp( "P.LOJA870I01.", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0461 + "LOJA870I01" ) //"Atualizado o Help de Perguntas "

//
// Helps Perguntas LOJA871J
//
aHlpPor := aHelpEng := aHelpSpa:= FormataHelp( STR0465 ) ////"Informe o numero do lote."
PutHelp( "P.LOJA871J01.", aHlpPor, aHlpEng, aHlpSpa, .T. )
AutoGrLog( STR0461 + "LOJA871J01" ) //"Atualizado o Help de Perguntas "

AutoGrLog( CRLF + STR0067 + " " + STR0459 + CRLF + Replicate( "-", 128 ) + CRLF ) //#"Final da Atualização" ##"Helps de Perguntas"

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
Local   aRet      := {}
Local   aSalvAmb  := GetArea()
Local   aSalvSM0  := {}
Local   aVetor    := {}
Local   cMascEmp  := "??"
Local   cVar      := ""
Local   lChk      := .F.
Local   lOk       := .F.
Local   lTeveMarc := .F.
Local   oNo       := LoadBitmap( GetResources(), "LBNO" )
Local   oOk       := LoadBitmap( GetResources(), "LBOK" )
Local   oDlg, oChkMar, oLbx, oMascEmp, oSay
Local   oButDMar, oButInv, oButMarc, oButOk, oButCanc

Local   aMarcadas := {}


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

Define MSDialog  oDlg Title "" From 0, 0 To 280, 395 Pixel

oDlg:cToolTip := STR0473 //"Tela para Múltiplas Seleções de Empresas/Filiais"

oDlg:cTitle   := STR0474 //"Selecione a(s) Empresa(s) para Atualização"

@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", STR0475 Size 178, 095 Of oDlg Pixel //"Empresa"
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt STR0476 Message STR0477 + CRLF + STR0476 Size 40, 007 Pixel Of oDlg; //#"Todos" ##"Marca / Desmarca"
on Click MarcaTodos( lChk, @aVetor, oLbx )

// Marca/Desmarca por mascara
@ 113, 51 Say   oSay Prompt STR0475 Size  40, 08 Of oDlg Pixel //"Empresa"
@ 112, 80 MSGet oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message STR0478  Of oDlg //"Máscara Empresa ( ?? )"
oSay:cToolTip := oMascEmp:cToolTip

@ 128, 10 Button oButInv    Prompt STR0479  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Inverter"
Message STR0480 Of oDlg //"Inverter Seleção"
oButInv:SetCss( CSSBOTAO )
@ 128, 50 Button oButMarc   Prompt STR0481    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Marcar"
Message STR0482 + CRLF + STR0483    Of oDlg //#"Marcar usando" ##"máscara ( ?? )"
oButMarc:SetCss( CSSBOTAO )
@ 128, 80 Button oButDMar   Prompt STR0484 Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Desmarcar"
Message STR0485 + CRLF + STR0483 Of oDlg //#"Desmarcar usando" ##"máscara ( ?? )"
oButDMar:SetCss( CSSBOTAO )
@ 112, 157  Button oButOk   Prompt STR0486  Size 32, 12 Pixel Action (  RetSelecao( @aRet, aVetor ), oDlg:End()  ) ; //"Processar"
Message STR0487 + CRLF + STR0488 Of oDlg //#"Confirma a seleção e efetua" ##"o processamento"
oButOk:SetCss( CSSBOTAO )
@ 128, 157  Button oButCanc Prompt STR0489   Size 32, 12 Pixel Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) ; //"Cancelar"
Message STR0490 + CRLF + STR0491 Of oDlg //#"Cancela o processamento" ##"e abandona a aplicação"
oButCanc:SetCss( CSSBOTAO )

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
@since  30/07/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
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
	MsgStop( STR0492 + ; //"Não foi possível a abertura da tabela "
	IIf( lShared, STR0493, STR0494 ), STR0043 ) //#"de empresas (SM0)." ##"de empresas (SM0) de forma exclusiva." ###"ATENÇÃO"
EndIf

Return lOpen


//--------------------------------------------------------------------
/*/{Protheus.doc} LeLog
Função de leitura do LOG gerado com limitacao de string

@author TOTVS Protheus
@since  30/07/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function LeLog()
Local cRet  := ""
Local cFile := NomeAutoLog()
Local cAux  := ""

FT_FUSE( cFile )
FT_FGOTOP()

While !FT_FEOF()

	cAux := FT_FREADLN()

	If Len( cRet ) + Len( cAux ) < 1048000
		cRet += cAux + CRLF
	Else
		cRet += CRLF
		cRet += Replicate( "=" , 128 ) + CRLF
		cRet += STR0495 + CRLF //"Tamanho de exibição maxima do LOG alcançado."
		cRet += STR0496 + cFile + CRLF //"LOG Completo no arquivo "
		cRet += Replicate( "=" , 128 ) + CRLF
		Exit
	EndIf

	FT_FSKIP()
End

FT_FUSE()

Return cRet

//--------------------------------------------------------------------
/*/{Protheus.doc} FormataHelp
Rotina para formatar uma string em uma array respeitando
um tamanho maximo para visualizacao de help de campo

@author TOTVS Protheus
@since  30/07/2014
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FormataHelp(cTexto,nLimite)

	Local aRet      := {}
	Local nI        := 0
	Local nTam      := 0
	Local nCont     := 1
	Local nPos      := 0
	Local cVogais   := STR0497 //"AEIOUÁÉÍÓÚÂÊÎÔÛÀÈÌÒÙÃÕÄËÏÖÜ"
	Local cConsoa   := STR0498 //"BCDFGHJKLMNPQRSTVXWYZÇÑ"
	Local cPontua   := STR0499 //"(){}[]:.,;"
	Local cNum      := STR0500 //"0123456789"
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
	Local nLinMax	:= 40 //Limite maximo
	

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
			
				//Se for o último caractere trunca de qualquer maneira				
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


