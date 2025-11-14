#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDLO143.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

#DEFINE CSSBOTAO	"QPushButton { color: #024670; "+;
"    border-image: url(rpo:fwstd_btn_nml.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"+;
"	 QPushButton:pressed {	color: #FFFFFF; "+;
"    border-image: url(rpo:fwstd_btn_prd.png) 3 3 3 3 stretch; "+;
"    border-top-width: 3px; "+;
"    border-left-width: 3px; "+;
"    border-right-width: 3px; "+;
"    border-bottom-width: 3px }"

//--------------------------------------------------------------------
/*/{Protheus.doc} UPDLO143
Função de update de dicionários para compatibilização
Integracion Protheus x Synthesis
@author TOTVS Varejo
@since  19/09/2014
/*/
//--------------------------------------------------------------------
User Function UPDLO143( cEmpAmb, cFilAmb )

Local   aSay      := {}
Local   aButton   := {}
Local   aMarcadas := {}
Local   cTitulo   := STR0001 //"ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"
Local   cDesc1    := STR0002 //"Esta rotina tem como função fazer  a atualização  dos dicionários do Sistema ( SX?/SIX )"
Local   cDesc2    := STR0003 //"Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros"
Local   cDesc3    := STR0004 //"usuários  ou  jobs utilizando  o sistema.  É EXTREMAMENTE recomendavél  que  se  faça um"
Local   cDesc4    := STR0005 //"BACKUP  dos DICIONÁRIOS  e da  BASE DE DADOS antes desta atualização, para que caso "
Local   cDesc5    := STR0006 //"ocorram eventuais falhas, esse backup possa ser restaurado."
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
		If lAuto .OR. MsgNoYes( STR0007, cTitulo ) //"Confirma a atualização dos dicionários ?"
			oProcess := MsNewProcess():New( { | lEnd | lOk := FSTProc( @lEnd, aMarcadas, lAuto ) }, STR0008, STR0009, .F. ) //"Atualizando"###"Aguarde, atualizando ..."
			oProcess:Activate()

			If lAuto
				If lOk
					MsgStop( STR0011, "UPDLO143" ) //"Atualização Realizada."
				Else
					MsgStop( STR0011, "UPDLO143" ) //"Atualização não Realizada."
				EndIf
				dbCloseAll()
			Else
				If lOk
					Final( STR0010 ) //"Atualização Concluída."
				Else
					Final( STR0011 ) //"Atualização não Realizada."
				EndIf
			EndIf

		Else
			MsgStop( STR0011, "UPDLO143" ) //"Atualização não Realizada."

		EndIf

	Else
		MsgStop( STR0011, "UPDLO143" ) //"Atualização não Realizada."

	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos
Integracion Protheus x Synthesis
@author TOTVS Varejo
@since  19/09/2014
/*/
//--------------------------------------------------------------------
Static Function FSTProc( lEnd, aMarcadas, lAuto )
Local   aInfo     := {}
Local   aRecnoSM0 := {}
Local   cAux      := ""
Local   cFile     := ""
Local   cFileLog  := ""
Local   cMask     := STR0012 + "(*.TXT)|*.txt|" //"Arquivos Texto"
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
				MsgStop( STR0013 + aRecnoSM0[nI][2] + STR0014 ) //"Atualização da empresa "###" não efetuada."
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( Replicate( " ", 128 ) )
			AutoGrLog( STR0032 ) //"LOG DA ATUALIZAÇÃO DOS DICIONÁRIOS"
			AutoGrLog( Replicate( " ", 128 ) )
			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( " " )
			AutoGrLog( STR0033 ) //" Dados Ambiente"
			AutoGrLog( " --------------------" )
			AutoGrLog( STR0034 + cEmpAnt + "/" + cFilAnt ) //" Empresa / Filial...: "
			AutoGrLog( STR0035 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) ) //" Nome Empresa.......: "
			AutoGrLog( STR0036 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) ) //" Nome Filial........: "
			AutoGrLog( STR0037 + DtoC( dDataBase ) ) //" DataBase...........: "
			AutoGrLog( STR0038 + DtoC( Date() )  + " / " + Time() ) //" Data / Hora Ínicio.: "
			AutoGrLog( STR0039 + GetEnvServer()  ) //" Environment........: "
			AutoGrLog( STR0040 + GetSrvProfString( "StartPath", "" ) ) //" StartPath..........: "
			AutoGrLog( STR0041 + GetSrvProfString( "RootPath" , "" ) ) //" RootPath...........: "
			AutoGrLog( STR0042 + GetVersao(.T.) ) //" Versão.............: "
			AutoGrLog( STR0043 + __cUserId + " " +  cUserName ) //" Usuário TOTVS .....: "
			AutoGrLog( STR0044 + GetComputerName() ) //" Computer Name......: "

			aInfo   := GetUserInfo()
			If ( nPos    := aScan( aInfo,{ |x,y| x[3] == ThreadId() } ) ) > 0
				AutoGrLog( " " )
				AutoGrLog( STR0045 ) //" Dados Thread"
				AutoGrLog( " --------------------" )
				AutoGrLog( STR0046 + aInfo[nPos][1] ) //" Usuário da Rede....: "
				AutoGrLog( STR0047 + aInfo[nPos][2] ) //" Estação............: "
				AutoGrLog( STR0048 + aInfo[nPos][5] ) //" Programa Inicial...: "
				AutoGrLog( STR0039 + aInfo[nPos][6] ) //" Environment........: "
				AutoGrLog( STR0049 + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) ) ) //" Conexão............: "
			EndIf
			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( " " )

			If !lAuto
				AutoGrLog( Replicate( "-", 128 ) )
				AutoGrLog( STR0015 + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF ) //"Empresa : "
			EndIf

			oProcess:SetRegua1( 8 )

			//------------------------------------
			// Atualiza o dicionário SXA
			//------------------------------------
			oProcess:IncRegua1( STR0016 + " -->> SXA <<-- " + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de arquivos"
			FSAtuSXA()

			//------------------------------------
			// Atualiza o dicionário SX2
			//------------------------------------
			oProcess:IncRegua1( STR0016 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de arquivos"
			FSAtuSX2()

			//------------------------------------
			// Atualiza o dicionário SX3
			//------------------------------------
			FSAtuSX3()

			//------------------------------------
			// Atualiza o dicionário SIX
			//------------------------------------
			oProcess:IncRegua1( STR0017 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de índices"
			FSAtuSIX()

			oProcess:IncRegua1( STR0018 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de dados"
			oProcess:IncRegua2( STR0019 ) //"Atualizando campos/índices"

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
					MsgStop( STR0020 + aArqUpd[nX] + STR0021, STR0022 ) //"Ocorreu um erro desconhecido durante a atualização da tabela : "###". Verifique a integridade do dicionário e da tabela."###"ATENÇÃO"
					AutoGrLog( STR0023 + aArqUpd[nX] ) //"Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : "
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX

			//------------------------------------
			// Atualiza o dicionário SX6
			//------------------------------------
			oProcess:IncRegua1( STR0024 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de parâmetros"
			FSAtuSX6()

			//------------------------------------
			// Atualiza o dicionário SXB
			//------------------------------------
			oProcess:IncRegua1( STR0027 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de consultas padrão"
			FSAtuSXB()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX7         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oProcess:IncRegua1( STR0028 + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de gatilhos - "
			FSAtuSX7()			
			
			//------------------------------------
			// Atualiza o dicionário SX5
			//------------------------------------
			oProcess:IncRegua1( STR0028 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de tabelas sistema"
			FSAtuSX5()

			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( STR0050 + DtoC( Date() ) + " / " + Time() ) //" Data / Hora Final.: "
			AutoGrLog( Replicate( "-", 128 ) )

			//------------------------------------
			// Atualiza os helps
			//------------------------------------
			oProcess:IncRegua1( STR0031 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Helps de Campo"
			FSAtuHlp()

			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( STR0050 + DtoC( Date() ) + " / " + Time() ) //" Data / Hora Final.: "
			AutoGrLog( Replicate( "-", 128 ) )

			RpcClearEnv()

		Next nI

		If !lAuto

			cTexto := LeLog()

			Define Font oFont Name "Mono AS" Size 5, 12

			Define MsDialog oDlg Title STR0051 From 3, 0 to 340, 417 Pixel //"Atualização concluida."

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
@author Varejo
@since  24/09/2014
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX2()
Local aEstrut   := {}
Local aSX2      := {}
Local cAlias    := ""
Local cCpoUpd   := "X2_ROTINA /X2_UNICO  /X2_DISPLAY/X2_SYSOBJ /X2_USROBJ /X2_POSLGT /"
Local cEmpr     := ""
Local cPath     := ""
Local nI        := 0
Local nJ        := 0

AutoGrLog( STR0055 + " SX2" + CRLF ) //"Ínicio da Atualização"

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"   , "X2_NOMESPA", "X2_NOMEENG", "X2_MODO"   , ;
             "X2_TTS"    , "X2_ROTINA" , "X2_PYME"   , "X2_UNICO"  , "X2_DISPLAY", "X2_SYSOBJ" , "X2_USROBJ" , ;
             "X2_POSLGT" , "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }


dbSelectArea( "SX2" )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

//
// Tabela MGA
//
aAdd( aSX2, { ;
	'MGA'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MGA'+cEmpr																, ; //X2_ARQUIVO
	STR0376																	, ; //X2_NOME - 'DE-PARA DE INTEGRACAO'
	STR0376																	, ; //X2_NOMESPA
	STR0376																	, ; //X2_NOMEENG
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	''																		, ; //X2_UNICO
	''																		, ; //X2_DISPLAY
	''																		, ; //X2_SYSOBJ
	''																		, ; //X2_USROBJ
	''																		, ; //X2_POSLGT
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela MGD
//
aAdd( aSX2, { ;
	'MGD'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MGD'+cEmpr																, ; //X2_ARQUIVO
	STR0377																	, ; //X2_NOME - 'NIVEL DE CATEGORIA'
	STR0377																	, ; //X2_NOMESPA
	STR0377																	, ; //X2_NOMEENG
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	''																		, ; //X2_UNICO
	''																		, ; //X2_DISPLAY
	''																		, ; //X2_SYSOBJ
	''																		, ; //X2_USROBJ
	''																		, ; //X2_POSLGT
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela MGE
//
aAdd( aSX2, { ;
	'MGE'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MGE'+cEmpr																, ; //X2_ARQUIVO
	STR0378																	, ; //X2_NOME - 'PARAM POR LOJA'
	STR0378																	, ; //X2_NOMESPA
	STR0378																	, ; //X2_NOMEENG
	'E'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	''																		, ; //X2_UNICO
	''																		, ; //X2_DISPLAY
	''																		, ; //X2_SYSOBJ
	''																		, ; //X2_USROBJ
	''																		, ; //X2_POSLGT
	'E'																		, ; //X2_MODOEMP
	'E'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela MGF
//
aAdd( aSX2, { ;
	'MGF'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MGF'+cEmpr																, ; //X2_ARQUIVO
	STR0379																	, ; //X2_NOME - 'PARAMETROS POR ESTACAO'
	STR0379																	, ; //X2_NOMESPA
	STR0379																	, ; //X2_NOMEENG
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	''																		, ; //X2_UNICO
	''																		, ; //X2_DISPLAY
	''																		, ; //X2_SYSOBJ
	''																		, ; //X2_USROBJ
	''																		, ; //X2_POSLGT
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela MGG
//
aAdd( aSX2, { ;
	'MGG'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MGG'+cEmpr																, ; //X2_ARQUIVO
	STR0380																	, ; //X2_NOME - 'PLANOS MEIOS DE PAGTO ESTACAO'
	STR0380																	, ; //X2_NOMESPA
	STR0380																	, ; //X2_NOMEENG
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	''																		, ; //X2_UNICO
	''																		, ; //X2_DISPLAY
	''																		, ; //X2_SYSOBJ
	''																		, ; //X2_USROBJ
	''																		, ; //X2_POSLGT
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela MGH
//
aAdd( aSX2, { ;
	'MGH'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MGH'+cEmpr																, ; //X2_ARQUIVO
	STR0381																	, ; //X2_NOME - 'PARAM ESTACAO X PAGTO X PARCEL'
	STR0381																	, ; //X2_NOMESPA
	STR0381																	, ; //X2_NOMEENG
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	''																		, ; //X2_UNICO
	''																		, ; //X2_DISPLAY
	''																		, ; //X2_SYSOBJ
	''																		, ; //X2_USROBJ
	''																		, ; //X2_POSLGT
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela MGI
//
aAdd( aSX2, { ;
	'MGI'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'MGI'+cEmpr																, ; //X2_ARQUIVO
	STR0382																	, ; //X2_NOME - 'PREFIXOS DE CARTOES'
	STR0382																	, ; //X2_NOMESPA
	STR0382																	, ; //X2_NOMEENG
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	''																		, ; //X2_UNICO
	''																		, ; //X2_DISPLAY
	''																		, ; //X2_SYSOBJ
	''																		, ; //X2_USROBJ
	''																		, ; //X2_POSLGT
	'C'																		, ; //X2_MODOEMP
	'C'																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela CC2
//
aAdd( aSX2, { ;
	'CC2'																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	'CC2'+cEmpr																, ; //X2_ARQUIVO
	STR0590																	, ; //X2_NOME - 'Cadastro de Municipios'
	STR0590																	, ; //X2_NOMESPA
	STR0590																	, ; //X2_NOMEENG
	'C'																		, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	''																		, ; //X2_UNICO
	''																		, ; //X2_DISPLAY
	''																		, ; //X2_SYSOBJ
	''																		, ; //X2_USROBJ
	''																		, ; //X2_POSLGT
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

	oProcess:IncRegua2( STR0056 ) //"Atualizando Arquivos (SX2)..."

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + "/"
			AutoGrLog( STR0057 + aSX2[nI][1] ) //"Foi incluída a tabela "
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

			AutoGrLog( STR0058 + aSX2[nI][1] ) //"Foi alterada a chave única da tabela "
		EndIf

		RecLock( "SX2", .F. )
		For nJ := 1 To Len( aSX2[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				If PadR( aEstrut[nJ], 10 ) $ cCpoUpd
					FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )
				EndIf

			EndIf
		Next nJ
		MsUnLock()

	EndIf

Next nI

AutoGrLog( CRLF + STR0060 + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX3
Função de processamento da gravação do SX3 - Campos
Integracion Protheus x Synthesis
@author TOTVS Varejo
@since  19/09/2014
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

AutoGrLog( STR0055 + " SX3" + CRLF ) //"Ínicio da Atualização"

aEstrut := { { "X3_ARQUIVO", 0 }, { "X3_ORDEM"  , 0 }, { "X3_CAMPO"  , 0 }, { "X3_TIPO"   , 0 }, { "X3_TAMANHO", 0 }, { "X3_DECIMAL", 0 }, { "X3_TITULO" , 0 }, ;
             { "X3_TITSPA" , 0 }, { "X3_TITENG" , 0 }, { "X3_DESCRIC", 0 }, { "X3_DESCSPA", 0 }, { "X3_DESCENG", 0 }, { "X3_PICTURE", 0 }, { "X3_VALID"  , 0 }, ;
             { "X3_USADO"  , 0 }, { "X3_RELACAO", 0 }, { "X3_F3"     , 0 }, { "X3_NIVEL"  , 0 }, { "X3_RESERV" , 0 }, { "X3_CHECK"  , 0 }, { "X3_TRIGGER", 0 }, ;
             { "X3_PROPRI" , 0 }, { "X3_BROWSE" , 0 }, { "X3_VISUAL" , 0 }, { "X3_CONTEXT", 0 }, { "X3_OBRIGAT", 0 }, { "X3_VLDUSER", 0 }, { "X3_CBOX"   , 0 }, ;
             { "X3_CBOXSPA", 0 }, { "X3_CBOXENG", 0 }, { "X3_PICTVAR", 0 }, { "X3_WHEN"   , 0 }, { "X3_INIBRW" , 0 }, { "X3_GRPSXG" , 0 }, { "X3_FOLDER" , 0 }, ;
             { "X3_CONDSQL", 0 }, { "X3_CHKSQL" , 0 }, { "X3_IDXSRV" , 0 }, { "X3_ORTOGRA", 0 }, { "X3_TELA"   , 0 }, { "X3_POSLGT" , 0 }, { "X3_IDXFLD" , 0 }, ;
             { "X3_AGRUP"  , 0 }, { "X3_PYME"   , 0 } }

aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )


//
// Campos Tabela ACU
//
aAdd( aSX3, { ;
	'ACU'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'ACU_POSFLG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0149																	, ; //X3_TITULO - //"Flag Pos"
	STR0149																	, ; //X3_TITSPA
	STR0149																	, ; //X3_TITENG
	STR0150																	, ; //X3_DESCRIC -//'Flag integracao POS'
	STR0150																	, ; //X3_DESCSPA
	STR0150																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151																	, ; //X3_CBOX	- //'1=Sim;2=Nao'
	STR0151																	, ; //X3_CBOXSPA
	STR0151																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'ACU'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'ACU_NIVEL'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0152																	, ; //X3_TITULO - //'Nivel Categ.'
	STR0152																	, ; //X3_TITSPA
	STR0152																	, ; //X3_TITENG
	STR0153																	, ; //X3_DESCRIC -//'Nivel da categoria'
	STR0153																	, ; //X3_DESCSPA
	STR0153																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'MGD'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'ACU'																	, ; //X3_ARQUIVO
	'5'																		, ; //X3_ORDEM
	'ACU_MSBLQL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0411																	, ; //X3_TITULO
	STR0411																	, ; //X3_TITSPA
	STR0411																	, ; //X3_TITENG
	STR0412																	, ; //X3_DESCRIC
	STR0412																	, ; //X3_DESCSPA
	STR0412																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0413																	, ; //X3_CBOX //'1=Sim;2=Nao'
	STR0413																	, ; //X3_CBOXSPA
	STR0413																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		} ) //X3_PYME

//
// Campos Tabela ACV
//
aAdd( aSX3, { ;
	'ACV'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'ACV_POSFLG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0149																	, ; //X3_TITULO - //'Flag POS'
	STR0149																	, ; //X3_TITSPA
	STR0149																	, ; //X3_TITENG
	STR0150																	, ; //X3_DESCRIC- //'Flag integracao POS'
	STR0150																	, ; //X3_DESCSPA
	STR0150																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151																	, ; //X3_CBOX - //'1=Sim;2=Nao'
	STR0151																	, ; //X3_CBOXSPA
	STR0151																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

//
// Campos Tabela DA0
//
aAdd( aSX3, { ;
	'DA0'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'DA0_POSFLG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0149																	, ; //X3_TITULO - //'Flag POS'
	STR0149																	, ; //X3_TITSPA
	STR0149																	, ; //X3_TITENG
	STR0150																	, ; //X3_DESCRIC- //'Flag integracao POS'
	STR0150																	, ; //X3_DESCSPA
	STR0150																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151																	, ; //X3_CBOX - //'1=Sim;2=Nao'
	STR0151																	, ; //X3_CBOXSPA
	STR0151																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

//
// Campos Tabela DA1
//

aAdd( aSX3, { ;
	'DA1'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'DA1_POSDTE'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0154																	, ; //X3_TITULO - //'Dt. Exp. POS'
	STR0154																	, ; //X3_TITSPA
	STR0154																	, ; //X3_TITENG
	STR0155																	, ; //X3_DESCRIC - //'Data de export. POS'
	STR0155																	, ; //X3_DESCSPA
	STR0155																	, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME


//
// Campos Tabela MDY
//
aAdd( aSX3, { ;
	'MDY'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'MDY_STFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0156																	, ; //X3_TITULO - //'Status Synth'
	STR0156																	, ; //X3_TITSPA
	STR0156																	, ; //X3_TITENG
	STR0157																	, ; //X3_DESCRIC- //'Status Synthesis'
	STR0157																	, ; //X3_DESCSPA
	STR0157																	, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0158																	, ; //X3_CBOX - //'A=ATIVO;I=INATIVO'
	STR0158																	, ; //X3_CBOXSPA - //'A=ATIVO;I=INATIVO'
	STR0158																	, ; //X3_CBOXENG - //'A=ATIVO;I=INATIVO'
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	''																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MDY'																	, ; //X3_ARQUIVO
	'24'																	, ; //X3_ORDEM
	'MDY_DEPARA'															, ; //X3_CAMPO
	'L'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0159																	, ; //X3_TITULO - //'Faz DePara'
	STR0159																	, ; //X3_TITSPA
	STR0159																	, ; //X3_TITENG
	STR0160																	, ; //X3_DESCRIC - //'Faz De Para ?'
	STR0160																	, ; //X3_DESCSPA
	STR0160																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'.T.'															  		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

//
// Campos Tabela MEL
//
aAdd( aSX3, { ;
	'MEL'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'MEL_STFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0156																	, ; //X3_TITULO - //'Status Synth'
	STR0156																	, ; //X3_TITSPA
	STR0156																	, ; //X3_TITENG
	STR0157																	, ; //X3_DESCRIC - //'Status Synthesis'
	STR0157																	, ; //X3_DESCSPA
	STR0157																	, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0158																	, ; //X3_CBOX - //'A=Ativo;I=Inativo'
	STR0158																	, ; //X3_CBOXSPA
	STR0158																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	''																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

//
// Campos Tabela MEY
//
aAdd( aSX3, { ;
	'MEY'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'MEY_STFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0156																	, ; //X3_TITULO - //'Status Synth'
	STR0156																	, ; //X3_TITSPA
	STR0156																	, ; //X3_TITENG
	STR0157																	, ; //X3_DESCRIC - //'Status Synthesis'
	STR0157																	, ; //X3_DESCSPA
	STR0157																	, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0158																	, ; //X3_CBOX - //'A=INTEGRAR;X=CONCLUIDO;E=ERRO'
	STR0158																	, ; //X3_CBOXSPA
	STR0158																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	''																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MEY'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'MEY_LOJA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0255																	, ; //X3_TITULO				//LOJA
	STR0255																	, ; //X3_TITSPA
	STR0255																	, ; //X3_TITENG
	STR0255																	, ; //X3_DESCRIC            //LOJA
	STR0255																	, ; //X3_DESCSPA
	STR0255																	, ; //X3_DESCENG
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
// Campos Tabela MEZ
//
aAdd( aSX3, { ;
	'MEZ'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'MEZ_STFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0156																	, ; //X3_TITULO - //'Status Synth'
	STR0156																	, ; //X3_TITSPA
	STR0156																	, ; //X3_TITENG
	STR0157																	, ; //X3_DESCRIC - //'Status Synthesis'
	STR0157																	, ; //X3_DESCSPA
	STR0157																	, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0158																	, ; //X3_CBOX
	STR0158																	, ; //X3_CBOXSPA
	STR0158																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	''																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

//
// Campos Tabela MF1
//
aAdd( aSX3, { ;
	'MF1'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'MF1_STFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0156																	, ; //X3_TITULO - //'Status Synth'
	STR0156																	, ; //X3_TITSPA
	STR0156																	, ; //X3_TITENG
	STR0157																	, ; //X3_DESCRIC - //'Status Synthesis'
	STR0157																	, ; //X3_DESCSPA
	STR0157																	, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0158																	, ; //X3_CBOX
	STR0158																	, ; //X3_CBOXSPA
	STR0158																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF1'																	, ; //X3_ARQUIVO
	'24'																	, ; //X3_ORDEM
	'MF1_MVPAR'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0161																	, ; //X3_TITULO - //'MV Param.'
	STR0161																	, ; //X3_TITSPA
	STR0161																	, ; //X3_TITENG
	STR0162																	, ; //X3_DESCRIC - //'Parametros MV da quey'
	STR0162																	, ; //X3_DESCSPA
	STR0162																	, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

//
// Campos Tabela MF2
//
aAdd( aSX3, { ;
	'MF2'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'MF2_STFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0156																	, ; //X3_TITULO - //'Status Synth'
	STR0156																	, ; //X3_TITSPA
	STR0156																	, ; //X3_TITENG
	STR0157								 									, ; //X3_DESCRIC - //'Status Synthesis'
	STR0157																	, ; //X3_DESCSPA
	STR0157																	, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0158																	, ; //X3_CBOX - //'A=Ativo;I=Inativo'
	STR0158																	, ; //X3_CBOXSPA
	STR0158																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF2'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'MF2_STRXML'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0163															, ; //X3_TITULO - //'String XML'
	STR0163															, ; //X3_TITSPA
	STR0163															, ; //X3_TITENG
	STR0163															, ; //X3_DESCRIC
	STR0163															, ; //X3_DESCSPA
	STR0163															, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX - //'1=Sim;2=Nao'
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF2'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'MF2_TPSTR'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0164															, ; //X3_TITULO - //'Tp. Str. XML'
	STR0164															, ; //X3_TITSPA
	STR0164															, ; //X3_TITENG
	STR0165															, ; //X3_DESCRIC - //'Tipo na String XML'
	STR0165															, ; //X3_DESCSPA
	STR0165															, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF2'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'MF2_ECORD'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0166																	, ; //X3_TITULO - //'Ordem'
	STR0166																	, ; //X3_TITSPA
	STR0166																	, ; //X3_TITENG
	STR0166																	, ; //X3_DESCRIC
	STR0166																	, ; //X3_DESCSPA
	STR0166																	, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF2'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'MF2_LPMF3'																, ; //X3_CAMPO
	'L'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0167																, ; //X3_TITULO - //'Loop MF3'
	STR0167																, ; //X3_TITSPA
	STR0167																, ; //X3_TITENG
	STR0168													, ; //X3_DESCRIC - //'Realiza loop na MF3'
	STR0168													, ; //X3_DESCSPA
	STR0168													, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

//
// Campos Tabela MF3
//
aAdd( aSX3, { ;
	'MF3'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'MF3_STFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0156																	, ; //X3_TITULO - //'Status Synth'
	STR0156																	, ; //X3_TITSPA
	STR0156																	, ; //X3_TITENG
	STR0157																	, ; //X3_DESCRIC - //'Status Synthesis'
	STR0157																	, ; //X3_DESCSPA
	STR0157																	, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0158																	, ; //X3_CBOX - //'A=INTEGRAR;X=CONCLUIDO;E=ERRO'
	STR0158																	, ; //X3_CBOXSPA
	STR0158																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME


aAdd( aSX3, { ;
	'MF3'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'MF3_ECXML'																, ; //X3_CAMPO
	'M'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0589																	, ; //X3_TITULO				//'XML'
	STR0589																	, ; //X3_TITSPA
	STR0589																	, ; //X3_TITENG
	STR0589																	, ; //X3_DESCRIC            //'XML'
	STR0589																	, ; //X3_DESCSPA
	STR0589																	, ; //X3_DESCENG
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
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MF3'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'MF3_LOJA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0255																	, ; //X3_TITULO				//LOJA
	STR0255																	, ; //X3_TITSPA
	STR0255																	, ; //X3_TITENG
	STR0255																	, ; //X3_DESCRIC            //LOJA
	STR0255																	, ; //X3_DESCSPA
	STR0255																	, ; //X3_DESCENG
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
// Campos Tabela MF4
//
aAdd( aSX3, { ;
	'MF4'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'MF4_STFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0156																	, ; //X3_TITULO - //'Status Synth'
	STR0156																	, ; //X3_TITSPA
	STR0156																	, ; //X3_TITENG
	STR0157																	, ; //X3_DESCRIC - //'Status Synthesis'
	STR0157																	, ; //X3_DESCSPA
	STR0157																	, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0158																	, ; //X3_CBOX - //'A=Ativo;I=Inativo'
	STR0158																	, ; //X3_CBOXSPA
	STR0158																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

//
// Campos Tabela MGA
//
aAdd( aSX3, { ;
	'MGA'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MGA_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0169																, ; //X3_TITULO - //'Filial'
	STR0169																, ; //X3_TITSPA
	STR0169																, ; //X3_TITENG
	STR0170																, ; //X3_DESCRIC - //'Filial do Sistema'
	STR0170																, ; //X3_DESCSPA
	STR0170																, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	''																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGA'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MGA_TIPO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0171															, ; //X3_TITULO - //'Tipo De Para'
	STR0171															, ; //X3_TITSPA
	STR0171															, ; //X3_TITENG
	STR0172															, ; //X3_DESCRIC- //'Tipo do De Para'
	STR0172															, ; //X3_DESCSPA
	STR0172															, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGA'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MGA_PROTHE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0173															, ; //X3_TITULO - //'Cod.Protheus'
	STR0173															, ; //X3_TITSPA
	STR0173															, ; //X3_TITENG
	STR0174															, ; //X3_DESCRIC-//'Codigo do Protheus'
	STR0174															, ; //X3_DESCSPA
	STR0174															, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGA'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MGA_ORIGEM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0175															, ; //X3_TITULO - //'Cod. Origem'
	STR0175															, ; //X3_TITSPA
	STR0175															, ; //X3_TITENG
	STR0176															, ; //X3_DESCRIC - //'Codigo da Origem'
	STR0176															, ; //X3_DESCSPA
	STR0176															, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

//
// Campos Tabela MGD
//
aAdd( aSX3, { ;
	'MGD'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MGD_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0169																, ; //X3_TITULO - //'Filial'
	STR0169																, ; //X3_TITSPA
	STR0169																, ; //X3_TITENG
	STR0170																, ; //X3_DESCRIC - //'Filial do Sistema'
	STR0170																, ; //X3_DESCSPA
	STR0170																, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	''																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGD'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MGD_CODIGO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0177															, ; //X3_TITULO - //'Cod. Nivel'
	STR0177															, ; //X3_TITSPA
	STR0177															, ; //X3_TITENG
	STR0178															, ; //X3_DESCRIC - //'Codigo do Nivel'
	STR0178															, ; //X3_DESCSPA
	STR0178															, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGD'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MGD_DESCR'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0179															, ; //X3_TITULO - //'Descr. Nivel'
	STR0179															, ; //X3_TITSPA
	STR0179															, ; //X3_TITENG
	STR0180													, ; //X3_DESCRIC   - //'Descricao do Nivel'
	STR0180													, ; //X3_DESCSPA
	STR0180													, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGD'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MGD_NIVEL'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0181																	, ; //X3_TITULO - //'Nivel'
	STR0181																	, ; //X3_TITSPA
	STR0181																	, ; //X3_TITENG
	STR0182													, ; //X3_DESCRIC - //'Nivel da Categoria'
	STR0182													, ; //X3_DESCSPA
	STR0182													, ; //X3_DESCENG
	'9'																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(132) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

//
// Campos Tabela MGE
//
aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MGE_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0169																, ; //X3_TITULO - 'Filial'
	STR0169																, ; //X3_TITSPA
	STR0169																, ; //X3_TITENG
	STR0170																, ; //X3_DESCRIC - 'Filial do Sistema'
	STR0170																, ; //X3_DESCSPA
	STR0170																, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	''																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MGE_FPGTO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0183															, ; //X3_TITULO - 'Forma Pgto.'
	STR0183															, ; //X3_TITSPA
	STR0183															, ; //X3_TITENG
	STR0184													, ; //X3_DESCRIC - 'Forma da pagamento'
	STR0184													, ; //X3_DESCSPA
	STR0184													, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MGE_TPFRM'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0185																	, ; //X3_TITULO - 'Tp. Forma'
	STR0185																	, ; //X3_TITSPA
	STR0185																	, ; //X3_TITENG
	STR0186				  													, ; //X3_DESCRIC - 'Tipo da forma de pagto'
	STR0186																	, ; //X3_DESCSPA
	STR0186																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Vazio() .or. ExistCpo("MGA", "FPAGTO  "+M->MGE_TPFRM)'					, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'MGAFRM'																, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MGE_SUPRV'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0187															, ; //X3_TITULO - 'Aut. Superv.'
	STR0187															, ; //X3_TITSPA
	STR0187															, ; //X3_TITENG
	STR0188												, ; //X3_DESCRIC - 'Autorizacao Supervisor?'
	STR0188												, ; //X3_DESCSPA
	STR0188												, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX - '1=Sim;2=Nao'
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MGE_MOEDA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0189																	, ; //X3_TITULO - 'Moeda'
	STR0189																	, ; //X3_TITSPA
	STR0189																	, ; //X3_TITENG
	STR0190												, ; //X3_DESCRIC - 'Informe a moeda ou Simbol'
	STR0190												, ; //X3_DESCSPA
	STR0190												, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MGE_MAXTC'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0191															, ; //X3_TITULO - 'Troco Max.'
	STR0191															, ; //X3_TITSPA
	STR0191															, ; //X3_TITENG
	STR0192													, ; //X3_DESCRIC - 'Valor maximo troco'
	STR0192													, ; //X3_DESCSPA
	STR0192													, ; //X3_DESCENG
	'@E 999,999,999.99'														, ; //X3_PICTURE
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MGE_EXTG'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0193															, ; //X3_TITULO - 'Moeda Extran'
	STR0193															, ; //X3_TITSPA
	STR0193															, ; //X3_TITENG
	STR0194													, ; //X3_DESCRIC - 'Moeda extrangeira?'
	STR0194													, ; //X3_DESCSPA
	STR0194													, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX - '1=Sim;2=Nao'
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'MGE_COTAC'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	11																		, ; //X3_TAMANHO
	4																		, ; //X3_DECIMAL
	STR0195															, ; //X3_TITULO - 'Cotacao Moed'
	STR0195															, ; //X3_TITSPA
	STR0195															, ; //X3_TITENG
	STR0196														, ; //X3_DESCRIC - 'Cotacao da moeda'
	STR0196														, ; //X3_DESCSPA
	STR0196														, ; //X3_DESCENG
	'@E 999,999.9999'														, ; //X3_PICTURE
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'MGE_BANCO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0197																	, ; //X3_TITULO - 'Banco'
	STR0197																	, ; //X3_TITSPA
	STR0197																	, ; //X3_TITENG
	STR0198														, ; //X3_DESCRIC - 'Informa banco?'
	STR0198														, ; //X3_DESCSPA
	STR0198														, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX - '1=Sim;2=Nao'
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'MGE_EMISS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0199																, ; //X3_TITULO - 'Emissao'
	STR0199																, ; //X3_TITSPA
	STR0199																, ; //X3_TITENG
	STR0200														, ; //X3_DESCRIC - 'Informa emissao?'
	STR0200														, ; //X3_DESCSPA
	STR0200														, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX - '1=Sim;2=Nao'
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'MGE_NSER'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0201															, ; //X3_TITULO - 'Num. Serie'
	STR0201															, ; //X3_TITSPA
	STR0201															, ; //X3_TITENG
	STR0202													, ; //X3_DESCRIC - 'Informa numero serie?'
	STR0202													, ; //X3_DESCSPA
	STR0202													, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX - '1=Sim;2=Nao'
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'MGE_LTBDA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0203															, ; //X3_TITULO - 'Leitur Banda'
	STR0203															, ; //X3_TITSPA
	STR0203															, ; //X3_TITENG
	STR0204														, ; //X3_DESCRIC - 'Leitura de banda?'
	STR0204														, ; //X3_DESCSPA
	STR0204														, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX - '1=Sim;2=Nao'
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'MGE_VLTOT'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0205															, ; //X3_TITULO - 'Vlr. Total'
	STR0205															, ; //X3_TITSPA
	STR0205															, ; //X3_TITENG
	STR0206													, ; //X3_DESCRIC - 'Necessita vlr. total?'
	STR0206													, ; //X3_DESCSPA
	STR0206													, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX - '1=Sim;2=Nao'
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'MGE_VERIF'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0207															, ; //X3_TITULO - 'Verificacao'
	STR0207															, ; //X3_TITSPA
	STR0207															, ; //X3_TITENG
	STR0208													, ; //X3_DESCRIC - 'Metodo de verificacao'
	STR0208													, ; //X3_DESCSPA
	STR0208													, ; //X3_DESCENG
	'@E 99999'																, ; //X3_PICTURE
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'MGE_TBAND'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0209															, ; //X3_TITULO - 'Tam. Band.'
	STR0209															, ; //X3_TITSPA
	STR0209															, ; //X3_TITENG
	STR0210													, ; //X3_DESCRIC - 'Tamanho da bandeira'
	STR0210													, ; //X3_DESCSPA
	STR0210													, ; //X3_DESCENG
	'99'																	, ; //X3_PICTURE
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'MGE_TPREF'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0211															, ; //X3_TITULO - 'Tam. Prefixo'
	STR0211															, ; //X3_TITSPA
	STR0211															, ; //X3_TITENG
	STR0212													, ; //X3_DESCRIC - 'Tamanho do prefixo'
	STR0212													, ; //X3_DESCSPA
	STR0212													, ; //X3_DESCENG
	'99'																	, ; //X3_PICTURE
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'17'																	, ; //X3_ORDEM
	'MGE_VLTMN'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0213															, ; //X3_TITULO - 'Vl. Tot. Min'
	STR0213															, ; //X3_TITSPA
	STR0213															, ; //X3_TITENG
	STR0214													, ; //X3_DESCRIC - 'Valor total minimo'
	STR0214													, ; //X3_DESCSPA
	STR0214													, ; //X3_DESCENG
	'@E 999,999,999.99'														, ; //X3_PICTURE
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'MGE_VLTMX'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	16																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0215															, ; //X3_TITULO - 'Vl.Tot. Max.'
	STR0215															, ; //X3_TITSPA
	STR0215															, ; //X3_TITENG
	STR0216													, ; //X3_DESCRIC - 'Valor total maximo'
	STR0216													, ; //X3_DESCSPA
	STR0216													, ; //X3_DESCENG
	'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'MGE_OFFLN'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0217																, ; //X3_TITULO - 'Offline'
	STR0217																, ; //X3_TITSPA
	STR0217																, ; //X3_TITENG
	STR0218														, ; //X3_DESCRIC - 'Permite Offline?'
	STR0218														, ; //X3_DESCSPA
	STR0218														, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX - '1=Sim;2=Nao'
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'MGE_DGMAN'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0219															, ; //X3_TITULO - 'Digt. Manual'
	STR0219															, ; //X3_TITSPA
	STR0219															, ; //X3_TITENG
	STR0220														, ; //X3_DESCRIC - 'Digitacao Manual?'
	STR0220														, ; //X3_DESCSPA
	STR0220														, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX - '1=Sim;2=Nao'
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'MGE_CTVNC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0221															, ; //X3_TITULO - 'Dt. Vencto.'
	STR0221															, ; //X3_TITSPA
	STR0221															, ; //X3_TITENG
	STR0222													, ; //X3_DESCRIC - 'Controla dt. vencto?'
	STR0222													, ; //X3_DESCSPA
	STR0222													, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX - '1=Sim;2=Nao'
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'22'																	, ; //X3_ORDEM
	'MGE_CTDIG'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0223															, ; //X3_TITULO - 'Digito Verif'
	STR0223															, ; //X3_TITSPA
	STR0223															, ; //X3_TITENG
	STR0224												, ; //X3_DESCRIC - 'Controla digito verific.?'
	STR0224												, ; //X3_DESCSPA
	STR0224												, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX - '1=Sim;2=Nao'
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'MGE_CVC'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0225																	, ; //X3_TITULO - 'CVC'
	STR0225																	, ; //X3_TITSPA
	STR0225																	, ; //X3_TITENG
	STR0226														, ; //X3_DESCRIC - 'Necessita CVC?'
	STR0226														, ; //X3_DESCSPA
	STR0226														, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX - '1=Sim;2=Nao'
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'24'																	, ; //X3_ORDEM
	'MGE_TMCVC'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0227																, ; //X3_TITULO - 'Tam. CVC'
	STR0227																, ; //X3_TITSPA
	STR0227																, ; //X3_TITENG
	STR0228															, ; //X3_DESCRIC - 'Tamanho CVC'
	STR0228															, ; //X3_DESCSPA
	STR0228															, ; //X3_DESCENG
	'99'																	, ; //X3_PICTURE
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'25'																	, ; //X3_ORDEM
	'MGE_DTEFT'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0229															, ; //X3_TITULO - 'Dt. Efetiva'
	STR0229															, ; //X3_TITSPA
	STR0229															, ; //X3_TITENG
	STR0230												, ; //X3_DESCRIC - 'Necessita de dt. efetiva?'
	STR0230												, ; //X3_DESCSPA
	STR0230												, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX - '1=Sim;2=Nao'
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'26'																	, ; //X3_ORDEM
	'MGE_ULTDG'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0231															, ; //X3_TITULO - 'Ultimos Digt'
	STR0231															, ; //X3_TITSPA
	STR0231															, ; //X3_TITENG
	STR0232												, ; //X3_DESCRIC - 'Necessita ultimos digitos'
	STR0232												, ; //X3_DESCSPA
	STR0232												, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX - '1=Sim;2=Nao'
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'27'																	, ; //X3_ORDEM
	'MGE_PIN'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0233																	, ; //X3_TITULO - 'PIN'
	STR0233																	, ; //X3_TITSPA
	STR0233																	, ; //X3_TITENG
	STR0234														, ; //X3_DESCRIC - 'Necessita PIN?'
	STR0234														, ; //X3_DESCSPA
	STR0234														, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX - '1=Sim;2=Nao'
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME
                                                                                         
aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'28'																	, ; //X3_ORDEM
	'MGE_REQCON'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0601																	, ; //X3_TITULO - Requerido Conta
	STR0601																	, ; //X3_TITSPA
	STR0601																	, ; //X3_TITENG
	STR0601																	, ; //X3_DESCRIC - 'Requerido Conta'
	STR0601																	, ; //X3_DESCSPA
	STR0601																	, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151													  				, ; //X3_CBOX - '1=Sim;2=Nao'
	STR0151																	, ; //X3_CBOXSPA
	STR0151														  			, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'29'																	, ; //X3_ORDEM
	'MGE_POSFLG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0149																, ; //X3_TITULO - 'Flag POS'
	STR0149																, ; //X3_TITSPA
	STR0149																, ; //X3_TITENG
	STR0150													, ; //X3_DESCRIC - 'Flag integracao POS'
	STR0150													, ; //X3_DESCSPA
	STR0150													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX - '1=Sim;2=Nao'
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGE'																	, ; //X3_ARQUIVO
	'30'																	, ; //X3_ORDEM
	'MGE_POSDTE'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0154															, ; //X3_TITULO - 'Dt. Exp. POS'
	STR0154																, ; //X3_TITSPA
	STR0154															, ; //X3_TITENG
	STR0155													, ; //X3_DESCRIC - 'Data de export. POS'
	STR0155													, ; //X3_DESCSPA
	STR0155													, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

//
// Campos Tabela MGF
//
aAdd( aSX3, { ;
	'MGF'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MGF_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0169																, ; //X3_TITULO - 'Filial'
	STR0169																, ; //X3_TITSPA
	STR0169																, ; //X3_TITENG
	STR0170																, ; //X3_DESCRIC - 'Filial do Sistema'
	STR0170																, ; //X3_DESCSPA
	STR0170																, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	''																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGF'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MGF_CDPEST'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0235																, ; //X3_TITULO - 'Codigo'
	STR0235																, ; //X3_TITSPA
	STR0235																, ; //X3_TITENG
	STR0236												, ; //X3_DESCRIC - 'Codigo da parametrizacao'
	STR0236												, ; //X3_DESCSPA
	STR0236												, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGF'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MGF_FORMPG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0183															, ; //X3_TITULO - 'Forma Pgto.'
	STR0183															, ; //X3_TITSPA
	STR0183															, ; //X3_TITENG
	STR0184															, ; //X3_DESCRIC - 'Forma de Pagamento'
	STR0184															, ; //X3_DESCSPA
	STR0184															, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGF'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MGF_DESCPG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0237															, ; //X3_TITULO - 'Desc.Pagto'
	STR0237															, ; //X3_TITSPA
	STR0237															, ; //X3_TITENG
	STR0238												, ; //X3_DESCRIC - 'Descricao da Forma de Pag'
	STR0238												, ; //X3_DESCSPA
	STR0238												, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGF'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MGF_ACEITO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0239															, ; //X3_TITULO - 'Pgto Aceito?'
	STR0239															, ; //X3_TITSPA
	STR0239															, ; //X3_TITENG
	STR0240														, ; //X3_DESCRIC - 'Pagamento Aceito?'
	STR0240														, ; //X3_DESCSPA
	STR0240														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX - '1=Sim;2=Nao'
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGF'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MGF_TROCO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0241																, ; //X3_TITULO - 'Troco?'
	STR0241																, ; //X3_TITSPA
	STR0241																, ; //X3_TITENG
	STR0242														, ; //X3_DESCRIC - 'Permite Troco?'
	STR0242														, ; //X3_DESCSPA
	STR0242														, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX - '1=Sim;2=Nao'
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGF'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MGF_MAXTRC'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	16																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0243																, ; //X3_TITULO - 'Max.Troco'
	STR0243																, ; //X3_TITSPA
	STR0243																, ; //X3_TITENG
	STR0244																, ; //X3_DESCRIC - 'Val maximo troco'
	STR0244																, ; //X3_DESCSPA
	STR0244																, ; //X3_DESCENG
	'@E 9,999,999,999,999.99'												, ; //X3_PICTURE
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGF'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'MGF_METPAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0245															, ; //X3_TITULO - 'Metodo Pgto'
	STR0245															, ; //X3_TITSPA
	STR0245															, ; //X3_TITENG
	STR0246												, ; //X3_DESCRIC - 'Metodo de verific de ptgo'
	STR0246												, ; //X3_DESCSPA
	STR0246												, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0247														, ; //X3_CBOX - '0=Nenhum;3=VTOL'
	STR0247														, ; //X3_CBOXSPA
	STR0247														, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGF'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'MGF_ABRGAV'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0248															, ; //X3_TITULO - 'Abre Gaveta?'
	STR0248															, ; //X3_TITSPA
	STR0248															, ; //X3_TITENG
	STR0248															, ; //X3_DESCRIC
	STR0248															, ; //X3_DESCSPA
	STR0248															, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX - '1=Sim;2=Nao'
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGF'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'MGF_VENDAS'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0249																, ; //X3_TITULO - 'Vendas?'
	STR0249																, ; //X3_TITSPA
	STR0249																, ; //X3_TITENG
	STR0250														, ; //X3_DESCRIC - 'Permite Vendas?'
	STR0250														, ; //X3_DESCSPA
	STR0250														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX - '1=Sim;2=Nao'
	STR0151																, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGF'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'MGF_DEVOLU'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0251															, ; //X3_TITULO - 'Devolucao?'
	STR0251															, ; //X3_TITSPA
	STR0251															, ; //X3_TITENG
	STR0252													, ; //X3_DESCRIC - 'Permite Devolucao?'
	STR0252													, ; //X3_DESCSPA
	STR0252													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX - '1=Sim;2=Nao'
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGF'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'MGF_GRPEST'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0253															, ; //X3_TITULO - 'Grp Estacao'
	STR0253															, ; //X3_TITSPA
	STR0253															, ; //X3_TITENG
	STR0254														, ; //X3_DESCRIC - 'Grupo de Estacao'
	STR0254														, ; //X3_DESCSPA
	STR0254														, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGF'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'MGF_CODLOJ'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0255																	, ; //X3_TITULO - 'Loja'
	STR0255																, ; //X3_TITSPA
	STR0255																	, ; //X3_TITENG
	STR0256														, ; //X3_DESCRIC - 'Codigo da Loja'
	STR0256														, ; //X3_DESCSPA
	STR0256														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SM0'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGF'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'MGF_CODSLG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0257																, ; //X3_TITULO - 'Cod. SLG'
	STR0257																, ; //X3_TITSPA
	STR0257																, ; //X3_TITENG
	STR0258															, ; //X3_DESCRIC - 'Codigo SLG'
	STR0258															, ; //X3_DESCSPA
	STR0258															, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGF'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'MGF_POSFLG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0149																, ; //X3_TITULO - 'Flag POS'
	STR0149																, ; //X3_TITSPA
	STR0149																, ; //X3_TITENG
	STR0150													, ; //X3_DESCRIC - 'Flag Integracao POS'
	STR0150													, ; //X3_DESCSPA
	STR0150													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX - '1=Sim;2=Nao'
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGF'																	, ; //X3_ARQUIVO
	'16'																	, ; //X3_ORDEM
	'MGF_POSDTE'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0154															, ; //X3_TITULO - 'Dt. Exp. POS'
	STR0154																, ; //X3_TITSPA
	STR0154															, ; //X3_TITENG
	STR0155												, ; //X3_DESCRIC - 'Data de export. POS'
	STR0155												, ; //X3_DESCSPA
	STR0155												, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

//
// Campos Tabela MGG
//
aAdd( aSX3, { ;
	'MGG'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MGG_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0169																, ; //X3_TITULO - 'Filial'
	STR0169																, ; //X3_TITSPA
	STR0169																, ; //X3_TITENG
	STR0170														, ; //X3_DESCRIC - 'Filial do Sistema'
	STR0170														, ; //X3_DESCSPA
	STR0170														, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	''																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGG'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MGG_CDPLPG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0259															, ; //X3_TITULO - 'Cod Plano Pg'
	STR0259															, ; //X3_TITSPA
	STR0259															, ; //X3_TITENG
	STR0260												, ; //X3_DESCRIC - 'Codigo do Plano de Pagto'
	STR0260												, ; //X3_DESCSPA
	STR0260												, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGG'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MGG_CDPEST'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0261	   																, ; //X3_TITULO - 'Cod Par Esta'
	STR0261																	, ; //X3_TITSPA
	STR0261																	, ; //X3_TITENG
	STR0262																	, ; //X3_DESCRIC - 'Codigo Parametro Estacao'
	STR0262																	, ; //X3_DESCSPA
	STR0262																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'MGF'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGG'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MGG_IDPLPG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0263															, ; //X3_TITULO - 'Id Plano Pag'
	STR0263															, ; //X3_TITSPA
	STR0263															, ; //X3_TITENG
	STR0264												, ; //X3_DESCRIC - 'Id do plano de Pagamento'
	STR0264												, ; //X3_DESCSPA
	STR0264												, ; //X3_DESCENG
	'@'																		, ; //X3_PICTURE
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
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGG'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MGG_DESPLA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	70																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0265															, ; //X3_TITULO - 'Desc Plan Pg'
	STR0265															, ; //X3_TITSPA
	STR0265															, ; //X3_TITENG
	STR0266												, ; //X3_DESCRIC - 'Descricao Plano Pagamento'
	STR0266												, ; //X3_DESCSPA
	STR0266												, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGG'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MGG_CDVTOL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0267																, ; //X3_TITULO - 'Cod. VTOL'
	STR0267																, ; //X3_TITSPA
	STR0267																, ; //X3_TITENG
	STR0268															, ; //X3_DESCRIC - 'Codigo VTOL'
	STR0268															, ; //X3_DESCSPA
	STR0268															, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0598											   						, ; //X3_CBOX
	STR0598																	, ; //X3_CBOXSPA
	STR0598																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGG'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MGG_CODLOJ'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0255																	, ; //X3_TITULO - 'Loja'
	STR0255																, ; //X3_TITSPA
	STR0255																	, ; //X3_TITENG
	STR0256														, ; //X3_DESCRIC - 'Codigo da Loja'
	STR0256														, ; //X3_DESCSPA
	STR0256														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SM0'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGG'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'MGG_CODSLG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0257																, ; //X3_TITULO - 'Cod. SLG'
	STR0257																, ; //X3_TITSPA
	STR0257																, ; //X3_TITENG
	STR0258															, ; //X3_DESCRIC - 'Codigo SLG'
	STR0258															, ; //X3_DESCSPA
	STR0258															, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGG'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'MGG_CONDPG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0269															, ; //X3_TITULO - 'Cond Pagto'
	STR0269																, ; //X3_TITSPA
	STR0269															, ; //X3_TITENG
	STR0270													, ; //X3_DESCRIC - 'Condicao Pagamento'
	STR0270													, ; //X3_DESCSPA
	STR0270													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SE4'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGG'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'MGG_POSFLG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0149																, ; //X3_TITULO - 'Flag POS'
	STR0149																, ; //X3_TITSPA
	STR0149																, ; //X3_TITENG
	STR0150													, ; //X3_DESCRIC - 'Flag integracao POS'
	STR0150													, ; //X3_DESCSPA
	STR0150													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX - '1=Sim;2=Nao'
	STR0151																, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGG'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'MGG_POSDTE'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0154															, ; //X3_TITULO - 'Dt. Exp. POS'
	STR0154																, ; //X3_TITSPA
	STR0154															, ; //X3_TITENG
	STR0155												, ; //X3_DESCRIC - 'Data de export. POS'
	STR0155												, ; //X3_DESCSPA
	STR0155												, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

//
// Campos Tabela MGH
//
aAdd( aSX3, { ;
	'MGH'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MGH_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0169																, ; //X3_TITULO - 'Filial'
	STR0169																, ; //X3_TITSPA
	STR0169																, ; //X3_TITENG
	STR0170														, ; //X3_DESCRIC - 'Filial do Sistema'
	STR0170														, ; //X3_DESCSPA
	STR0170														, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	''																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGH'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MGH_CDPLPG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0259																	, ; //X3_TITULO - 'Cod Plano Pg'
	STR0259																	, ; //X3_TITSPA
	STR0259																	, ; //X3_TITENG
	STR0260																	, ; //X3_DESCRIC - 'Codigo Plano de Pagamento'
	STR0260																	, ; //X3_DESCSPA
	STR0260																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'MGG'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGH'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MGH_CDPLCT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0271															, ; //X3_TITULO - 'Cd. Plan Cot'
	STR0271															, ; //X3_TITSPA
	STR0271															, ; //X3_TITENG
	STR0272												, ; //X3_DESCRIC - 'Codigo do Plano de Cotas'
	STR0272												, ; //X3_DESCSPA
	STR0272												, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGH'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MGH_QTDPAR'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0273															, ; //X3_TITULO - 'Qtd Parcelas'
	STR0273															, ; //X3_TITSPA
	STR0273															, ; //X3_TITENG
	STR0274												, ; //X3_DESCRIC - 'Quantidade de Parcelas'
	STR0274												, ; //X3_DESCSPA
	STR0274												, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGH'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MGH_TAXA'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0275																, ; //X3_TITULO - 'Encargos'
	STR0275																, ; //X3_TITSPA
	STR0275																, ; //X3_TITENG
	STR0275																, ; //X3_DESCRIC
	STR0275																, ; //X3_DESCSPA
	STR0275																, ; //X3_DESCENG
	'@E 99.99'															, ; //X3_PICTURE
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGH'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MGH_CONDPG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0269															, ; //X3_TITULO - 'Cond Pagto'
	STR0269															, ; //X3_TITSPA
	STR0269															, ; //X3_TITENG
	STR0270													, ; //X3_DESCRIC - 'Condicao de Pagamento'
	STR0270													, ; //X3_DESCSPA
	STR0270													, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGH'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MGH_CODLOJ'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0255																	, ; //X3_TITULO - 'Loja'
	STR0255																	, ; //X3_TITSPA
	STR0255																	, ; //X3_TITENG
	STR0256														, ; //X3_DESCRIC - 'Codigo da Loja'
	STR0256														, ; //X3_DESCSPA
	STR0256														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SM0'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGH'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'MGH_POSDTE'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0154															, ; //X3_TITULO - 'Dt. Exp. POS'
	STR0154															, ; //X3_TITSPA
	STR0154															, ; //X3_TITENG
	STR0155												, ; //X3_DESCRIC - 'Data de export. POS'
	STR0155												, ; //X3_DESCSPA
	STR0155												, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGH'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'MGH_POSFLG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0149																, ; //X3_TITULO - "Flag POS"
	STR0149																, ; //X3_TITSPA
	STR0149																, ; //X3_TITENG
	STR0150														, ; //X3_DESCRIC - 'Flag integracao POS'
	STR0150														, ; //X3_DESCSPA
	STR0150														, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX - '1=Sim;2=Nao'
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

//
// Campos Tabela MGI
//
aAdd( aSX3, { ;
	'MGI'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'MGI_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0169																, ; //X3_TITULO - 'Filial
	STR0169																, ; //X3_TITSPA
	STR0169																, ; //X3_TITENG
	STR0170														, ; //X3_DESCRIC - 'Filial do Sistema'
	STR0170														, ; //X3_DESCSPA
	STR0170														, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	''																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	''																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGI'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'MGI_FORMPG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0183	   																, ; //X3_TITULO - 'Forma Pgto.'
	STR0183																	, ; //X3_TITSPA
	STR0183																	, ; //X3_TITENG
	STR0184																	, ; //X3_DESCRIC - 'Forma de pagamento'
	STR0184																	, ; //X3_DESCSPA
	STR0184																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SAE'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGI'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MGI_CDPRFX'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0276															, ; //X3_TITULO - 'Cod. Prefixo'
	STR0276															, ; //X3_TITSPA
	STR0276															, ; //X3_TITENG
	STR0277														, ; //X3_DESCRIC - 'Codigo do Prefixo'
	STR0277														, ; //X3_DESCSPA
	STR0277														, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGI'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'MGI_PREDE'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	25																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0278															, ; //X3_TITULO - 'Prefixo De'
	STR0278															, ; //X3_TITSPA
	STR0278															, ; //X3_TITENG
	STR0278															, ; //X3_DESCRIC
	STR0278															, ; //X3_DESCSPA
	STR0278															, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGI'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'MGI_PREATE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	25																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0279															, ; //X3_TITULO - 'Prefixo Ate'
	STR0279															, ; //X3_TITSPA
	STR0279															, ; //X3_TITENG
	STR0279															, ; //X3_DESCRIC
	STR0279															, ; //X3_DESCSPA
	STR0279															, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGI'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'MGI_TAMPRE'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0211															, ; //X3_TITULO - 'Tam. Prefixo'
	STR0211															, ; //X3_TITSPA
	STR0211															, ; //X3_TITENG
	STR0212													, ; //X3_DESCRIC - 'Tamanho do Prefixo'
	STR0212													, ; //X3_DESCSPA
	STR0212													, ; //X3_DESCENG
	'99'																	, ; //X3_PICTURE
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
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGI'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'MGI_TAMBIN'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0280															, ; //X3_TITULO - 'Tamanho Bin'
	STR0280															, ; //X3_TITSPA
	STR0280															, ; //X3_TITENG
	STR0281													, ; //X3_DESCRIC - 'Tamanho Bin do Cartao'
	STR0281													, ; //X3_DESCSPA
	STR0281													, ; //X3_DESCENG
	'99'																	, ; //X3_PICTURE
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
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGI'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'MGI_ENABLE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0282															, ; //X3_TITULO - 'Habilitado'
	STR0282															, ; //X3_TITSPA
	STR0282															, ; //X3_TITENG
	STR0282															, ; //X3_DESCRIC
	STR0282															, ; //X3_DESCSPA
	STR0282															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX - '1=Sim;2=Nao'
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGI'																	, ; //X3_ARQUIVO
	'09'																	, ; //X3_ORDEM
	'MGI_TIPO'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0283																	, ; //X3_TITULO - 'Tipo'
	STR0283																	, ; //X3_TITSPA
	STR0283																	, ; //X3_TITENG
	STR0284														, ; //X3_DESCRIC - 'Tipo do Cartao'
	STR0284														, ; //X3_DESCSPA
	STR0284														, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	'€'																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0285													, ; //X3_CBOX   - 'C=Credito;D=Debito'
	STR0285													, ; //X3_CBOXSPA
	STR0285													, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGI'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'MGI_CODSAE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0286																, ; //X3_TITULO - 'Admin Fin'
	STR0286																, ; //X3_TITSPA
	STR0286																, ; //X3_TITENG
	STR0287												, ; //X3_DESCRIC - 'Administradora Financeira'
	STR0287												, ; //X3_DESCSPA
	STR0287												, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SAE'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGI'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'MGI_POSDTE'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0154															, ; //X3_TITULO - 'Dt. Exp. POS'
	STR0154															, ; //X3_TITSPA
	STR0154															, ; //X3_TITENG
	STR0155												, ; //X3_DESCRIC - 'Data de export. POS'
	STR0155												, ; //X3_DESCSPA
	STR0155												, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'MGI'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'MGI_POSFLG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0149																, ; //X3_TITULO - "Flag POS"
	STR0149																, ; //X3_TITSPA
	STR0149																, ; //X3_TITENG
	STR0150													, ; //X3_DESCRIC - 'Flag integracao POS'
	STR0150													, ; //X3_DESCSPA
	STR0150													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX - '1=Sim;2=Nao'
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

//
// Campos Tabela NNR
//
aAdd( aSX3, { ;
	'NNR'																	, ; //X3_ARQUIVO
	'10'																	, ; //X3_ORDEM
	'NNR_POSFLG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0149																	, ; //X3_TITULO - "Flag POS"
	STR0149																	, ; //X3_TITSPA
	STR0149																	, ; //X3_TITENG
	STR0150																	, ; //X3_DESCRIC - 'Flag integracao POS'
	STR0150																	, ; //X3_DESCSPA
	STR0150																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151																	, ; //X3_CBOX
	STR0151																	, ; //X3_CBOXSPA
	STR0151																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'NNR'																	, ; //X3_ARQUIVO
	'11'																	, ; //X3_ORDEM
	'NNR_POSDTE'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0154																	, ; //X3_TITULO
	STR0154																	, ; //X3_TITSPA
	STR0154																	, ; //X3_TITENG
	STR0155																	, ; //X3_DESCRIC
	STR0155																	, ; //X3_DESCSPA
	STR0155																	, ; //X3_DESCENG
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
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

//
// Campos Tabela SA1
//
aAdd( aSX3, { ;
	'SA1'																	, ; //X3_ARQUIVO
	'L2'																	, ; //X3_ORDEM
	'A1_POSFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0149																	, ; //X3_TITULO
	STR0149																	, ; //X3_TITSPA
	STR0149																	, ; //X3_TITENG
	STR0150																	, ; //X3_DESCRIC
	STR0150																	, ; //X3_DESCSPA
	STR0150																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151																	, ; //X3_CBOX
	STR0151																	, ; //X3_CBOXSPA
	STR0151																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'5'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SA1'																	, ; //X3_ARQUIVO
	'L3'																	, ; //X3_ORDEM
	'A1_POSDTEX'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0154																	, ; //X3_TITULO
	STR0154																	, ; //X3_TITSPA
	STR0154																	, ; //X3_TITENG
	STR0155																	, ; //X3_DESCRIC
	STR0155																	, ; //X3_DESCSPA
	STR0155																	, ; //X3_DESCENG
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
	'5'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

//
// Campos Tabela SA2
//
aAdd( aSX3, { ;
	'SA2'																	, ; //X3_ARQUIVO
	'G1'																	, ; //X3_ORDEM
	'A2_POSFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0149											   						, ; //X3_TITULO
	STR0149																	, ; //X3_TITSPA
	STR0149																	, ; //X3_TITENG
	STR0150																	, ; //X3_DESCRIC
	STR0150																	, ; //X3_DESCSPA
	STR0150																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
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
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151																	, ; //X3_CBOX
	STR0151																	, ; //X3_CBOXSPA
	STR0151																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'8'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SA2'																	, ; //X3_ARQUIVO
	'C0'																	, ; //X3_ORDEM
	'A2_MSBLQL'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0411																	, ; //X3_TITULO
	STR0411																	, ; //X3_TITSPA
	STR0411																	, ; //X3_TITENG
	STR0412																	, ; //X3_DESCRIC
	STR0412																	, ; //X3_DESCSPA
	STR0412																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0413																	, ; //X3_CBOX //'1=Sim;2=Nao'
	STR0413																	, ; //X3_CBOXSPA
	STR0413																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		} ) //X3_PYME

//
// Campos Tabela SAE
//
aAdd( aSX3, { ;
	'SAE'																	, ; //X3_ARQUIVO
	'25'																	, ; //X3_ORDEM
	'AE_POSDTE'																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0154																	, ; //X3_TITULO
	STR0154																	, ; //X3_TITSPA
	STR0154																	, ; //X3_TITENG
	STR0155																	, ; //X3_DESCRIC
	STR0155																	, ; //X3_DESCSPA
	STR0155																	, ; //X3_DESCENG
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
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SAE'																	, ; //X3_ARQUIVO
	'26'																	, ; //X3_ORDEM
	'AE_POSFLG'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0149																	, ; //X3_TITULO
	STR0149																	, ; //X3_TITSPA
	STR0149																	, ; //X3_TITENG
	STR0150																	, ; //X3_DESCRIC
	STR0150																	, ; //X3_DESCSPA
	STR0150																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151																	, ; //X3_CBOX
	STR0151																	, ; //X3_CBOXSPA
	STR0151																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SAE'																	, ; //X3_ARQUIVO
	'27'																	, ; //X3_ORDEM
	'AE_MSBLQL'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0411																	, ; //X3_TITULO
	STR0411																	, ; //X3_TITSPA
	STR0411																	, ; //X3_TITENG
	STR0412																	, ; //X3_DESCRIC
	STR0412																	, ; //X3_DESCSPA
	STR0412																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0413																	, ; //X3_CBOX //'1=Sim;2=Nao'
	STR0413																	, ; //X3_CBOXSPA
	STR0413																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		} ) //X3_PYME

//
// Campos Tabela SAH
//
aAdd( aSX3, { ;
	'SAH'																	, ; //X3_ARQUIVO
	'12'																	, ; //X3_ORDEM
	'AH_POSFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0149																	, ; //X3_TITULO
	STR0149																	, ; //X3_TITSPA
	STR0149																	, ; //X3_TITENG
	STR0150																	, ; //X3_DESCRIC
	STR0150																	, ; //X3_DESCSPA
	STR0150																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151																	, ; //X3_CBOX
	STR0151																	, ; //X3_CBOXSPA
	STR0151																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SAH'																	, ; //X3_ARQUIVO
	'13'																	, ; //X3_ORDEM
	'AH_POSDTEX'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0154																	, ; //X3_TITULO
	STR0154																	, ; //X3_TITSPA
	STR0154																	, ; //X3_TITENG
	STR0155																	, ; //X3_DESCRIC
	STR0155																	, ; //X3_DESCSPA
	STR0155																	, ; //X3_DESCENG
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
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SAH'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'AH_QTDDEC'																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0288																	, ; //X3_TITULO - 'Qtd Decimais'
	STR0288																	, ; //X3_TITSPA
	STR0288																	, ; //X3_TITENG
	STR0289																	, ; //X3_DESCRIC - 'Qtde de decimais'
	STR0289																	, ; //X3_DESCSPA
	STR0289																	, ; //X3_DESCENG
	'@E 999999999'															, ; //X3_PICTURE
	'Positivo()'															, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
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
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SAH'																	, ; //X3_ARQUIVO
	'15'																	, ; //X3_ORDEM
	'AH_MSBLQL'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0411																	, ; //X3_TITULO
	STR0411																	, ; //X3_TITSPA
	STR0411																	, ; //X3_TITENG
	STR0412																	, ; //X3_DESCRIC
	STR0412																	, ; //X3_DESCSPA
	STR0412																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0413																	, ; //X3_CBOX //'1=Sim;2=Nao'
	STR0413																	, ; //X3_CBOXSPA
	STR0413																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		} ) //X3_PYME

//
// Campos Tabela SB0
//
aAdd( aSX3, { ;
	'SB0'																	, ; //X3_ARQUIVO
	'38'																	, ; //X3_ORDEM
	'B0_VENDA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0290																	, ; //X3_TITULO - 'Venda'
	STR0290																	, ; //X3_TITSPA
	STR0290																	, ; //X3_TITENG
	STR0291																	, ; //X3_DESCRIC - 'Produto a venda?'
	STR0291																	, ; //X3_DESCSPA
	STR0291																	, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151																	, ; //X3_CBOX
	STR0151																	, ; //X3_CBOXSPA
	STR0151																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB0'																	, ; //X3_ARQUIVO
	'39'																	, ; //X3_ORDEM
	'B0_OBRGPRC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0292															, ; //X3_TITULO - 'Digit. Preco'
	STR0292															, ; //X3_TITSPA
	STR0292															, ; //X3_TITENG
	STR0293												, ; //X3_DESCRIC - 'Requer digitacao preco?'
	STR0293												, ; //X3_DESCSPA
	STR0293												, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB0'																	, ; //X3_ARQUIVO
	'40'																	, ; //X3_ORDEM
	'B0_OBRGQTD'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0294															, ; //X3_TITULO - 'Digit. Qtde'
	STR0294															, ; //X3_TITSPA
	STR0294															, ; //X3_TITENG
	STR0295												, ; //X3_DESCRIC - 'Requer digitacao qtde?'
	STR0295												, ; //X3_DESCSPA
	STR0295												, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB0'																	, ; //X3_ARQUIVO
	'41'																	, ; //X3_ORDEM
	'B0_DIGQTD'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0296															, ; //X3_TITULO - 'Permit. Qtde'
	STR0296															, ; //X3_TITSPA
	STR0296															, ; //X3_TITENG
	STR0297												, ; //X3_DESCRIC - 'Permite digitacao qtde?'
	STR0297												, ; //X3_DESCSPA
	STR0297												, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB0'																	, ; //X3_ARQUIVO
	'42'																	, ; //X3_ORDEM
	'B0_RESTHR'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0298															, ; //X3_TITULO - 'Restr. Hr.'
	STR0298															, ; //X3_TITSPA
	STR0298															, ; //X3_TITENG
	STR0299													, ; //X3_DESCRIC - 'Restricao de hora?'
	STR0299													, ; //X3_DESCSPA
	STR0299													, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB0'																	, ; //X3_ARQUIVO
	'43'																	, ; //X3_ORDEM
	'B0_AUTSUPR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0300															, ; //X3_TITULO - 'Aut.Superior'
	STR0300															, ; //X3_TITSPA
	STR0300															, ; //X3_TITENG
	STR0301												, ; //X3_DESCRIC - 'Autorizacao do Superior?'
	STR0301												, ; //X3_DESCSPA
	STR0301												, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB0'																	, ; //X3_ARQUIVO
	'44'																	, ; //X3_ORDEM
	'B0_OBRGNSR'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0302															, ; //X3_TITULO - 'Dig. Num.Ser'
	STR0302															, ; //X3_TITSPA
	STR0302															, ; //X3_TITENG
	STR0303												, ; //X3_DESCRIC - 'Requer digit. Num. Serie?'
	STR0303												, ; //X3_DESCSPA
	STR0303												, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB0'																	, ; //X3_ARQUIVO
	'45'																	, ; //X3_ORDEM
	'B0_DEVOLV'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0304																, ; //X3_TITULO - 'Devolução'
	STR0304																, ; //X3_TITSPA
	STR0304																, ; //X3_TITENG
	STR0305													, ; //X3_DESCRIC - 'Permite devolucao?'
	STR0305													, ; //X3_DESCSPA
	STR0305													, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB0'																	, ; //X3_ARQUIVO
	'46'																	, ; //X3_ORDEM
	'B0_POSFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0149																, ; //X3_TITULO
	STR0149																, ; //X3_TITSPA
	STR0149																, ; //X3_TITENG
	STR0150													, ; //X3_DESCRIC
	STR0150													, ; //X3_DESCSPA
	STR0150													, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151															, ; //X3_CBOX
	STR0151															, ; //X3_CBOXSPA
	STR0151															, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB0'																	, ; //X3_ARQUIVO
	'47'																	, ; //X3_ORDEM
	'B0_CODMAR'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0306																	, ; //X3_TITULO - 'Código Marca'
	STR0306																	, ; //X3_TITSPA
	STR0306																	, ; //X3_TITENG
	STR0306																	, ; //X3_DESCRIC
	STR0306																	, ; //X3_DESCSPA
	STR0306																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("SX5","OG"+M->B0_CODMAR)'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'OG'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB0'																	, ; //X3_ARQUIVO
	'48'																	, ; //X3_ORDEM
	'B0_TPIVA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0307																	, ; //X3_TITULO - 'Tipo de IVA'
	STR0307																	, ; //X3_TITSPA
	STR0307																	, ; //X3_TITENG
	STR0308																	, ; //X3_DESCRIC - 'Tipo de IVA do produto'
	STR0308																	, ; //X3_DESCSPA
	STR0308																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("SFB")'														, ; //X3_VALID
	Chr(128) + Chr(132) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SFB'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB0'																	, ; //X3_ARQUIVO
	'49'																	, ; //X3_ORDEM
	'B0_ECDTEX'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0154																	, ; //X3_TITULO
	STR0154																	, ; //X3_TITSPA
	STR0154																	, ; //X3_TITENG
	STR0155																	, ; //X3_DESCRIC
	STR0155																	, ; //X3_DESCSPA
	STR0155																	, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SB0'																	, ; //X3_ARQUIVO
	'50'																	, ; //X3_ORDEM
	'B0_QTDFRAC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0409																	, ; //X3_TITULO - 'Per Qtd Frac'
	STR0409																	, ; //X3_TITSPA
	STR0409																	, ; //X3_TITENG
	STR0410																	, ; //X3_DESCRIC - 'Permite qde fracionada?'
	STR0410																	, ; //X3_DESCSPA
	STR0410																	, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151																	, ; //X3_CBOX
	STR0151																	, ; //X3_CBOXSPA
	STR0151																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME
		

aAdd( aSX3, { ;
	'SB0'																	, ; //X3_ARQUIVO
	'51'																	, ; //X3_ORDEM
	'B0_OBRVEN'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0599																	, ; //X3_TITULO - 'Venda'
	STR0599																	, ; //X3_TITSPA
	STR0599																	, ; //X3_TITENG
	STR0600																	, ; //X3_DESCRIC - 'Produto a venda?'
	STR0600																	, ; //X3_DESCSPA
	STR0600																	, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151																	, ; //X3_CBOX
	STR0151																	, ; //X3_CBOXSPA
	STR0151																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME


aAdd( aSX3, { ;
	'SB0'																	, ; //X3_ARQUIVO
	'52'																	, ; //X3_ORDEM
	'B0_CATIVA'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0314																	, ; //X3_TITULO - 'Categ.Item'
	STR0314																	, ; //X3_TITSPA
	STR0314																	, ; //X3_TITENG
	STR0315																	, ; //X3_DESCRIC - 'Categoria Item'
	STR0315																	, ; //X3_DESCSPA
	STR0315																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(132) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'OJ'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME
      

//                          
// Campos Tabela SB1
//
aAdd( aSX3, { ;
	'SB1'																	, ; //X3_ARQUIVO
	'183'																	, ; //X3_ORDEM
	'B1_MSBLQL'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0411																	, ; //X3_TITULO
	STR0411																	, ; //X3_TITSPA
	STR0411																	, ; //X3_TITENG
	STR0412																	, ; //X3_DESCRIC
	STR0412																	, ; //X3_DESCSPA
	STR0412																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0413																	, ; //X3_CBOX //'1=Sim;2=Nao'
	STR0413																	, ; //X3_CBOXSPA
	STR0413																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		} ) //X3_PYME


//
// Campos Tabela SBV
//
aAdd( aSX3, { ;
	'SBV'																	, ; //X3_ARQUIVO
	'07'																	, ; //X3_ORDEM
	'BV_POSFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0149																	, ; //X3_TITULO
	STR0149																	, ; //X3_TITSPA
	STR0149																	, ; //X3_TITENG
	STR0150																	, ; //X3_DESCRIC
	STR0150																	, ; //X3_DESCSPA
	STR0150																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151																	, ; //X3_CBOX
	STR0151																	, ; //X3_CBOXSPA
	STR0151																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SBV'																	, ; //X3_ARQUIVO
	'08'																	, ; //X3_ORDEM
	'BV_POSDTEX'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0154																	, ; //X3_TITULO
	STR0154																	, ; //X3_TITSPA
	STR0154																	, ; //X3_TITENG
	STR0155																	, ; //X3_DESCRIC
	STR0155																	, ; //X3_DESCSPA
	STR0155																	, ; //X3_DESCENG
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
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

//
// Campos Tabela SFB
//
aAdd( aSX3, { ;
	'SFB'																	, ; //X3_ARQUIVO
	'41'																	, ; //X3_ORDEM
	'FB_DATAINI'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0309																	, ; //X3_TITULO - 'Data Inicio'
	STR0309																	, ; //X3_TITSPA
	STR0309																	, ; //X3_TITENG
	STR0310																	, ; //X3_DESCRIC - 'Data de Inicio Vigencia'
	STR0310																	, ; //X3_DESCSPA
	STR0310																	, ; //X3_DESCENG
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
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SFB'																	, ; //X3_ARQUIVO
	'42'																	, ; //X3_ORDEM
	'FB_IMPCAT'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0311															, ; //X3_TITULO - 'Categ.Impos.'
	STR0311															, ; //X3_TITSPA
	STR0311															, ; //X3_TITENG
	STR0312													, ; //X3_DESCRIC - 'Categoria Impostos'
	STR0312													, ; //X3_DESCSPA
	STR0312													, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'OH'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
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
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SFB'																	, ; //X3_ARQUIVO
	'43'																	, ; //X3_ORDEM
	'FB_USOITEM'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0313																	, ; //X3_TITULO - 'Uso Item'
	STR0313																	, ; //X3_TITSPA
	STR0313																	, ; //X3_TITENG
	STR0313																	, ; //X3_DESCRIC
	STR0313																	, ; //X3_DESCSPA
	STR0313																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'OL'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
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
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SFB'																	, ; //X3_ARQUIVO
	'44'																	, ; //X3_ORDEM
	'FB_ITEMCAT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0314																	, ; //X3_TITULO - 'Categ. Item'
	STR0314																	, ; //X3_TITSPA
	STR0314																	, ; //X3_TITENG
	STR0315																	, ; //X3_DESCRIC - 'Categoria de Item'
	STR0315																	, ; //X3_DESCSPA
	STR0315																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'OJ'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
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
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SFB'																	, ; //X3_ARQUIVO
	'45'																	, ; //X3_ORDEM
	'FB_CDREGRA'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0316																	, ; //X3_TITULO - 'Cod. Regra'
	STR0316																	, ; //X3_TITSPA
	STR0316																	, ; //X3_TITENG
	STR0317																	, ; //X3_DESCRIC - 'Codigo da Regra'
	STR0317																	, ; //X3_DESCSPA
	STR0317																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'ON'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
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
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SFB'																	, ; //X3_ARQUIVO
	'46'																	, ; //X3_ORDEM
	'FB_VALBRUT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0318																	, ; //X3_TITULO - 'Valor Bruto'
	STR0318																	, ; //X3_TITSPA
	STR0318																	, ; //X3_TITENG
	STR0319																	, ; //X3_DESCRIC - 'Aplica sobre valor bruto?'
	STR0319																	, ; //X3_DESCSPA
	STR0319																	, ; //X3_DESCENG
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151		 															, ; //X3_CBOX
	STR0151																	, ; //X3_CBOXSPA
	STR0151																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SFB'																	, ; //X3_ARQUIVO
	'47'																	, ; //X3_ORDEM
	'FB_IMPTIPO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0320																	, ; //X3_TITULO - 'Tipo Imposto'
	STR0320																	, ; //X3_TITSPA
	STR0320																	, ; //X3_TITENG
	STR0321																	, ; //X3_DESCRIC - 'Tipo de Imposto'
	STR0321																	, ; //X3_DESCSPA
	STR0321																	, ; //X3_DESCENG
	'@'																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'OI'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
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
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SFB'																	, ; //X3_ARQUIVO
	'48'																	, ; //X3_ORDEM
	'FB_FRMCALC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0322																	, ; //X3_TITULO - 'Forma Calcul'
	STR0322																	, ; //X3_TITSPA
	STR0322																	, ; //X3_TITENG
	STR0323																	, ; //X3_DESCRIC - 'Forma de Cálculo'
	STR0323																	, ; //X3_DESCSPA
	STR0323																	, ; //X3_DESCENG
	'@'																		, ; //X3_PICTURE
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
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0324				, ; //X3_CBOX - '1=Nível de Transação;2=Nível de Item;3=Nível Unitário'
	STR0324				, ; //X3_CBOXSPA
	STR0324				, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SFB'																	, ; //X3_ARQUIVO
	'49'																	, ; //X3_ORDEM
	'FB_POSDTE'																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0154																	, ; //X3_TITULO
	STR0154																	, ; //X3_TITSPA
	STR0154																	, ; //X3_TITENG
	STR0155																	, ; //X3_DESCRIC
	STR0155																	, ; //X3_DESCSPA
	STR0155																	, ; //X3_DESCENG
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
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SFB'																	, ; //X3_ARQUIVO
	'50'																	, ; //X3_ORDEM
	'FB_POSFLG'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0149																	, ; //X3_TITULO
	STR0149																	, ; //X3_TITSPA
	STR0149																	, ; //X3_TITENG
	STR0150																	, ; //X3_DESCRIC
	STR0150																	, ; //X3_DESCSPA
	STR0150																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151																	, ; //X3_CBOX
	STR0151																	, ; //X3_CBOXSPA
	STR0151																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SFB'																	, ; //X3_ARQUIVO
	'51'																	, ; //X3_ORDEM
	'FB_TIPCALC'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0325																	, ; //X3_TITULO - 'Calc Imp Sob'
	STR0325																	, ; //X3_TITSPA
	STR0325																	, ; //X3_TITENG
	STR0326																	, ; //X3_DESCRIC - 'Calcula Imposto Sobre'
	STR0326																	, ; //X3_DESCSPA
	STR0326																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'Pertence("1234")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''				 														, ; //X3_VLDUSER
	STR0327	, ; //X3_CBOX - '1=valor;2=porcent. sobre o valor liquido;3=porcent. sobre total;4=custo'
	STR0327	, ; //X3_CBOXSPA
	STR0327	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SFB'																	, ; //X3_ARQUIVO
	'52'																	, ; //X3_ORDEM
	'FB_MSBLQL'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0411																	, ; //X3_TITULO
	STR0411																	, ; //X3_TITSPA
	STR0411																	, ; //X3_TITENG
	STR0412																	, ; //X3_DESCRIC
	STR0412																	, ; //X3_DESCSPA
	STR0412																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'pertence("12")'														, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"2"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(134) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	'S'																		, ; //X3_PROPRI
	''																		, ; //X3_BROWSE
	''																		, ; //X3_VISUAL
	''																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0413																	, ; //X3_CBOX //'1=Sim;2=Nao'
	STR0413																	, ; //X3_CBOXSPA
	STR0413																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'1'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		} ) //X3_PYME

//
// Campos Tabela SFH
//
aAdd( aSX3, { ;
	'SFH'																	, ; //X3_ARQUIVO
	'14'																	, ; //X3_ORDEM
	'FH_DECRETO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	'Decreto'																, ; //X3_TITULO
	'Decreto'																, ; //X3_TITSPA
	'Decree'																, ; //X3_TITENG
	'No. Decreto'															, ; //X3_DESCRIC
	'Numero Decreto'														, ; //X3_DESCSPA
	'Decree Number'															, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(250) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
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
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	'N'																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	'S'																		} ) //X3_PYME

//Como este campo já faz parte do SX3, altero somente o campo X3_TAMANHO
SX3->(DbSetOrder(2))
If SX3->(DbSeek(PadR('FH_DECRETO',nTamSeek)))
	nI := Len(aSX3)
	For nJ := 1 To Len(aSX3[nI])
		If AllTrim(aEstrut[nJ][1]) == "X3_TAMANHO" //Alterei de 10 para 12
			RecLock("SX3",.F.)
			SX3->(FieldPut(FieldPos(aEstrut[nJ][1]),aSX3[nI][nJ]))
			dbCommit()
			SX3->(MsUnlock())
			Loop
		EndIf
	Next nJ
EndIf


aAdd( aSX3, { ;
	'SFH'																	, ; //X3_ARQUIVO
	'27'																	, ; //X3_ORDEM
	'FH_CATCLI'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0328																	, ; //X3_TITULO - 'Cod Categ.'
	STR0328																	, ; //X3_TITSPA
	STR0328																	, ; //X3_TITENG
	STR0329																	, ; //X3_DESCRIC - 'Codigo da Categoria'
	STR0329																	, ; //X3_DESCSPA
	STR0329																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	'ExistCpo("SX5","OH"+M->FH_CATCLI)'										, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'OH'																	, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'S'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''								   										, ; //X3_VLDUSER
	''																		, ; //X3_CBOX
	''																		, ; //X3_CBOXSPA
	''																		, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SFH'																	, ; //X3_ARQUIVO
	'28'																	, ; //X3_ORDEM
	'FH_CODTAX'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0330																	, ; //X3_TITULO - 'Cod. Clas Tx'
	STR0330																	, ; //X3_TITSPA
	STR0330																	, ; //X3_TITENG
	STR0331																	, ; //X3_DESCRIC - 'Cod Classe da Taxa'
	STR0331																	, ; //X3_DESCSPA
	STR0331																	, ; //X3_DESCENG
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
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	'1'																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

//
// Campos Tabela SL1
//
aAdd( aSX3, { ;
	'SL1'																	, ; //X3_ARQUIVO
	'J0'																	, ; //X3_ORDEM
	'L1_ORCPOS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0332																	, ; //X3_TITULO - 'Nr.Orc.POS'
	STR0332																	, ; //X3_TITSPA
	STR0332																	, ; //X3_TITENG
	STR0333																	, ; //X3_DESCRIC - 'Numero orcamento/venda nº.'
	STR0333																	, ; //X3_DESCSPA
	STR0333																	, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SL1'																	, ; //X3_ARQUIVO
	'J2'																	, ; //X3_ORDEM
	'L1_ERGRVBT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	130																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0587																	, ; //X3_TITULO - 'Nr.Orc.POS'
	STR0587																	, ; //X3_TITSPA
	STR0587																	, ; //X3_TITENG
	STR0588																	, ; //X3_DESCRIC - 'Erro GravaBatch'
	STR0588																	, ; //X3_DESCSPA
	STR0588																	, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

//
// Campos Tabela SL2
//
aAdd( aSX3, { ;
	'SL2'																	, ; //X3_ARQUIVO
	'D8'																	, ; //X3_ORDEM
	'L2_IDPROMO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0334																, ; //X3_TITULO - 'Id. Promo'
	STR0334																, ; //X3_TITSPA
	STR0334																, ; //X3_TITENG
	STR0335												, ; //X3_DESCRIC - 'Codigo Promocao(Modulo Pr'
	STR0335												, ; //X3_DESCSPA
	STR0335												, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

//
// Campos Tabela SLG
//
aAdd( aSX3, { ;
	'SLG'																	, ; //X3_ARQUIVO
	'82'																	, ; //X3_ORDEM
	'LG_POSFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0149																	, ; //X3_TITULO
	STR0149																	, ; //X3_TITSPA
	STR0149																	, ; //X3_TITENG
	STR0150																	, ; //X3_DESCRIC
	STR0150																	, ; //X3_DESCSPA
	STR0150																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151																	, ; //X3_CBOX
	STR0151																	, ; //X3_CBOXSPA
	STR0151																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SLG'																	, ; //X3_ARQUIVO
	'83'																	, ; //X3_ORDEM
	'LG_POSDTEX'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0154																	, ; //X3_TITULO
	STR0154																	, ; //X3_TITSPA
	STR0154																	, ; //X3_TITENG
	STR0155																	, ; //X3_DESCRIC
	STR0155																	, ; //X3_DESCSPA
	STR0155																	, ; //X3_DESCENG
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
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

//
// Campos Tabela SLJ
//
aAdd( aSX3, { ;
	'SLJ'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'LJ_POSFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0149																	, ; //X3_TITULO
	STR0149																	, ; //X3_TITSPA
	STR0149																	, ; //X3_TITENG
	STR0150																	, ; //X3_DESCRIC
	STR0150																	, ; //X3_DESCSPA
	STR0150																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	'"1"'																	, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151																	, ; //X3_CBOX
	STR0151					   												, ; //X3_CBOXSPA
	STR0151																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SLJ'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'LJ_POSDTEX'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0154																	, ; //X3_TITULO
	STR0154																	, ; //X3_TITSPA
	STR0154																	, ; //X3_TITENG
	STR0155																	, ; //X3_DESCRIC
	STR0155																	, ; //X3_DESCSPA
	STR0155																	, ; //X3_DESCENG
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
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SLJ'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'LJ_IMPCAT'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0311																	, ; //X3_TITULO
	STR0311																	, ; //X3_TITSPA
	STR0311																	, ; //X3_TITENG
	STR0312																	, ; //X3_DESCRIC
	STR0312																	, ; //X3_DESCSPA
	STR0312																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'OH'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME


aAdd( aSX3, { ;
	'SLJ'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'LJ_CODSAFE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0585																	, ; //X3_TITULO   //Cod.Safe    
	STR0585																	, ; //X3_TITSPA
	STR0585																	, ; //X3_TITENG
	STR0586																	, ; //X3_DESCRIC  //Codigo Safe              
	STR0586																	, ; //X3_DESCSPA
	STR0586																	, ; //X3_DESCENG
	'@!'																	, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'SA6'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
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
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME


//
// Campos Tabela SLK
//
aAdd( aSX3, { ;
	'SLK'																	, ; //X3_ARQUIVO
	'05'																	, ; //X3_ORDEM
	'LK_POSFLAG'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0149																	, ; //X3_TITULO
	STR0149																	, ; //X3_TITSPA
	STR0149																	, ; //X3_TITENG
	STR0150																	, ; //X3_DESCRIC
	STR0150																	, ; //X3_DESCSPA
	STR0150																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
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
	''																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	'A'																		, ; //X3_VISUAL
	'R'																		, ; //X3_CONTEXT
	''																		, ; //X3_OBRIGAT
	''																		, ; //X3_VLDUSER
	STR0151																	, ; //X3_CBOX
	STR0151																	, ; //X3_CBOXSPA
	STR0151																	, ; //X3_CBOXENG
	''																		, ; //X3_PICTVAR
	''																		, ; //X3_WHEN
	''																		, ; //X3_INIBRW
	''																		, ; //X3_GRPSXG
	'2'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SLK'																	, ; //X3_ARQUIVO
	'06'																	, ; //X3_ORDEM
	'LK_POSDTEX'															, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0154																	, ; //X3_TITULO
	STR0154																	, ; //X3_TITSPA
	STR0154																	, ; //X3_TITENG
	STR0155																	, ; //X3_DESCRIC
	STR0155																	, ; //X3_DESCSPA
	STR0155																	, ; //X3_DESCENG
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
	'1'																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

//
// Campos Tabela SLQ
//
aAdd( aSX3, { ;
	'SLQ'																	, ; //X3_ARQUIVO
	'F1'																	, ; //X3_ORDEM
	'LQ_ORCPOS'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0332															, ; //X3_TITULO-'Nr.Orc.POS'
	STR0332															, ; //X3_TITSPA
	STR0332															, ; //X3_TITENG
	STR0333												, ; //X3_DESCRIC-'Numero orcamento/venda nº.'
	STR0333												, ; //X3_DESCSPA
	STR0333												, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SLQ'																	, ; //X3_ARQUIVO
	'F2'																	, ; //X3_ORDEM
	'LQ_ERGRVBT'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	130																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0587																	, ; //X3_TITULO - 'Erro GrvBat'
	STR0587																	, ; //X3_TITSPA
	STR0587																	, ; //X3_TITENG
	STR0588																	, ; //X3_DESCRIC - 'Erro GravaBatch'
	STR0588																	, ; //X3_DESCSPA
	STR0588																	, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

//
// Campos Tabela SLR
//
aAdd( aSX3, { ;
	'SLR'																	, ; //X3_ARQUIVO
	'D1'																	, ; //X3_ORDEM
	'LR_IDPROMO'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0334																, ; //X3_TITULO
	STR0334																, ; //X3_TITSPA
	STR0334																, ; //X3_TITENG
	STR0335												, ; //X3_DESCRIC
	STR0335												, ; //X3_DESCSPA
	STR0335												, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

//
// Campos Tabela SLW
//
aAdd( aSX3, { ;
	'SLW'																	, ; //X3_ARQUIVO
	'18'																	, ; //X3_ORDEM
	'LW_FASERIE'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0336															, ; //X3_TITULO - 'Serie Fat. A'
	STR0336															, ; //X3_TITSPA
	STR0336															, ; //X3_TITENG
	STR0337														, ; //X3_DESCRIC
	STR0337														, ; //X3_DESCSPA
	STR0337														, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SLW'																	, ; //X3_ARQUIVO
	'19'																	, ; //X3_ORDEM
	'LW_FANUMIN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0338															, ; //X3_TITULO - 'Num.In.Fat A'
	STR0338															, ; //X3_TITSPA
	STR0338															, ; //X3_TITENG
	STR0339												, ; //X3_DESCRIC - 'Numero inicial fatura A'
	STR0339												, ; //X3_DESCSPA
	STR0339												, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SLW'																	, ; //X3_ARQUIVO
	'20'																	, ; //X3_ORDEM
	'LW_FANUMFN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0340															, ; //X3_TITULO - 'Num.Fn.Fat A'
	STR0340															, ; //X3_TITSPA
	STR0340															, ; //X3_TITENG
	STR0341													, ; //X3_DESCRIC - 'Numero final fatura A'
	STR0341													, ; //X3_DESCSPA
	STR0341													, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SLW'																	, ; //X3_ARQUIVO
	'21'																	, ; //X3_ORDEM
	'LW_FBASERI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0342															, ; //X3_TITULO - 'Serie Fat. B'
	STR0342															, ; //X3_TITSPA
	STR0342															, ; //X3_TITENG
	STR0343														, ; //X3_DESCRIC - 'Serie Fatura B'
	STR0343														, ; //X3_DESCSPA
	STR0343														, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SLW'																	, ; //X3_ARQUIVO
	'22'																	, ; //X3_ORDEM
	'LW_FBNUMIN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0344															, ; //X3_TITULO - 'Num.In.Fat B'
	STR0344															, ; //X3_TITSPA
	STR0344															, ; //X3_TITENG
	STR0345												, ; //X3_DESCRIC- 'Numero inicial fatura B'
	STR0345												, ; //X3_DESCSPA
	STR0345												, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'SLW'																	, ; //X3_ARQUIVO
	'23'																	, ; //X3_ORDEM
	'LW_FBNUMFN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0346															, ; //X3_TITULO - 'Num.Fn.Fat B'
	STR0346															, ; //X3_TITSPA
	STR0346															, ; //X3_TITENG
	STR0347													, ; //X3_DESCRIC - 'Numero final fatura B'
	STR0347													, ; //X3_DESCSPA
	STR0347													, ; //X3_DESCENG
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

//
// Campos Tabela CC2
//
aAdd( aSX3, { ;
	'CC2'																	, ; //X3_ARQUIVO
	'01'																	, ; //X3_ORDEM
	'CC2_FILIAL'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0169																	, ; //X3_TITULO - 'Filial'
	STR0169																	, ; //X3_TITSPA
	STR0169																	, ; //X3_TITENG
	STR0170																	, ; //X3_DESCRIC
	STR0170																	, ; //X3_DESCSPA
	STR0170																	, ; //X3_DESCENG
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
	'033'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CC2'																	, ; //X3_ARQUIVO
	'02'																	, ; //X3_ORDEM
	'CC2_EST'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0591																	, ; //X3_TITULO - 'Estado'
	STR0591																	, ; //X3_TITSPA
	STR0591																	, ; //X3_TITENG
	STR0591																	, ; //X3_DESCRIC
	STR0591																	, ; //X3_DESCSPA
	STR0591																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	''																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	'12'																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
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
	'010'																	, ; //X3_GRPSXG
	''																		, ; //X3_FOLDER
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME


aAdd( aSX3, { ;
	'CC2'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'CC2_CODMUN'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0592																	, ; //X3_TITULO - 'Cod.Municip'
	STR0592																	, ; //X3_TITSPA
	STR0592																	, ; //X3_TITENG
	STR0592																	, ; //X3_DESCRIC
	STR0592																	, ; //X3_DESCSPA
	STR0592																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'ExistChav("CC2",M->CC2_EST+M->CC2_CODMUN)'								, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''																		} ) //X3_PYME

aAdd( aSX3, { ;
	'CC2'																	, ; //X3_ARQUIVO
	'04'																	, ; //X3_ORDEM
	'CC2_MUN'																, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	60																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0593																	, ; //X3_TITULO - 'Estado'
	STR0593																	, ; //X3_TITSPA
	STR0593																	, ; //X3_TITENG
	STR0594																	, ; //X3_DESCRIC
	STR0594																	, ; //X3_DESCSPA
	STR0594																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'Texto()'																, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	''																		, ; //X3_RELACAO
	''																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	''																		, ; //X3_CHECK
	''																		, ; //X3_TRIGGER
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
	''																		, ; //X3_CONDSQL
	''																		, ; //X3_CHKSQL
	''																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	''																		, ; //X3_TELA
	''																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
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
				AutoGrLog( STR0061 + aSX3[nI][nPosCpo] + STR0062 + ; //"O tamanho do campo "###" NÃO atualizado e foi mantido em ["
				AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF + ;
				STR0063 + SXG->XG_GRUPO + "]" + CRLF ) //" por pertencer ao grupo de campos ["
			EndIf
		EndIf
	EndIf

	SX3->( dbSetOrder( 2 ) )

	If !( aSX3[nI][nPosArq] $ cAlias )
		cAlias += aSX3[nI][nPosArq] + "/"
		aAdd( aArqUpd, aSX3[nI][nPosArq] )
	EndIf

	If !SX3->( dbSeek( PadR( aSX3[nI][nPosCpo], nTamSeek ) ) )
		Conout("Campo --> " + AllToChar(aSX3[nI][nPosCpo]))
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
				Conout("Campo --> " + AllToChar(aEstrut[nJ][1]))
			ElseIf aEstrut[nJ][2] > 0
				SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ] ) )

			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

		AutoGrLog( STR0064 + aSX3[nI][nPosCpo] ) //"Criado campo "

	EndIf

	oProcess:IncRegua2( STR0082 ) //"Atualizando Campos de Tabelas (SX3)..."

Next nI

AutoGrLog( CRLF + STR0060 + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSIX
Função de processamento da gravação do SIX - Indices
Integracion Protheus x Synthesis
@author TOTVS Varejo
@since  19/09/2014
/*/
//--------------------------------------------------------------------
Static Function FSAtuSIX()
Local aEstrut   := {}
Local aSIX      := {}
Local lAlt      := .F.
Local lDelInd   := .F.
Local nI        := 0
Local nJ        := 0

AutoGrLog( STR0055 + " SIX" + CRLF ) //"Ínicio da Atualização"

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }

//
// Tabela MDY
//
aAdd( aSIX, { ;
	'MDY'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'MDY_FILIAL+MDY_STFLAG+MDY_ECWS+MDY_ECMETO'								, ; //CHAVE
	STR0348												, ; //DESCRICAO - 'Status POS+nome+metodo'
	STR0348												, ; //DESCSPA
	STR0348												, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela MEL
//
aAdd( aSIX, { ;
	'MEL'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'MEL_FILIAL+MEL_ECWS+MEL_ECMETO+MEL_STFLAG+MEL_ECSEQ'					, ; //CHAVE
	STR0349									, ; //DESCRICAO - 'Nome+Metodo+Status POS+Numero Seq'
	STR0349									, ; //DESCSPA
	STR0349									, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela MEY
//
aAdd( aSIX, { ;
	'MEY'																	, ; //INDICE
	'5'																		, ; //ORDEM
	'MEY_FILIAL+MEY_STFLAG+MEY_ECWS+MEY_ECMETO+MEY_ECCCHV'					, ; //CHAVE
	STR0350						 											, ; //DESCRICAO - 'Status POS+nome+metodo chave'
	STR0350																	, ; //DESCSPA
	STR0350																	, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MEY'																	, ; //INDICE
	'6'																		, ; //ORDEM
	'MEY_FILIAL+MEY_STFLAG+MEY_ECWS+MEY_ECMETO+MEY_ECCCHV+MEY_LOJA'	    	, ; //CHAVE
	STR0603																	, ; //DESCRICAO - 'Status POS+nome+metodo chave'
	STR0603							  										, ; //DESCSPA
	STR0603																	, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela MEZ
//
aAdd( aSIX, { ;
	'MEZ'																	, ; //INDICE
	'5'																		, ; //ORDEM
	'MEZ_FILIAL+MEZ_STFLAG+MEZ_ECWS+MEZ_ECMETO+MEZ_ECREFE'					, ; //CHAVE
	STR0351										, ; //DESCRICAO - 'Status POS+Nome+Metodo+Referencia'
	STR0351										, ; //DESCSPA
	STR0351										, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MEZ'																	, ; //INDICE
	'6'																		, ; //ORDEM
	'MEZ_FILIAL+MEZ_ECFLAG+MEZ_ECSEQ'										, ; //CHAVE
	STR0352													, ; //DESCRICAO - 'Status POS+Numero Seq'
	STR0352													, ; //DESCSPA
	STR0352													, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela MF1
//
aAdd( aSIX, { ;
	'MF1'																	, ; //INDICE
	'3'																		, ; //ORDEM
	'MF1_FILIAL+MF1_STFLAG+MF1_ECTARF+MF1_ECSEQ'							, ; //CHAVE
	STR0353											, ; //DESCRICAO - 'Status POS+Tarea+Cod.Service'
	STR0353											, ; //DESCSPA
	STR0353											, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MF1'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'MF1_FILIAL+MF1_STFLAG+MF1_ECWS+MF1_ECORD'								, ; //CHAVE
	STR0354											, ; //DESCRICAO - 'Status POS +WS Nome + Ordem'
	STR0354											, ; //DESCSPA
	STR0354											, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela MF2
//
aAdd( aSIX, { ;
	'MF2'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'MF2_FILIAL+MF2_ECWS+MF2_ECMETO+MF2_STFLAG+MF2_ECSEQ'					, ; //CHAVE
	STR0355										, ; //DESCRICAO - 'Nome+Metodo+Status POS+Numero Sec'
	STR0355										, ; //DESCSPA
	STR0355										, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ
                                                                                          
//
// Tabela MF3
//
aAdd( aSIX, { ;
	'MF3'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'MF3_FILIAL+MF3_ECWS+MF3_ECORD+MF3_ECALIA+MF3_ECIND+MF3_ECVCHV+MF3_LOJA', ; //CHAVE
	STR0602								   									, ; //DESCRICAO - 'Nomb+Orden+Alias+Indice+Clave+Loja'
	STR0602								 									, ; //DESCSPA
	STR0602							  										, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela MF4
//
aAdd( aSIX, { ;
	'MF4'																	, ; //INDICE
	'6'																		, ; //ORDEM
	'MF4_FILIAL+MF4_STFLAG+MF4_ECWS+MF4_ECMETO+MF4_ECCHAV'					, ; //CHAVE
	STR0356									, ; //DESCRICAO - 'Status POS + Nome WS + Metodo + Chave'
	STR0356									, ; //DESCSPA
	STR0356									, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela MGA
//
aAdd( aSIX, { ;
	'MGA'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MGA_FILIAL+MGA_TIPO+MGA_ORIGEM'										, ; //CHAVE
	STR0357															, ; //DESCRICAO - 'Tipo + Origem'
	STR0357															, ; //DESCSPA
	STR0357															, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MGA'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'MGA_FILIAL+MGA_TIPO+MGA_PROTHE'										, ; //CHAVE
	STR0358													, ; //DESCRICAO - 'Tipo+Cod. Protheus'
	STR0358													, ; //DESCSPA
	STR0358													, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela MGD
//
aAdd( aSIX, { ;
	'MGD'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MGD_FILIAL+MGD_CODIGO'													, ; //CHAVE
	STR0359															, ; //DESCRICAO - 'Cod. do Nivel'
	STR0359															, ; //DESCSPA
	STR0359															, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ
                                                                                          

//
// Tabela MGE
//
aAdd( aSIX, { ;
	'MGE'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MGE_FILIAL+MGE_FPGTO'													, ; //CHAVE
	STR0360													, ; //DESCRICAO - 'Filial + Forma Pagto.'
	STR0360													, ; //DESCSPA
	STR0360													, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela MGF
//
aAdd( aSIX, { ;
	'MGF'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MGF_FILIAL+MGF_CDPEST'													, ; //CHAVE
	STR0361										, ; //DESCRICAO - 'Filial + Parametro de Estacoes'
	STR0361										, ; //DESCSPA
	STR0361										, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela MGG
//
aAdd( aSIX, { ;
	'MGG'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MGG_FILIAL+MGG_CDPEST+MGG_CDPLPG'										, ; //CHAVE
	STR0362							, ; //DESCRICAO - 'Filial + Parametro Estacao + Plano de Pagto'
	STR0362							, ; //DESCSPA
	STR0362							, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MGG'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'MGG_FILIAL+MGG_CDPLPG'													, ; //CHAVE
	STR0363									, ; //DESCRICAO - 'Filial + Codigo Plano de Pagamento'
	STR0363									, ; //DESCSPA
	STR0363									, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

//
// Tabela MGH
//
aAdd( aSIX, { ;
	'MGH'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MGH_FILIAL+MGH_CDPLPG+MGH_CDPLCT'										, ; //CHAVE
	STR0364						, ; //DESCRICAO - 'Filial+Cod. Plano de Pagto+Cod. Plano de Parcelas'
	STR0364						, ; //DESCSPA
	STR0364						, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	'MGH'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'MGH_FILIAL+MGH_CDPLCT'													, ; //CHAVE
	STR0365										, ; //DESCRICAO - 'Filial+Cod. Plano de Parcelas'
	STR0365										, ; //DESCSPA
	STR0365										, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ

//
// Tabela MGI
//
aAdd( aSIX, { ;
	'MGI'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'MGI_FILIAL+MGI_CDPRFX'													, ; //CHAVE
	STR0366											, ; //DESCRICAO - 'Filial + Codigo do Prefixo'
	STR0366											, ; //DESCSPA
	STR0366											, ; //DESCENG
	''																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ


//
// Tabela CC2
//
aAdd( aSIX, { ;
	'CC2'																	, ; //INDICE
	'1'																		, ; //ORDEM
	'CC2_FILIAL+CC2_EST+CC2_CODMUN'											, ; //CHAVE
	STR0595																	, ; //DESCRICAO - 'Estado + Cod. Municipio'
	STR0595																	, ; //DESCSPA
	STR0595																	, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'N'																		} ) //SHOWPESQ


aAdd( aSIX, { ;
	'CC2'																	, ; //INDICE
	'2'																		, ; //ORDEM
	'CC2_FILIAL+CC2_MUN'													, ; //CHAVE
	STR0593																	, ; //DESCRICAO - 'Estado + Cod. Municipio'
	STR0593																	, ; //DESCSPA
	STR0593																	, ; //DESCENG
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
		AutoGrLog( STR0083 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] ) //"Índice criado "
	Else
		lAlt := .T.
		aAdd( aArqUpd, aSIX[nI][1] )
		If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "" ) == ;
		    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
			AutoGrLog( STR0143 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] ) //"Chave do índice alterado "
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

	oProcess:IncRegua2( STR0085 ) //"Atualizando índices..."

Next nI

AutoGrLog( CRLF + STR0060 + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX6
Função de processamento da gravação do SX6 - Parâmetros
Integracion Protheus x Synthesis
@author TOTVS Varejo
@since  19/09/2014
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

AutoGrLog( STR0055 + " SX6" + CRLF ) //"Ínicio da Atualização"

aEstrut := { "X6_FIL"    , "X6_VAR"    , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , ;
             "X6_DSCSPA1", "X6_DSCENG1", "X6_DESC2"  , "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", ;
             "X6_CONTENG", "X6_PROPRI" , "X6_VALID"  , "X6_INIT"   , "X6_DEFPOR" , "X6_DEFSPA" , "X6_DEFENG" , ;
             "X6_PYME"   }

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJSYNT'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0367					, ; //X6_DESCRIC - 'Informa se a integracao com a Synthesis esta ativa'
	STR0367																	, ; //X6_DSCSPA
	STR0367																	, ; //X6_DSCENG
	STR0368												, ; //X6_DESC1 - '0=Desativada;1=Ativada'
	STR0368																		, ; //X6_DSCSPA1
	STR0368																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'0'																		, ; //X6_CONTEUD
	'0'																		, ; //X6_CONTSPA
	'0'																		, ; //X6_CONTENG
	''																		, ; //X6_PROPRI
	''																		, ; //X6_VALID
	''																		, ; //X6_INIT
	''																		, ; //X6_DEFPOR
	''																		, ; //X6_DEFSPA
	''																		, ; //X6_DEFENG
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJGRCOR'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0407					, ; //X6_DESCRIC - 'Informa o codigo da tabela de cor da grade de produtos'
	STR0407																	, ; //X6_DSCSPA
	STR0407																	, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'01'																	, ; //X6_CONTEUD
	'01'																	, ; //X6_CONTSPA
	'01'																	, ; //X6_CONTENG
	''																		, ; //X6_PROPRI
	''																		, ; //X6_VALID
	''																		, ; //X6_INIT
	''																		, ; //X6_DEFPOR
	''																		, ; //X6_DEFSPA
	''																		, ; //X6_DEFENG
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJGRTAM'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0408					, ; //X6_DESCRIC - 'Informa o codigo da tabela de tamanhos da grade de produtos'
	STR0408																	, ; //X6_DSCSPA
	STR0408																	, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'02'																	, ; //X6_CONTEUD
	'02'																	, ; //X6_CONTSPA
	'02'																	, ; //X6_CONTENG
	''																		, ; //X6_PROPRI
	''																		, ; //X6_VALID
	''																		, ; //X6_INIT
	''																		, ; //X6_DEFPOR
	''																		, ; //X6_DEFSPA
	''																		, ; //X6_DEFENG
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJSMAIL'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0579										   	 						, ; //X6_DESCRIC - 'Endereco de email do destinatio log de erro - integração Synthesis''
	STR0579																	, ; //X6_DSCSPA
	STR0579																	, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	''																		, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	''																		, ; //X6_PROPRI
	''																		, ; //X6_VALID
	''																		, ; //X6_INIT
	''																		, ; //X6_DEFPOR
	''																		, ; //X6_DEFSPA
	''																		, ; //X6_DEFENG
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJTIMEM'															, ; //X6_VAR
	'N'																		, ; //X6_TIPO
	'Tempo minutos Refresh tela monitor vendas'		   						, ; //X6_DESCRIC - 'Tempo minutos Refresh tela monitor vendas'	
	'Tempo minutos Refresh tela monitor vendas'								, ; //X6_DSCSPA
	'Tempo minutos Refresh tela monitor vendas'								, ; //X6_DSCENG
	''																		, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'0'																		, ; //X6_CONTEUD
	'0'																		, ; //X6_CONTSPA
	'0'																		, ; //X6_CONTENG
	''																		, ; //X6_PROPRI
	''																		, ; //X6_VALID
	''																		, ; //X6_INIT
	''																		, ; //X6_DEFPOR
	''																		, ; //X6_DEFSPA
	''																		, ; //X6_DEFENG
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
		AutoGrLog( STR0099 + aSX6[nI][1] + aSX6[nI][2] + STR0100 + AllTrim( aSX6[nI][13] ) + "]" ) //"Foi incluído o parâmetro "###" Conteúdo ["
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

	oProcess:IncRegua2( STR0109 ) //"Atualizando Arquivos (SX6)..."

Next nI

AutoGrLog( CRLF + STR0060 + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXB
Função de processamento da gravação do SXB - Consultas Padrao
@author Varejo
@since  24/09/2014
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

AutoGrLog( STR0055 + " SXB" + CRLF ) //"Ínicio da Atualização"

aEstrut := { "XB_ALIAS"  , "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , "XB_DESCRI" , "XB_DESCSPA", "XB_DESCENG", ;
             "XB_WCONTEM", "XB_CONTEM" }
//
// Consulta MDG
//        
aAdd( aSXB, { ;
	'MDG'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	STR0383																	, ; //XB_DESCRI - 'Nivel Cat. Prd'
	STR0383																	, ; //XB_DESCSPA
	STR0383																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MGD'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MDG'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0384																	, ; //XB_DESCRI - 'Cod. do Nivel'
	STR0384																	, ; //XB_DESCSPA
	STR0384																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MDG'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0169																	, ; //XB_DESCRI - 'Filial'
	STR0169																	, ; //XB_DESCSPA
	STR0169																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MGD_FILIAL'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MDG'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0384																	, ; //XB_DESCRI - 'Cod. Nivel'
	STR0384																	, ; //XB_DESCSPA
	STR0384																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MGD_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MDG'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	STR0179																	, ; //XB_DESCRI - 'Descr. Nivel'
	STR0179																	, ; //XB_DESCSPA
	STR0179																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MGD_DESCR'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MDG'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	STR0385																	, ; //XB_DESCRI - 'Código'
	STR0385																	, ; //XB_DESCSPA
	STR0385																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MGD->MGD_CODIGO'														} ) //XB_CONTEM

//
// Consulta MGAFRM
//
aAdd( aSXB, { ;
	'MGAFRM'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	STR0183																	, ; //XB_DESCRI - 'Forma Pgto'
	STR0183																	, ; //XB_DESCSPA
	STR0183																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MGA'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MGAFRM'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0358																	, ; //XB_DESCRI - 'Tipo+cod. Protheus'
	STR0358																	, ; //XB_DESCSPA
	STR0358																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MGAFRM'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0173																	, ; //XB_DESCRI - 'Cod.Protheus'
	STR0173																	, ; //XB_DESCSPA
	STR0173																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MGA_PROTHE'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MGAFRM'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0175																	, ; //XB_DESCRI - 'Cod. Origem'
	STR0175																	, ; //XB_DESCSPA
	STR0175																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MGA_ORIGEM'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MGAFRM'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MGA_ORIGEM'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MGAFRM'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'Alltrim(MGA->MGA_TIPO) == "FPAGTO"'									} ) //XB_CONTEM

//
// Consulta MGD
//
aAdd( aSXB, { ;
	'MGD'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	STR0386																	, ; //XB_DESCRI - 'Nivel Categ. Prod.'
	STR0386																	, ; //XB_DESCSPA
	STR0386																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MGD'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MGD'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0384																	, ; //XB_DESCRI - 'Cod. do Nivel'
	STR0384																	, ; //XB_DESCSPA
	STR0384																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MGD'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0169																	, ; //XB_DESCRI - Filial
	STR0169																	, ; //XB_DESCSPA
	STR0169																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MGD_FILIAL'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MGD'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0177																	, ; //XB_DESCRI - 'Cod. Nivel'
	STR0177																	, ; //XB_DESCSPA
	STR0177																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MGD_CODIGO'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MGD'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	STR0179																	, ; //XB_DESCRI - 'Descr. Nivel'
	STR0179	 																, ; //XB_DESCSPA
	STR0179																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MGD_DESCR'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MGD'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MGD->MGD_CODIGO'														} ) //XB_CONTEM


//
// Consulta USRSIN
//
aAdd( aSXB, { ;
	'USRSIN'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'US'																	, ; //XB_COLUNA
	STR0578																	, ; //XB_DESCRI - 'Usuarios'
	STR0578																	, ; //XB_DESCSPA
	STR0578																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'USRSIN'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI 
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'NAME'																	} ) //XB_CONTEM


//
// Consulta MGF
//
aAdd( aSXB, { ;
	'MGF'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	STR0580																	, ; //XB_DESCRI - 'Parametros Estacao'
	STR0580																	, ; //XB_DESCSPA
	STR0580																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MGF'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MGF'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0581																	, ; //XB_DESCRI - 'Codigo'
	STR0581																	, ; //XB_DESCSPA
	STR0581																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MGF'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0169																	, ; //XB_DESCRI - Filial
	STR0169																	, ; //XB_DESCSPA
	STR0169																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MGF_FILIAL'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MGF'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0581																	, ; //XB_DESCRI - 'Codigo'
	STR0581																	, ; //XB_DESCSPA
	STR0581																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MGF_CDPEST'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MGF'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	STR0582																	, ; //XB_DESCRI - 'Descr. Plano'
	STR0582	 																, ; //XB_DESCSPA
	STR0582																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MGF_DESCPG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MGF'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MGF->MGF_CDPEST'														} ) //XB_CONTEM
 

//
// Consulta MGG
//
aAdd( aSXB, { ;
	'MGG'																	, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	STR0583																	, ; //XB_DESCRI - 'Plano meio pgto est'
	STR0583																	, ; //XB_DESCSPA
	STR0583																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MGG'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MGG'																	, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0584																	, ; //XB_DESCRI - 'Cd Plano Pag'
	STR0584																	, ; //XB_DESCSPA
	STR0584																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MGG'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0169																	, ; //XB_DESCRI - Filial
	STR0169																	, ; //XB_DESCSPA
	STR0169																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MGG_FILIAL'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MGG'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0584																	, ; //XB_DESCRI - 'Cd Plano Pag'
	STR0584																	, ; //XB_DESCSPA
	STR0584																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MGG_CDPLPG'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MGG'																	, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	STR0582																	, ; //XB_DESCRI - 'Descr. Plano'
	STR0582	 																, ; //XB_DESCSPA
	STR0582																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MGG_DESPLA'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'MGG'																	, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'MGG->MGG_CDPLPG'														} ) //XB_CONTEM

//
// Consulta CC2SA1
//
aAdd( aSXB, { ;
	'CC2SA1'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'DB'																	, ; //XB_COLUNA
	STR0593																	, ; //XB_DESCRI - 'Municipio'
	STR0593																	, ; //XB_DESCSPA
	STR0593																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2SA1'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0593																	, ; //XB_DESCRI - 'Municipio'
	STR0593																	, ; //XB_DESCSPA
	STR0593																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2SA1'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0596																	, ; //XB_DESCRI - 'Descricao'
	STR0596																	, ; //XB_DESCSPA
	STR0596																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	''																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2SA1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	STR0593																	, ; //XB_DESCRI - Municipio
	STR0593																	, ; //XB_DESCSPA
	STR0593																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2SA1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'02'																	, ; //XB_COLUNA
	STR0596																	, ; //XB_DESCRI - Descricao
	STR0596																	, ; //XB_DESCSPA
	STR0596																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM
                                                                                           
aAdd( aSXB, { ;
	'CC2SA1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'03'																	, ; //XB_COLUNA
	STR0596																	, ; //XB_DESCRI - Descricao
	STR0596																	, ; //XB_DESCSPA
	STR0596																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_MUN'																} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2SA1'																, ; //XB_ALIAS
	'4'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	'04'																	, ; //XB_COLUNA
	STR0593																	, ; //XB_DESCRI - Cod. Municipio
	STR0593																	, ; //XB_DESCSPA
	STR0593																	, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2_CODMUN'															} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2SA1'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_CODMUN'														} ) //XB_CONTEM

aAdd( aSXB, { ;
	'CC2SA1'																, ; //XB_ALIAS
	'6'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'CC2->CC2_EST==M->A1_EST'												} ) //XB_CONTEM


//
// Consulta LJ781A
//        
aAdd( aSXB, { ;
	'LJ781A'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	"Status"																, ; //XB_DESCRI - "Status"
	"Status"																, ; //XB_DESCSPA
	"Status"																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SL1'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'LJ781A'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Codigo'																, ; //XB_DESCRI - 'Codigo'
	'Codigo'																, ; //XB_DESCSPA
	'Codigo'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'LJ781F3SIT(@mv_par04)'													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'LJ781A'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI - 'Filial'
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'xx'																	} ) //XB_CONTEM

//
// Consulta LJ781B
//        
aAdd( aSXB, { ;
	'LJ781B'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	"Filial"																, ; //XB_DESCRI - "Status"
	"Filial"																, ; //XB_DESCSPA
	"Filial"																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SM0'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'LJ781B'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Filial'																, ; //XB_DESCRI - 'Codigo'
	'Filial'																, ; //XB_DESCSPA
	'Filial'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'LJ781F3FIL(@mv_par03)'													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'LJ781B'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI - 'Filial'
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'xx'																	} ) //XB_CONTEM


//
// Consulta LJ782A
//        
aAdd( aSXB, { ;
	'LJ782A'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	"Filial"																, ; //XB_DESCRI - "Status"
	"Filial"																, ; //XB_DESCSPA
	"Filial"																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SM0'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'LJ782A'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	'Filial'																, ; //XB_DESCRI - 'Codigo'
	'Filial'																, ; //XB_DESCSPA
	'Filial'																, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'LJ782F3FIL(@mv_par03)'													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'LJ782A'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI - 'Filial'
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'xx'																	} ) //XB_CONTEM


// Atualizando dicionário
oProcess:SetRegua2( Len( aSXB ) )

dbSelectArea( "SXB" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXB )

	If !Empty( aSXB[nI][1] )

		If !SXB->( dbSeek( PadR( aSXB[nI][1], Len( SXB->XB_ALIAS ) ) + aSXB[nI][2] + aSXB[nI][3] + aSXB[nI][4] ) )

			If !( aSXB[nI][1] $ cAlias )
				cAlias += aSXB[nI][1] + "/"
				AutoGrLog( STR0089 + aSXB[nI][1] ) //"Foi incluída a consulta padrão "
			EndIf

			RecLock( "SXB", .T. )

			For nJ := 1 To Len( aSXB[nI] )
				If FieldPos( aEstrut[nJ] ) > 0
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

					cMsg := STR0090 + aSXB[nI][1] + STR0066 + SXB->( FieldName( nJ ) ) + ; //"A consulta padrão "###" está com o "
					STR0067 + CRLF + ; //" com o conteúdo"
					"[" + RTrim( AllToChar( SXB->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;
					STR0091 + CRLF + ; //", e este é diferente do conteúdo"
					"[" + RTrim( AllToChar( aSXB[nI][nJ] ) ) + "]" + CRLF +;
					STR0069 //"Deseja substituir ? "

					If      lTodosSim
						nOpcA := 1
					ElseIf  lTodosNao
						nOpcA := 2
					Else
						nOpcA := Aviso( STR0001, cMsg, { STR0070, STR0071, STR0072, STR0073 }, 3, STR0074 ) //"ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"###"Sim"###"Não"###"Sim p/Todos"###"Não p/Todos"###"Diferença de conteúdo - SXB"
						lTodosSim := ( nOpcA == 3 )
						lTodosNao := ( nOpcA == 4 )

						If lTodosSim
							nOpcA := 1
							lTodosSim := MsgNoYes( STR0093 + CRLF + STR0076 ) //"Foi selecionada a opção de REALIZAR TODAS alterações no SXB e NÃO MOSTRAR mais a tela de aviso."###"Confirma a ação [Sim p/Todos] ?"
						EndIf

						If lTodosNao
							nOpcA := 2
							lTodosNao := MsgNoYes( STR0094 + CRLF + STR0078 ) //"Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SXB que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso."###"Confirma esta ação [Não p/Todos]?"
						EndIf

					EndIf

					If nOpcA == 1
						RecLock( "SXB", .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
						dbCommit()
						MsUnLock()

							If !( aSXB[nI][1] $ cAlias )
								cAlias += aSXB[nI][1] + "/"
								AutoGrLog( STR0095 + aSXB[nI][1] ) //"Foi alterada a consulta padrão "
							EndIf

					EndIf

				EndIf

			Next

		EndIf

	EndIf

	oProcess:IncRegua2( STR0096 ) //"Atualizando Consultas Padrões (SXB)..."

Next nI

AutoGrLog( CRLF + STR0060 + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX7
Função de processamento da gravação do SX7 - Gatilhos
@author Varejo
@since  24/09/2014
@version 1.0
/*/
//--------------------------------------------------------------------

Function FSAtuSX7()

Local aEstrut   := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )
Local aSX7		:= {}


aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }

//
// Campo A1_COD_MUN
//
aAdd( aSX7, { ;
	'A1_COD_MUN'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'CC2->CC2_MUN'															, ; //X7_REGRA
	'A1_MUN'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'CC2'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	'xFilial("CC2")+M->A1_EST+M->A1_COD_MUN'								, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX7 ) )

dbSelectArea( "SX7" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX7 )

	If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ) )

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
		EndIf

		RecLock( "SX7", .T. )
	Else

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
		EndIf

		RecLock( "SX7", .F. )
	EndIf

	For nJ := 1 To Len( aSX7[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSX7[nI][nJ] )
		EndIf
	Next nJ

	dbCommit()
	MsUnLock()

	oProcess:IncRegua2( "SX7")

Next nI

AutoGrLog( CRLF + STR0060 + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"

Return Nil


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuHlp
Função de processamento da gravação dos Helps de Campos
Integracion Protheus x Synthesis
@author TOTVS Varejo
@since  19/09/2014
/*/
//--------------------------------------------------------------------
Static Function FSAtuHlp()

Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}

AutoGrLog( STR0055 + " " + STR0137 + CRLF ) //"Ínicio da Atualização"###"Helps de Campos"

oProcess:IncRegua2( STR0115 ) //"Atualizando Helps de Campos ..."

//
// Helps Tabela ACU
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0467 ) 	//"Informa se o registro está ativo ou inativo para a integração com POS."
PutHelp( "PACU_POSFLG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0468 ) 	//"Nível da categoria."
PutHelp( "PACU_NIVEL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0577 ) //"Bloqueio de tela"
PutHelp( "PACU_MSBLQL", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela ACV
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0467 ) //"Informa se o registro está ativo ou inativo para a integração com POS."
PutHelp( "PACV_POSFLG", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela DA0
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0562 ) //"Informa se o registro está ativo ou inativo para a integração com POS."
PutHelp( "PDA0_POSFLG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0570 ) //"Informa se o registro está ativo ou inativo para a integração com POS."
PutHelp( "PDA1_POSDTE", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela MDY
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0562 ) //"Informa se o registro está ativo ou inativo para a integração com POS."
PutHelp( "PMDY_STFLAG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0566 ) //"Informa se faz de-para(“T” ou “F”)"
PutHelp( "PMDY_DEPARA", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela MEL
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0563 ) 	//"Informa se o registro está ativo ou inativo para a integração com POS(Point Of Sale)."
PutHelp( "PMEL_STFLAG", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela MEY
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0564 ) 	//"Informa se o registro está ativo ou inativo para a integração com POS(Point Of Sale)."
PutHelp( "PMEY_STFLAG", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela MEZ
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0565 ) 	//"Informa se o registro está ativo ou inativo para a integração com POS(Point Of Sale)."
PutHelp( "PMEZ_STFLAG", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela MF1
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0414 ) 	//"Informa se o registro está ativo ou inativo para a integração com POS(Point Of Sale)."
PutHelp( "PMF1_STFLAG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0415 ) //"Parâmetros MV da query."
PutHelp( "PMF1_MVPAR", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela MF2
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0416 ) //"Informa se o registro está ativo ou inativo para a integração com POS(Point Of Sale)."
PutHelp( "PMF2_STFLAG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0417 ) //"Informa se utilizará a string XML."
PutHelp( "PMF2_STRXML", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0418 ) //"Informa o tipo da string XML informada."
PutHelp( "PMF2_TPSTR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0419 ) //"Ordem do campo na configuração de importação."
PutHelp( "PMF2_ECORD", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0420 ) //"Se verdadeiro realiza loop na MF3."
PutHelp( "PMF2_LPMF3", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela MF3
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0421 ) //"Informa se o registro está ativo ou inativo para a integração com POS(Point Of Sale)."
PutHelp( "PMF3_STFLAG", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela MF4
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0422 ) //"Informa se o registro está ativo ou inativo para a integração com POS(Point Of Sale)."
PutHelp( "PMF4_STFLAG", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela MGA
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0438 ) //"Filial do sistema"
PutHelp( "PMGA_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0439 ) //"Código do Protheus"
PutHelp( "PMGA_PROTHE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0440 ) //"Código da Origem"
PutHelp( "PMGA_ORIGEM", aHlpPor, aHlpEng, aHlpSpa, .T. )       

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0441 ) //"Tipo do De Para"
PutHelp( "PMGA_TIPO", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela MGD
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0463 ) //"Filial do sistema."
PutHelp( "PMGD_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )                    

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0464 ) //"Código do Nível."
PutHelp( "PMGD_CODIGO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0465 ) //"Descrição do Nível."
PutHelp( "PMGD_DESCR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0466 ) //"Informa a quantidade de casas decimais"
PutHelp( "PMGD_NIVEL", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela MGE
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0470 ) //"Filial do sistema."
PutHelp( "PMGE_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0471 ) //"Forma de pagamento."
PutHelp( "PMGE_FPGTO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0472 ) //"Tipo da forma de pagamento."
PutHelp( "PMGE_TPFRM", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0473 ) //"Requer autorização do supervisor?"
PutHelp( "PMGE_SUPRV", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0474 ) //"Valor máximo do troco."
PutHelp( "PMGE_MAXTC", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0475 ) //"Moeda"
PutHelp( "PMGE_MOEDA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0476 ) //"Informe se é moeda estrangeira?"
PutHelp( "PMGE_EXTG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0477 ) //"Cotacao?"
PutHelp( "PMGE_COTAC", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0478 ) //BanCo"
PutHelp( "PMGE_BANCO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0479 ) 	//"Informa emissão?"
PutHelp( "PMGE_EMISS", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0480 ) 	//"Informa numero serie?"
PutHelp( "PMGE_NSER", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0481 ) 	//"Leitura de banda?"
PutHelp( "PMGE_LTBDA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0482 ) 	//"Necessita valor total?"
PutHelp( "PMGE_VLTOT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0483 ) 	//"Método de verificação"
PutHelp( "PMGE_VERIF", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0484 ) 	//"Tamanho da bandeira"
PutHelp( "PMGE_TBAND", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0485 ) 	//"Tamanho do prefixo"
PutHelp( "PMGE_TPREF", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0486 ) 	//"Valor total mínimo"
PutHelp( "PMGE_VLTMN", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0487 ) 	//"Valor total máximo"
PutHelp( "PMGE_VLTMX", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0488 ) 	//"Permite Offline?"
PutHelp( "PMGE_OFFLN", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0489 ) 	//"Digitação Manual?"
PutHelp( "PMGE_DGMAN", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0490 ) 	//"Controla data vencimento?"
PutHelp( "PMGE_CTVNC", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0491 ) 	//"Controla digito verificador?"
PutHelp( "PMGE_CTDIG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0492 ) 	//"Necessita CVC?"
PutHelp( "PMGE_CVC", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0493 ) 	//"Tamanho CVC"
PutHelp( "PMGE_TMCVC", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0494 ) 	//"Necessita de data efetiva?"
PutHelp( "PMGE_DTEFT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0495 ) 	//"Necessita dos ltimos dígitos?"
PutHelp( "PMGE_ULTDG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0496 ) 	//"Necessita PIN?"
PutHelp( "PMGE_PIN", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0497 ) 	//"Flag integração POS?"
PutHelp( "PMGE_POSFLG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0498 ) 	//"Data de exportação para o POS."
PutHelp( "PMGE_POSDTE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0604 ) 	//'Informa se deve solicitar o numero da conta'
PutHelp( "PMGE_REQCON", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela MGF
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0499 ) 	//"Filial do sistema."
PutHelp( "PMGF_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0500 ) 	//"Codigo da parametrização"
PutHelp( "PMGF_CDPEST", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0501 ) 	//"Forma de Pagamento"
PutHelp( "PMGF_FORMPG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0502 ) 	//"Descricao da Forma de Pagamento"
PutHelp( "PMGF_DESCPG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0503 ) 	//"Pagamento Aceito?"
PutHelp( "PMGF_ACEITO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0504 ) 	//"Permite Troco?
PutHelp( "PMGF_TROCO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0505 ) 	//"Val maximo troco"
PutHelp( "PMGF_MAXTRC", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0506 ) 	//"Metodo de verificacao de pagamento"
PutHelp( "PMGF_METPAG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0507 ) 	//"Abre Gaveta?"
PutHelp( "PMGF_ABRGAV", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0508 ) 	//"Permite Vendas?"
PutHelp( "PMGF_VENDAS", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0509 ) 	//"Permite Devolucao?"
PutHelp( "PMGF_DEVOLU", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0510 ) 	//"Grupo de Estacao"
PutHelp( "PMGF_GRPEST", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0511 ) 	//"Codigo da Loja"
PutHelp( "PMGF_CODLOJ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0512 ) 	//"Codigo SLG"
PutHelp( "PMGF_CODSLG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0513 ) 	//"Flag Integracao POS"
PutHelp( "PMGF_POSFLG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0514 ) 	//"Data de exportacao POS"
PutHelp( "PMGF_POSDTE", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela MGG
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0515 ) 	//"Filial do sistema."
PutHelp( "PMGG_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0516 ) 	//"Codigo do Plano de Pagamento"
PutHelp( "PMGG_CDPLPG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0517 ) 	//"Codigo Parametro Estacao"
PutHelp( "PMGG_CDPEST", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0518 ) 	//"Id do plano de pagamento"
PutHelp( "PMGG_IDPLPG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0519 ) 	//"Descricao Plano Pagamento"
PutHelp( "PMGG_DESPLA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0520 ) 	//"Codigo VTOL"
PutHelp( "PMGG_CDVTOL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0521 ) 	//"Codigo da loja"
PutHelp( "PMGG_CODLOJ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0522 ) 	//"Codigo SLG"
PutHelp( "PMGG_CODSLG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0523 ) 	//"Condicao Pagamento"
PutHelp( "PMGG_CONDPG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0524 ) 	//"Flag integracao POS"
PutHelp( "PMGG_POSFLG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0525 ) 	//"Data de exportacao POS"
PutHelp( "PMGG_POSDTE", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela MGH
//                                                       

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0526 ) 	//"Filial do sistema."
PutHelp( "PMGH_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0527 ) 	//"Codigo Plano de Pagamento"
PutHelp( "PMGH_CDPLPG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0528 ) 	//"Codigo do Plano de Cotas"
PutHelp( "PMGH_CDPLCT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0529 ) 	//"Quantidade de Parcelas"
PutHelp( "PMGH_QTDPAR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0530 ) 	//"Encargos"
PutHelp( "PMGH_TAXA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0531 ) 	//"Condicao de Pagamento"
PutHelp( "PMGH_CONDPG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0532 ) 	//"Codigo da Loja"
PutHelp( "PMGH_CODLOJ", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0533 ) 	//"Data de Exportacao POS"
PutHelp( "PMGH_POSDTE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0534 ) 	//"Flag integracao POS"
PutHelp( "PMGH_POSFLG", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela MGI
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0535 ) 	//"Filial do sistema."
PutHelp( "PMGI_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0536 ) 	//"Forma de Pagamento"
PutHelp( "PMGI_FORMPG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0537 ) 	//"Codigo do Prefixo"
PutHelp( "PMGI_CDPRFX", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0538 ) 	//"Prefixo De"
PutHelp( "PMGI_PREDE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0539 ) 	//"Prefixo Ate"
PutHelp( "PMGI_PREATE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0540 ) 	//"Tamanho do Prefixo"
PutHelp( "PMGI_TAMPRE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0541 ) 	//"Tamanho Bin do Cartao"
PutHelp( "PMGI_TAMBIN", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0542 ) 	//"Habilitado"
PutHelp( "PMGI_ENABLE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0543 ) 	//"Tipo do Cartao"
PutHelp( "PMGI_TIPO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0544 ) 	//"Administradora Financeira"
PutHelp( "PMGI_CODSAE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0545 ) 	//"Data de Exportacao POS"
PutHelp( "PMGI_POSDTE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0546 ) 	//"Flag integracao POS"
PutHelp( "PMGI_POSFLG", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela NNR
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0461 ) 	//"Informa se o registro está ativo ou inativo para a integração com POS."
PutHelp( "PNNR_POSFLG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0462 ) 	//"Data de exportação para o POS."
PutHelp( "PNNR_POSDTE", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela SA1
//
//
// Helps Tabela SA2
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0446 ) 	//"Informa se o registro está ativo ou inativo para a integração com POS."
PutHelp( "PA2_POSFLAG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0571 ) 	//"Bloqueio de tela"
PutHelp( "PA2_MSBLQL", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela SB1
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0572 ) 	//"Bloqueio de tela"
PutHelp( "PB1_MSBLQL", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela SAE
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0574 ) 	//"Data de exportação para o POS."
PutHelp( "PAE_POSDTE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0575 ) 	//"Informa se o registro está ativo ou inativo para a integração com POS."
PutHelp( "PAE_POSFLG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0576 ) 	//"Bloqueio de tela"
PutHelp( "PAE_MSBLQL", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela SAH
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0455 ) 	//"Informa se o registro está ativo ou inativo para a integração com POS."
PutHelp( "PAH_QTDDEC", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0456 ) 	//"Informa se o registro está ativo ou inativo para a integração com POS."
PutHelp( "PAH_POSFLAG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0457 ) 	//"Data de exportação para o POS."
PutHelp( "PAH_POSDTEX", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0573 ) 	//"Bloqueio de tela"
PutHelp( "PAH_MSBLQL", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela SB0
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0423 ) 	//"Informa se o produto esta a venda."
PutHelp( "PB0_VENDA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0424 ) 	//"Informa se o produto requer digitação de preço."
PutHelp( "PB0_OBRGPRC", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0425 ) 	//"Informa se o produto requer digitação de quantidade."
PutHelp( "PB0_OBRGQTD", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0426 ) 	//"Informa se o produto permite digitação de quantidade."
PutHelp( "PB0_DIGQTD", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0427 ) 	//"Informa se o produto possui restrição de horário para venda."
PutHelp( "PB0_RESTHR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0428 ) 	//"Informa se o produto necessita de autorização do superior para venda."
PutHelp( "PB0_AUTSUPR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0429 ) 	//"Informa se é obrigatória a digitação do numero de serie para o produto."
PutHelp( "PB0_OBRGNSR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0430 ) 	//"Informa se é permitida a devolução para o produto."
PutHelp( "PB0_DEVOLV", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0431 ) 	//"Informa o flag do registro para integração com POS(Point Of Sale)."
PutHelp( "PB0_POSFLAG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0432 ) 	//"Informa a marca relacionada ao produto a partir da tabela OG do SX5"
PutHelp( "PB0_CODMAR", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0433 ) 	//"Tipo de impostos IVA do produto preenchido através da SFB."
PutHelp( "PB0_TPIVA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0567 ) 	//"Data exportação POS"
PutHelp( "PB0_ECDTEX", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0568 ) 	//"Permite quantidade fracionada?"
PutHelp( "PB0_QTDFRAC", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela SBV
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0453 ) 	//"Informa se o registro está ativo ou inativo para a integração com POS."
PutHelp( "PBV_POSFLAG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0454 ) 	//"Data de exportação para o POS."
PutHelp( "PBV_POSDTEX", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela SFB
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0547 ) 	//"Categoria Impostos"
PutHelp( "PFB_IMPCAT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0548 ) 	//"Data de Inicio Vigencia"
PutHelp( "PFB_DATAINI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0549 ) 	//"Uso Item"
PutHelp( "PFB_USOITEM", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0550 ) 	//"Categoria de Item"
PutHelp( "PFB_ITEMCAT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0551 ) 	//"Codigo da Regra"
PutHelp( "PFB_CDREGRA", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0552 ) 	//"Aplica sobre valor bruto?"
PutHelp( "PFB_VALBRUT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0553 ) 	//"Tipo de Imposto"
PutHelp( "PFB_IMPTIPO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0554 ) 	//"Forma de Calculo"
PutHelp( "PFB_FRMCALC", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0555 ) 	//"Data de Exportacao POS"
PutHelp( "PFB_POSDTE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0556 ) 	//"Flag integracao POS"
PutHelp( "PFB_POSFLG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0557 ) 	//"Calcula Imposto Sobre"
PutHelp( "PFB_TIPCALC", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0558 ) 	//"Bloqueio de tela"
PutHelp( "PFB_MSBLQL", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela SFH
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0559 ) 	//"No. Decreto"
PutHelp( "PFH_DECRETO", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0560 ) 	//"Codigo da Categoria"
PutHelp( "PFH_CATCLI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0561 ) 	//"Cod Classe da Taxa"
PutHelp( "PFH_CODTAX", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela SL1
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0435 ) 	//"Número orçamento/venda no POS."
PutHelp( "PL1_ORCPOS", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela SL2
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0437 ) 	//"Código Promoção(Módulo Promo – Synthesis)"
PutHelp( "PL2_IDPROMO", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela SLG
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0444 ) 	//"Informa se o registro está ativo ou inativo para a integração com POS."
PutHelp( "PLG_POSFLAG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0445 ) 	//"Data de exportação para o POS."
PutHelp( "PLG_POSDTEX", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela SLJ
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0458 ) 	//"Informa a categoria de impostos conforme tabela ZA do SX5."
PutHelp( "PLJ_IMPCAT", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0459 ) 	//"Informa se o registro está ativo ou inativo para a integração com POS."
PutHelp( "PLJ_POSFLAG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0460 ) 	//"Data de exportação para o POS."
PutHelp( "PLJ_POSDTEX", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela SLK
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0442 ) 	//"Informa se o registro está ativo ou inativo para a integração com POS."
PutHelp( "PLK_POSFLAG", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0443 ) 	//"Data de exportação para o POS."
PutHelp( "PLK_POSDTEX", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela SLQ
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0434 ) 	//"Número orçamento/venda no POS."
PutHelp( "PLQ_ORCPOS", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela SLR
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0436 ) 	//"Código Promoção(Módulo Promo – Synthesis)"
PutHelp( "PLR_IDPROMO", aHlpPor, aHlpEng, aHlpSpa, .T. )

//
// Helps Tabela SLW
//

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0447 ) 	//"Série fatura A - Argentina"
PutHelp( "PLW_FASERIE", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0448 ) 	//"Número inicial fatura A - Argentina"
PutHelp( "PLW_FANUMIN", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0449 ) 	//"Número final fatura A - Argentina"
PutHelp( "PLW_FANUMFN", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0450 ) 	//"Serie Fatura B - Argentina"
PutHelp( "PLW_FBASERI", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0451 ) 	//"Numero inicial fatura B - Argentina"
PutHelp( "PLW_FBNUMIN", aHlpPor, aHlpEng, aHlpSpa, .T. )

aHlpPor := aHlpEng := aHlpSpa:= FormataHelp( STR0452 ) 	//"Numero final fatura B - Argentina"
PutHelp( "PLW_FBNUMFN", aHlpPor, aHlpEng, aHlpSpa, .T. )

AutoGrLog( CRLF + STR0060 + " " + STR0137 + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"###"Helps de Campos"

Return {}

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX5
Função de processamento da gravação do SX5 - Tabelas
Integracion Protheus x Synthesis
@author TOTVS Varejo
@since  22/09/2014
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX5()
Local aEstrut   := {}
Local aSX5      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamFil   := Len( SX5->X5_FILIAL )

AutoGrLog( "Ínicio da Atualização SX5" + CRLF )

aEstrut := { "X5_FILIAL", "X5_TABELA", "X5_CHAVE", "X5_DESCRI", "X5_DESCSPA", "X5_DESCENG" }

//
// Tabela 00
//
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'00'																	, ; //X5_TABELA
	'OG'																	, ; //X5_CHAVE
	STR0369										, ; //X5_DESCRI - 'Marcas - Integração Synthesis'
	STR0369										, ; //X5_DESCSPA
	STR0369										} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'00'																	, ; //X5_TABELA
	'OH'																	, ; //X5_CHAVE
	STR0370										, ; //X5_DESCRI - 'Categoria de Impostos - Synthesis'
	STR0370										, ; //X5_DESCSPA
	STR0370										} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'00'																	, ; //X5_TABELA
	'OI'																	, ; //X5_CHAVE
	STR0371							, ; //X5_DESCRI - 'Tipos de impostos por jurisdição - Synthesis'
	STR0371							, ; //X5_DESCSPA
	STR0371							} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'00'																	, ; //X5_TABELA
	'OJ'																	, ; //X5_CHAVE
	STR0372							, ; //X5_DESCRI - 'Categoria de itens para impostos - Synthesis'
	STR0372							, ; //X5_DESCSPA
	STR0372							} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'00'																	, ; //X5_TABELA
	'OL'																	, ; //X5_CHAVE
	STR0373									, ; //X5_DESCRI - 'Uso do Item - Impostos - Synthesis'
	STR0373									, ; //X5_DESCSPA
	STR0373									} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'00'																	, ; //X5_TABELA
	'OM'																	, ; //X5_CHAVE
	STR0374											, ; //X5_DESCRI - 'Classe de imposto - Synthesis'
	STR0374											, ; //X5_DESCSPA
	STR0374											} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'00'																	, ; //X5_TABELA
	'ON'																	, ; //X5_CHAVE
	STR0375										, ; //X5_DESCRI - 'Regras de impostos - Synthesis'
	STR0375										, ; //X5_DESCSPA
	STR0375										} ) //X5_DESCENG

//
// Tabela OG
//
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OG'																	, ; //X5_TABELA
	'ACTIV'																	, ; //X5_CHAVE
	'ACTIVISION INC.'														, ; //X5_DESCRI
	'ACTIVISION INC.'														, ; //X5_DESCSPA
	'ACTIVISION INC.'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OG'																	, ; //X5_TABELA
	'BUBBL'																	, ; //X5_CHAVE
	'BUBBLES INC.'															, ; //X5_DESCRI
	'BUBBLES INC.'															, ; //X5_DESCSPA
	'BUBBLES INC.'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OG'																	, ; //X5_TABELA
	'BUDWE'																	, ; //X5_CHAVE
	'BUDWEISER'																, ; //X5_DESCRI
	'BUDWEISER'																, ; //X5_DESCSPA
	'BUDWEISER'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OG'																	, ; //X5_TABELA
	'CALVI'																	, ; //X5_CHAVE
	'CALVIN KLEIN'															, ; //X5_DESCRI
	'CALVIN KLEIN'															, ; //X5_DESCSPA
	'CALVIN KLEIN'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OG'																	, ; //X5_TABELA
	'CAROL'																	, ; //X5_CHAVE
	'CAROLINA HERRERA'														, ; //X5_DESCRI
	'CAROLINA HERRERA'														, ; //X5_DESCSPA
	'CAROLINA HERRERA'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OG'																	, ; //X5_TABELA
	'COCAC'																	, ; //X5_CHAVE
	'COCA COLA'																, ; //X5_DESCRI
	'COCA COLA'																, ; //X5_DESCSPA
	'COCA COLA'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OG'																	, ; //X5_TABELA
	'ELECT'																	, ; //X5_CHAVE
	'ELECTRONIC ARTS'														, ; //X5_DESCRI
	'ELECTRONIC ARTS'														, ; //X5_DESCSPA
	'ELECTRONIC ARTS'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OG'																	, ; //X5_TABELA
	'JACKD'																	, ; //X5_CHAVE
	'JACK DANIELS'															, ; //X5_DESCRI
	'JACK DANIELS'															, ; //X5_DESCSPA
	'JACK DANIELS'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OG'																	, ; //X5_TABELA
	'NIKE'																	, ; //X5_CHAVE
	'NIKE'																	, ; //X5_DESCRI
	'NIKE'																	, ; //X5_DESCSPA
	'NIKE'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OG'																	, ; //X5_TABELA
	'NINTE'																	, ; //X5_CHAVE
	'NINTENDO'																, ; //X5_DESCRI
	'NINTENDO'																, ; //X5_DESCSPA
	'NINTENDO'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OG'																	, ; //X5_TABELA
	'POLO'																	, ; //X5_CHAVE
	'POLO'																	, ; //X5_DESCRI
	'POLO'																	, ; //X5_DESCSPA
	'POLO'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OG'																	, ; //X5_TABELA
	'SONY'																	, ; //X5_CHAVE
	'SONY'																	, ; //X5_DESCRI
	'SONY'																	, ; //X5_DESCSPA
	'SONY'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OG'																	, ; //X5_TABELA
	'SUGUS'																	, ; //X5_CHAVE
	'SUGUS'																	, ; //X5_DESCRI
	'SUGUS'																	, ; //X5_DESCSPA
	'SUGUS'																	} ) //X5_DESCENG

//
// Tabela ZA
//
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OH'																	, ; //X5_TABELA
	'CF'																	, ; //X5_CHAVE
	STR0387														, ; //X5_DESCRI - 'Consumidor Final'
	STR0387														, ; //X5_DESCSPA
	STR0387														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OH'																	, ; //X5_TABELA
	'EX'																	, ; //X5_CHAVE
	STR0388														, ; //X5_DESCRI - 'IVA Isento'
	STR0388															, ; //X5_DESCSPA
	STR0388															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OH'																	, ; //X5_TABELA
	'EXEG'																	, ; //X5_CHAVE
	STR0389								, ; //X5_DESCRI - 'Entidades Governamentais (Iva Isento)'
	STR0389								, ; //X5_DESCSPA
	STR0389								} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OH'																	, ; //X5_TABELA
	'IBB144'																, ; //X5_CHAVE
	'RS - FactSup144'														, ; //X5_DESCRI
	'RS - FactSup144'														, ; //X5_DESCSPA
	'RS - FactSup144'														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OH'																	, ; //X5_TABELA
	'IBBAR'																	, ; //X5_CHAVE
	STR0390															, ; //X5_DESCRI - 'Alto Risco'
	STR0390															, ; //X5_DESCSPA
	STR0390															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OH'																	, ; //X5_TABELA
	'IBBCM'																	, ; //X5_CHAVE
	STR0391													, ; //X5_DESCRI - 'Conv. Multilateral'
	STR0391													, ; //X5_DESCSPA
	STR0391													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OH'																	, ; //X5_TABELA
	'IBBEX'																	, ; //X5_CHAVE
	STR0392																, ; //X5_DESCRI - 'Isento'
	STR0392																, ; //X5_DESCSPA
	STR0392																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OH'																	, ; //X5_TABELA
	'IBBLCL'																, ; //X5_CHAVE
	STR0393																	, ; //X5_DESCRI - 'Local'
	STR0393																	, ; //X5_DESCSPA
	STR0393																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OH'																	, ; //X5_TABELA
	'IBBMT'																	, ; //X5_CHAVE
	STR0394															, ; //X5_DESCRI - 'Monotributo'
	STR0394															, ; //X5_DESCSPA
	STR0394															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OH'																	, ; //X5_TABELA
	'IBBNA'																	, ; //X5_CHAVE
	STR0395															, ; //X5_DESCRI - 'Não Credita'
	STR0395															, ; //X5_DESCSPA
	STR0395															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OH'																	, ; //X5_TABELA
	'IBBRS'																	, ; //X5_CHAVE
	STR0396													, ; //X5_DESCRI - 'Regime Simplificado'
	STR0396													, ; //X5_DESCSPA
	STR0396													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OH'																	, ; //X5_TABELA
	'IBBRSP'																, ; //X5_CHAVE
	STR0397															, ; //X5_DESCRI - 'RS - Padrão'
	STR0397															, ; //X5_DESCSPA
	STR0397															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OH'																	, ; //X5_TABELA
	'IBLI30'																, ; //X5_CHAVE
	STR0398												, ; //X5_DESCRI - 'Local -Fac anual Men30M'
	STR0398												, ; //X5_DESCSPA
	STR0398												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OH'																	, ; //X5_TABELA
	'IBLS30'																, ; //X5_CHAVE
	'Local -Fac anual May30M'												, ; //X5_DESCRI
	'Local -Fac anual May30M'												, ; //X5_DESCSPA
	'Local -Fac anual May30M'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OH'																	, ; //X5_TABELA
	'IBMI30'																, ; //X5_CHAVE
	'CM -Fac anual Men30M'													, ; //X5_DESCRI
	'CM -Fac anual Men30M'													, ; //X5_DESCSPA
	'CM -Fac anual Men30M'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OH'																	, ; //X5_TABELA
	'IBMS30'																, ; //X5_CHAVE
	'CM -Fac anual May30M'													, ; //X5_DESCRI
	'CM -Fac anual May30M'													, ; //X5_DESCSPA
	'CM -Fac anual May30M'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OH'																	, ; //X5_TABELA
	'MT'																	, ; //X5_CHAVE
	STR0399												, ; //X5_DESCRI - 'Responsavel Monotributado'
	STR0399												, ; //X5_DESCSPA
	STR0399												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OH'																	, ; //X5_TABELA
	'RI'																	, ; //X5_CHAVE
	STR0400												, ; //X5_DESCRI - 'IVA Responsável Inscrito'
	STR0400												, ; //X5_DESCSPA
	STR0400												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OH'																	, ; //X5_TABELA
	'SNC'																	, ; //X5_CHAVE
	STR0401												, ; //X5_DESCRI - 'Assunto Sem Categoria'
	STR0401												, ; //X5_DESCSPA
	STR0401												} ) //X5_DESCENG

//
// Tabela OI
//
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OI'																	, ; //X5_TABELA
	'IIB'																	, ; //X5_CHAVE
	'IIBB'																	, ; //X5_DESCRI
	'IIBB'																	, ; //X5_DESCSPA
	'IIBB'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OI'																	, ; //X5_TABELA
	'IVA'																	, ; //X5_CHAVE
	'VAT'																	, ; //X5_DESCRI
	'VAT'																	, ; //X5_DESCSPA
	'VAT'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OI'																	, ; //X5_TABELA
	'MNC'																	, ; //X5_CHAVE
	'TASA'																	, ; //X5_DESCRI
	'TASA'																	, ; //X5_DESCSPA
	'TASA'																	} ) //X5_DESCENG

//
// Tabela OJ
//
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OJ'																	, ; //X5_TABELA
	'BA'																	, ; //X5_CHAVE
	STR0402													, ; //X5_DESCRI - 'Bebidas Alcoolicas'
	STR0402													, ; //X5_DESCSPA
	STR0402													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OJ'																	, ; //X5_TABELA
	'BN'																	, ; //X5_CHAVE
	STR0403													, ; //X5_DESCRI - 'Bebidas Não Alcoolicas'
	STR0403													, ; //X5_DESCSPA
	STR0403													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OJ'																	, ; //X5_TABELA
	'C'																		, ; //X5_CHAVE
	STR0404												, ; //X5_DESCRI - 'Isento a Consumidor Final'
	STR0404												, ; //X5_DESCSPA
	STR0404												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OJ'																	, ; //X5_TABELA
	'CM'																	, ; //X5_CHAVE
	STR0405														, ; //X5_DESCRI - 'Comunicações'
	STR0405														, ; //X5_DESCSPA
	STR0405														} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OJ'																	, ; //X5_TABELA
	'E'																		, ; //X5_CHAVE
	STR0392																, ; //X5_DESCRI - 'Isento'
	STR0392																, ; //X5_DESCSPA
	STR0392																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OJ'																	, ; //X5_TABELA
	'F'																		, ; //X5_CHAVE
	'Fresco'																, ; //X5_DESCRI - 'Fresco'
	'Fresco'																, ; //X5_DESCSPA
	'Fresco'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OJ'																	, ; //X5_TABELA
	'FR'																	, ; //X5_CHAVE
	'Agro'																	, ; //X5_DESCRI
	'Agro'																	, ; //X5_DESCSPA
	'Agro'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OJ'																	, ; //X5_TABELA
	'G'																		, ; //X5_CHAVE
	STR0406																, ; //X5_DESCRI - 'Geral'
	STR0406																, ; //X5_DESCSPA
	STR0406																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OJ'																	, ; //X5_TABELA
	'N'																		, ; //X5_CHAVE
	'Normal'																, ; //X5_DESCRI
	'Normal'																, ; //X5_DESCSPA
	'Normal'																} ) //X5_DESCENG

//
// Tabela OL
//
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OL'																	, ; //X5_TABELA
	'CONS'																	, ; //X5_CHAVE
	'Consumo'																, ; //X5_DESCRI
	'Consumo'																, ; //X5_DESCSPA
	'Consumo'																} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OL'																	, ; //X5_TABELA
	'USO'																	, ; //X5_CHAVE
	'Bien de uso'															, ; //X5_DESCRI
	'Bien de uso'															, ; //X5_DESCSPA
	'Bien de uso'															} ) //X5_DESCENG

//
// Tabela ZE
//
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OM'																	, ; //X5_TABELA
	'IBBUE'																	, ; //X5_CHAVE
	'Ingresos Brutos Buenos Aires'											, ; //X5_DESCRI
	'Ingresos Brutos Buenos Aires'											, ; //X5_DESCSPA
	'Ingresos Brutos Buenos Aires'											} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OM'																	, ; //X5_TABELA
	'IBCAT'																	, ; //X5_CHAVE
	'Ingresos Brutos Catamarca'												, ; //X5_DESCRI
	'Ingresos Brutos Catamarca'												, ; //X5_DESCSPA
	'Ingresos Brutos Catamarca'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OM'																	, ; //X5_TABELA
	'IBCBA'																	, ; //X5_CHAVE
	'Ingresos Brutos Cordoba'												, ; //X5_DESCRI
	'Ingresos Brutos Cordoba'												, ; //X5_DESCSPA
	'Ingresos Brutos Cordoba'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OM'																	, ; //X5_TABELA
	'IBCHA'																	, ; //X5_CHAVE
	'Ingresos Brutos Chaco'													, ; //X5_DESCRI
	'Ingresos Brutos Chaco'													, ; //X5_DESCSPA
	'Ingresos Brutos Chaco'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OM'																	, ; //X5_TABELA
	'IBCHU'																	, ; //X5_CHAVE
	'Ingresos Brutos Chubut'												, ; //X5_DESCRI
	'Ingresos Brutos Chubut'												, ; //X5_DESCSPA
	'Ingresos Brutos Chubut'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OM'																	, ; //X5_TABELA
	'IBCRR'																	, ; //X5_CHAVE
	'Ingresos Brutos Corrientes'											, ; //X5_DESCRI
	'Ingresos Brutos Corrientes'											, ; //X5_DESCSPA
	'Ingresos Brutos Corrientes'											} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OM'																	, ; //X5_TABELA
	'IBERS'																	, ; //X5_CHAVE
	'Ingresos Brutos Entre Rios'											, ; //X5_DESCRI
	'Ingresos Brutos Entre Rios'											, ; //X5_DESCSPA
	'Ingresos Brutos Entre Rios'											} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OM'																	, ; //X5_TABELA
	'IBFOR'																	, ; //X5_CHAVE
	'Ingresos Brutos Formosa'												, ; //X5_DESCRI
	'Ingresos Brutos Formosa'												, ; //X5_DESCSPA
	'Ingresos Brutos Formosa'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OM'																	, ; //X5_TABELA
	'IBJUA'																	, ; //X5_CHAVE
	'Ingresos Brutos San Juan'												, ; //X5_DESCRI
	'Ingresos Brutos San Juan'												, ; //X5_DESCSPA
	'Ingresos Brutos San Juan'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OM'																	, ; //X5_TABELA
	'IBJUJ'																	, ; //X5_CHAVE
	'Ingresos Brutos Jujuy'													, ; //X5_DESCRI
	'Ingresos Brutos Jujuy'													, ; //X5_DESCSPA
	'Ingresos Brutos Jujuy'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OM'																	, ; //X5_TABELA
	'IBLAR'																	, ; //X5_CHAVE
	'Ingresos Brutos La Rioja'												, ; //X5_DESCRI
	'Ingresos Brutos La Rioja'												, ; //X5_DESCSPA
	'Ingresos Brutos La Rioja'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OM'																	, ; //X5_TABELA
	'IBLPA'																	, ; //X5_CHAVE
	'Ingresos Brutos La Pampa'												, ; //X5_DESCRI
	'Ingresos Brutos La Pampa'												, ; //X5_DESCSPA
	'Ingresos Brutos La Pampa'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OM'																	, ; //X5_TABELA
	'IBMIS'																	, ; //X5_CHAVE
	'Ingresos Brutos Misiones'												, ; //X5_DESCRI
	'Ingresos Brutos Misiones'												, ; //X5_DESCSPA
	'Ingresos Brutos Misiones'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OM'																	, ; //X5_TABELA
	'IBMZA'																	, ; //X5_CHAVE
	'Ingresos Brutos Mendoza'												, ; //X5_DESCRI
	'Ingresos Brutos Mendoza'												, ; //X5_DESCSPA
	'Ingresos Brutos Mendoza'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OM'																	, ; //X5_TABELA
	'IBNEU'																	, ; //X5_CHAVE
	'Ingresos Brutos Neuquen'												, ; //X5_DESCRI
	'Ingresos Brutos Neuquen'												, ; //X5_DESCSPA
	'Ingresos Brutos Neuquen'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OM'																	, ; //X5_TABELA
	'IBRNG'																	, ; //X5_CHAVE
	'Ingresos Brutos Rio Negro'												, ; //X5_DESCRI
	'Ingresos Brutos Rio Negro'												, ; //X5_DESCSPA
	'Ingresos Brutos Rio Negro'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OM'																	, ; //X5_TABELA
	'IBSAL'																	, ; //X5_CHAVE
	'Ingresos Brutos Salta'													, ; //X5_DESCRI
	'Ingresos Brutos Salta'													, ; //X5_DESCSPA
	'Ingresos Brutos Salta'													} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OM'																	, ; //X5_TABELA
	'IBSCZ'																	, ; //X5_CHAVE
	'Ingresos Brutos Santa Cruz'											, ; //X5_DESCRI
	'Ingresos Brutos Santa Cruz'											, ; //X5_DESCSPA
	'Ingresos Brutos Santa Cruz'											} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OM'																	, ; //X5_TABELA
	'IBSDE'																	, ; //X5_CHAVE
	'Ingresos Brutos Santiago del Estero'									, ; //X5_DESCRI
	'Ingresos Brutos Santiago del Estero'									, ; //X5_DESCSPA
	'Ingresos Brutos Santiago del Estero'									} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OM'																	, ; //X5_TABELA
	'IBSFE'																	, ; //X5_CHAVE
	'Ingresos Brutos Santa Fe'												, ; //X5_DESCRI
	'Ingresos Brutos Santa Fe'												, ; //X5_DESCSPA
	'Ingresos Brutos Santa Fe'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OM'																	, ; //X5_TABELA
	'IBSLU'																	, ; //X5_CHAVE
	'Ingresos Brutos San Luis'												, ; //X5_DESCRI
	'Ingresos Brutos San Luis'												, ; //X5_DESCSPA
	'Ingresos Brutos San Luis'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OM'																	, ; //X5_TABELA
	'IBTDF'																	, ; //X5_CHAVE
	'Ingresos Brutos Tierra del Fuego'										, ; //X5_DESCRI
	'Ingresos Brutos Tierra del Fuego'										, ; //X5_DESCSPA
	'Ingresos Brutos Tierra del Fuego'										} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OM'																	, ; //X5_TABELA
	'IBTUC'																	, ; //X5_CHAVE
	'Ingresos Brutos Tucuman'												, ; //X5_DESCRI
	'Ingresos Brutos Tucuman'												, ; //X5_DESCSPA
	'Ingresos Brutos Tucuman'												} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OM'																	, ; //X5_TABELA
	'IVA'																	, ; //X5_CHAVE
	'IVA'																	, ; //X5_DESCRI
	'IVA'																	, ; //X5_DESCSPA
	'IVA'																	} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'OM'																	, ; //X5_TABELA
	'PERIVA'																, ; //X5_CHAVE
	'Percepcion de IVA'														, ; //X5_DESCRI
	'Percepcion de IVA'														, ; //X5_DESCSPA
	'Percepcion de IVA'														} ) //X5_DESCENG

//
// Tabela ON
//
aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'ON'																	, ; //X5_TABELA
	'IIBBBA'																, ; //X5_CHAVE
	'REGLA IIBBBA'															, ; //X5_DESCRI
	'REGLA IIBBBA'															, ; //X5_DESCSPA
	'REGLA IIBBBA'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'ON'																	, ; //X5_TABELA
	'IIBBSL'																, ; //X5_CHAVE
	'REGLA IIBBSL'															, ; //X5_DESCRI
	'REGLA IIBBSL'															, ; //X5_DESCSPA
	'REGLA IIBBSL'															} ) //X5_DESCENG

aAdd( aSX5, { ;
	'  '																	, ; //X5_FILIAL
	'ON'																	, ; //X5_TABELA
	'PERIVA'																, ; //X5_CHAVE
	'REGLA PERIVA'															, ; //X5_DESCRI
	'REGLA PERIVA'															, ; //X5_DESCSPA
	'REGLA PERIVA'															} ) //X5_DESCENG

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX5 ) )

dbSelectArea( "SX5" )
SX5->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSX5 )

	oProcess:IncRegua2( STR0110 ) //"Atualizando tabelas..."

	If !SX5->( dbSeek( PadR( aSX5[nI][1], nTamFil ) + aSX5[nI][2] + aSX5[nI][3] ) )
		AutoGrLog( STR0111 + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + "/" + aSX5[nI][3] ) //"Item da tabela criado. Tabela "
		RecLock( "SX5", .T. )
	Else
		AutoGrLog( STR0112 + AllTrim( aSX5[nI][1] ) + aSX5[nI][2] + "/" + aSX5[nI][3] ) //"Item da tabela alterado. Tabela "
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

AutoGrLog( CRLF + STR0060 + " SX5" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} EscEmpresa
Função genérica para escolha de Empresa, montada pelo SM0

@return aRet Vetor contendo as seleções feitas.
             Se não for marcada nenhuma o vetor volta vazio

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

oDlg:cToolTip := STR0117 //"Tela para Múltiplas Seleções de Empresas/Filiais"

oDlg:cTitle   := STR0118 //"Selecione a(s) Empresa(s) para Atualização"

@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", STR0119 Size 178, 095 Of oDlg Pixel //"Empresa"
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt STR0120 Message STR0121 Size 40, 007 Pixel Of oDlg; //"Todos"###"Marca / Desmarca"+ CRLF + "Todos"
on Click MarcaTodos( lChk, @aVetor, oLbx )

// Marca/Desmarca por mascara
@ 113, 51 Say   oSay Prompt STR0119 Size  40, 08 Of oDlg Pixel //"Empresa"
@ 112, 80 MSGet oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message STR0124  Of oDlg //"Máscara Empresa ( ?? )"
oSay:cToolTip := oMascEmp:cToolTip

@ 128, 10 Button oButInv    Prompt STR0122  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Inverter"
Message STR0123 Of oDlg //"Inverter Seleção"
oButInv:SetCss( CSSBOTAO )
@ 128, 50 Button oButMarc   Prompt STR0125    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Marcar"
Message STR0126    Of oDlg //"Marcar usando" + CRLF + "máscara ( ?? )"
oButMarc:SetCss( CSSBOTAO )
@ 128, 80 Button oButDMar   Prompt STR0127 Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Desmarcar"
Message STR0128 Of oDlg //"Desmarcar usando" + CRLF + "máscara ( ?? )"
oButDMar:SetCss( CSSBOTAO )
@ 112, 157  Button oButOk   Prompt STR0147  Size 32, 12 Pixel Action (  RetSelecao( @aRet, aVetor ), oDlg:End()  ) ; //"Processar"
Message STR0145 Of oDlg //"Confirma a seleção e efetua" + CRLF + "o processamento"
oButOk:SetCss( CSSBOTAO )
@ 128, 157  Button oButCanc Prompt STR0148   Size 32, 12 Pixel Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) ; //"Cancelar"
Message STR0146 Of oDlg //"Cancela o processamento" + CRLF + "e abandona a aplicação"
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
Integracion Protheus x Synthesis
@author TOTVS Varejo
@since  19/09/2014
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
	MsgStop( STR0052 + ; //"Não foi possível a abertura da tabela "
	IIf( lShared, STR0053, STR0054 ), STR0022 ) //"de empresas (SM0)."###"de empresas (SM0) de forma exclusiva."###"ATENÇÃO"
EndIf

Return lOpen


//--------------------------------------------------------------------
/*/{Protheus.doc} LeLog
Função de leitura do LOG gerado com limitacao de string
Integracion Protheus x Synthesis
@author TOTVS Varejo
@since  19/09/2014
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
		cRet += "Tamanho de exibição maxima do LOG alcançado." + CRLF
		cRet += "LOG Completo no arquivo " + cFile + CRLF
		cRet += Replicate( "=" , 128 ) + CRLF
		Exit
	EndIf

	FT_FSKIP()
End

FT_FUSE()

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FormataHelpºAutor  ³Vendas Clientes       º Data ³  13/08/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para formatar uma string em uma array respeitando       º±±
±±º          ³um tamanho maximo para visualizacao de help de campo           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FormataHelp(cTexto,nLimite)

Local aRet      := {}
Local nI        := 0
Local nTam      := 0
Local nCont     := 1
Local nPos      := 0
Local cConsoa   := "BCDFGHJKLMNPQRSTVXWYZÇÑ"
Local cVogais   := "AEIOUÁÉÍÓÚÂÊÎÔÛÀÈÌÒÙÃÕÄËÏÖÜ"
Local cPontua   := "(){}[]:.,;"
Local cEspaco   := " " + Chr(13) + Chr(10)
Local cNum      := "0123456789"
Local lPontua   := .F.
Local lUltVog   := .F.
Local lEncVoc   := .F.
Local lEncCon   := .F.
Local lTritongo := .F.
Local lEspaco   := .F.
Local lConEsp   := .F.
Local lPalDuas  := .F.
Local lPalTres  := .F. 
Local nLinMax   := 40 //Limite maximo
                
Default cTexto  := ""
Default nLimite := 35

If Empty(cTexto)
	Return aRet
EndIf

cTexto	:= AllTrim(cTexto)
nTam  	:= Len(cTexto)
aRet    := Array(1)
nPos    := Len(aRet)

If nTam > nLimite
                               
	aRet[nPos] := ""
    For nI := 1 to nTam 
                                              
		If nI > 1
                                                               
			lPontua := Upper(Substr(cTexto,nI,1)) $ (cPontua + cNum)
			lUltVog := Upper(Right(aRet[nPos],1)) $ cVogais
			lEncVoc := Upper(Substr(cTexto,nI,1)) $ cVogais .AND. lUltVog
			lEncCon := Upper(Substr(cTexto,nI,1)) $ cConsoa .AND. Upper(Substr(cTexto,nI + 1,1)) $ cConsoa
                                                               
				If lEncCon
                                                                              
					If Upper(Substr(cTexto,nI + 2,1)) $ "LR"
                                                                                              
						lTritongo := .T.
					Else
						lTritongo := .F.
					EndIf
		  
				Else
                                                               
					lTritongo := .F.
				
				EndIf
                                                               
			lEspaco := Upper(Substr(cTexto,nI,1)) $ cEspaco
			lConEsp := Upper(Substr(cTexto,nI,1)) $ cConsoa .AND. Upper(Substr(cTexto,nI + 1,1)) $ cEspaco 
                                                               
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

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXA
Função de processamento da gravação do SXA - Tabelas
@author Varejo
@since  03/08/2015
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXA()

Local aEstrut   := {}
Local aSXA 		:= {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local cSeqAtu	:= "" //Soma atual
Local lInclui   := .T.

AutoGrLog( STR0055 + " SX2" + CRLF ) //"Ínicio da Atualização"

aEstrut := { "XA_ALIAS",  "XA_ORDEM", "XA_DESCRIC", "XA_DESCSPA", "XA_DESCENG", "XA_PROPRI" }

//
// Tabela SA1
//
aAdd( aSXA, { ;
	'SA1'																	, ; //XA_ALIAS
	'5'																		, ; //XA_ORDEM
	"Synthesis"																, ; //XA_DESCRIC		//'Synthesis'
	"Synthesis"																, ; //XA_DESCSPA		//'Synthesis'
	"Synthesis"																, ; //XA_DESCENG		//'Synthesis'
	'S'																		, ;//XA_PROPRI
	'8'} ) 

//
// Tabela SFH
//
aAdd( aSXA, { ;
	'SFH'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	"Principal"																, ; //XA_DESCRIC		//"Principal"
	"Principal"																, ; //XA_DESCSPA		//"Principal"
	"Principal"																, ; //XA_DESCENG		//"Principal"
	'S'																		, ; //XA_PROPRI
	'8'} ) 

aAdd( aSXA, { ;
	'SFH'																	, ; //XA_ALIAS
	'2'																		, ; //XA_ORDEM
	"Synthesis"																, ; //XA_DESCRIC		//'Synthesis'
	"Synthesis"																, ; //XA_DESCSPA		//'Synthesis'
	"Synthesis"																, ; //XA_DESCENG		//'Synthesis'
	'S'																		, ;//XA_PROPRI
	'8'} ) 
 
//Grava folder 1 nos campos do SX3 para a tabela SFH
dbSelectArea("SX3")
dbSetOrder(1)
If dbSeek("SFH01")  
	While SX3->X3_ARQUIVO == "SFH" .And. SX3->(!Eof())
		If Empty(SX3->X3_FOLDER)
			RecLock("SX3", .F.)
			Replace SX3->X3_FOLDER With "1"
			MsUnLock()  
		EndIf
    	SX3->(dbSkip())
	EndDo
EndIf

//
// Tabela SFB
//
aAdd( aSXA, { ;
	'SFB'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	"Principal"																, ; //XA_DESCRIC		//"Principal"
	"Principal"																, ; //XA_DESCSPA		//"Principal"
	"Principal"																, ; //XA_DESCENG		//"Principal"
	'S'																		, ;//XA_PROPRI
	'8'} ) 

aAdd( aSXA, { ;
	'SFB'																	, ; //XA_ALIAS
	'2'																		, ; //XA_ORDEM
	"Synthesis"																, ; //XA_DESCRIC		//'Synthesis'
	"Synthesis"																, ; //XA_DESCSPA		//'Synthesis'
	"Synthesis"																, ; //XA_DESCENG		//'Synthesis'
	'S'																		, ;//XA_PROPRI
	'8'} ) 
 
//Grava folder 1 nos campos do SX3 para a tabela SFB
dbSelectArea("SX3")
dbSetOrder(1)
If dbSeek("SFB01")  
	While SX3->X3_ARQUIVO == "SFB" .And. SX3->(!Eof())
		If Empty(SX3->X3_FOLDER)
			RecLock("SX3", .F.)
			Replace SX3->X3_FOLDER With "1"
			MsUnLock()  
		EndIf
    	SX3->(dbSkip())
	EndDo
EndIf

//
// Tabela SA2
//
aAdd( aSXA, { ;
	'SA2'																	, ; //XA_ALIAS
	'8'																		, ; //XA_ORDEM
	"Synthesis"																, ; //XA_DESCRIC		//'Synthesis'
	"Synthesis"																, ; //XA_DESCSPA		//'Synthesis'
	"Synthesis"																, ; //XA_DESCENG		//'Synthesis'
	'S'																		, ;//XA_PROPRI
	'8'} ) 

//
// Tabela SAE
//   
aAdd( aSXA, { ;
	'SAE'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	"Principal"																, ; //XA_DESCRIC		//"Principal"
	"Principal"																, ; //XA_DESCSPA		//"Principal"
	"Principal"																, ; //XA_DESCENG		//"Principal"
	'S'																		, ;//XA_PROPRI
	'8'} ) 

aAdd( aSXA, { ;
	'SAE'																	, ; //XA_ALIAS
	'2'																		, ; //XA_ORDEM
	"Synthesis"																, ; //XA_DESCRIC		//'Synthesis'
	"Synthesis"																, ; //XA_DESCSPA		//'Synthesis'
	"Synthesis"																, ; //XA_DESCENG		//'Synthesis'
	'S'																		, ;//XA_PROPRI
	'8'} ) 
 
//Grava folder 1 nos campos do SX3 para a tabela SAE
dbSelectArea("SX3")
dbSetOrder(1)
If dbSeek("SAE01")  
	While SX3->X3_ARQUIVO == "SAE" .And. SX3->(!Eof())
		If Empty(SX3->X3_FOLDER)
			RecLock("SX3", .F.)
			Replace SX3->X3_FOLDER With "1"
			MsUnLock()  
		EndIf
    	SX3->(dbSkip())
	EndDo
EndIf

//
// Tabela SAH
//
aAdd( aSXA, { ;
	'SAH'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	"Principal"																, ; //XA_DESCRIC		//"Principal"
	"Principal"																, ; //XA_DESCSPA		//"Principal"
	"Principal"																, ; //XA_DESCENG		//"Principal"
	'S'																		, ;//XA_PROPRI
	'8'} ) 
	
aAdd( aSXA, { ;
	'SAH'																	, ; //XA_ALIAS
	'2'																		, ; //XA_ORDEM
	"Synthesis"																, ; //XA_DESCRIC		//'Synthesis'
	"Synthesis"																, ; //XA_DESCSPA		//'Synthesis'
	"Synthesis"																, ; //XA_DESCENG		//'Synthesis'
	'S'																		, ;//XA_PROPRI
	'8'} ) 
 
//Grava folder 1 nos campos do SX3 para a tabela SAH
dbSelectArea("SX3")
dbSetOrder(1)
If dbSeek("SAH01")  
	While SX3->X3_ARQUIVO == "SAH" .And. SX3->(!Eof())
		If Empty(SX3->X3_FOLDER)
			RecLock("SX3", .F.)
			Replace SX3->X3_FOLDER With "1"
			MsUnLock()  
		EndIf
    	SX3->(dbSkip())
	EndDo
EndIf

//
// Tabela SLK
//
aAdd( aSXA, { ;
	'SLK'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	"Principal"																, ; //XA_DESCRIC		//"Principal"
	"Principal"																, ; //XA_DESCSPA		//"Principal"
	"Principal"																, ; //XA_DESCENG		//"Principal"
	'S'																		, ;//XA_PROPRI
	'8'} )
	
aAdd( aSXA, { ;
	'SLK'																	, ; //XA_ALIAS
	'2'																		, ; //XA_ORDEM
	"Synthesis"																, ; //XA_DESCRIC		//'Synthesis'
	"Synthesis"																, ; //XA_DESCSPA		//'Synthesis'
	"Synthesis"																, ; //XA_DESCENG		//'Synthesis'
	'S'																		, ;//XA_PROPRI
	'8'} ) 
 
//Grava folder 1 nos campos do SX3 para a tabela SLK
dbSelectArea("SX3")
dbSetOrder(1)
If dbSeek("SLK01")  
	While SX3->X3_ARQUIVO == "SLK" .And. SX3->(!Eof())
		If Empty(SX3->X3_FOLDER)
			RecLock("SX3", .F.)
			Replace SX3->X3_FOLDER With "1"
			MsUnLock()  
		EndIf
    	SX3->(dbSkip())
	EndDo
EndIf

//
// Tabela ACU
//           
aAdd( aSXA, { ;
	'ACU'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	"Principal"																, ; //XA_DESCRIC		//"Principal"
	"Principal"																, ; //XA_DESCSPA		//"Principal"
	"Principal"																, ; //XA_DESCENG		//"Principal"
	'S'																		, ;//XA_PROPRI
	'8'} ) 
	
aAdd( aSXA, { ;
	'ACU'																	, ; //XA_ALIAS
	'2'																		, ; //XA_ORDEM
	"Synthesis"																, ; //XA_DESCRIC		//'Synthesis'
	"Synthesis"																, ; //XA_DESCSPA		//'Synthesis'
	"Synthesis"																, ; //XA_DESCENG		//'Synthesis'
	'S'																		, ;//XA_PROPRI
	'8'} ) 
 
//Grava folder 1 nos campos do SX3 para a tabela ACU
dbSelectArea("SX3")
dbSetOrder(1)
If dbSeek("ACU01")  
	While SX3->X3_ARQUIVO == "ACU" .And. SX3->(!Eof())
		If Empty(SX3->X3_FOLDER)
			RecLock("SX3", .F.)
			Replace SX3->X3_FOLDER With "1"
			MsUnLock()  
		EndIf
    	SX3->(dbSkip())
	EndDo
EndIf

//
// Tabela DA0
//    
aAdd( aSXA, { ;
	'DA0'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	"Principal"																, ; //XA_DESCRIC		//"Principal"
	"Principal"																, ; //XA_DESCSPA		//"Principal"
	"Principal"																, ; //XA_DESCENG		//"Principal"
	'S'																		, ;//XA_PROPRI
	'8'} ) 
	
aAdd( aSXA, { ;
	'DA0'																	, ; //XA_ALIAS
	'2'																		, ; //XA_ORDEM
	"Synthesis"																, ; //XA_DESCRIC		//'Synthesis'
	"Synthesis"																, ; //XA_DESCSPA		//'Synthesis'
	"Synthesis"																, ; //XA_DESCENG		//'Synthesis'
	'S'																		, ;//XA_PROPRI
	'8'} ) 
 
//Grava folder 1 nos campos do SX3 para a tabela DA0
dbSelectArea("SX3")
dbSetOrder(1)
If dbSeek("DA001")  
	While SX3->X3_ARQUIVO == "DA0" .And. SX3->(!Eof())
		If Empty(SX3->X3_FOLDER)
			RecLock("SX3", .F.)
			Replace SX3->X3_FOLDER With "1"
			MsUnLock()  
		EndIf
    	SX3->(dbSkip())
	EndDo
EndIf

//
// Tabela SLG
//           
aAdd( aSXA, { ;
	'SLG'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	"Principal"																, ; //XA_DESCRIC		//"Principal"
	"Principal"																, ; //XA_DESCSPA		//"Principal"
	"Principal"																, ; //XA_DESCENG		//"Principal"
	'S'																		, ;//XA_PROPRI
	'8'} ) 
	
aAdd( aSXA, { ;
	'SLG'																	, ; //XA_ALIAS
	'2'																		, ; //XA_ORDEM
	"Synthesis"																, ; //XA_DESCRIC		//'Synthesis'
	"Synthesis"																, ; //XA_DESCSPA		//'Synthesis'
	"Synthesis"																, ; //XA_DESCENG		//'Synthesis'
	'S'																		, ;//XA_PROPRI
	'8'} ) 
 
//Grava folder 1 nos campos do SX3 para a tabela SLG
dbSelectArea("SX3")
dbSetOrder(1)
If dbSeek("SLG01")  
	While SX3->X3_ARQUIVO == "SLG" .And. SX3->(!Eof())
		If Empty(SX3->X3_FOLDER)
			RecLock("SX3", .F.)
			Replace SX3->X3_FOLDER With "1"
			MsUnLock()  
		EndIf
    	SX3->(dbSkip())
	EndDo
EndIf

//
// Tabela SLJ
//
aAdd( aSXA, { ;
	'SLJ'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	"Principal"																, ; //XA_DESCRIC		//"Principal"
	"Principal"																, ; //XA_DESCSPA		//"Principal"
	"Principal"																, ; //XA_DESCENG		//"Principal"
	'S'																		, ;//XA_PROPRI
	'8'} ) 
	
aAdd( aSXA, { ;
	'SLJ'																	, ; //XA_ALIAS
	'2'																		, ; //XA_ORDEM
	"Synthesis"																, ; //XA_DESCRIC		//'Synthesis'
	"Synthesis"																, ; //XA_DESCSPA		//'Synthesis'
	"Synthesis"																, ; //XA_DESCENG		//'Synthesis'
	'S'																		, ;//XA_PROPRI
	'8'} ) 
 
//Grava folder 1 nos campos do SX3 para a tabela SLJ
dbSelectArea("SX3")
dbSetOrder(1)
If dbSeek("SLJ01")  
	While SX3->X3_ARQUIVO == "SLJ" .And. SX3->(!Eof())
		If Empty(SX3->X3_FOLDER)
			RecLock("SX3", .F.)
			Replace SX3->X3_FOLDER With "1"
			MsUnLock()  
		EndIf
    	SX3->(dbSkip())
	EndDo
EndIf

//
// Tabela SBV
//      
aAdd( aSXA, { ;
	'SBV'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	"Principal"																, ; //XA_DESCRIC		//"Principal"
	"Principal"																, ; //XA_DESCSPA		//"Principal"
	"Principal"																, ; //XA_DESCENG		//"Principal"
	'S'																		, ;//XA_PROPRI
	'8'} ) 
	
aAdd( aSXA, { ;
	'SBV'																	, ; //XA_ALIAS
	'2'																		, ; //XA_ORDEM
	"Synthesis"																, ; //XA_DESCRIC		//'Synthesis'
	"Synthesis"																, ; //XA_DESCSPA		//'Synthesis'
	"Synthesis"																, ; //XA_DESCENG		//'Synthesis'
	'S'																		, ;//XA_PROPRI
	'8'} ) 
 
//Grava folder 1 nos campos do SX3 para a tabela SBV
dbSelectArea("SX3")
dbSetOrder(1)
If dbSeek("SBV01")  
	While SX3->X3_ARQUIVO == "SBV" .And. SX3->(!Eof())
		If Empty(SX3->X3_FOLDER)
			RecLock("SX3", .F.)
			Replace SX3->X3_FOLDER With "1"
			MsUnLock()  
		EndIf
    	SX3->(dbSkip())
	EndDo
EndIf

//
// Tabela NNR
//
aAdd( aSXA, { ;
	'NNR'																	, ; //XA_ALIAS
	'1'																		, ; //XA_ORDEM
	"Principal"																, ; //XA_DESCRIC		//"Principal"
	"Principal"																, ; //XA_DESCSPA		//"Principal"
	"Principal"																, ; //XA_DESCENG		//"Principal"
	'S'																		, ;//XA_PROPRI
	'8'} ) 
	
aAdd( aSXA, { ;
	'NNR'																	, ; //XA_ALIAS
	'2'																		, ; //XA_ORDEM
	"Synthesis"																, ; //XA_DESCRIC		//'Synthesis'
	"Synthesis"																, ; //XA_DESCSPA		//'Synthesis'
	"Synthesis"																, ; //XA_DESCENG		//'Synthesis'
	'S'																		, ;//XA_PROPRI
	'8'} ) 
 
//Grava folder 1 nos campos do SX3 para a tabela NNR
dbSelectArea("SX3")
dbSetOrder(1)
If dbSeek("NNR01")  
	While SX3->X3_ARQUIVO == "NNR" .And. SX3->(!Eof())
		If Empty(SX3->X3_FOLDER)
			RecLock("SX3", .F.)
			Replace SX3->X3_FOLDER With "1"
			MsUnLock()  
		EndIf
    	SX3->(dbSkip())
	EndDo
EndIf

//
// Atualizando dicionário
//
oProcess:SetRegua2(Len(aSXA))

DbSelectArea("SXA")
DbSetOrder(1)

For nI := 1 To Len(aSXA)
	
	If SXA->(DbSeek(aSXA[nI][1] + aSXA[nI][2])  .AND. !(Upper(AllTrim(XA_DESCRIC)) == Upper(AllTrim(aSXA[nI][3]))) )
    	
    	SXA->( DbSeek( aSXA[nI][1] + "1" ) )
    	
    	While SXA->( !Eof() .AND. RTrim(Field->XA_ALIAS) == aSXA[nI][1])
    		
    		If SXA->( Upper(AllTrim(XA_DESCRIC)) == Upper(AllTrim( aSXA[nI][3])))
    			cSeqAtu := SXA->XA_ORDEM
    			lInclui := .F.
    			Exit
    		Else
    			cSeqAtu := Soma1(SXA->XA_ORDEM)
    		EndIf
    		
    		SXA->(DbSkip())
    	
    	End
   Else
       cSeqAtu := aSXA[nI][2]  
       lInclui := !SXA->(Found())     
   EndIf 
    
	If lInclui
		aSXA[nI] [02] := cSeqAtu
		
		If !( aSXA[nI][1] $ cAlias )
			cAlias += aSXA[nI][1] + "/"
		EndIf
	
		RecLock( "SXA", .T. )
		For nJ := 1 To Len( aEstrut )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSXA[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()

	EndIf

Next nI

AutoGrLog( CRLF + STR0060 + " SXA" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"

Return Nil